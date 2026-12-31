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
Run:  [1/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 0.957987ms GPU, 0.984002ms CPU, 0.36s total GPU, 0.40s total wall, 378x 
Pass: Batch: 0.955218ms GPU, 0.52s total GPU, 0.52s total wall, 546x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 0.957992ms GPU, 0.983155ms CPU, 0.39s total GPU, 0.43s total wall, 404x 
Pass: Batch: 0.955222ms GPU, 0.52s total GPU, 0.52s total wall, 547x
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 0.957977ms GPU, 0.983030ms CPU, 0.32s total GPU, 0.35s total wall, 334x 
Pass: Batch: 0.955214ms GPU, 0.52s total GPU, 0.52s total wall, 547x
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 0.958058ms GPU, 0.983008ms CPU, 0.34s total GPU, 0.38s total wall, 356x 
Pass: Batch: 0.955213ms GPU, 0.52s total GPU, 0.52s total wall, 546x
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 1.043485ms GPU, 1.067018ms CPU, 0.35s total GPU, 0.39s total wall, 340x 
Pass: Batch: 1.040804ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 1.043485ms GPU, 1.067344ms CPU, 0.40s total GPU, 0.44s total wall, 382x 
Pass: Batch: 1.040770ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 1.043497ms GPU, 1.068245ms CPU, 0.63s total GPU, 0.69s total wall, 606x 
Pass: Batch: 1.040784ms GPU, 0.63s total GPU, 0.63s total wall, 606x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 1.043481ms GPU, 1.067192ms CPU, 0.49s total GPU, 0.53s total wall, 466x 
Pass: Batch: 1.040767ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 1.127222ms GPU, 1.152037ms CPU, 0.54s total GPU, 0.58s total wall, 476x 
Pass: Batch: 1.139340ms GPU, 0.54s total GPU, 0.54s total wall, 476x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 1.132501ms GPU, 1.156682ms CPU, 0.59s total GPU, 0.64s total wall, 522x 
Pass: Batch: 1.145283ms GPU, 0.60s total GPU, 0.60s total wall, 522x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 1.135600ms GPU, 1.161021ms CPU, 0.52s total GPU, 0.57s total wall, 460x 
Pass: Batch: 1.145296ms GPU, 0.53s total GPU, 0.53s total wall, 461x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 1.139455ms GPU, 1.165013ms CPU, 0.47s total GPU, 0.51s total wall, 414x 
Pass: Batch: 1.148127ms GPU, 0.53s total GPU, 0.53s total wall, 459x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.614709ms GPU, 0.638969ms CPU, 0.41s total GPU, 0.48s total wall, 668x 
Pass: Batch: 0.622339ms GPU, 0.52s total GPU, 0.52s total wall, 839x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.612811ms GPU, 0.637009ms CPU, 0.30s total GPU, 0.34s total wall, 484x 
Pass: Batch: 0.621437ms GPU, 0.54s total GPU, 0.54s total wall, 862x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.616578ms GPU, 0.641066ms CPU, 0.34s total GPU, 0.39s total wall, 544x 
Pass: Batch: 0.625804ms GPU, 0.53s total GPU, 0.53s total wall, 842x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.619933ms GPU, 0.644583ms CPU, 0.45s total GPU, 0.52s total wall, 728x 
Pass: Batch: 0.629720ms GPU, 0.51s total GPU, 0.51s total wall, 814x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 1.134541ms GPU, 1.159059ms CPU, 0.58s total GPU, 0.63s total wall, 510x 
Pass: Batch: 1.157080ms GPU, 0.59s total GPU, 0.59s total wall, 510x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 1.133775ms GPU, 1.158649ms CPU, 0.93s total GPU, 1.01s total wall, 818x 
Pass: Batch: 1.152640ms GPU, 0.94s total GPU, 0.94s total wall, 818x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 1.122906ms GPU, 1.147662ms CPU, 0.40s total GPU, 0.44s total wall, 360x 
Pass: Batch: 1.159753ms GPU, 0.54s total GPU, 0.54s total wall, 462x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 1.138293ms GPU, 1.162480ms CPU, 1.06s total GPU, 1.15s total wall, 930x 
Pass: Batch: 1.152687ms GPU, 1.07s total GPU, 1.07s total wall, 930x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.608605ms GPU, 0.633772ms CPU, 0.29s total GPU, 0.34s total wall, 474x 
Pass: Batch: 0.604562ms GPU, 0.52s total GPU, 0.52s total wall, 860x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 0.604889ms GPU, 0.629075ms CPU, 0.27s total GPU, 0.32s total wall, 452x 
Pass: Batch: 0.603123ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 0.604812ms GPU, 0.629336ms CPU, 0.23s total GPU, 0.27s total wall, 382x 
Pass: Batch: 0.603085ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 0.604607ms GPU, 0.629045ms CPU, 0.39s total GPU, 0.45s total wall, 646x 
Pass: Batch: 0.603135ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.298239ms GPU, 0.321555ms CPU, 0.11s total GPU, 0.15s total wall, 380x 
Pass: Batch: 0.304435ms GPU, 0.54s total GPU, 0.54s total wall, 1760x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.299234ms GPU, 0.324876ms CPU, 0.13s total GPU, 0.17s total wall, 434x 
Pass: Batch: 0.311771ms GPU, 0.54s total GPU, 0.54s total wall, 1748x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.298896ms GPU, 0.324859ms CPU, 0.12s total GPU, 0.16s total wall, 398x 
Pass: Batch: 0.310954ms GPU, 0.55s total GPU, 0.55s total wall, 1760x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.298855ms GPU, 0.322817ms CPU, 0.13s total GPU, 0.18s total wall, 442x 
Pass: Batch: 0.307361ms GPU, 0.54s total GPU, 0.54s total wall, 1754x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.279982ms GPU, 1.304918ms CPU, 0.71s total GPU, 0.76s total wall, 554x 
Pass: Batch: 1.267932ms GPU, 0.70s total GPU, 0.70s total wall, 554x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.271169ms GPU, 1.296305ms CPU, 0.58s total GPU, 0.63s total wall, 458x 
Pass: Batch: 1.267951ms GPU, 0.58s total GPU, 0.58s total wall, 458x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.271319ms GPU, 1.296009ms CPU, 0.46s total GPU, 0.49s total wall, 360x 
Pass: Batch: 1.267948ms GPU, 0.52s total GPU, 0.52s total wall, 412x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.271288ms GPU, 1.296448ms CPU, 0.45s total GPU, 0.49s total wall, 356x 
Pass: Batch: 1.267983ms GPU, 0.52s total GPU, 0.52s total wall, 412x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 3.029551ms GPU, 3.054693ms CPU, 1.39s total GPU, 1.43s total wall, 458x 
Pass: Batch: 3.026398ms GPU, 1.39s total GPU, 1.39s total wall, 458x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 3.030802ms GPU, 3.055055ms CPU, 1.07s total GPU, 1.11s total wall, 354x 
Pass: Batch: 3.028060ms GPU, 1.07s total GPU, 1.07s total wall, 354x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 3.039458ms GPU, 3.064826ms CPU, 1.96s total GPU, 2.03s total wall, 646x 
Pass: Batch: 3.036265ms GPU, 1.96s total GPU, 1.96s total wall, 646x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 3.052587ms GPU, 3.077976ms CPU, 1.40s total GPU, 1.44s total wall, 458x 
Pass: Batch: 3.049409ms GPU, 1.40s total GPU, 1.40s total wall, 458x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.247271ms GPU, 0.271562ms CPU, 0.08s total GPU, 0.10s total wall, 310x 
Pass: Batch: 0.246513ms GPU, 0.51s total GPU, 0.51s total wall, 2089x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 0.503380ms GPU, 0.527561ms CPU, 0.24s total GPU, 0.28s total wall, 474x 
Pass: Batch: 0.497007ms GPU, 1.49s total GPU, 1.49s total wall, 2988x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 1.077859ms GPU, 1.102974ms CPU, 0.52s total GPU, 0.57s total wall, 486x 
Pass: Batch: 1.073664ms GPU, 0.52s total GPU, 0.52s total wall, 486x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 1.470415ms GPU, 1.494802ms CPU, 1.02s total GPU, 1.09s total wall, 696x 
Pass: Batch: 1.471498ms GPU, 1.02s total GPU, 1.02s total wall, 696x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.216662ms GPU, 0.240162ms CPU, 0.10s total GPU, 0.14s total wall, 442x 
Pass: Batch: 0.215157ms GPU, 0.52s total GPU, 0.52s total wall, 2401x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 0.476006ms GPU, 0.500354ms CPU, 0.20s total GPU, 0.23s total wall, 412x 
Pass: Batch: 0.469918ms GPU, 0.51s total GPU, 0.51s total wall, 1075x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 1.063068ms GPU, 1.087478ms CPU, 0.54s total GPU, 0.59s total wall, 510x 
Pass: Batch: 1.060268ms GPU, 0.54s total GPU, 0.54s total wall, 510x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 1.471523ms GPU, 1.495755ms CPU, 0.72s total GPU, 0.77s total wall, 492x 
Pass: Batch: 1.469161ms GPU, 0.72s total GPU, 0.72s total wall, 492x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.196476ms GPU, 0.220399ms CPU, 0.14s total GPU, 0.20s total wall, 698x 
Pass: Batch: 0.193926ms GPU, 0.52s total GPU, 0.52s total wall, 2663x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.445453ms GPU, 0.469946ms CPU, 0.38s total GPU, 0.46s total wall, 862x 
Pass: Batch: 0.439422ms GPU, 0.50s total GPU, 0.50s total wall, 1147x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 0.957684ms GPU, 0.982269ms CPU, 0.68s total GPU, 0.75s total wall, 710x 
Pass: Batch: 0.955108ms GPU, 0.68s total GPU, 0.68s total wall, 710x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.288063ms GPU, 1.313481ms CPU, 0.71s total GPU, 0.76s total wall, 550x 
Pass: Batch: 1.296159ms GPU, 0.71s total GPU, 0.71s total wall, 550x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 0.493050ms GPU, 0.518592ms CPU, 0.21s total GPU, 0.25s total wall, 418x 
Pass: Batch: 0.505991ms GPU, 0.54s total GPU, 0.54s total wall, 1059x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.776758ms GPU, 0.801221ms CPU, 0.35s total GPU, 0.40s total wall, 454x 
Pass: Batch: 0.773810ms GPU, 0.52s total GPU, 0.52s total wall, 675x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 0.776696ms GPU, 0.801085ms CPU, 0.24s total GPU, 0.27s total wall, 308x 
Pass: Batch: 0.773834ms GPU, 0.52s total GPU, 0.52s total wall, 674x
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 0.776593ms GPU, 0.800927ms CPU, 0.30s total GPU, 0.33s total wall, 384x 
Pass: Batch: 0.773795ms GPU, 0.52s total GPU, 0.52s total wall, 674x
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 0.776669ms GPU, 0.800911ms CPU, 0.36s total GPU, 0.40s total wall, 462x 
Pass: Batch: 0.773821ms GPU, 0.52s total GPU, 0.52s total wall, 675x
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 1.190968ms GPU, 1.215934ms CPU, 0.57s total GPU, 0.62s total wall, 482x 
Pass: Batch: 1.234804ms GPU, 0.60s total GPU, 0.60s total wall, 482x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 1.193773ms GPU, 1.218982ms CPU, 0.48s total GPU, 0.51s total wall, 398x 
Pass: Batch: 1.225600ms GPU, 0.54s total GPU, 0.54s total wall, 439x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 1.192410ms GPU, 1.217710ms CPU, 0.51s total GPU, 0.55s total wall, 430x 
Pass: Batch: 1.230787ms GPU, 0.54s total GPU, 0.54s total wall, 438x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 1.188471ms GPU, 1.212639ms CPU, 0.43s total GPU, 0.47s total wall, 364x 
Pass: Batch: 1.217392ms GPU, 0.54s total GPU, 0.54s total wall, 440x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.720461ms GPU, 0.744587ms CPU, 0.34s total GPU, 0.39s total wall, 476x 
Pass: Batch: 0.734614ms GPU, 0.54s total GPU, 0.54s total wall, 729x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.722039ms GPU, 0.746270ms CPU, 0.38s total GPU, 0.43s total wall, 526x 
Pass: Batch: 0.737475ms GPU, 0.54s total GPU, 0.54s total wall, 726x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.722060ms GPU, 0.746129ms CPU, 0.34s total GPU, 0.38s total wall, 470x 
Pass: Batch: 0.734854ms GPU, 0.53s total GPU, 0.53s total wall, 723x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.720999ms GPU, 0.745516ms CPU, 0.33s total GPU, 0.37s total wall, 454x 
Pass: Batch: 0.734100ms GPU, 0.53s total GPU, 0.53s total wall, 728x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.122518ms GPU, 1.147277ms CPU, 0.69s total GPU, 0.75s total wall, 616x 
Pass: Batch: 1.170126ms GPU, 0.72s total GPU, 0.72s total wall, 616x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.121154ms GPU, 1.146192ms CPU, 0.66s total GPU, 0.72s total wall, 588x 
Pass: Batch: 1.163575ms GPU, 0.68s total GPU, 0.68s total wall, 588x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.120369ms GPU, 1.145481ms CPU, 0.47s total GPU, 0.51s total wall, 422x 
Pass: Batch: 1.148709ms GPU, 0.53s total GPU, 0.53s total wall, 463x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.116907ms GPU, 1.141289ms CPU, 0.38s total GPU, 0.41s total wall, 336x 
Pass: Batch: 1.140583ms GPU, 0.53s total GPU, 0.53s total wall, 467x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.339473ms GPU, 0.364067ms CPU, 0.11s total GPU, 0.14s total wall, 318x 
Pass: Batch: 0.313588ms GPU, 0.52s total GPU, 0.52s total wall, 1647x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.701890ms GPU, 1.726616ms CPU, 1.56s total GPU, 1.65s total wall, 916x 
Pass: Batch: 1.733714ms GPU, 1.59s total GPU, 1.59s total wall, 916x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.841968ms GPU, 1.869903ms CPU, 2.24s total GPU, 2.36s total wall, 1218x 
Pass: Batch: 1.866834ms GPU, 2.27s total GPU, 2.27s total wall, 1218x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 1.844296ms GPU, 1.874642ms CPU, 2.23s total GPU, 2.35s total wall, 1208x 
Pass: Batch: 1.869302ms GPU, 2.26s total GPU, 2.26s total wall, 1208x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.386825ms GPU, 0.411193ms CPU, 0.13s total GPU, 0.16s total wall, 336x 
Pass: Batch: 0.355372ms GPU, 0.53s total GPU, 0.53s total wall, 1481x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 1.546260ms GPU, 1.570992ms CPU, 0.72s total GPU, 0.77s total wall, 468x 
Pass: Batch: 1.578710ms GPU, 0.74s total GPU, 0.74s total wall, 468x
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 1.675663ms GPU, 1.700496ms CPU, 1.76s total GPU, 1.86s total wall, 1050x 
Pass: Batch: 1.698263ms GPU, 1.78s total GPU, 1.78s total wall, 1050x
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.658590ms GPU, 1.683275ms CPU, 0.79s total GPU, 0.84s total wall, 478x 
Pass: Batch: 1.702409ms GPU, 0.81s total GPU, 0.81s total wall, 478x
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.363567ms GPU, 0.387675ms CPU, 0.13s total GPU, 0.17s total wall, 362x 
Pass: Batch: 0.362519ms GPU, 0.53s total GPU, 0.53s total wall, 1460x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 7.259797ms GPU, 7.284866ms CPU, 3.80s total GPU, 3.86s total wall, 524x 
Pass: Batch: 7.256769ms GPU, 3.80s total GPU, 3.80s total wall, 524x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 7.242824ms GPU, 7.268402ms CPU, 2.67s total GPU, 2.71s total wall, 368x 
Pass: Batch: 7.240279ms GPU, 2.66s total GPU, 2.66s total wall, 368x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 7.242966ms GPU, 7.267984ms CPU, 4.06s total GPU, 4.12s total wall, 560x 
Pass: Batch: 7.240291ms GPU, 4.05s total GPU, 4.05s total wall, 560x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 7.222723ms GPU, 7.247062ms CPU, 3.03s total GPU, 3.08s total wall, 420x 
Pass: Batch: 7.220411ms GPU, 3.03s total GPU, 3.03s total wall, 420x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 6.814906ms GPU, 6.841958ms CPU, 2.37s total GPU, 2.41s total wall, 348x 
Pass: Batch: 6.811895ms GPU, 2.37s total GPU, 2.37s total wall, 348x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 6.814834ms GPU, 6.842362ms CPU, 2.83s total GPU, 2.88s total wall, 416x 
Pass: Batch: 6.811897ms GPU, 2.83s total GPU, 2.83s total wall, 416x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 6.815050ms GPU, 6.842919ms CPU, 2.29s total GPU, 2.33s total wall, 336x 
Pass: Batch: 6.812011ms GPU, 2.29s total GPU, 2.29s total wall, 336x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 6.814804ms GPU, 6.842013ms CPU, 2.83s total GPU, 2.88s total wall, 416x 
Pass: Batch: 6.811918ms GPU, 2.83s total GPU, 2.83s total wall, 416x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 6.653542ms GPU, 6.681353ms CPU, 3.99s total GPU, 4.06s total wall, 600x 
Pass: Batch: 6.682871ms GPU, 4.01s total GPU, 4.01s total wall, 600x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 6.675976ms GPU, 6.703998ms CPU, 3.81s total GPU, 3.87s total wall, 570x 
Pass: Batch: 6.688044ms GPU, 3.81s total GPU, 3.81s total wall, 570x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 6.677526ms GPU, 6.705452ms CPU, 2.78s total GPU, 2.82s total wall, 416x 
Pass: Batch: 6.680189ms GPU, 2.78s total GPU, 2.78s total wall, 416x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 6.682320ms GPU, 6.711638ms CPU, 3.18s total GPU, 3.23s total wall, 476x 
Pass: Batch: 6.683231ms GPU, 3.18s total GPU, 3.18s total wall, 476x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.703887ms GPU, 1.728432ms CPU, 0.55s total GPU, 0.58s total wall, 320x 
Pass: Batch: 1.701149ms GPU, 0.54s total GPU, 0.54s total wall, 320x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.703112ms GPU, 1.727361ms CPU, 0.71s total GPU, 0.76s total wall, 418x 
Pass: Batch: 1.701766ms GPU, 0.71s total GPU, 0.71s total wall, 418x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.703280ms GPU, 1.727114ms CPU, 0.69s total GPU, 0.73s total wall, 404x 
Pass: Batch: 1.702081ms GPU, 0.69s total GPU, 0.69s total wall, 404x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.703335ms GPU, 1.727341ms CPU, 0.70s total GPU, 0.74s total wall, 410x 
Pass: Batch: 1.701835ms GPU, 0.70s total GPU, 0.70s total wall, 410x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.502306ms GPU, 1.527430ms CPU, 1.03s total GPU, 1.11s total wall, 688x 
Pass: Batch: 1.521274ms GPU, 1.05s total GPU, 1.05s total wall, 688x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.504991ms GPU, 1.530279ms CPU, 1.16s total GPU, 1.24s total wall, 768x 
Pass: Batch: 1.518723ms GPU, 1.17s total GPU, 1.17s total wall, 768x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.506879ms GPU, 1.532720ms CPU, 0.98s total GPU, 1.05s total wall, 648x 
Pass: Batch: 1.518187ms GPU, 0.98s total GPU, 0.98s total wall, 648x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.503195ms GPU, 1.528412ms CPU, 1.06s total GPU, 1.13s total wall, 704x 
Pass: Batch: 1.519081ms GPU, 1.07s total GPU, 1.07s total wall, 704x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.922901ms GPU, 14.949097ms CPU, 4.63s total GPU, 4.66s total wall, 310x 
Pass: Batch: 14.913162ms GPU, 4.62s total GPU, 4.62s total wall, 310x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.915853ms GPU, 14.941598ms CPU, 6.06s total GPU, 6.10s total wall, 406x 
Pass: Batch: 14.913180ms GPU, 6.05s total GPU, 6.05s total wall, 406x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.915962ms GPU, 14.941180ms CPU, 7.22s total GPU, 7.27s total wall, 484x 
Pass: Batch: 14.914336ms GPU, 7.22s total GPU, 7.22s total wall, 484x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.916670ms GPU, 14.941560ms CPU, 6.53s total GPU, 6.58s total wall, 438x 
Pass: Batch: 14.914375ms GPU, 6.53s total GPU, 6.53s total wall, 438x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.377647ms GPU, 1.410764ms CPU, 0.58s total GPU, 0.63s total wall, 420x 
Pass: Batch: 1.415955ms GPU, 0.59s total GPU, 0.59s total wall, 420x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 3.204649ms GPU, 3.231890ms CPU, 2.00s total GPU, 2.07s total wall, 624x 
Pass: Batch: 3.194677ms GPU, 1.99s total GPU, 1.99s total wall, 624x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 6.332701ms GPU, 6.360780ms CPU, 6.64s total GPU, 6.75s total wall, 1048x 
Pass: Batch: 6.336020ms GPU, 6.64s total GPU, 6.64s total wall, 1048x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 6.756322ms GPU, 6.784263ms CPU, 5.18s total GPU, 5.26s total wall, 766x 
Pass: Batch: 6.779833ms GPU, 5.19s total GPU, 5.19s total wall, 766x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.502189ms GPU, 1.529430ms CPU, 0.80s total GPU, 0.86s total wall, 534x 
Pass: Batch: 1.502047ms GPU, 0.80s total GPU, 0.80s total wall, 534x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 3.155778ms GPU, 3.183228ms CPU, 3.21s total GPU, 3.32s total wall, 1018x 
Pass: Batch: 3.151447ms GPU, 3.21s total GPU, 3.21s total wall, 1018x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 6.459890ms GPU, 6.487350ms CPU, 4.68s total GPU, 4.75s total wall, 724x 
Pass: Batch: 6.459902ms GPU, 4.68s total GPU, 4.68s total wall, 724x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 6.993850ms GPU, 7.020996ms CPU, 3.73s total GPU, 3.79s total wall, 534x 
Pass: Batch: 6.992246ms GPU, 3.73s total GPU, 3.73s total wall, 534x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.807957ms GPU, 1.832418ms CPU, 0.58s total GPU, 0.61s total wall, 320x 
Pass: Batch: 1.806385ms GPU, 0.58s total GPU, 0.58s total wall, 320x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 1.807849ms GPU, 1.832800ms CPU, 0.58s total GPU, 0.61s total wall, 320x 
Pass: Batch: 1.806401ms GPU, 0.58s total GPU, 0.58s total wall, 320x
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 1.807852ms GPU, 1.833149ms CPU, 0.86s total GPU, 0.91s total wall, 478x 
Pass: Batch: 1.806516ms GPU, 0.86s total GPU, 0.86s total wall, 478x
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 1.808033ms GPU, 1.833818ms CPU, 0.56s total GPU, 0.60s total wall, 312x 
Pass: Batch: 1.806454ms GPU, 0.56s total GPU, 0.56s total wall, 312x
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 2.259720ms GPU, 2.284134ms CPU, 0.76s total GPU, 0.80s total wall, 338x 
Pass: Batch: 2.338541ms GPU, 0.79s total GPU, 0.79s total wall, 338x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 2.268774ms GPU, 2.293710ms CPU, 0.81s total GPU, 0.84s total wall, 356x 
Pass: Batch: 2.344955ms GPU, 0.83s total GPU, 0.83s total wall, 356x
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 2.296456ms GPU, 2.320619ms CPU, 0.78s total GPU, 0.81s total wall, 340x 
Pass: Batch: 2.387796ms GPU, 0.81s total GPU, 0.81s total wall, 340x
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 2.385811ms GPU, 2.412139ms CPU, 0.90s total GPU, 0.94s total wall, 376x 
Pass: Batch: 2.438659ms GPU, 0.92s total GPU, 0.92s total wall, 376x
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 1.240660ms GPU, 1.265586ms CPU, 0.53s total GPU, 0.57s total wall, 424x 
Pass: Batch: 1.290735ms GPU, 0.55s total GPU, 0.55s total wall, 424x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 1.244603ms GPU, 1.269304ms CPU, 0.46s total GPU, 0.50s total wall, 372x 
Pass: Batch: 1.287373ms GPU, 0.54s total GPU, 0.54s total wall, 419x
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 1.261103ms GPU, 1.286417ms CPU, 0.63s total GPU, 0.67s total wall, 496x 
Pass: Batch: 1.320512ms GPU, 0.65s total GPU, 0.66s total wall, 496x
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 1.300512ms GPU, 1.325355ms CPU, 0.54s total GPU, 0.58s total wall, 412x 
Pass: Batch: 1.351096ms GPU, 0.56s total GPU, 0.56s total wall, 412x
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 23.976268ms GPU, 24.002152ms CPU, 8.68s total GPU, 8.72s total wall, 362x 
Pass: Batch: 23.974539ms GPU, 8.68s total GPU, 8.68s total wall, 362x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 23.847536ms GPU, 23.874704ms CPU, 11.88s total GPU, 11.93s total wall, 498x 
Pass: Batch: 23.845529ms GPU, 11.88s total GPU, 11.88s total wall, 498x
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 23.847184ms GPU, 23.874766ms CPU, 9.49s total GPU, 9.53s total wall, 398x 
Pass: Batch: 23.845541ms GPU, 9.49s total GPU, 9.49s total wall, 398x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.25e-12
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 23.847350ms GPU, 23.874613ms CPU, 8.59s total GPU, 8.62s total wall, 360x 
Pass: Batch: 23.845686ms GPU, 8.58s total GPU, 8.58s total wall, 360x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.12e-12
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.495592ms GPU, 2.520523ms CPU, 2.73s total GPU, 2.84s total wall, 1094x 
Pass: Batch: 2.520931ms GPU, 2.76s total GPU, 2.76s total wall, 1094x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.506158ms GPU, 2.530986ms CPU, 2.38s total GPU, 2.47s total wall, 948x 
Pass: Batch: 2.523196ms GPU, 2.39s total GPU, 2.39s total wall, 948x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.505844ms GPU, 2.530447ms CPU, 2.24s total GPU, 2.33s total wall, 894x 
Pass: Batch: 2.526256ms GPU, 2.26s total GPU, 2.26s total wall, 894x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.24e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.509312ms GPU, 2.533512ms CPU, 2.27s total GPU, 2.36s total wall, 906x 
Pass: Batch: 2.528323ms GPU, 2.29s total GPU, 2.29s total wall, 906x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.07e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.436719ms GPU, 0.460942ms CPU, 0.20s total GPU, 0.24s total wall, 452x 
Pass: Batch: 0.446093ms GPU, 0.54s total GPU, 0.54s total wall, 1205x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 2.683286ms GPU, 2.708219ms CPU, 2.28s total GPU, 2.36s total wall, 850x 
Pass: Batch: 2.706187ms GPU, 2.30s total GPU, 2.30s total wall, 850x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 3.751555ms GPU, 3.776845ms CPU, 3.38s total GPU, 3.47s total wall, 902x 
Pass: Batch: 3.762972ms GPU, 3.39s total GPU, 3.39s total wall, 902x
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 3.752530ms GPU, 3.777472ms CPU, 2.57s total GPU, 2.63s total wall, 684x 
Pass: Batch: 3.774497ms GPU, 2.58s total GPU, 2.58s total wall, 684x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.301398ms GPU, 0.326483ms CPU, 0.12s total GPU, 0.16s total wall, 392x 
Pass: Batch: 0.296799ms GPU, 0.54s total GPU, 0.54s total wall, 1809x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.314597ms GPU, 0.339082ms CPU, 0.16s total GPU, 0.21s total wall, 500x 
Pass: Batch: 0.310450ms GPU, 0.53s total GPU, 0.53s total wall, 1718x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.304916ms GPU, 0.328423ms CPU, 0.09s total GPU, 0.13s total wall, 310x 
Pass: Batch: 0.299823ms GPU, 0.54s total GPU, 0.54s total wall, 1790x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA GeForce RTX 4090

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |    Native_FP64_Horner | 503316480 |    378x | 984.002 us | 1.14% | 957.987 us | 0.05% | 525.389G |    546x | 955.218 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |    404x | 983.155 us | 0.69% | 957.992 us | 0.05% | 525.387G |    547x | 955.222 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |    334x | 983.030 us | 0.63% | 957.977 us | 0.05% | 525.395G |    547x | 955.214 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |    356x | 983.008 us | 0.60% | 958.058 us | 0.05% | 525.351G |    546x | 955.213 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    340x |   1.067 ms | 0.06% |   1.043 ms | 0.03% | 482.342G |    502x |   1.041 ms |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    382x |   1.067 ms | 0.33% |   1.043 ms | 0.04% | 482.342G |    502x |   1.041 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |    606x |   1.068 ms | 0.33% |   1.043 ms | 0.03% | 482.336G |    606x |   1.041 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |    466x |   1.067 ms | 0.17% |   1.043 ms | 0.04% | 482.344G |    502x |   1.041 ms |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    476x |   1.152 ms | 0.57% |   1.127 ms | 0.22% | 446.511G |    476x |   1.139 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    522x |   1.157 ms | 0.36% |   1.133 ms | 0.14% | 444.429G |    522x |   1.145 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    460x |   1.161 ms | 0.84% |   1.136 ms | 0.13% | 443.216G |    461x |   1.145 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    414x |   1.165 ms | 0.72% |   1.139 ms | 0.12% | 441.717G |    459x |   1.148 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    668x | 638.969 us | 1.64% | 614.709 us | 1.37% | 818.788G |    839x | 622.339 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    484x | 637.009 us | 1.56% | 612.811 us | 1.37% | 821.324G |    862x | 621.437 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    544x | 641.066 us | 1.49% | 616.578 us | 1.25% | 816.306G |    842x | 625.804 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    728x | 644.583 us | 1.51% | 619.933 us | 1.11% | 811.888G |    814x | 629.720 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    510x |   1.159 ms | 1.49% |   1.135 ms | 1.40% | 443.630G |    510x |   1.157 ms |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    818x |   1.159 ms | 1.49% |   1.134 ms | 1.45% | 443.930G |    818x |   1.153 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    360x |   1.148 ms | 1.11% |   1.123 ms | 0.95% | 448.227G |    462x |   1.160 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    930x |   1.162 ms | 1.15% |   1.138 ms | 1.15% | 442.168G |    930x |   1.153 ms |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |    474x | 633.772 us | 1.42% | 608.605 us | 0.94% | 827.000G |    860x | 604.562 us |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |    452x | 629.075 us | 0.75% | 604.889 us | 0.15% | 832.081G |    863x | 603.123 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |    382x | 629.336 us | 0.88% | 604.812 us | 0.09% | 832.186G |    862x | 603.085 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |    646x | 629.045 us | 0.94% | 604.607 us | 0.10% | 832.469G |    862x | 603.135 us |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    380x | 321.555 us | 0.74% | 298.239 us | 0.77% |   1.688T |   1760x | 304.435 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |    434x | 324.876 us | 1.76% | 299.234 us | 0.61% |   1.682T |   1748x | 311.771 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |    398x | 324.859 us | 2.11% | 298.896 us | 0.69% |   1.684T |   1760x | 310.954 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    442x | 322.817 us | 2.18% | 298.855 us | 0.63% |   1.684T |   1754x | 307.361 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    554x |   1.305 ms | 2.51% |   1.280 ms | 2.53% | 393.221G |    554x |   1.268 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    458x |   1.296 ms | 0.52% |   1.271 ms | 0.05% | 395.948G |    458x |   1.268 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    360x |   1.296 ms | 0.44% |   1.271 ms | 0.09% | 395.901G |    412x |   1.268 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    356x |   1.296 ms | 0.53% |   1.271 ms | 0.05% | 395.911G |    412x |   1.268 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    458x |   3.055 ms | 0.23% |   3.030 ms | 0.03% | 166.136G |    458x |   3.026 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    354x |   3.055 ms | 0.12% |   3.031 ms | 0.04% | 166.067G |    354x |   3.028 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    646x |   3.065 ms | 0.25% |   3.039 ms | 0.05% | 165.594G |    646x |   3.036 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    458x |   3.078 ms | 0.20% |   3.053 ms | 0.04% | 164.882G |    458x |   3.049 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    310x | 271.562 us | 2.48% | 247.271 us | 0.27% |   2.035T |   2089x | 246.513 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    474x | 527.561 us | 3.25% | 503.380 us | 3.31% | 999.873G |   2988x | 497.007 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    486x |   1.103 ms | 1.70% |   1.078 ms | 1.58% | 466.959G |    486x |   1.074 ms |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    696x |   1.495 ms | 0.62% |   1.470 ms | 0.53% | 342.295G |    696x |   1.471 ms |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |    442x | 240.162 us | 2.13% | 216.662 us | 0.32% |   2.323T |   2401x | 215.157 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    412x | 500.354 us | 3.80% | 476.006 us | 3.84% |   1.057T |   1075x | 469.918 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    510x |   1.087 ms | 1.58% |   1.063 ms | 1.51% | 473.457G |    510x |   1.060 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    492x |   1.496 ms | 0.89% |   1.472 ms | 0.86% | 342.038G |    492x |   1.469 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |    698x | 220.399 us | 2.19% | 196.476 us | 0.61% |   2.562T |   2663x | 193.926 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    862x | 469.946 us | 3.96% | 445.453 us | 4.02% |   1.130T |   1147x | 439.422 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    710x | 982.269 us | 2.11% | 957.684 us | 2.07% | 525.556G |    710x | 955.108 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    550x |   1.313 ms | 0.64% |   1.288 ms | 0.12% | 390.755G |    550x |   1.296 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |        TC_FP64_32lane | 503316480 |    418x | 518.592 us | 1.63% | 493.050 us | 0.24% |   1.021T |   1059x | 505.991 us |       1.06e-15 |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA GeForce RTX 4090

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |    Native_FP64_ZStream | 452984832 |    454x | 801.221 us | 0.64% | 776.758 us | 0.11% | 583.173G | 349.666 GB/s | 34.69% |    675x | 773.810 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    308x | 801.085 us | 0.65% | 776.696 us | 0.13% | 583.220G | 349.694 GB/s | 34.69% |    674x | 773.834 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    384x | 800.927 us | 0.63% | 776.593 us | 0.10% | 583.298G | 349.740 GB/s | 34.69% |    674x | 773.795 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    462x | 800.911 us | 0.63% | 776.669 us | 0.10% | 583.241G | 349.706 GB/s | 34.69% |    675x | 773.821 us |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    482x |   1.216 ms | 0.99% |   1.191 ms | 0.83% | 380.350G | 228.055 GB/s | 22.62% |    482x |   1.235 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    398x |   1.219 ms | 0.88% |   1.194 ms | 0.68% | 379.456G | 227.519 GB/s | 22.57% |    439x |   1.226 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    430x |   1.218 ms | 1.18% |   1.192 ms | 0.98% | 379.890G | 227.779 GB/s | 22.59% |    438x |   1.231 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    364x |   1.213 ms | 1.03% |   1.188 ms | 0.99% | 381.149G | 228.534 GB/s | 22.67% |    440x |   1.217 ms |       0.00e+00 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    476x | 744.587 us | 0.86% | 720.461 us | 0.60% | 628.743G | 376.989 GB/s | 37.40% |    729x | 734.614 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    526x | 746.270 us | 0.79% | 722.039 us | 0.57% | 627.369G | 376.165 GB/s | 37.31% |    726x | 737.475 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    470x | 746.129 us | 0.82% | 722.060 us | 0.57% | 627.350G | 376.154 GB/s | 37.31% |    723x | 734.854 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    454x | 745.516 us | 1.07% | 720.999 us | 0.56% | 628.274G | 376.708 GB/s | 37.37% |    728x | 734.100 us |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    616x |   1.147 ms | 0.85% |   1.123 ms | 0.69% | 403.544G | 241.961 GB/s | 24.00% |    616x |   1.170 ms |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    588x |   1.146 ms | 0.88% |   1.121 ms | 0.65% | 404.035G | 242.256 GB/s | 24.03% |    588x |   1.164 ms |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    422x |   1.145 ms | 1.14% |   1.120 ms | 0.93% | 404.318G | 242.425 GB/s | 24.05% |    463x |   1.149 ms |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    336x |   1.141 ms | 0.77% |   1.117 ms | 0.67% | 405.571G | 243.177 GB/s | 24.12% |    467x |   1.141 ms |       1.10e-15 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    318x | 364.067 us | 1.94% | 339.473 us | 0.69% |   1.334T | 800.080 GB/s | 79.37% |   1647x | 313.588 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    916x |   1.727 ms | 1.68% |   1.702 ms | 1.64% | 266.166G | 159.591 GB/s | 15.83% |    916x |   1.734 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |   1218x |   1.870 ms | 1.86% |   1.842 ms | 1.58% | 245.924G | 147.454 GB/s | 14.63% |   1218x |   1.867 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |   1208x |   1.875 ms | 2.19% |   1.844 ms | 1.79% | 245.614G | 147.268 GB/s | 14.61% |   1208x |   1.869 ms |       0.00e+00 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    336x | 411.193 us | 3.02% | 386.825 us | 2.68% |   1.171T | 702.141 GB/s | 69.65% |   1481x | 355.372 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    468x |   1.571 ms | 1.51% |   1.546 ms | 1.49% | 292.955G | 175.653 GB/s | 17.42% |    468x |   1.579 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |   1050x |   1.700 ms | 1.14% |   1.676 ms | 1.12% | 270.332G | 162.089 GB/s | 16.08% |   1050x |   1.698 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    478x |   1.683 ms | 0.50% |   1.659 ms | 0.41% | 273.114G | 163.757 GB/s | 16.24% |    478x |   1.702 ms |       0.00e+00 |    PASS |
|              Smooth |        TC_FP64_ZStream | 452984832 |    362x | 387.675 us | 1.44% | 363.567 us | 0.46% |   1.246T | 747.058 GB/s | 74.11% |   1460x | 362.519 us |       9.09e-16 |    PASS |

## bench_nbody

### [0] NVIDIA GeForce RTX 4090

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|-------------|---------|
|             Uniform |    Native_FP64_Tiled |    268435456 |    524x |  7.285 ms | 0.08% |  7.260 ms | 0.01% |  36.976G |    524x |  7.257 ms |       9.66e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    368x |  7.268 ms | 0.09% |  7.243 ms | 0.01% |  37.062G |    368x |  7.240 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    560x |  7.268 ms | 0.09% |  7.243 ms | 0.01% |  37.062G |    560x |  7.240 ms |       9.96e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    420x |  7.247 ms | 0.01% |  7.223 ms | 0.01% |  37.165G |    420x |  7.220 ms |       8.43e+01 |    0.00e+00 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    348x |  6.842 ms | 0.03% |  6.815 ms | 0.01% |  39.389G |    348x |  6.812 ms |       7.61e+00 |    2.91e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    416x |  6.842 ms | 0.07% |  6.815 ms | 0.01% |  39.390G |    416x |  6.812 ms |       1.36e+01 |    2.31e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    336x |  6.843 ms | 0.07% |  6.815 ms | 0.01% |  39.389G |    336x |  6.812 ms |       6.28e+00 |    1.33e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    416x |  6.842 ms | 0.05% |  6.815 ms | 0.01% |  39.390G |    416x |  6.812 ms |       6.14e+00 |    9.50e-12 |    PASS |
|             Uniform |         uFP64_SplitK |    268435456 |    600x |  6.681 ms | 0.71% |  6.654 ms | 0.71% |  40.345G |    600x |  6.683 ms |       6.66e+00 |    3.16e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    570x |  6.704 ms | 0.20% |  6.676 ms | 0.18% |  40.209G |    570x |  6.688 ms |       1.76e+01 |    2.01e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    416x |  6.705 ms | 0.19% |  6.678 ms | 0.18% |  40.200G |    416x |  6.680 ms |       6.28e+00 |    1.39e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    476x |  6.712 ms | 0.16% |  6.682 ms | 0.08% |  40.171G |    476x |  6.683 ms |       6.14e+00 |    1.03e-11 |    PASS |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    320x |  1.728 ms | 0.36% |  1.704 ms | 0.23% | 157.543G |    320x |  1.701 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    418x |  1.727 ms | 0.24% |  1.703 ms | 0.04% | 157.615G |    418x |  1.702 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |    404x |  1.727 ms | 0.18% |  1.703 ms | 0.05% | 157.599G |    404x |  1.702 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |    410x |  1.727 ms | 0.21% |  1.703 ms | 0.06% | 157.594G |    410x |  1.702 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    688x |  1.527 ms | 1.16% |  1.502 ms | 1.06% | 178.682G |    688x |  1.521 ms |       2.13e+03 |    5.56e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    768x |  1.530 ms | 0.54% |  1.505 ms | 0.36% | 178.364G |    768x |  1.519 ms |       3.43e+03 |    1.06e-10 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    648x |  1.533 ms | 0.70% |  1.507 ms | 0.46% | 178.140G |    648x |  1.518 ms |       2.06e+03 |    9.66e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    704x |  1.528 ms | 0.56% |  1.503 ms | 0.37% | 178.577G |    704x |  1.519 ms |       2.43e+03 |    2.29e-10 |    FAIL |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    310x | 14.949 ms | 0.25% | 14.923 ms | 0.24% |  17.988G |    310x | 14.913 ms |       1.65e+01 |    8.37e-12 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    406x | 14.942 ms | 0.04% | 14.916 ms | 0.01% |  17.997G |    406x | 14.913 ms |       1.90e+01 |    1.84e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    484x | 14.941 ms | 0.03% | 14.916 ms | 0.01% |  17.997G |    484x | 14.914 ms |       1.58e+01 |    1.89e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    438x | 14.942 ms | 0.03% | 14.917 ms | 0.01% |  17.996G |    438x | 14.914 ms |       1.76e+01 |    1.64e-11 |    PASS |
|             Uniform |      BFP64_Cubic_58b |    268435456 |    420x |  1.411 ms | 1.02% |  1.378 ms | 0.30% | 194.851G |    420x |  1.416 ms |       8.98e+00 |    3.95e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    624x |  3.232 ms | 2.48% |  3.205 ms | 2.49% |  83.764G |    624x |  3.195 ms |       8.99e+00 |    2.57e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |   1048x |  6.361 ms | 1.06% |  6.333 ms | 1.06% |  42.389G |   1048x |  6.336 ms |       9.75e+00 |    4.36e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    766x |  6.784 ms | 0.23% |  6.756 ms | 0.21% |  39.731G |    766x |  6.780 ms |       7.62e+00 |    1.28e-11 |    PASS |
|             Uniform |       BFP64_DualPipe |    268435456 |    534x |  1.529 ms | 0.61% |  1.502 ms | 0.48% | 178.696G |    534x |  1.502 ms |       8.87e+00 |    1.30e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |   1018x |  3.183 ms | 2.11% |  3.156 ms | 2.11% |  85.062G |   1018x |  3.151 ms |       9.70e+00 |    2.25e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    724x |  6.487 ms | 0.70% |  6.460 ms | 0.70% |  41.554G |    724x |  6.460 ms |       8.51e+00 |    3.01e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    534x |  7.021 ms | 0.21% |  6.994 ms | 0.19% |  38.382G |    534x |  6.992 ms |       6.40e+00 |    1.29e-11 |    PASS |

## bench_fir64

### [0] NVIDIA GeForce RTX 4090

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |          Native_FP64 | 1073741824 |    320x |   1.832 ms | 0.26% |   1.808 ms | 0.05% | 593.898G | 148.475 GB/s | 14.73% |    320x |   1.806 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    320x |   1.833 ms | 0.46% |   1.808 ms | 0.03% | 593.933G | 148.484 GB/s | 14.73% |    320x |   1.806 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    478x |   1.833 ms | 0.34% |   1.808 ms | 0.03% | 593.932G | 148.483 GB/s | 14.73% |    478x |   1.807 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    312x |   1.834 ms | 0.43% |   1.808 ms | 0.03% | 593.873G | 148.469 GB/s | 14.73% |    312x |   1.806 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |                uFP64 | 1073741824 |    338x |   2.284 ms | 0.81% |   2.260 ms | 0.81% | 475.166G | 118.792 GB/s | 11.78% |    338x |   2.339 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    356x |   2.294 ms | 0.58% |   2.269 ms | 0.51% | 473.270G | 118.318 GB/s | 11.74% |    356x |   2.345 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    340x |   2.321 ms | 0.79% |   2.296 ms | 0.78% | 467.565G | 116.891 GB/s | 11.60% |    340x |   2.388 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    376x |   2.412 ms | 0.99% |   2.386 ms | 0.92% | 450.053G | 112.514 GB/s | 11.16% |    376x |   2.439 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    424x |   1.266 ms | 0.89% |   1.241 ms | 0.79% | 865.460G | 216.365 GB/s | 21.46% |    424x |   1.291 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    372x |   1.269 ms | 0.81% |   1.245 ms | 0.73% | 862.718G | 215.680 GB/s | 21.39% |    419x |   1.287 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    496x |   1.286 ms | 0.93% |   1.261 ms | 0.80% | 851.431G | 212.858 GB/s | 21.11% |    496x |   1.321 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    412x |   1.325 ms | 1.18% |   1.301 ms | 1.10% | 825.630G | 206.408 GB/s | 20.48% |    412x |   1.351 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    362x |  24.002 ms | 0.01% |  23.976 ms | 0.00% |  44.784G |  11.196 GB/s |  1.11% |    362x |  23.975 ms |       7.77e-16 |    5.11e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    498x |  23.875 ms | 0.03% |  23.848 ms | 0.00% |  45.025G |  11.256 GB/s |  1.12% |    498x |  23.846 ms |       6.69e-14 |    5.11e-11 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |   1094x |   2.521 ms | 1.11% |   2.496 ms | 1.10% | 430.255G | 107.564 GB/s | 10.67% |   1094x |   2.521 ms |       7.77e-16 |    5.10e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    948x |   2.531 ms | 1.25% |   2.506 ms | 1.27% | 428.441G | 107.111 GB/s | 10.63% |    948x |   2.523 ms |       6.68e-14 |    5.10e-11 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |    452x | 460.942 us | 1.68% | 436.719 us | 1.69% |   2.459T | 614.666 GB/s | 60.97% |   1205x | 446.093 us |       1.11e-15 |    2.73e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    850x |   2.708 ms | 1.23% |   2.683 ms | 1.20% | 400.159G | 100.040 GB/s |  9.92% |    850x |   2.706 ms |       1.11e-15 |    2.73e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    902x |   3.777 ms | 1.09% |   3.752 ms | 1.11% | 286.212G |  71.553 GB/s |  7.10% |    902x |   3.763 ms |       5.55e-16 |    1.36e-13 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    392x | 326.483 us | 2.24% | 301.398 us | 0.38% |   3.563T | 890.637 GB/s | 88.35% |   1809x | 296.799 us |       8.88e-16 |    4.08e-10 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    500x | 339.082 us | 1.87% | 314.597 us | 1.46% |   3.413T | 853.268 GB/s | 84.64% |   1718x | 310.450 us |       8.88e-16 |    1.01e-10 |    PASS |
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    310x | 328.423 us | 1.05% | 304.916 us | 0.48% |   3.521T | 880.361 GB/s | 87.33% |   1790x | 299.823 us |       8.88e-16 |    4.08e-10 |    PASS |
