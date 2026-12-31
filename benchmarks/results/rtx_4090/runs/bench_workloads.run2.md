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
Run:  [1/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 0.489267ms GPU, 0.514321ms CPU, 0.27s total GPU, 0.33s total wall, 550x 
Pass: Batch: 0.499089ms GPU, 0.53s total GPU, 0.53s total wall, 1064x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.197217ms GPU, 0.222699ms CPU, 0.08s total GPU, 0.11s total wall, 384x 
Pass: Batch: 0.196913ms GPU, 0.52s total GPU, 0.52s total wall, 2650x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.442192ms GPU, 0.467166ms CPU, 0.27s total GPU, 0.32s total wall, 600x 
Pass: Batch: 0.437600ms GPU, 0.54s total GPU, 0.54s total wall, 1229x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 0.955569ms GPU, 0.980315ms CPU, 0.66s total GPU, 0.72s total wall, 690x 
Pass: Batch: 0.955094ms GPU, 0.66s total GPU, 0.66s total wall, 690x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.288786ms GPU, 1.315142ms CPU, 0.66s total GPU, 0.71s total wall, 512x 
Pass: Batch: 1.289620ms GPU, 0.66s total GPU, 0.66s total wall, 512x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.216231ms GPU, 0.239978ms CPU, 0.10s total GPU, 0.14s total wall, 444x 
Pass: Batch: 0.214541ms GPU, 0.52s total GPU, 0.52s total wall, 2413x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 0.476401ms GPU, 0.501167ms CPU, 0.28s total GPU, 0.33s total wall, 588x 
Pass: Batch: 0.469309ms GPU, 0.55s total GPU, 0.55s total wall, 1173x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 1.063661ms GPU, 1.088467ms CPU, 0.83s total GPU, 0.91s total wall, 784x 
Pass: Batch: 1.058794ms GPU, 0.83s total GPU, 0.83s total wall, 784x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 1.467039ms GPU, 1.492180ms CPU, 1.01s total GPU, 1.08s total wall, 690x 
Pass: Batch: 1.480012ms GPU, 1.02s total GPU, 1.02s total wall, 690x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.248080ms GPU, 0.272488ms CPU, 0.12s total GPU, 0.17s total wall, 498x 
Pass: Batch: 0.244913ms GPU, 0.52s total GPU, 0.52s total wall, 2106x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 0.500749ms GPU, 0.525877ms CPU, 0.31s total GPU, 0.36s total wall, 610x 
Pass: Batch: 0.496626ms GPU, 1.47s total GPU, 1.47s total wall, 2958x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 1.077389ms GPU, 1.102129ms CPU, 0.70s total GPU, 0.76s total wall, 646x 
Pass: Batch: 1.075829ms GPU, 0.69s total GPU, 0.70s total wall, 646x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 1.466831ms GPU, 1.491935ms CPU, 0.49s total GPU, 0.52s total wall, 336x 
Pass: Batch: 1.465953ms GPU, 0.52s total GPU, 0.52s total wall, 358x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 3.029137ms GPU, 3.054492ms CPU, 0.94s total GPU, 0.97s total wall, 310x 
Pass: Batch: 3.026402ms GPU, 0.94s total GPU, 0.94s total wall, 310x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 3.030736ms GPU, 3.055183ms CPU, 0.96s total GPU, 0.99s total wall, 316x 
Pass: Batch: 3.028036ms GPU, 0.96s total GPU, 0.96s total wall, 316x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 3.039057ms GPU, 3.064316ms CPU, 1.51s total GPU, 1.56s total wall, 498x 
Pass: Batch: 3.036230ms GPU, 1.51s total GPU, 1.51s total wall, 498x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 3.052553ms GPU, 3.077733ms CPU, 2.06s total GPU, 2.13s total wall, 674x 
Pass: Batch: 3.049478ms GPU, 2.06s total GPU, 2.06s total wall, 674x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.271217ms GPU, 1.296530ms CPU, 0.55s total GPU, 0.60s total wall, 436x 
Pass: Batch: 1.267970ms GPU, 0.55s total GPU, 0.55s total wall, 436x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.270812ms GPU, 1.295426ms CPU, 0.47s total GPU, 0.51s total wall, 372x 
Pass: Batch: 1.272158ms GPU, 0.53s total GPU, 0.53s total wall, 413x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.272388ms GPU, 1.297045ms CPU, 0.44s total GPU, 0.48s total wall, 348x 
Pass: Batch: 1.267983ms GPU, 0.52s total GPU, 0.52s total wall, 412x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.270757ms GPU, 1.295815ms CPU, 0.47s total GPU, 0.50s total wall, 368x 
Pass: Batch: 1.269152ms GPU, 0.52s total GPU, 0.52s total wall, 413x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.299716ms GPU, 0.324829ms CPU, 0.11s total GPU, 0.14s total wall, 352x 
Pass: Batch: 0.308947ms GPU, 0.54s total GPU, 0.54s total wall, 1754x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.302976ms GPU, 0.328446ms CPU, 0.17s total GPU, 0.22s total wall, 546x 
Pass: Batch: 0.310505ms GPU, 0.54s total GPU, 0.54s total wall, 1730x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.299006ms GPU, 0.324255ms CPU, 0.12s total GPU, 0.17s total wall, 414x 
Pass: Batch: 0.311055ms GPU, 0.54s total GPU, 0.54s total wall, 1742x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.299198ms GPU, 0.325801ms CPU, 0.17s total GPU, 0.24s total wall, 584x 
Pass: Batch: 0.309082ms GPU, 0.54s total GPU, 0.54s total wall, 1742x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.616682ms GPU, 0.641143ms CPU, 0.22s total GPU, 0.26s total wall, 360x 
Pass: Batch: 0.604598ms GPU, 0.52s total GPU, 0.52s total wall, 860x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 0.606478ms GPU, 0.631211ms CPU, 0.20s total GPU, 0.23s total wall, 328x 
Pass: Batch: 0.604564ms GPU, 0.52s total GPU, 0.52s total wall, 860x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 0.606449ms GPU, 0.631377ms CPU, 0.25s total GPU, 0.29s total wall, 408x 
Pass: Batch: 0.604559ms GPU, 0.52s total GPU, 0.52s total wall, 859x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 0.606545ms GPU, 0.631110ms CPU, 0.19s total GPU, 0.22s total wall, 318x 
Pass: Batch: 0.604532ms GPU, 0.52s total GPU, 0.52s total wall, 860x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 1.118268ms GPU, 1.142905ms CPU, 0.57s total GPU, 0.63s total wall, 514x 
Pass: Batch: 1.158439ms GPU, 0.60s total GPU, 0.60s total wall, 514x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 1.123455ms GPU, 1.147760ms CPU, 0.46s total GPU, 0.50s total wall, 412x 
Pass: Batch: 1.164401ms GPU, 0.54s total GPU, 0.54s total wall, 462x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 1.137461ms GPU, 1.162490ms CPU, 0.95s total GPU, 1.03s total wall, 832x 
Pass: Batch: 1.154842ms GPU, 0.96s total GPU, 0.96s total wall, 832x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 1.137853ms GPU, 1.163186ms CPU, 0.97s total GPU, 1.06s total wall, 856x 
Pass: Batch: 1.152071ms GPU, 0.99s total GPU, 0.99s total wall, 856x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.617819ms GPU, 0.642236ms CPU, 0.35s total GPU, 0.41s total wall, 566x 
Pass: Batch: 0.623463ms GPU, 0.54s total GPU, 0.54s total wall, 869x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.615612ms GPU, 0.640082ms CPU, 0.26s total GPU, 0.30s total wall, 420x 
Pass: Batch: 0.621420ms GPU, 0.52s total GPU, 0.52s total wall, 842x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.623332ms GPU, 0.648546ms CPU, 0.29s total GPU, 0.33s total wall, 462x 
Pass: Batch: 0.624708ms GPU, 0.52s total GPU, 0.52s total wall, 831x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.622372ms GPU, 0.647265ms CPU, 0.34s total GPU, 0.40s total wall, 552x 
Pass: Batch: 0.628130ms GPU, 0.52s total GPU, 0.52s total wall, 833x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 1.141935ms GPU, 1.166823ms CPU, 0.82s total GPU, 0.89s total wall, 716x 
Pass: Batch: 1.151940ms GPU, 0.82s total GPU, 0.82s total wall, 716x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 1.138922ms GPU, 1.164750ms CPU, 0.38s total GPU, 0.42s total wall, 336x 
Pass: Batch: 1.148297ms GPU, 0.53s total GPU, 0.53s total wall, 459x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 1.138119ms GPU, 1.163057ms CPU, 0.52s total GPU, 0.56s total wall, 454x 
Pass: Batch: 1.155416ms GPU, 0.53s total GPU, 0.53s total wall, 461x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 1.144788ms GPU, 1.170091ms CPU, 0.39s total GPU, 0.42s total wall, 338x 
Pass: Batch: 1.154317ms GPU, 0.53s total GPU, 0.53s total wall, 457x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 1.050551ms GPU, 1.074918ms CPU, 0.37s total GPU, 0.40s total wall, 350x 
Pass: Batch: 1.043309ms GPU, 0.52s total GPU, 0.52s total wall, 501x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 1.045582ms GPU, 1.069485ms CPU, 0.44s total GPU, 0.49s total wall, 424x 
Pass: Batch: 1.043389ms GPU, 0.52s total GPU, 0.52s total wall, 501x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 1.045482ms GPU, 1.069239ms CPU, 0.46s total GPU, 0.50s total wall, 438x 
Pass: Batch: 1.043380ms GPU, 0.52s total GPU, 0.52s total wall, 501x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 1.045650ms GPU, 1.070151ms CPU, 0.49s total GPU, 0.54s total wall, 468x 
Pass: Batch: 1.043440ms GPU, 0.52s total GPU, 0.52s total wall, 501x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 0.959944ms GPU, 0.984450ms CPU, 0.31s total GPU, 0.34s total wall, 318x 
Pass: Batch: 0.957639ms GPU, 0.52s total GPU, 0.52s total wall, 545x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 0.958091ms GPU, 0.983029ms CPU, 0.30s total GPU, 0.33s total wall, 310x 
Pass: Batch: 0.955229ms GPU, 0.52s total GPU, 0.52s total wall, 547x
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 0.957975ms GPU, 0.982785ms CPU, 0.35s total GPU, 0.39s total wall, 366x 
Pass: Batch: 0.955222ms GPU, 0.52s total GPU, 0.52s total wall, 547x
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 0.957918ms GPU, 0.982625ms CPU, 0.29s total GPU, 0.32s total wall, 302x 
Pass: Batch: 0.955192ms GPU, 0.52s total GPU, 0.52s total wall, 547x
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.362717ms GPU, 0.387041ms CPU, 0.22s total GPU, 0.27s total wall, 598x 
Pass: Batch: 0.361708ms GPU, 0.53s total GPU, 0.53s total wall, 1472x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.387906ms GPU, 0.413017ms CPU, 0.20s total GPU, 0.24s total wall, 504x 
Pass: Batch: 0.355209ms GPU, 0.53s total GPU, 0.53s total wall, 1485x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 1.554210ms GPU, 1.579388ms CPU, 1.37s total GPU, 1.45s total wall, 882x 
Pass: Batch: 1.571271ms GPU, 1.39s total GPU, 1.39s total wall, 882x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 1.657900ms GPU, 1.682449ms CPU, 0.85s total GPU, 0.90s total wall, 512x 
Pass: Batch: 1.699454ms GPU, 0.87s total GPU, 0.87s total wall, 512x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.658195ms GPU, 1.682875ms CPU, 0.68s total GPU, 0.72s total wall, 410x 
Pass: Batch: 1.699201ms GPU, 0.70s total GPU, 0.70s total wall, 410x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.339347ms GPU, 0.364013ms CPU, 0.19s total GPU, 0.25s total wall, 566x 
Pass: Batch: 0.313656ms GPU, 0.52s total GPU, 0.52s total wall, 1642x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.702899ms GPU, 1.727928ms CPU, 1.63s total GPU, 1.72s total wall, 958x 
Pass: Batch: 1.731709ms GPU, 1.66s total GPU, 1.66s total wall, 958x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.802265ms GPU, 1.826501ms CPU, 0.68s total GPU, 0.71s total wall, 376x 
Pass: Batch: 1.872419ms GPU, 0.70s total GPU, 0.70s total wall, 376x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 1.838516ms GPU, 1.865170ms CPU, 2.14s total GPU, 2.25s total wall, 1162x 
Pass: Batch: 1.866064ms GPU, 2.17s total GPU, 2.17s total wall, 1162x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.121544ms GPU, 1.146445ms CPU, 0.63s total GPU, 0.69s total wall, 566x 
Pass: Batch: 1.167199ms GPU, 0.66s total GPU, 0.66s total wall, 566x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.120115ms GPU, 1.144927ms CPU, 0.48s total GPU, 0.52s total wall, 428x 
Pass: Batch: 1.149727ms GPU, 0.53s total GPU, 0.53s total wall, 465x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.122237ms GPU, 1.147626ms CPU, 0.54s total GPU, 0.59s total wall, 484x 
Pass: Batch: 1.155349ms GPU, 0.56s total GPU, 0.56s total wall, 484x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.119614ms GPU, 1.144489ms CPU, 0.53s total GPU, 0.57s total wall, 470x 
Pass: Batch: 1.152752ms GPU, 0.54s total GPU, 0.54s total wall, 470x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.720110ms GPU, 0.744889ms CPU, 0.28s total GPU, 0.32s total wall, 388x 
Pass: Batch: 0.731608ms GPU, 0.53s total GPU, 0.53s total wall, 729x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.721459ms GPU, 0.745137ms CPU, 0.36s total GPU, 0.40s total wall, 496x 
Pass: Batch: 0.736666ms GPU, 0.53s total GPU, 0.53s total wall, 725x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.719905ms GPU, 0.745265ms CPU, 0.29s total GPU, 0.33s total wall, 408x 
Pass: Batch: 0.733080ms GPU, 0.53s total GPU, 0.53s total wall, 726x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.721071ms GPU, 0.746022ms CPU, 0.25s total GPU, 0.28s total wall, 346x 
Pass: Batch: 0.732341ms GPU, 0.53s total GPU, 0.53s total wall, 726x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 1.193557ms GPU, 1.218467ms CPU, 0.39s total GPU, 0.42s total wall, 326x 
Pass: Batch: 1.217379ms GPU, 0.53s total GPU, 0.53s total wall, 438x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 1.192746ms GPU, 1.218056ms CPU, 0.40s total GPU, 0.43s total wall, 332x 
Pass: Batch: 1.218738ms GPU, 0.53s total GPU, 0.53s total wall, 438x
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 1.192373ms GPU, 1.217146ms CPU, 0.44s total GPU, 0.47s total wall, 368x 
Pass: Batch: 1.222553ms GPU, 0.54s total GPU, 0.54s total wall, 438x
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 1.188065ms GPU, 1.212748ms CPU, 0.43s total GPU, 0.47s total wall, 364x 
Pass: Batch: 1.219053ms GPU, 0.54s total GPU, 0.54s total wall, 440x
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.777792ms GPU, 0.802525ms CPU, 0.28s total GPU, 0.32s total wall, 364x 
Pass: Batch: 0.775170ms GPU, 0.52s total GPU, 0.52s total wall, 673x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 0.776309ms GPU, 0.800784ms CPU, 0.46s total GPU, 0.52s total wall, 598x 
Pass: Batch: 0.775099ms GPU, 0.52s total GPU, 0.52s total wall, 672x
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 0.777688ms GPU, 0.803218ms CPU, 0.42s total GPU, 0.47s total wall, 536x 
Pass: Batch: 0.775148ms GPU, 0.52s total GPU, 0.52s total wall, 672x
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 0.776746ms GPU, 0.801379ms CPU, 0.26s total GPU, 0.30s total wall, 340x 
Pass: Batch: 0.775179ms GPU, 0.52s total GPU, 0.52s total wall, 670x
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.490474ms GPU, 1.517632ms CPU, 1.36s total GPU, 1.46s total wall, 912x 
Pass: Batch: 1.504002ms GPU, 1.37s total GPU, 1.37s total wall, 912x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 3.152044ms GPU, 3.179615ms CPU, 2.96s total GPU, 3.06s total wall, 940x 
Pass: Batch: 3.147558ms GPU, 2.96s total GPU, 2.96s total wall, 940x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 6.463556ms GPU, 6.491634ms CPU, 6.23s total GPU, 6.33s total wall, 964x 
Pass: Batch: 6.460847ms GPU, 6.23s total GPU, 6.23s total wall, 964x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 6.992086ms GPU, 7.019943ms CPU, 3.19s total GPU, 3.24s total wall, 456x 
Pass: Batch: 6.992654ms GPU, 3.19s total GPU, 3.19s total wall, 456x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.391582ms GPU, 1.418214ms CPU, 0.49s total GPU, 0.53s total wall, 354x 
Pass: Batch: 1.421724ms GPU, 0.53s total GPU, 0.53s total wall, 376x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 3.200025ms GPU, 3.228100ms CPU, 2.57s total GPU, 2.66s total wall, 804x 
Pass: Batch: 3.197044ms GPU, 2.57s total GPU, 2.57s total wall, 804x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 6.333572ms GPU, 6.361352ms CPU, 6.68s total GPU, 6.79s total wall, 1054x 
Pass: Batch: 6.335209ms GPU, 6.68s total GPU, 6.68s total wall, 1054x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 6.780252ms GPU, 6.808058ms CPU, 2.22s total GPU, 2.26s total wall, 328x 
Pass: Batch: 6.787116ms GPU, 2.23s total GPU, 2.23s total wall, 328x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.927227ms GPU, 14.953809ms CPU, 7.67s total GPU, 7.73s total wall, 514x 
Pass: Batch: 14.914938ms GPU, 7.67s total GPU, 7.67s total wall, 514x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.917393ms GPU, 14.943719ms CPU, 5.40s total GPU, 5.44s total wall, 362x 
Pass: Batch: 14.915638ms GPU, 5.40s total GPU, 5.40s total wall, 362x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.917043ms GPU, 14.942064ms CPU, 5.64s total GPU, 5.68s total wall, 378x 
Pass: Batch: 14.914302ms GPU, 5.64s total GPU, 5.64s total wall, 378x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.916861ms GPU, 14.942562ms CPU, 7.04s total GPU, 7.09s total wall, 472x 
Pass: Batch: 14.915452ms GPU, 7.04s total GPU, 7.04s total wall, 472x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.468920ms GPU, 1.492977ms CPU, 0.61s total GPU, 0.65s total wall, 412x 
Pass: Batch: 1.517041ms GPU, 0.63s total GPU, 0.63s total wall, 412x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.497144ms GPU, 1.521924ms CPU, 1.10s total GPU, 1.18s total wall, 732x 
Pass: Batch: 1.507777ms GPU, 1.10s total GPU, 1.10s total wall, 732x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.498263ms GPU, 1.523345ms CPU, 0.88s total GPU, 0.94s total wall, 588x 
Pass: Batch: 1.511992ms GPU, 0.89s total GPU, 0.89s total wall, 588x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.499455ms GPU, 1.525388ms CPU, 1.17s total GPU, 1.25s total wall, 778x 
Pass: Batch: 1.511575ms GPU, 1.18s total GPU, 1.18s total wall, 778x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.711195ms GPU, 1.738303ms CPU, 0.54s total GPU, 0.57s total wall, 314x 
Pass: Batch: 1.704875ms GPU, 0.54s total GPU, 0.54s total wall, 314x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.707736ms GPU, 1.734776ms CPU, 0.62s total GPU, 0.66s total wall, 362x 
Pass: Batch: 1.704867ms GPU, 0.62s total GPU, 0.62s total wall, 362x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.707711ms GPU, 1.735506ms CPU, 1.14s total GPU, 1.21s total wall, 666x 
Pass: Batch: 1.705386ms GPU, 1.14s total GPU, 1.14s total wall, 666x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.707743ms GPU, 1.734343ms CPU, 0.87s total GPU, 0.93s total wall, 512x 
Pass: Batch: 1.704896ms GPU, 0.87s total GPU, 0.87s total wall, 512x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 6.679320ms GPU, 6.707834ms CPU, 2.20s total GPU, 2.24s total wall, 330x 
Pass: Batch: 6.680356ms GPU, 2.20s total GPU, 2.20s total wall, 330x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 6.685131ms GPU, 6.713451ms CPU, 5.25s total GPU, 5.34s total wall, 786x 
Pass: Batch: 6.686863ms GPU, 5.26s total GPU, 5.26s total wall, 786x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 6.692681ms GPU, 6.720926ms CPU, 3.49s total GPU, 3.55s total wall, 522x 
Pass: Batch: 6.683903ms GPU, 3.49s total GPU, 3.49s total wall, 522x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 6.694961ms GPU, 6.723329ms CPU, 4.30s total GPU, 4.37s total wall, 642x 
Pass: Batch: 6.734927ms GPU, 4.32s total GPU, 4.32s total wall, 642x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 6.856111ms GPU, 6.885031ms CPU, 2.11s total GPU, 2.15s total wall, 308x 
Pass: Batch: 6.845271ms GPU, 2.11s total GPU, 2.11s total wall, 308x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 6.833460ms GPU, 6.861867ms CPU, 3.46s total GPU, 3.51s total wall, 506x 
Pass: Batch: 6.830695ms GPU, 3.46s total GPU, 3.46s total wall, 506x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 6.833687ms GPU, 6.862398ms CPU, 2.60s total GPU, 2.64s total wall, 380x 
Pass: Batch: 6.830683ms GPU, 2.60s total GPU, 2.60s total wall, 380x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 6.833640ms GPU, 6.861556ms CPU, 2.46s total GPU, 2.50s total wall, 360x 
Pass: Batch: 6.830677ms GPU, 2.46s total GPU, 2.46s total wall, 360x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 7.243015ms GPU, 7.268929ms CPU, 3.53s total GPU, 3.59s total wall, 488x 
Pass: Batch: 7.240358ms GPU, 3.53s total GPU, 3.53s total wall, 488x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 7.242865ms GPU, 7.267989ms CPU, 5.30s total GPU, 5.38s total wall, 732x 
Pass: Batch: 7.240402ms GPU, 5.30s total GPU, 5.30s total wall, 732x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 7.242883ms GPU, 7.267787ms CPU, 3.23s total GPU, 3.28s total wall, 446x 
Pass: Batch: 7.240391ms GPU, 3.23s total GPU, 3.23s total wall, 446x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 7.242937ms GPU, 7.268859ms CPU, 3.26s total GPU, 3.31s total wall, 450x 
Pass: Batch: 7.240449ms GPU, 3.26s total GPU, 3.26s total wall, 450x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.304738ms GPU, 0.329468ms CPU, 0.11s total GPU, 0.15s total wall, 362x 
Pass: Batch: 0.299638ms GPU, 0.53s total GPU, 0.53s total wall, 1773x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.314196ms GPU, 0.339455ms CPU, 0.15s total GPU, 0.20s total wall, 482x 
Pass: Batch: 0.309221ms GPU, 0.52s total GPU, 0.52s total wall, 1679x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.301718ms GPU, 0.326643ms CPU, 0.16s total GPU, 0.22s total wall, 526x 
Pass: Batch: 0.296793ms GPU, 0.54s total GPU, 0.54s total wall, 1803x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.432763ms GPU, 0.457764ms CPU, 0.16s total GPU, 0.20s total wall, 370x 
Pass: Batch: 0.444307ms GPU, 0.54s total GPU, 0.54s total wall, 1223x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 2.671695ms GPU, 2.697425ms CPU, 2.31s total GPU, 2.39s total wall, 864x 
Pass: Batch: 2.693995ms GPU, 2.33s total GPU, 2.33s total wall, 864x
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 3.742608ms GPU, 3.768085ms CPU, 3.01s total GPU, 3.09s total wall, 804x 
Pass: Batch: 3.767223ms GPU, 3.03s total GPU, 3.03s total wall, 804x
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 3.748157ms GPU, 3.773633ms CPU, 2.91s total GPU, 2.98s total wall, 776x 
Pass: Batch: 3.773056ms GPU, 2.93s total GPU, 2.93s total wall, 776x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.510836ms GPU, 2.535721ms CPU, 2.98s total GPU, 3.09s total wall, 1186x 
Pass: Batch: 2.529847ms GPU, 3.00s total GPU, 3.00s total wall, 1186x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.507778ms GPU, 2.532398ms CPU, 2.50s total GPU, 2.59s total wall, 996x 
Pass: Batch: 2.526561ms GPU, 2.52s total GPU, 2.52s total wall, 996x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.514538ms GPU, 2.539245ms CPU, 2.37s total GPU, 2.47s total wall, 944x 
Pass: Batch: 2.536641ms GPU, 2.39s total GPU, 2.39s total wall, 944x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.24e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.488788ms GPU, 2.513331ms CPU, 0.94s total GPU, 0.97s total wall, 376x 
Pass: Batch: 2.534915ms GPU, 0.95s total GPU, 0.95s total wall, 376x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.07e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 23.975794ms GPU, 24.001671ms CPU, 10.98s total GPU, 11.03s total wall, 458x 
Pass: Batch: 23.941120ms GPU, 10.97s total GPU, 10.97s total wall, 458x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 23.847339ms GPU, 23.874174ms CPU, 12.64s total GPU, 12.69s total wall, 530x 
Pass: Batch: 23.845567ms GPU, 12.64s total GPU, 12.64s total wall, 530x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 23.847624ms GPU, 23.874895ms CPU, 8.73s total GPU, 8.77s total wall, 366x 
Pass: Batch: 23.846172ms GPU, 8.73s total GPU, 8.73s total wall, 366x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.25e-12
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 23.847619ms GPU, 23.874757ms CPU, 10.21s total GPU, 10.25s total wall, 428x 
Pass: Batch: 23.845857ms GPU, 10.21s total GPU, 10.21s total wall, 428x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.12e-12
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 1.230412ms GPU, 1.255990ms CPU, 0.39s total GPU, 0.42s total wall, 316x 
Pass: Batch: 1.259691ms GPU, 0.53s total GPU, 0.53s total wall, 424x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 1.242624ms GPU, 1.267821ms CPU, 0.53s total GPU, 0.57s total wall, 424x 
Pass: Batch: 1.282236ms GPU, 0.54s total GPU, 0.54s total wall, 424x
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 1.254261ms GPU, 1.279279ms CPU, 0.40s total GPU, 0.43s total wall, 320x 
Pass: Batch: 1.288204ms GPU, 0.54s total GPU, 0.54s total wall, 417x
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 1.295993ms GPU, 1.321395ms CPU, 0.46s total GPU, 0.49s total wall, 354x 
Pass: Batch: 1.335746ms GPU, 0.54s total GPU, 0.54s total wall, 403x
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 2.258097ms GPU, 2.283092ms CPU, 0.72s total GPU, 0.75s total wall, 318x 
Pass: Batch: 2.328615ms GPU, 0.74s total GPU, 0.74s total wall, 318x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 2.272256ms GPU, 2.297486ms CPU, 0.90s total GPU, 0.94s total wall, 398x 
Pass: Batch: 2.329320ms GPU, 0.93s total GPU, 0.93s total wall, 398x
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 2.295912ms GPU, 2.320321ms CPU, 0.79s total GPU, 0.83s total wall, 346x 
Pass: Batch: 2.367837ms GPU, 0.82s total GPU, 0.82s total wall, 346x
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 2.407863ms GPU, 2.433338ms CPU, 2.68s total GPU, 2.79s total wall, 1112x 
Pass: Batch: 2.440357ms GPU, 2.71s total GPU, 2.71s total wall, 1112x
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.808120ms GPU, 1.832775ms CPU, 1.20s total GPU, 1.27s total wall, 666x 
Pass: Batch: 1.806407ms GPU, 1.20s total GPU, 1.20s total wall, 666x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 1.801425ms GPU, 1.825422ms CPU, 0.97s total GPU, 1.02s total wall, 536x 
Pass: Batch: 1.800121ms GPU, 0.96s total GPU, 0.96s total wall, 536x
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 1.801574ms GPU, 1.825667ms CPU, 0.75s total GPU, 0.79s total wall, 414x 
Pass: Batch: 1.800031ms GPU, 0.75s total GPU, 0.75s total wall, 414x
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 1.801471ms GPU, 1.825500ms CPU, 0.75s total GPU, 0.79s total wall, 418x 
Pass: Batch: 1.800074ms GPU, 0.75s total GPU, 0.75s total wall, 418x
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA GeForce RTX 4090

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |        TC_FP64_32lane | 503316480 |    550x | 514.321 us | 1.39% | 489.267 us | 0.33% |   1.029T |   1064x | 499.089 us |       1.06e-15 |    1.06e-15 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |    384x | 222.699 us | 4.02% | 197.217 us | 0.53% |   2.552T |   2650x | 196.913 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    600x | 467.166 us | 4.12% | 442.192 us | 4.15% |   1.138T |   1229x | 437.600 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    690x | 980.315 us | 2.12% | 955.569 us | 2.09% | 526.719G |    690x | 955.094 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    512x |   1.315 ms | 0.63% |   1.289 ms | 0.06% | 390.535G |    512x |   1.290 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |    444x | 239.978 us | 1.62% | 216.231 us | 0.29% |   2.328T |   2413x | 214.541 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    588x | 501.167 us | 3.68% | 476.401 us | 3.58% |   1.056T |   1173x | 469.309 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    784x |   1.088 ms | 1.60% |   1.064 ms | 1.48% | 473.193G |    784x |   1.059 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    690x |   1.492 ms | 0.67% |   1.467 ms | 0.56% | 343.083G |    690x |   1.480 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    498x | 272.488 us | 2.03% | 248.080 us | 0.69% |   2.029T |   2106x | 244.913 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    610x | 525.877 us | 3.51% | 500.749 us | 3.46% |   1.005T |   2958x | 496.626 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    646x |   1.102 ms | 1.68% |   1.077 ms | 1.61% | 467.163G |    646x |   1.076 ms |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    336x |   1.492 ms | 0.72% |   1.467 ms | 0.53% | 343.132G |    358x |   1.466 ms |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    310x |   3.054 ms | 0.31% |   3.029 ms | 0.08% | 166.158G |    310x |   3.026 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    316x |   3.055 ms | 0.12% |   3.031 ms | 0.03% | 166.071G |    316x |   3.028 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    498x |   3.064 ms | 0.25% |   3.039 ms | 0.04% | 165.616G |    498x |   3.036 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    674x |   3.078 ms | 0.18% |   3.053 ms | 0.04% | 164.884G |    674x |   3.049 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    436x |   1.297 ms | 0.56% |   1.271 ms | 0.05% | 395.933G |    436x |   1.268 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    372x |   1.295 ms | 0.41% |   1.271 ms | 0.09% | 396.059G |    413x |   1.272 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    348x |   1.297 ms | 0.46% |   1.272 ms | 0.20% | 395.568G |    412x |   1.268 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    368x |   1.296 ms | 0.48% |   1.271 ms | 0.10% | 396.076G |    413x |   1.269 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    352x | 324.829 us | 1.73% | 299.716 us | 0.86% |   1.679T |   1754x | 308.947 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |    546x | 328.446 us | 2.61% | 302.976 us | 2.56% |   1.661T |   1730x | 310.505 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |    414x | 324.255 us | 1.77% | 299.006 us | 0.75% |   1.683T |   1742x | 311.055 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    584x | 325.801 us | 4.88% | 299.198 us | 0.76% |   1.682T |   1742x | 309.082 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |    360x | 641.143 us | 3.53% | 616.682 us | 3.62% | 816.168G |    860x | 604.598 us |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |    328x | 631.211 us | 0.84% | 606.478 us | 0.08% | 829.900G |    860x | 604.564 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |    408x | 631.377 us | 1.09% | 606.449 us | 0.08% | 829.940G |    859x | 604.559 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |    318x | 631.110 us | 0.79% | 606.545 us | 0.18% | 829.809G |    860x | 604.532 us |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    514x |   1.143 ms | 0.96% |   1.118 ms | 0.88% | 450.086G |    514x |   1.158 ms |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    412x |   1.148 ms | 0.63% |   1.123 ms | 0.57% | 448.008G |    462x |   1.164 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    832x |   1.162 ms | 1.61% |   1.137 ms | 1.54% | 442.491G |    832x |   1.155 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    856x |   1.163 ms | 2.40% |   1.138 ms | 1.45% | 442.339G |    856x |   1.152 ms |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    566x | 642.236 us | 2.80% | 617.819 us | 2.74% | 814.667G |    869x | 623.463 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    420x | 640.082 us | 1.66% | 615.612 us | 1.42% | 817.587G |    842x | 621.420 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    462x | 648.546 us | 1.66% | 623.332 us | 1.24% | 807.462G |    831x | 624.708 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    552x | 647.265 us | 1.52% | 622.372 us | 1.09% | 808.707G |    833x | 628.130 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    716x |   1.167 ms | 0.94% |   1.142 ms | 0.80% | 440.758G |    716x |   1.152 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    336x |   1.165 ms | 1.10% |   1.139 ms | 0.34% | 441.924G |    459x |   1.148 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    454x |   1.163 ms | 0.94% |   1.138 ms | 0.72% | 442.235G |    461x |   1.155 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    338x |   1.170 ms | 0.64% |   1.145 ms | 0.27% | 439.659G |    457x |   1.154 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    350x |   1.075 ms | 1.30% |   1.051 ms | 1.11% | 479.098G |    501x |   1.043 ms |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    424x |   1.069 ms | 0.37% |   1.046 ms | 0.05% | 481.374G |    501x |   1.043 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |    438x |   1.069 ms | 0.35% |   1.045 ms | 0.05% | 481.421G |    501x |   1.043 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |    468x |   1.070 ms | 0.48% |   1.046 ms | 0.05% | 481.343G |    501x |   1.043 ms |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |    Native_FP64_Horner | 503316480 |    318x | 984.450 us | 0.45% | 959.944 us | 0.06% | 524.319G |    545x | 957.639 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |    310x | 983.029 us | 0.53% | 958.091 us | 0.07% | 525.333G |    547x | 955.229 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |    366x | 982.785 us | 0.68% | 957.975 us | 0.05% | 525.396G |    547x | 955.222 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |    302x | 982.625 us | 0.50% | 957.918 us | 0.05% | 525.428G |    547x | 955.192 us |       0.00e+00 |    0.00e+00 |    PASS |

## bench_stencil27

### [0] NVIDIA GeForce RTX 4090

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |        TC_FP64_ZStream | 452984832 |    598x | 387.041 us | 1.42% | 362.717 us | 0.46% |   1.249T | 748.809 GB/s | 74.28% |   1472x | 361.708 us |       9.09e-16 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    504x | 413.017 us | 2.95% | 387.906 us | 2.49% |   1.168T | 700.185 GB/s | 69.46% |   1485x | 355.209 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    882x |   1.579 ms | 1.74% |   1.554 ms | 1.73% | 291.457G | 174.755 GB/s | 17.34% |    882x |   1.571 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |    512x |   1.682 ms | 0.61% |   1.658 ms | 0.55% | 273.228G | 163.825 GB/s | 16.25% |    512x |   1.699 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    410x |   1.683 ms | 0.56% |   1.658 ms | 0.42% | 273.179G | 163.796 GB/s | 16.25% |    410x |   1.699 ms |       0.00e+00 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    566x | 364.013 us | 1.66% | 339.347 us | 0.71% |   1.335T | 800.377 GB/s | 79.39% |   1642x | 313.656 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    958x |   1.728 ms | 1.64% |   1.703 ms | 1.59% | 266.008G | 159.496 GB/s | 15.82% |    958x |   1.732 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    376x |   1.827 ms | 0.96% |   1.802 ms | 0.96% | 251.342G | 150.702 GB/s | 14.95% |    376x |   1.872 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |   1162x |   1.865 ms | 1.81% |   1.839 ms | 1.62% | 246.386G | 147.731 GB/s | 14.65% |   1162x |   1.866 ms |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    566x |   1.146 ms | 0.87% |   1.122 ms | 0.67% | 403.894G | 242.171 GB/s | 24.02% |    566x |   1.167 ms |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    428x |   1.145 ms | 1.01% |   1.120 ms | 0.89% | 404.409G | 242.480 GB/s | 24.05% |    465x |   1.150 ms |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    484x |   1.148 ms | 0.97% |   1.122 ms | 0.74% | 403.645G | 242.022 GB/s | 24.01% |    484x |   1.155 ms |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    470x |   1.144 ms | 0.99% |   1.120 ms | 0.84% | 404.590G | 242.589 GB/s | 24.06% |    470x |   1.153 ms |       1.10e-15 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    388x | 744.889 us | 0.94% | 720.110 us | 0.47% | 629.050G | 377.173 GB/s | 37.41% |    729x | 731.608 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    496x | 745.137 us | 0.73% | 721.459 us | 0.64% | 627.873G | 376.467 GB/s | 37.34% |    725x | 736.666 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    408x | 745.265 us | 1.46% | 719.905 us | 0.58% | 629.228G | 377.280 GB/s | 37.43% |    726x | 733.080 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    346x | 746.022 us | 1.27% | 721.071 us | 0.60% | 628.211G | 376.670 GB/s | 37.36% |    726x | 732.341 us |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    326x |   1.218 ms | 0.84% |   1.194 ms | 0.70% | 379.525G | 227.560 GB/s | 22.57% |    438x |   1.217 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    332x |   1.218 ms | 0.93% |   1.193 ms | 0.71% | 379.783G | 227.715 GB/s | 22.59% |    438x |   1.219 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    368x |   1.217 ms | 1.06% |   1.192 ms | 0.98% | 379.902G | 227.786 GB/s | 22.60% |    438x |   1.223 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    364x |   1.213 ms | 1.14% |   1.188 ms | 0.97% | 381.280G | 228.612 GB/s | 22.68% |    440x |   1.219 ms |       0.00e+00 |    PASS |
|              Smooth |    Native_FP64_ZStream | 452984832 |    364x | 802.525 us | 0.83% | 777.792 us | 0.10% | 582.398G | 349.201 GB/s | 34.64% |    673x | 775.170 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    598x | 800.784 us | 0.72% | 776.309 us | 0.26% | 583.511G | 349.868 GB/s | 34.71% |    672x | 775.099 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    536x | 803.218 us | 0.95% | 777.688 us | 0.15% | 582.476G | 349.248 GB/s | 34.64% |    672x | 775.148 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    340x | 801.379 us | 0.89% | 776.746 us | 0.15% | 583.183G | 349.671 GB/s | 34.69% |    670x | 775.179 us |       0.00e+00 |    PASS |

## bench_nbody

### [0] NVIDIA GeForce RTX 4090

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|-------------|---------|
|             Uniform |       BFP64_DualPipe |    268435456 |    912x |  1.518 ms | 0.88% |  1.490 ms | 0.83% | 180.101G |    912x |  1.504 ms |       8.87e+00 |    1.30e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    940x |  3.180 ms | 2.14% |  3.152 ms | 2.16% |  85.162G |    940x |  3.148 ms |       9.61e+00 |    2.25e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    964x |  6.492 ms | 0.72% |  6.464 ms | 0.72% |  41.531G |    964x |  6.461 ms |       7.19e+00 |    2.95e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    456x |  7.020 ms | 0.22% |  6.992 ms | 0.21% |  38.391G |    456x |  6.993 ms |       6.40e+00 |    1.28e-11 |    PASS |
|             Uniform |      BFP64_Cubic_58b |    268435456 |    354x |  1.418 ms | 0.36% |  1.392 ms | 0.35% | 192.900G |    376x |  1.422 ms |       8.98e+00 |    3.95e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    804x |  3.228 ms | 2.53% |  3.200 ms | 2.55% |  83.885G |    804x |  3.197 ms |       8.99e+00 |    2.57e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |   1054x |  6.361 ms | 1.06% |  6.334 ms | 1.07% |  42.383G |   1054x |  6.335 ms |       7.41e+00 |    3.85e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    328x |  6.808 ms | 0.32% |  6.780 ms | 0.31% |  39.591G |    328x |  6.787 ms |       7.62e+00 |    1.29e-11 |    PASS |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    514x | 14.954 ms | 0.18% | 14.927 ms | 0.17% |  17.983G |    514x | 14.915 ms |       1.65e+01 |    8.37e-12 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    362x | 14.944 ms | 0.04% | 14.917 ms | 0.01% |  17.995G |    362x | 14.916 ms |       1.90e+01 |    1.84e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    378x | 14.942 ms | 0.04% | 14.917 ms | 0.01% |  17.995G |    378x | 14.914 ms |       1.58e+01 |    1.89e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    472x | 14.943 ms | 0.04% | 14.917 ms | 0.01% |  17.995G |    472x | 14.915 ms |       1.76e+01 |    1.64e-11 |    PASS |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    412x |  1.493 ms | 0.43% |  1.469 ms | 0.39% | 182.743G |    412x |  1.517 ms |       2.13e+03 |    5.56e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    732x |  1.522 ms | 0.97% |  1.497 ms | 0.90% | 179.298G |    732x |  1.508 ms |       3.43e+03 |    1.06e-10 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    588x |  1.523 ms | 0.61% |  1.498 ms | 0.51% | 179.164G |    588x |  1.512 ms |       2.06e+03 |    9.66e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    778x |  1.525 ms | 0.68% |  1.499 ms | 0.54% | 179.022G |    778x |  1.512 ms |       2.43e+03 |    2.29e-10 |    FAIL |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    314x |  1.738 ms | 0.96% |  1.711 ms | 0.86% | 156.870G |    314x |  1.705 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    362x |  1.735 ms | 0.53% |  1.708 ms | 0.03% | 157.188G |    362x |  1.705 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |    666x |  1.736 ms | 0.63% |  1.708 ms | 0.04% | 157.190G |    666x |  1.705 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |    512x |  1.734 ms | 0.50% |  1.708 ms | 0.03% | 157.187G |    512x |  1.705 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |         uFP64_SplitK |    268435456 |    330x |  6.708 ms | 0.18% |  6.679 ms | 0.16% |  40.189G |    330x |  6.680 ms |       6.66e+00 |    3.16e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    786x |  6.713 ms | 0.24% |  6.685 ms | 0.22% |  40.154G |    786x |  6.687 ms |       1.76e+01 |    2.01e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    522x |  6.721 ms | 0.32% |  6.693 ms | 0.31% |  40.109G |    522x |  6.684 ms |       6.28e+00 |    1.39e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    642x |  6.723 ms | 0.28% |  6.695 ms | 0.27% |  40.095G |    642x |  6.735 ms |       6.14e+00 |    1.03e-11 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    308x |  6.885 ms | 0.47% |  6.856 ms | 0.45% |  39.153G |    308x |  6.845 ms |       7.61e+00 |    2.91e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    506x |  6.862 ms | 0.12% |  6.833 ms | 0.01% |  39.283G |    506x |  6.831 ms |       1.36e+01 |    2.31e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    380x |  6.862 ms | 0.11% |  6.834 ms | 0.01% |  39.281G |    380x |  6.831 ms |       6.28e+00 |    1.33e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    360x |  6.862 ms | 0.06% |  6.834 ms | 0.01% |  39.281G |    360x |  6.831 ms |       6.14e+00 |    9.50e-12 |    PASS |
|             Uniform |    Native_FP64_Tiled |    268435456 |    488x |  7.269 ms | 0.09% |  7.243 ms | 0.01% |  37.061G |    488x |  7.240 ms |       9.66e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    732x |  7.268 ms | 0.08% |  7.243 ms | 0.01% |  37.062G |    732x |  7.240 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    446x |  7.268 ms | 0.08% |  7.243 ms | 0.01% |  37.062G |    446x |  7.240 ms |       9.96e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    450x |  7.269 ms | 0.09% |  7.243 ms | 0.01% |  37.062G |    450x |  7.240 ms |       8.43e+01 |    0.00e+00 |    PASS |

## bench_fir64

### [0] NVIDIA GeForce RTX 4090

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    362x | 329.468 us | 1.91% | 304.738 us | 0.48% |   3.523T | 880.876 GB/s | 87.38% |   1773x | 299.638 us |       8.88e-16 |    4.08e-10 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    482x | 339.455 us | 2.04% | 314.196 us | 1.07% |   3.417T | 854.359 GB/s | 84.75% |   1679x | 309.221 us |       8.88e-16 |    1.01e-10 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    526x | 326.643 us | 2.13% | 301.718 us | 0.40% |   3.559T | 889.693 GB/s | 88.25% |   1803x | 296.793 us |       8.88e-16 |    4.08e-10 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |    370x | 457.764 us | 1.90% | 432.763 us | 1.49% |   2.481T | 620.284 GB/s | 61.53% |   1223x | 444.307 us |       1.11e-15 |    2.73e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    864x |   2.697 ms | 1.16% |   2.672 ms | 1.12% | 401.895G | 100.474 GB/s |  9.97% |    864x |   2.694 ms |       1.11e-15 |    2.73e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    804x |   3.768 ms | 1.10% |   3.743 ms | 1.10% | 286.897G |  71.724 GB/s |  7.11% |    804x |   3.767 ms |       5.55e-16 |    1.36e-13 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |   1186x |   2.536 ms | 1.15% |   2.511 ms | 1.14% | 427.643G | 106.911 GB/s | 10.61% |   1186x |   2.530 ms |       7.77e-16 |    5.10e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    996x |   2.532 ms | 1.09% |   2.508 ms | 1.08% | 428.165G | 107.041 GB/s | 10.62% |    996x |   2.527 ms |       6.68e-14 |    5.10e-11 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    458x |  24.002 ms | 0.02% |  23.976 ms | 0.00% |  44.784G |  11.196 GB/s |  1.11% |    458x |  23.941 ms |       7.77e-16 |    5.11e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    530x |  23.874 ms | 0.03% |  23.847 ms | 0.00% |  45.026G |  11.256 GB/s |  1.12% |    530x |  23.846 ms |       6.69e-14 |    5.11e-11 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    316x |   1.256 ms | 1.39% |   1.230 ms | 1.24% | 872.668G | 218.168 GB/s | 21.64% |    424x |   1.260 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    424x |   1.268 ms | 1.08% |   1.243 ms | 0.89% | 864.092G | 216.023 GB/s | 21.43% |    424x |   1.282 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    320x |   1.279 ms | 0.92% |   1.254 ms | 0.85% | 856.075G | 214.019 GB/s | 21.23% |    417x |   1.288 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    354x |   1.321 ms | 1.32% |   1.296 ms | 1.27% | 828.509G | 207.128 GB/s | 20.55% |    403x |   1.336 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |                uFP64 | 1073741824 |    318x |   2.283 ms | 0.85% |   2.258 ms | 0.83% | 475.507G | 118.877 GB/s | 11.79% |    318x |   2.329 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    398x |   2.297 ms | 1.06% |   2.272 ms | 1.02% | 472.544G | 118.136 GB/s | 11.72% |    398x |   2.329 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    346x |   2.320 ms | 0.73% |   2.296 ms | 0.74% | 467.676G | 116.919 GB/s | 11.60% |    346x |   2.368 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |   1112x |   2.433 ms | 1.26% |   2.408 ms | 1.28% | 445.931G | 111.483 GB/s | 11.06% |   1112x |   2.440 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |          Native_FP64 | 1073741824 |    666x |   1.833 ms | 0.31% |   1.808 ms | 0.05% | 593.844G | 148.461 GB/s | 14.73% |    666x |   1.806 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    536x |   1.825 ms | 0.14% |   1.801 ms | 0.03% | 596.052G | 149.013 GB/s | 14.78% |    536x |   1.800 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    414x |   1.826 ms | 0.07% |   1.802 ms | 0.03% | 596.002G | 149.001 GB/s | 14.78% |    414x |   1.800 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    418x |   1.825 ms | 0.11% |   1.801 ms | 0.03% | 596.036G | 149.009 GB/s | 14.78% |    418x |   1.800 ms |       0.00e+00 |    0.00e+00 |    PASS |
