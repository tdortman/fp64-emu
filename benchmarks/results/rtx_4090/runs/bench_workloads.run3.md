# Devices

## [0] `NVIDIA GeForce RTX 4090`
* SM Version: 890 (PTX Version: 890)
* Number of SMs: 128
* SM Default Clock Rate: 2535 MHz
* Global Memory: 23726 MiB Free / 24125 MiB Total
* Global Memory Bus Peak: 1008 GB/sec (384-bit DDR @10501MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 73728 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.296823ms GPU, 0.321601ms CPU, 0.12s total GPU, 0.16s total wall, 408x 
Pass: Batch: 0.301767ms GPU, 0.53s total GPU, 0.53s total wall, 1765x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.297325ms GPU, 0.323976ms CPU, 0.14s total GPU, 0.19s total wall, 466x 
Pass: Batch: 0.311473ms GPU, 0.55s total GPU, 0.55s total wall, 1766x
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.298381ms GPU, 0.324625ms CPU, 0.13s total GPU, 0.17s total wall, 430x 
Pass: Batch: 0.305628ms GPU, 0.54s total GPU, 0.54s total wall, 1753x
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.298270ms GPU, 0.324293ms CPU, 0.12s total GPU, 0.16s total wall, 402x 
Pass: Batch: 0.307093ms GPU, 0.54s total GPU, 0.54s total wall, 1754x
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 1.136314ms GPU, 1.160466ms CPU, 0.54s total GPU, 0.58s total wall, 472x 
Pass: Batch: 1.147206ms GPU, 0.54s total GPU, 0.54s total wall, 472x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 1.134117ms GPU, 1.159240ms CPU, 0.79s total GPU, 0.87s total wall, 700x 
Pass: Batch: 1.151203ms GPU, 0.81s total GPU, 0.81s total wall, 700x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 1.130608ms GPU, 1.155152ms CPU, 0.56s total GPU, 0.61s total wall, 494x 
Pass: Batch: 1.154118ms GPU, 0.57s total GPU, 0.57s total wall, 494x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 1.124393ms GPU, 1.148532ms CPU, 0.54s total GPU, 0.59s total wall, 480x 
Pass: Batch: 1.155753ms GPU, 0.55s total GPU, 0.55s total wall, 480x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 1.047500ms GPU, 1.071958ms CPU, 0.39s total GPU, 0.43s total wall, 372x 
Pass: Batch: 1.041057ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 1.043466ms GPU, 1.067128ms CPU, 0.48s total GPU, 0.53s total wall, 460x 
Pass: Batch: 1.040786ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 1.043491ms GPU, 1.067741ms CPU, 0.58s total GPU, 0.63s total wall, 552x 
Pass: Batch: 1.040809ms GPU, 0.57s total GPU, 0.57s total wall, 552x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 1.043439ms GPU, 1.067487ms CPU, 0.44s total GPU, 0.48s total wall, 418x 
Pass: Batch: 1.040782ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.195037ms GPU, 0.219131ms CPU, 0.09s total GPU, 0.13s total wall, 446x 
Pass: Batch: 0.191387ms GPU, 0.51s total GPU, 0.51s total wall, 2690x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.443635ms GPU, 0.468284ms CPU, 0.25s total GPU, 0.30s total wall, 558x 
Pass: Batch: 0.438418ms GPU, 1.34s total GPU, 1.34s total wall, 3063x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 0.955390ms GPU, 0.979972ms CPU, 0.49s total GPU, 0.54s total wall, 514x 
Pass: Batch: 0.954162ms GPU, 0.52s total GPU, 0.52s total wall, 550x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.287608ms GPU, 1.312957ms CPU, 0.56s total GPU, 0.60s total wall, 438x 
Pass: Batch: 1.286696ms GPU, 0.56s total GPU, 0.56s total wall, 438x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.605744ms GPU, 0.630485ms CPU, 0.29s total GPU, 0.34s total wall, 478x 
Pass: Batch: 0.603176ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 0.604869ms GPU, 0.629688ms CPU, 0.28s total GPU, 0.33s total wall, 466x 
Pass: Batch: 0.603262ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 0.604393ms GPU, 0.628793ms CPU, 0.21s total GPU, 0.24s total wall, 342x 
Pass: Batch: 0.602592ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 0.604335ms GPU, 0.628868ms CPU, 0.21s total GPU, 0.25s total wall, 350x 
Pass: Batch: 0.602562ms GPU, 1.47s total GPU, 1.47s total wall, 2442x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.608368ms GPU, 0.633064ms CPU, 0.29s total GPU, 0.33s total wall, 470x 
Pass: Batch: 0.613774ms GPU, 0.52s total GPU, 0.52s total wall, 849x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.621952ms GPU, 0.646603ms CPU, 0.26s total GPU, 0.30s total wall, 420x 
Pass: Batch: 0.620115ms GPU, 0.51s total GPU, 0.51s total wall, 829x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.617753ms GPU, 0.642550ms CPU, 0.60s total GPU, 0.70s total wall, 976x 
Pass: Batch: 0.627898ms GPU, 0.61s total GPU, 0.61s total wall, 976x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.615668ms GPU, 0.639756ms CPU, 0.22s total GPU, 0.25s total wall, 350x 
Pass: Batch: 0.626877ms GPU, 0.53s total GPU, 0.53s total wall, 846x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 3.034050ms GPU, 3.058777ms CPU, 1.00s total GPU, 1.03s total wall, 330x 
Pass: Batch: 3.026326ms GPU, 1.00s total GPU, 1.00s total wall, 330x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 3.030717ms GPU, 3.055237ms CPU, 1.25s total GPU, 1.30s total wall, 414x 
Pass: Batch: 3.028003ms GPU, 1.25s total GPU, 1.25s total wall, 414x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 3.039359ms GPU, 3.065495ms CPU, 1.60s total GPU, 1.66s total wall, 528x 
Pass: Batch: 3.036065ms GPU, 1.60s total GPU, 1.60s total wall, 528x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 3.052585ms GPU, 3.077838ms CPU, 1.51s total GPU, 1.56s total wall, 496x 
Pass: Batch: 3.049400ms GPU, 1.51s total GPU, 1.51s total wall, 496x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.247309ms GPU, 0.271936ms CPU, 0.10s total GPU, 0.14s total wall, 406x 
Pass: Batch: 0.245252ms GPU, 0.52s total GPU, 0.52s total wall, 2106x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 0.501281ms GPU, 0.526013ms CPU, 0.41s total GPU, 0.48s total wall, 810x 
Pass: Batch: 0.497186ms GPU, 0.55s total GPU, 0.55s total wall, 1105x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 1.077121ms GPU, 1.101955ms CPU, 0.60s total GPU, 0.65s total wall, 558x 
Pass: Batch: 1.073058ms GPU, 0.60s total GPU, 0.60s total wall, 558x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 1.466172ms GPU, 1.490758ms CPU, 0.80s total GPU, 0.85s total wall, 548x 
Pass: Batch: 1.467209ms GPU, 0.80s total GPU, 0.80s total wall, 548x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 0.961369ms GPU, 0.986755ms CPU, 0.38s total GPU, 0.42s total wall, 396x 
Pass: Batch: 0.957262ms GPU, 0.52s total GPU, 0.52s total wall, 546x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 0.957974ms GPU, 0.982422ms CPU, 0.37s total GPU, 0.41s total wall, 388x 
Pass: Batch: 0.955206ms GPU, 0.52s total GPU, 0.52s total wall, 546x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 0.957985ms GPU, 0.982899ms CPU, 0.31s total GPU, 0.35s total wall, 326x 
Pass: Batch: 0.955182ms GPU, 0.52s total GPU, 0.52s total wall, 546x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 0.957913ms GPU, 0.983071ms CPU, 0.46s total GPU, 0.51s total wall, 482x 
Pass: Batch: 0.955201ms GPU, 0.52s total GPU, 0.52s total wall, 547x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 1.129209ms GPU, 1.153244ms CPU, 0.62s total GPU, 0.67s total wall, 546x 
Pass: Batch: 1.145813ms GPU, 0.63s total GPU, 0.63s total wall, 546x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 1.132542ms GPU, 1.156607ms CPU, 0.35s total GPU, 0.38s total wall, 312x 
Pass: Batch: 1.141090ms GPU, 0.53s total GPU, 0.53s total wall, 463x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 1.135881ms GPU, 1.160784ms CPU, 0.40s total GPU, 0.44s total wall, 354x 
Pass: Batch: 1.143861ms GPU, 0.53s total GPU, 0.53s total wall, 461x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 1.139595ms GPU, 1.164626ms CPU, 0.43s total GPU, 0.46s total wall, 374x 
Pass: Batch: 1.149217ms GPU, 0.53s total GPU, 0.53s total wall, 460x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.217490ms GPU, 0.241590ms CPU, 0.13s total GPU, 0.18s total wall, 588x 
Pass: Batch: 0.214240ms GPU, 0.51s total GPU, 0.51s total wall, 2402x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 0.475034ms GPU, 0.499480ms CPU, 0.27s total GPU, 0.32s total wall, 564x 
Pass: Batch: 0.469270ms GPU, 0.51s total GPU, 0.51s total wall, 1091x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 1.063720ms GPU, 1.088399ms CPU, 0.44s total GPU, 0.48s total wall, 418x 
Pass: Batch: 1.060452ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 1.467374ms GPU, 1.492514ms CPU, 0.73s total GPU, 0.78s total wall, 500x 
Pass: Batch: 1.475869ms GPU, 0.74s total GPU, 0.74s total wall, 500x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.272382ms GPU, 1.297110ms CPU, 0.56s total GPU, 0.61s total wall, 442x 
Pass: Batch: 1.268095ms GPU, 0.56s total GPU, 0.56s total wall, 442x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.271325ms GPU, 1.296850ms CPU, 0.50s total GPU, 0.54s total wall, 394x 
Pass: Batch: 1.268048ms GPU, 0.52s total GPU, 0.52s total wall, 412x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.271228ms GPU, 1.296464ms CPU, 0.39s total GPU, 0.42s total wall, 306x 
Pass: Batch: 1.268032ms GPU, 0.52s total GPU, 0.52s total wall, 412x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.270049ms GPU, 1.295173ms CPU, 0.89s total GPU, 0.96s total wall, 698x 
Pass: Batch: 1.270413ms GPU, 0.89s total GPU, 0.89s total wall, 698x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 0.493498ms GPU, 0.519261ms CPU, 0.26s total GPU, 0.31s total wall, 520x 
Pass: Batch: 0.505277ms GPU, 0.53s total GPU, 0.53s total wall, 1055x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.777899ms GPU, 0.803102ms CPU, 0.27s total GPU, 0.30s total wall, 344x 
Pass: Batch: 0.775069ms GPU, 0.52s total GPU, 0.52s total wall, 674x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 0.776578ms GPU, 0.801112ms CPU, 0.26s total GPU, 0.29s total wall, 330x 
Pass: Batch: 0.775100ms GPU, 0.52s total GPU, 0.52s total wall, 676x
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 0.775924ms GPU, 0.800963ms CPU, 0.66s total GPU, 0.74s total wall, 846x 
Pass: Batch: 0.775132ms GPU, 0.66s total GPU, 0.66s total wall, 846x
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 0.776302ms GPU, 0.801433ms CPU, 0.53s total GPU, 0.60s total wall, 688x 
Pass: Batch: 0.775193ms GPU, 0.53s total GPU, 0.53s total wall, 688x
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.115474ms GPU, 1.139649ms CPU, 0.51s total GPU, 0.55s total wall, 456x 
Pass: Batch: 1.144392ms GPU, 0.54s total GPU, 0.54s total wall, 468x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.115999ms GPU, 1.140000ms CPU, 0.43s total GPU, 0.46s total wall, 384x 
Pass: Batch: 1.139426ms GPU, 0.53s total GPU, 0.53s total wall, 468x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.117568ms GPU, 1.141947ms CPU, 0.51s total GPU, 0.55s total wall, 458x 
Pass: Batch: 1.150335ms GPU, 0.54s total GPU, 0.54s total wall, 468x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.116706ms GPU, 1.141015ms CPU, 0.44s total GPU, 0.47s total wall, 392x 
Pass: Batch: 1.141174ms GPU, 0.53s total GPU, 0.53s total wall, 468x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.721727ms GPU, 0.745838ms CPU, 0.37s total GPU, 0.41s total wall, 508x 
Pass: Batch: 0.737764ms GPU, 0.54s total GPU, 0.54s total wall, 726x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.719988ms GPU, 0.744966ms CPU, 0.30s total GPU, 0.34s total wall, 420x 
Pass: Batch: 0.733527ms GPU, 0.54s total GPU, 0.54s total wall, 731x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.721545ms GPU, 0.745835ms CPU, 0.48s total GPU, 0.54s total wall, 664x 
Pass: Batch: 0.743476ms GPU, 0.54s total GPU, 0.54s total wall, 727x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.719300ms GPU, 0.744484ms CPU, 0.28s total GPU, 0.32s total wall, 396x 
Pass: Batch: 0.731768ms GPU, 0.53s total GPU, 0.53s total wall, 731x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 1.190712ms GPU, 1.216111ms CPU, 0.49s total GPU, 0.52s total wall, 408x 
Pass: Batch: 1.229875ms GPU, 0.54s total GPU, 0.54s total wall, 438x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 1.192839ms GPU, 1.217805ms CPU, 0.44s total GPU, 0.47s total wall, 368x 
Pass: Batch: 1.225705ms GPU, 0.54s total GPU, 0.54s total wall, 438x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 1.191303ms GPU, 1.217158ms CPU, 0.46s total GPU, 0.49s total wall, 382x 
Pass: Batch: 1.228442ms GPU, 0.54s total GPU, 0.54s total wall, 440x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 1.189223ms GPU, 1.213579ms CPU, 0.47s total GPU, 0.51s total wall, 396x 
Pass: Batch: 1.225042ms GPU, 0.54s total GPU, 0.54s total wall, 439x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.338912ms GPU, 0.363425ms CPU, 0.11s total GPU, 0.14s total wall, 324x 
Pass: Batch: 0.313765ms GPU, 0.52s total GPU, 0.52s total wall, 1643x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.678278ms GPU, 1.702758ms CPU, 0.65s total GPU, 0.69s total wall, 390x 
Pass: Batch: 1.736754ms GPU, 0.68s total GPU, 0.68s total wall, 390x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.801714ms GPU, 1.826299ms CPU, 0.67s total GPU, 0.71s total wall, 374x 
Pass: Batch: 1.870331ms GPU, 0.70s total GPU, 0.70s total wall, 374x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 1.799794ms GPU, 1.824477ms CPU, 0.79s total GPU, 0.83s total wall, 440x 
Pass: Batch: 1.870431ms GPU, 0.82s total GPU, 0.82s total wall, 440x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.362818ms GPU, 0.386335ms CPU, 0.11s total GPU, 0.14s total wall, 306x 
Pass: Batch: 0.362049ms GPU, 0.53s total GPU, 0.53s total wall, 1472x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.387571ms GPU, 0.412947ms CPU, 0.19s total GPU, 0.24s total wall, 486x 
Pass: Batch: 0.354913ms GPU, 0.53s total GPU, 0.53s total wall, 1481x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 1.546531ms GPU, 1.570881ms CPU, 0.83s total GPU, 0.88s total wall, 538x 
Pass: Batch: 1.577386ms GPU, 0.85s total GPU, 0.85s total wall, 538x
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 1.677616ms GPU, 1.702358ms CPU, 2.01s total GPU, 2.12s total wall, 1196x 
Pass: Batch: 1.693815ms GPU, 2.03s total GPU, 2.03s total wall, 1196x
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.665630ms GPU, 1.690223ms CPU, 0.92s total GPU, 0.97s total wall, 550x 
Pass: Batch: 1.698289ms GPU, 0.93s total GPU, 0.93s total wall, 550x
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.397638ms GPU, 1.425877ms CPU, 1.30s total GPU, 1.40s total wall, 930x 
Pass: Batch: 1.414872ms GPU, 1.32s total GPU, 1.32s total wall, 930x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 3.197347ms GPU, 3.224910ms CPU, 2.76s total GPU, 2.86s total wall, 864x 
Pass: Batch: 3.187980ms GPU, 2.75s total GPU, 2.75s total wall, 864x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 6.331672ms GPU, 6.359129ms CPU, 5.70s total GPU, 5.80s total wall, 900x 
Pass: Batch: 6.334033ms GPU, 5.70s total GPU, 5.70s total wall, 900x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 6.798871ms GPU, 6.827166ms CPU, 3.26s total GPU, 3.32s total wall, 480x 
Pass: Batch: 6.823174ms GPU, 3.28s total GPU, 3.28s total wall, 480x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.495317ms GPU, 1.523028ms CPU, 0.75s total GPU, 0.81s total wall, 504x 
Pass: Batch: 1.508854ms GPU, 0.76s total GPU, 0.76s total wall, 504x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 3.153289ms GPU, 3.180357ms CPU, 2.96s total GPU, 3.06s total wall, 938x 
Pass: Batch: 3.148640ms GPU, 2.95s total GPU, 2.95s total wall, 938x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 6.461710ms GPU, 6.489490ms CPU, 5.87s total GPU, 5.96s total wall, 908x 
Pass: Batch: 6.459329ms GPU, 5.87s total GPU, 5.87s total wall, 908x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 7.011987ms GPU, 7.039121ms CPU, 3.65s total GPU, 3.70s total wall, 520x 
Pass: Batch: 7.017007ms GPU, 3.65s total GPU, 3.65s total wall, 520x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 6.731857ms GPU, 6.759685ms CPU, 3.22s total GPU, 3.27s total wall, 478x 
Pass: Batch: 6.740982ms GPU, 3.22s total GPU, 3.22s total wall, 478x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 6.743611ms GPU, 6.771879ms CPU, 2.71s total GPU, 2.76s total wall, 402x 
Pass: Batch: 6.741181ms GPU, 2.71s total GPU, 2.71s total wall, 402x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 6.744303ms GPU, 6.772688ms CPU, 3.10s total GPU, 3.15s total wall, 460x 
Pass: Batch: 6.742179ms GPU, 3.10s total GPU, 3.10s total wall, 460x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 6.749769ms GPU, 6.776867ms CPU, 3.40s total GPU, 3.46s total wall, 504x 
Pass: Batch: 6.747071ms GPU, 3.40s total GPU, 3.40s total wall, 504x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.707548ms GPU, 1.732035ms CPU, 0.58s total GPU, 0.62s total wall, 342x 
Pass: Batch: 1.715724ms GPU, 0.59s total GPU, 0.59s total wall, 342x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.707424ms GPU, 1.732855ms CPU, 0.78s total GPU, 0.83s total wall, 458x 
Pass: Batch: 1.722782ms GPU, 0.79s total GPU, 0.79s total wall, 458x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.712284ms GPU, 1.736720ms CPU, 0.98s total GPU, 1.04s total wall, 572x 
Pass: Batch: 1.723809ms GPU, 0.99s total GPU, 0.99s total wall, 572x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.728517ms GPU, 1.752986ms CPU, 0.81s total GPU, 0.86s total wall, 466x 
Pass: Batch: 1.719681ms GPU, 0.80s total GPU, 0.80s total wall, 466x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 7.265195ms GPU, 7.290183ms CPU, 2.24s total GPU, 2.27s total wall, 308x 
Pass: Batch: 7.257194ms GPU, 2.24s total GPU, 2.24s total wall, 308x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 7.260433ms GPU, 7.285472ms CPU, 3.86s total GPU, 3.92s total wall, 532x 
Pass: Batch: 7.258732ms GPU, 3.86s total GPU, 3.86s total wall, 532x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 7.261120ms GPU, 7.286771ms CPU, 2.35s total GPU, 2.39s total wall, 324x 
Pass: Batch: 7.258735ms GPU, 2.35s total GPU, 2.35s total wall, 324x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 7.261335ms GPU, 7.287151ms CPU, 2.51s total GPU, 2.55s total wall, 346x 
Pass: Batch: 7.252560ms GPU, 2.51s total GPU, 2.51s total wall, 346x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.487728ms GPU, 1.512733ms CPU, 1.99s total GPU, 2.14s total wall, 1340x 
Pass: Batch: 1.512223ms GPU, 2.03s total GPU, 2.03s total wall, 1340x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.499774ms GPU, 1.524691ms CPU, 0.50s total GPU, 0.54s total wall, 334x 
Pass: Batch: 1.515836ms GPU, 0.53s total GPU, 0.53s total wall, 350x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.499478ms GPU, 1.524574ms CPU, 1.17s total GPU, 1.25s total wall, 778x 
Pass: Batch: 1.510749ms GPU, 1.18s total GPU, 1.18s total wall, 778x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.504516ms GPU, 1.529778ms CPU, 0.52s total GPU, 0.56s total wall, 344x 
Pass: Batch: 1.510991ms GPU, 0.53s total GPU, 0.53s total wall, 348x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.922061ms GPU, 14.947506ms CPU, 4.54s total GPU, 4.57s total wall, 304x 
Pass: Batch: 14.913546ms GPU, 4.53s total GPU, 4.53s total wall, 304x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.916826ms GPU, 14.942116ms CPU, 5.01s total GPU, 5.05s total wall, 336x 
Pass: Batch: 14.913954ms GPU, 5.01s total GPU, 5.01s total wall, 336x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.916765ms GPU, 14.942381ms CPU, 5.25s total GPU, 5.29s total wall, 352x 
Pass: Batch: 14.913894ms GPU, 5.25s total GPU, 5.25s total wall, 352x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.873609ms GPU, 14.903059ms CPU, 6.28s total GPU, 6.33s total wall, 422x 
Pass: Batch: 14.871773ms GPU, 6.28s total GPU, 6.28s total wall, 422x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 6.834722ms GPU, 6.863890ms CPU, 2.16s total GPU, 2.20s total wall, 316x 
Pass: Batch: 6.830511ms GPU, 2.16s total GPU, 2.16s total wall, 316x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 6.833492ms GPU, 6.862717ms CPU, 2.79s total GPU, 2.83s total wall, 408x 
Pass: Batch: 6.830607ms GPU, 2.79s total GPU, 2.79s total wall, 408x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 6.833684ms GPU, 6.861905ms CPU, 3.06s total GPU, 3.11s total wall, 448x 
Pass: Batch: 6.830556ms GPU, 3.06s total GPU, 3.06s total wall, 448x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 6.833515ms GPU, 6.861990ms CPU, 2.84s total GPU, 2.89s total wall, 416x 
Pass: Batch: 6.830599ms GPU, 2.84s total GPU, 2.84s total wall, 416x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 2.247301ms GPU, 2.272345ms CPU, 0.70s total GPU, 0.73s total wall, 312x 
Pass: Batch: 2.328084ms GPU, 0.73s total GPU, 0.73s total wall, 312x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 2.284246ms GPU, 2.309845ms CPU, 1.12s total GPU, 1.17s total wall, 490x 
Pass: Batch: 2.331337ms GPU, 1.14s total GPU, 1.14s total wall, 490x
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 2.332689ms GPU, 2.357661ms CPU, 2.22s total GPU, 2.31s total wall, 950x 
Pass: Batch: 2.363961ms GPU, 2.25s total GPU, 2.25s total wall, 950x
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 2.408563ms GPU, 2.433250ms CPU, 2.25s total GPU, 2.35s total wall, 936x 
Pass: Batch: 2.439342ms GPU, 2.28s total GPU, 2.28s total wall, 936x
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.304853ms GPU, 0.328708ms CPU, 0.15s total GPU, 0.21s total wall, 504x 
Pass: Batch: 0.299731ms GPU, 0.53s total GPU, 0.53s total wall, 1771x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.807857ms GPU, 1.832285ms CPU, 0.81s total GPU, 0.85s total wall, 448x 
Pass: Batch: 1.806359ms GPU, 0.81s total GPU, 0.81s total wall, 448x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 1.801494ms GPU, 1.825414ms CPU, 0.71s total GPU, 0.75s total wall, 396x 
Pass: Batch: 1.800062ms GPU, 0.71s total GPU, 0.71s total wall, 396x
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 1.801534ms GPU, 1.825737ms CPU, 0.90s total GPU, 0.95s total wall, 498x 
Pass: Batch: 1.800056ms GPU, 0.90s total GPU, 0.90s total wall, 498x
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 1.801540ms GPU, 1.825509ms CPU, 0.79s total GPU, 0.84s total wall, 440x 
Pass: Batch: 1.800113ms GPU, 0.79s total GPU, 0.79s total wall, 440x
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.301580ms GPU, 0.326834ms CPU, 0.18s total GPU, 0.24s total wall, 588x 
Pass: Batch: 0.296731ms GPU, 0.54s total GPU, 0.54s total wall, 1809x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 23.949440ms GPU, 23.975770ms CPU, 14.94s total GPU, 15.01s total wall, 624x 
Pass: Batch: 23.929190ms GPU, 14.93s total GPU, 14.93s total wall, 624x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 23.848301ms GPU, 23.875805ms CPU, 11.49s total GPU, 11.54s total wall, 482x 
Pass: Batch: 23.846712ms GPU, 11.49s total GPU, 11.49s total wall, 482x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 23.849006ms GPU, 23.875892ms CPU, 7.92s total GPU, 7.95s total wall, 332x 
Pass: Batch: 23.847030ms GPU, 7.92s total GPU, 7.92s total wall, 332x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.25e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 23.849184ms GPU, 23.875115ms CPU, 11.78s total GPU, 11.83s total wall, 494x 
Pass: Batch: 23.847539ms GPU, 11.78s total GPU, 11.78s total wall, 494x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.12e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 1.235108ms GPU, 1.260141ms CPU, 0.65s total GPU, 0.71s total wall, 530x 
Pass: Batch: 1.292707ms GPU, 0.69s total GPU, 0.69s total wall, 530x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 1.240814ms GPU, 1.265373ms CPU, 0.52s total GPU, 0.56s total wall, 416x 
Pass: Batch: 1.284139ms GPU, 0.54s total GPU, 0.54s total wall, 420x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 1.257579ms GPU, 1.282768ms CPU, 0.51s total GPU, 0.55s total wall, 406x 
Pass: Batch: 1.301859ms GPU, 0.54s total GPU, 0.54s total wall, 415x
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 1.296486ms GPU, 1.320797ms CPU, 0.63s total GPU, 0.67s total wall, 484x 
Pass: Batch: 1.359470ms GPU, 0.66s total GPU, 0.66s total wall, 484x
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.312209ms GPU, 0.337204ms CPU, 0.12s total GPU, 0.16s total wall, 390x 
Pass: Batch: 0.309162ms GPU, 0.54s total GPU, 0.54s total wall, 1760x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.436566ms GPU, 0.462561ms CPU, 0.15s total GPU, 0.18s total wall, 344x 
Pass: Batch: 0.443107ms GPU, 0.53s total GPU, 0.53s total wall, 1198x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 2.676535ms GPU, 2.701516ms CPU, 2.28s total GPU, 2.36s total wall, 852x 
Pass: Batch: 2.696430ms GPU, 2.30s total GPU, 2.30s total wall, 852x
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 3.738597ms GPU, 3.763429ms CPU, 2.50s total GPU, 2.56s total wall, 668x 
Pass: Batch: 3.759883ms GPU, 2.51s total GPU, 2.51s total wall, 668x
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 3.740847ms GPU, 3.766049ms CPU, 2.40s total GPU, 2.46s total wall, 642x 
Pass: Batch: 3.757152ms GPU, 2.41s total GPU, 2.41s total wall, 642x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.507686ms GPU, 2.532277ms CPU, 2.41s total GPU, 2.50s total wall, 960x 
Pass: Batch: 2.526766ms GPU, 2.43s total GPU, 2.43s total wall, 960x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.472984ms GPU, 2.499069ms CPU, 0.86s total GPU, 0.89s total wall, 346x 
Pass: Batch: 2.533643ms GPU, 0.88s total GPU, 0.88s total wall, 346x
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.512138ms GPU, 2.536936ms CPU, 2.39s total GPU, 2.48s total wall, 950x 
Pass: Batch: 2.535075ms GPU, 2.41s total GPU, 2.41s total wall, 950x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.24e-12
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.512754ms GPU, 2.537583ms CPU, 2.22s total GPU, 2.30s total wall, 882x 
Pass: Batch: 2.537705ms GPU, 2.24s total GPU, 2.24s total wall, 882x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.07e-12
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA GeForce RTX 4090

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    408x | 321.601 us | 1.76% | 296.823 us | 0.76% |   1.696T |   1765x | 301.767 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |    466x | 323.976 us | 2.40% | 297.325 us | 0.55% |   1.693T |   1766x | 311.473 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |    430x | 324.625 us | 2.34% | 298.381 us | 0.74% |   1.687T |   1753x | 305.628 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    402x | 324.293 us | 2.05% | 298.270 us | 0.73% |   1.687T |   1754x | 307.093 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    472x |   1.160 ms | 1.75% |   1.136 ms | 1.80% | 442.938G |    472x |   1.147 ms |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    700x |   1.159 ms | 1.11% |   1.134 ms | 0.94% | 443.796G |    700x |   1.151 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    494x |   1.155 ms | 1.04% |   1.131 ms | 0.97% | 445.173G |    494x |   1.154 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    480x |   1.149 ms | 1.11% |   1.124 ms | 1.11% | 447.634G |    480x |   1.156 ms |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    372x |   1.072 ms | 0.67% |   1.048 ms | 0.43% | 480.493G |    502x |   1.041 ms |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    460x |   1.067 ms | 0.17% |   1.043 ms | 0.04% | 482.351G |    502x |   1.041 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |    552x |   1.068 ms | 0.31% |   1.043 ms | 0.04% | 482.339G |    552x |   1.041 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |    418x |   1.067 ms | 0.55% |   1.043 ms | 0.04% | 482.363G |    502x |   1.041 ms |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |    446x | 219.131 us | 2.64% | 195.037 us | 0.65% |   2.581T |   2690x | 191.387 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    558x | 468.284 us | 4.10% | 443.635 us | 4.14% |   1.135T |   3063x | 438.418 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    514x | 979.972 us | 2.07% | 955.390 us | 1.99% | 526.818G |    550x | 954.162 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    438x |   1.313 ms | 0.57% |   1.288 ms | 0.19% | 390.893G |    438x |   1.287 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |    478x | 630.485 us | 1.02% | 605.744 us | 0.22% | 830.906G |    862x | 603.176 us |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |    466x | 629.688 us | 1.08% | 604.869 us | 0.09% | 832.108G |    862x | 603.262 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |    342x | 628.793 us | 0.78% | 604.393 us | 0.08% | 832.763G |    862x | 602.592 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |    350x | 628.868 us | 0.86% | 604.335 us | 0.08% | 832.844G |   2442x | 602.562 us |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    470x | 633.064 us | 1.59% | 608.368 us | 1.27% | 827.322G |    849x | 613.774 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    420x | 646.603 us | 1.64% | 621.952 us | 1.42% | 809.252G |    829x | 620.115 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    976x | 642.550 us | 1.59% | 617.753 us | 1.33% | 814.754G |    976x | 627.898 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    350x | 639.756 us | 1.11% | 615.668 us | 0.93% | 817.513G |    846x | 626.877 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    330x |   3.059 ms | 0.48% |   3.034 ms | 0.46% | 165.889G |    330x |   3.026 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    414x |   3.055 ms | 0.16% |   3.031 ms | 0.03% | 166.072G |    414x |   3.028 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    528x |   3.065 ms | 0.28% |   3.039 ms | 0.05% | 165.600G |    528x |   3.036 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    496x |   3.078 ms | 0.20% |   3.053 ms | 0.05% | 164.882G |    496x |   3.049 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    406x | 271.936 us | 2.11% | 247.309 us | 0.26% |   2.035T |   2106x | 245.252 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    810x | 526.013 us | 3.36% | 501.281 us | 3.45% |   1.004T |   1105x | 497.186 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    558x |   1.102 ms | 1.53% |   1.077 ms | 1.50% | 467.280G |    558x |   1.073 ms |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    548x |   1.491 ms | 0.54% |   1.466 ms | 0.45% | 343.286G |    548x |   1.467 ms |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform |    Native_FP64_Horner | 503316480 |    396x | 986.755 us | 0.92% | 961.369 us | 0.28% | 523.542G |    546x | 957.262 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |    388x | 982.422 us | 0.40% | 957.974 us | 0.05% | 525.397G |    546x | 955.206 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |    326x | 982.899 us | 0.72% | 957.985 us | 0.05% | 525.391G |    546x | 955.182 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |    482x | 983.071 us | 0.90% | 957.913 us | 0.05% | 525.430G |    547x | 955.201 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    546x |   1.153 ms | 0.35% |   1.129 ms | 0.25% | 445.725G |    546x |   1.146 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    312x |   1.157 ms | 0.41% |   1.133 ms | 0.37% | 444.413G |    463x |   1.141 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    354x |   1.161 ms | 0.70% |   1.136 ms | 0.45% | 443.107G |    461x |   1.144 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    374x |   1.165 ms | 0.86% |   1.140 ms | 0.69% | 441.663G |    460x |   1.149 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |    588x | 241.590 us | 2.16% | 217.490 us | 0.74% |   2.314T |   2402x | 214.240 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    564x | 499.480 us | 3.61% | 475.034 us | 3.63% |   1.060T |   1091x | 469.270 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    418x |   1.088 ms | 1.50% |   1.064 ms | 1.45% | 473.166G |    490x |   1.060 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    500x |   1.493 ms | 0.87% |   1.467 ms | 0.74% | 343.005G |    500x |   1.476 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    442x |   1.297 ms | 0.49% |   1.272 ms | 0.26% | 395.570G |    442x |   1.268 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    394x |   1.297 ms | 0.58% |   1.271 ms | 0.05% | 395.899G |    412x |   1.268 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    306x |   1.296 ms | 0.51% |   1.271 ms | 0.05% | 395.929G |    412x |   1.268 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    698x |   1.295 ms | 0.63% |   1.270 ms | 0.12% | 396.297G |    698x |   1.270 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |        TC_FP64_32lane | 503316480 |    520x | 519.261 us | 1.67% | 493.498 us | 0.28% |   1.020T |   1055x | 505.277 us |       1.06e-15 |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA GeForce RTX 4090

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |    Native_FP64_ZStream | 452984832 |    344x | 803.102 us | 0.92% | 777.899 us | 0.10% | 582.318G | 349.153 GB/s | 34.63% |    674x | 775.069 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    330x | 801.112 us | 0.74% | 776.578 us | 0.10% | 583.309G | 349.747 GB/s | 34.69% |    676x | 775.100 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    846x | 800.963 us | 0.99% | 775.924 us | 0.26% | 583.801G | 350.042 GB/s | 34.72% |    846x | 775.132 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    688x | 801.433 us | 1.03% | 776.302 us | 0.26% | 583.516G | 349.871 GB/s | 34.71% |    688x | 775.193 us |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    456x |   1.140 ms | 0.85% |   1.115 ms | 0.82% | 406.092G | 243.489 GB/s | 24.15% |    468x |   1.144 ms |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    384x |   1.140 ms | 0.90% |   1.116 ms | 0.86% | 405.901G | 243.375 GB/s | 24.14% |    468x |   1.139 ms |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    458x |   1.142 ms | 0.63% |   1.118 ms | 0.51% | 405.331G | 243.033 GB/s | 24.11% |    468x |   1.150 ms |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    392x |   1.141 ms | 0.74% |   1.117 ms | 0.69% | 405.644G | 243.221 GB/s | 24.13% |    468x |   1.141 ms |       1.10e-15 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    508x | 745.838 us | 0.81% | 721.727 us | 0.65% | 627.640G | 376.328 GB/s | 37.33% |    726x | 737.764 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    420x | 744.966 us | 1.02% | 719.988 us | 0.58% | 629.156G | 377.237 GB/s | 37.42% |    731x | 733.527 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    664x | 745.835 us | 0.79% | 721.545 us | 0.56% | 627.799G | 376.423 GB/s | 37.34% |    727x | 743.476 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    396x | 744.484 us | 1.15% | 719.300 us | 0.56% | 629.758G | 377.597 GB/s | 37.46% |    731x | 731.768 us |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    408x |   1.216 ms | 1.01% |   1.191 ms | 0.82% | 380.432G | 228.104 GB/s | 22.63% |    438x |   1.230 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    368x |   1.218 ms | 0.75% |   1.193 ms | 0.55% | 379.753G | 227.697 GB/s | 22.59% |    438x |   1.226 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    382x |   1.217 ms | 1.05% |   1.191 ms | 0.88% | 380.243G | 227.991 GB/s | 22.62% |    440x |   1.228 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    396x |   1.214 ms | 0.85% |   1.189 ms | 0.79% | 380.908G | 228.389 GB/s | 22.66% |    439x |   1.225 ms |       0.00e+00 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    324x | 363.425 us | 1.67% | 338.912 us | 0.68% |   1.337T | 801.404 GB/s | 79.50% |   1643x | 313.765 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    390x |   1.703 ms | 0.93% |   1.678 ms | 0.92% | 269.911G | 161.836 GB/s | 16.05% |    390x |   1.737 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    374x |   1.826 ms | 0.72% |   1.802 ms | 0.66% | 251.419G | 150.749 GB/s | 14.95% |    374x |   1.870 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |    440x |   1.824 ms | 0.83% |   1.800 ms | 0.79% | 251.687G | 150.909 GB/s | 14.97% |    440x |   1.870 ms |       0.00e+00 |    PASS |
|              Smooth |        TC_FP64_ZStream | 452984832 |    306x | 386.335 us | 0.85% | 362.818 us | 0.41% |   1.249T | 748.601 GB/s | 74.26% |   1472x | 362.049 us |       9.09e-16 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    486x | 412.947 us | 3.18% | 387.571 us | 2.53% |   1.169T | 700.791 GB/s | 69.52% |   1481x | 354.913 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    538x |   1.571 ms | 1.46% |   1.547 ms | 1.45% | 292.904G | 175.623 GB/s | 17.42% |    538x |   1.577 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |   1196x |   1.702 ms | 1.10% |   1.678 ms | 1.07% | 270.017G | 161.900 GB/s | 16.06% |   1196x |   1.694 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    550x |   1.690 ms | 0.91% |   1.666 ms | 0.88% | 271.960G | 163.065 GB/s | 16.18% |    550x |   1.698 ms |       0.00e+00 |    PASS |

## bench_nbody

### [0] NVIDIA GeForce RTX 4090

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|-------------|---------|
|             Uniform |      BFP64_Cubic_58b |    268435456 |    930x |  1.426 ms | 1.23% |  1.398 ms | 1.22% | 192.064G |    930x |  1.415 ms |       8.98e+00 |    3.95e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    864x |  3.225 ms | 2.70% |  3.197 ms | 2.71% |  83.956G |    864x |  3.188 ms |       8.99e+00 |    2.57e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    900x |  6.359 ms | 1.13% |  6.332 ms | 1.13% |  42.396G |    900x |  6.334 ms |       9.75e+00 |    3.48e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    480x |  6.827 ms | 0.87% |  6.799 ms | 0.87% |  39.482G |    480x |  6.823 ms |       7.62e+00 |    1.26e-11 |    PASS |
|             Uniform |       BFP64_DualPipe |    268435456 |    504x |  1.523 ms | 1.02% |  1.495 ms | 0.93% | 179.517G |    504x |  1.509 ms |       8.87e+00 |    1.35e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    938x |  3.180 ms | 2.13% |  3.153 ms | 2.15% |  85.129G |    938x |  3.149 ms |       9.01e+00 |    2.25e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    908x |  6.489 ms | 0.68% |  6.462 ms | 0.67% |  41.542G |    908x |  6.459 ms |       8.04e+00 |    3.01e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    520x |  7.039 ms | 0.27% |  7.012 ms | 0.26% |  38.282G |    520x |  7.017 ms |       6.40e+00 |    1.29e-11 |    PASS |
|             Uniform |         uFP64_SplitK |    268435456 |    478x |  6.760 ms | 0.55% |  6.732 ms | 0.54% |  39.875G |    478x |  6.741 ms |       6.66e+00 |    3.16e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    402x |  6.772 ms | 0.13% |  6.744 ms | 0.06% |  39.806G |    402x |  6.741 ms |       1.76e+01 |    2.01e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    460x |  6.773 ms | 0.13% |  6.744 ms | 0.06% |  39.802G |    460x |  6.742 ms |       6.28e+00 |    1.39e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    504x |  6.777 ms | 0.08% |  6.750 ms | 0.05% |  39.770G |    504x |  6.747 ms |       6.14e+00 |    1.03e-11 |    PASS |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    342x |  1.732 ms | 0.74% |  1.708 ms | 0.69% | 157.205G |    342x |  1.716 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    458x |  1.733 ms | 0.72% |  1.707 ms | 0.59% | 157.217G |    458x |  1.723 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |    572x |  1.737 ms | 0.74% |  1.712 ms | 0.69% | 156.770G |    572x |  1.724 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |    466x |  1.753 ms | 0.30% |  1.729 ms | 0.05% | 155.298G |    466x |  1.720 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |    Native_FP64_Tiled |    268435456 |    308x |  7.290 ms | 0.41% |  7.265 ms | 0.40% |  36.948G |    308x |  7.257 ms |       9.66e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    532x |  7.285 ms | 0.06% |  7.260 ms | 0.01% |  36.972G |    532x |  7.259 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    324x |  7.287 ms | 0.09% |  7.261 ms | 0.01% |  36.969G |    324x |  7.259 ms |       9.96e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    346x |  7.287 ms | 0.09% |  7.261 ms | 0.01% |  36.968G |    346x |  7.253 ms |       8.43e+01 |    0.00e+00 |    PASS |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |   1340x |  1.513 ms | 1.39% |  1.488 ms | 1.34% | 180.433G |   1340x |  1.512 ms |       2.13e+03 |    5.56e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    334x |  1.525 ms | 0.57% |  1.500 ms | 0.42% | 178.984G |    350x |  1.516 ms |       3.43e+03 |    1.06e-10 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    778x |  1.525 ms | 0.58% |  1.499 ms | 0.38% | 179.019G |    778x |  1.511 ms |       2.06e+03 |    9.66e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    344x |  1.530 ms | 0.44% |  1.505 ms | 0.23% | 178.420G |    348x |  1.511 ms |       2.43e+03 |    2.29e-10 |    FAIL |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    304x | 14.948 ms | 0.28% | 14.922 ms | 0.28% |  17.989G |    304x | 14.914 ms |       1.65e+01 |    8.37e-12 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    336x | 14.942 ms | 0.05% | 14.917 ms | 0.01% |  17.995G |    336x | 14.914 ms |       1.90e+01 |    1.84e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    352x | 14.942 ms | 0.04% | 14.917 ms | 0.01% |  17.996G |    352x | 14.914 ms |       1.58e+01 |    1.89e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    422x | 14.903 ms | 0.07% | 14.874 ms | 0.02% |  18.048G |    422x | 14.872 ms |       1.76e+01 |    1.64e-11 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    316x |  6.864 ms | 0.13% |  6.835 ms | 0.06% |  39.275G |    316x |  6.831 ms |       7.61e+00 |    2.91e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    408x |  6.863 ms | 0.13% |  6.833 ms | 0.01% |  39.282G |    408x |  6.831 ms |       1.36e+01 |    2.31e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    448x |  6.862 ms | 0.08% |  6.834 ms | 0.01% |  39.281G |    448x |  6.831 ms |       6.28e+00 |    1.33e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    416x |  6.862 ms | 0.12% |  6.834 ms | 0.01% |  39.282G |    416x |  6.831 ms |       6.14e+00 |    9.50e-12 |    PASS |

## bench_fir64

### [0] NVIDIA GeForce RTX 4090

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |                uFP64 | 1073741824 |    312x |   2.272 ms | 0.60% |   2.247 ms | 0.54% | 477.792G | 119.448 GB/s | 11.85% |    312x |   2.328 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    490x |   2.310 ms | 1.50% |   2.284 ms | 1.48% | 470.064G | 117.516 GB/s | 11.66% |    490x |   2.331 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    950x |   2.358 ms | 1.57% |   2.333 ms | 1.56% | 460.302G | 115.076 GB/s | 11.42% |    950x |   2.364 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    936x |   2.433 ms | 1.52% |   2.409 ms | 1.53% | 445.802G | 111.451 GB/s | 11.06% |    936x |   2.439 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    504x | 328.708 us | 1.29% | 304.853 us | 0.48% |   3.522T | 880.543 GB/s | 87.35% |   1771x | 299.731 us |       8.88e-16 |    4.08e-10 |    PASS |
|              Smooth |          Native_FP64 | 1073741824 |    448x |   1.832 ms | 0.27% |   1.808 ms | 0.03% | 593.931G | 148.483 GB/s | 14.73% |    448x |   1.806 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    396x |   1.825 ms | 0.18% |   1.801 ms | 0.03% | 596.028G | 149.007 GB/s | 14.78% |    396x |   1.800 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    498x |   1.826 ms | 0.35% |   1.802 ms | 0.03% | 596.015G | 149.004 GB/s | 14.78% |    498x |   1.800 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    440x |   1.826 ms | 0.13% |   1.802 ms | 0.03% | 596.013G | 149.004 GB/s | 14.78% |    440x |   1.800 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    588x | 326.834 us | 2.59% | 301.580 us | 0.41% |   3.560T | 890.100 GB/s | 88.30% |   1809x | 296.731 us |       8.88e-16 |    4.08e-10 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    624x |  23.976 ms | 0.09% |  23.949 ms | 0.08% |  44.834G |  11.208 GB/s |  1.11% |    624x |  23.929 ms |       7.77e-16 |    5.11e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    482x |  23.876 ms | 0.04% |  23.848 ms | 0.00% |  45.024G |  11.256 GB/s |  1.12% |    482x |  23.847 ms |       6.69e-14 |    5.11e-11 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    530x |   1.260 ms | 0.88% |   1.235 ms | 0.84% | 869.351G | 217.338 GB/s | 21.56% |    530x |   1.293 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    416x |   1.265 ms | 0.97% |   1.241 ms | 0.91% | 865.353G | 216.339 GB/s | 21.46% |    420x |   1.284 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    406x |   1.283 ms | 0.93% |   1.258 ms | 0.81% | 853.817G | 213.455 GB/s | 21.17% |    415x |   1.302 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    484x |   1.321 ms | 0.82% |   1.296 ms | 0.80% | 828.194G | 207.049 GB/s | 20.54% |    484x |   1.359 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    390x | 337.204 us | 2.03% | 312.209 us | 1.07% |   3.439T | 859.796 GB/s | 85.29% |   1760x | 309.162 us |       8.88e-16 |    1.01e-10 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |    344x | 462.561 us | 1.73% | 436.566 us | 0.23% |   2.460T | 614.880 GB/s | 60.99% |   1198x | 443.107 us |       1.11e-15 |    2.73e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    852x |   2.702 ms | 1.32% |   2.677 ms | 1.32% | 401.169G | 100.292 GB/s |  9.95% |    852x |   2.696 ms |       1.11e-15 |    2.73e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    668x |   3.763 ms | 1.04% |   3.739 ms | 1.03% | 287.204G |  71.801 GB/s |  7.12% |    668x |   3.760 ms |       5.55e-16 |    1.36e-13 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    960x |   2.532 ms | 1.14% |   2.508 ms | 1.13% | 428.180G | 107.045 GB/s | 10.62% |    960x |   2.527 ms |       7.77e-16 |    5.10e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    346x |   2.499 ms | 0.61% |   2.473 ms | 0.56% | 434.189G | 108.547 GB/s | 10.77% |    346x |   2.534 ms |       6.68e-14 |    5.10e-11 |    PASS |
