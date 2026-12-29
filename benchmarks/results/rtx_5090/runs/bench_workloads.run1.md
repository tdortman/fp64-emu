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
Pass: Cold: 0.710656ms GPU, 0.725301ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707483ms GPU, 0.52s total GPU, 0.52s total wall, 740x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 0.710869ms GPU, 0.725724ms CPU, 0.03s total GPU, 0.04s total wall, 48x 
Pass: Batch: 0.707553ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 0.710656ms GPU, 0.725065ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707581ms GPU, 0.52s total GPU, 0.52s total wall, 740x
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 0.710656ms GPU, 0.725254ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707598ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 0.755092ms GPU, 0.769064ms CPU, 0.29s total GPU, 0.32s total wall, 384x 
Pass: Batch: 0.752219ms GPU, 0.52s total GPU, 0.52s total wall, 696x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 0.755712ms GPU, 0.770085ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.752321ms GPU, 0.52s total GPU, 0.52s total wall, 693x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 0.755712ms GPU, 0.770103ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.752297ms GPU, 0.52s total GPU, 0.52s total wall, 696x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 0.755087ms GPU, 0.774556ms CPU, 0.23s total GPU, 0.26s total wall, 308x 
Pass: Batch: 0.752284ms GPU, 0.52s total GPU, 0.52s total wall, 696x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 0.686770ms GPU, 0.700460ms CPU, 0.43s total GPU, 0.48s total wall, 632x 
Pass: Batch: 0.702443ms GPU, 0.52s total GPU, 0.52s total wall, 741x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 0.691258ms GPU, 0.705141ms CPU, 0.39s total GPU, 0.43s total wall, 568x 
Pass: Batch: 0.703749ms GPU, 0.52s total GPU, 0.52s total wall, 738x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 0.694291ms GPU, 0.708193ms CPU, 0.37s total GPU, 0.41s total wall, 534x 
Pass: Batch: 0.705868ms GPU, 0.52s total GPU, 0.52s total wall, 738x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 0.696560ms GPU, 0.710399ms CPU, 0.35s total GPU, 0.39s total wall, 504x 
Pass: Batch: 0.709246ms GPU, 0.52s total GPU, 0.52s total wall, 730x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.415744ms GPU, 0.429400ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.412255ms GPU, 0.52s total GPU, 0.52s total wall, 1253x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.406345ms GPU, 0.420158ms CPU, 0.13s total GPU, 0.15s total wall, 314x 
Pass: Batch: 0.412008ms GPU, 0.52s total GPU, 0.52s total wall, 1272x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.406912ms GPU, 0.420648ms CPU, 0.13s total GPU, 0.15s total wall, 320x 
Pass: Batch: 0.412367ms GPU, 0.52s total GPU, 0.52s total wall, 1263x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.407037ms GPU, 0.420639ms CPU, 0.16s total GPU, 0.18s total wall, 382x 
Pass: Batch: 0.413220ms GPU, 0.52s total GPU, 0.52s total wall, 1264x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 0.901100ms GPU, 0.914696ms CPU, 0.38s total GPU, 0.41s total wall, 420x 
Pass: Batch: 0.907924ms GPU, 0.52s total GPU, 0.52s total wall, 574x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.895975ms GPU, 0.909698ms CPU, 0.37s total GPU, 0.40s total wall, 414x 
Pass: Batch: 0.907863ms GPU, 0.52s total GPU, 0.52s total wall, 571x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 0.897349ms GPU, 0.911020ms CPU, 0.47s total GPU, 0.51s total wall, 522x 
Pass: Batch: 0.907628ms GPU, 0.52s total GPU, 0.52s total wall, 574x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 0.895760ms GPU, 0.909552ms CPU, 0.37s total GPU, 0.40s total wall, 410x 
Pass: Batch: 0.907548ms GPU, 0.52s total GPU, 0.52s total wall, 574x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.455829ms GPU, 0.469502ms CPU, 0.12s total GPU, 0.14s total wall, 258x 
Pass: Batch: 0.452706ms GPU, 0.52s total GPU, 0.52s total wall, 1158x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 0.456704ms GPU, 0.470058ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.452722ms GPU, 0.51s total GPU, 0.51s total wall, 1132x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 0.456704ms GPU, 0.472018ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.452747ms GPU, 0.52s total GPU, 0.52s total wall, 1158x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 0.456704ms GPU, 0.470562ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.452745ms GPU, 0.52s total GPU, 0.52s total wall, 1155x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.266637ms GPU, 0.280387ms CPU, 0.13s total GPU, 0.16s total wall, 470x 
Pass: Batch: 0.271082ms GPU, 0.52s total GPU, 0.52s total wall, 1935x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.267477ms GPU, 0.281303ms CPU, 0.12s total GPU, 0.15s total wall, 434x 
Pass: Batch: 0.271680ms GPU, 0.52s total GPU, 0.52s total wall, 1932x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268007ms GPU, 0.282492ms CPU, 0.08s total GPU, 0.10s total wall, 306x 
Pass: Batch: 0.271721ms GPU, 0.53s total GPU, 0.53s total wall, 1937x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.267210ms GPU, 0.281267ms CPU, 0.09s total GPU, 0.12s total wall, 342x 
Pass: Batch: 0.271435ms GPU, 0.53s total GPU, 0.53s total wall, 1935x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.831737ms GPU, 0.845310ms CPU, 0.32s total GPU, 0.35s total wall, 386x 
Pass: Batch: 0.839957ms GPU, 0.52s total GPU, 0.52s total wall, 617x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.828594ms GPU, 0.842261ms CPU, 0.35s total GPU, 0.38s total wall, 426x 
Pass: Batch: 0.840059ms GPU, 0.52s total GPU, 0.52s total wall, 618x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.829021ms GPU, 0.842587ms CPU, 0.37s total GPU, 0.40s total wall, 442x 
Pass: Batch: 0.840203ms GPU, 0.52s total GPU, 0.52s total wall, 619x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.831558ms GPU, 0.845086ms CPU, 0.59s total GPU, 0.64s total wall, 706x 
Pass: Batch: 0.840407ms GPU, 0.59s total GPU, 0.59s total wall, 706x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.152551ms GPU, 2.166307ms CPU, 0.68s total GPU, 0.71s total wall, 318x 
Pass: Batch: 2.160840ms GPU, 0.69s total GPU, 0.69s total wall, 318x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.150113ms GPU, 2.163848ms CPU, 0.87s total GPU, 0.90s total wall, 404x 
Pass: Batch: 2.162952ms GPU, 0.87s total GPU, 0.87s total wall, 404x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.157691ms GPU, 2.171603ms CPU, 0.89s total GPU, 0.92s total wall, 414x 
Pass: Batch: 2.169104ms GPU, 0.90s total GPU, 0.90s total wall, 414x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.165495ms GPU, 2.179183ms CPU, 0.94s total GPU, 0.98s total wall, 436x 
Pass: Batch: 2.178588ms GPU, 0.95s total GPU, 0.95s total wall, 436x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.186748ms GPU, 0.200465ms CPU, 0.07s total GPU, 0.10s total wall, 378x 
Pass: Batch: 0.184673ms GPU, 0.51s total GPU, 0.51s total wall, 2759x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 0.347977ms GPU, 0.361478ms CPU, 0.12s total GPU, 0.14s total wall, 346x 
Pass: Batch: 0.345065ms GPU, 0.54s total GPU, 0.54s total wall, 1579x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 0.681793ms GPU, 0.695411ms CPU, 0.25s total GPU, 0.27s total wall, 360x 
Pass: Batch: 0.679994ms GPU, 0.51s total GPU, 0.51s total wall, 747x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 0.914137ms GPU, 0.927730ms CPU, 0.52s total GPU, 0.56s total wall, 570x 
Pass: Batch: 0.918979ms GPU, 0.52s total GPU, 0.52s total wall, 570x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.147328ms GPU, 0.160709ms CPU, 0.05s total GPU, 0.07s total wall, 324x 
Pass: Batch: 0.143986ms GPU, 0.51s total GPU, 0.51s total wall, 3534x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 0.309926ms GPU, 0.323517ms CPU, 0.10s total GPU, 0.12s total wall, 326x 
Pass: Batch: 0.306801ms GPU, 0.54s total GPU, 0.54s total wall, 1766x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 0.661673ms GPU, 0.675244ms CPU, 0.25s total GPU, 0.27s total wall, 372x 
Pass: Batch: 0.660754ms GPU, 0.52s total GPU, 0.52s total wall, 791x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 0.909389ms GPU, 0.922958ms CPU, 0.31s total GPU, 0.34s total wall, 344x 
Pass: Batch: 0.916703ms GPU, 0.52s total GPU, 0.52s total wall, 566x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.133121ms GPU, 0.146887ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.130117ms GPU, 0.51s total GPU, 0.51s total wall, 3898x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.303600ms GPU, 0.317344ms CPU, 0.10s total GPU, 0.12s total wall, 322x 
Pass: Batch: 0.299681ms GPU, 1.42s total GPU, 1.42s total wall, 4728x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 0.598590ms GPU, 0.612176ms CPU, 0.28s total GPU, 0.31s total wall, 474x 
Pass: Batch: 0.600760ms GPU, 0.53s total GPU, 0.53s total wall, 890x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 0.793161ms GPU, 0.806815ms CPU, 0.50s total GPU, 0.54s total wall, 626x 
Pass: Batch: 0.798291ms GPU, 0.52s total GPU, 0.52s total wall, 649x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 0.398757ms GPU, 0.412489ms CPU, 0.23s total GPU, 0.27s total wall, 582x 
Pass: Batch: 0.408348ms GPU, 0.53s total GPU, 0.53s total wall, 1292x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.589641ms GPU, 0.604086ms CPU, 0.19s total GPU, 0.22s total wall, 322x 
Pass: Batch: 0.587595ms GPU, 0.52s total GPU, 0.52s total wall, 892x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 0.589501ms GPU, 0.604675ms CPU, 0.21s total GPU, 0.24s total wall, 356x 
Pass: Batch: 0.587572ms GPU, 0.52s total GPU, 0.52s total wall, 892x
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 0.589447ms GPU, 0.604783ms CPU, 0.21s total GPU, 0.24s total wall, 364x 
Pass: Batch: 0.587540ms GPU, 0.52s total GPU, 0.52s total wall, 889x
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 0.589373ms GPU, 0.604659ms CPU, 0.23s total GPU, 0.26s total wall, 382x 
Pass: Batch: 0.587566ms GPU, 0.52s total GPU, 0.52s total wall, 889x
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 0.902863ms GPU, 0.918162ms CPU, 0.53s total GPU, 0.58s total wall, 590x 
Pass: Batch: 0.939862ms GPU, 0.55s total GPU, 0.55s total wall, 590x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 0.904267ms GPU, 0.919506ms CPU, 0.54s total GPU, 0.59s total wall, 598x 
Pass: Batch: 0.941112ms GPU, 0.56s total GPU, 0.56s total wall, 598x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 0.900289ms GPU, 0.915617ms CPU, 0.48s total GPU, 0.52s total wall, 530x 
Pass: Batch: 0.940036ms GPU, 0.52s total GPU, 0.52s total wall, 555x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 0.899587ms GPU, 0.914748ms CPU, 0.52s total GPU, 0.56s total wall, 576x 
Pass: Batch: 0.934672ms GPU, 0.54s total GPU, 0.54s total wall, 576x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.608314ms GPU, 0.623700ms CPU, 0.27s total GPU, 0.31s total wall, 452x 
Pass: Batch: 0.620465ms GPU, 0.52s total GPU, 0.52s total wall, 844x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.607475ms GPU, 0.622700ms CPU, 0.20s total GPU, 0.23s total wall, 328x 
Pass: Batch: 0.620140ms GPU, 0.53s total GPU, 0.53s total wall, 849x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.607550ms GPU, 0.622591ms CPU, 0.21s total GPU, 0.23s total wall, 338x 
Pass: Batch: 0.619317ms GPU, 0.53s total GPU, 0.53s total wall, 852x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.607713ms GPU, 0.623142ms CPU, 0.20s total GPU, 0.23s total wall, 332x 
Pass: Batch: 0.619420ms GPU, 0.53s total GPU, 0.53s total wall, 848x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.793181ms GPU, 0.808467ms CPU, 0.51s total GPU, 0.56s total wall, 640x 
Pass: Batch: 0.837872ms GPU, 0.54s total GPU, 0.54s total wall, 640x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.793246ms GPU, 0.808576ms CPU, 0.52s total GPU, 0.57s total wall, 654x 
Pass: Batch: 0.838614ms GPU, 0.55s total GPU, 0.55s total wall, 654x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.793494ms GPU, 0.808645ms CPU, 0.53s total GPU, 0.58s total wall, 662x 
Pass: Batch: 0.838266ms GPU, 0.55s total GPU, 0.55s total wall, 662x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.793084ms GPU, 0.808583ms CPU, 0.52s total GPU, 0.57s total wall, 652x 
Pass: Batch: 0.838161ms GPU, 0.55s total GPU, 0.55s total wall, 652x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.256150ms GPU, 0.271716ms CPU, 0.09s total GPU, 0.11s total wall, 336x 
Pass: Batch: 0.260800ms GPU, 0.58s total GPU, 0.58s total wall, 2221x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.226813ms GPU, 1.242172ms CPU, 0.70s total GPU, 0.75s total wall, 574x 
Pass: Batch: 1.248718ms GPU, 0.72s total GPU, 0.72s total wall, 574x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 1.324507ms GPU, 1.339875ms CPU, 0.63s total GPU, 0.67s total wall, 478x 
Pass: Batch: 1.358400ms GPU, 0.65s total GPU, 0.65s total wall, 478x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 1.326298ms GPU, 1.341648ms CPU, 0.66s total GPU, 0.70s total wall, 498x 
Pass: Batch: 1.358412ms GPU, 0.68s total GPU, 0.68s total wall, 498x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.262948ms GPU, 0.278537ms CPU, 0.09s total GPU, 0.12s total wall, 344x 
Pass: Batch: 0.247610ms GPU, 0.56s total GPU, 0.56s total wall, 2264x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 1.230275ms GPU, 1.245530ms CPU, 0.44s total GPU, 0.47s total wall, 360x 
Pass: Batch: 1.236547ms GPU, 0.52s total GPU, 0.52s total wall, 423x
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 1.232521ms GPU, 1.247684ms CPU, 0.70s total GPU, 0.74s total wall, 568x 
Pass: Batch: 1.245184ms GPU, 0.71s total GPU, 0.71s total wall, 568x
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 1.237293ms GPU, 1.252539ms CPU, 0.66s total GPU, 0.70s total wall, 530x 
Pass: Batch: 1.254041ms GPU, 0.66s total GPU, 0.66s total wall, 530x
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.265903ms GPU, 0.281154ms CPU, 0.08s total GPU, 0.11s total wall, 310x 
Pass: Batch: 0.289684ms GPU, 0.57s total GPU, 0.57s total wall, 1953x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 6.950467ms GPU, 6.965619ms CPU, 3.68s total GPU, 3.72s total wall, 530x 
Pass: Batch: 6.934876ms GPU, 3.68s total GPU, 3.68s total wall, 530x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 6.937494ms GPU, 6.952472ms CPU, 2.50s total GPU, 2.53s total wall, 360x 
Pass: Batch: 6.934724ms GPU, 2.50s total GPU, 2.50s total wall, 360x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 6.937774ms GPU, 6.952941ms CPU, 3.39s total GPU, 3.42s total wall, 488x 
Pass: Batch: 6.934772ms GPU, 3.38s total GPU, 3.38s total wall, 488x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 6.937350ms GPU, 6.953042ms CPU, 2.36s total GPU, 2.38s total wall, 340x 
Pass: Batch: 6.934895ms GPU, 2.36s total GPU, 2.36s total wall, 340x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 5.453515ms GPU, 5.470258ms CPU, 2.69s total GPU, 2.73s total wall, 494x 
Pass: Batch: 5.450055ms GPU, 2.69s total GPU, 2.69s total wall, 494x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 5.453265ms GPU, 5.469642ms CPU, 1.69s total GPU, 1.71s total wall, 310x 
Pass: Batch: 5.450022ms GPU, 1.69s total GPU, 1.69s total wall, 310x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 5.453197ms GPU, 5.470388ms CPU, 2.08s total GPU, 2.11s total wall, 382x 
Pass: Batch: 5.449913ms GPU, 2.08s total GPU, 2.08s total wall, 382x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 5.453001ms GPU, 5.469444ms CPU, 2.03s total GPU, 2.06s total wall, 372x 
Pass: Batch: 5.449549ms GPU, 2.03s total GPU, 2.03s total wall, 372x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 4.401407ms GPU, 4.418348ms CPU, 1.64s total GPU, 1.67s total wall, 372x 
Pass: Batch: 4.426937ms GPU, 1.65s total GPU, 1.65s total wall, 372x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 4.421415ms GPU, 4.437816ms CPU, 1.87s total GPU, 1.90s total wall, 422x 
Pass: Batch: 4.440018ms GPU, 1.87s total GPU, 1.87s total wall, 422x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 4.435535ms GPU, 4.452383ms CPU, 1.41s total GPU, 1.44s total wall, 318x 
Pass: Batch: 4.445223ms GPU, 1.41s total GPU, 1.41s total wall, 318x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 4.444125ms GPU, 4.460522ms CPU, 1.70s total GPU, 1.73s total wall, 382x 
Pass: Batch: 4.453309ms GPU, 1.70s total GPU, 1.70s total wall, 382x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.655422ms GPU, 1.670429ms CPU, 0.28s total GPU, 0.29s total wall, 170x 
Pass: Batch: 1.651783ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654930ms GPU, 1.670344ms CPU, 0.05s total GPU, 0.05s total wall, 28x 
Pass: Batch: 1.651764ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654681ms GPU, 1.669935ms CPU, 0.67s total GPU, 0.70s total wall, 402x 
Pass: Batch: 1.651671ms GPU, 0.66s total GPU, 0.66s total wall, 402x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654784ms GPU, 1.671244ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.651631ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.229457ms GPU, 2.244438ms CPU, 0.68s total GPU, 0.70s total wall, 304x 
Pass: Batch: 2.225300ms GPU, 0.68s total GPU, 0.68s total wall, 304x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228109ms GPU, 2.242877ms CPU, 0.70s total GPU, 0.72s total wall, 312x 
Pass: Batch: 2.225326ms GPU, 0.69s total GPU, 0.69s total wall, 312x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228137ms GPU, 2.243387ms CPU, 0.92s total GPU, 0.95s total wall, 414x 
Pass: Batch: 2.225226ms GPU, 0.92s total GPU, 0.92s total wall, 414x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.227921ms GPU, 2.242774ms CPU, 0.74s total GPU, 0.77s total wall, 334x 
Pass: Batch: 2.225256ms GPU, 0.74s total GPU, 0.74s total wall, 334x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.839682ms GPU, 15.854772ms CPU, 4.85s total GPU, 4.87s total wall, 306x 
Pass: Batch: 15.837906ms GPU, 4.85s total GPU, 4.85s total wall, 306x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.759422ms GPU, 15.774487ms CPU, 6.27s total GPU, 6.30s total wall, 398x 
Pass: Batch: 15.756399ms GPU, 6.27s total GPU, 6.27s total wall, 398x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.758418ms GPU, 15.773423ms CPU, 7.22s total GPU, 7.25s total wall, 458x 
Pass: Batch: 15.755680ms GPU, 7.22s total GPU, 7.22s total wall, 458x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.758267ms GPU, 15.773262ms CPU, 4.92s total GPU, 4.94s total wall, 312x 
Pass: Batch: 15.755103ms GPU, 4.92s total GPU, 4.92s total wall, 312x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.093666ms GPU, 1.109877ms CPU, 0.33s total GPU, 0.36s total wall, 306x 
Pass: Batch: 1.102086ms GPU, 0.52s total GPU, 0.52s total wall, 476x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 2.366101ms GPU, 2.382187ms CPU, 1.37s total GPU, 1.41s total wall, 578x 
Pass: Batch: 2.371405ms GPU, 1.37s total GPU, 1.37s total wall, 578x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 4.073967ms GPU, 4.090389ms CPU, 2.45s total GPU, 2.50s total wall, 602x 
Pass: Batch: 4.079623ms GPU, 2.46s total GPU, 2.46s total wall, 602x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 4.589737ms GPU, 4.606004ms CPU, 1.56s total GPU, 1.59s total wall, 340x 
Pass: Batch: 4.605838ms GPU, 1.57s total GPU, 1.57s total wall, 340x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.160404ms GPU, 1.176798ms CPU, 0.39s total GPU, 0.42s total wall, 338x 
Pass: Batch: 1.161683ms GPU, 0.52s total GPU, 0.52s total wall, 449x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 2.312592ms GPU, 2.329007ms CPU, 1.76s total GPU, 1.81s total wall, 760x 
Pass: Batch: 2.302500ms GPU, 1.75s total GPU, 1.75s total wall, 760x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 4.151410ms GPU, 4.167838ms CPU, 2.70s total GPU, 2.74s total wall, 650x 
Pass: Batch: 4.155438ms GPU, 2.70s total GPU, 2.70s total wall, 650x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 4.560984ms GPU, 4.577354ms CPU, 2.49s total GPU, 2.53s total wall, 546x 
Pass: Batch: 4.563403ms GPU, 2.49s total GPU, 2.49s total wall, 546x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.309905ms GPU, 1.325060ms CPU, 0.41s total GPU, 0.43s total wall, 312x 
Pass: Batch: 1.307727ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 1.308374ms GPU, 1.323541ms CPU, 0.59s total GPU, 0.62s total wall, 454x 
Pass: Batch: 1.307901ms GPU, 0.59s total GPU, 0.59s total wall, 454x
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 1.308324ms GPU, 1.323659ms CPU, 0.60s total GPU, 0.63s total wall, 460x 
Pass: Batch: 1.307926ms GPU, 0.60s total GPU, 0.60s total wall, 460x
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 1.303199ms GPU, 1.318372ms CPU, 0.46s total GPU, 0.48s total wall, 350x 
Pass: Batch: 1.301082ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 1.463541ms GPU, 1.479211ms CPU, 0.75s total GPU, 0.78s total wall, 512x 
Pass: Batch: 1.507630ms GPU, 0.77s total GPU, 0.77s total wall, 512x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 1.472185ms GPU, 1.487573ms CPU, 0.69s total GPU, 0.73s total wall, 472x 
Pass: Batch: 1.516127ms GPU, 0.72s total GPU, 0.72s total wall, 472x
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 1.484630ms GPU, 1.499897ms CPU, 0.59s total GPU, 0.62s total wall, 398x 
Pass: Batch: 1.533072ms GPU, 0.61s total GPU, 0.61s total wall, 398x
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 1.535076ms GPU, 1.550605ms CPU, 0.71s total GPU, 0.74s total wall, 460x 
Pass: Batch: 1.572984ms GPU, 0.72s total GPU, 0.72s total wall, 460x
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 0.873473ms GPU, 0.889115ms CPU, 0.51s total GPU, 0.55s total wall, 586x 
Pass: Batch: 0.927690ms GPU, 0.54s total GPU, 0.54s total wall, 586x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 0.879821ms GPU, 0.895270ms CPU, 0.54s total GPU, 0.58s total wall, 610x 
Pass: Batch: 0.932384ms GPU, 0.57s total GPU, 0.57s total wall, 610x
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 0.888067ms GPU, 0.903637ms CPU, 0.50s total GPU, 0.54s total wall, 566x 
Pass: Batch: 0.941228ms GPU, 0.54s total GPU, 0.54s total wall, 570x
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 0.915342ms GPU, 0.930762ms CPU, 0.57s total GPU, 0.61s total wall, 624x 
Pass: Batch: 0.960028ms GPU, 0.60s total GPU, 0.60s total wall, 624x
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 17.273949ms GPU, 17.289339ms CPU, 6.22s total GPU, 6.24s total wall, 360x 
Pass: Batch: 17.272018ms GPU, 6.22s total GPU, 6.22s total wall, 360x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 17.274170ms GPU, 17.289505ms CPU, 5.22s total GPU, 5.24s total wall, 302x 
Pass: Batch: 17.271723ms GPU, 5.22s total GPU, 5.22s total wall, 302x
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 17.275011ms GPU, 17.290383ms CPU, 5.29s total GPU, 5.31s total wall, 306x 
Pass: Batch: 17.272999ms GPU, 5.29s total GPU, 5.29s total wall, 306x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.31e-12
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 17.275507ms GPU, 17.290922ms CPU, 6.12s total GPU, 6.14s total wall, 354x 
Pass: Batch: 17.273750ms GPU, 6.11s total GPU, 6.11s total wall, 354x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.20e-12
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.609796ms GPU, 1.625414ms CPU, 0.77s total GPU, 0.81s total wall, 480x 
Pass: Batch: 1.648706ms GPU, 0.79s total GPU, 0.79s total wall, 480x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.613634ms GPU, 1.629071ms CPU, 0.74s total GPU, 0.77s total wall, 456x 
Pass: Batch: 1.651788ms GPU, 0.75s total GPU, 0.75s total wall, 456x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.616994ms GPU, 1.632469ms CPU, 0.79s total GPU, 0.82s total wall, 488x 
Pass: Batch: 1.655340ms GPU, 0.81s total GPU, 0.81s total wall, 488x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.30e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.617527ms GPU, 1.632947ms CPU, 0.76s total GPU, 0.80s total wall, 472x 
Pass: Batch: 1.655927ms GPU, 0.78s total GPU, 0.78s total wall, 472x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.16e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.283443ms GPU, 0.298791ms CPU, 0.31s total GPU, 0.38s total wall, 1080x 
Pass: Batch: 0.312912ms GPU, 0.55s total GPU, 0.55s total wall, 1762x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 1.643732ms GPU, 1.659113ms CPU, 0.68s total GPU, 0.71s total wall, 416x 
Pass: Batch: 1.670587ms GPU, 0.69s total GPU, 0.69s total wall, 416x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 2.321625ms GPU, 2.337008ms CPU, 0.95s total GPU, 0.98s total wall, 410x 
Pass: Batch: 2.351931ms GPU, 0.96s total GPU, 0.96s total wall, 410x
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 2.322735ms GPU, 2.338010ms CPU, 0.92s total GPU, 0.94s total wall, 394x 
Pass: Batch: 2.353194ms GPU, 0.93s total GPU, 0.93s total wall, 394x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.207031ms GPU, 0.222568ms CPU, 0.06s total GPU, 0.08s total wall, 304x 
Pass: Batch: 0.251433ms GPU, 0.62s total GPU, 0.62s total wall, 2453x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.218902ms GPU, 0.234268ms CPU, 0.07s total GPU, 0.10s total wall, 340x 
Pass: Batch: 0.271313ms GPU, 0.63s total GPU, 0.63s total wall, 2323x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.211498ms GPU, 0.226817ms CPU, 0.08s total GPU, 0.10s total wall, 362x 
Pass: Batch: 0.252434ms GPU, 0.59s total GPU, 0.59s total wall, 2355x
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
|             Uniform |    Native_FP64_Horner | 503316480 |     10x | 725.301 us | 0.21% | 710.656 us | 0.00% | 708.242G |    740x | 707.483 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |     48x | 725.724 us | 0.27% | 710.869 us | 0.11% | 708.030G |    739x | 707.553 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |     10x | 725.065 us | 0.15% | 710.656 us | 0.00% | 708.242G |    740x | 707.581 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |     10x | 725.254 us | 0.20% | 710.656 us | 0.00% | 708.242G |    739x | 707.598 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    384x | 769.064 us | 0.20% | 755.092 us | 0.13% | 666.563G |    696x | 752.219 us |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |     10x | 770.085 us | 0.17% | 755.712 us | 0.00% | 666.016G |    693x | 752.321 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |     10x | 770.103 us | 0.16% | 755.712 us | 0.00% | 666.016G |    696x | 752.297 us |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |    308x | 774.556 us | 9.22% | 755.087 us | 0.13% | 666.568G |    696x | 752.284 us |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    632x | 700.460 us | 1.06% | 686.770 us | 1.08% | 732.875G |    741x | 702.443 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    568x | 705.141 us | 1.07% | 691.258 us | 0.97% | 728.117G |    738x | 703.749 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    534x | 708.193 us | 0.89% | 694.291 us | 0.92% | 724.936G |    738x | 705.868 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    504x | 710.399 us | 1.26% | 696.560 us | 0.97% | 722.575G |    730x | 709.246 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |     10x | 429.400 us | 0.31% | 415.744 us | 0.00% |   1.211T |   1253x | 412.255 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    314x | 420.158 us | 0.56% | 406.345 us | 0.54% |   1.239T |   1272x | 412.008 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    320x | 420.648 us | 0.60% | 406.912 us | 0.54% |   1.237T |   1263x | 412.367 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    382x | 420.639 us | 0.47% | 407.037 us | 0.40% |   1.237T |   1264x | 413.220 us |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    420x | 914.696 us | 0.65% | 901.100 us | 0.65% | 558.558G |    574x | 907.924 us |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    414x | 909.698 us | 1.15% | 895.975 us | 1.18% | 561.753G |    571x | 907.863 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    522x | 911.020 us | 1.13% | 897.349 us | 1.14% | 560.893G |    574x | 907.628 us |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    410x | 909.552 us | 1.11% | 895.760 us | 1.07% | 561.888G |    574x | 907.548 us |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |    258x | 469.502 us | 0.70% | 455.829 us | 0.58% |   1.104T |   1158x | 452.706 us |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |     10x | 470.058 us | 0.19% | 456.704 us | 0.00% |   1.102T |   1132x | 452.722 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |     10x | 472.018 us | 0.23% | 456.704 us | 0.00% |   1.102T |   1158x | 452.747 us |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |     10x | 470.562 us | 0.20% | 456.704 us | 0.00% |   1.102T |   1155x | 452.745 us |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |    470x | 280.387 us | 0.66% | 266.637 us | 0.61% |   1.888T |   1935x | 271.082 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |    434x | 281.303 us | 0.56% | 267.477 us | 0.48% |   1.882T |   1932x | 271.680 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |    306x | 282.492 us | 0.71% | 268.007 us | 0.50% |   1.878T |   1937x | 271.721 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    342x | 281.267 us | 2.95% | 267.210 us | 0.73% |   1.884T |   1935x | 271.435 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    386x | 845.310 us | 0.61% | 831.737 us | 0.60% | 605.139G |    617x | 839.957 us |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    426x | 842.261 us | 0.79% | 828.594 us | 0.78% | 607.435G |    618x | 840.059 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    442x | 842.587 us | 0.89% | 829.021 us | 0.89% | 607.121G |    619x | 840.203 us |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    706x | 845.086 us | 0.82% | 831.558 us | 0.82% | 605.269G |    706x | 840.407 us |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    318x |   2.166 ms | 0.62% |   2.153 ms | 0.62% | 233.823G |    318x |   2.161 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    404x |   2.164 ms | 0.80% |   2.150 ms | 0.80% | 234.088G |    404x |   2.163 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    414x |   2.172 ms | 0.75% |   2.158 ms | 0.76% | 233.266G |    414x |   2.169 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    436x |   2.179 ms | 0.78% |   2.165 ms | 0.79% | 232.426G |    436x |   2.179 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    378x | 200.465 us | 0.76% | 186.748 us | 0.59% |   2.695T |   2759x | 184.673 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    346x | 361.478 us | 2.37% | 347.977 us | 2.45% |   1.446T |   1579x | 345.065 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    360x | 695.411 us | 1.52% | 681.793 us | 1.53% | 738.225G |    747x | 679.994 us |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    570x | 927.730 us | 0.55% | 914.137 us | 0.55% | 550.592G |    570x | 918.979 us |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |    324x | 160.709 us | 0.95% | 147.328 us | 0.87% |   3.416T |   3534x | 143.986 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    326x | 323.517 us | 2.44% | 309.926 us | 2.55% |   1.624T |   1766x | 306.801 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    372x | 675.244 us | 1.36% | 661.673 us | 1.38% | 760.672G |    791x | 660.754 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    344x | 922.958 us | 0.63% | 909.389 us | 0.64% | 553.466G |    566x | 916.703 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |     22x | 146.887 us | 0.64% | 133.121 us | 0.01% |   3.781T |   3898x | 130.117 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    322x | 317.344 us | 3.36% | 303.600 us | 3.44% |   1.658T |   4728x | 299.681 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    474x | 612.176 us | 2.40% | 598.590 us | 2.45% | 840.836G |    890x | 600.760 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    626x | 806.815 us | 0.80% | 793.161 us | 0.74% | 634.570G |    649x | 798.291 us |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |        TC_FP64_32lane | 503316480 |    582x | 412.489 us | 0.97% | 398.757 us | 0.93% |   1.262T |   1292x | 408.348 us |       1.06e-15 |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA GeForce RTX 5090

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |    Native_FP64_ZStream | 452984832 |    322x | 604.086 us | 1.73% | 589.641 us | 0.19% | 768.238G | 460.629 GB/s | 25.70% |    892x | 587.595 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    356x | 604.675 us | 0.29% | 589.501 us | 0.25% | 768.421G | 460.738 GB/s | 25.71% |    892x | 587.572 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    364x | 604.783 us | 0.26% | 589.447 us | 0.24% | 768.492G | 460.781 GB/s | 25.71% |    889x | 587.540 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    382x | 604.659 us | 0.52% | 589.373 us | 0.26% | 768.587G | 460.838 GB/s | 25.71% |    889x | 587.566 us |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    590x | 918.162 us | 1.87% | 902.863 us | 1.90% | 501.721G | 300.827 GB/s | 16.79% |    590x | 939.862 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    598x | 919.506 us | 1.88% | 904.267 us | 1.91% | 500.941G | 300.360 GB/s | 16.76% |    598x | 941.112 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    530x | 915.617 us | 1.99% | 900.289 us | 1.81% | 503.155G | 301.687 GB/s | 16.83% |    555x | 940.036 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    576x | 914.748 us | 1.86% | 899.587 us | 1.88% | 503.548G | 301.923 GB/s | 16.85% |    576x | 934.672 us |       0.00e+00 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    452x | 623.700 us | 0.38% | 608.314 us | 0.37% | 744.656G | 446.489 GB/s | 24.91% |    844x | 620.465 us |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    328x | 622.700 us | 0.30% | 607.475 us | 0.27% | 745.685G | 447.106 GB/s | 24.95% |    849x | 620.140 us |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    338x | 622.591 us | 0.31% | 607.550 us | 0.28% | 745.593G | 447.051 GB/s | 24.95% |    852x | 619.317 us |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    332x | 623.142 us | 0.28% | 607.713 us | 0.25% | 745.392G | 446.931 GB/s | 24.94% |    848x | 619.420 us |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    640x | 808.467 us | 3.21% | 793.181 us | 3.28% | 571.099G | 342.426 GB/s | 19.11% |    640x | 837.872 us |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    654x | 808.576 us | 3.25% | 793.246 us | 3.31% | 571.052G | 342.398 GB/s | 19.11% |    654x | 838.614 us |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    662x | 808.645 us | 3.31% | 793.494 us | 3.38% | 570.874G | 342.291 GB/s | 19.10% |    662x | 838.266 us |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    652x | 808.583 us | 3.24% | 793.084 us | 3.31% | 571.169G | 342.468 GB/s | 19.11% |    652x | 838.161 us |       1.10e-15 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    336x | 271.716 us | 0.85% | 256.150 us | 0.80% |   1.768T |   1.060 TB/s | 59.17% |   2221x | 260.800 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    574x |   1.242 ms | 1.36% |   1.227 ms | 1.38% | 369.237G | 221.391 GB/s | 12.35% |    574x |   1.249 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    478x |   1.340 ms | 1.64% |   1.325 ms | 1.65% | 342.002G | 205.062 GB/s | 11.44% |    478x |   1.358 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |    498x |   1.342 ms | 1.65% |   1.326 ms | 1.67% | 341.541G | 204.785 GB/s | 11.43% |    498x |   1.358 ms |       0.00e+00 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    344x | 278.537 us | 0.77% | 262.948 us | 0.73% |   1.723T |   1.033 TB/s | 57.64% |   2264x | 247.610 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    360x |   1.246 ms | 1.03% |   1.230 ms | 1.03% | 368.198G | 220.768 GB/s | 12.32% |    423x |   1.237 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |    568x |   1.248 ms | 1.08% |   1.233 ms | 1.09% | 367.527G | 220.366 GB/s | 12.30% |    568x |   1.245 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    530x |   1.253 ms | 1.26% |   1.237 ms | 1.29% | 366.110G | 219.516 GB/s | 12.25% |    530x |   1.254 ms |       0.00e+00 |    PASS |
|              Smooth |        TC_FP64_ZStream | 452984832 |    310x | 281.154 us | 0.60% | 265.903 us | 0.42% |   1.704T |   1.021 TB/s | 57.00% |   1953x | 289.684 us |       9.09e-16 |    PASS |

## bench_nbody

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|-------------|---------|
|             Uniform |    Native_FP64_Tiled |    268435456 |    530x |  6.966 ms | 0.25% |  6.950 ms | 0.25% |  38.621G |    530x |  6.935 ms |       9.51e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    360x |  6.952 ms | 0.07% |  6.937 ms | 0.01% |  38.693G |    360x |  6.935 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    488x |  6.953 ms | 0.02% |  6.938 ms | 0.01% |  38.692G |    488x |  6.935 ms |       9.81e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    340x |  6.953 ms | 0.20% |  6.937 ms | 0.01% |  38.694G |    340x |  6.935 ms |       8.28e+01 |    0.00e+00 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    494x |  5.470 ms | 0.03% |  5.454 ms | 0.02% |  49.222G |    494x |  5.450 ms |       7.14e+00 |    3.31e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    310x |  5.470 ms | 0.03% |  5.453 ms | 0.02% |  49.225G |    310x |  5.450 ms |       1.63e+01 |    1.46e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    382x |  5.470 ms | 0.13% |  5.453 ms | 0.02% |  49.225G |    382x |  5.450 ms |       6.16e+00 |    1.50e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    372x |  5.469 ms | 0.03% |  5.453 ms | 0.02% |  49.227G |    372x |  5.450 ms |       5.86e+00 |    9.68e-12 |    PASS |
|             Uniform |         uFP64_SplitK |    268435456 |    372x |  4.418 ms | 0.48% |  4.401 ms | 0.48% |  60.989G |    372x |  4.427 ms |       7.14e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    422x |  4.438 ms | 0.09% |  4.421 ms | 0.09% |  60.713G |    422x |  4.440 ms |       1.36e+01 |    1.80e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    318x |  4.452 ms | 0.08% |  4.436 ms | 0.08% |  60.519G |    318x |  4.445 ms |       6.53e+00 |    1.61e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    382x |  4.461 ms | 0.08% |  4.444 ms | 0.07% |  60.402G |    382x |  4.453 ms |       6.15e+00 |    9.83e-12 |    PASS |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    170x |  1.670 ms | 0.17% |  1.655 ms | 0.14% | 162.155G |    317x |  1.652 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |     28x |  1.670 ms | 0.07% |  1.655 ms | 0.03% | 162.203G |    317x |  1.652 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |    402x |  1.670 ms | 0.07% |  1.655 ms | 0.03% | 162.228G |    402x |  1.652 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |     10x |  1.671 ms | 0.10% |  1.655 ms | 0.00% | 162.218G |    317x |  1.652 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    304x |  2.244 ms | 0.24% |  2.229 ms | 0.23% | 120.404G |    304x |  2.225 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    312x |  2.243 ms | 0.06% |  2.228 ms | 0.03% | 120.477G |    312x |  2.225 ms |       3.43e+03 |    9.80e-11 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    414x |  2.243 ms | 0.27% |  2.228 ms | 0.03% | 120.475G |    414x |  2.225 ms |       2.06e+03 |    8.78e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    334x |  2.243 ms | 0.06% |  2.228 ms | 0.03% | 120.487G |    334x |  2.225 ms |       2.43e+03 |    2.21e-10 |    FAIL |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    306x | 15.855 ms | 0.01% | 15.840 ms | 0.01% |  16.947G |    306x | 15.838 ms |       1.59e+01 |    1.09e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    398x | 15.774 ms | 0.02% | 15.759 ms | 0.01% |  17.033G |    398x | 15.756 ms |       2.17e+01 |    1.67e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    458x | 15.773 ms | 0.01% | 15.758 ms | 0.01% |  17.034G |    458x | 15.756 ms |       1.61e+01 |    1.98e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    312x | 15.773 ms | 0.01% | 15.758 ms | 0.01% |  17.035G |    312x | 15.755 ms |       1.92e+01 |    1.68e-11 |    PASS |
|             Uniform |      BFP64_Cubic_58b |    268435456 |    306x |  1.110 ms | 0.36% |  1.094 ms | 0.36% | 245.446G |    476x |  1.102 ms |       8.58e+00 |    4.10e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    578x |  2.382 ms | 2.32% |  2.366 ms | 2.34% | 113.451G |    578x |  2.371 ms |       8.73e+00 |    1.82e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    602x |  4.090 ms | 1.12% |  4.074 ms | 1.12% |  65.890G |    602x |  4.080 ms |       8.39e+00 |    4.35e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    340x |  4.606 ms | 0.31% |  4.590 ms | 0.31% |  58.486G |    340x |  4.606 ms |       8.54e+00 |    1.16e-11 |    PASS |
|             Uniform |       BFP64_DualPipe |    268435456 |    338x |  1.177 ms | 0.30% |  1.160 ms | 0.26% | 231.329G |    449x |  1.162 ms |       8.87e+00 |    1.59e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    760x |  2.329 ms | 2.02% |  2.313 ms | 2.03% | 116.076G |    760x |  2.303 ms |       9.03e+00 |    2.19e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    650x |  4.168 ms | 1.51% |  4.151 ms | 1.52% |  64.661G |    650x |  4.155 ms |       7.70e+00 |    3.43e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    546x |  4.577 ms | 0.14% |  4.561 ms | 0.14% |  58.855G |    546x |  4.563 ms |       7.16e+00 |    1.44e-11 |    PASS |

## bench_fir64

### [0] NVIDIA GeForce RTX 5090

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |          Native_FP64 | 1073741824 |    312x |   1.325 ms | 0.16% |   1.310 ms | 0.14% | 819.710G | 204.928 GB/s | 11.43% |    401x |   1.308 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    454x |   1.324 ms | 0.28% |   1.308 ms | 0.26% | 820.669G | 205.168 GB/s | 11.45% |    454x |   1.308 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    460x |   1.324 ms | 0.27% |   1.308 ms | 0.25% | 820.700G | 205.175 GB/s | 11.45% |    460x |   1.308 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    350x |   1.318 ms | 0.12% |   1.303 ms | 0.07% | 823.928G | 205.982 GB/s | 11.49% |    403x |   1.301 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |                uFP64 | 1073741824 |    512x |   1.479 ms | 2.61% |   1.464 ms | 2.63% | 733.660G | 183.415 GB/s | 10.23% |    512x |   1.508 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    472x |   1.488 ms | 2.71% |   1.472 ms | 2.74% | 729.353G | 182.338 GB/s | 10.17% |    472x |   1.516 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    398x |   1.500 ms | 2.67% |   1.485 ms | 2.71% | 723.239G | 180.810 GB/s | 10.09% |    398x |   1.533 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    460x |   1.551 ms | 2.21% |   1.535 ms | 2.23% | 699.471G | 174.868 GB/s |  9.76% |    460x |   1.573 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    586x | 889.115 us | 4.55% | 873.473 us | 4.63% |   1.229T | 307.320 GB/s | 17.15% |    586x | 927.690 us |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    610x | 895.270 us | 4.46% | 879.821 us | 4.53% |   1.220T | 305.103 GB/s | 17.02% |    610x | 932.384 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    566x | 903.637 us | 4.52% | 888.067 us | 4.58% |   1.209T | 302.270 GB/s | 16.87% |    570x | 941.228 us |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    624x | 930.762 us | 4.14% | 915.342 us | 4.20% |   1.173T | 293.263 GB/s | 16.36% |    624x | 960.028 us |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    360x |  17.289 ms | 0.01% |  17.274 ms | 0.01% |  62.160G |  15.540 GB/s |  0.87% |    360x |  17.272 ms |       8.88e-16 |    4.06e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    302x |  17.290 ms | 0.01% |  17.274 ms | 0.01% |  62.159G |  15.540 GB/s |  0.87% |    302x |  17.272 ms |       6.69e-14 |    4.06e-11 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    480x |   1.625 ms | 2.18% |   1.610 ms | 2.20% | 667.005G | 166.752 GB/s |  9.30% |    480x |   1.649 ms |       8.88e-16 |    4.05e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |    456x |   1.629 ms | 2.21% |   1.614 ms | 2.22% | 665.418G | 166.355 GB/s |  9.28% |    456x |   1.652 ms |       6.68e-14 |    4.05e-11 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |   1080x | 298.791 us | 2.18% | 283.443 us | 2.25% |   3.788T | 947.054 GB/s | 52.85% |   1762x | 312.912 us |       1.11e-15 |    2.69e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    416x |   1.659 ms | 1.78% |   1.644 ms | 1.80% | 653.234G | 163.309 GB/s |  9.11% |    416x |   1.671 ms |       1.11e-15 |    2.69e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    410x |   2.337 ms | 1.64% |   2.322 ms | 1.65% | 462.496G | 115.624 GB/s |  6.45% |    410x |   2.352 ms |       5.55e-16 |    1.41e-13 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    304x | 222.568 us | 0.90% | 207.031 us | 0.64% |   5.186T |   1.297 TB/s | 72.35% |   2453x | 251.433 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    340x | 234.268 us | 0.67% | 218.902 us | 0.54% |   4.905T |   1.226 TB/s | 68.43% |   2323x | 271.313 us |       8.88e-16 |    6.40e-11 |    PASS |
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    362x | 226.817 us | 0.73% | 211.498 us | 0.57% |   5.077T |   1.269 TB/s | 70.82% |   2355x | 252.434 us |       8.88e-16 |    4.52e-10 |    PASS |
