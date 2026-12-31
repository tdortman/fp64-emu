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
Run:  [1/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 0.394686ms GPU, 0.408152ms CPU, 0.37s total GPU, 0.44s total wall, 934x 
Pass: Batch: 0.404362ms GPU, 0.52s total GPU, 0.52s total wall, 1288x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.133213ms GPU, 0.147110ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.129463ms GPU, 0.51s total GPU, 0.51s total wall, 3909x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.304335ms GPU, 0.317680ms CPU, 0.12s total GPU, 0.14s total wall, 386x 
Pass: Batch: 0.301869ms GPU, 1.50s total GPU, 1.50s total wall, 4962x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 0.602344ms GPU, 0.615901ms CPU, 0.22s total GPU, 0.24s total wall, 362x 
Pass: Batch: 0.604512ms GPU, 0.53s total GPU, 0.53s total wall, 878x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 0.795127ms GPU, 0.808401ms CPU, 0.28s total GPU, 0.30s total wall, 346x 
Pass: Batch: 0.802169ms GPU, 0.52s total GPU, 0.52s total wall, 650x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.146510ms GPU, 0.159416ms CPU, 0.05s total GPU, 0.07s total wall, 322x 
Pass: Batch: 0.143343ms GPU, 0.51s total GPU, 0.51s total wall, 3526x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 0.310424ms GPU, 0.323342ms CPU, 0.15s total GPU, 0.18s total wall, 486x 
Pass: Batch: 0.306837ms GPU, 0.53s total GPU, 0.53s total wall, 1740x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 0.658386ms GPU, 0.671468ms CPU, 0.26s total GPU, 0.29s total wall, 400x 
Pass: Batch: 0.659245ms GPU, 0.52s total GPU, 0.52s total wall, 791x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 0.905039ms GPU, 0.918124ms CPU, 0.31s total GPU, 0.34s total wall, 346x 
Pass: Batch: 0.913576ms GPU, 0.52s total GPU, 0.52s total wall, 573x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.185754ms GPU, 0.198650ms CPU, 0.10s total GPU, 0.13s total wall, 520x 
Pass: Batch: 0.183737ms GPU, 0.51s total GPU, 0.51s total wall, 2798x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 0.346549ms GPU, 0.359412ms CPU, 0.11s total GPU, 0.13s total wall, 314x 
Pass: Batch: 0.343887ms GPU, 0.52s total GPU, 0.52s total wall, 1507x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 0.679495ms GPU, 0.692498ms CPU, 0.24s total GPU, 0.26s total wall, 354x 
Pass: Batch: 0.678472ms GPU, 0.52s total GPU, 0.52s total wall, 765x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 0.911707ms GPU, 0.924729ms CPU, 0.50s total GPU, 0.54s total wall, 550x 
Pass: Batch: 0.916271ms GPU, 0.52s total GPU, 0.52s total wall, 567x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.146076ms GPU, 2.159132ms CPU, 0.89s total GPU, 0.92s total wall, 414x 
Pass: Batch: 2.156297ms GPU, 0.89s total GPU, 0.89s total wall, 414x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.146586ms GPU, 2.159501ms CPU, 0.96s total GPU, 0.99s total wall, 446x 
Pass: Batch: 2.157582ms GPU, 0.96s total GPU, 0.96s total wall, 446x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.152348ms GPU, 2.165330ms CPU, 0.92s total GPU, 0.95s total wall, 426x 
Pass: Batch: 2.163476ms GPU, 0.92s total GPU, 0.92s total wall, 426x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.161885ms GPU, 2.175101ms CPU, 0.98s total GPU, 1.01s total wall, 454x 
Pass: Batch: 2.172975ms GPU, 0.99s total GPU, 0.99s total wall, 454x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.829659ms GPU, 0.842680ms CPU, 0.35s total GPU, 0.38s total wall, 420x 
Pass: Batch: 0.838707ms GPU, 0.52s total GPU, 0.52s total wall, 619x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.828627ms GPU, 0.841480ms CPU, 0.35s total GPU, 0.38s total wall, 428x 
Pass: Batch: 0.839259ms GPU, 0.52s total GPU, 0.52s total wall, 622x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.831312ms GPU, 0.844191ms CPU, 0.60s total GPU, 0.65s total wall, 716x 
Pass: Batch: 0.839802ms GPU, 0.60s total GPU, 0.60s total wall, 716x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.829335ms GPU, 0.842390ms CPU, 0.39s total GPU, 0.42s total wall, 466x 
Pass: Batch: 0.839340ms GPU, 0.52s total GPU, 0.52s total wall, 617x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.269320ms GPU, 0.282395ms CPU, 0.08s total GPU, 0.10s total wall, 302x 
Pass: Batch: 0.272333ms GPU, 0.52s total GPU, 0.52s total wall, 1915x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.267883ms GPU, 0.280800ms CPU, 0.09s total GPU, 0.11s total wall, 328x 
Pass: Batch: 0.271850ms GPU, 0.53s total GPU, 0.53s total wall, 1937x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.266333ms GPU, 0.279390ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.271546ms GPU, 0.53s total GPU, 0.53s total wall, 1937x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.267714ms GPU, 0.280755ms CPU, 0.11s total GPU, 0.14s total wall, 424x 
Pass: Batch: 0.271956ms GPU, 0.53s total GPU, 0.53s total wall, 1935x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.462848ms GPU, 0.477045ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.452920ms GPU, 0.51s total GPU, 0.51s total wall, 1132x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 0.456704ms GPU, 0.469762ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.452676ms GPU, 0.52s total GPU, 0.52s total wall, 1153x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 0.456704ms GPU, 0.470141ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.452707ms GPU, 0.52s total GPU, 0.52s total wall, 1153x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 0.456704ms GPU, 0.469768ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.452612ms GPU, 0.52s total GPU, 0.52s total wall, 1153x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 0.892290ms GPU, 0.905214ms CPU, 0.41s total GPU, 0.44s total wall, 456x 
Pass: Batch: 0.907757ms GPU, 0.52s total GPU, 0.52s total wall, 573x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.896265ms GPU, 0.909782ms CPU, 0.39s total GPU, 0.42s total wall, 434x 
Pass: Batch: 0.908043ms GPU, 0.52s total GPU, 0.52s total wall, 576x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.896823ms GPU, 0.909786ms CPU, 0.37s total GPU, 0.40s total wall, 418x 
Pass: Batch: 0.908643ms GPU, 0.52s total GPU, 0.52s total wall, 574x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 0.896812ms GPU, 0.909745ms CPU, 0.37s total GPU, 0.40s total wall, 416x 
Pass: Batch: 0.908740ms GPU, 0.52s total GPU, 0.52s total wall, 573x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.410765ms GPU, 0.423820ms CPU, 0.14s total GPU, 0.16s total wall, 334x 
Pass: Batch: 0.414492ms GPU, 0.52s total GPU, 0.52s total wall, 1261x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.408003ms GPU, 0.420939ms CPU, 0.17s total GPU, 0.20s total wall, 428x 
Pass: Batch: 0.414027ms GPU, 0.52s total GPU, 0.52s total wall, 1267x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.408028ms GPU, 0.420967ms CPU, 0.13s total GPU, 0.15s total wall, 314x 
Pass: Batch: 0.414002ms GPU, 0.52s total GPU, 0.52s total wall, 1268x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.407706ms GPU, 0.420689ms CPU, 0.14s total GPU, 0.16s total wall, 332x 
Pass: Batch: 0.414499ms GPU, 0.53s total GPU, 0.53s total wall, 1272x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 0.696448ms GPU, 0.709514ms CPU, 0.32s total GPU, 0.36s total wall, 466x 
Pass: Batch: 0.704977ms GPU, 0.52s total GPU, 0.52s total wall, 737x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 0.688128ms GPU, 0.701527ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.700016ms GPU, 0.53s total GPU, 0.53s total wall, 756x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 0.694362ms GPU, 0.707416ms CPU, 0.33s total GPU, 0.36s total wall, 474x 
Pass: Batch: 0.706618ms GPU, 0.52s total GPU, 0.52s total wall, 736x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 0.697993ms GPU, 0.711156ms CPU, 0.34s total GPU, 0.37s total wall, 486x 
Pass: Batch: 0.710230ms GPU, 0.52s total GPU, 0.52s total wall, 736x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 0.759989ms GPU, 0.772905ms CPU, 0.24s total GPU, 0.26s total wall, 318x 
Pass: Batch: 0.756086ms GPU, 0.52s total GPU, 0.52s total wall, 692x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 0.758547ms GPU, 0.771525ms CPU, 0.23s total GPU, 0.25s total wall, 304x 
Pass: Batch: 0.756040ms GPU, 0.52s total GPU, 0.52s total wall, 693x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 0.755137ms GPU, 0.768175ms CPU, 0.23s total GPU, 0.26s total wall, 310x 
Pass: Batch: 0.752188ms GPU, 0.52s total GPU, 0.52s total wall, 695x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 0.754921ms GPU, 0.767893ms CPU, 0.23s total GPU, 0.25s total wall, 308x 
Pass: Batch: 0.752171ms GPU, 0.52s total GPU, 0.52s total wall, 696x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 0.710707ms GPU, 0.723682ms CPU, 0.03s total GPU, 0.03s total wall, 40x 
Pass: Batch: 0.707535ms GPU, 0.52s total GPU, 0.52s total wall, 738x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 0.710591ms GPU, 0.723541ms CPU, 0.22s total GPU, 0.24s total wall, 312x 
Pass: Batch: 0.707541ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 0.710656ms GPU, 0.723843ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707558ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 0.710656ms GPU, 0.724001ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707580ms GPU, 0.52s total GPU, 0.52s total wall, 741x
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.269928ms GPU, 0.283169ms CPU, 0.45s total GPU, 0.58s total wall, 1664x 
Pass: Batch: 0.292556ms GPU, 0.54s total GPU, 0.54s total wall, 1832x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.262828ms GPU, 0.277049ms CPU, 0.10s total GPU, 0.13s total wall, 392x 
Pass: Batch: 0.245822ms GPU, 0.56s total GPU, 0.56s total wall, 2294x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 1.225177ms GPU, 1.239456ms CPU, 0.53s total GPU, 0.56s total wall, 432x 
Pass: Batch: 1.228883ms GPU, 0.53s total GPU, 0.53s total wall, 432x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 1.222558ms GPU, 1.236985ms CPU, 0.59s total GPU, 0.63s total wall, 482x 
Pass: Batch: 1.235352ms GPU, 0.60s total GPU, 0.60s total wall, 482x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.223890ms GPU, 1.238326ms CPU, 0.55s total GPU, 0.58s total wall, 448x 
Pass: Batch: 1.245582ms GPU, 0.56s total GPU, 0.56s total wall, 448x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.256171ms GPU, 0.270443ms CPU, 0.08s total GPU, 0.11s total wall, 326x 
Pass: Batch: 0.259418ms GPU, 0.58s total GPU, 0.58s total wall, 2242x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.226029ms GPU, 1.240266ms CPU, 0.65s total GPU, 0.69s total wall, 528x 
Pass: Batch: 1.247763ms GPU, 0.66s total GPU, 0.66s total wall, 528x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.328881ms GPU, 1.343149ms CPU, 0.73s total GPU, 0.77s total wall, 546x 
Pass: Batch: 1.358567ms GPU, 0.74s total GPU, 0.74s total wall, 546x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 1.327340ms GPU, 1.341725ms CPU, 0.65s total GPU, 0.68s total wall, 486x 
Pass: Batch: 1.361218ms GPU, 0.66s total GPU, 0.66s total wall, 486x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.790287ms GPU, 0.804711ms CPU, 0.51s total GPU, 0.56s total wall, 644x 
Pass: Batch: 0.834913ms GPU, 0.54s total GPU, 0.54s total wall, 644x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.791380ms GPU, 0.805741ms CPU, 0.52s total GPU, 0.57s total wall, 658x 
Pass: Batch: 0.835365ms GPU, 0.55s total GPU, 0.55s total wall, 658x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.790607ms GPU, 0.805126ms CPU, 0.51s total GPU, 0.56s total wall, 640x 
Pass: Batch: 0.835594ms GPU, 0.53s total GPU, 0.53s total wall, 640x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.790046ms GPU, 0.804396ms CPU, 0.52s total GPU, 0.57s total wall, 654x 
Pass: Batch: 0.834194ms GPU, 0.55s total GPU, 0.55s total wall, 654x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.555518ms GPU, 0.569885ms CPU, 0.31s total GPU, 0.35s total wall, 550x 
Pass: Batch: 0.566939ms GPU, 0.53s total GPU, 0.53s total wall, 933x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.555129ms GPU, 0.569930ms CPU, 0.18s total GPU, 0.20s total wall, 322x 
Pass: Batch: 0.565891ms GPU, 0.53s total GPU, 0.53s total wall, 931x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.556536ms GPU, 0.570647ms CPU, 0.34s total GPU, 0.39s total wall, 610x 
Pass: Batch: 0.563674ms GPU, 0.53s total GPU, 0.53s total wall, 932x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.555837ms GPU, 0.569951ms CPU, 0.23s total GPU, 0.26s total wall, 410x 
Pass: Batch: 0.566781ms GPU, 0.53s total GPU, 0.53s total wall, 931x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 0.823720ms GPU, 0.838138ms CPU, 0.49s total GPU, 0.54s total wall, 594x 
Pass: Batch: 0.861140ms GPU, 0.52s total GPU, 0.52s total wall, 606x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 0.824584ms GPU, 0.839100ms CPU, 0.52s total GPU, 0.57s total wall, 626x 
Pass: Batch: 0.861449ms GPU, 0.54s total GPU, 0.54s total wall, 626x
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 0.825576ms GPU, 0.839837ms CPU, 0.60s total GPU, 0.65s total wall, 722x 
Pass: Batch: 0.861631ms GPU, 0.62s total GPU, 0.62s total wall, 722x
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 0.822074ms GPU, 0.836367ms CPU, 0.58s total GPU, 0.64s total wall, 706x 
Pass: Batch: 0.857796ms GPU, 0.61s total GPU, 0.61s total wall, 706x
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.589519ms GPU, 0.603686ms CPU, 0.20s total GPU, 0.23s total wall, 340x 
Pass: Batch: 0.587602ms GPU, 0.52s total GPU, 0.52s total wall, 888x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 0.589322ms GPU, 0.604035ms CPU, 0.22s total GPU, 0.25s total wall, 368x 
Pass: Batch: 0.587584ms GPU, 0.52s total GPU, 0.52s total wall, 889x
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 0.589455ms GPU, 0.603704ms CPU, 0.21s total GPU, 0.24s total wall, 360x 
Pass: Batch: 0.587584ms GPU, 0.52s total GPU, 0.52s total wall, 892x
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 0.589278ms GPU, 0.603442ms CPU, 0.22s total GPU, 0.25s total wall, 372x 
Pass: Batch: 0.587571ms GPU, 0.52s total GPU, 0.52s total wall, 890x
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.160496ms GPU, 1.176252ms CPU, 0.50s total GPU, 0.53s total wall, 432x 
Pass: Batch: 1.162882ms GPU, 0.52s total GPU, 0.52s total wall, 448x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 2.328082ms GPU, 2.343562ms CPU, 1.33s total GPU, 1.37s total wall, 570x 
Pass: Batch: 2.335307ms GPU, 1.33s total GPU, 1.33s total wall, 570x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 4.167616ms GPU, 4.183342ms CPU, 2.70s total GPU, 2.75s total wall, 648x 
Pass: Batch: 4.173668ms GPU, 2.70s total GPU, 2.70s total wall, 648x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 4.569426ms GPU, 4.585191ms CPU, 1.59s total GPU, 1.61s total wall, 348x 
Pass: Batch: 4.575200ms GPU, 1.59s total GPU, 1.59s total wall, 348x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.105290ms GPU, 1.121483ms CPU, 0.67s total GPU, 0.72s total wall, 608x 
Pass: Batch: 1.113113ms GPU, 0.68s total GPU, 0.68s total wall, 608x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 2.362815ms GPU, 2.378258ms CPU, 1.11s total GPU, 1.14s total wall, 468x 
Pass: Batch: 2.366118ms GPU, 1.11s total GPU, 1.11s total wall, 468x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 4.092605ms GPU, 4.108739ms CPU, 2.76s total GPU, 2.81s total wall, 674x 
Pass: Batch: 4.094265ms GPU, 2.76s total GPU, 2.76s total wall, 674x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 4.609417ms GPU, 4.624981ms CPU, 1.66s total GPU, 1.69s total wall, 360x 
Pass: Batch: 4.623892ms GPU, 1.66s total GPU, 1.66s total wall, 360x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.841083ms GPU, 15.856214ms CPU, 4.78s total GPU, 4.81s total wall, 302x 
Pass: Batch: 15.837397ms GPU, 4.78s total GPU, 4.78s total wall, 302x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.839954ms GPU, 15.854108ms CPU, 6.34s total GPU, 6.37s total wall, 400x 
Pass: Batch: 15.837658ms GPU, 6.34s total GPU, 6.34s total wall, 400x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.840911ms GPU, 15.855494ms CPU, 7.16s total GPU, 7.19s total wall, 452x 
Pass: Batch: 15.838804ms GPU, 7.16s total GPU, 7.16s total wall, 452x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.839963ms GPU, 15.853995ms CPU, 5.86s total GPU, 5.89s total wall, 370x 
Pass: Batch: 15.767021ms GPU, 5.83s total GPU, 5.83s total wall, 370x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.227480ms GPU, 2.242252ms CPU, 0.67s total GPU, 0.69s total wall, 300x 
Pass: Batch: 2.225282ms GPU, 0.67s total GPU, 0.67s total wall, 300x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.227932ms GPU, 2.241863ms CPU, 0.67s total GPU, 0.70s total wall, 302x 
Pass: Batch: 2.225254ms GPU, 0.67s total GPU, 0.67s total wall, 302x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228029ms GPU, 2.242374ms CPU, 0.72s total GPU, 0.75s total wall, 324x 
Pass: Batch: 2.225196ms GPU, 0.72s total GPU, 0.72s total wall, 324x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.227752ms GPU, 2.241623ms CPU, 0.68s total GPU, 0.70s total wall, 306x 
Pass: Batch: 2.225001ms GPU, 0.68s total GPU, 0.68s total wall, 306x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.652218ms GPU, 1.667491ms CPU, 0.52s total GPU, 0.55s total wall, 316x 
Pass: Batch: 1.651412ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654312ms GPU, 1.668191ms CPU, 1.19s total GPU, 1.24s total wall, 718x 
Pass: Batch: 1.651611ms GPU, 1.19s total GPU, 1.19s total wall, 718x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654784ms GPU, 1.669934ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.651521ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654582ms GPU, 1.668972ms CPU, 0.51s total GPU, 0.53s total wall, 306x 
Pass: Batch: 1.651644ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 4.417015ms GPU, 4.432979ms CPU, 1.59s total GPU, 1.62s total wall, 360x 
Pass: Batch: 4.436039ms GPU, 1.60s total GPU, 1.60s total wall, 360x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 4.429664ms GPU, 4.445324ms CPU, 1.42s total GPU, 1.44s total wall, 320x 
Pass: Batch: 4.438694ms GPU, 1.42s total GPU, 1.42s total wall, 320x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 4.432978ms GPU, 4.448954ms CPU, 1.42s total GPU, 1.44s total wall, 320x 
Pass: Batch: 4.440394ms GPU, 1.42s total GPU, 1.42s total wall, 320x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 4.438901ms GPU, 4.454343ms CPU, 1.47s total GPU, 1.50s total wall, 332x 
Pass: Batch: 4.446979ms GPU, 1.48s total GPU, 1.48s total wall, 332x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 5.461698ms GPU, 5.477882ms CPU, 2.92s total GPU, 2.96s total wall, 534x 
Pass: Batch: 5.448509ms GPU, 2.91s total GPU, 2.91s total wall, 534x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 5.451953ms GPU, 5.467587ms CPU, 1.92s total GPU, 1.95s total wall, 352x 
Pass: Batch: 5.448841ms GPU, 1.92s total GPU, 1.92s total wall, 352x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 5.452082ms GPU, 5.468193ms CPU, 2.06s total GPU, 2.09s total wall, 378x 
Pass: Batch: 5.448753ms GPU, 2.06s total GPU, 2.06s total wall, 378x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 5.452236ms GPU, 5.467890ms CPU, 1.72s total GPU, 1.75s total wall, 316x 
Pass: Batch: 5.449401ms GPU, 1.72s total GPU, 1.72s total wall, 316x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 6.937350ms GPU, 6.951843ms CPU, 2.57s total GPU, 2.59s total wall, 370x 
Pass: Batch: 6.934276ms GPU, 2.57s total GPU, 2.57s total wall, 370x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 6.937319ms GPU, 6.951149ms CPU, 2.21s total GPU, 2.23s total wall, 318x 
Pass: Batch: 6.934399ms GPU, 2.21s total GPU, 2.21s total wall, 318x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 6.937024ms GPU, 6.951580ms CPU, 2.54s total GPU, 2.57s total wall, 366x 
Pass: Batch: 6.934290ms GPU, 2.54s total GPU, 2.54s total wall, 366x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 6.937030ms GPU, 6.950905ms CPU, 2.71s total GPU, 2.73s total wall, 390x 
Pass: Batch: 6.934342ms GPU, 2.70s total GPU, 2.70s total wall, 390x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.210436ms GPU, 0.224763ms CPU, 0.08s total GPU, 0.10s total wall, 372x 
Pass: Batch: 0.249742ms GPU, 0.60s total GPU, 0.60s total wall, 2388x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.233130ms GPU, 0.247597ms CPU, 0.20s total GPU, 0.26s total wall, 850x 
Pass: Batch: 0.270831ms GPU, 0.54s total GPU, 0.54s total wall, 2006x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.206238ms GPU, 0.220409ms CPU, 0.08s total GPU, 0.11s total wall, 390x 
Pass: Batch: 0.251300ms GPU, 0.62s total GPU, 0.62s total wall, 2453x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.283722ms GPU, 0.297971ms CPU, 0.32s total GPU, 0.40s total wall, 1136x 
Pass: Batch: 0.312199ms GPU, 0.55s total GPU, 0.55s total wall, 1758x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 1.643184ms GPU, 1.657806ms CPU, 0.70s total GPU, 0.73s total wall, 426x 
Pass: Batch: 1.669185ms GPU, 0.71s total GPU, 0.71s total wall, 426x
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 2.319115ms GPU, 2.333344ms CPU, 0.93s total GPU, 0.95s total wall, 400x 
Pass: Batch: 2.349752ms GPU, 0.94s total GPU, 0.94s total wall, 400x
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 2.320471ms GPU, 2.334670ms CPU, 0.95s total GPU, 0.98s total wall, 410x 
Pass: Batch: 2.349818ms GPU, 0.96s total GPU, 0.96s total wall, 410x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.619504ms GPU, 1.634181ms CPU, 0.76s total GPU, 0.79s total wall, 468x 
Pass: Batch: 1.657733ms GPU, 0.78s total GPU, 0.78s total wall, 468x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.621004ms GPU, 1.636053ms CPU, 0.80s total GPU, 0.83s total wall, 494x 
Pass: Batch: 1.659581ms GPU, 0.82s total GPU, 0.82s total wall, 494x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.622879ms GPU, 1.637449ms CPU, 0.77s total GPU, 0.80s total wall, 476x 
Pass: Batch: 1.662242ms GPU, 0.79s total GPU, 0.79s total wall, 476x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.30e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.623306ms GPU, 1.637679ms CPU, 0.79s total GPU, 0.82s total wall, 484x 
Pass: Batch: 1.663469ms GPU, 0.81s total GPU, 0.81s total wall, 484x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.16e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 17.271504ms GPU, 17.285719ms CPU, 7.81s total GPU, 7.84s total wall, 452x 
Pass: Batch: 17.269202ms GPU, 7.81s total GPU, 7.81s total wall, 452x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 17.273121ms GPU, 17.287308ms CPU, 6.36s total GPU, 6.38s total wall, 368x 
Pass: Batch: 17.270546ms GPU, 6.36s total GPU, 6.36s total wall, 368x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 17.273125ms GPU, 17.287398ms CPU, 6.18s total GPU, 6.21s total wall, 358x 
Pass: Batch: 17.270586ms GPU, 6.18s total GPU, 6.18s total wall, 358x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.31e-12
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 17.273329ms GPU, 17.287767ms CPU, 5.39s total GPU, 5.41s total wall, 312x 
Pass: Batch: 17.270584ms GPU, 5.39s total GPU, 5.39s total wall, 312x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.20e-12
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 0.821992ms GPU, 0.836167ms CPU, 0.52s total GPU, 0.57s total wall, 638x 
Pass: Batch: 0.869684ms GPU, 0.55s total GPU, 0.55s total wall, 638x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 0.829367ms GPU, 0.843848ms CPU, 0.51s total GPU, 0.55s total wall, 616x 
Pass: Batch: 0.877642ms GPU, 0.54s total GPU, 0.54s total wall, 616x
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 0.842846ms GPU, 0.857140ms CPU, 0.56s total GPU, 0.61s total wall, 666x 
Pass: Batch: 0.888206ms GPU, 0.59s total GPU, 0.59s total wall, 666x
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 0.862444ms GPU, 0.876630ms CPU, 0.42s total GPU, 0.45s total wall, 482x 
Pass: Batch: 0.911967ms GPU, 0.53s total GPU, 0.53s total wall, 579x
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 1.365611ms GPU, 1.379937ms CPU, 0.75s total GPU, 0.78s total wall, 546x 
Pass: Batch: 1.403021ms GPU, 0.77s total GPU, 0.77s total wall, 546x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 1.368638ms GPU, 1.382924ms CPU, 0.59s total GPU, 0.62s total wall, 432x 
Pass: Batch: 1.410740ms GPU, 0.61s total GPU, 0.61s total wall, 432x
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 1.391276ms GPU, 1.405445ms CPU, 0.68s total GPU, 0.71s total wall, 490x 
Pass: Batch: 1.429859ms GPU, 0.70s total GPU, 0.70s total wall, 490x
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 1.441991ms GPU, 1.456213ms CPU, 0.68s total GPU, 0.71s total wall, 472x 
Pass: Batch: 1.474536ms GPU, 0.70s total GPU, 0.70s total wall, 472x
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.303066ms GPU, 1.316902ms CPU, 0.39s total GPU, 0.41s total wall, 300x 
Pass: Batch: 1.300645ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 1.302792ms GPU, 1.317108ms CPU, 0.07s total GPU, 0.07s total wall, 54x 
Pass: Batch: 1.300729ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 1.302823ms GPU, 1.316790ms CPU, 0.54s total GPU, 0.57s total wall, 414x 
Pass: Batch: 1.300814ms GPU, 0.54s total GPU, 0.54s total wall, 414x
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 1.302869ms GPU, 1.316784ms CPU, 0.06s total GPU, 0.07s total wall, 48x 
Pass: Batch: 1.300780ms GPU, 0.52s total GPU, 0.52s total wall, 403x
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |        TC_FP64_32lane | 503316480 |    934x | 408.152 us | 1.14% | 394.686 us | 1.18% |   1.275T |   1288x | 404.362 us |       1.06e-15 |    1.06e-15 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |     22x | 147.110 us | 0.91% | 133.213 us | 0.33% |   3.778T |   3909x | 129.463 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    386x | 317.680 us | 3.20% | 304.335 us | 3.32% |   1.654T |   4962x | 301.869 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    362x | 615.901 us | 2.22% | 602.344 us | 2.28% | 835.596G |    878x | 604.512 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    346x | 808.401 us | 0.38% | 795.127 us | 0.39% | 633.001G |    650x | 802.169 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |    322x | 159.416 us | 0.81% | 146.510 us | 0.78% |   3.435T |   3526x | 143.343 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    486x | 323.342 us | 2.36% | 310.424 us | 2.45% |   1.621T |   1740x | 306.837 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    400x | 671.468 us | 1.40% | 658.386 us | 1.41% | 764.470G |    791x | 659.245 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    346x | 918.124 us | 0.47% | 905.039 us | 0.47% | 556.127G |    573x | 913.576 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    520x | 198.650 us | 0.62% | 185.754 us | 0.56% |   2.710T |   2798x | 183.737 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    314x | 359.412 us | 2.24% | 346.549 us | 2.31% |   1.452T |   1507x | 343.887 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    354x | 692.498 us | 1.32% | 679.495 us | 1.35% | 740.721G |    765x | 678.472 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    550x | 924.729 us | 0.54% | 911.707 us | 0.54% | 552.060G |    567x | 916.271 us |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    414x |   2.159 ms | 0.70% |   2.146 ms | 0.71% | 234.529G |    414x |   2.156 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    446x |   2.160 ms | 0.78% |   2.147 ms | 0.79% | 234.473G |    446x |   2.158 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    426x |   2.165 ms | 0.74% |   2.152 ms | 0.74% | 233.845G |    426x |   2.163 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    454x |   2.175 ms | 0.69% |   2.162 ms | 0.72% | 232.814G |    454x |   2.173 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    420x | 842.680 us | 0.67% | 829.659 us | 0.68% | 606.654G |    619x | 838.707 us |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    428x | 841.480 us | 0.78% | 828.627 us | 0.78% | 607.410G |    622x | 839.259 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    716x | 844.191 us | 0.73% | 831.312 us | 0.74% | 605.448G |    716x | 839.802 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    466x | 842.390 us | 0.77% | 829.335 us | 0.78% | 606.892G |    617x | 839.340 us |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    302x | 282.395 us | 0.60% | 269.320 us | 0.54% |   1.869T |   1915x | 272.333 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |    328x | 280.800 us | 0.48% | 267.883 us | 0.43% |   1.879T |   1937x | 271.850 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |     22x | 279.390 us | 0.40% | 266.333 us | 0.16% |   1.890T |   1937x | 271.546 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    424x | 280.755 us | 0.57% | 267.714 us | 0.56% |   1.880T |   1935x | 271.956 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |     10x | 477.045 us | 0.24% | 462.848 us | 0.00% |   1.087T |   1132x | 452.920 us |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |     10x | 469.762 us | 0.28% | 456.704 us | 0.00% |   1.102T |   1153x | 452.676 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |     10x | 470.141 us | 0.20% | 456.704 us | 0.00% |   1.102T |   1153x | 452.707 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |     10x | 469.768 us | 0.16% | 456.704 us | 0.00% |   1.102T |   1153x | 452.612 us |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    456x | 905.214 us | 1.29% | 892.290 us | 1.31% | 564.073G |    573x | 907.757 us |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    434x | 909.782 us | 1.76% | 896.265 us | 1.21% | 561.571G |    576x | 908.043 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    418x | 909.786 us | 1.14% | 896.823 us | 1.15% | 561.221G |    574x | 908.643 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    416x | 909.745 us | 1.18% | 896.812 us | 1.19% | 561.228G |    573x | 908.740 us |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    334x | 423.820 us | 0.91% | 410.765 us | 0.68% |   1.225T |   1261x | 414.492 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    428x | 420.939 us | 0.60% | 408.003 us | 0.59% |   1.234T |   1267x | 414.027 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    314x | 420.967 us | 0.54% | 408.028 us | 0.55% |   1.234T |   1268x | 414.002 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    332x | 420.689 us | 0.45% | 407.706 us | 0.41% |   1.235T |   1272x | 414.499 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    466x | 709.514 us | 0.88% | 696.448 us | 0.90% | 722.691G |    737x | 704.977 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |     10x | 701.527 us | 0.12% | 688.128 us | 0.00% | 731.429G |    756x | 700.016 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    474x | 707.416 us | 1.09% | 694.362 us | 1.09% | 724.862G |    736x | 706.618 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    486x | 711.156 us | 1.03% | 697.993 us | 1.05% | 721.091G |    736x | 710.230 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    318x | 772.905 us | 0.38% | 759.989 us | 0.37% | 662.268G |    692x | 756.086 us |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    304x | 771.525 us | 0.18% | 758.547 us | 0.18% | 663.527G |    693x | 756.040 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |    310x | 768.175 us | 0.20% | 755.137 us | 0.18% | 666.523G |    695x | 752.188 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |    308x | 767.893 us | 0.15% | 754.921 us | 0.13% | 666.714G |    696x | 752.171 us |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |    Native_FP64_Horner | 503316480 |     40x | 723.682 us | 0.10% | 710.707 us | 0.05% | 708.191G |    738x | 707.535 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |    312x | 723.541 us | 0.17% | 710.591 us | 0.05% | 708.307G |    739x | 707.541 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |     10x | 723.843 us | 0.07% | 710.656 us | 0.00% | 708.242G |    739x | 707.558 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |     10x | 724.001 us | 0.11% | 710.656 us | 0.00% | 708.242G |    741x | 707.580 us |       0.00e+00 |    0.00e+00 |    PASS |

## bench_stencil27

### [0] NVIDIA GeForce RTX 5090

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |        TC_FP64_ZStream | 452984832 |   1664x | 283.169 us | 1.49% | 269.928 us | 1.51% |   1.678T |   1.006 TB/s | 56.15% |   1832x | 292.556 us |       9.09e-16 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    392x | 277.049 us | 0.73% | 262.828 us | 0.66% |   1.724T |   1.033 TB/s | 57.66% |   2294x | 245.822 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    432x |   1.239 ms | 0.96% |   1.225 ms | 0.98% | 369.730G | 221.687 GB/s | 12.37% |    432x |   1.229 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |    482x |   1.237 ms | 0.99% |   1.223 ms | 1.01% | 370.522G | 222.162 GB/s | 12.40% |    482x |   1.235 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    448x |   1.238 ms | 0.99% |   1.224 ms | 1.01% | 370.119G | 221.920 GB/s | 12.38% |    448x |   1.246 ms |       0.00e+00 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    326x | 270.443 us | 0.88% | 256.171 us | 0.83% |   1.768T |   1.060 TB/s | 59.16% |   2242x | 259.418 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    528x |   1.240 ms | 1.31% |   1.226 ms | 1.32% | 369.473G | 221.533 GB/s | 12.36% |    528x |   1.248 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    546x |   1.343 ms | 1.58% |   1.329 ms | 1.60% | 340.877G | 204.387 GB/s | 11.40% |    546x |   1.359 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |    486x |   1.342 ms | 1.57% |   1.327 ms | 1.58% | 341.273G | 204.624 GB/s | 11.42% |    486x |   1.361 ms |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    644x | 804.711 us | 3.19% | 790.287 us | 3.24% | 573.190G | 343.680 GB/s | 19.18% |    644x | 834.913 us |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    658x | 805.741 us | 3.15% | 791.380 us | 3.21% | 572.398G | 343.205 GB/s | 19.15% |    658x | 835.365 us |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    640x | 805.126 us | 3.19% | 790.607 us | 3.24% | 572.958G | 343.541 GB/s | 19.17% |    640x | 835.594 us |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    654x | 804.396 us | 3.16% | 790.046 us | 3.22% | 573.365G | 343.785 GB/s | 19.18% |    654x | 834.194 us |       1.10e-15 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    550x | 569.885 us | 0.29% | 555.518 us | 0.25% | 815.428G | 488.924 GB/s | 27.28% |    933x | 566.939 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    322x | 569.930 us | 1.63% | 555.129 us | 0.26% | 816.000G | 489.267 GB/s | 27.30% |    931x | 565.891 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    610x | 570.647 us | 0.43% | 556.536 us | 0.42% | 813.937G | 488.030 GB/s | 27.23% |    932x | 563.674 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    410x | 569.951 us | 0.37% | 555.837 us | 0.34% | 814.960G | 488.643 GB/s | 27.27% |    931x | 566.781 us |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    594x | 838.138 us | 1.97% | 823.720 us | 2.00% | 549.926G | 329.731 GB/s | 18.40% |    606x | 861.140 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    626x | 839.100 us | 2.05% | 824.584 us | 2.07% | 549.349G | 329.385 GB/s | 18.38% |    626x | 861.449 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    722x | 839.837 us | 2.07% | 825.576 us | 2.10% | 548.689G | 328.989 GB/s | 18.36% |    722x | 861.631 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    706x | 836.367 us | 2.03% | 822.074 us | 2.08% | 551.027G | 330.391 GB/s | 18.44% |    706x | 857.796 us |       0.00e+00 |    PASS |
|              Smooth |    Native_FP64_ZStream | 452984832 |    340x | 603.686 us | 0.28% | 589.519 us | 0.23% | 768.397G | 460.724 GB/s | 25.71% |    888x | 587.602 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    368x | 604.035 us | 1.41% | 589.322 us | 0.27% | 768.654G | 460.879 GB/s | 25.72% |    889x | 587.584 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    360x | 603.704 us | 0.29% | 589.455 us | 0.25% | 768.481G | 460.775 GB/s | 25.71% |    892x | 587.584 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    372x | 603.442 us | 0.31% | 589.278 us | 0.26% | 768.712G | 460.913 GB/s | 25.72% |    890x | 587.571 us |       0.00e+00 |    PASS |

## bench_nbody

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|-------------|---------|
|             Uniform |       BFP64_DualPipe |    268435456 |    432x |  1.176 ms | 0.55% |  1.160 ms | 0.56% | 231.311G |    448x |  1.163 ms |       8.87e+00 |    1.59e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    570x |  2.344 ms | 2.02% |  2.328 ms | 2.03% | 115.303G |    570x |  2.335 ms |       8.73e+00 |    2.14e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    648x |  4.183 ms | 1.46% |  4.168 ms | 1.47% |  64.410G |    648x |  4.174 ms |       7.70e+00 |    3.31e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    348x |  4.585 ms | 0.29% |  4.569 ms | 0.29% |  58.746G |    348x |  4.575 ms |       6.63e+00 |    1.37e-11 |    PASS |
|             Uniform |      BFP64_Cubic_58b |    268435456 |    608x |  1.121 ms | 0.24% |  1.105 ms | 0.24% | 242.864G |    608x |  1.113 ms |       8.58e+00 |    4.10e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    468x |  2.378 ms | 2.22% |  2.363 ms | 2.23% | 113.608G |    468x |  2.366 ms |       9.04e+00 |    1.79e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    674x |  4.109 ms | 1.15% |  4.093 ms | 1.15% |  65.590G |    674x |  4.094 ms |       8.39e+00 |    4.35e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    360x |  4.625 ms | 0.33% |  4.609 ms | 0.33% |  58.236G |    360x |  4.624 ms |       8.54e+00 |    1.23e-11 |    PASS |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    302x | 15.856 ms | 0.10% | 15.841 ms | 0.10% |  16.946G |    302x | 15.837 ms |       1.59e+01 |    1.09e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    400x | 15.854 ms | 0.03% | 15.840 ms | 0.01% |  16.947G |    400x | 15.838 ms |       2.17e+01 |    1.67e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    452x | 15.855 ms | 0.01% | 15.841 ms | 0.01% |  16.946G |    452x | 15.839 ms |       1.61e+01 |    1.98e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    370x | 15.854 ms | 0.01% | 15.840 ms | 0.01% |  16.947G |    370x | 15.767 ms |       1.92e+01 |    1.68e-11 |    PASS |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    300x |  2.242 ms | 0.12% |  2.227 ms | 0.11% | 120.511G |    300x |  2.225 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    302x |  2.242 ms | 0.06% |  2.228 ms | 0.03% | 120.486G |    302x |  2.225 ms |       3.43e+03 |    9.80e-11 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    324x |  2.242 ms | 0.05% |  2.228 ms | 0.03% | 120.481G |    324x |  2.225 ms |       2.06e+03 |    8.78e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    306x |  2.242 ms | 0.05% |  2.228 ms | 0.03% | 120.496G |    306x |  2.225 ms |       2.43e+03 |    2.21e-10 |    FAIL |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    316x |  1.667 ms | 0.33% |  1.652 ms | 0.33% | 162.470G |    317x |  1.651 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    718x |  1.668 ms | 0.08% |  1.654 ms | 0.05% | 162.264G |    718x |  1.652 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |     10x |  1.670 ms | 0.06% |  1.655 ms | 0.00% | 162.218G |    317x |  1.652 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |    306x |  1.669 ms | 0.39% |  1.655 ms | 0.04% | 162.238G |    317x |  1.652 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |         uFP64_SplitK |    268435456 |    360x |  4.433 ms | 0.41% |  4.417 ms | 0.41% |  60.773G |    360x |  4.436 ms |       7.14e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    320x |  4.445 ms | 0.09% |  4.430 ms | 0.09% |  60.600G |    320x |  4.439 ms |       1.36e+01 |    1.80e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    320x |  4.449 ms | 0.08% |  4.433 ms | 0.07% |  60.554G |    320x |  4.440 ms |       6.53e+00 |    1.55e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    332x |  4.454 ms | 0.08% |  4.439 ms | 0.07% |  60.473G |    332x |  4.447 ms |       6.15e+00 |    9.83e-12 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    534x |  5.478 ms | 0.29% |  5.462 ms | 0.29% |  49.149G |    534x |  5.449 ms |       7.14e+00 |    3.31e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    352x |  5.468 ms | 0.02% |  5.452 ms | 0.02% |  49.237G |    352x |  5.449 ms |       1.63e+01 |    1.46e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    378x |  5.468 ms | 0.03% |  5.452 ms | 0.02% |  49.235G |    378x |  5.449 ms |       6.53e+00 |    1.50e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    316x |  5.468 ms | 0.02% |  5.452 ms | 0.02% |  49.234G |    316x |  5.449 ms |       5.86e+00 |    9.68e-12 |    PASS |
|             Uniform |    Native_FP64_Tiled |    268435456 |    370x |  6.952 ms | 0.02% |  6.937 ms | 0.01% |  38.694G |    370x |  6.934 ms |       9.51e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    318x |  6.951 ms | 0.02% |  6.937 ms | 0.01% |  38.694G |    318x |  6.934 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    366x |  6.952 ms | 0.02% |  6.937 ms | 0.01% |  38.696G |    366x |  6.934 ms |       9.81e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    390x |  6.951 ms | 0.02% |  6.937 ms | 0.01% |  38.696G |    390x |  6.934 ms |       8.28e+01 |    0.00e+00 |    PASS |

## bench_fir64

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    372x | 224.763 us | 0.72% | 210.436 us | 0.59% |   5.102T |   1.276 TB/s | 71.18% |   2388x | 249.742 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    850x | 247.597 us | 5.55% | 233.130 us | 5.84% |   4.606T |   1.151 TB/s | 64.25% |   2006x | 270.831 us |       8.88e-16 |    6.40e-11 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    390x | 220.409 us | 0.81% | 206.238 us | 0.63% |   5.206T |   1.302 TB/s | 72.63% |   2453x | 251.300 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |   1136x | 297.971 us | 2.26% | 283.722 us | 2.32% |   3.784T | 946.124 GB/s | 52.79% |   1758x | 312.199 us |       1.11e-15 |    2.69e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    426x |   1.658 ms | 1.83% |   1.643 ms | 1.80% | 653.452G | 163.363 GB/s |  9.12% |    426x |   1.669 ms |       1.11e-15 |    2.69e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    400x |   2.333 ms | 1.65% |   2.319 ms | 1.65% | 462.996G | 115.749 GB/s |  6.46% |    400x |   2.350 ms |       5.55e-16 |    1.41e-13 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    468x |   1.634 ms | 2.28% |   1.620 ms | 2.30% | 663.007G | 165.752 GB/s |  9.25% |    468x |   1.658 ms |       8.88e-16 |    4.05e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    494x |   1.636 ms | 2.34% |   1.621 ms | 2.24% | 662.393G | 165.599 GB/s |  9.24% |    494x |   1.660 ms |       6.68e-14 |    4.05e-11 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    452x |  17.286 ms | 0.01% |  17.272 ms | 0.01% |  62.168G |  15.542 GB/s |  0.87% |    452x |  17.269 ms |       8.88e-16 |    4.06e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    368x |  17.287 ms | 0.01% |  17.273 ms | 0.01% |  62.163G |  15.541 GB/s |  0.87% |    368x |  17.271 ms |       6.69e-14 |    4.06e-11 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    638x | 836.167 us | 4.25% | 821.992 us | 4.32% |   1.306T | 326.568 GB/s | 18.22% |    638x | 869.684 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    616x | 843.848 us | 4.26% | 829.367 us | 4.32% |   1.295T | 323.664 GB/s | 18.06% |    616x | 877.642 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    666x | 857.140 us | 4.13% | 842.846 us | 4.20% |   1.274T | 318.488 GB/s | 17.77% |    666x | 888.206 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    482x | 876.630 us | 4.18% | 862.444 us | 4.25% |   1.245T | 311.250 GB/s | 17.37% |    579x | 911.967 us |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |                uFP64 | 1073741824 |    546x |   1.380 ms | 2.31% |   1.366 ms | 2.33% | 786.272G | 196.568 GB/s | 10.97% |    546x |   1.403 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    432x |   1.383 ms | 2.46% |   1.369 ms | 2.48% | 784.533G | 196.134 GB/s | 10.94% |    432x |   1.411 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    490x |   1.405 ms | 2.31% |   1.391 ms | 2.33% | 771.768G | 192.942 GB/s | 10.77% |    490x |   1.430 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    472x |   1.456 ms | 2.08% |   1.442 ms | 2.10% | 744.624G | 186.156 GB/s | 10.39% |    472x |   1.475 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |          Native_FP64 | 1073741824 |    300x |   1.317 ms | 0.09% |   1.303 ms | 0.07% | 824.012G | 206.003 GB/s | 11.49% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |     54x |   1.317 ms | 0.10% |   1.303 ms | 0.05% | 824.185G | 206.047 GB/s | 11.50% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    414x |   1.317 ms | 0.09% |   1.303 ms | 0.06% | 824.165G | 206.042 GB/s | 11.50% |    414x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |     48x |   1.317 ms | 0.11% |   1.303 ms | 0.07% | 824.136G | 206.034 GB/s | 11.50% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
