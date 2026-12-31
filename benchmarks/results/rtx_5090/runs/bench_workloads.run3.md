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
Run:  [1/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.265237ms GPU, 0.278483ms CPU, 0.16s total GPU, 0.20s total wall, 594x 
Pass: Batch: 0.267599ms GPU, 0.52s total GPU, 0.52s total wall, 1932x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.266133ms GPU, 0.279645ms CPU, 0.09s total GPU, 0.12s total wall, 344x 
Pass: Batch: 0.268209ms GPU, 0.52s total GPU, 0.52s total wall, 1936x
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.266240ms GPU, 0.279643ms CPU, 0.01s total GPU, 0.01s total wall, 26x 
Pass: Batch: 0.268515ms GPU, 0.52s total GPU, 0.52s total wall, 1952x
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.266302ms GPU, 0.279265ms CPU, 0.11s total GPU, 0.13s total wall, 398x 
Pass: Batch: 0.268833ms GPU, 0.52s total GPU, 0.52s total wall, 1938x
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 0.893922ms GPU, 0.906782ms CPU, 0.36s total GPU, 0.38s total wall, 398x 
Pass: Batch: 0.900540ms GPU, 0.52s total GPU, 0.52s total wall, 579x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.890762ms GPU, 0.903747ms CPU, 0.39s total GPU, 0.42s total wall, 438x 
Pass: Batch: 0.901185ms GPU, 0.52s total GPU, 0.52s total wall, 579x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.890711ms GPU, 0.903545ms CPU, 0.38s total GPU, 0.41s total wall, 422x 
Pass: Batch: 0.901518ms GPU, 0.52s total GPU, 0.52s total wall, 579x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 0.890961ms GPU, 0.903786ms CPU, 0.38s total GPU, 0.41s total wall, 422x 
Pass: Batch: 0.901461ms GPU, 0.52s total GPU, 0.52s total wall, 576x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 0.772096ms GPU, 0.785442ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.753211ms GPU, 0.51s total GPU, 0.51s total wall, 680x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 0.754874ms GPU, 0.767790ms CPU, 0.23s total GPU, 0.25s total wall, 306x 
Pass: Batch: 0.752105ms GPU, 0.52s total GPU, 0.52s total wall, 697x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 0.755712ms GPU, 0.769396ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.752072ms GPU, 0.52s total GPU, 0.52s total wall, 696x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 0.754884ms GPU, 0.768056ms CPU, 0.23s total GPU, 0.26s total wall, 310x 
Pass: Batch: 0.752103ms GPU, 0.52s total GPU, 0.52s total wall, 694x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.130269ms GPU, 0.143056ms CPU, 0.04s total GPU, 0.06s total wall, 316x 
Pass: Batch: 0.128172ms GPU, 0.52s total GPU, 0.52s total wall, 4023x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.304763ms GPU, 0.317679ms CPU, 0.10s total GPU, 0.13s total wall, 342x 
Pass: Batch: 0.302060ms GPU, 0.53s total GPU, 0.53s total wall, 1764x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 0.600852ms GPU, 0.613726ms CPU, 0.22s total GPU, 0.24s total wall, 366x 
Pass: Batch: 0.604750ms GPU, 0.53s total GPU, 0.53s total wall, 871x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 0.794602ms GPU, 0.807424ms CPU, 0.24s total GPU, 0.26s total wall, 302x 
Pass: Batch: 0.799330ms GPU, 0.52s total GPU, 0.52s total wall, 650x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.455138ms GPU, 0.468055ms CPU, 0.14s total GPU, 0.16s total wall, 306x 
Pass: Batch: 0.452584ms GPU, 0.52s total GPU, 0.52s total wall, 1155x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 0.454562ms GPU, 0.467473ms CPU, 0.14s total GPU, 0.16s total wall, 304x 
Pass: Batch: 0.452568ms GPU, 0.52s total GPU, 0.52s total wall, 1154x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 0.456704ms GPU, 0.469664ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.452511ms GPU, 0.52s total GPU, 0.52s total wall, 1154x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 0.456704ms GPU, 0.469901ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.452611ms GPU, 0.52s total GPU, 0.52s total wall, 1155x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.404682ms GPU, 0.417590ms CPU, 0.16s total GPU, 0.19s total wall, 404x 
Pass: Batch: 0.408878ms GPU, 0.52s total GPU, 0.53s total wall, 1284x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.405188ms GPU, 0.418065ms CPU, 0.13s total GPU, 0.16s total wall, 330x 
Pass: Batch: 0.410100ms GPU, 0.53s total GPU, 0.53s total wall, 1285x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.405752ms GPU, 0.418597ms CPU, 0.13s total GPU, 0.15s total wall, 314x 
Pass: Batch: 0.411380ms GPU, 0.53s total GPU, 0.53s total wall, 1280x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.405960ms GPU, 0.420144ms CPU, 0.14s total GPU, 0.16s total wall, 338x 
Pass: Batch: 0.411786ms GPU, 0.53s total GPU, 0.53s total wall, 1279x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.144074ms GPU, 2.156845ms CPU, 0.68s total GPU, 0.70s total wall, 316x 
Pass: Batch: 2.152156ms GPU, 0.68s total GPU, 0.68s total wall, 316x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.141893ms GPU, 2.154739ms CPU, 0.87s total GPU, 0.90s total wall, 408x 
Pass: Batch: 2.153773ms GPU, 0.88s total GPU, 0.88s total wall, 408x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.148852ms GPU, 2.161800ms CPU, 0.92s total GPU, 0.95s total wall, 428x 
Pass: Batch: 2.159082ms GPU, 0.92s total GPU, 0.92s total wall, 428x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.157451ms GPU, 2.170407ms CPU, 0.92s total GPU, 0.95s total wall, 428x 
Pass: Batch: 2.167636ms GPU, 0.93s total GPU, 0.93s total wall, 428x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.188509ms GPU, 0.201566ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.184121ms GPU, 0.51s total GPU, 0.51s total wall, 2774x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 0.347205ms GPU, 0.360191ms CPU, 0.14s total GPU, 0.17s total wall, 414x 
Pass: Batch: 0.344192ms GPU, 0.52s total GPU, 0.52s total wall, 1515x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 0.680443ms GPU, 0.693321ms CPU, 0.25s total GPU, 0.27s total wall, 368x 
Pass: Batch: 0.679098ms GPU, 0.52s total GPU, 0.52s total wall, 761x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 0.911318ms GPU, 0.924178ms CPU, 0.44s total GPU, 0.47s total wall, 484x 
Pass: Batch: 0.916196ms GPU, 0.52s total GPU, 0.52s total wall, 567x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 0.715100ms GPU, 0.727942ms CPU, 0.22s total GPU, 0.25s total wall, 312x 
Pass: Batch: 0.710830ms GPU, 0.52s total GPU, 0.52s total wall, 736x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 0.710506ms GPU, 0.723455ms CPU, 0.21s total GPU, 0.23s total wall, 300x 
Pass: Batch: 0.707411ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 0.710656ms GPU, 0.723587ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707415ms GPU, 0.52s total GPU, 0.52s total wall, 741x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 0.710558ms GPU, 0.723381ms CPU, 0.07s total GPU, 0.08s total wall, 104x 
Pass: Batch: 0.707459ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 0.685235ms GPU, 0.698034ms CPU, 0.45s total GPU, 0.50s total wall, 664x 
Pass: Batch: 0.700413ms GPU, 0.52s total GPU, 0.52s total wall, 743x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 0.688924ms GPU, 0.701840ms CPU, 0.31s total GPU, 0.34s total wall, 450x 
Pass: Batch: 0.701353ms GPU, 0.52s total GPU, 0.52s total wall, 741x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 0.691719ms GPU, 0.704741ms CPU, 0.33s total GPU, 0.37s total wall, 482x 
Pass: Batch: 0.703614ms GPU, 0.52s total GPU, 0.52s total wall, 738x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 0.695917ms GPU, 0.708834ms CPU, 0.37s total GPU, 0.40s total wall, 528x 
Pass: Batch: 0.707310ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.149504ms GPU, 0.163193ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.144115ms GPU, 0.51s total GPU, 0.51s total wall, 3512x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 0.309204ms GPU, 0.322136ms CPU, 0.11s total GPU, 0.14s total wall, 370x 
Pass: Batch: 0.306894ms GPU, 0.53s total GPU, 0.53s total wall, 1725x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 0.659556ms GPU, 0.672332ms CPU, 0.22s total GPU, 0.24s total wall, 328x 
Pass: Batch: 0.659488ms GPU, 0.53s total GPU, 0.53s total wall, 798x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 0.908931ms GPU, 0.921736ms CPU, 0.38s total GPU, 0.40s total wall, 414x 
Pass: Batch: 0.914696ms GPU, 0.52s total GPU, 0.52s total wall, 570x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.827527ms GPU, 0.840345ms CPU, 0.36s total GPU, 0.40s total wall, 440x 
Pass: Batch: 0.837020ms GPU, 0.52s total GPU, 0.52s total wall, 621x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.828013ms GPU, 0.840957ms CPU, 0.37s total GPU, 0.41s total wall, 452x 
Pass: Batch: 0.837062ms GPU, 0.52s total GPU, 0.52s total wall, 620x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.828315ms GPU, 0.841278ms CPU, 0.39s total GPU, 0.42s total wall, 472x 
Pass: Batch: 0.837045ms GPU, 0.52s total GPU, 0.52s total wall, 619x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.828029ms GPU, 0.840974ms CPU, 0.43s total GPU, 0.46s total wall, 514x 
Pass: Batch: 0.837487ms GPU, 0.52s total GPU, 0.52s total wall, 620x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 0.398360ms GPU, 0.411309ms CPU, 0.12s total GPU, 0.15s total wall, 312x 
Pass: Batch: 0.406453ms GPU, 0.53s total GPU, 0.53s total wall, 1305x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.589078ms GPU, 0.602154ms CPU, 0.20s total GPU, 0.23s total wall, 346x 
Pass: Batch: 0.587509ms GPU, 0.52s total GPU, 0.52s total wall, 890x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 0.589077ms GPU, 0.603162ms CPU, 0.24s total GPU, 0.28s total wall, 414x 
Pass: Batch: 0.587585ms GPU, 0.52s total GPU, 0.52s total wall, 892x
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 0.589152ms GPU, 0.603205ms CPU, 0.26s total GPU, 0.30s total wall, 446x 
Pass: Batch: 0.587592ms GPU, 0.52s total GPU, 0.52s total wall, 889x
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 0.588619ms GPU, 0.602514ms CPU, 0.31s total GPU, 0.36s total wall, 534x 
Pass: Batch: 0.587599ms GPU, 0.52s total GPU, 0.52s total wall, 889x
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.788192ms GPU, 0.802162ms CPU, 0.57s total GPU, 0.63s total wall, 722x 
Pass: Batch: 0.831481ms GPU, 0.60s total GPU, 0.60s total wall, 722x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.787264ms GPU, 0.801448ms CPU, 0.52s total GPU, 0.57s total wall, 658x 
Pass: Batch: 0.831980ms GPU, 0.55s total GPU, 0.55s total wall, 658x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.788589ms GPU, 0.802652ms CPU, 0.53s total GPU, 0.58s total wall, 672x 
Pass: Batch: 0.832405ms GPU, 0.56s total GPU, 0.56s total wall, 672x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.787372ms GPU, 0.801509ms CPU, 0.53s total GPU, 0.59s total wall, 678x 
Pass: Batch: 0.831168ms GPU, 0.56s total GPU, 0.56s total wall, 678x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.557852ms GPU, 0.571923ms CPU, 0.38s total GPU, 0.44s total wall, 682x 
Pass: Batch: 0.565778ms GPU, 0.52s total GPU, 0.52s total wall, 921x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.554875ms GPU, 0.569273ms CPU, 0.20s total GPU, 0.23s total wall, 358x 
Pass: Batch: 0.561822ms GPU, 0.52s total GPU, 0.52s total wall, 931x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.555475ms GPU, 0.569400ms CPU, 0.23s total GPU, 0.26s total wall, 406x 
Pass: Batch: 0.565742ms GPU, 0.53s total GPU, 0.53s total wall, 931x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.555198ms GPU, 0.569363ms CPU, 0.19s total GPU, 0.22s total wall, 342x 
Pass: Batch: 0.565882ms GPU, 0.53s total GPU, 0.53s total wall, 932x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 0.822612ms GPU, 0.836613ms CPU, 0.51s total GPU, 0.56s total wall, 626x 
Pass: Batch: 0.857279ms GPU, 0.54s total GPU, 0.54s total wall, 626x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 0.822214ms GPU, 0.836232ms CPU, 0.53s total GPU, 0.58s total wall, 640x 
Pass: Batch: 0.858978ms GPU, 0.55s total GPU, 0.55s total wall, 640x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 0.822126ms GPU, 0.836025ms CPU, 0.52s total GPU, 0.57s total wall, 628x 
Pass: Batch: 0.857823ms GPU, 0.54s total GPU, 0.54s total wall, 628x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 0.818064ms GPU, 0.832067ms CPU, 0.51s total GPU, 0.56s total wall, 622x 
Pass: Batch: 0.853303ms GPU, 0.53s total GPU, 0.53s total wall, 622x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.256105ms GPU, 0.270492ms CPU, 0.11s total GPU, 0.15s total wall, 440x 
Pass: Batch: 0.259700ms GPU, 0.58s total GPU, 0.58s total wall, 2225x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.224665ms GPU, 1.238712ms CPU, 0.65s total GPU, 0.69s total wall, 528x 
Pass: Batch: 1.246856ms GPU, 0.66s total GPU, 0.66s total wall, 528x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.327228ms GPU, 1.341304ms CPU, 0.68s total GPU, 0.72s total wall, 510x 
Pass: Batch: 1.359826ms GPU, 0.69s total GPU, 0.69s total wall, 510x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 1.326264ms GPU, 1.340280ms CPU, 0.63s total GPU, 0.67s total wall, 476x 
Pass: Batch: 1.361434ms GPU, 0.65s total GPU, 0.65s total wall, 476x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.266051ms GPU, 0.280292ms CPU, 0.12s total GPU, 0.16s total wall, 458x 
Pass: Batch: 0.289172ms GPU, 0.56s total GPU, 0.56s total wall, 1953x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.262853ms GPU, 0.276925ms CPU, 0.08s total GPU, 0.11s total wall, 314x 
Pass: Batch: 0.246196ms GPU, 0.56s total GPU, 0.56s total wall, 2283x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 1.224350ms GPU, 1.238350ms CPU, 0.40s total GPU, 0.43s total wall, 330x 
Pass: Batch: 1.229280ms GPU, 0.52s total GPU, 0.52s total wall, 422x
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 1.223479ms GPU, 1.237665ms CPU, 0.60s total GPU, 0.64s total wall, 490x 
Pass: Batch: 1.235439ms GPU, 0.61s total GPU, 0.61s total wall, 490x
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.222051ms GPU, 1.235982ms CPU, 0.59s total GPU, 0.63s total wall, 482x 
Pass: Batch: 1.235904ms GPU, 0.60s total GPU, 0.60s total wall, 482x
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.099906ms GPU, 1.115524ms CPU, 0.48s total GPU, 0.52s total wall, 440x 
Pass: Batch: 1.110713ms GPU, 0.52s total GPU, 0.52s total wall, 470x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 2.371582ms GPU, 2.387023ms CPU, 1.62s total GPU, 1.67s total wall, 684x 
Pass: Batch: 2.388534ms GPU, 1.63s total GPU, 1.63s total wall, 684x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 4.089267ms GPU, 4.104816ms CPU, 2.51s total GPU, 2.56s total wall, 614x 
Pass: Batch: 4.088593ms GPU, 2.51s total GPU, 2.51s total wall, 614x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 4.593874ms GPU, 4.609314ms CPU, 1.57s total GPU, 1.60s total wall, 342x 
Pass: Batch: 4.613901ms GPU, 1.58s total GPU, 1.58s total wall, 342x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.166386ms GPU, 1.182593ms CPU, 0.49s total GPU, 0.52s total wall, 418x 
Pass: Batch: 1.164971ms GPU, 0.52s total GPU, 0.52s total wall, 447x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 2.340021ms GPU, 2.355597ms CPU, 1.22s total GPU, 1.26s total wall, 522x 
Pass: Batch: 2.347630ms GPU, 1.23s total GPU, 1.23s total wall, 522x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 4.177032ms GPU, 4.193154ms CPU, 2.86s total GPU, 2.91s total wall, 684x 
Pass: Batch: 4.174037ms GPU, 2.86s total GPU, 2.86s total wall, 684x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 4.573346ms GPU, 4.588825ms CPU, 1.56s total GPU, 1.59s total wall, 342x 
Pass: Batch: 4.575085ms GPU, 1.56s total GPU, 1.56s total wall, 342x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 4.436737ms GPU, 4.453432ms CPU, 1.55s total GPU, 1.58s total wall, 350x 
Pass: Batch: 4.455208ms GPU, 1.56s total GPU, 1.56s total wall, 350x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 4.448197ms GPU, 4.463709ms CPU, 2.54s total GPU, 2.59s total wall, 572x 
Pass: Batch: 4.460326ms GPU, 2.55s total GPU, 2.55s total wall, 572x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 4.452301ms GPU, 4.468750ms CPU, 1.47s total GPU, 1.49s total wall, 330x 
Pass: Batch: 4.462220ms GPU, 1.47s total GPU, 1.47s total wall, 330x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 4.459965ms GPU, 4.475626ms CPU, 1.43s total GPU, 1.45s total wall, 320x 
Pass: Batch: 4.469190ms GPU, 1.43s total GPU, 1.43s total wall, 320x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.662079ms GPU, 1.676393ms CPU, 0.67s total GPU, 0.70s total wall, 402x 
Pass: Batch: 1.659048ms GPU, 0.67s total GPU, 0.67s total wall, 402x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.661763ms GPU, 1.675208ms CPU, 0.52s total GPU, 0.55s total wall, 314x 
Pass: Batch: 1.659120ms GPU, 0.52s total GPU, 0.52s total wall, 316x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.661874ms GPU, 1.676409ms CPU, 0.61s total GPU, 0.64s total wall, 368x 
Pass: Batch: 1.659220ms GPU, 0.61s total GPU, 0.61s total wall, 368x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.661999ms GPU, 1.675645ms CPU, 0.51s total GPU, 0.54s total wall, 308x 
Pass: Batch: 1.659189ms GPU, 0.52s total GPU, 0.52s total wall, 315x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 6.974463ms GPU, 6.988847ms CPU, 2.09s total GPU, 2.12s total wall, 300x 
Pass: Batch: 6.970600ms GPU, 2.09s total GPU, 2.09s total wall, 300x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 6.947138ms GPU, 6.960690ms CPU, 3.04s total GPU, 3.08s total wall, 438x 
Pass: Batch: 6.934654ms GPU, 3.04s total GPU, 3.04s total wall, 438x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 6.937586ms GPU, 6.951854ms CPU, 2.16s total GPU, 2.19s total wall, 312x 
Pass: Batch: 6.934764ms GPU, 2.16s total GPU, 2.16s total wall, 312x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 6.937096ms GPU, 6.950769ms CPU, 2.54s total GPU, 2.57s total wall, 366x 
Pass: Batch: 6.934346ms GPU, 2.54s total GPU, 2.54s total wall, 366x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.227379ms GPU, 2.241534ms CPU, 0.67s total GPU, 0.70s total wall, 302x 
Pass: Batch: 2.225484ms GPU, 0.67s total GPU, 0.67s total wall, 302x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228175ms GPU, 2.241705ms CPU, 0.74s total GPU, 0.77s total wall, 334x 
Pass: Batch: 2.225505ms GPU, 0.74s total GPU, 0.74s total wall, 334x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228348ms GPU, 2.242812ms CPU, 0.80s total GPU, 0.82s total wall, 358x 
Pass: Batch: 2.225441ms GPU, 0.80s total GPU, 0.80s total wall, 358x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228090ms GPU, 2.241790ms CPU, 0.89s total GPU, 0.92s total wall, 398x 
Pass: Batch: 2.225389ms GPU, 0.89s total GPU, 0.89s total wall, 398x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.841383ms GPU, 15.855704ms CPU, 5.58s total GPU, 5.60s total wall, 352x 
Pass: Batch: 15.838760ms GPU, 5.58s total GPU, 5.58s total wall, 352x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.842074ms GPU, 15.855775ms CPU, 5.86s total GPU, 5.89s total wall, 370x 
Pass: Batch: 15.838610ms GPU, 5.86s total GPU, 5.86s total wall, 370x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.759002ms GPU, 15.773362ms CPU, 5.83s total GPU, 5.86s total wall, 370x 
Pass: Batch: 15.756310ms GPU, 5.83s total GPU, 5.83s total wall, 370x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.758294ms GPU, 15.771869ms CPU, 4.76s total GPU, 4.78s total wall, 302x 
Pass: Batch: 15.755628ms GPU, 4.76s total GPU, 4.76s total wall, 302x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 5.452032ms GPU, 5.467821ms CPU, 1.70s total GPU, 1.72s total wall, 312x 
Pass: Batch: 5.449003ms GPU, 1.70s total GPU, 1.70s total wall, 312x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 5.451989ms GPU, 5.467464ms CPU, 2.16s total GPU, 2.19s total wall, 396x 
Pass: Batch: 5.449123ms GPU, 2.16s total GPU, 2.16s total wall, 396x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 5.452283ms GPU, 5.468081ms CPU, 2.16s total GPU, 2.19s total wall, 396x 
Pass: Batch: 5.449154ms GPU, 2.16s total GPU, 2.16s total wall, 396x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 5.452305ms GPU, 5.467674ms CPU, 2.32s total GPU, 2.36s total wall, 426x 
Pass: Batch: 5.449132ms GPU, 2.32s total GPU, 2.32s total wall, 426x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 1.362492ms GPU, 1.376770ms CPU, 0.69s total GPU, 0.73s total wall, 508x 
Pass: Batch: 1.402856ms GPU, 0.71s total GPU, 0.71s total wall, 508x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 1.369063ms GPU, 1.383242ms CPU, 0.59s total GPU, 0.62s total wall, 430x 
Pass: Batch: 1.412558ms GPU, 0.61s total GPU, 0.61s total wall, 430x
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 1.392912ms GPU, 1.407114ms CPU, 0.69s total GPU, 0.72s total wall, 496x 
Pass: Batch: 1.431079ms GPU, 0.71s total GPU, 0.71s total wall, 496x
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 1.442907ms GPU, 1.457022ms CPU, 0.68s total GPU, 0.71s total wall, 472x 
Pass: Batch: 1.475994ms GPU, 0.70s total GPU, 0.70s total wall, 472x
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.211100ms GPU, 0.225146ms CPU, 0.07s total GPU, 0.09s total wall, 330x 
Pass: Batch: 0.250796ms GPU, 0.61s total GPU, 0.61s total wall, 2429x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.303165ms GPU, 1.317225ms CPU, 0.45s total GPU, 0.47s total wall, 346x 
Pass: Batch: 1.300864ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 1.302978ms GPU, 1.316953ms CPU, 0.46s total GPU, 0.48s total wall, 354x 
Pass: Batch: 1.300869ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 1.303081ms GPU, 1.316913ms CPU, 0.44s total GPU, 0.47s total wall, 340x 
Pass: Batch: 1.300955ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 1.302919ms GPU, 1.317564ms CPU, 0.40s total GPU, 0.42s total wall, 308x 
Pass: Batch: 1.300882ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.206196ms GPU, 0.220301ms CPU, 0.08s total GPU, 0.10s total wall, 378x 
Pass: Batch: 0.251199ms GPU, 0.61s total GPU, 0.61s total wall, 2436x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 17.271430ms GPU, 17.285599ms CPU, 5.67s total GPU, 5.69s total wall, 328x 
Pass: Batch: 17.269427ms GPU, 5.66s total GPU, 5.66s total wall, 328x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 17.272870ms GPU, 17.287144ms CPU, 9.40s total GPU, 9.43s total wall, 544x 
Pass: Batch: 17.270948ms GPU, 9.40s total GPU, 9.40s total wall, 544x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 17.272950ms GPU, 17.287083ms CPU, 9.71s total GPU, 9.74s total wall, 562x 
Pass: Batch: 17.270570ms GPU, 9.71s total GPU, 9.71s total wall, 562x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.31e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 17.273135ms GPU, 17.287362ms CPU, 5.32s total GPU, 5.34s total wall, 308x 
Pass: Batch: 17.271489ms GPU, 5.32s total GPU, 5.32s total wall, 308x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.20e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 0.820596ms GPU, 0.834997ms CPU, 0.52s total GPU, 0.56s total wall, 634x 
Pass: Batch: 0.868370ms GPU, 0.55s total GPU, 0.55s total wall, 634x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 0.827741ms GPU, 0.842063ms CPU, 0.52s total GPU, 0.56s total wall, 624x 
Pass: Batch: 0.874721ms GPU, 0.55s total GPU, 0.55s total wall, 624x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 0.840744ms GPU, 0.854909ms CPU, 0.54s total GPU, 0.59s total wall, 646x 
Pass: Batch: 0.886240ms GPU, 0.57s total GPU, 0.57s total wall, 646x
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 0.860076ms GPU, 0.874292ms CPU, 0.39s total GPU, 0.42s total wall, 452x 
Pass: Batch: 0.909174ms GPU, 0.53s total GPU, 0.53s total wall, 579x
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.231507ms GPU, 0.245874ms CPU, 0.20s total GPU, 0.26s total wall, 878x 
Pass: Batch: 0.271770ms GPU, 0.60s total GPU, 0.60s total wall, 2211x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.283343ms GPU, 0.297761ms CPU, 0.34s total GPU, 0.42s total wall, 1192x 
Pass: Batch: 0.311645ms GPU, 0.55s total GPU, 0.55s total wall, 1752x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 1.641788ms GPU, 1.655749ms CPU, 0.68s total GPU, 0.71s total wall, 414x 
Pass: Batch: 1.667446ms GPU, 0.69s total GPU, 0.69s total wall, 414x
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 2.316941ms GPU, 2.331048ms CPU, 0.94s total GPU, 0.97s total wall, 406x 
Pass: Batch: 2.346819ms GPU, 0.95s total GPU, 0.95s total wall, 406x
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 2.317782ms GPU, 2.331919ms CPU, 0.97s total GPU, 1.00s total wall, 418x 
Pass: Batch: 2.347581ms GPU, 0.98s total GPU, 0.98s total wall, 418x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.616171ms GPU, 1.630498ms CPU, 0.77s total GPU, 0.80s total wall, 474x 
Pass: Batch: 1.653893ms GPU, 0.78s total GPU, 0.78s total wall, 474x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.616492ms GPU, 1.630889ms CPU, 0.76s total GPU, 0.79s total wall, 470x 
Pass: Batch: 1.655941ms GPU, 0.78s total GPU, 0.78s total wall, 470x
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.618808ms GPU, 1.633074ms CPU, 0.77s total GPU, 0.80s total wall, 474x 
Pass: Batch: 1.658137ms GPU, 0.79s total GPU, 0.79s total wall, 474x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.30e-12
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.618081ms GPU, 1.632501ms CPU, 0.74s total GPU, 0.77s total wall, 456x 
Pass: Batch: 1.657859ms GPU, 0.76s total GPU, 0.76s total wall, 456x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.16e-12
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    594x | 278.483 us | 1.55% | 265.237 us | 0.62% |   1.898T |   1932x | 267.599 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |    344x | 279.645 us | 0.82% | 266.133 us | 0.43% |   1.891T |   1936x | 268.209 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |     26x | 279.643 us | 0.39% | 266.240 us | 0.22% |   1.890T |   1952x | 268.515 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    398x | 279.265 us | 0.49% | 266.302 us | 0.47% |   1.890T |   1938x | 268.833 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    398x | 906.782 us | 0.73% | 893.922 us | 0.74% | 563.043G |    579x | 900.540 us |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    438x | 903.747 us | 1.08% | 890.762 us | 1.09% | 565.040G |    579x | 901.185 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    422x | 903.545 us | 1.08% | 890.711 us | 1.09% | 565.073G |    579x | 901.518 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    422x | 903.786 us | 1.07% | 890.961 us | 1.09% | 564.914G |    576x | 901.461 us |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |     10x | 785.442 us | 0.12% | 772.096 us | 0.00% | 651.883G |    680x | 753.211 us |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    306x | 767.790 us | 0.15% | 754.874 us | 0.13% | 666.756G |    697x | 752.105 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |     10x | 769.396 us | 0.16% | 755.712 us | 0.00% | 666.016G |    696x | 752.072 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |    310x | 768.056 us | 0.18% | 754.884 us | 0.13% | 666.747G |    694x | 752.103 us |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |    316x | 143.056 us | 0.85% | 130.269 us | 0.77% |   3.864T |   4023x | 128.172 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    342x | 317.679 us | 3.37% | 304.763 us | 3.51% |   1.652T |   1764x | 302.060 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    366x | 613.726 us | 2.17% | 600.852 us | 2.22% | 837.671G |    871x | 604.750 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    302x | 807.424 us | 0.37% | 794.602 us | 0.37% | 633.419G |    650x | 799.330 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |    306x | 468.055 us | 0.52% | 455.138 us | 0.31% |   1.106T |   1155x | 452.584 us |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |    304x | 467.473 us | 0.20% | 454.562 us | 0.17% |   1.107T |   1154x | 452.568 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |     10x | 469.664 us | 0.13% | 456.704 us | 0.00% |   1.102T |   1154x | 452.511 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |     10x | 469.901 us | 0.16% | 456.704 us | 0.00% |   1.102T |   1155x | 452.611 us |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    404x | 417.590 us | 0.48% | 404.682 us | 0.45% |   1.244T |   1284x | 408.878 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    330x | 418.065 us | 0.41% | 405.188 us | 0.36% |   1.242T |   1285x | 410.100 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    314x | 418.597 us | 0.47% | 405.752 us | 0.35% |   1.240T |   1280x | 411.380 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    338x | 420.144 us | 5.68% | 405.960 us | 0.40% |   1.240T |   1279x | 411.786 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    316x |   2.157 ms | 0.55% |   2.144 ms | 0.55% | 234.748G |    316x |   2.152 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    408x |   2.155 ms | 0.73% |   2.142 ms | 0.73% | 234.987G |    408x |   2.154 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    428x |   2.162 ms | 0.71% |   2.149 ms | 0.72% | 234.226G |    428x |   2.159 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    428x |   2.170 ms | 0.71% |   2.157 ms | 0.72% | 233.292G |    428x |   2.168 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |     22x | 201.566 us | 0.53% | 188.509 us | 0.23% |   2.670T |   2774x | 184.121 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    414x | 360.191 us | 2.47% | 347.205 us | 2.50% |   1.450T |   1515x | 344.192 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    368x | 693.321 us | 1.30% | 680.443 us | 1.32% | 739.690G |    761x | 679.098 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    484x | 924.178 us | 0.55% | 911.318 us | 0.55% | 552.295G |    567x | 916.196 us |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform |    Native_FP64_Horner | 503316480 |    312x | 727.942 us | 0.44% | 715.100 us | 0.43% | 703.840G |    736x | 710.830 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |    300x | 723.455 us | 0.11% | 710.506 us | 0.08% | 708.391G |    739x | 707.411 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |     10x | 723.587 us | 0.07% | 710.656 us | 0.00% | 708.242G |    741x | 707.415 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |    104x | 723.381 us | 0.14% | 710.558 us | 0.11% | 708.340G |    739x | 707.459 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    664x | 698.034 us | 1.08% | 685.235 us | 1.11% | 734.517G |    743x | 700.413 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    450x | 701.840 us | 0.90% | 688.924 us | 0.91% | 730.584G |    741x | 701.353 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    482x | 704.741 us | 1.18% | 691.719 us | 0.96% | 727.632G |    738x | 703.614 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    528x | 708.834 us | 0.91% | 695.917 us | 0.92% | 723.242G |    739x | 707.310 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |     10x | 163.193 us | 0.61% | 149.504 us | 0.00% |   3.367T |   3512x | 144.115 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    370x | 322.136 us | 2.61% | 309.204 us | 2.68% |   1.628T |   1725x | 306.894 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    328x | 672.332 us | 1.32% | 659.556 us | 1.34% | 763.114G |    798x | 659.488 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    414x | 921.736 us | 0.56% | 908.931 us | 0.57% | 553.745G |    570x | 914.696 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    440x | 840.345 us | 0.66% | 827.527 us | 0.66% | 608.218G |    621x | 837.020 us |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    452x | 840.957 us | 0.69% | 828.013 us | 0.70% | 607.861G |    620x | 837.062 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    472x | 841.278 us | 0.73% | 828.315 us | 0.75% | 607.639G |    619x | 837.045 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    514x | 840.974 us | 0.73% | 828.029 us | 0.75% | 607.849G |    620x | 837.487 us |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |        TC_FP64_32lane | 503316480 |    312x | 411.309 us | 0.58% | 398.360 us | 0.59% |   1.263T |   1305x | 406.453 us |       1.06e-15 |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA GeForce RTX 5090

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |    Native_FP64_ZStream | 452984832 |    346x | 602.154 us | 0.25% | 589.078 us | 0.25% | 768.972G | 461.069 GB/s | 25.73% |    890x | 587.509 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    414x | 603.162 us | 0.32% | 589.077 us | 0.29% | 768.974G | 461.070 GB/s | 25.73% |    892x | 587.585 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    446x | 603.205 us | 0.31% | 589.152 us | 0.28% | 768.876G | 461.011 GB/s | 25.72% |    889x | 587.592 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    534x | 602.514 us | 0.33% | 588.619 us | 0.31% | 769.572G | 461.429 GB/s | 25.75% |    889x | 587.599 us |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    722x | 802.162 us | 3.14% | 788.192 us | 3.18% | 574.714G | 344.593 GB/s | 19.23% |    722x | 831.481 us |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    658x | 801.448 us | 3.12% | 787.264 us | 3.17% | 575.391G | 345.000 GB/s | 19.25% |    658x | 831.980 us |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    672x | 802.652 us | 3.21% | 788.589 us | 3.26% | 574.424G | 344.420 GB/s | 19.22% |    672x | 832.405 us |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    678x | 801.509 us | 3.13% | 787.372 us | 3.19% | 575.312G | 344.952 GB/s | 19.25% |    678x | 831.168 us |       1.10e-15 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    682x | 571.923 us | 0.52% | 557.852 us | 0.53% | 812.017G | 486.878 GB/s | 27.17% |    921x | 565.778 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    358x | 569.273 us | 1.44% | 554.875 us | 0.28% | 816.373G | 489.490 GB/s | 27.31% |    931x | 561.822 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    406x | 569.400 us | 0.37% | 555.475 us | 0.34% | 815.490G | 488.961 GB/s | 27.28% |    931x | 565.742 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    342x | 569.363 us | 0.35% | 555.198 us | 0.30% | 815.898G | 489.205 GB/s | 27.30% |    932x | 565.882 us |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    626x | 836.613 us | 1.88% | 822.612 us | 1.91% | 550.666G | 330.175 GB/s | 18.42% |    626x | 857.279 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    640x | 836.232 us | 2.04% | 822.214 us | 2.07% | 550.933G | 330.335 GB/s | 18.43% |    640x | 858.978 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    628x | 836.025 us | 1.97% | 822.126 us | 2.00% | 550.992G | 330.370 GB/s | 18.43% |    628x | 857.823 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    622x | 832.067 us | 1.91% | 818.064 us | 1.92% | 553.728G | 332.011 GB/s | 18.53% |    622x | 853.303 us |       0.00e+00 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    440x | 270.492 us | 0.87% | 256.105 us | 0.85% |   1.769T |   1.061 TB/s | 59.18% |   2225x | 259.700 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    528x |   1.239 ms | 1.36% |   1.225 ms | 1.38% | 369.885G | 221.780 GB/s | 12.38% |    528x |   1.247 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    510x |   1.341 ms | 1.54% |   1.327 ms | 1.56% | 341.301G | 204.641 GB/s | 11.42% |    510x |   1.360 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |    476x |   1.340 ms | 1.53% |   1.326 ms | 1.54% | 341.550G | 204.790 GB/s | 11.43% |    476x |   1.361 ms |       0.00e+00 |    PASS |
|              Smooth |        TC_FP64_ZStream | 452984832 |    458x | 280.292 us | 0.57% | 266.051 us | 0.43% |   1.703T |   1.021 TB/s | 56.96% |   1953x | 289.172 us |       9.09e-16 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    314x | 276.925 us | 0.71% | 262.853 us | 0.66% |   1.723T |   1.033 TB/s | 57.66% |   2283x | 246.196 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    330x |   1.238 ms | 1.03% |   1.224 ms | 1.03% | 369.980G | 221.837 GB/s | 12.38% |    422x |   1.229 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |    490x |   1.238 ms | 1.02% |   1.223 ms | 1.03% | 370.243G | 221.995 GB/s | 12.39% |    490x |   1.235 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    482x |   1.236 ms | 0.93% |   1.222 ms | 0.93% | 370.676G | 222.254 GB/s | 12.40% |    482x |   1.236 ms |       0.00e+00 |    PASS |

## bench_nbody

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|-------------|---------|
|             Uniform |      BFP64_Cubic_58b |    268435456 |    440x |  1.116 ms | 0.56% |  1.100 ms | 0.57% | 244.053G |    470x |  1.111 ms |       8.58e+00 |    4.10e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    684x |  2.387 ms | 2.24% |  2.372 ms | 2.25% | 113.188G |    684x |  2.389 ms |       8.73e+00 |    1.77e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    614x |  4.105 ms | 1.18% |  4.089 ms | 1.19% |  65.644G |    614x |  4.089 ms |       9.43e+00 |    4.42e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    342x |  4.609 ms | 0.49% |  4.594 ms | 0.49% |  58.433G |    342x |  4.614 ms |       8.54e+00 |    1.18e-11 |    PASS |
|             Uniform |       BFP64_DualPipe |    268435456 |    418x |  1.183 ms | 0.24% |  1.166 ms | 0.22% | 230.143G |    447x |  1.165 ms |       8.87e+00 |    1.64e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    522x |  2.356 ms | 1.90% |  2.340 ms | 1.92% | 114.715G |    522x |  2.348 ms |       9.03e+00 |    2.17e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    684x |  4.193 ms | 1.50% |  4.177 ms | 1.51% |  64.265G |    684x |  4.174 ms |       8.63e+00 |    3.40e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    342x |  4.589 ms | 0.14% |  4.573 ms | 0.14% |  58.696G |    342x |  4.575 ms |       6.63e+00 |    1.37e-11 |    PASS |
|             Uniform |         uFP64_SplitK |    268435456 |    350x |  4.453 ms | 0.40% |  4.437 ms | 0.34% |  60.503G |    350x |  4.455 ms |       7.14e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    572x |  4.464 ms | 0.09% |  4.448 ms | 0.09% |  60.347G |    572x |  4.460 ms |       1.36e+01 |    1.80e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    330x |  4.469 ms | 0.10% |  4.452 ms | 0.10% |  60.291G |    330x |  4.462 ms |       6.53e+00 |    1.55e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    320x |  4.476 ms | 0.11% |  4.460 ms | 0.11% |  60.188G |    320x |  4.469 ms |       6.15e+00 |    9.83e-12 |    PASS |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    402x |  1.676 ms | 0.09% |  1.662 ms | 0.06% | 161.506G |    402x |  1.659 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    314x |  1.675 ms | 0.08% |  1.662 ms | 0.06% | 161.537G |    316x |  1.659 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |    368x |  1.676 ms | 0.09% |  1.662 ms | 0.06% | 161.526G |    368x |  1.659 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |    308x |  1.676 ms | 0.08% |  1.662 ms | 0.06% | 161.514G |    315x |  1.659 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |    Native_FP64_Tiled |    268435456 |    300x |  6.989 ms | 0.13% |  6.974 ms | 0.13% |  38.488G |    300x |  6.971 ms |       9.51e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    438x |  6.961 ms | 0.23% |  6.947 ms | 0.23% |  38.640G |    438x |  6.935 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    312x |  6.952 ms | 0.02% |  6.938 ms | 0.01% |  38.693G |    312x |  6.935 ms |       9.81e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    366x |  6.951 ms | 0.02% |  6.937 ms | 0.01% |  38.696G |    366x |  6.934 ms |       8.28e+01 |    0.00e+00 |    PASS |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    302x |  2.242 ms | 0.13% |  2.227 ms | 0.12% | 120.516G |    302x |  2.225 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    334x |  2.242 ms | 0.05% |  2.228 ms | 0.04% | 120.473G |    334x |  2.226 ms |       3.43e+03 |    9.80e-11 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    358x |  2.243 ms | 0.05% |  2.228 ms | 0.03% | 120.464G |    358x |  2.225 ms |       2.06e+03 |    8.78e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    398x |  2.242 ms | 0.05% |  2.228 ms | 0.04% | 120.478G |    398x |  2.225 ms |       2.43e+03 |    2.21e-10 |    FAIL |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    352x | 15.856 ms | 0.01% | 15.841 ms | 0.01% |  16.945G |    352x | 15.839 ms |       1.59e+01 |    1.09e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    370x | 15.856 ms | 0.01% | 15.842 ms | 0.01% |  16.944G |    370x | 15.839 ms |       2.17e+01 |    1.67e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    370x | 15.773 ms | 0.02% | 15.759 ms | 0.01% |  17.034G |    370x | 15.756 ms |       1.61e+01 |    1.98e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    302x | 15.772 ms | 0.01% | 15.758 ms | 0.01% |  17.035G |    302x | 15.756 ms |       1.92e+01 |    1.68e-11 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    312x |  5.468 ms | 0.02% |  5.452 ms | 0.02% |  49.236G |    312x |  5.449 ms |       7.14e+00 |    3.31e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    396x |  5.467 ms | 0.02% |  5.452 ms | 0.02% |  49.236G |    396x |  5.449 ms |       1.63e+01 |    1.46e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    396x |  5.468 ms | 0.02% |  5.452 ms | 0.02% |  49.234G |    396x |  5.449 ms |       6.53e+00 |    1.50e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    426x |  5.468 ms | 0.02% |  5.452 ms | 0.02% |  49.233G |    426x |  5.449 ms |       5.86e+00 |    9.68e-12 |    PASS |

## bench_fir64

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |                uFP64 | 1073741824 |    508x |   1.377 ms | 2.41% |   1.362 ms | 2.43% | 788.072G | 197.018 GB/s | 10.99% |    508x |   1.403 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    430x |   1.383 ms | 2.55% |   1.369 ms | 2.58% | 784.290G | 196.073 GB/s | 10.94% |    430x |   1.413 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    496x |   1.407 ms | 2.32% |   1.393 ms | 2.34% | 770.861G | 192.716 GB/s | 10.75% |    496x |   1.431 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    472x |   1.457 ms | 2.11% |   1.443 ms | 2.12% | 744.152G | 186.038 GB/s | 10.38% |    472x |   1.476 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    330x | 225.146 us | 0.67% | 211.100 us | 0.55% |   5.086T |   1.272 TB/s | 70.96% |   2429x | 250.796 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |          Native_FP64 | 1073741824 |    346x |   1.317 ms | 0.18% |   1.303 ms | 0.07% | 823.949G | 205.988 GB/s | 11.49% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    354x |   1.317 ms | 0.10% |   1.303 ms | 0.07% | 824.067G | 206.017 GB/s | 11.50% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    340x |   1.317 ms | 0.10% |   1.303 ms | 0.07% | 824.002G | 206.001 GB/s | 11.49% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    308x |   1.318 ms | 0.95% |   1.303 ms | 0.06% | 824.105G | 206.027 GB/s | 11.50% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    378x | 220.301 us | 0.74% | 206.196 us | 0.62% |   5.207T |   1.302 TB/s | 72.64% |   2436x | 251.199 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    328x |  17.286 ms | 0.01% |  17.271 ms | 0.01% |  62.169G |  15.542 GB/s |  0.87% |    328x |  17.269 ms |       8.88e-16 |    4.06e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    544x |  17.287 ms | 0.01% |  17.273 ms | 0.01% |  62.163G |  15.541 GB/s |  0.87% |    544x |  17.271 ms |       6.69e-14 |    4.06e-11 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    634x | 834.997 us | 4.15% | 820.596 us | 4.22% |   1.308T | 327.123 GB/s | 18.25% |    634x | 868.370 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    624x | 842.063 us | 4.22% | 827.741 us | 4.27% |   1.297T | 324.299 GB/s | 18.10% |    624x | 874.721 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    646x | 854.909 us | 4.14% | 840.744 us | 4.20% |   1.277T | 319.284 GB/s | 17.82% |    646x | 886.240 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    452x | 874.292 us | 4.18% | 860.076 us | 4.25% |   1.248T | 312.107 GB/s | 17.42% |    579x | 909.174 us |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    878x | 245.874 us | 4.98% | 231.507 us | 5.22% |   4.638T |   1.160 TB/s | 64.70% |   2211x | 271.770 us |       8.88e-16 |    6.40e-11 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |   1192x | 297.761 us | 2.26% | 283.343 us | 2.24% |   3.790T | 947.388 GB/s | 52.86% |   1752x | 311.645 us |       1.11e-15 |    2.69e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    414x |   1.656 ms | 1.75% |   1.642 ms | 1.77% | 654.008G | 163.502 GB/s |  9.12% |    414x |   1.667 ms |       1.11e-15 |    2.69e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    406x |   2.331 ms | 1.63% |   2.317 ms | 1.64% | 463.431G | 115.858 GB/s |  6.46% |    406x |   2.347 ms |       5.55e-16 |    1.41e-13 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    474x |   1.630 ms | 2.18% |   1.616 ms | 2.20% | 664.374G | 166.094 GB/s |  9.27% |    474x |   1.654 ms |       8.88e-16 |    4.05e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    470x |   1.631 ms | 2.27% |   1.616 ms | 2.28% | 664.242G | 166.061 GB/s |  9.27% |    470x |   1.656 ms |       6.68e-14 |    4.05e-11 |    PASS |
