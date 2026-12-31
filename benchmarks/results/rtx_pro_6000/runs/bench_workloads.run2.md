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
Run:  [1/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 0.387072ms GPU, 0.402371ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.379376ms GPU, 0.51s total GPU, 0.51s total wall, 1340x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.138629ms GPU, 0.153249ms CPU, 0.04s total GPU, 0.07s total wall, 310x 
Pass: Batch: 0.145582ms GPU, 0.51s total GPU, 0.51s total wall, 3481x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.335793ms GPU, 0.350477ms CPU, 0.14s total GPU, 0.18s total wall, 414x 
Pass: Batch: 0.330367ms GPU, 0.52s total GPU, 0.52s total wall, 1580x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 0.655308ms GPU, 0.669900ms CPU, 0.24s total GPU, 0.27s total wall, 364x 
Pass: Batch: 0.647171ms GPU, 0.50s total GPU, 0.50s total wall, 776x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 0.810217ms GPU, 0.824892ms CPU, 0.28s total GPU, 0.31s total wall, 346x 
Pass: Batch: 0.806702ms GPU, 0.52s total GPU, 0.52s total wall, 648x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.146012ms GPU, 0.160512ms CPU, 0.05s total GPU, 0.09s total wall, 366x 
Pass: Batch: 0.139843ms GPU, 0.50s total GPU, 0.50s total wall, 3582x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 0.337320ms GPU, 0.351786ms CPU, 0.12s total GPU, 0.15s total wall, 350x 
Pass: Batch: 0.334003ms GPU, 1.45s total GPU, 1.45s total wall, 4338x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 0.708467ms GPU, 0.722996ms CPU, 0.28s total GPU, 0.32s total wall, 394x 
Pass: Batch: 0.704096ms GPU, 0.53s total GPU, 0.53s total wall, 756x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 0.892416ms GPU, 0.907043ms CPU, 0.27s total GPU, 0.30s total wall, 302x 
Pass: Batch: 0.887482ms GPU, 0.52s total GPU, 0.52s total wall, 588x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.182586ms GPU, 0.197047ms CPU, 0.07s total GPU, 0.10s total wall, 370x 
Pass: Batch: 0.175843ms GPU, 1.49s total GPU, 1.49s total wall, 8496x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 0.372725ms GPU, 0.387117ms CPU, 0.14s total GPU, 0.17s total wall, 368x 
Pass: Batch: 0.368818ms GPU, 1.41s total GPU, 1.41s total wall, 3825x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 0.729987ms GPU, 0.744474ms CPU, 0.37s total GPU, 0.42s total wall, 510x 
Pass: Batch: 0.725395ms GPU, 0.53s total GPU, 0.53s total wall, 727x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 0.892314ms GPU, 0.906773ms CPU, 0.32s total GPU, 0.36s total wall, 362x 
Pass: Batch: 0.887031ms GPU, 0.52s total GPU, 0.52s total wall, 588x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.142033ms GPU, 2.156496ms CPU, 0.64s total GPU, 0.67s total wall, 300x 
Pass: Batch: 2.137870ms GPU, 0.64s total GPU, 0.64s total wall, 300x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.143101ms GPU, 2.157596ms CPU, 0.66s total GPU, 0.69s total wall, 306x 
Pass: Batch: 2.139313ms GPU, 0.65s total GPU, 0.65s total wall, 306x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.149341ms GPU, 2.163844ms CPU, 0.65s total GPU, 0.68s total wall, 302x 
Pass: Batch: 2.145270ms GPU, 0.65s total GPU, 0.65s total wall, 302x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.158368ms GPU, 2.172822ms CPU, 0.68s total GPU, 0.71s total wall, 314x 
Pass: Batch: 2.154343ms GPU, 0.68s total GPU, 0.68s total wall, 314x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.821248ms GPU, 0.836071ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.816515ms GPU, 0.52s total GPU, 0.52s total wall, 638x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.820973ms GPU, 0.835439ms CPU, 0.39s total GPU, 0.43s total wall, 470x 
Pass: Batch: 0.816369ms GPU, 0.52s total GPU, 0.52s total wall, 638x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.821032ms GPU, 0.835530ms CPU, 0.29s total GPU, 0.33s total wall, 356x 
Pass: Batch: 0.816051ms GPU, 0.52s total GPU, 0.52s total wall, 637x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.821248ms GPU, 0.836263ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.816117ms GPU, 0.52s total GPU, 0.52s total wall, 637x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268381ms GPU, 0.283131ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.263102ms GPU, 0.51s total GPU, 0.51s total wall, 1939x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268446ms GPU, 0.282977ms CPU, 0.01s total GPU, 0.01s total wall, 26x 
Pass: Batch: 0.263099ms GPU, 0.51s total GPU, 0.51s total wall, 1930x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268288ms GPU, 0.283166ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.263191ms GPU, 0.51s total GPU, 0.51s total wall, 1934x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268350ms GPU, 0.282789ms CPU, 0.05s total GPU, 0.07s total wall, 192x 
Pass: Batch: 0.263182ms GPU, 0.50s total GPU, 0.50s total wall, 1915x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.475145ms GPU, 0.489552ms CPU, 0.08s total GPU, 0.10s total wall, 178x 
Pass: Batch: 0.472017ms GPU, 0.52s total GPU, 0.52s total wall, 1104x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 0.475136ms GPU, 0.489624ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.472056ms GPU, 0.52s total GPU, 0.52s total wall, 1105x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 0.475136ms GPU, 0.490009ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.472024ms GPU, 0.52s total GPU, 0.52s total wall, 1100x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 0.475136ms GPU, 0.489881ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.472012ms GPU, 0.52s total GPU, 0.52s total wall, 1103x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 0.866663ms GPU, 0.881163ms CPU, 0.28s total GPU, 0.31s total wall, 318x 
Pass: Batch: 0.865748ms GPU, 0.52s total GPU, 0.52s total wall, 606x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.866576ms GPU, 0.881062ms CPU, 0.34s total GPU, 0.38s total wall, 394x 
Pass: Batch: 0.865918ms GPU, 0.52s total GPU, 0.52s total wall, 605x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.866630ms GPU, 0.881061ms CPU, 0.31s total GPU, 0.34s total wall, 352x 
Pass: Batch: 0.866033ms GPU, 0.52s total GPU, 0.52s total wall, 605x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 0.866545ms GPU, 0.880975ms CPU, 0.52s total GPU, 0.58s total wall, 600x 
Pass: Batch: 0.866012ms GPU, 0.52s total GPU, 0.52s total wall, 606x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.391417ms GPU, 0.405853ms CPU, 0.10s total GPU, 0.13s total wall, 262x 
Pass: Batch: 0.385825ms GPU, 0.52s total GPU, 0.52s total wall, 1335x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.391370ms GPU, 0.405912ms CPU, 0.12s total GPU, 0.15s total wall, 302x 
Pass: Batch: 0.385895ms GPU, 0.52s total GPU, 0.52s total wall, 1336x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.391168ms GPU, 0.405735ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.385735ms GPU, 0.51s total GPU, 0.51s total wall, 1335x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.391295ms GPU, 0.406000ms CPU, 0.01s total GPU, 0.02s total wall, 32x 
Pass: Batch: 0.385959ms GPU, 0.51s total GPU, 0.51s total wall, 1328x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 0.679021ms GPU, 0.693475ms CPU, 0.23s total GPU, 0.26s total wall, 336x 
Pass: Batch: 0.674861ms GPU, 0.52s total GPU, 0.52s total wall, 768x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 0.679658ms GPU, 0.694134ms CPU, 0.21s total GPU, 0.24s total wall, 308x 
Pass: Batch: 0.674734ms GPU, 0.52s total GPU, 0.52s total wall, 770x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 0.681945ms GPU, 0.696352ms CPU, 0.04s total GPU, 0.05s total wall, 60x 
Pass: Batch: 0.676645ms GPU, 0.52s total GPU, 0.52s total wall, 766x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 0.684305ms GPU, 0.698751ms CPU, 0.19s total GPU, 0.21s total wall, 274x 
Pass: Batch: 0.679567ms GPU, 0.52s total GPU, 0.52s total wall, 765x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 0.792576ms GPU, 0.807279ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.791153ms GPU, 0.52s total GPU, 0.52s total wall, 662x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 0.794728ms GPU, 0.809132ms CPU, 0.36s total GPU, 0.41s total wall, 456x 
Pass: Batch: 0.791669ms GPU, 0.52s total GPU, 0.52s total wall, 659x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 0.794758ms GPU, 0.809255ms CPU, 0.04s total GPU, 0.04s total wall, 46x 
Pass: Batch: 0.791698ms GPU, 0.52s total GPU, 0.52s total wall, 660x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 0.794802ms GPU, 0.809201ms CPU, 0.08s total GPU, 0.09s total wall, 102x 
Pass: Batch: 0.791721ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 0.747875ms GPU, 0.762353ms CPU, 0.07s total GPU, 0.08s total wall, 92x 
Pass: Batch: 0.744786ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 0.747836ms GPU, 0.762307ms CPU, 0.22s total GPU, 0.25s total wall, 300x 
Pass: Batch: 0.744808ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 0.747793ms GPU, 0.762276ms CPU, 0.32s total GPU, 0.36s total wall, 430x 
Pass: Batch: 0.744807ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 0.747845ms GPU, 0.762198ms CPU, 0.43s total GPU, 0.48s total wall, 570x 
Pass: Batch: 0.744751ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.271025ms GPU, 0.285584ms CPU, 0.13s total GPU, 0.18s total wall, 470x 
Pass: Batch: 0.259098ms GPU, 0.50s total GPU, 0.50s total wall, 1938x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.266990ms GPU, 0.283217ms CPU, 0.12s total GPU, 0.17s total wall, 434x 
Pass: Batch: 0.242965ms GPU, 0.51s total GPU, 0.51s total wall, 2109x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 1.336554ms GPU, 1.352771ms CPU, 0.61s total GPU, 0.66s total wall, 454x 
Pass: Batch: 1.323382ms GPU, 0.60s total GPU, 0.60s total wall, 454x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 1.350338ms GPU, 1.366642ms CPU, 0.43s total GPU, 0.47s total wall, 322x 
Pass: Batch: 1.337153ms GPU, 0.52s total GPU, 0.52s total wall, 391x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.350537ms GPU, 1.366815ms CPU, 0.42s total GPU, 0.45s total wall, 310x 
Pass: Batch: 1.336881ms GPU, 0.52s total GPU, 0.52s total wall, 391x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.265924ms GPU, 0.282189ms CPU, 0.12s total GPU, 0.17s total wall, 462x 
Pass: Batch: 0.243042ms GPU, 0.52s total GPU, 0.52s total wall, 2132x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.223964ms GPU, 1.240112ms CPU, 0.46s total GPU, 0.50s total wall, 374x 
Pass: Batch: 1.216946ms GPU, 0.51s total GPU, 0.51s total wall, 422x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.310772ms GPU, 1.326892ms CPU, 0.46s total GPU, 0.49s total wall, 348x 
Pass: Batch: 1.304030ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 1.310724ms GPU, 1.326819ms CPU, 0.51s total GPU, 0.55s total wall, 386x 
Pass: Batch: 1.303952ms GPU, 0.52s total GPU, 0.52s total wall, 402x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.719096ms GPU, 0.735214ms CPU, 0.40s total GPU, 0.46s total wall, 560x 
Pass: Batch: 0.732316ms GPU, 0.53s total GPU, 0.53s total wall, 730x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.719055ms GPU, 0.735160ms CPU, 0.24s total GPU, 0.28s total wall, 336x 
Pass: Batch: 0.727105ms GPU, 0.53s total GPU, 0.53s total wall, 728x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.718841ms GPU, 0.735009ms CPU, 0.24s total GPU, 0.27s total wall, 328x 
Pass: Batch: 0.727850ms GPU, 0.53s total GPU, 0.53s total wall, 726x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.718605ms GPU, 0.734775ms CPU, 0.22s total GPU, 0.26s total wall, 312x 
Pass: Batch: 0.728212ms GPU, 0.53s total GPU, 0.53s total wall, 731x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.524395ms GPU, 0.540761ms CPU, 0.19s total GPU, 0.23s total wall, 364x 
Pass: Batch: 0.516285ms GPU, 0.52s total GPU, 0.52s total wall, 1013x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.524120ms GPU, 0.540339ms CPU, 0.34s total GPU, 0.41s total wall, 648x 
Pass: Batch: 0.516204ms GPU, 0.51s total GPU, 0.51s total wall, 995x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.524125ms GPU, 0.540338ms CPU, 0.21s total GPU, 0.26s total wall, 408x 
Pass: Batch: 0.516095ms GPU, 0.51s total GPU, 0.51s total wall, 981x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.521207ms GPU, 0.537450ms CPU, 0.26s total GPU, 0.31s total wall, 490x 
Pass: Batch: 0.513040ms GPU, 0.52s total GPU, 0.52s total wall, 1017x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 0.780752ms GPU, 0.796990ms CPU, 0.25s total GPU, 0.29s total wall, 326x 
Pass: Batch: 0.778302ms GPU, 0.53s total GPU, 0.53s total wall, 675x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 0.780579ms GPU, 0.796690ms CPU, 0.24s total GPU, 0.28s total wall, 310x 
Pass: Batch: 0.778124ms GPU, 0.52s total GPU, 0.52s total wall, 673x
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 0.780619ms GPU, 0.796872ms CPU, 0.25s total GPU, 0.28s total wall, 316x 
Pass: Batch: 0.777892ms GPU, 0.52s total GPU, 0.52s total wall, 674x
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 0.778161ms GPU, 0.794299ms CPU, 0.28s total GPU, 0.33s total wall, 366x 
Pass: Batch: 0.775068ms GPU, 0.52s total GPU, 0.52s total wall, 676x
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.618990ms GPU, 0.635070ms CPU, 0.22s total GPU, 0.26s total wall, 356x 
Pass: Batch: 0.614937ms GPU, 0.52s total GPU, 0.52s total wall, 846x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 0.618950ms GPU, 0.635213ms CPU, 0.19s total GPU, 0.22s total wall, 302x 
Pass: Batch: 0.614997ms GPU, 0.52s total GPU, 0.52s total wall, 845x
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 0.619034ms GPU, 0.635322ms CPU, 0.31s total GPU, 0.37s total wall, 502x 
Pass: Batch: 0.614913ms GPU, 0.52s total GPU, 0.52s total wall, 848x
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 0.618895ms GPU, 0.635083ms CPU, 0.19s total GPU, 0.22s total wall, 302x 
Pass: Batch: 0.614880ms GPU, 0.52s total GPU, 0.52s total wall, 845x
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.183260ms GPU, 1.200510ms CPU, 0.39s total GPU, 0.42s total wall, 330x 
Pass: Batch: 1.179172ms GPU, 0.52s total GPU, 0.52s total wall, 443x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 2.518247ms GPU, 2.535453ms CPU, 1.42s total GPU, 1.47s total wall, 562x 
Pass: Batch: 2.514875ms GPU, 1.41s total GPU, 1.41s total wall, 562x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 4.413985ms GPU, 4.431152ms CPU, 3.30s total GPU, 3.37s total wall, 748x 
Pass: Batch: 4.403374ms GPU, 3.29s total GPU, 3.29s total wall, 748x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 4.569961ms GPU, 4.587110ms CPU, 1.65s total GPU, 1.68s total wall, 360x 
Pass: Batch: 4.562165ms GPU, 1.64s total GPU, 1.64s total wall, 360x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.134333ms GPU, 1.151650ms CPU, 0.37s total GPU, 0.41s total wall, 328x 
Pass: Batch: 1.129909ms GPU, 0.52s total GPU, 0.52s total wall, 462x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 2.575963ms GPU, 2.593089ms CPU, 1.30s total GPU, 1.36s total wall, 506x 
Pass: Batch: 2.583453ms GPU, 1.31s total GPU, 1.31s total wall, 506x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 4.332492ms GPU, 4.349732ms CPU, 2.56s total GPU, 2.62s total wall, 590x 
Pass: Batch: 4.327110ms GPU, 2.55s total GPU, 2.55s total wall, 590x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 4.672805ms GPU, 4.689963ms CPU, 1.43s total GPU, 1.46s total wall, 306x 
Pass: Batch: 4.669112ms GPU, 1.43s total GPU, 1.43s total wall, 306x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.813774ms GPU, 18.830121ms CPU, 7.04s total GPU, 7.08s total wall, 374x 
Pass: Batch: 18.811592ms GPU, 7.04s total GPU, 7.04s total wall, 374x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.814206ms GPU, 18.830526ms CPU, 6.40s total GPU, 6.43s total wall, 340x 
Pass: Batch: 18.809823ms GPU, 6.40s total GPU, 6.40s total wall, 340x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.812679ms GPU, 18.828830ms CPU, 8.05s total GPU, 8.10s total wall, 428x 
Pass: Batch: 18.810430ms GPU, 8.05s total GPU, 8.05s total wall, 428x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.811456ms GPU, 18.827670ms CPU, 7.75s total GPU, 7.79s total wall, 412x 
Pass: Batch: 18.810502ms GPU, 7.75s total GPU, 7.75s total wall, 412x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.640787ms GPU, 2.656813ms CPU, 0.86s total GPU, 0.89s total wall, 324x 
Pass: Batch: 2.637773ms GPU, 0.85s total GPU, 0.85s total wall, 324x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.640817ms GPU, 2.656776ms CPU, 0.83s total GPU, 0.87s total wall, 316x 
Pass: Batch: 2.637429ms GPU, 0.83s total GPU, 0.83s total wall, 316x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.640565ms GPU, 2.656547ms CPU, 1.14s total GPU, 1.19s total wall, 432x 
Pass: Batch: 2.637492ms GPU, 1.14s total GPU, 1.14s total wall, 432x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.640852ms GPU, 2.656848ms CPU, 0.81s total GPU, 0.84s total wall, 306x 
Pass: Batch: 2.637590ms GPU, 0.81s total GPU, 0.81s total wall, 306x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.937474ms GPU, 1.953943ms CPU, 0.10s total GPU, 0.11s total wall, 52x 
Pass: Batch: 1.934812ms GPU, 0.52s total GPU, 0.52s total wall, 271x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.937526ms GPU, 1.953468ms CPU, 0.59s total GPU, 0.62s total wall, 306x 
Pass: Batch: 1.934828ms GPU, 0.59s total GPU, 0.59s total wall, 306x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.937562ms GPU, 1.953786ms CPU, 0.58s total GPU, 0.61s total wall, 300x 
Pass: Batch: 1.934882ms GPU, 0.58s total GPU, 0.58s total wall, 300x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.937650ms GPU, 1.953734ms CPU, 0.60s total GPU, 0.63s total wall, 310x 
Pass: Batch: 1.934858ms GPU, 0.60s total GPU, 0.60s total wall, 310x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 4.517013ms GPU, 4.534305ms CPU, 1.41s total GPU, 1.44s total wall, 312x 
Pass: Batch: 4.512548ms GPU, 1.41s total GPU, 1.41s total wall, 312x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 4.516579ms GPU, 4.533702ms CPU, 1.92s total GPU, 1.97s total wall, 426x 
Pass: Batch: 4.512838ms GPU, 1.92s total GPU, 1.92s total wall, 426x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 4.517746ms GPU, 4.534830ms CPU, 1.40s total GPU, 1.43s total wall, 310x 
Pass: Batch: 4.514063ms GPU, 1.40s total GPU, 1.40s total wall, 310x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 4.526504ms GPU, 4.543675ms CPU, 1.44s total GPU, 1.47s total wall, 318x 
Pass: Batch: 4.522734ms GPU, 1.44s total GPU, 1.44s total wall, 318x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 5.870443ms GPU, 5.887645ms CPU, 1.78s total GPU, 1.82s total wall, 304x 
Pass: Batch: 5.866422ms GPU, 1.78s total GPU, 1.78s total wall, 304x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 5.869804ms GPU, 5.887249ms CPU, 2.03s total GPU, 2.07s total wall, 346x 
Pass: Batch: 5.865300ms GPU, 2.03s total GPU, 2.03s total wall, 346x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 5.869547ms GPU, 5.886680ms CPU, 1.97s total GPU, 2.01s total wall, 336x 
Pass: Batch: 5.865283ms GPU, 1.97s total GPU, 1.97s total wall, 336x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 5.870025ms GPU, 5.887253ms CPU, 2.23s total GPU, 2.27s total wall, 380x 
Pass: Batch: 5.864982ms GPU, 2.23s total GPU, 2.23s total wall, 380x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 8.295758ms GPU, 8.311698ms CPU, 3.40s total GPU, 3.44s total wall, 410x 
Pass: Batch: 8.292857ms GPU, 3.40s total GPU, 3.40s total wall, 410x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 8.296154ms GPU, 8.312195ms CPU, 3.00s total GPU, 3.04s total wall, 362x 
Pass: Batch: 8.293271ms GPU, 3.00s total GPU, 3.00s total wall, 362x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 8.295534ms GPU, 8.311545ms CPU, 5.24s total GPU, 5.31s total wall, 632x 
Pass: Batch: 8.293058ms GPU, 5.24s total GPU, 5.24s total wall, 632x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 8.296289ms GPU, 8.312233ms CPU, 2.65s total GPU, 2.69s total wall, 320x 
Pass: Batch: 8.292563ms GPU, 2.65s total GPU, 2.65s total wall, 320x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.220303ms GPU, 0.236514ms CPU, 0.10s total GPU, 0.13s total wall, 434x 
Pass: Batch: 0.213558ms GPU, 0.51s total GPU, 0.51s total wall, 2384x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.218870ms GPU, 0.234894ms CPU, 0.06s total GPU, 0.08s total wall, 268x 
Pass: Batch: 0.218654ms GPU, 0.53s total GPU, 0.53s total wall, 2405x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.211469ms GPU, 0.227645ms CPU, 0.08s total GPU, 0.11s total wall, 362x 
Pass: Batch: 0.208041ms GPU, 0.51s total GPU, 0.51s total wall, 2471x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.287085ms GPU, 0.303060ms CPU, 0.11s total GPU, 0.14s total wall, 382x 
Pass: Batch: 0.281911ms GPU, 0.51s total GPU, 0.51s total wall, 1802x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 1.638634ms GPU, 1.654758ms CPU, 0.61s total GPU, 0.65s total wall, 374x 
Pass: Batch: 1.635848ms GPU, 0.61s total GPU, 0.61s total wall, 374x
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 2.326479ms GPU, 2.342614ms CPU, 0.88s total GPU, 0.91s total wall, 378x 
Pass: Batch: 2.325144ms GPU, 0.88s total GPU, 0.88s total wall, 378x
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 2.326151ms GPU, 2.342282ms CPU, 0.79s total GPU, 0.82s total wall, 338x 
Pass: Batch: 2.324192ms GPU, 0.79s total GPU, 0.79s total wall, 338x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.523440ms GPU, 1.539696ms CPU, 0.52s total GPU, 0.55s total wall, 344x 
Pass: Batch: 1.529395ms GPU, 0.53s total GPU, 0.53s total wall, 344x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.523825ms GPU, 1.539867ms CPU, 0.62s total GPU, 0.66s total wall, 408x 
Pass: Batch: 1.534552ms GPU, 0.63s total GPU, 0.63s total wall, 408x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.522947ms GPU, 1.539061ms CPU, 0.48s total GPU, 0.51s total wall, 318x 
Pass: Batch: 1.531817ms GPU, 0.53s total GPU, 0.53s total wall, 343x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.30e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.530468ms GPU, 1.546498ms CPU, 1.42s total GPU, 1.50s total wall, 926x 
Pass: Batch: 1.545072ms GPU, 1.43s total GPU, 1.43s total wall, 926x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.16e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 18.659281ms GPU, 18.675756ms CPU, 7.61s total GPU, 7.65s total wall, 408x 
Pass: Batch: 18.657250ms GPU, 7.61s total GPU, 7.61s total wall, 408x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 18.658638ms GPU, 18.675022ms CPU, 6.98s total GPU, 7.01s total wall, 374x 
Pass: Batch: 18.657496ms GPU, 6.98s total GPU, 6.98s total wall, 374x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 18.660635ms GPU, 18.676944ms CPU, 10.79s total GPU, 10.84s total wall, 578x 
Pass: Batch: 18.659847ms GPU, 10.79s total GPU, 10.79s total wall, 578x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.31e-12
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 18.662424ms GPU, 18.678824ms CPU, 9.70s total GPU, 9.75s total wall, 520x 
Pass: Batch: 18.660231ms GPU, 9.70s total GPU, 9.70s total wall, 520x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.20e-12
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 0.746266ms GPU, 0.762381ms CPU, 0.38s total GPU, 0.42s total wall, 504x 
Pass: Batch: 0.764649ms GPU, 0.53s total GPU, 0.53s total wall, 693x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 0.750733ms GPU, 0.766793ms CPU, 0.43s total GPU, 0.48s total wall, 574x 
Pass: Batch: 0.771047ms GPU, 0.53s total GPU, 0.53s total wall, 689x
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 0.761342ms GPU, 0.777488ms CPU, 0.62s total GPU, 0.69s total wall, 810x 
Pass: Batch: 0.783173ms GPU, 0.63s total GPU, 0.63s total wall, 810x
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 0.791058ms GPU, 0.807166ms CPU, 0.44s total GPU, 0.48s total wall, 550x 
Pass: Batch: 0.812068ms GPU, 0.53s total GPU, 0.53s total wall, 654x
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 1.283954ms GPU, 1.300166ms CPU, 0.49s total GPU, 0.52s total wall, 380x 
Pass: Batch: 1.290967ms GPU, 0.53s total GPU, 0.53s total wall, 407x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 1.296128ms GPU, 1.312148ms CPU, 1.31s total GPU, 1.40s total wall, 1010x 
Pass: Batch: 1.306008ms GPU, 1.32s total GPU, 1.32s total wall, 1010x
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 1.311709ms GPU, 1.327690ms CPU, 0.43s total GPU, 0.46s total wall, 330x 
Pass: Batch: 1.324365ms GPU, 0.53s total GPU, 0.53s total wall, 400x
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 1.374441ms GPU, 1.392080ms CPU, 0.45s total GPU, 0.48s total wall, 326x 
Pass: Batch: 1.377422ms GPU, 0.53s total GPU, 0.53s total wall, 382x
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.408316ms GPU, 1.424426ms CPU, 0.43s total GPU, 0.46s total wall, 306x 
Pass: Batch: 1.405472ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 1.408396ms GPU, 1.424529ms CPU, 0.42s total GPU, 0.45s total wall, 300x 
Pass: Batch: 1.405938ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 1.408323ms GPU, 1.424371ms CPU, 0.61s total GPU, 0.65s total wall, 436x 
Pass: Batch: 1.405698ms GPU, 0.61s total GPU, 0.61s total wall, 436x
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 1.408246ms GPU, 1.424507ms CPU, 0.42s total GPU, 0.45s total wall, 300x 
Pass: Batch: 1.405741ms GPU, 0.52s total GPU, 0.52s total wall, 373x
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |        TC_FP64_32lane | 503316480 |     10x | 402.371 us | 0.35% | 387.072 us | 0.00% |   1.300T |   1340x | 379.376 us |       1.06e-15 |    1.06e-15 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |    310x | 153.249 us | 1.09% | 138.629 us | 0.98% |   3.631T |   3481x | 145.582 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    414x | 350.477 us | 3.51% | 335.793 us | 3.67% |   1.499T |   1580x | 330.367 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    364x | 669.900 us | 2.64% | 655.308 us | 2.71% | 768.062G |    776x | 647.171 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    346x | 824.892 us | 0.22% | 810.217 us | 0.17% | 621.212G |    648x | 806.702 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |    366x | 160.512 us | 0.72% | 146.012 us | 0.65% |   3.447T |   3582x | 139.843 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    350x | 351.786 us | 2.62% | 337.320 us | 2.72% |   1.492T |   4338x | 334.003 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    394x | 722.996 us | 1.25% | 708.467 us | 1.27% | 710.430G |    756x | 704.096 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    302x | 907.043 us | 0.38% | 892.416 us | 0.38% | 563.993G |    588x | 887.482 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    370x | 197.047 us | 0.67% | 182.586 us | 0.50% |   2.757T |   8496x | 175.843 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    368x | 387.117 us | 2.34% | 372.725 us | 2.43% |   1.350T |   3825x | 368.818 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    510x | 744.474 us | 1.31% | 729.987 us | 1.34% | 689.487G |    727x | 725.395 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    362x | 906.773 us | 0.39% | 892.314 us | 0.39% | 564.057G |    588x | 887.031 us |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    300x |   2.156 ms | 0.03% |   2.142 ms | 0.02% | 234.971G |    300x |   2.138 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    306x |   2.158 ms | 0.07% |   2.143 ms | 0.05% | 234.854G |    306x |   2.139 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    302x |   2.164 ms | 0.09% |   2.149 ms | 0.07% | 234.172G |    302x |   2.145 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    314x |   2.173 ms | 0.04% |   2.158 ms | 0.03% | 233.193G |    314x |   2.154 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |     10x | 836.071 us | 0.14% | 821.248 us | 0.00% | 612.868G |    638x | 816.515 us |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    470x | 835.439 us | 0.16% | 820.973 us | 0.10% | 613.073G |    638x | 816.369 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    356x | 835.530 us | 0.12% | 821.032 us | 0.10% | 613.029G |    637x | 816.051 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |     10x | 836.263 us | 0.11% | 821.248 us | 0.00% | 612.868G |    637x | 816.117 us |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |     22x | 283.131 us | 0.40% | 268.381 us | 0.16% |   1.875T |   1939x | 263.102 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |     26x | 282.977 us | 0.43% | 268.446 us | 0.21% |   1.875T |   1930x | 263.099 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |     10x | 283.166 us | 0.34% | 268.288 us | 0.00% |   1.876T |   1934x | 263.191 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    192x | 282.789 us | 0.34% | 268.350 us | 0.23% |   1.876T |   1915x | 263.182 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |    178x | 489.552 us | 0.16% | 475.145 us | 0.06% |   1.059T |   1104x | 472.017 us |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |     10x | 489.624 us | 0.22% | 475.136 us | 0.00% |   1.059T |   1105x | 472.056 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |     10x | 490.009 us | 0.21% | 475.136 us | 0.00% |   1.059T |   1100x | 472.024 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |     10x | 489.881 us | 0.22% | 475.136 us | 0.00% |   1.059T |   1103x | 472.012 us |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    318x | 881.163 us | 0.18% | 866.663 us | 0.16% | 580.752G |    606x | 865.748 us |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    394x | 881.062 us | 0.15% | 866.576 us | 0.13% | 580.810G |    605x | 865.918 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    352x | 881.061 us | 0.16% | 866.630 us | 0.14% | 580.775G |    605x | 866.033 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    600x | 880.975 us | 0.17% | 866.545 us | 0.14% | 580.832G |    606x | 866.012 us |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    262x | 405.853 us | 0.44% | 391.417 us | 0.43% |   1.286T |   1335x | 385.825 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    302x | 405.912 us | 0.61% | 391.370 us | 0.41% |   1.286T |   1336x | 385.895 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |     10x | 405.735 us | 0.29% | 391.168 us | 0.00% |   1.287T |   1335x | 385.735 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |     32x | 406.000 us | 0.25% | 391.295 us | 0.13% |   1.286T |   1328x | 385.959 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    336x | 693.475 us | 0.17% | 679.021 us | 0.15% | 741.238G |    768x | 674.861 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    308x | 694.134 us | 0.15% | 679.658 us | 0.12% | 740.544G |    770x | 674.734 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |     60x | 696.352 us | 0.13% | 681.945 us | 0.11% | 738.060G |    766x | 676.645 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    274x | 698.751 us | 0.13% | 684.305 us | 0.10% | 735.514G |    765x | 679.567 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |     10x | 807.279 us | 0.12% | 792.576 us | 0.00% | 635.039G |    662x | 791.153 us |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    456x | 809.132 us | 0.12% | 794.728 us | 0.10% | 633.319G |    659x | 791.669 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |     46x | 809.255 us | 0.13% | 794.758 us | 0.10% | 633.296G |    660x | 791.698 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |    102x | 809.201 us | 0.11% | 794.802 us | 0.09% | 633.260G |    661x | 791.721 us |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |    Native_FP64_Horner | 503316480 |     92x | 762.353 us | 0.12% | 747.875 us | 0.11% | 672.995G |    702x | 744.786 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |    300x | 762.307 us | 0.13% | 747.836 us | 0.10% | 673.031G |    702x | 744.808 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |    430x | 762.276 us | 0.16% | 747.793 us | 0.09% | 673.070G |    702x | 744.807 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |    570x | 762.198 us | 0.12% | 747.845 us | 0.10% | 673.023G |    702x | 744.751 us |       0.00e+00 |    0.00e+00 |    PASS |

## bench_stencil27

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |        TC_FP64_ZStream | 452984832 |    470x | 285.584 us | 0.42% | 271.025 us | 0.38% |   1.671T |   1.002 TB/s | 62.73% |   1938x | 259.098 us |       9.09e-16 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    434x | 283.217 us | 2.52% | 266.990 us | 2.58% |   1.697T |   1.017 TB/s | 63.68% |   2109x | 242.965 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    454x |   1.353 ms | 1.40% |   1.337 ms | 1.41% | 338.920G | 203.213 GB/s | 12.72% |    454x |   1.323 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |    322x |   1.367 ms | 0.29% |   1.350 ms | 0.27% | 335.460G | 201.139 GB/s | 12.59% |    391x |   1.337 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    310x |   1.367 ms | 0.28% |   1.351 ms | 0.28% | 335.411G | 201.110 GB/s | 12.59% |    391x |   1.337 ms |       0.00e+00 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    462x | 282.189 us | 0.80% | 265.924 us | 0.76% |   1.703T |   1.021 TB/s | 63.93% |   2132x | 243.042 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    374x |   1.240 ms | 0.99% |   1.224 ms | 1.00% | 370.096G | 221.907 GB/s | 13.89% |    422x |   1.217 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    348x |   1.327 ms | 0.17% |   1.311 ms | 0.15% | 345.586G | 207.211 GB/s | 12.97% |    401x |   1.304 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |    386x |   1.327 ms | 0.17% |   1.311 ms | 0.15% | 345.599G | 207.218 GB/s | 12.97% |    402x |   1.304 ms |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    560x | 735.214 us | 0.24% | 719.096 us | 0.19% | 629.937G | 377.705 GB/s | 23.64% |    730x | 732.316 us |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    336x | 735.160 us | 0.25% | 719.055 us | 0.20% | 629.973G | 377.726 GB/s | 23.64% |    728x | 727.105 us |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    328x | 735.009 us | 0.29% | 718.841 us | 0.20% | 630.160G | 377.838 GB/s | 23.65% |    726x | 727.850 us |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    312x | 734.775 us | 0.24% | 718.605 us | 0.20% | 630.367G | 377.963 GB/s | 23.66% |    731x | 728.212 us |       1.10e-15 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    364x | 540.761 us | 1.23% | 524.395 us | 1.26% | 863.823G | 517.941 GB/s | 32.42% |   1013x | 516.285 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    648x | 540.339 us | 1.19% | 524.120 us | 1.19% | 864.277G | 518.213 GB/s | 32.44% |    995x | 516.204 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    408x | 540.338 us | 1.21% | 524.125 us | 1.24% | 864.269G | 518.208 GB/s | 32.44% |    981x | 516.095 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    490x | 537.450 us | 0.78% | 521.207 us | 0.79% | 869.107G | 521.109 GB/s | 32.62% |   1017x | 513.040 us |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    326x | 796.990 us | 0.26% | 780.752 us | 0.22% | 580.190G | 347.877 GB/s | 21.78% |    675x | 778.302 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    310x | 796.690 us | 0.23% | 780.579 us | 0.21% | 580.319G | 347.954 GB/s | 21.78% |    673x | 778.124 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    316x | 796.872 us | 0.26% | 780.619 us | 0.22% | 580.290G | 347.937 GB/s | 21.78% |    674x | 777.892 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    366x | 794.299 us | 0.26% | 778.161 us | 0.22% | 582.122G | 349.035 GB/s | 21.85% |    676x | 775.068 us |       0.00e+00 |    PASS |
|              Smooth |    Native_FP64_ZStream | 452984832 |    356x | 635.070 us | 0.25% | 618.990 us | 0.21% | 731.812G | 438.788 GB/s | 27.47% |    846x | 614.937 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    302x | 635.213 us | 0.27% | 618.950 us | 0.23% | 731.861G | 438.817 GB/s | 27.47% |    845x | 614.997 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    502x | 635.322 us | 0.27% | 619.034 us | 0.22% | 731.761G | 438.758 GB/s | 27.46% |    848x | 614.913 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    302x | 635.083 us | 0.25% | 618.895 us | 0.22% | 731.925G | 438.856 GB/s | 27.47% |    845x | 614.880 us |       0.00e+00 |    PASS |

## bench_nbody

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|-------------|---------|
|             Uniform |       BFP64_DualPipe |    268435456 |    330x |  1.201 ms | 0.19% |  1.183 ms | 0.18% | 226.861G |    443x |  1.179 ms |       8.87e+00 |    1.61e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    562x |  2.535 ms | 2.04% |  2.518 ms | 2.06% | 106.596G |    562x |  2.515 ms |       7.90e+00 |    2.03e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    748x |  4.431 ms | 1.13% |  4.414 ms | 1.14% |  60.815G |    748x |  4.403 ms |       7.70e+00 |    3.28e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    360x |  4.587 ms | 1.21% |  4.570 ms | 1.22% |  58.739G |    360x |  4.562 ms |       8.22e+00 |    1.41e-11 |    PASS |
|             Uniform |      BFP64_Cubic_58b |    268435456 |    328x |  1.152 ms | 0.08% |  1.134 ms | 0.06% | 236.646G |    462x |  1.130 ms |       8.58e+00 |    4.10e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    506x |  2.593 ms | 2.69% |  2.576 ms | 2.70% | 104.208G |    506x |  2.583 ms |       8.73e+00 |    1.77e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    590x |  4.350 ms | 1.50% |  4.332 ms | 1.51% |  61.959G |    590x |  4.327 ms |       7.69e+00 |    4.35e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    306x |  4.690 ms | 0.04% |  4.673 ms | 0.03% |  57.446G |    306x |  4.669 ms |       8.54e+00 |    1.22e-11 |    PASS |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    374x | 18.830 ms | 0.04% | 18.814 ms | 0.04% |  14.268G |    374x | 18.812 ms |       1.59e+01 |    1.09e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    340x | 18.831 ms | 0.01% | 18.814 ms | 0.01% |  14.268G |    340x | 18.810 ms |       2.17e+01 |    1.67e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    428x | 18.829 ms | 0.01% | 18.813 ms | 0.01% |  14.269G |    428x | 18.810 ms |       1.61e+01 |    1.98e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    412x | 18.828 ms | 0.01% | 18.811 ms | 0.01% |  14.270G |    412x | 18.811 ms |       1.92e+01 |    1.68e-11 |    PASS |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    324x |  2.657 ms | 0.05% |  2.641 ms | 0.03% | 101.650G |    324x |  2.638 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    316x |  2.657 ms | 0.05% |  2.641 ms | 0.03% | 101.649G |    316x |  2.637 ms |       3.43e+03 |    9.80e-11 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    432x |  2.657 ms | 0.05% |  2.641 ms | 0.03% | 101.658G |    432x |  2.637 ms |       2.06e+03 |    8.78e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    306x |  2.657 ms | 0.05% |  2.641 ms | 0.04% | 101.647G |    306x |  2.638 ms |       2.43e+03 |    2.21e-10 |    FAIL |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |     52x |  1.954 ms | 0.06% |  1.937 ms | 0.02% | 138.549G |    271x |  1.935 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    306x |  1.953 ms | 0.06% |  1.938 ms | 0.02% | 138.545G |    306x |  1.935 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |    300x |  1.954 ms | 0.05% |  1.938 ms | 0.03% | 138.543G |    300x |  1.935 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |    310x |  1.954 ms | 0.06% |  1.938 ms | 0.03% | 138.537G |    310x |  1.935 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |         uFP64_SplitK |    268435456 |    312x |  4.534 ms | 0.04% |  4.517 ms | 0.03% |  59.428G |    312x |  4.513 ms |       7.14e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    426x |  4.534 ms | 0.03% |  4.517 ms | 0.03% |  59.433G |    426x |  4.513 ms |       1.36e+01 |    1.80e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    310x |  4.535 ms | 0.03% |  4.518 ms | 0.03% |  59.418G |    310x |  4.514 ms |       6.59e+00 |    1.67e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    318x |  4.544 ms | 0.03% |  4.527 ms | 0.03% |  59.303G |    318x |  4.523 ms |       6.15e+00 |    9.95e-12 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    304x |  5.888 ms | 0.04% |  5.870 ms | 0.04% |  45.727G |    304x |  5.866 ms |       7.14e+00 |    3.34e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    346x |  5.887 ms | 0.03% |  5.870 ms | 0.03% |  45.732G |    346x |  5.865 ms |       1.63e+01 |    1.39e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    336x |  5.887 ms | 0.03% |  5.870 ms | 0.02% |  45.734G |    336x |  5.865 ms |       6.16e+00 |    1.50e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    380x |  5.887 ms | 0.03% |  5.870 ms | 0.02% |  45.730G |    380x |  5.865 ms |       5.86e+00 |    9.64e-12 |    PASS |
|             Uniform |    Native_FP64_Tiled |    268435456 |    410x |  8.312 ms | 0.02% |  8.296 ms | 0.02% |  32.358G |    410x |  8.293 ms |       9.51e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    362x |  8.312 ms | 0.02% |  8.296 ms | 0.02% |  32.357G |    362x |  8.293 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    632x |  8.312 ms | 0.02% |  8.296 ms | 0.02% |  32.359G |    632x |  8.293 ms |       9.81e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    320x |  8.312 ms | 0.02% |  8.296 ms | 0.01% |  32.356G |    320x |  8.293 ms |       8.28e+01 |    0.00e+00 |    PASS |

## bench_fir64

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    434x | 236.514 us | 0.92% | 220.303 us | 0.65% |   4.874T |   1.218 TB/s | 76.27% |   2384x | 213.558 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    268x | 234.894 us | 0.55% | 218.870 us | 0.32% |   4.906T |   1.226 TB/s | 76.77% |   2405x | 218.654 us |       8.88e-16 |    6.40e-11 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    362x | 227.645 us | 0.64% | 211.469 us | 0.43% |   5.078T |   1.269 TB/s | 79.46% |   2471x | 208.041 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |    382x | 303.060 us | 0.63% | 287.085 us | 0.53% |   3.740T | 935.040 GB/s | 58.53% |   1802x | 281.911 us |       1.11e-15 |    2.69e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    374x |   1.655 ms | 0.15% |   1.639 ms | 0.13% | 655.267G | 163.817 GB/s | 10.25% |    374x |   1.636 ms |       1.11e-15 |    2.69e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    378x |   2.343 ms | 0.08% |   2.326 ms | 0.06% | 461.531G | 115.383 GB/s |  7.22% |    378x |   2.325 ms |       5.55e-16 |    1.41e-13 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    344x |   1.540 ms | 0.17% |   1.523 ms | 0.15% | 704.814G | 176.204 GB/s | 11.03% |    344x |   1.529 ms |       8.88e-16 |    4.05e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    408x |   1.540 ms | 0.15% |   1.524 ms | 0.13% | 704.636G | 176.159 GB/s | 11.03% |    408x |   1.535 ms |       6.68e-14 |    4.05e-11 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    408x |  18.676 ms | 0.01% |  18.659 ms | 0.01% |  57.545G |  14.386 GB/s |  0.90% |    408x |  18.657 ms |       8.88e-16 |    4.06e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    374x |  18.675 ms | 0.01% |  18.659 ms | 0.01% |  57.547G |  14.387 GB/s |  0.90% |    374x |  18.657 ms |       6.69e-14 |    4.06e-11 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    504x | 762.381 us | 0.95% | 746.266 us | 0.96% |   1.439T | 359.705 GB/s | 22.52% |    693x | 764.649 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    574x | 766.793 us | 0.78% | 750.733 us | 0.78% |   1.430T | 357.565 GB/s | 22.38% |    689x | 771.047 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    810x | 777.488 us | 0.79% | 761.342 us | 0.78% |   1.410T | 352.583 GB/s | 22.07% |    810x | 783.173 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    550x | 807.166 us | 0.68% | 791.058 us | 0.66% |   1.357T | 339.338 GB/s | 21.24% |    654x | 812.068 us |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |                uFP64 | 1073741824 |    380x |   1.300 ms | 0.18% |   1.284 ms | 0.14% | 836.277G | 209.070 GB/s | 13.09% |    407x |   1.291 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |   1010x |   1.312 ms | 0.37% |   1.296 ms | 0.36% | 828.422G | 207.106 GB/s | 12.96% |   1010x |   1.306 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    330x |   1.328 ms | 0.18% |   1.312 ms | 0.16% | 818.583G | 204.646 GB/s | 12.81% |    400x |   1.324 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    326x |   1.392 ms | 1.92% |   1.374 ms | 0.14% | 781.221G | 195.306 GB/s | 12.23% |    382x |   1.377 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |          Native_FP64 | 1073741824 |    306x |   1.424 ms | 0.10% |   1.408 ms | 0.07% | 762.430G | 190.608 GB/s | 11.93% |    373x |   1.405 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    300x |   1.425 ms | 0.09% |   1.408 ms | 0.07% | 762.386G | 190.597 GB/s | 11.93% |    373x |   1.406 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    436x |   1.424 ms | 0.09% |   1.408 ms | 0.07% | 762.426G | 190.607 GB/s | 11.93% |    436x |   1.406 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    300x |   1.425 ms | 0.16% |   1.408 ms | 0.07% | 762.467G | 190.617 GB/s | 11.93% |    373x |   1.406 ms |       0.00e+00 |    0.00e+00 |    PASS |
