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
Pass: Cold: 0.394639ms GPU, 0.408312ms CPU, 0.36s total GPU, 0.43s total wall, 916x 
Pass: Batch: 0.404104ms GPU, 0.52s total GPU, 0.52s total wall, 1284x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.133120ms GPU, 0.147610ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.129413ms GPU, 0.50s total GPU, 0.50s total wall, 3901x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.302031ms GPU, 0.316047ms CPU, 0.11s total GPU, 0.14s total wall, 378x 
Pass: Batch: 0.299320ms GPU, 0.52s total GPU, 0.52s total wall, 1727x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 0.596407ms GPU, 0.610363ms CPU, 0.25s total GPU, 0.28s total wall, 420x 
Pass: Batch: 0.597083ms GPU, 0.53s total GPU, 0.53s total wall, 891x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 0.787567ms GPU, 0.801384ms CPU, 0.58s total GPU, 0.63s total wall, 736x 
Pass: Batch: 0.793866ms GPU, 0.58s total GPU, 0.58s total wall, 736x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.146498ms GPU, 0.160369ms CPU, 0.05s total GPU, 0.07s total wall, 316x 
Pass: Batch: 0.143416ms GPU, 0.51s total GPU, 0.51s total wall, 3532x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 0.309856ms GPU, 0.323302ms CPU, 0.10s total GPU, 0.12s total wall, 330x 
Pass: Batch: 0.306635ms GPU, 0.53s total GPU, 0.53s total wall, 1730x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 0.657059ms GPU, 0.670496ms CPU, 0.24s total GPU, 0.27s total wall, 370x 
Pass: Batch: 0.657842ms GPU, 0.52s total GPU, 0.52s total wall, 795x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 0.907786ms GPU, 0.921138ms CPU, 0.45s total GPU, 0.49s total wall, 498x 
Pass: Batch: 0.913208ms GPU, 0.52s total GPU, 0.52s total wall, 568x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.185979ms GPU, 0.199628ms CPU, 0.06s total GPU, 0.09s total wall, 338x 
Pass: Batch: 0.183752ms GPU, 0.51s total GPU, 0.51s total wall, 2771x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 0.346294ms GPU, 0.359641ms CPU, 0.12s total GPU, 0.15s total wall, 360x 
Pass: Batch: 0.343620ms GPU, 0.52s total GPU, 0.52s total wall, 1523x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 0.677953ms GPU, 0.692006ms CPU, 0.26s total GPU, 0.28s total wall, 380x 
Pass: Batch: 0.677604ms GPU, 0.51s total GPU, 0.51s total wall, 754x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 0.909424ms GPU, 0.922926ms CPU, 0.41s total GPU, 0.44s total wall, 446x 
Pass: Batch: 0.914552ms GPU, 0.52s total GPU, 0.52s total wall, 570x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.144083ms GPU, 2.157706ms CPU, 0.80s total GPU, 0.82s total wall, 372x 
Pass: Batch: 2.155451ms GPU, 0.80s total GPU, 0.80s total wall, 372x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.146013ms GPU, 2.159586ms CPU, 0.91s total GPU, 0.94s total wall, 422x 
Pass: Batch: 2.157786ms GPU, 0.91s total GPU, 0.91s total wall, 422x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.152649ms GPU, 2.166347ms CPU, 0.96s total GPU, 0.99s total wall, 444x 
Pass: Batch: 2.162637ms GPU, 0.96s total GPU, 0.96s total wall, 444x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.158556ms GPU, 2.172027ms CPU, 0.81s total GPU, 0.83s total wall, 374x 
Pass: Batch: 2.172137ms GPU, 0.81s total GPU, 0.81s total wall, 374x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.828728ms GPU, 0.842347ms CPU, 0.34s total GPU, 0.37s total wall, 414x 
Pass: Batch: 0.837926ms GPU, 0.52s total GPU, 0.52s total wall, 621x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.830317ms GPU, 0.843841ms CPU, 0.55s total GPU, 0.60s total wall, 668x 
Pass: Batch: 0.839332ms GPU, 0.56s total GPU, 0.56s total wall, 668x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.829710ms GPU, 0.843279ms CPU, 0.44s total GPU, 0.48s total wall, 528x 
Pass: Batch: 0.838817ms GPU, 0.52s total GPU, 0.52s total wall, 617x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.830399ms GPU, 0.843886ms CPU, 0.53s total GPU, 0.57s total wall, 634x 
Pass: Batch: 0.839405ms GPU, 0.53s total GPU, 0.53s total wall, 634x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.269545ms GPU, 0.283911ms CPU, 0.10s total GPU, 0.12s total wall, 360x 
Pass: Batch: 0.272132ms GPU, 0.52s total GPU, 0.52s total wall, 1920x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.267660ms GPU, 0.281286ms CPU, 0.08s total GPU, 0.10s total wall, 300x 
Pass: Batch: 0.271380ms GPU, 0.53s total GPU, 0.53s total wall, 1936x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.267781ms GPU, 0.281350ms CPU, 0.12s total GPU, 0.15s total wall, 442x 
Pass: Batch: 0.271797ms GPU, 0.52s total GPU, 0.52s total wall, 1931x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.266944ms GPU, 0.280158ms CPU, 0.02s total GPU, 0.02s total wall, 72x 
Pass: Batch: 0.271600ms GPU, 0.53s total GPU, 0.53s total wall, 1953x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.455400ms GPU, 0.469360ms CPU, 0.12s total GPU, 0.14s total wall, 272x 
Pass: Batch: 0.452522ms GPU, 0.52s total GPU, 0.52s total wall, 1153x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 0.454785ms GPU, 0.468359ms CPU, 0.14s total GPU, 0.16s total wall, 300x 
Pass: Batch: 0.452553ms GPU, 0.52s total GPU, 0.52s total wall, 1158x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 0.454857ms GPU, 0.468353ms CPU, 0.11s total GPU, 0.13s total wall, 252x 
Pass: Batch: 0.452553ms GPU, 0.52s total GPU, 0.52s total wall, 1153x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 0.454783ms GPU, 0.468252ms CPU, 0.13s total GPU, 0.15s total wall, 292x 
Pass: Batch: 0.452581ms GPU, 0.52s total GPU, 0.52s total wall, 1156x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 0.892147ms GPU, 0.905670ms CPU, 0.42s total GPU, 0.45s total wall, 472x 
Pass: Batch: 0.907146ms GPU, 0.52s total GPU, 0.52s total wall, 574x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.895959ms GPU, 0.909482ms CPU, 0.41s total GPU, 0.44s total wall, 454x 
Pass: Batch: 0.908030ms GPU, 0.52s total GPU, 0.52s total wall, 576x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.897060ms GPU, 0.910522ms CPU, 0.41s total GPU, 0.44s total wall, 458x 
Pass: Batch: 0.907943ms GPU, 0.52s total GPU, 0.52s total wall, 576x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 0.897155ms GPU, 0.910718ms CPU, 0.42s total GPU, 0.46s total wall, 470x 
Pass: Batch: 0.908058ms GPU, 0.52s total GPU, 0.52s total wall, 573x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.409706ms GPU, 0.423373ms CPU, 0.14s total GPU, 0.16s total wall, 330x 
Pass: Batch: 0.413347ms GPU, 0.52s total GPU, 0.52s total wall, 1261x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.406876ms GPU, 0.420959ms CPU, 0.13s total GPU, 0.15s total wall, 312x 
Pass: Batch: 0.412570ms GPU, 0.53s total GPU, 0.53s total wall, 1285x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.407193ms GPU, 0.420629ms CPU, 0.13s total GPU, 0.15s total wall, 308x 
Pass: Batch: 0.412988ms GPU, 0.53s total GPU, 0.53s total wall, 1274x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.407274ms GPU, 0.420911ms CPU, 0.13s total GPU, 0.15s total wall, 310x 
Pass: Batch: 0.413011ms GPU, 0.53s total GPU, 0.53s total wall, 1285x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 0.696193ms GPU, 0.709663ms CPU, 0.35s total GPU, 0.38s total wall, 498x 
Pass: Batch: 0.705714ms GPU, 0.52s total GPU, 0.52s total wall, 736x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 0.695181ms GPU, 0.708608ms CPU, 0.42s total GPU, 0.46s total wall, 606x 
Pass: Batch: 0.706101ms GPU, 0.52s total GPU, 0.52s total wall, 738x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 0.694546ms GPU, 0.707898ms CPU, 0.33s total GPU, 0.36s total wall, 476x 
Pass: Batch: 0.707748ms GPU, 0.52s total GPU, 0.52s total wall, 737x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 0.698607ms GPU, 0.712008ms CPU, 0.38s total GPU, 0.42s total wall, 540x 
Pass: Batch: 0.710811ms GPU, 0.52s total GPU, 0.52s total wall, 732x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 0.759814ms GPU, 0.773416ms CPU, 0.24s total GPU, 0.26s total wall, 318x 
Pass: Batch: 0.755972ms GPU, 0.52s total GPU, 0.52s total wall, 692x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 0.758360ms GPU, 0.772060ms CPU, 0.23s total GPU, 0.25s total wall, 302x 
Pass: Batch: 0.755982ms GPU, 0.52s total GPU, 0.52s total wall, 693x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 0.755099ms GPU, 0.768441ms CPU, 0.23s total GPU, 0.25s total wall, 304x 
Pass: Batch: 0.752127ms GPU, 0.52s total GPU, 0.52s total wall, 695x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 0.754836ms GPU, 0.768302ms CPU, 0.41s total GPU, 0.45s total wall, 540x 
Pass: Batch: 0.752099ms GPU, 0.52s total GPU, 0.52s total wall, 697x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 0.710656ms GPU, 0.724752ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707469ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 0.710656ms GPU, 0.723890ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707494ms GPU, 0.52s total GPU, 0.52s total wall, 741x
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 0.710536ms GPU, 0.723939ms CPU, 0.30s total GPU, 0.33s total wall, 424x 
Pass: Batch: 0.707480ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 0.710569ms GPU, 0.724087ms CPU, 0.22s total GPU, 0.24s total wall, 304x 
Pass: Batch: 0.707489ms GPU, 0.52s total GPU, 0.52s total wall, 741x
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.269270ms GPU, 0.283101ms CPU, 0.42s total GPU, 0.54s total wall, 1558x 
Pass: Batch: 0.291783ms GPU, 0.54s total GPU, 0.54s total wall, 1838x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.262819ms GPU, 0.278116ms CPU, 0.10s total GPU, 0.13s total wall, 382x 
Pass: Batch: 0.245879ms GPU, 0.56s total GPU, 0.56s total wall, 2293x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 1.227975ms GPU, 1.242959ms CPU, 0.50s total GPU, 0.53s total wall, 408x 
Pass: Batch: 1.230479ms GPU, 0.52s total GPU, 0.52s total wall, 419x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 1.226392ms GPU, 1.241512ms CPU, 0.57s total GPU, 0.61s total wall, 466x 
Pass: Batch: 1.248533ms GPU, 0.58s total GPU, 0.58s total wall, 466x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.226091ms GPU, 1.241177ms CPU, 0.58s total GPU, 0.62s total wall, 474x 
Pass: Batch: 1.249444ms GPU, 0.59s total GPU, 0.59s total wall, 474x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.256223ms GPU, 0.271269ms CPU, 0.10s total GPU, 0.13s total wall, 400x 
Pass: Batch: 0.259426ms GPU, 0.57s total GPU, 0.57s total wall, 2216x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.221754ms GPU, 1.236941ms CPU, 0.76s total GPU, 0.81s total wall, 620x 
Pass: Batch: 1.242716ms GPU, 0.77s total GPU, 0.77s total wall, 620x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.322335ms GPU, 1.337479ms CPU, 0.70s total GPU, 0.74s total wall, 530x 
Pass: Batch: 1.353104ms GPU, 0.72s total GPU, 0.72s total wall, 530x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 1.321747ms GPU, 1.336811ms CPU, 0.65s total GPU, 0.69s total wall, 494x 
Pass: Batch: 1.353195ms GPU, 0.67s total GPU, 0.67s total wall, 494x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.791849ms GPU, 0.807320ms CPU, 0.54s total GPU, 0.60s total wall, 686x 
Pass: Batch: 0.835815ms GPU, 0.57s total GPU, 0.57s total wall, 686x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.791802ms GPU, 0.806950ms CPU, 0.54s total GPU, 0.59s total wall, 676x 
Pass: Batch: 0.835913ms GPU, 0.57s total GPU, 0.57s total wall, 676x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.791994ms GPU, 0.807262ms CPU, 0.53s total GPU, 0.59s total wall, 674x 
Pass: Batch: 0.836023ms GPU, 0.56s total GPU, 0.56s total wall, 674x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.790790ms GPU, 0.805927ms CPU, 0.53s total GPU, 0.59s total wall, 674x 
Pass: Batch: 0.835137ms GPU, 0.56s total GPU, 0.56s total wall, 674x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.608469ms GPU, 0.623567ms CPU, 0.33s total GPU, 0.38s total wall, 548x 
Pass: Batch: 0.618541ms GPU, 0.52s total GPU, 0.52s total wall, 848x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.609224ms GPU, 0.624229ms CPU, 0.37s total GPU, 0.42s total wall, 602x 
Pass: Batch: 0.618898ms GPU, 0.52s total GPU, 0.52s total wall, 845x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.607409ms GPU, 0.622524ms CPU, 0.23s total GPU, 0.26s total wall, 382x 
Pass: Batch: 0.618402ms GPU, 0.52s total GPU, 0.52s total wall, 848x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.608093ms GPU, 0.623046ms CPU, 0.34s total GPU, 0.39s total wall, 564x 
Pass: Batch: 0.619107ms GPU, 0.53s total GPU, 0.53s total wall, 848x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 0.903366ms GPU, 0.918593ms CPU, 0.56s total GPU, 0.61s total wall, 620x 
Pass: Batch: 0.938788ms GPU, 0.58s total GPU, 0.58s total wall, 620x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 0.903566ms GPU, 0.918541ms CPU, 0.54s total GPU, 0.59s total wall, 602x 
Pass: Batch: 0.938404ms GPU, 0.56s total GPU, 0.56s total wall, 602x
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 0.905628ms GPU, 0.920835ms CPU, 0.70s total GPU, 0.76s total wall, 770x 
Pass: Batch: 0.939521ms GPU, 0.72s total GPU, 0.72s total wall, 770x
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 0.898536ms GPU, 0.914113ms CPU, 0.51s total GPU, 0.55s total wall, 566x 
Pass: Batch: 0.933459ms GPU, 0.53s total GPU, 0.53s total wall, 566x
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.589614ms GPU, 0.604646ms CPU, 0.20s total GPU, 0.22s total wall, 332x 
Pass: Batch: 0.587675ms GPU, 0.52s total GPU, 0.52s total wall, 889x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 0.589524ms GPU, 0.604566ms CPU, 0.21s total GPU, 0.24s total wall, 356x 
Pass: Batch: 0.587683ms GPU, 0.52s total GPU, 0.52s total wall, 890x
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 0.589506ms GPU, 0.604870ms CPU, 0.20s total GPU, 0.23s total wall, 342x 
Pass: Batch: 0.587718ms GPU, 0.52s total GPU, 0.52s total wall, 889x
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 0.589229ms GPU, 0.604183ms CPU, 0.25s total GPU, 0.28s total wall, 420x 
Pass: Batch: 0.587691ms GPU, 0.52s total GPU, 0.52s total wall, 889x
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.161290ms GPU, 1.177475ms CPU, 0.54s total GPU, 0.58s total wall, 468x 
Pass: Batch: 1.162931ms GPU, 0.54s total GPU, 0.54s total wall, 468x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 2.320510ms GPU, 2.336602ms CPU, 1.29s total GPU, 1.33s total wall, 558x 
Pass: Batch: 2.326211ms GPU, 1.30s total GPU, 1.30s total wall, 558x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 4.157474ms GPU, 4.173851ms CPU, 2.53s total GPU, 2.57s total wall, 608x 
Pass: Batch: 4.160707ms GPU, 2.53s total GPU, 2.53s total wall, 608x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 4.560885ms GPU, 4.577005ms CPU, 1.71s total GPU, 1.73s total wall, 374x 
Pass: Batch: 4.564108ms GPU, 1.71s total GPU, 1.71s total wall, 374x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.105090ms GPU, 1.121638ms CPU, 0.65s total GPU, 0.70s total wall, 590x 
Pass: Batch: 1.112776ms GPU, 0.66s total GPU, 0.66s total wall, 590x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 2.370917ms GPU, 2.387111ms CPU, 1.38s total GPU, 1.43s total wall, 584x 
Pass: Batch: 2.378054ms GPU, 1.39s total GPU, 1.39s total wall, 584x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 4.099889ms GPU, 4.116207ms CPU, 2.78s total GPU, 2.83s total wall, 678x 
Pass: Batch: 4.101502ms GPU, 2.78s total GPU, 2.78s total wall, 678x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 4.609666ms GPU, 4.625696ms CPU, 1.63s total GPU, 1.66s total wall, 354x 
Pass: Batch: 4.625613ms GPU, 1.64s total GPU, 1.64s total wall, 354x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.841848ms GPU, 15.857093ms CPU, 4.85s total GPU, 4.87s total wall, 306x 
Pass: Batch: 15.839493ms GPU, 4.85s total GPU, 4.85s total wall, 306x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.841846ms GPU, 15.856602ms CPU, 7.73s total GPU, 7.77s total wall, 488x 
Pass: Batch: 15.838191ms GPU, 7.73s total GPU, 7.73s total wall, 488x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.840699ms GPU, 15.855683ms CPU, 4.94s total GPU, 4.97s total wall, 312x 
Pass: Batch: 15.837690ms GPU, 4.94s total GPU, 4.94s total wall, 312x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.840035ms GPU, 15.854918ms CPU, 5.96s total GPU, 5.98s total wall, 376x 
Pass: Batch: 15.837614ms GPU, 5.95s total GPU, 5.95s total wall, 376x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.227774ms GPU, 2.242569ms CPU, 0.48s total GPU, 0.49s total wall, 214x 
Pass: Batch: 2.225356ms GPU, 0.53s total GPU, 0.53s total wall, 236x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228017ms GPU, 2.242639ms CPU, 0.96s total GPU, 1.00s total wall, 432x 
Pass: Batch: 2.225427ms GPU, 0.96s total GPU, 0.96s total wall, 432x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228267ms GPU, 2.243379ms CPU, 0.69s total GPU, 0.71s total wall, 310x 
Pass: Batch: 2.225330ms GPU, 0.69s total GPU, 0.69s total wall, 310x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228070ms GPU, 2.242851ms CPU, 0.80s total GPU, 0.83s total wall, 360x 
Pass: Batch: 2.225454ms GPU, 0.80s total GPU, 0.80s total wall, 360x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.653317ms GPU, 1.668696ms CPU, 0.39s total GPU, 0.41s total wall, 236x 
Pass: Batch: 1.651702ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654784ms GPU, 1.669096ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.651741ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654784ms GPU, 1.670446ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.651709ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654784ms GPU, 1.669364ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.651738ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 4.425985ms GPU, 4.442196ms CPU, 2.59s total GPU, 2.64s total wall, 586x 
Pass: Batch: 4.446248ms GPU, 2.61s total GPU, 2.61s total wall, 586x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 4.440473ms GPU, 4.456611ms CPU, 1.46s total GPU, 1.48s total wall, 328x 
Pass: Batch: 4.450469ms GPU, 1.46s total GPU, 1.46s total wall, 328x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 4.444201ms GPU, 4.460452ms CPU, 1.39s total GPU, 1.41s total wall, 312x 
Pass: Batch: 4.452884ms GPU, 1.39s total GPU, 1.39s total wall, 312x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 4.452114ms GPU, 4.468413ms CPU, 1.43s total GPU, 1.46s total wall, 322x 
Pass: Batch: 4.459781ms GPU, 1.44s total GPU, 1.44s total wall, 322x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 5.460917ms GPU, 5.477149ms CPU, 2.82s total GPU, 2.86s total wall, 516x 
Pass: Batch: 5.448984ms GPU, 2.81s total GPU, 2.81s total wall, 516x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 5.452474ms GPU, 5.468570ms CPU, 2.19s total GPU, 2.22s total wall, 402x 
Pass: Batch: 5.449771ms GPU, 2.19s total GPU, 2.19s total wall, 402x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 5.452843ms GPU, 5.469202ms CPU, 1.70s total GPU, 1.73s total wall, 312x 
Pass: Batch: 5.449518ms GPU, 1.70s total GPU, 1.70s total wall, 312x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 5.452690ms GPU, 5.468823ms CPU, 2.48s total GPU, 2.51s total wall, 454x 
Pass: Batch: 5.449401ms GPU, 2.47s total GPU, 2.47s total wall, 454x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 6.937455ms GPU, 6.952312ms CPU, 2.51s total GPU, 2.54s total wall, 362x 
Pass: Batch: 6.934573ms GPU, 2.51s total GPU, 2.51s total wall, 362x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 6.937111ms GPU, 6.951916ms CPU, 2.25s total GPU, 2.27s total wall, 324x 
Pass: Batch: 6.934282ms GPU, 2.25s total GPU, 2.25s total wall, 324x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 6.937360ms GPU, 6.952373ms CPU, 2.28s total GPU, 2.30s total wall, 328x 
Pass: Batch: 6.934734ms GPU, 2.27s total GPU, 2.27s total wall, 328x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 6.937327ms GPU, 6.952043ms CPU, 2.61s total GPU, 2.64s total wall, 376x 
Pass: Batch: 6.934686ms GPU, 2.61s total GPU, 2.61s total wall, 376x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.210587ms GPU, 0.225703ms CPU, 0.07s total GPU, 0.10s total wall, 344x 
Pass: Batch: 0.249381ms GPU, 0.60s total GPU, 0.60s total wall, 2413x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.218166ms GPU, 0.233502ms CPU, 0.08s total GPU, 0.10s total wall, 358x 
Pass: Batch: 0.269690ms GPU, 0.63s total GPU, 0.63s total wall, 2324x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.206379ms GPU, 0.221463ms CPU, 0.07s total GPU, 0.09s total wall, 316x 
Pass: Batch: 0.250127ms GPU, 0.60s total GPU, 0.60s total wall, 2418x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.274455ms GPU, 0.288953ms CPU, 0.03s total GPU, 0.03s total wall, 92x 
Pass: Batch: 0.304687ms GPU, 0.57s total GPU, 0.57s total wall, 1876x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 1.643018ms GPU, 1.658552ms CPU, 0.68s total GPU, 0.71s total wall, 416x 
Pass: Batch: 1.669539ms GPU, 0.69s total GPU, 0.69s total wall, 416x
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 2.319331ms GPU, 2.334681ms CPU, 0.94s total GPU, 0.97s total wall, 406x 
Pass: Batch: 2.350103ms GPU, 0.95s total GPU, 0.95s total wall, 406x
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 2.319975ms GPU, 2.335049ms CPU, 0.94s total GPU, 0.97s total wall, 406x 
Pass: Batch: 2.350554ms GPU, 0.95s total GPU, 0.95s total wall, 406x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.620629ms GPU, 1.635959ms CPU, 0.76s total GPU, 0.79s total wall, 470x 
Pass: Batch: 1.659647ms GPU, 0.78s total GPU, 0.78s total wall, 470x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.619305ms GPU, 1.634565ms CPU, 0.74s total GPU, 0.77s total wall, 454x 
Pass: Batch: 1.660479ms GPU, 0.75s total GPU, 0.75s total wall, 454x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.625185ms GPU, 1.640492ms CPU, 0.83s total GPU, 0.86s total wall, 510x 
Pass: Batch: 1.663894ms GPU, 0.85s total GPU, 0.85s total wall, 510x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.30e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.624670ms GPU, 1.640067ms CPU, 0.76s total GPU, 0.80s total wall, 470x 
Pass: Batch: 1.666044ms GPU, 0.78s total GPU, 0.78s total wall, 470x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.16e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 17.271656ms GPU, 17.286873ms CPU, 5.35s total GPU, 5.37s total wall, 310x 
Pass: Batch: 17.269938ms GPU, 5.35s total GPU, 5.35s total wall, 310x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 17.274725ms GPU, 17.289963ms CPU, 5.39s total GPU, 5.41s total wall, 312x 
Pass: Batch: 17.271844ms GPU, 5.39s total GPU, 5.39s total wall, 312x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 17.275153ms GPU, 17.290372ms CPU, 6.15s total GPU, 6.17s total wall, 356x 
Pass: Batch: 17.272294ms GPU, 6.15s total GPU, 6.15s total wall, 356x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.31e-12
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 17.275627ms GPU, 17.290793ms CPU, 5.53s total GPU, 5.55s total wall, 320x 
Pass: Batch: 17.273392ms GPU, 5.53s total GPU, 5.53s total wall, 320x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.20e-12
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 0.859884ms GPU, 0.875127ms CPU, 0.53s total GPU, 0.57s total wall, 612x 
Pass: Batch: 0.912166ms GPU, 0.56s total GPU, 0.56s total wall, 612x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 0.868070ms GPU, 0.883347ms CPU, 0.55s total GPU, 0.60s total wall, 638x 
Pass: Batch: 0.917852ms GPU, 0.59s total GPU, 0.59s total wall, 638x
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 0.878402ms GPU, 0.893624ms CPU, 0.53s total GPU, 0.57s total wall, 600x 
Pass: Batch: 0.926604ms GPU, 0.56s total GPU, 0.56s total wall, 600x
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 0.903320ms GPU, 0.918503ms CPU, 0.52s total GPU, 0.56s total wall, 574x 
Pass: Batch: 0.948645ms GPU, 0.54s total GPU, 0.54s total wall, 574x
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 1.456085ms GPU, 1.471304ms CPU, 0.72s total GPU, 0.75s total wall, 494x 
Pass: Batch: 1.497393ms GPU, 0.74s total GPU, 0.74s total wall, 494x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 1.462221ms GPU, 1.477445ms CPU, 0.72s total GPU, 0.76s total wall, 494x 
Pass: Batch: 1.503881ms GPU, 0.74s total GPU, 0.74s total wall, 494x
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 1.480050ms GPU, 1.495344ms CPU, 0.73s total GPU, 0.76s total wall, 490x 
Pass: Batch: 1.520115ms GPU, 0.74s total GPU, 0.74s total wall, 490x
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 1.525828ms GPU, 1.541179ms CPU, 0.68s total GPU, 0.71s total wall, 448x 
Pass: Batch: 1.561355ms GPU, 0.70s total GPU, 0.70s total wall, 448x
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.303369ms GPU, 1.318458ms CPU, 0.40s total GPU, 0.42s total wall, 304x 
Pass: Batch: 1.300978ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 1.303242ms GPU, 1.318379ms CPU, 0.40s total GPU, 0.42s total wall, 304x 
Pass: Batch: 1.301011ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 1.303350ms GPU, 1.318295ms CPU, 0.56s total GPU, 0.59s total wall, 428x 
Pass: Batch: 1.301004ms GPU, 0.56s total GPU, 0.56s total wall, 428x
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 1.303309ms GPU, 1.318344ms CPU, 0.46s total GPU, 0.48s total wall, 350x 
Pass: Batch: 1.301039ms GPU, 0.52s total GPU, 0.52s total wall, 403x
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |        TC_FP64_32lane | 503316480 |    916x | 408.312 us | 1.07% | 394.639 us | 1.13% |   1.275T |   1284x | 404.104 us |       1.06e-15 |    1.06e-15 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |     10x | 147.610 us | 0.73% | 133.120 us | 0.00% |   3.781T |   3901x | 129.413 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    378x | 316.047 us | 3.02% | 302.031 us | 3.13% |   1.666T |   1727x | 299.320 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    420x | 610.363 us | 2.43% | 596.407 us | 2.46% | 843.914G |    891x | 597.083 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    736x | 801.384 us | 0.54% | 787.567 us | 0.53% | 639.077G |    736x | 793.866 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |    316x | 160.369 us | 1.07% | 146.498 us | 0.70% |   3.436T |   3532x | 143.416 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    330x | 323.302 us | 2.51% | 309.856 us | 2.58% |   1.624T |   1730x | 306.635 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    370x | 670.496 us | 1.40% | 657.059 us | 1.43% | 766.014G |    795x | 657.842 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    498x | 921.138 us | 0.57% | 907.786 us | 0.58% | 554.444G |    568x | 913.208 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    338x | 199.628 us | 0.88% | 185.979 us | 0.61% |   2.706T |   2771x | 183.752 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    360x | 359.641 us | 2.50% | 346.294 us | 2.59% |   1.453T |   1523x | 343.620 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    380x | 692.006 us | 2.12% | 677.953 us | 1.25% | 742.407G |    754x | 677.604 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    446x | 922.926 us | 0.50% | 909.424 us | 0.50% | 553.445G |    570x | 914.552 us |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    372x |   2.158 ms | 0.74% |   2.144 ms | 0.74% | 234.747G |    372x |   2.155 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    422x |   2.160 ms | 0.75% |   2.146 ms | 0.76% | 234.536G |    422x |   2.158 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    444x |   2.166 ms | 0.73% |   2.153 ms | 0.73% | 233.813G |    444x |   2.163 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    374x |   2.172 ms | 0.81% |   2.159 ms | 0.82% | 233.173G |    374x |   2.172 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    414x | 842.347 us | 0.70% | 828.728 us | 0.70% | 607.336G |    621x | 837.926 us |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    668x | 843.841 us | 0.73% | 830.317 us | 0.74% | 606.174G |    668x | 839.332 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    528x | 843.279 us | 0.75% | 829.710 us | 0.74% | 606.618G |    617x | 838.817 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    634x | 843.886 us | 0.84% | 830.399 us | 0.77% | 606.114G |    634x | 839.405 us |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    360x | 283.911 us | 0.74% | 269.545 us | 0.53% |   1.867T |   1920x | 272.132 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |    300x | 281.286 us | 0.83% | 267.660 us | 0.62% |   1.880T |   1936x | 271.380 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |    442x | 281.350 us | 0.56% | 267.781 us | 0.40% |   1.880T |   1931x | 271.797 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |     72x | 280.158 us | 0.71% | 266.944 us | 0.67% |   1.885T |   1953x | 271.600 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |    272x | 469.360 us | 0.58% | 455.400 us | 0.46% |   1.105T |   1153x | 452.522 us |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |    300x | 468.359 us | 0.25% | 454.785 us | 0.11% |   1.107T |   1158x | 452.553 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |    252x | 468.353 us | 0.24% | 454.857 us | 0.14% |   1.107T |   1153x | 452.553 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |    292x | 468.252 us | 0.22% | 454.783 us | 0.11% |   1.107T |   1156x | 452.581 us |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    472x | 905.670 us | 1.28% | 892.147 us | 1.30% | 564.163G |    574x | 907.146 us |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    454x | 909.482 us | 1.16% | 895.959 us | 1.16% | 561.763G |    576x | 908.030 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    458x | 910.522 us | 1.10% | 897.060 us | 1.10% | 561.074G |    576x | 907.943 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    470x | 910.718 us | 1.12% | 897.155 us | 1.12% | 561.014G |    573x | 908.058 us |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    330x | 423.373 us | 0.68% | 409.706 us | 0.63% |   1.228T |   1261x | 413.347 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    312x | 420.959 us | 0.62% | 406.876 us | 0.55% |   1.237T |   1285x | 412.570 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    308x | 420.629 us | 0.76% | 407.193 us | 0.51% |   1.236T |   1274x | 412.988 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    310x | 420.911 us | 0.67% | 407.274 us | 0.54% |   1.236T |   1285x | 413.011 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    498x | 709.663 us | 0.95% | 696.193 us | 0.95% | 722.956G |    736x | 705.714 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    606x | 708.608 us | 1.02% | 695.181 us | 1.03% | 724.008G |    738x | 706.101 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    476x | 707.898 us | 1.06% | 694.546 us | 1.07% | 724.669G |    737x | 707.748 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    540x | 712.008 us | 1.02% | 698.607 us | 1.02% | 720.457G |    732x | 710.811 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    318x | 773.416 us | 0.36% | 759.814 us | 0.34% | 662.420G |    692x | 755.972 us |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    302x | 772.060 us | 0.30% | 758.360 us | 0.18% | 663.690G |    693x | 755.982 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |    304x | 768.441 us | 0.20% | 755.099 us | 0.17% | 666.557G |    695x | 752.127 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |    540x | 768.302 us | 0.19% | 754.836 us | 0.13% | 666.789G |    697x | 752.099 us |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |    Native_FP64_Horner | 503316480 |     10x | 724.752 us | 0.13% | 710.656 us | 0.00% | 708.242G |    739x | 707.469 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |     10x | 723.890 us | 0.13% | 710.656 us | 0.00% | 708.242G |    741x | 707.494 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |    424x | 723.939 us | 0.15% | 710.536 us | 0.07% | 708.362G |    739x | 707.480 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |    304x | 724.087 us | 0.14% | 710.569 us | 0.06% | 708.329G |    741x | 707.489 us |       0.00e+00 |    0.00e+00 |    PASS |

## bench_stencil27

### [0] NVIDIA GeForce RTX 5090

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |        TC_FP64_ZStream | 452984832 |   1558x | 283.101 us | 1.37% | 269.270 us | 1.36% |   1.682T |   1.009 TB/s | 56.28% |   1838x | 291.783 us |       9.09e-16 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    382x | 278.116 us | 0.70% | 262.819 us | 0.65% |   1.724T |   1.033 TB/s | 57.67% |   2293x | 245.879 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    408x |   1.243 ms | 1.02% |   1.228 ms | 1.02% | 368.888G | 221.182 GB/s | 12.34% |    419x |   1.230 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |    466x |   1.242 ms | 0.95% |   1.226 ms | 0.97% | 369.364G | 221.467 GB/s | 12.36% |    466x |   1.249 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    474x |   1.241 ms | 0.98% |   1.226 ms | 0.98% | 369.454G | 221.522 GB/s | 12.36% |    474x |   1.249 ms |       0.00e+00 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    400x | 271.269 us | 1.05% | 256.223 us | 0.80% |   1.768T |   1.060 TB/s | 59.15% |   2216x | 259.426 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    620x |   1.237 ms | 1.30% |   1.222 ms | 1.32% | 370.766G | 222.308 GB/s | 12.40% |    620x |   1.243 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    530x |   1.337 ms | 1.55% |   1.322 ms | 1.56% | 342.564G | 205.399 GB/s | 11.46% |    530x |   1.353 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |    494x |   1.337 ms | 1.56% |   1.322 ms | 1.58% | 342.717G | 205.490 GB/s | 11.47% |    494x |   1.353 ms |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    686x | 807.320 us | 3.31% | 791.849 us | 3.22% | 572.060G | 343.002 GB/s | 19.14% |    686x | 835.815 us |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    676x | 806.950 us | 3.21% | 791.802 us | 3.25% | 572.093G | 343.022 GB/s | 19.14% |    676x | 835.913 us |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    674x | 807.262 us | 3.18% | 791.994 us | 3.23% | 571.955G | 342.939 GB/s | 19.14% |    674x | 836.023 us |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    674x | 805.927 us | 3.11% | 790.790 us | 3.16% | 572.826G | 343.461 GB/s | 19.17% |    674x | 835.137 us |       1.10e-15 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    548x | 623.567 us | 0.46% | 608.469 us | 0.43% | 744.467G | 446.376 GB/s | 24.91% |    848x | 618.541 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    602x | 624.229 us | 0.49% | 609.224 us | 0.48% | 743.544G | 445.823 GB/s | 24.88% |    845x | 618.898 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    382x | 622.524 us | 0.33% | 607.409 us | 0.26% | 745.766G | 447.155 GB/s | 24.95% |    848x | 618.402 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    564x | 623.046 us | 0.37% | 608.093 us | 0.34% | 744.927G | 446.652 GB/s | 24.92% |    848x | 619.107 us |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    620x | 918.593 us | 1.87% | 903.366 us | 1.86% | 501.441G | 300.660 GB/s | 16.78% |    620x | 938.788 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    602x | 918.541 us | 1.82% | 903.566 us | 1.84% | 501.330G | 300.593 GB/s | 16.77% |    602x | 938.404 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    770x | 920.835 us | 1.81% | 905.628 us | 1.83% | 500.188G | 299.909 GB/s | 16.73% |    770x | 939.521 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    566x | 914.113 us | 2.23% | 898.536 us | 1.83% | 504.137G | 302.276 GB/s | 16.87% |    566x | 933.459 us |       0.00e+00 |    PASS |
|              Smooth |    Native_FP64_ZStream | 452984832 |    332x | 604.646 us | 0.31% | 589.614 us | 0.23% | 768.274G | 460.650 GB/s | 25.70% |    889x | 587.675 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    356x | 604.566 us | 0.28% | 589.524 us | 0.24% | 768.390G | 460.720 GB/s | 25.71% |    890x | 587.683 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    342x | 604.870 us | 0.57% | 589.506 us | 0.24% | 768.414G | 460.734 GB/s | 25.71% |    889x | 587.718 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    420x | 604.183 us | 0.31% | 589.229 us | 0.27% | 768.775G | 460.951 GB/s | 25.72% |    889x | 587.691 us |       0.00e+00 |    PASS |

## bench_nbody

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|-------------|---------|
|             Uniform |       BFP64_DualPipe |    268435456 |    468x |  1.177 ms | 0.55% |  1.161 ms | 0.54% | 231.153G |    468x |  1.163 ms |       8.87e+00 |    1.59e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    558x |  2.337 ms | 2.06% |  2.321 ms | 2.08% | 115.680G |    558x |  2.326 ms |       8.73e+00 |    2.09e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    608x |  4.174 ms | 1.45% |  4.157 ms | 1.45% |  64.567G |    608x |  4.161 ms |       7.19e+00 |    3.49e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    374x |  4.577 ms | 0.24% |  4.561 ms | 0.24% |  58.856G |    374x |  4.564 ms |       6.63e+00 |    1.31e-11 |    PASS |
|             Uniform |      BFP64_Cubic_58b |    268435456 |    590x |  1.122 ms | 0.23% |  1.105 ms | 0.22% | 242.908G |    590x |  1.113 ms |       8.58e+00 |    4.10e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    584x |  2.387 ms | 2.45% |  2.371 ms | 2.46% | 113.220G |    584x |  2.378 ms |       8.73e+00 |    1.79e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    678x |  4.116 ms | 1.09% |  4.100 ms | 1.09% |  65.474G |    678x |  4.102 ms |       8.39e+00 |    4.42e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    354x |  4.626 ms | 0.30% |  4.610 ms | 0.30% |  58.233G |    354x |  4.626 ms |       8.54e+00 |    1.16e-11 |    PASS |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    306x | 15.857 ms | 0.08% | 15.842 ms | 0.08% |  16.945G |    306x | 15.839 ms |       1.59e+01 |    1.09e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    488x | 15.857 ms | 0.01% | 15.842 ms | 0.01% |  16.945G |    488x | 15.838 ms |       2.17e+01 |    1.67e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    312x | 15.856 ms | 0.01% | 15.841 ms | 0.01% |  16.946G |    312x | 15.838 ms |       1.61e+01 |    1.98e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    376x | 15.855 ms | 0.01% | 15.840 ms | 0.01% |  16.947G |    376x | 15.838 ms |       1.92e+01 |    1.68e-11 |    PASS |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    214x |  2.243 ms | 0.10% |  2.228 ms | 0.09% | 120.495G |    236x |  2.225 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    432x |  2.243 ms | 0.06% |  2.228 ms | 0.03% | 120.482G |    432x |  2.225 ms |       3.43e+03 |    9.80e-11 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    310x |  2.243 ms | 0.06% |  2.228 ms | 0.03% | 120.468G |    310x |  2.225 ms |       2.06e+03 |    8.78e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    360x |  2.243 ms | 0.06% |  2.228 ms | 0.03% | 120.479G |    360x |  2.225 ms |       2.43e+03 |    2.21e-10 |    FAIL |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    236x |  1.669 ms | 0.29% |  1.653 ms | 0.28% | 162.362G |    317x |  1.652 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |     10x |  1.669 ms | 0.05% |  1.655 ms | 0.00% | 162.218G |    317x |  1.652 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |     10x |  1.670 ms | 0.08% |  1.655 ms | 0.00% | 162.218G |    317x |  1.652 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |     10x |  1.669 ms | 0.08% |  1.655 ms | 0.00% | 162.218G |    317x |  1.652 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |         uFP64_SplitK |    268435456 |    586x |  4.442 ms | 0.38% |  4.426 ms | 0.38% |  60.650G |    586x |  4.446 ms |       7.14e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    328x |  4.457 ms | 0.07% |  4.440 ms | 0.07% |  60.452G |    328x |  4.450 ms |       1.36e+01 |    1.80e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    312x |  4.460 ms | 0.11% |  4.444 ms | 0.10% |  60.401G |    312x |  4.453 ms |       6.53e+00 |    1.55e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    322x |  4.468 ms | 0.07% |  4.452 ms | 0.07% |  60.294G |    322x |  4.460 ms |       6.15e+00 |    9.83e-12 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    516x |  5.477 ms | 0.27% |  5.461 ms | 0.27% |  49.156G |    516x |  5.449 ms |       7.14e+00 |    3.31e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    402x |  5.469 ms | 0.03% |  5.452 ms | 0.02% |  49.232G |    402x |  5.450 ms |       1.63e+01 |    1.46e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    312x |  5.469 ms | 0.03% |  5.453 ms | 0.02% |  49.229G |    312x |  5.450 ms |       6.53e+00 |    1.50e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    454x |  5.469 ms | 0.03% |  5.453 ms | 0.02% |  49.230G |    454x |  5.449 ms |       5.86e+00 |    9.68e-12 |    PASS |
|             Uniform |    Native_FP64_Tiled |    268435456 |    362x |  6.952 ms | 0.02% |  6.937 ms | 0.01% |  38.694G |    362x |  6.935 ms |       9.51e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    324x |  6.952 ms | 0.02% |  6.937 ms | 0.01% |  38.696G |    324x |  6.934 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    328x |  6.952 ms | 0.02% |  6.937 ms | 0.01% |  38.694G |    328x |  6.935 ms |       9.81e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    376x |  6.952 ms | 0.02% |  6.937 ms | 0.01% |  38.694G |    376x |  6.935 ms |       8.28e+01 |    0.00e+00 |    PASS |

## bench_fir64

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    344x | 225.703 us | 0.77% | 210.587 us | 0.51% |   5.099T |   1.275 TB/s | 71.13% |   2413x | 249.381 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    358x | 233.502 us | 0.72% | 218.166 us | 0.54% |   4.922T |   1.230 TB/s | 68.66% |   2324x | 269.690 us |       8.88e-16 |    6.40e-11 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    316x | 221.463 us | 0.78% | 206.379 us | 0.57% |   5.203T |   1.301 TB/s | 72.58% |   2418x | 250.127 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |     92x | 288.953 us | 0.38% | 274.455 us | 0.08% |   3.912T | 978.069 GB/s | 54.58% |   1876x | 304.687 us |       1.11e-15 |    2.69e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    416x |   1.659 ms | 1.86% |   1.643 ms | 1.82% | 653.518G | 163.380 GB/s |  9.12% |    416x |   1.670 ms |       1.11e-15 |    2.69e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    406x |   2.335 ms | 1.65% |   2.319 ms | 1.65% | 462.953G | 115.739 GB/s |  6.46% |    406x |   2.350 ms |       5.55e-16 |    1.41e-13 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    470x |   1.636 ms | 2.31% |   1.621 ms | 2.33% | 662.546G | 165.637 GB/s |  9.24% |    470x |   1.660 ms |       8.88e-16 |    4.05e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    454x |   1.635 ms | 2.34% |   1.619 ms | 2.37% | 663.088G | 165.772 GB/s |  9.25% |    454x |   1.660 ms |       6.68e-14 |    4.05e-11 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    310x |  17.287 ms | 0.01% |  17.272 ms | 0.01% |  62.168G |  15.542 GB/s |  0.87% |    310x |  17.270 ms |       8.88e-16 |    4.06e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    312x |  17.290 ms | 0.01% |  17.275 ms | 0.01% |  62.157G |  15.539 GB/s |  0.87% |    312x |  17.272 ms |       6.69e-14 |    4.06e-11 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    612x | 875.127 us | 4.28% | 859.884 us | 4.35% |   1.249T | 312.177 GB/s | 17.42% |    612x | 912.166 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    638x | 883.347 us | 4.23% | 868.070 us | 4.31% |   1.237T | 309.233 GB/s | 17.26% |    638x | 917.852 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    600x | 893.624 us | 4.27% | 878.402 us | 4.33% |   1.222T | 305.596 GB/s | 17.05% |    600x | 926.604 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    574x | 918.503 us | 4.01% | 903.320 us | 4.08% |   1.189T | 297.166 GB/s | 16.58% |    574x | 948.645 us |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |                uFP64 | 1073741824 |    494x |   1.471 ms | 2.47% |   1.456 ms | 2.49% | 737.417G | 184.355 GB/s | 10.29% |    494x |   1.497 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    494x |   1.477 ms | 2.42% |   1.462 ms | 2.45% | 734.322G | 183.581 GB/s | 10.24% |    494x |   1.504 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    490x |   1.495 ms | 2.36% |   1.480 ms | 2.38% | 725.477G | 181.370 GB/s | 10.12% |    490x |   1.520 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    448x |   1.541 ms | 2.10% |   1.526 ms | 2.12% | 703.711G | 175.928 GB/s |  9.82% |    448x |   1.561 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |          Native_FP64 | 1073741824 |    304x |   1.318 ms | 0.11% |   1.303 ms | 0.08% | 823.820G | 205.955 GB/s | 11.49% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    304x |   1.318 ms | 0.11% |   1.303 ms | 0.07% | 823.900G | 205.975 GB/s | 11.49% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    428x |   1.318 ms | 0.12% |   1.303 ms | 0.08% | 823.832G | 205.958 GB/s | 11.49% |    428x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    350x |   1.318 ms | 0.11% |   1.303 ms | 0.08% | 823.858G | 205.965 GB/s | 11.49% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
