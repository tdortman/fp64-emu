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
Pass: Cold: 0.265031ms GPU, 0.278720ms CPU, 0.13s total GPU, 0.17s total wall, 500x 
Pass: Batch: 0.267946ms GPU, 0.51s total GPU, 0.51s total wall, 1919x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.266333ms GPU, 0.280335ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.268004ms GPU, 0.52s total GPU, 0.52s total wall, 1951x
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.266240ms GPU, 0.280660ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.268701ms GPU, 0.52s total GPU, 0.52s total wall, 1934x
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.264611ms GPU, 0.278504ms CPU, 0.02s total GPU, 0.03s total wall, 78x 
Pass: Batch: 0.268452ms GPU, 0.52s total GPU, 0.52s total wall, 1938x
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 0.894299ms GPU, 0.908139ms CPU, 0.36s total GPU, 0.39s total wall, 406x 
Pass: Batch: 0.901171ms GPU, 0.52s total GPU, 0.52s total wall, 578x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.889067ms GPU, 0.902599ms CPU, 0.39s total GPU, 0.42s total wall, 434x 
Pass: Batch: 0.901260ms GPU, 0.52s total GPU, 0.52s total wall, 578x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.890914ms GPU, 0.904478ms CPU, 0.37s total GPU, 0.40s total wall, 416x 
Pass: Batch: 0.901629ms GPU, 0.52s total GPU, 0.52s total wall, 579x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 0.890847ms GPU, 0.904287ms CPU, 0.39s total GPU, 0.42s total wall, 434x 
Pass: Batch: 0.901958ms GPU, 0.52s total GPU, 0.52s total wall, 577x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 0.756625ms GPU, 0.770324ms CPU, 0.39s total GPU, 0.43s total wall, 520x 
Pass: Batch: 0.752134ms GPU, 0.52s total GPU, 0.52s total wall, 696x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 0.754908ms GPU, 0.768435ms CPU, 0.23s total GPU, 0.25s total wall, 308x 
Pass: Batch: 0.752193ms GPU, 0.52s total GPU, 0.52s total wall, 696x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 0.754979ms GPU, 0.768513ms CPU, 0.29s total GPU, 0.31s total wall, 380x 
Pass: Batch: 0.752171ms GPU, 0.52s total GPU, 0.52s total wall, 695x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 0.754942ms GPU, 0.768386ms CPU, 0.24s total GPU, 0.26s total wall, 320x 
Pass: Batch: 0.752184ms GPU, 0.52s total GPU, 0.52s total wall, 696x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.130353ms GPU, 0.143698ms CPU, 0.04s total GPU, 0.07s total wall, 334x 
Pass: Batch: 0.128218ms GPU, 0.52s total GPU, 0.52s total wall, 4027x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.302523ms GPU, 0.315928ms CPU, 0.11s total GPU, 0.14s total wall, 370x 
Pass: Batch: 0.299901ms GPU, 0.52s total GPU, 0.52s total wall, 1729x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 0.593034ms GPU, 0.606494ms CPU, 0.21s total GPU, 0.24s total wall, 358x 
Pass: Batch: 0.597841ms GPU, 0.54s total GPU, 0.54s total wall, 903x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 0.783701ms GPU, 0.797305ms CPU, 0.27s total GPU, 0.30s total wall, 348x 
Pass: Batch: 0.789490ms GPU, 0.52s total GPU, 0.52s total wall, 657x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.455263ms GPU, 0.468707ms CPU, 0.09s total GPU, 0.10s total wall, 192x 
Pass: Batch: 0.452586ms GPU, 0.52s total GPU, 0.52s total wall, 1153x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 0.454534ms GPU, 0.467895ms CPU, 0.13s total GPU, 0.15s total wall, 286x 
Pass: Batch: 0.452622ms GPU, 0.52s total GPU, 0.52s total wall, 1152x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 0.456704ms GPU, 0.470332ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.452699ms GPU, 0.52s total GPU, 0.52s total wall, 1153x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 0.454453ms GPU, 0.467934ms CPU, 0.09s total GPU, 0.10s total wall, 192x 
Pass: Batch: 0.452691ms GPU, 0.52s total GPU, 0.52s total wall, 1153x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.399360ms GPU, 0.415097ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.406819ms GPU, 0.53s total GPU, 0.53s total wall, 1306x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.405497ms GPU, 0.418905ms CPU, 0.12s total GPU, 0.15s total wall, 306x 
Pass: Batch: 0.409465ms GPU, 0.52s total GPU, 0.52s total wall, 1279x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.405428ms GPU, 0.418730ms CPU, 0.13s total GPU, 0.16s total wall, 326x 
Pass: Batch: 0.410766ms GPU, 0.53s total GPU, 0.53s total wall, 1281x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.406106ms GPU, 0.419412ms CPU, 0.13s total GPU, 0.15s total wall, 320x 
Pass: Batch: 0.411223ms GPU, 0.53s total GPU, 0.53s total wall, 1277x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.144589ms GPU, 2.158309ms CPU, 0.74s total GPU, 0.76s total wall, 344x 
Pass: Batch: 2.152814ms GPU, 0.74s total GPU, 0.74s total wall, 344x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.143047ms GPU, 2.156590ms CPU, 0.89s total GPU, 0.92s total wall, 416x 
Pass: Batch: 2.154449ms GPU, 0.90s total GPU, 0.90s total wall, 416x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.147800ms GPU, 2.161295ms CPU, 0.77s total GPU, 0.79s total wall, 358x 
Pass: Batch: 2.159759ms GPU, 0.77s total GPU, 0.77s total wall, 358x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.156548ms GPU, 2.170008ms CPU, 0.89s total GPU, 0.92s total wall, 412x 
Pass: Batch: 2.169066ms GPU, 0.89s total GPU, 0.89s total wall, 412x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.184668ms GPU, 0.197734ms CPU, 0.04s total GPU, 0.05s total wall, 200x 
Pass: Batch: 0.183977ms GPU, 0.52s total GPU, 0.52s total wall, 2836x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 0.346951ms GPU, 0.360343ms CPU, 0.13s total GPU, 0.15s total wall, 362x 
Pass: Batch: 0.343656ms GPU, 0.53s total GPU, 0.53s total wall, 1540x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 0.677947ms GPU, 0.691415ms CPU, 0.35s total GPU, 0.39s total wall, 522x 
Pass: Batch: 0.677482ms GPU, 0.53s total GPU, 0.53s total wall, 776x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 0.910932ms GPU, 0.924657ms CPU, 0.50s total GPU, 0.53s total wall, 546x 
Pass: Batch: 0.915304ms GPU, 0.52s total GPU, 0.52s total wall, 567x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 0.714859ms GPU, 0.728414ms CPU, 0.22s total GPU, 0.24s total wall, 306x 
Pass: Batch: 0.708177ms GPU, 0.52s total GPU, 0.52s total wall, 736x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 0.710656ms GPU, 0.724227ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707517ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 0.710656ms GPU, 0.724430ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707529ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 0.710656ms GPU, 0.724361ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707502ms GPU, 0.52s total GPU, 0.52s total wall, 738x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 0.687505ms GPU, 0.700921ms CPU, 0.47s total GPU, 0.51s total wall, 678x 
Pass: Batch: 0.702454ms GPU, 0.52s total GPU, 0.52s total wall, 741x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 0.691569ms GPU, 0.704979ms CPU, 0.35s total GPU, 0.38s total wall, 504x 
Pass: Batch: 0.703473ms GPU, 0.52s total GPU, 0.52s total wall, 738x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 0.694902ms GPU, 0.708424ms CPU, 0.42s total GPU, 0.46s total wall, 604x 
Pass: Batch: 0.705764ms GPU, 0.52s total GPU, 0.52s total wall, 736x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 0.696432ms GPU, 0.709896ms CPU, 0.32s total GPU, 0.35s total wall, 458x 
Pass: Batch: 0.708791ms GPU, 0.52s total GPU, 0.52s total wall, 734x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.147363ms GPU, 0.160727ms CPU, 0.01s total GPU, 0.01s total wall, 66x 
Pass: Batch: 0.144032ms GPU, 0.51s total GPU, 0.51s total wall, 3524x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 0.310354ms GPU, 0.323861ms CPU, 0.11s total GPU, 0.13s total wall, 348x 
Pass: Batch: 0.306701ms GPU, 0.51s total GPU, 0.51s total wall, 1677x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 0.658545ms GPU, 0.671975ms CPU, 0.25s total GPU, 0.28s total wall, 380x 
Pass: Batch: 0.658182ms GPU, 0.51s total GPU, 0.51s total wall, 770x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 0.907434ms GPU, 0.920886ms CPU, 0.31s total GPU, 0.33s total wall, 338x 
Pass: Batch: 0.913286ms GPU, 0.52s total GPU, 0.52s total wall, 564x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.827154ms GPU, 0.840643ms CPU, 0.36s total GPU, 0.39s total wall, 430x 
Pass: Batch: 0.837420ms GPU, 0.52s total GPU, 0.52s total wall, 622x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.827756ms GPU, 0.841350ms CPU, 0.36s total GPU, 0.39s total wall, 434x 
Pass: Batch: 0.837708ms GPU, 0.52s total GPU, 0.52s total wall, 620x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.827062ms GPU, 0.840482ms CPU, 0.40s total GPU, 0.43s total wall, 478x 
Pass: Batch: 0.837774ms GPU, 0.52s total GPU, 0.52s total wall, 620x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.828049ms GPU, 0.841627ms CPU, 0.37s total GPU, 0.40s total wall, 450x 
Pass: Batch: 0.837831ms GPU, 0.52s total GPU, 0.52s total wall, 622x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 0.398957ms GPU, 0.412440ms CPU, 0.22s total GPU, 0.26s total wall, 542x 
Pass: Batch: 0.407060ms GPU, 0.53s total GPU, 0.53s total wall, 1293x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.589101ms GPU, 0.602772ms CPU, 0.20s total GPU, 0.23s total wall, 346x 
Pass: Batch: 0.587496ms GPU, 0.52s total GPU, 0.52s total wall, 892x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 0.589202ms GPU, 0.604280ms CPU, 0.24s total GPU, 0.27s total wall, 402x 
Pass: Batch: 0.587665ms GPU, 0.52s total GPU, 0.52s total wall, 893x
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 0.589023ms GPU, 0.603934ms CPU, 0.25s total GPU, 0.29s total wall, 432x 
Pass: Batch: 0.587583ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 0.588750ms GPU, 0.603783ms CPU, 0.29s total GPU, 0.33s total wall, 488x 
Pass: Batch: 0.587631ms GPU, 0.52s total GPU, 0.52s total wall, 892x
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.788030ms GPU, 0.803041ms CPU, 0.53s total GPU, 0.59s total wall, 676x 
Pass: Batch: 0.832517ms GPU, 0.56s total GPU, 0.56s total wall, 676x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.788067ms GPU, 0.803401ms CPU, 0.51s total GPU, 0.57s total wall, 652x 
Pass: Batch: 0.833519ms GPU, 0.54s total GPU, 0.54s total wall, 652x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.788853ms GPU, 0.804308ms CPU, 0.52s total GPU, 0.57s total wall, 658x 
Pass: Batch: 0.834160ms GPU, 0.55s total GPU, 0.55s total wall, 658x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.789539ms GPU, 0.804697ms CPU, 0.53s total GPU, 0.58s total wall, 670x 
Pass: Batch: 0.834043ms GPU, 0.56s total GPU, 0.56s total wall, 670x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.610159ms GPU, 0.625184ms CPU, 0.35s total GPU, 0.39s total wall, 568x 
Pass: Batch: 0.618301ms GPU, 0.52s total GPU, 0.52s total wall, 846x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.606957ms GPU, 0.621885ms CPU, 0.20s total GPU, 0.23s total wall, 328x 
Pass: Batch: 0.617559ms GPU, 0.52s total GPU, 0.52s total wall, 850x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.607084ms GPU, 0.622194ms CPU, 0.20s total GPU, 0.23s total wall, 334x 
Pass: Batch: 0.618039ms GPU, 0.53s total GPU, 0.53s total wall, 851x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.607110ms GPU, 0.622085ms CPU, 0.21s total GPU, 0.24s total wall, 342x 
Pass: Batch: 0.614642ms GPU, 0.52s total GPU, 0.52s total wall, 851x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 0.901577ms GPU, 0.916703ms CPU, 0.54s total GPU, 0.59s total wall, 596x 
Pass: Batch: 0.936080ms GPU, 0.56s total GPU, 0.56s total wall, 596x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 0.900445ms GPU, 0.915483ms CPU, 0.53s total GPU, 0.57s total wall, 586x 
Pass: Batch: 0.935508ms GPU, 0.55s total GPU, 0.55s total wall, 586x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 0.900239ms GPU, 0.914936ms CPU, 0.53s total GPU, 0.57s total wall, 584x 
Pass: Batch: 0.935682ms GPU, 0.55s total GPU, 0.55s total wall, 584x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 0.897091ms GPU, 0.911752ms CPU, 0.54s total GPU, 0.58s total wall, 598x 
Pass: Batch: 0.931102ms GPU, 0.56s total GPU, 0.56s total wall, 598x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.256290ms GPU, 0.270925ms CPU, 0.09s total GPU, 0.12s total wall, 360x 
Pass: Batch: 0.259678ms GPU, 0.58s total GPU, 0.58s total wall, 2224x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.222086ms GPU, 1.236695ms CPU, 0.74s total GPU, 0.79s total wall, 606x 
Pass: Batch: 1.242137ms GPU, 0.75s total GPU, 0.75s total wall, 606x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.322217ms GPU, 1.336868ms CPU, 0.68s total GPU, 0.72s total wall, 514x 
Pass: Batch: 1.355083ms GPU, 0.70s total GPU, 0.70s total wall, 514x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 1.322761ms GPU, 1.337273ms CPU, 0.66s total GPU, 0.70s total wall, 498x 
Pass: Batch: 1.356566ms GPU, 0.68s total GPU, 0.68s total wall, 498x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.265871ms GPU, 0.280471ms CPU, 0.09s total GPU, 0.12s total wall, 334x 
Pass: Batch: 0.288799ms GPU, 0.57s total GPU, 0.57s total wall, 1960x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.262861ms GPU, 0.277519ms CPU, 0.15s total GPU, 0.19s total wall, 554x 
Pass: Batch: 0.246804ms GPU, 0.57s total GPU, 0.57s total wall, 2299x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 1.228995ms GPU, 1.243723ms CPU, 0.48s total GPU, 0.51s total wall, 388x 
Pass: Batch: 1.233162ms GPU, 0.52s total GPU, 0.52s total wall, 423x
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 1.228405ms GPU, 1.243179ms CPU, 0.57s total GPU, 0.60s total wall, 462x 
Pass: Batch: 1.241283ms GPU, 0.57s total GPU, 0.57s total wall, 462x
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.226569ms GPU, 1.241136ms CPU, 0.58s total GPU, 0.61s total wall, 470x 
Pass: Batch: 1.250528ms GPU, 0.59s total GPU, 0.59s total wall, 470x
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.101899ms GPU, 1.117985ms CPU, 0.60s total GPU, 0.64s total wall, 546x 
Pass: Batch: 1.111738ms GPU, 0.61s total GPU, 0.61s total wall, 546x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 2.384750ms GPU, 2.400511ms CPU, 1.08s total GPU, 1.12s total wall, 454x 
Pass: Batch: 2.390620ms GPU, 1.09s total GPU, 1.09s total wall, 454x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 4.099094ms GPU, 4.115216ms CPU, 2.69s total GPU, 2.74s total wall, 656x 
Pass: Batch: 4.098860ms GPU, 2.69s total GPU, 2.69s total wall, 656x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 4.603754ms GPU, 4.619664ms CPU, 1.60s total GPU, 1.63s total wall, 348x 
Pass: Batch: 4.622789ms GPU, 1.61s total GPU, 1.61s total wall, 348x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.167096ms GPU, 1.183825ms CPU, 0.43s total GPU, 0.46s total wall, 372x 
Pass: Batch: 1.165694ms GPU, 0.52s total GPU, 0.52s total wall, 445x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 2.319859ms GPU, 2.335768ms CPU, 1.48s total GPU, 1.53s total wall, 640x 
Pass: Batch: 2.338925ms GPU, 1.50s total GPU, 1.50s total wall, 640x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 4.155226ms GPU, 4.171700ms CPU, 2.66s total GPU, 2.71s total wall, 640x 
Pass: Batch: 4.159437ms GPU, 2.66s total GPU, 2.66s total wall, 640x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 4.564021ms GPU, 4.579949ms CPU, 2.10s total GPU, 2.13s total wall, 460x 
Pass: Batch: 4.565887ms GPU, 2.10s total GPU, 2.10s total wall, 460x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 4.452276ms GPU, 4.469057ms CPU, 1.72s total GPU, 1.75s total wall, 386x 
Pass: Batch: 4.470086ms GPU, 1.73s total GPU, 1.73s total wall, 386x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 4.461424ms GPU, 4.477219ms CPU, 1.45s total GPU, 1.48s total wall, 326x 
Pass: Batch: 4.472716ms GPU, 1.46s total GPU, 1.46s total wall, 326x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 4.463798ms GPU, 4.480101ms CPU, 1.48s total GPU, 1.51s total wall, 332x 
Pass: Batch: 4.475287ms GPU, 1.49s total GPU, 1.49s total wall, 332x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 4.471850ms GPU, 4.487825ms CPU, 1.46s total GPU, 1.48s total wall, 326x 
Pass: Batch: 4.485249ms GPU, 1.46s total GPU, 1.46s total wall, 326x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.661823ms GPU, 1.677100ms CPU, 0.50s total GPU, 0.52s total wall, 300x 
Pass: Batch: 1.659049ms GPU, 0.52s total GPU, 0.52s total wall, 316x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.661887ms GPU, 1.676076ms CPU, 0.68s total GPU, 0.71s total wall, 410x 
Pass: Batch: 1.659180ms GPU, 0.68s total GPU, 0.68s total wall, 410x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.662026ms GPU, 1.677007ms CPU, 0.55s total GPU, 0.58s total wall, 332x 
Pass: Batch: 1.659096ms GPU, 0.55s total GPU, 0.55s total wall, 332x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.661730ms GPU, 1.675957ms CPU, 0.52s total GPU, 0.55s total wall, 314x 
Pass: Batch: 1.659120ms GPU, 0.52s total GPU, 0.52s total wall, 316x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 6.973626ms GPU, 6.988504ms CPU, 2.09s total GPU, 2.12s total wall, 300x 
Pass: Batch: 6.948830ms GPU, 2.08s total GPU, 2.08s total wall, 300x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 6.937166ms GPU, 6.951353ms CPU, 2.34s total GPU, 2.37s total wall, 338x 
Pass: Batch: 6.934791ms GPU, 2.34s total GPU, 2.34s total wall, 338x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 6.937681ms GPU, 6.952470ms CPU, 2.10s total GPU, 2.12s total wall, 302x 
Pass: Batch: 6.935101ms GPU, 2.09s total GPU, 2.09s total wall, 302x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 6.937561ms GPU, 6.952100ms CPU, 2.75s total GPU, 2.78s total wall, 396x 
Pass: Batch: 6.935045ms GPU, 2.75s total GPU, 2.75s total wall, 396x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.227073ms GPU, 2.241874ms CPU, 0.70s total GPU, 0.73s total wall, 316x 
Pass: Batch: 2.225609ms GPU, 0.70s total GPU, 0.70s total wall, 316x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228377ms GPU, 2.242657ms CPU, 1.10s total GPU, 1.14s total wall, 494x 
Pass: Batch: 2.225477ms GPU, 1.10s total GPU, 1.10s total wall, 494x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228158ms GPU, 2.242848ms CPU, 0.83s total GPU, 0.86s total wall, 374x 
Pass: Batch: 2.225516ms GPU, 0.83s total GPU, 0.83s total wall, 374x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228323ms GPU, 2.242573ms CPU, 1.22s total GPU, 1.26s total wall, 546x 
Pass: Batch: 2.225690ms GPU, 1.22s total GPU, 1.22s total wall, 546x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.841942ms GPU, 15.857168ms CPU, 5.61s total GPU, 5.64s total wall, 354x 
Pass: Batch: 15.838705ms GPU, 5.61s total GPU, 5.61s total wall, 354x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.841119ms GPU, 15.855650ms CPU, 5.35s total GPU, 5.38s total wall, 338x 
Pass: Batch: 15.822312ms GPU, 5.35s total GPU, 5.35s total wall, 338x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.759336ms GPU, 15.774358ms CPU, 5.74s total GPU, 5.76s total wall, 364x 
Pass: Batch: 15.756964ms GPU, 5.74s total GPU, 5.74s total wall, 364x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.758612ms GPU, 15.772923ms CPU, 4.79s total GPU, 4.81s total wall, 304x 
Pass: Batch: 15.756799ms GPU, 4.79s total GPU, 4.79s total wall, 304x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 5.452247ms GPU, 5.468589ms CPU, 1.94s total GPU, 1.97s total wall, 356x 
Pass: Batch: 5.448986ms GPU, 1.94s total GPU, 1.94s total wall, 356x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 5.452407ms GPU, 5.468224ms CPU, 1.96s total GPU, 1.99s total wall, 360x 
Pass: Batch: 5.449324ms GPU, 1.96s total GPU, 1.96s total wall, 360x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 5.452100ms GPU, 5.468466ms CPU, 2.10s total GPU, 2.13s total wall, 386x 
Pass: Batch: 5.449367ms GPU, 2.10s total GPU, 2.10s total wall, 386x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 5.452416ms GPU, 5.468324ms CPU, 3.36s total GPU, 3.41s total wall, 616x 
Pass: Batch: 5.449432ms GPU, 3.36s total GPU, 3.36s total wall, 616x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 1.451584ms GPU, 1.466318ms CPU, 0.75s total GPU, 0.78s total wall, 514x 
Pass: Batch: 1.492239ms GPU, 0.77s total GPU, 0.77s total wall, 514x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 1.460361ms GPU, 1.475168ms CPU, 0.71s total GPU, 0.74s total wall, 486x 
Pass: Batch: 1.500333ms GPU, 0.73s total GPU, 0.73s total wall, 486x
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 1.478899ms GPU, 1.493686ms CPU, 0.73s total GPU, 0.77s total wall, 496x 
Pass: Batch: 1.517093ms GPU, 0.75s total GPU, 0.75s total wall, 496x
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 1.524409ms GPU, 1.539196ms CPU, 0.70s total GPU, 0.73s total wall, 456x 
Pass: Batch: 1.559283ms GPU, 0.71s total GPU, 0.71s total wall, 456x
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.211329ms GPU, 0.226118ms CPU, 0.08s total GPU, 0.11s total wall, 396x 
Pass: Batch: 0.252047ms GPU, 0.61s total GPU, 0.61s total wall, 2406x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.302840ms GPU, 1.317281ms CPU, 0.46s total GPU, 0.48s total wall, 354x 
Pass: Batch: 1.300780ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 1.303033ms GPU, 1.317575ms CPU, 0.46s total GPU, 0.48s total wall, 352x 
Pass: Batch: 1.300950ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 1.303166ms GPU, 1.317819ms CPU, 0.47s total GPU, 0.50s total wall, 362x 
Pass: Batch: 1.300884ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 1.303160ms GPU, 1.317713ms CPU, 0.46s total GPU, 0.48s total wall, 352x 
Pass: Batch: 1.300920ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.206291ms GPU, 0.221334ms CPU, 0.08s total GPU, 0.10s total wall, 374x 
Pass: Batch: 0.250969ms GPU, 0.62s total GPU, 0.62s total wall, 2452x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 17.271579ms GPU, 17.286355ms CPU, 5.49s total GPU, 5.51s total wall, 318x 
Pass: Batch: 17.269573ms GPU, 5.49s total GPU, 5.49s total wall, 318x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 17.273259ms GPU, 17.287986ms CPU, 5.22s total GPU, 5.24s total wall, 302x 
Pass: Batch: 17.270729ms GPU, 5.22s total GPU, 5.22s total wall, 302x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 17.273098ms GPU, 17.287745ms CPU, 6.70s total GPU, 6.73s total wall, 388x 
Pass: Batch: 17.270932ms GPU, 6.70s total GPU, 6.70s total wall, 388x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.31e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 17.273867ms GPU, 17.288600ms CPU, 5.98s total GPU, 6.00s total wall, 346x 
Pass: Batch: 17.271775ms GPU, 5.98s total GPU, 5.98s total wall, 346x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.20e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 0.857034ms GPU, 0.872144ms CPU, 0.51s total GPU, 0.55s total wall, 590x 
Pass: Batch: 0.909262ms GPU, 0.54s total GPU, 0.54s total wall, 590x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 0.866271ms GPU, 0.881100ms CPU, 0.54s total GPU, 0.58s total wall, 618x 
Pass: Batch: 0.916498ms GPU, 0.57s total GPU, 0.57s total wall, 618x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 0.877275ms GPU, 0.892284ms CPU, 0.53s total GPU, 0.57s total wall, 600x 
Pass: Batch: 0.925075ms GPU, 0.56s total GPU, 0.56s total wall, 600x
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 0.901718ms GPU, 0.916427ms CPU, 0.51s total GPU, 0.55s total wall, 564x 
Pass: Batch: 0.946824ms GPU, 0.53s total GPU, 0.53s total wall, 564x
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.218104ms GPU, 0.232912ms CPU, 0.07s total GPU, 0.09s total wall, 304x 
Pass: Batch: 0.269183ms GPU, 0.62s total GPU, 0.62s total wall, 2317x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.274525ms GPU, 0.289484ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.303107ms GPU, 0.56s total GPU, 0.56s total wall, 1863x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 1.640890ms GPU, 1.655424ms CPU, 0.68s total GPU, 0.70s total wall, 412x 
Pass: Batch: 1.668258ms GPU, 0.69s total GPU, 0.69s total wall, 412x
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 2.317965ms GPU, 2.332725ms CPU, 0.95s total GPU, 0.97s total wall, 408x 
Pass: Batch: 2.347625ms GPU, 0.96s total GPU, 0.96s total wall, 408x
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 2.317570ms GPU, 2.332220ms CPU, 0.94s total GPU, 0.96s total wall, 404x 
Pass: Batch: 2.348387ms GPU, 0.95s total GPU, 0.95s total wall, 404x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.615954ms GPU, 1.630714ms CPU, 0.73s total GPU, 0.76s total wall, 450x 
Pass: Batch: 1.655062ms GPU, 0.74s total GPU, 0.74s total wall, 450x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.617586ms GPU, 1.632458ms CPU, 0.78s total GPU, 0.81s total wall, 480x 
Pass: Batch: 1.654865ms GPU, 0.79s total GPU, 0.79s total wall, 480x
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.619158ms GPU, 1.633883ms CPU, 0.77s total GPU, 0.80s total wall, 474x 
Pass: Batch: 1.658061ms GPU, 0.79s total GPU, 0.79s total wall, 474x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.30e-12
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.620383ms GPU, 1.635207ms CPU, 0.78s total GPU, 0.81s total wall, 480x 
Pass: Batch: 1.659985ms GPU, 0.80s total GPU, 0.80s total wall, 480x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.16e-12
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    500x | 278.720 us | 1.06% | 265.031 us | 0.63% |   1.899T |   1919x | 267.946 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |     22x | 280.335 us | 0.46% | 266.333 us | 0.16% |   1.890T |   1951x | 268.004 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |     10x | 280.660 us | 0.40% | 266.240 us | 0.00% |   1.890T |   1934x | 268.701 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |     78x | 278.504 us | 0.67% | 264.611 us | 0.50% |   1.902T |   1938x | 268.452 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    406x | 908.139 us | 0.73% | 894.299 us | 0.74% | 562.806G |    578x | 901.171 us |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    434x | 902.599 us | 1.08% | 889.067 us | 1.08% | 566.118G |    578x | 901.260 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    416x | 904.478 us | 1.07% | 890.914 us | 1.07% | 564.944G |    579x | 901.629 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    434x | 904.287 us | 1.07% | 890.847 us | 1.07% | 564.986G |    577x | 901.958 us |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    520x | 770.324 us | 0.44% | 756.625 us | 0.38% | 665.212G |    696x | 752.134 us |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    308x | 768.435 us | 0.18% | 754.908 us | 0.13% | 666.726G |    696x | 752.193 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |    380x | 768.513 us | 0.20% | 754.979 us | 0.13% | 666.663G |    695x | 752.171 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |    320x | 768.386 us | 0.18% | 754.942 us | 0.13% | 666.696G |    696x | 752.184 us |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |    334x | 143.698 us | 0.88% | 130.353 us | 0.75% |   3.861T |   4027x | 128.218 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    370x | 315.928 us | 2.95% | 302.523 us | 3.06% |   1.664T |   1729x | 299.901 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    358x | 606.494 us | 2.19% | 593.034 us | 2.23% | 848.715G |    903x | 597.841 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    348x | 797.305 us | 0.40% | 783.701 us | 0.41% | 642.230G |    657x | 789.490 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |    192x | 468.707 us | 0.44% | 455.263 us | 0.35% |   1.106T |   1153x | 452.586 us |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |    286x | 467.895 us | 0.25% | 454.534 us | 0.16% |   1.107T |   1152x | 452.622 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |     10x | 470.332 us | 0.24% | 456.704 us | 0.00% |   1.102T |   1153x | 452.699 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |    192x | 467.934 us | 0.26% | 454.453 us | 0.15% |   1.108T |   1153x | 452.691 us |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |     10x | 415.097 us | 0.32% | 399.360 us | 0.00% |   1.260T |   1306x | 406.819 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    306x | 418.905 us | 0.49% | 405.497 us | 0.45% |   1.241T |   1279x | 409.465 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    326x | 418.730 us | 0.43% | 405.428 us | 0.37% |   1.241T |   1281x | 410.766 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    320x | 419.412 us | 0.54% | 406.106 us | 0.51% |   1.239T |   1277x | 411.223 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    344x |   2.158 ms | 0.54% |   2.145 ms | 0.56% | 234.691G |    344x |   2.153 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    416x |   2.157 ms | 0.73% |   2.143 ms | 0.74% | 234.860G |    416x |   2.154 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    358x |   2.161 ms | 0.77% |   2.148 ms | 0.77% | 234.340G |    358x |   2.160 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    412x |   2.170 ms | 0.78% |   2.157 ms | 0.78% | 233.390G |    412x |   2.169 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    200x | 197.734 us | 0.51% | 184.668 us | 0.42% |   2.726T |   2836x | 183.977 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    362x | 360.343 us | 2.54% | 346.951 us | 2.64% |   1.451T |   1540x | 343.656 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    522x | 691.415 us | 1.25% | 677.947 us | 1.26% | 742.412G |    776x | 677.482 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    546x | 924.657 us | 0.83% | 910.932 us | 0.54% | 552.529G |    567x | 915.304 us |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform |    Native_FP64_Horner | 503316480 |    306x | 728.414 us | 0.35% | 714.859 us | 0.28% | 704.078G |    736x | 708.177 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |     10x | 724.227 us | 0.14% | 710.656 us | 0.00% | 708.242G |    739x | 707.517 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |     10x | 724.430 us | 0.15% | 710.656 us | 0.00% | 708.242G |    739x | 707.529 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |     10x | 724.361 us | 0.15% | 710.656 us | 0.00% | 708.242G |    738x | 707.502 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    678x | 700.921 us | 1.05% | 687.505 us | 1.06% | 732.092G |    741x | 702.454 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    504x | 704.979 us | 0.91% | 691.569 us | 0.93% | 727.789G |    738x | 703.473 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    604x | 708.424 us | 0.99% | 694.902 us | 0.99% | 724.299G |    736x | 705.764 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    458x | 709.896 us | 0.95% | 696.432 us | 0.95% | 722.707G |    734x | 708.791 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |     66x | 160.727 us | 0.81% | 147.363 us | 0.29% |   3.415T |   3524x | 144.032 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    348x | 323.861 us | 2.65% | 310.354 us | 2.75% |   1.622T |   1677x | 306.701 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    380x | 671.975 us | 1.43% | 658.545 us | 1.46% | 764.286G |    770x | 658.182 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    338x | 920.886 us | 0.55% | 907.434 us | 0.55% | 554.659G |    564x | 913.286 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    430x | 840.643 us | 0.75% | 827.154 us | 0.75% | 608.492G |    622x | 837.420 us |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    434x | 841.350 us | 0.76% | 827.756 us | 0.76% | 608.050G |    620x | 837.708 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    478x | 840.482 us | 0.73% | 827.062 us | 0.74% | 608.559G |    620x | 837.774 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    450x | 841.627 us | 0.74% | 828.049 us | 0.75% | 607.834G |    622x | 837.831 us |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |        TC_FP64_32lane | 503316480 |    542x | 412.440 us | 0.77% | 398.957 us | 0.77% |   1.262T |   1293x | 407.060 us |       1.06e-15 |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA GeForce RTX 5090

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |    Native_FP64_ZStream | 452984832 |    346x | 602.772 us | 0.29% | 589.101 us | 0.25% | 768.943G | 461.052 GB/s | 25.73% |    892x | 587.496 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    402x | 604.280 us | 0.30% | 589.202 us | 0.27% | 768.810G | 460.972 GB/s | 25.72% |    893x | 587.665 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    432x | 603.934 us | 0.33% | 589.023 us | 0.28% | 769.045G | 461.113 GB/s | 25.73% |    887x | 587.583 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    488x | 603.783 us | 0.47% | 588.750 us | 0.30% | 769.402G | 461.327 GB/s | 25.74% |    892x | 587.631 us |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    676x | 803.041 us | 3.05% | 788.030 us | 3.11% | 574.832G | 344.664 GB/s | 19.23% |    676x | 832.517 us |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    652x | 803.401 us | 3.11% | 788.067 us | 3.20% | 574.805G | 344.648 GB/s | 19.23% |    652x | 833.519 us |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    658x | 804.308 us | 3.29% | 788.853 us | 3.19% | 574.233G | 344.305 GB/s | 19.21% |    658x | 834.160 us |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    670x | 804.697 us | 3.15% | 789.539 us | 3.21% | 573.733G | 344.006 GB/s | 19.20% |    670x | 834.043 us |       1.10e-15 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    568x | 625.184 us | 0.53% | 610.159 us | 0.51% | 742.404G | 445.139 GB/s | 24.84% |    846x | 618.301 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    328x | 621.885 us | 0.32% | 606.957 us | 0.25% | 746.321G | 447.488 GB/s | 24.97% |    850x | 617.559 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    334x | 622.194 us | 0.28% | 607.084 us | 0.25% | 746.165G | 447.394 GB/s | 24.96% |    851x | 618.039 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    342x | 622.085 us | 0.33% | 607.110 us | 0.25% | 746.133G | 447.375 GB/s | 24.96% |    851x | 614.642 us |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    596x | 916.703 us | 1.78% | 901.577 us | 1.80% | 502.436G | 301.256 GB/s | 16.81% |    596x | 936.080 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    586x | 915.483 us | 1.76% | 900.445 us | 1.81% | 503.067G | 301.635 GB/s | 16.83% |    586x | 935.508 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    584x | 914.936 us | 1.79% | 900.239 us | 1.82% | 503.183G | 301.704 GB/s | 16.83% |    584x | 935.682 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    598x | 911.752 us | 1.74% | 897.091 us | 1.79% | 504.949G | 302.763 GB/s | 16.89% |    598x | 931.102 us |       0.00e+00 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    360x | 270.925 us | 0.92% | 256.290 us | 0.86% |   1.767T |   1.060 TB/s | 59.13% |   2224x | 259.678 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    606x |   1.237 ms | 1.31% |   1.222 ms | 1.32% | 370.665G | 222.248 GB/s | 12.40% |    606x |   1.242 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    514x |   1.337 ms | 1.50% |   1.322 ms | 1.52% | 342.595G | 205.417 GB/s | 11.46% |    514x |   1.355 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |    498x |   1.337 ms | 1.54% |   1.323 ms | 1.56% | 342.454G | 205.332 GB/s | 11.46% |    498x |   1.357 ms |       0.00e+00 |    PASS |
|              Smooth |        TC_FP64_ZStream | 452984832 |    334x | 280.471 us | 0.57% | 265.871 us | 0.41% |   1.704T |   1.022 TB/s | 57.00% |   1960x | 288.799 us |       9.09e-16 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    554x | 277.519 us | 0.81% | 262.861 us | 0.70% |   1.723T |   1.033 TB/s | 57.66% |   2299x | 246.804 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    388x |   1.244 ms | 1.03% |   1.229 ms | 1.04% | 368.581G | 220.998 GB/s | 12.33% |    423x |   1.233 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |    462x |   1.243 ms | 1.02% |   1.228 ms | 1.02% | 368.758G | 221.104 GB/s | 12.34% |    462x |   1.241 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    470x |   1.241 ms | 0.96% |   1.227 ms | 0.93% | 369.311G | 221.435 GB/s | 12.36% |    470x |   1.251 ms |       0.00e+00 |    PASS |

## bench_nbody

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|-------------|---------|
|             Uniform |      BFP64_Cubic_58b |    268435456 |    546x |  1.118 ms | 0.51% |  1.102 ms | 0.50% | 243.612G |    546x |  1.112 ms |       8.58e+00 |    4.10e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    454x |  2.401 ms | 2.32% |  2.385 ms | 2.34% | 112.563G |    454x |  2.391 ms |       8.73e+00 |    1.79e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    656x |  4.115 ms | 1.10% |  4.099 ms | 1.10% |  65.487G |    656x |  4.099 ms |       8.39e+00 |    4.42e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    348x |  4.620 ms | 0.44% |  4.604 ms | 0.44% |  58.308G |    348x |  4.623 ms |       8.54e+00 |    1.24e-11 |    PASS |
|             Uniform |       BFP64_DualPipe |    268435456 |    372x |  1.184 ms | 0.28% |  1.167 ms | 0.24% | 230.003G |    445x |  1.166 ms |       8.87e+00 |    1.59e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    640x |  2.336 ms | 2.09% |  2.320 ms | 2.10% | 115.712G |    640x |  2.339 ms |       9.03e+00 |    2.19e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    640x |  4.172 ms | 1.46% |  4.155 ms | 1.47% |  64.602G |    640x |  4.159 ms |       7.70e+00 |    3.37e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    460x |  4.580 ms | 0.15% |  4.564 ms | 0.15% |  58.816G |    460x |  4.566 ms |       7.74e+00 |    1.37e-11 |    PASS |
|             Uniform |         uFP64_SplitK |    268435456 |    386x |  4.469 ms | 0.35% |  4.452 ms | 0.36% |  60.292G |    386x |  4.470 ms |       7.14e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    326x |  4.477 ms | 0.10% |  4.461 ms | 0.10% |  60.168G |    326x |  4.473 ms |       1.36e+01 |    1.80e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    332x |  4.480 ms | 0.09% |  4.464 ms | 0.09% |  60.136G |    332x |  4.475 ms |       6.53e+00 |    1.61e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    326x |  4.488 ms | 0.17% |  4.472 ms | 0.17% |  60.028G |    326x |  4.485 ms |       6.15e+00 |    9.83e-12 |    PASS |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    300x |  1.677 ms | 0.11% |  1.662 ms | 0.08% | 161.531G |    316x |  1.659 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    410x |  1.676 ms | 0.10% |  1.662 ms | 0.06% | 161.524G |    410x |  1.659 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |    332x |  1.677 ms | 0.13% |  1.662 ms | 0.06% | 161.511G |    332x |  1.659 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |    314x |  1.676 ms | 0.09% |  1.662 ms | 0.06% | 161.540G |    316x |  1.659 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |    Native_FP64_Tiled |    268435456 |    300x |  6.989 ms | 0.04% |  6.974 ms | 0.04% |  38.493G |    300x |  6.949 ms |       9.51e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    338x |  6.951 ms | 0.02% |  6.937 ms | 0.01% |  38.695G |    338x |  6.935 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    302x |  6.952 ms | 0.02% |  6.938 ms | 0.01% |  38.692G |    302x |  6.935 ms |       9.81e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    396x |  6.952 ms | 0.12% |  6.938 ms | 0.01% |  38.693G |    396x |  6.935 ms |       8.28e+01 |    0.00e+00 |    PASS |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    316x |  2.242 ms | 0.16% |  2.227 ms | 0.15% | 120.533G |    316x |  2.226 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    494x |  2.243 ms | 0.06% |  2.228 ms | 0.03% | 120.462G |    494x |  2.225 ms |       3.43e+03 |    9.80e-11 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    374x |  2.243 ms | 0.06% |  2.228 ms | 0.03% | 120.474G |    374x |  2.226 ms |       2.06e+03 |    8.78e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    546x |  2.243 ms | 0.06% |  2.228 ms | 0.03% | 120.465G |    546x |  2.226 ms |       2.43e+03 |    2.21e-10 |    FAIL |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    354x | 15.857 ms | 0.01% | 15.842 ms | 0.01% |  16.945G |    354x | 15.839 ms |       1.59e+01 |    1.09e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    338x | 15.856 ms | 0.01% | 15.841 ms | 0.01% |  16.945G |    338x | 15.822 ms |       2.17e+01 |    1.67e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    364x | 15.774 ms | 0.01% | 15.759 ms | 0.01% |  17.033G |    364x | 15.757 ms |       1.61e+01 |    1.98e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    304x | 15.773 ms | 0.01% | 15.759 ms | 0.01% |  17.034G |    304x | 15.757 ms |       1.92e+01 |    1.68e-11 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    356x |  5.469 ms | 0.03% |  5.452 ms | 0.02% |  49.234G |    356x |  5.449 ms |       7.14e+00 |    3.31e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    360x |  5.468 ms | 0.03% |  5.452 ms | 0.02% |  49.232G |    360x |  5.449 ms |       1.63e+01 |    1.46e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    386x |  5.468 ms | 0.03% |  5.452 ms | 0.02% |  49.235G |    386x |  5.449 ms |       6.53e+00 |    1.44e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    616x |  5.468 ms | 0.03% |  5.452 ms | 0.02% |  49.232G |    616x |  5.449 ms |       5.86e+00 |    9.68e-12 |    PASS |

## bench_fir64

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |                uFP64 | 1073741824 |    514x |   1.466 ms | 2.37% |   1.452 ms | 2.39% | 739.704G | 184.926 GB/s | 10.32% |    514x |   1.492 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    486x |   1.475 ms | 2.39% |   1.460 ms | 2.42% | 735.258G | 183.815 GB/s | 10.26% |    486x |   1.500 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    496x |   1.494 ms | 2.34% |   1.479 ms | 2.36% | 726.041G | 181.511 GB/s | 10.13% |    496x |   1.517 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    456x |   1.539 ms | 2.05% |   1.524 ms | 2.07% | 704.366G | 176.092 GB/s |  9.83% |    456x |   1.559 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    396x | 226.118 us | 0.77% | 211.329 us | 0.56% |   5.081T |   1.270 TB/s | 70.88% |   2406x | 252.047 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |          Native_FP64 | 1073741824 |    354x |   1.317 ms | 0.11% |   1.303 ms | 0.06% | 824.155G | 206.039 GB/s | 11.50% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    352x |   1.318 ms | 0.12% |   1.303 ms | 0.07% | 824.033G | 206.009 GB/s | 11.50% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    362x |   1.318 ms | 0.12% |   1.303 ms | 0.07% | 823.949G | 205.988 GB/s | 11.49% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    352x |   1.318 ms | 0.11% |   1.303 ms | 0.07% | 823.952G | 205.988 GB/s | 11.49% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    374x | 221.334 us | 2.12% | 206.291 us | 0.56% |   5.205T |   1.301 TB/s | 72.61% |   2452x | 250.969 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    318x |  17.286 ms | 0.01% |  17.272 ms | 0.01% |  62.168G |  15.542 GB/s |  0.87% |    318x |  17.270 ms |       8.88e-16 |    4.06e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    302x |  17.288 ms | 0.01% |  17.273 ms | 0.01% |  62.162G |  15.541 GB/s |  0.87% |    302x |  17.271 ms |       6.69e-14 |    4.06e-11 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    590x | 872.144 us | 4.33% | 857.034 us | 4.39% |   1.253T | 313.215 GB/s | 17.48% |    590x | 909.262 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    618x | 881.100 us | 4.20% | 866.271 us | 4.27% |   1.239T | 309.875 GB/s | 17.29% |    618x | 916.498 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    600x | 892.284 us | 4.22% | 877.275 us | 4.27% |   1.224T | 305.989 GB/s | 17.07% |    600x | 925.075 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    564x | 916.427 us | 4.11% | 901.718 us | 4.18% |   1.191T | 297.694 GB/s | 16.61% |    564x | 946.824 us |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    304x | 232.912 us | 0.79% | 218.104 us | 0.55% |   4.923T |   1.231 TB/s | 68.68% |   2317x | 269.183 us |       8.88e-16 |    6.40e-11 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |     22x | 289.484 us | 0.45% | 274.525 us | 0.16% |   3.911T | 977.819 GB/s | 54.56% |   1863x | 303.107 us |       1.11e-15 |    2.69e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    412x |   1.655 ms | 1.86% |   1.641 ms | 1.87% | 654.365G | 163.592 GB/s |  9.13% |    412x |   1.668 ms |       1.11e-15 |    2.69e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    408x |   2.333 ms | 1.67% |   2.318 ms | 1.68% | 463.226G | 115.807 GB/s |  6.46% |    408x |   2.348 ms |       5.55e-16 |    1.41e-13 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    450x |   1.631 ms | 2.29% |   1.616 ms | 2.30% | 664.463G | 166.116 GB/s |  9.27% |    450x |   1.655 ms |       8.88e-16 |    4.05e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    480x |   1.632 ms | 2.27% |   1.618 ms | 2.29% | 663.793G | 165.949 GB/s |  9.26% |    480x |   1.655 ms |       6.68e-14 |    4.05e-11 |    PASS |
