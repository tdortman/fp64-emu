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
Run:  [1/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 0.710534ms GPU, 0.723918ms CPU, 0.22s total GPU, 0.24s total wall, 304x 
Pass: Batch: 0.707467ms GPU, 0.52s total GPU, 0.52s total wall, 741x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 0.710580ms GPU, 0.723788ms CPU, 0.23s total GPU, 0.25s total wall, 326x 
Pass: Batch: 0.707497ms GPU, 0.52s total GPU, 0.52s total wall, 738x
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 0.710590ms GPU, 0.723776ms CPU, 0.29s total GPU, 0.31s total wall, 402x 
Pass: Batch: 0.707523ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 0.710656ms GPU, 0.724486ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707576ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 0.754969ms GPU, 0.768033ms CPU, 0.26s total GPU, 0.29s total wall, 350x 
Pass: Batch: 0.752234ms GPU, 0.52s total GPU, 0.52s total wall, 694x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 0.754926ms GPU, 0.768426ms CPU, 0.23s total GPU, 0.25s total wall, 302x 
Pass: Batch: 0.752209ms GPU, 0.52s total GPU, 0.52s total wall, 696x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 0.755712ms GPU, 0.768859ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.752259ms GPU, 0.52s total GPU, 0.52s total wall, 696x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 0.755027ms GPU, 0.767985ms CPU, 0.24s total GPU, 0.26s total wall, 314x 
Pass: Batch: 0.752339ms GPU, 0.52s total GPU, 0.52s total wall, 694x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 0.684729ms GPU, 0.697702ms CPU, 0.42s total GPU, 0.46s total wall, 608x 
Pass: Batch: 0.700776ms GPU, 0.52s total GPU, 0.52s total wall, 742x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 0.691282ms GPU, 0.704174ms CPU, 0.42s total GPU, 0.46s total wall, 602x 
Pass: Batch: 0.702407ms GPU, 0.52s total GPU, 0.52s total wall, 736x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 0.691808ms GPU, 0.704736ms CPU, 0.32s total GPU, 0.35s total wall, 462x 
Pass: Batch: 0.703856ms GPU, 0.52s total GPU, 0.52s total wall, 737x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 0.695594ms GPU, 0.708761ms CPU, 0.33s total GPU, 0.36s total wall, 468x 
Pass: Batch: 0.707791ms GPU, 0.52s total GPU, 0.52s total wall, 736x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.409609ms GPU, 0.422464ms CPU, 0.16s total GPU, 0.19s total wall, 402x 
Pass: Batch: 0.413213ms GPU, 0.52s total GPU, 0.52s total wall, 1255x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.405938ms GPU, 0.418838ms CPU, 0.13s total GPU, 0.15s total wall, 312x 
Pass: Batch: 0.412357ms GPU, 0.53s total GPU, 0.53s total wall, 1281x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.407574ms GPU, 0.420378ms CPU, 0.23s total GPU, 0.27s total wall, 562x 
Pass: Batch: 0.413214ms GPU, 0.52s total GPU, 0.52s total wall, 1266x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.407189ms GPU, 0.420012ms CPU, 0.13s total GPU, 0.15s total wall, 310x 
Pass: Batch: 0.413217ms GPU, 0.53s total GPU, 0.53s total wall, 1274x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 0.899568ms GPU, 0.912446ms CPU, 0.35s total GPU, 0.38s total wall, 388x 
Pass: Batch: 0.907192ms GPU, 0.52s total GPU, 0.52s total wall, 572x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.895982ms GPU, 0.909335ms CPU, 0.39s total GPU, 0.42s total wall, 434x 
Pass: Batch: 0.907185ms GPU, 0.52s total GPU, 0.52s total wall, 573x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.896143ms GPU, 0.908990ms CPU, 0.39s total GPU, 0.42s total wall, 430x 
Pass: Batch: 0.907200ms GPU, 0.52s total GPU, 0.52s total wall, 575x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 0.896133ms GPU, 0.909654ms CPU, 0.39s total GPU, 0.42s total wall, 434x 
Pass: Batch: 0.907450ms GPU, 0.52s total GPU, 0.52s total wall, 572x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.462848ms GPU, 0.476223ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.452716ms GPU, 0.51s total GPU, 0.51s total wall, 1134x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 0.456704ms GPU, 0.469654ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.452616ms GPU, 0.52s total GPU, 0.52s total wall, 1152x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 0.454780ms GPU, 0.467560ms CPU, 0.13s total GPU, 0.15s total wall, 280x 
Pass: Batch: 0.452545ms GPU, 0.52s total GPU, 0.52s total wall, 1158x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 0.456704ms GPU, 0.470142ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.452614ms GPU, 0.52s total GPU, 0.52s total wall, 1155x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.266661ms GPU, 0.279476ms CPU, 0.13s total GPU, 0.17s total wall, 492x 
Pass: Batch: 0.270986ms GPU, 0.52s total GPU, 0.52s total wall, 1935x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.267559ms GPU, 0.280430ms CPU, 0.10s total GPU, 0.12s total wall, 362x 
Pass: Batch: 0.271567ms GPU, 0.53s total GPU, 0.53s total wall, 1934x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.267896ms GPU, 0.280800ms CPU, 0.09s total GPU, 0.11s total wall, 330x 
Pass: Batch: 0.271621ms GPU, 0.53s total GPU, 0.53s total wall, 1940x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.267768ms GPU, 0.280724ms CPU, 0.09s total GPU, 0.11s total wall, 328x 
Pass: Batch: 0.271583ms GPU, 0.53s total GPU, 0.53s total wall, 1934x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.832381ms GPU, 0.845320ms CPU, 0.35s total GPU, 0.38s total wall, 422x 
Pass: Batch: 0.839360ms GPU, 0.52s total GPU, 0.52s total wall, 614x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.828808ms GPU, 0.841698ms CPU, 0.36s total GPU, 0.39s total wall, 434x 
Pass: Batch: 0.839348ms GPU, 0.52s total GPU, 0.52s total wall, 620x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.828772ms GPU, 0.841760ms CPU, 0.34s total GPU, 0.37s total wall, 414x 
Pass: Batch: 0.839688ms GPU, 0.52s total GPU, 0.52s total wall, 621x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.829581ms GPU, 0.842615ms CPU, 0.37s total GPU, 0.40s total wall, 442x 
Pass: Batch: 0.840077ms GPU, 0.52s total GPU, 0.52s total wall, 617x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.155578ms GPU, 2.168462ms CPU, 0.69s total GPU, 0.71s total wall, 318x 
Pass: Batch: 2.162002ms GPU, 0.69s total GPU, 0.69s total wall, 318x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.152439ms GPU, 2.165417ms CPU, 0.90s total GPU, 0.92s total wall, 416x 
Pass: Batch: 2.163188ms GPU, 0.90s total GPU, 0.90s total wall, 416x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.156287ms GPU, 2.171221ms CPU, 0.85s total GPU, 0.88s total wall, 396x 
Pass: Batch: 2.168656ms GPU, 0.86s total GPU, 0.86s total wall, 396x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.167287ms GPU, 2.180179ms CPU, 0.94s total GPU, 0.98s total wall, 436x 
Pass: Batch: 2.178067ms GPU, 0.95s total GPU, 0.95s total wall, 436x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.187185ms GPU, 0.200032ms CPU, 0.08s total GPU, 0.10s total wall, 404x 
Pass: Batch: 0.184628ms GPU, 0.51s total GPU, 0.51s total wall, 2779x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 0.346888ms GPU, 0.359696ms CPU, 0.11s total GPU, 0.13s total wall, 322x 
Pass: Batch: 0.344878ms GPU, 0.50s total GPU, 0.50s total wall, 1463x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 0.682199ms GPU, 0.695060ms CPU, 0.26s total GPU, 0.29s total wall, 382x 
Pass: Batch: 0.680631ms GPU, 0.52s total GPU, 0.52s total wall, 765x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 0.912848ms GPU, 0.925712ms CPU, 0.37s total GPU, 0.40s total wall, 406x 
Pass: Batch: 0.919091ms GPU, 0.52s total GPU, 0.52s total wall, 566x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.147446ms GPU, 0.160208ms CPU, 0.06s total GPU, 0.09s total wall, 438x 
Pass: Batch: 0.143953ms GPU, 0.51s total GPU, 0.51s total wall, 3543x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 0.310275ms GPU, 0.323168ms CPU, 0.12s total GPU, 0.14s total wall, 378x 
Pass: Batch: 0.306917ms GPU, 0.51s total GPU, 0.51s total wall, 1668x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 0.661519ms GPU, 0.674419ms CPU, 0.27s total GPU, 0.30s total wall, 408x 
Pass: Batch: 0.661490ms GPU, 0.53s total GPU, 0.53s total wall, 803x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 0.912880ms GPU, 0.925788ms CPU, 0.51s total GPU, 0.55s total wall, 558x 
Pass: Batch: 0.918102ms GPU, 0.52s total GPU, 0.52s total wall, 563x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.133120ms GPU, 0.146573ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.130110ms GPU, 0.51s total GPU, 0.51s total wall, 3900x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.305447ms GPU, 0.318283ms CPU, 0.12s total GPU, 0.15s total wall, 396x 
Pass: Batch: 0.301939ms GPU, 0.54s total GPU, 0.54s total wall, 1776x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 0.602744ms GPU, 0.615529ms CPU, 0.22s total GPU, 0.24s total wall, 360x 
Pass: Batch: 0.607912ms GPU, 0.53s total GPU, 0.53s total wall, 880x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 0.804574ms GPU, 0.817584ms CPU, 0.56s total GPU, 0.61s total wall, 700x 
Pass: Batch: 0.809206ms GPU, 0.57s total GPU, 0.57s total wall, 700x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 0.400044ms GPU, 0.413011ms CPU, 0.33s total GPU, 0.39s total wall, 824x 
Pass: Batch: 0.408555ms GPU, 0.53s total GPU, 0.53s total wall, 1292x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.589824ms GPU, 0.603550ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.587519ms GPU, 0.52s total GPU, 0.52s total wall, 889x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 0.589488ms GPU, 0.603987ms CPU, 0.21s total GPU, 0.24s total wall, 360x 
Pass: Batch: 0.587642ms GPU, 0.52s total GPU, 0.52s total wall, 892x
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 0.589428ms GPU, 0.603423ms CPU, 0.23s total GPU, 0.26s total wall, 388x 
Pass: Batch: 0.587660ms GPU, 0.52s total GPU, 0.52s total wall, 891x
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 0.589340ms GPU, 0.603450ms CPU, 0.21s total GPU, 0.24s total wall, 352x 
Pass: Batch: 0.587645ms GPU, 0.52s total GPU, 0.52s total wall, 890x
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 0.822625ms GPU, 0.836902ms CPU, 0.48s total GPU, 0.52s total wall, 580x 
Pass: Batch: 0.861343ms GPU, 0.52s total GPU, 0.52s total wall, 606x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 0.823626ms GPU, 0.837903ms CPU, 0.47s total GPU, 0.52s total wall, 576x 
Pass: Batch: 0.863146ms GPU, 0.52s total GPU, 0.52s total wall, 605x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 0.825432ms GPU, 0.839425ms CPU, 0.53s total GPU, 0.59s total wall, 648x 
Pass: Batch: 0.863245ms GPU, 0.56s total GPU, 0.56s total wall, 648x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 0.820411ms GPU, 0.834465ms CPU, 0.47s total GPU, 0.52s total wall, 578x 
Pass: Batch: 0.857914ms GPU, 0.52s total GPU, 0.52s total wall, 606x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.555656ms GPU, 0.570067ms CPU, 0.20s total GPU, 0.23s total wall, 358x 
Pass: Batch: 0.567825ms GPU, 0.53s total GPU, 0.53s total wall, 926x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.556529ms GPU, 0.570807ms CPU, 0.34s total GPU, 0.39s total wall, 614x 
Pass: Batch: 0.569113ms GPU, 0.53s total GPU, 0.53s total wall, 929x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.556481ms GPU, 0.570772ms CPU, 0.34s total GPU, 0.39s total wall, 616x 
Pass: Batch: 0.569335ms GPU, 0.53s total GPU, 0.53s total wall, 928x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.557602ms GPU, 0.571744ms CPU, 0.35s total GPU, 0.40s total wall, 634x 
Pass: Batch: 0.568721ms GPU, 0.52s total GPU, 0.52s total wall, 922x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.794546ms GPU, 0.808758ms CPU, 0.53s total GPU, 0.58s total wall, 668x 
Pass: Batch: 0.838694ms GPU, 0.56s total GPU, 0.56s total wall, 668x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.792192ms GPU, 0.806798ms CPU, 0.49s total GPU, 0.54s total wall, 620x 
Pass: Batch: 0.838327ms GPU, 0.52s total GPU, 0.52s total wall, 620x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.793316ms GPU, 0.807542ms CPU, 0.53s total GPU, 0.58s total wall, 662x 
Pass: Batch: 0.837821ms GPU, 0.55s total GPU, 0.55s total wall, 662x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.792729ms GPU, 0.806988ms CPU, 0.51s total GPU, 0.56s total wall, 648x 
Pass: Batch: 0.837362ms GPU, 0.54s total GPU, 0.54s total wall, 648x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.256097ms GPU, 0.270411ms CPU, 0.10s total GPU, 0.13s total wall, 390x 
Pass: Batch: 0.261104ms GPU, 0.58s total GPU, 0.58s total wall, 2225x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.231347ms GPU, 1.245579ms CPU, 0.66s total GPU, 0.71s total wall, 540x 
Pass: Batch: 1.253420ms GPU, 0.68s total GPU, 0.68s total wall, 540x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.331728ms GPU, 1.345896ms CPU, 0.65s total GPU, 0.69s total wall, 488x 
Pass: Batch: 1.365943ms GPU, 0.67s total GPU, 0.67s total wall, 488x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 1.331407ms GPU, 1.345664ms CPU, 0.63s total GPU, 0.67s total wall, 474x 
Pass: Batch: 1.363869ms GPU, 0.65s total GPU, 0.65s total wall, 474x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.263031ms GPU, 0.277630ms CPU, 0.08s total GPU, 0.11s total wall, 314x 
Pass: Batch: 0.247761ms GPU, 0.57s total GPU, 0.57s total wall, 2305x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 1.225623ms GPU, 1.240173ms CPU, 0.48s total GPU, 0.51s total wall, 390x 
Pass: Batch: 1.232775ms GPU, 0.53s total GPU, 0.53s total wall, 430x
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 1.229164ms GPU, 1.243494ms CPU, 0.74s total GPU, 0.78s total wall, 600x 
Pass: Batch: 1.240651ms GPU, 0.74s total GPU, 0.74s total wall, 600x
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.231189ms GPU, 1.246051ms CPU, 0.61s total GPU, 0.65s total wall, 498x 
Pass: Batch: 1.240444ms GPU, 0.62s total GPU, 0.62s total wall, 498x
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.270847ms GPU, 0.285443ms CPU, 0.38s total GPU, 0.50s total wall, 1412x 
Pass: Batch: 0.294569ms GPU, 0.55s total GPU, 0.55s total wall, 1851x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 6.952510ms GPU, 6.966521ms CPU, 4.16s total GPU, 4.20s total wall, 598x 
Pass: Batch: 6.934088ms GPU, 4.15s total GPU, 4.15s total wall, 598x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 6.936928ms GPU, 6.951229ms CPU, 2.26s total GPU, 2.29s total wall, 326x 
Pass: Batch: 6.934179ms GPU, 2.26s total GPU, 2.26s total wall, 326x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 6.936925ms GPU, 6.951006ms CPU, 2.14s total GPU, 2.16s total wall, 308x 
Pass: Batch: 6.934385ms GPU, 2.14s total GPU, 2.14s total wall, 308x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 6.936923ms GPU, 6.950759ms CPU, 2.15s total GPU, 2.17s total wall, 310x 
Pass: Batch: 6.934062ms GPU, 2.15s total GPU, 2.15s total wall, 310x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 5.452048ms GPU, 5.468346ms CPU, 1.79s total GPU, 1.81s total wall, 328x 
Pass: Batch: 5.448863ms GPU, 1.79s total GPU, 1.79s total wall, 328x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 5.452519ms GPU, 5.468074ms CPU, 2.02s total GPU, 2.05s total wall, 370x 
Pass: Batch: 5.449415ms GPU, 2.02s total GPU, 2.02s total wall, 370x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 5.452697ms GPU, 5.468942ms CPU, 1.74s total GPU, 1.77s total wall, 320x 
Pass: Batch: 5.449568ms GPU, 1.74s total GPU, 1.74s total wall, 320x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 5.452624ms GPU, 5.468108ms CPU, 1.68s total GPU, 1.70s total wall, 308x 
Pass: Batch: 5.449771ms GPU, 1.68s total GPU, 1.68s total wall, 308x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 4.393730ms GPU, 4.409990ms CPU, 1.75s total GPU, 1.78s total wall, 398x 
Pass: Batch: 4.417575ms GPU, 1.76s total GPU, 1.76s total wall, 398x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 4.412627ms GPU, 4.428119ms CPU, 1.54s total GPU, 1.57s total wall, 350x 
Pass: Batch: 4.430547ms GPU, 1.55s total GPU, 1.55s total wall, 350x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 4.425659ms GPU, 4.441632ms CPU, 1.43s total GPU, 1.46s total wall, 324x 
Pass: Batch: 4.436644ms GPU, 1.44s total GPU, 1.44s total wall, 324x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 4.436413ms GPU, 4.451840ms CPU, 1.43s total GPU, 1.45s total wall, 322x 
Pass: Batch: 4.445543ms GPU, 1.43s total GPU, 1.43s total wall, 322x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.662976ms GPU, 1.678112ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.651871ms GPU, 0.52s total GPU, 0.52s total wall, 316x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654414ms GPU, 1.668323ms CPU, 0.60s total GPU, 0.62s total wall, 360x 
Pass: Batch: 1.651470ms GPU, 0.59s total GPU, 0.59s total wall, 360x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654622ms GPU, 1.668941ms CPU, 0.55s total GPU, 0.57s total wall, 330x 
Pass: Batch: 1.651358ms GPU, 0.54s total GPU, 0.54s total wall, 330x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654784ms GPU, 1.669845ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.651350ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228505ms GPU, 2.243297ms CPU, 0.68s total GPU, 0.70s total wall, 304x 
Pass: Batch: 2.224947ms GPU, 0.68s total GPU, 0.68s total wall, 304x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.227554ms GPU, 2.241754ms CPU, 0.71s total GPU, 0.73s total wall, 318x 
Pass: Batch: 2.224923ms GPU, 0.71s total GPU, 0.71s total wall, 318x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.227798ms GPU, 2.242355ms CPU, 0.73s total GPU, 0.76s total wall, 328x 
Pass: Batch: 2.225027ms GPU, 0.73s total GPU, 0.73s total wall, 328x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.227658ms GPU, 2.241333ms CPU, 0.77s total GPU, 0.80s total wall, 346x 
Pass: Batch: 2.225025ms GPU, 0.77s total GPU, 0.77s total wall, 346x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.838678ms GPU, 15.853723ms CPU, 4.97s total GPU, 5.00s total wall, 314x 
Pass: Batch: 15.836617ms GPU, 4.97s total GPU, 4.97s total wall, 314x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.839228ms GPU, 15.853226ms CPU, 4.82s total GPU, 4.84s total wall, 304x 
Pass: Batch: 15.836200ms GPU, 4.81s total GPU, 4.81s total wall, 304x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.757368ms GPU, 15.772176ms CPU, 5.14s total GPU, 5.16s total wall, 326x 
Pass: Batch: 15.755029ms GPU, 5.14s total GPU, 5.14s total wall, 326x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.757880ms GPU, 15.771792ms CPU, 4.88s total GPU, 4.91s total wall, 310x 
Pass: Batch: 15.755138ms GPU, 4.88s total GPU, 4.88s total wall, 310x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.093194ms GPU, 1.109055ms CPU, 0.35s total GPU, 0.37s total wall, 316x 
Pass: Batch: 1.102319ms GPU, 0.52s total GPU, 0.52s total wall, 474x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 2.368431ms GPU, 2.383765ms CPU, 1.37s total GPU, 1.42s total wall, 580x 
Pass: Batch: 2.363998ms GPU, 1.37s total GPU, 1.37s total wall, 580x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 4.068311ms GPU, 4.084196ms CPU, 2.63s total GPU, 2.68s total wall, 646x 
Pass: Batch: 4.083376ms GPU, 2.64s total GPU, 2.64s total wall, 646x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 4.585341ms GPU, 4.601126ms CPU, 1.64s total GPU, 1.67s total wall, 358x 
Pass: Batch: 4.603206ms GPU, 1.65s total GPU, 1.65s total wall, 358x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.164158ms GPU, 1.179951ms CPU, 0.37s total GPU, 0.39s total wall, 314x 
Pass: Batch: 1.162831ms GPU, 0.52s total GPU, 0.52s total wall, 449x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 2.313346ms GPU, 2.328897ms CPU, 1.35s total GPU, 1.39s total wall, 582x 
Pass: Batch: 2.311184ms GPU, 1.35s total GPU, 1.35s total wall, 582x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 4.167710ms GPU, 4.183623ms CPU, 3.00s total GPU, 3.05s total wall, 720x 
Pass: Batch: 4.172707ms GPU, 3.00s total GPU, 3.00s total wall, 720x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 4.569481ms GPU, 4.584947ms CPU, 1.69s total GPU, 1.72s total wall, 370x 
Pass: Batch: 4.572678ms GPU, 1.69s total GPU, 1.69s total wall, 370x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.309956ms GPU, 1.324368ms CPU, 0.40s total GPU, 0.42s total wall, 306x 
Pass: Batch: 1.307620ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 1.307559ms GPU, 1.321671ms CPU, 0.68s total GPU, 0.71s total wall, 518x 
Pass: Batch: 1.307549ms GPU, 0.68s total GPU, 0.68s total wall, 518x
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 1.307157ms GPU, 1.321180ms CPU, 0.78s total GPU, 0.82s total wall, 594x 
Pass: Batch: 1.307712ms GPU, 0.78s total GPU, 0.78s total wall, 594x
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 1.303102ms GPU, 1.317011ms CPU, 0.44s total GPU, 0.46s total wall, 338x 
Pass: Batch: 1.300836ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 1.372818ms GPU, 1.387259ms CPU, 0.68s total GPU, 0.71s total wall, 492x 
Pass: Batch: 1.415581ms GPU, 0.70s total GPU, 0.70s total wall, 492x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 1.377761ms GPU, 1.392069ms CPU, 0.56s total GPU, 0.59s total wall, 410x 
Pass: Batch: 1.424264ms GPU, 0.58s total GPU, 0.58s total wall, 410x
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 1.401745ms GPU, 1.416158ms CPU, 0.70s total GPU, 0.74s total wall, 502x 
Pass: Batch: 1.441888ms GPU, 0.72s total GPU, 0.72s total wall, 502x
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 1.451122ms GPU, 1.465381ms CPU, 0.67s total GPU, 0.70s total wall, 464x 
Pass: Batch: 1.487044ms GPU, 0.69s total GPU, 0.69s total wall, 464x
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 0.833383ms GPU, 0.848034ms CPU, 0.50s total GPU, 0.54s total wall, 596x 
Pass: Batch: 0.884921ms GPU, 0.54s total GPU, 0.54s total wall, 608x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 0.839899ms GPU, 0.854548ms CPU, 0.51s total GPU, 0.55s total wall, 610x 
Pass: Batch: 0.890892ms GPU, 0.54s total GPU, 0.54s total wall, 610x
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 0.851654ms GPU, 0.865915ms CPU, 0.53s total GPU, 0.57s total wall, 620x 
Pass: Batch: 0.901300ms GPU, 0.56s total GPU, 0.56s total wall, 620x
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 0.869646ms GPU, 0.884130ms CPU, 0.39s total GPU, 0.42s total wall, 446x 
Pass: Batch: 0.923100ms GPU, 0.53s total GPU, 0.53s total wall, 574x
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 17.270080ms GPU, 17.284434ms CPU, 5.91s total GPU, 5.93s total wall, 342x 
Pass: Batch: 17.268898ms GPU, 5.91s total GPU, 5.91s total wall, 342x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 17.271429ms GPU, 17.285868ms CPU, 5.63s total GPU, 5.65s total wall, 326x 
Pass: Batch: 17.269656ms GPU, 5.63s total GPU, 5.63s total wall, 326x
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 17.272856ms GPU, 17.287231ms CPU, 5.77s total GPU, 5.79s total wall, 334x 
Pass: Batch: 17.270536ms GPU, 5.77s total GPU, 5.77s total wall, 334x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.31e-12
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 17.271397ms GPU, 17.285877ms CPU, 5.46s total GPU, 5.48s total wall, 316x 
Pass: Batch: 17.269420ms GPU, 5.46s total GPU, 5.46s total wall, 316x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.20e-12
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.608794ms GPU, 1.623449ms CPU, 0.76s total GPU, 0.79s total wall, 470x 
Pass: Batch: 1.647145ms GPU, 0.77s total GPU, 0.77s total wall, 470x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.614183ms GPU, 1.628651ms CPU, 0.79s total GPU, 0.82s total wall, 490x 
Pass: Batch: 1.651908ms GPU, 0.81s total GPU, 0.81s total wall, 490x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.617541ms GPU, 1.632261ms CPU, 0.78s total GPU, 0.81s total wall, 480x 
Pass: Batch: 1.655234ms GPU, 0.79s total GPU, 0.79s total wall, 480x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.30e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.619388ms GPU, 1.633923ms CPU, 0.79s total GPU, 0.83s total wall, 490x 
Pass: Batch: 1.657338ms GPU, 0.81s total GPU, 0.81s total wall, 490x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.16e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.274433ms GPU, 0.289500ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.304096ms GPU, 0.57s total GPU, 0.57s total wall, 1869x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 1.644150ms GPU, 1.658479ms CPU, 0.67s total GPU, 0.69s total wall, 406x 
Pass: Batch: 1.671859ms GPU, 0.68s total GPU, 0.68s total wall, 406x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 2.322774ms GPU, 2.337100ms CPU, 0.92s total GPU, 0.95s total wall, 398x 
Pass: Batch: 2.352450ms GPU, 0.94s total GPU, 0.94s total wall, 398x
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 2.322658ms GPU, 2.337033ms CPU, 0.92s total GPU, 0.94s total wall, 394x 
Pass: Batch: 2.353238ms GPU, 0.93s total GPU, 0.93s total wall, 394x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.216814ms GPU, 0.231695ms CPU, 0.21s total GPU, 0.28s total wall, 976x 
Pass: Batch: 0.255059ms GPU, 0.59s total GPU, 0.59s total wall, 2300x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.218867ms GPU, 0.233813ms CPU, 0.07s total GPU, 0.09s total wall, 322x 
Pass: Batch: 0.271984ms GPU, 0.63s total GPU, 0.63s total wall, 2307x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.211326ms GPU, 0.225963ms CPU, 0.06s total GPU, 0.08s total wall, 304x 
Pass: Batch: 0.251106ms GPU, 0.60s total GPU, 0.60s total wall, 2407x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |    Native_FP64_Horner | 503316480 |    304x | 723.918 us | 0.14% | 710.534 us | 0.07% | 708.364G |    741x | 707.467 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |    326x | 723.788 us | 0.12% | 710.580 us | 0.05% | 708.318G |    738x | 707.497 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |    402x | 723.776 us | 0.11% | 710.590 us | 0.05% | 708.308G |    739x | 707.523 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |     10x | 724.486 us | 0.17% | 710.656 us | 0.00% | 708.242G |    739x | 707.576 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    350x | 768.033 us | 0.16% | 754.969 us | 0.13% | 666.672G |    694x | 752.234 us |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    302x | 768.426 us | 1.43% | 754.926 us | 0.13% | 666.710G |    696x | 752.209 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |     10x | 768.859 us | 0.10% | 755.712 us | 0.00% | 666.016G |    696x | 752.259 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |    314x | 767.985 us | 0.16% | 755.027 us | 0.13% | 666.620G |    694x | 752.339 us |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    608x | 697.702 us | 1.11% | 684.729 us | 1.13% | 735.059G |    742x | 700.776 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    602x | 704.174 us | 1.01% | 691.282 us | 1.03% | 728.092G |    736x | 702.407 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    462x | 704.736 us | 0.97% | 691.808 us | 0.99% | 727.538G |    737x | 703.856 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    468x | 708.761 us | 1.11% | 695.594 us | 0.98% | 723.578G |    736x | 707.791 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    402x | 422.464 us | 0.62% | 409.609 us | 0.62% |   1.229T |   1255x | 413.213 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    312x | 418.838 us | 0.58% | 405.938 us | 0.57% |   1.240T |   1281x | 412.357 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    562x | 420.378 us | 0.58% | 407.574 us | 0.56% |   1.235T |   1266x | 413.214 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    310x | 420.012 us | 0.56% | 407.189 us | 0.53% |   1.236T |   1274x | 413.217 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    388x | 912.446 us | 0.79% | 899.568 us | 0.80% | 559.509G |    572x | 907.192 us |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    434x | 909.335 us | 1.58% | 895.982 us | 1.21% | 561.748G |    573x | 907.185 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    430x | 908.990 us | 1.21% | 896.143 us | 1.22% | 561.647G |    575x | 907.200 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    434x | 909.654 us | 1.85% | 896.133 us | 1.22% | 561.654G |    572x | 907.450 us |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |     10x | 476.223 us | 0.24% | 462.848 us | 0.00% |   1.087T |   1134x | 452.716 us |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |     10x | 469.654 us | 0.09% | 456.704 us | 0.00% |   1.102T |   1152x | 452.616 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |    280x | 467.560 us | 0.18% | 454.780 us | 0.11% |   1.107T |   1158x | 452.545 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |     10x | 470.142 us | 0.13% | 456.704 us | 0.00% |   1.102T |   1155x | 452.614 us |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    492x | 279.476 us | 0.64% | 266.661 us | 0.65% |   1.887T |   1935x | 270.986 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |    362x | 280.430 us | 0.57% | 267.559 us | 0.57% |   1.881T |   1934x | 271.567 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |    330x | 280.800 us | 0.58% | 267.896 us | 0.53% |   1.879T |   1940x | 271.621 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    328x | 280.724 us | 0.59% | 267.768 us | 0.54% |   1.880T |   1934x | 271.583 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    422x | 845.320 us | 0.50% | 832.381 us | 0.50% | 604.671G |    614x | 839.360 us |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    434x | 841.698 us | 0.87% | 828.808 us | 0.88% | 607.278G |    620x | 839.348 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    414x | 841.760 us | 0.80% | 828.772 us | 0.80% | 607.304G |    621x | 839.688 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    442x | 842.615 us | 0.78% | 829.581 us | 0.78% | 606.712G |    617x | 840.077 us |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    318x |   2.168 ms | 0.45% |   2.156 ms | 0.44% | 233.495G |    318x |   2.162 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    416x |   2.165 ms | 0.77% |   2.152 ms | 0.77% | 233.835G |    416x |   2.163 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    396x |   2.171 ms | 0.82% |   2.156 ms | 0.78% | 233.418G |    396x |   2.169 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    436x |   2.180 ms | 0.74% |   2.167 ms | 0.75% | 232.233G |    436x |   2.178 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    404x | 200.032 us | 0.66% | 187.185 us | 0.55% |   2.689T |   2779x | 184.628 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    322x | 359.696 us | 2.40% | 346.888 us | 2.47% |   1.451T |   1463x | 344.878 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    382x | 695.060 us | 1.40% | 682.199 us | 1.43% | 737.786G |    765x | 680.631 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    406x | 925.712 us | 0.63% | 912.848 us | 0.64% | 551.369G |    566x | 919.091 us |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |    438x | 160.208 us | 0.87% | 147.446 us | 0.88% |   3.414T |   3543x | 143.953 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    378x | 323.168 us | 2.49% | 310.275 us | 2.58% |   1.622T |   1668x | 306.917 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    408x | 674.419 us | 1.41% | 661.519 us | 1.43% | 760.849G |    803x | 661.490 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    558x | 925.788 us | 0.63% | 912.880 us | 0.63% | 551.350G |    563x | 918.102 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |     10x | 146.573 us | 0.65% | 133.120 us | 0.00% |   3.781T |   3900x | 130.110 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    396x | 318.283 us | 3.14% | 305.447 us | 3.25% |   1.648T |   1776x | 301.939 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    360x | 615.529 us | 2.38% | 602.744 us | 2.43% | 835.042G |    880x | 607.912 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    700x | 817.584 us | 0.89% | 804.574 us | 0.64% | 625.569G |    700x | 809.206 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |        TC_FP64_32lane | 503316480 |    824x | 413.011 us | 0.98% | 400.044 us | 0.99% |   1.258T |   1292x | 408.555 us |       1.06e-15 |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA GeForce RTX 5090

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |    Native_FP64_ZStream | 452984832 |     10x | 603.550 us | 0.18% | 589.824 us | 0.00% | 768.000G | 460.486 GB/s | 25.69% |    889x | 587.519 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    360x | 603.987 us | 1.02% | 589.488 us | 0.23% | 768.438G | 460.749 GB/s | 25.71% |    892x | 587.642 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    388x | 603.423 us | 0.26% | 589.428 us | 0.24% | 768.516G | 460.796 GB/s | 25.71% |    891x | 587.660 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    352x | 603.450 us | 0.29% | 589.340 us | 0.27% | 768.631G | 460.865 GB/s | 25.72% |    890x | 587.645 us |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    580x | 836.902 us | 2.08% | 822.625 us | 2.11% | 550.658G | 330.170 GB/s | 18.42% |    606x | 861.343 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    576x | 837.903 us | 2.04% | 823.626 us | 2.08% | 549.988G | 329.768 GB/s | 18.40% |    605x | 863.146 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    648x | 839.425 us | 2.19% | 825.432 us | 2.22% | 548.785G | 329.047 GB/s | 18.36% |    648x | 863.245 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    578x | 834.465 us | 2.10% | 820.411 us | 2.12% | 552.144G | 331.061 GB/s | 18.47% |    606x | 857.914 us |       0.00e+00 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    358x | 570.067 us | 0.32% | 555.656 us | 0.28% | 815.226G | 488.802 GB/s | 27.27% |    926x | 567.825 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    614x | 570.807 us | 0.42% | 556.529 us | 0.41% | 813.946G | 488.035 GB/s | 27.23% |    929x | 569.113 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    616x | 570.772 us | 0.53% | 556.481 us | 0.38% | 814.017G | 488.078 GB/s | 27.23% |    928x | 569.335 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    634x | 571.744 us | 0.51% | 557.602 us | 0.50% | 812.381G | 487.097 GB/s | 27.18% |    922x | 568.721 us |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    668x | 808.758 us | 3.30% | 794.546 us | 3.37% | 570.118G | 341.838 GB/s | 19.07% |    668x | 838.694 us |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    620x | 806.798 us | 3.39% | 792.192 us | 3.43% | 571.812G | 342.853 GB/s | 19.13% |    620x | 838.327 us |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    662x | 807.542 us | 3.30% | 793.316 us | 3.36% | 571.002G | 342.368 GB/s | 19.10% |    662x | 837.821 us |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    648x | 806.988 us | 3.31% | 792.729 us | 3.36% | 571.425G | 342.621 GB/s | 19.12% |    648x | 837.362 us |       1.10e-15 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    390x | 270.411 us | 0.84% | 256.097 us | 0.83% |   1.769T |   1.061 TB/s | 59.18% |   2225x | 261.104 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    540x |   1.246 ms | 1.53% |   1.231 ms | 1.55% | 367.877G | 220.576 GB/s | 12.31% |    540x |   1.253 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    488x |   1.346 ms | 1.69% |   1.332 ms | 1.71% | 340.148G | 203.950 GB/s | 11.38% |    488x |   1.366 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |    474x |   1.346 ms | 1.72% |   1.331 ms | 1.74% | 340.230G | 203.999 GB/s | 11.38% |    474x |   1.364 ms |       0.00e+00 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    314x | 277.630 us | 0.77% | 263.031 us | 0.71% |   1.722T |   1.033 TB/s | 57.62% |   2305x | 247.761 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    390x |   1.240 ms | 0.96% |   1.226 ms | 0.96% | 369.596G | 221.606 GB/s | 12.37% |    430x |   1.233 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |    600x |   1.243 ms | 1.04% |   1.229 ms | 1.06% | 368.531G | 220.968 GB/s | 12.33% |    600x |   1.241 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    498x |   1.246 ms | 1.50% |   1.231 ms | 1.28% | 367.925G | 220.604 GB/s | 12.31% |    498x |   1.240 ms |       0.00e+00 |    PASS |
|              Smooth |        TC_FP64_ZStream | 452984832 |   1412x | 285.443 us | 2.38% | 270.847 us | 1.52% |   1.672T |   1.003 TB/s | 55.96% |   1851x | 294.569 us |       9.09e-16 |    PASS |

## bench_nbody

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|-------------|---------|
|             Uniform |    Native_FP64_Tiled |    268435456 |    598x |  6.967 ms | 0.25% |  6.953 ms | 0.25% |  38.610G |    598x |  6.934 ms |       9.51e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    326x |  6.951 ms | 0.17% |  6.937 ms | 0.01% |  38.697G |    326x |  6.934 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    308x |  6.951 ms | 0.02% |  6.937 ms | 0.01% |  38.697G |    308x |  6.934 ms |       9.81e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    310x |  6.951 ms | 0.02% |  6.937 ms | 0.01% |  38.697G |    310x |  6.934 ms |       8.28e+01 |    0.00e+00 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    328x |  5.468 ms | 0.02% |  5.452 ms | 0.02% |  49.236G |    328x |  5.449 ms |       7.14e+00 |    3.31e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    370x |  5.468 ms | 0.02% |  5.453 ms | 0.02% |  49.231G |    370x |  5.449 ms |       1.63e+01 |    1.46e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    320x |  5.469 ms | 0.03% |  5.453 ms | 0.02% |  49.230G |    320x |  5.450 ms |       6.53e+00 |    1.50e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    308x |  5.468 ms | 0.02% |  5.453 ms | 0.02% |  49.231G |    308x |  5.450 ms |       5.86e+00 |    9.68e-12 |    PASS |
|             Uniform |         uFP64_SplitK |    268435456 |    398x |  4.410 ms | 0.48% |  4.394 ms | 0.49% |  61.095G |    398x |  4.418 ms |       7.14e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    350x |  4.428 ms | 0.08% |  4.413 ms | 0.08% |  60.833G |    350x |  4.431 ms |       1.36e+01 |    1.80e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    324x |  4.442 ms | 0.09% |  4.426 ms | 0.08% |  60.654G |    324x |  4.437 ms |       6.53e+00 |    1.55e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    322x |  4.452 ms | 0.08% |  4.436 ms | 0.08% |  60.507G |    322x |  4.446 ms |       6.15e+00 |    9.83e-12 |    PASS |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |     10x |  1.678 ms | 0.06% |  1.663 ms | 0.00% | 161.419G |    316x |  1.652 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    360x |  1.668 ms | 0.08% |  1.654 ms | 0.05% | 162.254G |    360x |  1.651 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |    330x |  1.669 ms | 0.07% |  1.655 ms | 0.03% | 162.234G |    330x |  1.651 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |     10x |  1.670 ms | 0.11% |  1.655 ms | 0.00% | 162.218G |    317x |  1.651 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    304x |  2.243 ms | 0.19% |  2.229 ms | 0.19% | 120.455G |    304x |  2.225 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    318x |  2.242 ms | 0.26% |  2.228 ms | 0.03% | 120.507G |    318x |  2.225 ms |       3.43e+03 |    9.80e-11 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    328x |  2.242 ms | 0.05% |  2.228 ms | 0.03% | 120.494G |    328x |  2.225 ms |       2.06e+03 |    8.78e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    346x |  2.241 ms | 0.05% |  2.228 ms | 0.03% | 120.501G |    346x |  2.225 ms |       2.43e+03 |    2.21e-10 |    FAIL |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    314x | 15.854 ms | 0.01% | 15.839 ms | 0.01% |  16.948G |    314x | 15.837 ms |       1.59e+01 |    1.09e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    304x | 15.853 ms | 0.01% | 15.839 ms | 0.01% |  16.948G |    304x | 15.836 ms |       2.17e+01 |    1.67e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    326x | 15.772 ms | 0.01% | 15.757 ms | 0.01% |  17.036G |    326x | 15.755 ms |       1.61e+01 |    1.98e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    310x | 15.772 ms | 0.01% | 15.758 ms | 0.01% |  17.035G |    310x | 15.755 ms |       1.92e+01 |    1.68e-11 |    PASS |
|             Uniform |      BFP64_Cubic_58b |    268435456 |    316x |  1.109 ms | 0.42% |  1.093 ms | 0.43% | 245.551G |    474x |  1.102 ms |       8.94e+00 |    4.10e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    580x |  2.384 ms | 2.33% |  2.368 ms | 2.34% | 113.339G |    580x |  2.364 ms |       8.73e+00 |    1.77e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    646x |  4.084 ms | 1.11% |  4.068 ms | 1.12% |  65.982G |    646x |  4.083 ms |       9.43e+00 |    4.48e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    358x |  4.601 ms | 0.28% |  4.585 ms | 0.28% |  58.542G |    358x |  4.603 ms |       8.54e+00 |    1.23e-11 |    PASS |
|             Uniform |       BFP64_DualPipe |    268435456 |    314x |  1.180 ms | 0.24% |  1.164 ms | 0.22% | 230.583G |    449x |  1.163 ms |       8.87e+00 |    1.59e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    582x |  2.329 ms | 2.02% |  2.313 ms | 2.04% | 116.038G |    582x |  2.311 ms |       8.32e+00 |    2.12e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    720x |  4.184 ms | 1.47% |  4.168 ms | 1.47% |  64.408G |    720x |  4.173 ms |       7.19e+00 |    3.49e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    370x |  4.585 ms | 0.14% |  4.569 ms | 0.14% |  58.745G |    370x |  4.573 ms |       6.63e+00 |    1.30e-11 |    PASS |

## bench_fir64

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |          Native_FP64 | 1073741824 |    306x |   1.324 ms | 0.15% |   1.310 ms | 0.13% | 819.678G | 204.920 GB/s | 11.43% |    401x |   1.308 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    518x |   1.322 ms | 0.28% |   1.308 ms | 0.27% | 821.180G | 205.295 GB/s | 11.46% |    518x |   1.308 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    594x |   1.321 ms | 0.29% |   1.307 ms | 0.28% | 821.433G | 205.359 GB/s | 11.46% |    594x |   1.308 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    338x |   1.317 ms | 0.10% |   1.303 ms | 0.07% | 823.989G | 205.998 GB/s | 11.49% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |                uFP64 | 1073741824 |    492x |   1.387 ms | 2.67% |   1.373 ms | 2.69% | 782.144G | 195.536 GB/s | 10.91% |    492x |   1.416 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    410x |   1.392 ms | 2.77% |   1.378 ms | 2.80% | 779.338G | 194.835 GB/s | 10.87% |    410x |   1.424 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    502x |   1.416 ms | 2.49% |   1.402 ms | 2.50% | 766.004G | 191.501 GB/s | 10.69% |    502x |   1.442 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    464x |   1.465 ms | 2.19% |   1.451 ms | 2.21% | 739.939G | 184.985 GB/s | 10.32% |    464x |   1.487 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    596x | 848.034 us | 4.43% | 833.383 us | 4.52% |   1.288T | 322.104 GB/s | 17.97% |    608x | 884.921 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    610x | 854.548 us | 4.39% | 839.899 us | 4.44% |   1.278T | 319.605 GB/s | 17.83% |    610x | 890.892 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    620x | 865.915 us | 4.39% | 851.654 us | 4.45% |   1.261T | 315.194 GB/s | 17.59% |    620x | 901.300 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    446x | 884.130 us | 4.46% | 869.646 us | 4.52% |   1.235T | 308.673 GB/s | 17.22% |    574x | 923.100 us |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    342x |  17.284 ms | 0.01% |  17.270 ms | 0.01% |  62.174G |  15.543 GB/s |  0.87% |    342x |  17.269 ms |       8.88e-16 |    4.06e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    326x |  17.286 ms | 0.01% |  17.271 ms | 0.01% |  62.169G |  15.542 GB/s |  0.87% |    326x |  17.270 ms |       6.69e-14 |    4.06e-11 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    470x |   1.623 ms | 2.21% |   1.609 ms | 2.23% | 667.420G | 166.855 GB/s |  9.31% |    470x |   1.647 ms |       8.88e-16 |    4.05e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    490x |   1.629 ms | 2.15% |   1.614 ms | 2.17% | 665.192G | 166.298 GB/s |  9.28% |    490x |   1.652 ms |       6.68e-14 |    4.05e-11 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |     22x | 289.500 us | 0.32% | 274.433 us | 0.00% |   3.913T | 978.146 GB/s | 54.58% |   1869x | 304.096 us |       1.11e-15 |    2.69e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    406x |   1.658 ms | 1.81% |   1.644 ms | 1.83% | 653.068G | 163.267 GB/s |  9.11% |    406x |   1.672 ms |       1.11e-15 |    2.69e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    398x |   2.337 ms | 1.67% |   2.323 ms | 1.68% | 462.267G | 115.567 GB/s |  6.45% |    398x |   2.352 ms |       5.55e-16 |    1.41e-13 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    976x | 231.695 us | 3.71% | 216.814 us | 4.13% |   4.952T |   1.238 TB/s | 69.09% |   2300x | 255.059 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    322x | 233.813 us | 4.92% | 218.867 us | 0.56% |   4.906T |   1.226 TB/s | 68.44% |   2307x | 271.984 us |       8.88e-16 |    6.40e-11 |    PASS |
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    304x | 225.963 us | 0.97% | 211.326 us | 0.56% |   5.081T |   1.270 TB/s | 70.88% |   2407x | 251.106 us |       8.88e-16 |    4.52e-10 |    PASS |
