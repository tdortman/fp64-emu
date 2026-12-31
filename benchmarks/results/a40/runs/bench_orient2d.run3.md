# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45221 MiB Free / 45490 MiB Total
* Global Memory Bus Peak: 696 GB/sec (384-bit DDR @7251MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 6144 KiB
* Maximum Active Blocks: 16/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.264381ms GPU, 1.288278ms CPU, 0.64s total GPU, 0.66s total wall, 506x 
Pass: Batch: 1.297234ms GPU, 0.66s total GPU, 0.66s total wall, 506x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.271909ms GPU, 1.295926ms CPU, 0.57s total GPU, 0.59s total wall, 448x 
Pass: Batch: 1.295936ms GPU, 0.58s total GPU, 0.58s total wall, 448x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.263113ms GPU, 1.287121ms CPU, 0.60s total GPU, 0.61s total wall, 472x 
Pass: Batch: 1.282826ms GPU, 1.50s total GPU, 1.50s total wall, 1173x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 2.313064ms GPU, 2.337388ms CPU, 0.86s total GPU, 0.87s total wall, 370x 
Pass: Batch: 2.309845ms GPU, 0.85s total GPU, 0.85s total wall, 370x
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 2.312907ms GPU, 2.337140ms CPU, 0.80s total GPU, 0.82s total wall, 348x 
Pass: Batch: 2.309617ms GPU, 0.80s total GPU, 0.80s total wall, 348x
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 2.312195ms GPU, 2.336518ms CPU, 0.78s total GPU, 0.80s total wall, 338x 
Pass: Batch: 2.309238ms GPU, 0.78s total GPU, 0.78s total wall, 338x
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.897421ms GPU, 1.921263ms CPU, 0.87s total GPU, 0.89s total wall, 458x 
Pass: Batch: 1.887936ms GPU, 0.86s total GPU, 0.86s total wall, 458x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.890117ms GPU, 1.914019ms CPU, 0.66s total GPU, 0.68s total wall, 350x 
Pass: Batch: 1.888692ms GPU, 0.66s total GPU, 0.66s total wall, 350x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.891178ms GPU, 1.915176ms CPU, 0.71s total GPU, 0.73s total wall, 376x 
Pass: Batch: 1.888670ms GPU, 0.71s total GPU, 0.71s total wall, 376x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 1.915079ms GPU, 1.939057ms CPU, 0.65s total GPU, 0.67s total wall, 340x 
Pass: Batch: 1.912073ms GPU, 0.65s total GPU, 0.65s total wall, 340x
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 1.914737ms GPU, 1.938611ms CPU, 0.59s total GPU, 0.60s total wall, 308x 
Pass: Batch: 1.912064ms GPU, 0.59s total GPU, 0.59s total wall, 308x
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 1.914802ms GPU, 1.938691ms CPU, 0.57s total GPU, 0.59s total wall, 300x 
Pass: Batch: 1.912088ms GPU, 0.57s total GPU, 0.57s total wall, 300x
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 2.004098ms GPU, 2.028065ms CPU, 1.62s total GPU, 1.65s total wall, 810x 
Pass: Batch: 2.052699ms GPU, 1.66s total GPU, 1.66s total wall, 810x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 2.002852ms GPU, 2.026841ms CPU, 0.85s total GPU, 0.87s total wall, 424x 
Pass: Batch: 2.050268ms GPU, 0.87s total GPU, 0.87s total wall, 424x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 2.012712ms GPU, 2.036871ms CPU, 1.23s total GPU, 1.26s total wall, 612x 
Pass: Batch: 2.071055ms GPU, 1.27s total GPU, 1.27s total wall, 612x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 2.408445ms GPU, 2.433407ms CPU, 0.92s total GPU, 0.94s total wall, 382x 
Pass: Batch: 2.405148ms GPU, 0.92s total GPU, 0.92s total wall, 382x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 2.406082ms GPU, 2.431171ms CPU, 0.85s total GPU, 0.87s total wall, 354x 
Pass: Batch: 2.403664ms GPU, 0.85s total GPU, 0.85s total wall, 354x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 2.402889ms GPU, 2.427942ms CPU, 0.90s total GPU, 0.92s total wall, 376x 
Pass: Batch: 2.400161ms GPU, 0.90s total GPU, 0.90s total wall, 376x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.539894ms GPU, 0.564063ms CPU, 0.19s total GPU, 0.20s total wall, 346x 
Pass: Batch: 0.543893ms GPU, 0.53s total GPU, 0.53s total wall, 966x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.542739ms GPU, 0.567033ms CPU, 0.29s total GPU, 0.31s total wall, 540x 
Pass: Batch: 0.543212ms GPU, 0.52s total GPU, 0.52s total wall, 958x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.529666ms GPU, 0.553716ms CPU, 0.17s total GPU, 0.19s total wall, 326x 
Pass: Batch: 0.524126ms GPU, 0.52s total GPU, 0.52s total wall, 992x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 1.261669ms GPU, 1.286093ms CPU, 0.44s total GPU, 0.45s total wall, 346x 
Pass: Batch: 1.260188ms GPU, 0.53s total GPU, 0.53s total wall, 417x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 1.260884ms GPU, 1.285138ms CPU, 0.53s total GPU, 0.55s total wall, 418x 
Pass: Batch: 1.260020ms GPU, 0.53s total GPU, 0.53s total wall, 418x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 1.259843ms GPU, 1.283956ms CPU, 0.51s total GPU, 0.53s total wall, 406x 
Pass: Batch: 1.258408ms GPU, 0.53s total GPU, 0.53s total wall, 418x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.100615ms GPU, 0.124456ms CPU, 0.03s total GPU, 0.04s total wall, 300x 
Pass: Batch: 0.092520ms GPU, 1.47s total GPU, 1.47s total wall, 15894x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.100665ms GPU, 0.124206ms CPU, 0.03s total GPU, 0.05s total wall, 324x 
Pass: Batch: 0.092604ms GPU, 1.47s total GPU, 1.47s total wall, 15894x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.100664ms GPU, 0.124381ms CPU, 0.03s total GPU, 0.04s total wall, 312x 
Pass: Batch: 0.092621ms GPU, 1.47s total GPU, 1.47s total wall, 15894x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.541055ms GPU, 0.565023ms CPU, 0.21s total GPU, 0.22s total wall, 382x 
Pass: Batch: 0.549416ms GPU, 0.53s total GPU, 0.53s total wall, 967x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.550427ms GPU, 0.574556ms CPU, 0.25s total GPU, 0.27s total wall, 460x 
Pass: Batch: 0.546379ms GPU, 0.52s total GPU, 0.52s total wall, 953x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.555208ms GPU, 0.579159ms CPU, 0.19s total GPU, 0.20s total wall, 338x 
Pass: Batch: 0.549527ms GPU, 0.53s total GPU, 0.53s total wall, 958x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 1.348232ms GPU, 1.372245ms CPU, 0.50s total GPU, 0.52s total wall, 370x 
Pass: Batch: 1.346671ms GPU, 0.52s total GPU, 0.52s total wall, 388x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 1.348014ms GPU, 1.372095ms CPU, 0.54s total GPU, 0.56s total wall, 402x 
Pass: Batch: 1.346904ms GPU, 0.54s total GPU, 0.54s total wall, 402x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 1.345366ms GPU, 1.369313ms CPU, 0.50s total GPU, 0.52s total wall, 372x 
Pass: Batch: 1.344554ms GPU, 0.52s total GPU, 0.52s total wall, 389x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 2.050023ms GPU, 2.074052ms CPU, 0.93s total GPU, 0.95s total wall, 456x 
Pass: Batch: 2.037533ms GPU, 0.93s total GPU, 0.93s total wall, 456x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 2.043746ms GPU, 2.067804ms CPU, 0.65s total GPU, 0.66s total wall, 318x 
Pass: Batch: 2.034411ms GPU, 0.65s total GPU, 0.65s total wall, 318x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 2.054359ms GPU, 2.078415ms CPU, 0.84s total GPU, 0.86s total wall, 410x 
Pass: Batch: 2.030455ms GPU, 0.83s total GPU, 0.83s total wall, 410x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 2.273158ms GPU, 2.297536ms CPU, 1.43s total GPU, 1.46s total wall, 628x 
Pass: Batch: 2.285410ms GPU, 1.44s total GPU, 1.44s total wall, 628x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 2.262848ms GPU, 2.287313ms CPU, 0.69s total GPU, 0.70s total wall, 304x 
Pass: Batch: 2.282668ms GPU, 0.69s total GPU, 0.69s total wall, 304x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 2.226039ms GPU, 2.250269ms CPU, 1.13s total GPU, 1.15s total wall, 508x 
Pass: Batch: 2.228669ms GPU, 1.13s total GPU, 1.13s total wall, 508x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.431498ms GPU, 2.455502ms CPU, 0.79s total GPU, 0.80s total wall, 324x 
Pass: Batch: 2.346117ms GPU, 0.76s total GPU, 0.76s total wall, 324x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.420090ms GPU, 2.444162ms CPU, 0.77s total GPU, 0.79s total wall, 320x 
Pass: Batch: 2.345971ms GPU, 0.75s total GPU, 0.75s total wall, 320x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.421082ms GPU, 2.445192ms CPU, 0.73s total GPU, 0.74s total wall, 302x 
Pass: Batch: 2.347140ms GPU, 0.71s total GPU, 0.71s total wall, 302x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 4.538082ms GPU, 4.562141ms CPU, 2.10s total GPU, 2.12s total wall, 462x 
Pass: Batch: 4.537958ms GPU, 2.10s total GPU, 2.10s total wall, 462x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 4.537390ms GPU, 4.561418ms CPU, 1.71s total GPU, 1.72s total wall, 376x 
Pass: Batch: 4.537606ms GPU, 1.71s total GPU, 1.71s total wall, 376x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 4.538253ms GPU, 4.562216ms CPU, 2.06s total GPU, 2.08s total wall, 454x 
Pass: Batch: 4.537294ms GPU, 2.06s total GPU, 2.06s total wall, 454x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 2.137128ms GPU, 2.161149ms CPU, 1.60s total GPU, 1.63s total wall, 750x 
Pass: Batch: 2.098244ms GPU, 1.57s total GPU, 1.57s total wall, 750x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 2.134406ms GPU, 2.158358ms CPU, 1.66s total GPU, 1.69s total wall, 778x 
Pass: Batch: 2.076402ms GPU, 1.62s total GPU, 1.62s total wall, 778x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 2.123700ms GPU, 2.147693ms CPU, 0.77s total GPU, 0.78s total wall, 362x 
Pass: Batch: 2.063951ms GPU, 0.75s total GPU, 0.75s total wall, 362x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 2.318469ms GPU, 2.343373ms CPU, 0.84s total GPU, 0.86s total wall, 362x 
Pass: Batch: 2.327538ms GPU, 0.84s total GPU, 0.84s total wall, 362x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 2.305761ms GPU, 2.330858ms CPU, 1.58s total GPU, 1.61s total wall, 686x 
Pass: Batch: 2.318727ms GPU, 1.59s total GPU, 1.59s total wall, 686x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 2.282574ms GPU, 2.307514ms CPU, 0.99s total GPU, 1.01s total wall, 434x 
Pass: Batch: 2.293899ms GPU, 1.00s total GPU, 1.00s total wall, 434x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 3.170718ms GPU, 3.194688ms CPU, 1.55s total GPU, 1.58s total wall, 490x 
Pass: Batch: 3.166536ms GPU, 1.55s total GPU, 1.55s total wall, 490x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 2.472910ms GPU, 2.496856ms CPU, 1.37s total GPU, 1.40s total wall, 556x 
Pass: Batch: 2.471772ms GPU, 1.37s total GPU, 1.37s total wall, 556x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 6.628470ms GPU, 6.652514ms CPU, 3.63s total GPU, 3.66s total wall, 548x 
Pass: Batch: 6.631250ms GPU, 3.63s total GPU, 3.63s total wall, 548x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 3.932764ms GPU, 3.956722ms CPU, 1.31s total GPU, 1.33s total wall, 334x 
Pass: Batch: 3.781779ms GPU, 1.26s total GPU, 1.26s total wall, 334x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 3.934181ms GPU, 3.958275ms CPU, 1.19s total GPU, 1.20s total wall, 302x 
Pass: Batch: 3.785070ms GPU, 1.14s total GPU, 1.14s total wall, 302x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 4.145513ms GPU, 4.169469ms CPU, 1.35s total GPU, 1.36s total wall, 326x 
Pass: Batch: 4.003868ms GPU, 1.31s total GPU, 1.31s total wall, 326x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 3.777979ms GPU, 3.802216ms CPU, 2.18s total GPU, 2.20s total wall, 576x 
Pass: Batch: 3.781648ms GPU, 2.18s total GPU, 2.18s total wall, 576x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 3.783735ms GPU, 3.808019ms CPU, 1.70s total GPU, 1.72s total wall, 448x 
Pass: Batch: 3.781106ms GPU, 1.69s total GPU, 1.69s total wall, 448x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 3.977404ms GPU, 4.001605ms CPU, 1.21s total GPU, 1.22s total wall, 304x 
Pass: Batch: 3.974511ms GPU, 1.21s total GPU, 1.21s total wall, 304x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.320927ms GPU, 0.345012ms CPU, 0.15s total GPU, 0.17s total wall, 462x 
Pass: Batch: 0.324059ms GPU, 0.52s total GPU, 0.52s total wall, 1601x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.319989ms GPU, 0.344178ms CPU, 0.14s total GPU, 0.16s total wall, 452x 
Pass: Batch: 0.323925ms GPU, 0.53s total GPU, 0.53s total wall, 1626x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.313897ms GPU, 0.337863ms CPU, 0.13s total GPU, 0.14s total wall, 402x 
Pass: Batch: 0.313142ms GPU, 0.52s total GPU, 0.52s total wall, 1674x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.399340ms GPU, 1.423200ms CPU, 0.46s total GPU, 0.47s total wall, 328x 
Pass: Batch: 1.398380ms GPU, 0.52s total GPU, 0.52s total wall, 375x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.399401ms GPU, 1.423401ms CPU, 0.49s total GPU, 0.51s total wall, 350x 
Pass: Batch: 1.398317ms GPU, 0.52s total GPU, 0.52s total wall, 375x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.399467ms GPU, 1.423407ms CPU, 0.55s total GPU, 0.57s total wall, 396x 
Pass: Batch: 1.398463ms GPU, 0.55s total GPU, 0.55s total wall, 396x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 7.125030ms GPU, 7.148928ms CPU, 2.27s total GPU, 2.28s total wall, 318x 
Pass: Batch: 6.844265ms GPU, 2.18s total GPU, 2.18s total wall, 318x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 6.819387ms GPU, 6.843556ms CPU, 2.14s total GPU, 2.15s total wall, 314x 
Pass: Batch: 6.541608ms GPU, 2.05s total GPU, 2.05s total wall, 314x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 6.256097ms GPU, 6.280163ms CPU, 2.29s total GPU, 2.30s total wall, 366x 
Pass: Batch: 6.018507ms GPU, 2.20s total GPU, 2.20s total wall, 366x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 3.643793ms GPU, 3.667852ms CPU, 2.79s total GPU, 2.83s total wall, 766x 
Pass: Batch: 3.662991ms GPU, 2.81s total GPU, 2.81s total wall, 766x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 3.238789ms GPU, 3.263033ms CPU, 1.37s total GPU, 1.39s total wall, 424x 
Pass: Batch: 3.249063ms GPU, 1.38s total GPU, 1.38s total wall, 424x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 2.477939ms GPU, 2.502015ms CPU, 1.61s total GPU, 1.63s total wall, 648x 
Pass: Batch: 2.483595ms GPU, 1.61s total GPU, 1.61s total wall, 648x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 1.655638ms GPU, 1.679575ms CPU, 0.80s total GPU, 0.82s total wall, 482x 
Pass: Batch: 1.541156ms GPU, 0.74s total GPU, 0.74s total wall, 482x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 1.649626ms GPU, 1.673691ms CPU, 0.67s total GPU, 0.68s total wall, 404x 
Pass: Batch: 1.546853ms GPU, 0.62s total GPU, 0.62s total wall, 404x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 1.634660ms GPU, 1.658614ms CPU, 0.60s total GPU, 0.61s total wall, 366x 
Pass: Batch: 1.538529ms GPU, 0.56s total GPU, 0.56s total wall, 366x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 1.571906ms GPU, 1.596449ms CPU, 0.56s total GPU, 0.58s total wall, 358x 
Pass: Batch: 1.567753ms GPU, 0.56s total GPU, 0.56s total wall, 358x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 1.574686ms GPU, 1.599535ms CPU, 0.54s total GPU, 0.56s total wall, 344x 
Pass: Batch: 1.570209ms GPU, 0.54s total GPU, 0.54s total wall, 344x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 1.576478ms GPU, 1.601123ms CPU, 0.55s total GPU, 0.56s total wall, 346x 
Pass: Batch: 1.573193ms GPU, 0.54s total GPU, 0.54s total wall, 346x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 2.175803ms GPU, 2.199701ms CPU, 1.01s total GPU, 1.02s total wall, 462x 
Pass: Batch: 2.178806ms GPU, 1.01s total GPU, 1.01s total wall, 462x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 2.168703ms GPU, 2.192631ms CPU, 1.05s total GPU, 1.07s total wall, 484x 
Pass: Batch: 2.169037ms GPU, 1.05s total GPU, 1.05s total wall, 484x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 2.200003ms GPU, 2.224016ms CPU, 0.97s total GPU, 0.99s total wall, 440x 
Pass: Batch: 2.200494ms GPU, 0.97s total GPU, 0.97s total wall, 440x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 2.420055ms GPU, 2.444695ms CPU, 1.24s total GPU, 1.27s total wall, 514x 
Pass: Batch: 2.428376ms GPU, 1.25s total GPU, 1.25s total wall, 514x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 2.403922ms GPU, 2.428597ms CPU, 0.87s total GPU, 0.89s total wall, 362x 
Pass: Batch: 2.415783ms GPU, 0.87s total GPU, 0.87s total wall, 362x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 2.417075ms GPU, 2.441783ms CPU, 0.73s total GPU, 0.75s total wall, 304x 
Pass: Batch: 2.430936ms GPU, 0.74s total GPU, 0.74s total wall, 304x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 3.707983ms GPU, 3.731913ms CPU, 1.34s total GPU, 1.36s total wall, 362x 
Pass: Batch: 3.688977ms GPU, 1.34s total GPU, 1.34s total wall, 362x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 3.276873ms GPU, 3.300835ms CPU, 1.65s total GPU, 1.67s total wall, 504x 
Pass: Batch: 3.277194ms GPU, 1.65s total GPU, 1.65s total wall, 504x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 2.601985ms GPU, 2.625983ms CPU, 0.92s total GPU, 0.93s total wall, 352x 
Pass: Batch: 2.594490ms GPU, 0.91s total GPU, 0.91s total wall, 352x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 3.812533ms GPU, 3.836775ms CPU, 1.99s total GPU, 2.01s total wall, 522x 
Pass: Batch: 3.818843ms GPU, 1.99s total GPU, 1.99s total wall, 522x
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 3.397948ms GPU, 3.422399ms CPU, 1.24s total GPU, 1.26s total wall, 366x 
Pass: Batch: 3.404559ms GPU, 1.25s total GPU, 1.25s total wall, 366x
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 2.692942ms GPU, 2.717231ms CPU, 1.35s total GPU, 1.37s total wall, 500x 
Pass: Batch: 2.702651ms GPU, 1.35s total GPU, 1.35s total wall, 500x
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.822971ms GPU, 1.846895ms CPU, 0.94s total GPU, 0.96s total wall, 514x 
Pass: Batch: 1.751518ms GPU, 0.90s total GPU, 0.90s total wall, 514x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.814612ms GPU, 1.838597ms CPU, 0.76s total GPU, 0.77s total wall, 418x 
Pass: Batch: 1.750962ms GPU, 0.73s total GPU, 0.73s total wall, 418x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.813585ms GPU, 1.837644ms CPU, 0.62s total GPU, 0.63s total wall, 342x 
Pass: Batch: 1.749986ms GPU, 0.60s total GPU, 0.60s total wall, 342x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 4.562191ms GPU, 4.586143ms CPU, 1.84s total GPU, 1.86s total wall, 404x 
Pass: Batch: 4.561086ms GPU, 1.84s total GPU, 1.84s total wall, 404x
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 4.562082ms GPU, 4.586010ms CPU, 1.88s total GPU, 1.90s total wall, 412x 
Pass: Batch: 4.561058ms GPU, 1.88s total GPU, 1.88s total wall, 412x
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 4.561127ms GPU, 4.585071ms CPU, 1.71s total GPU, 1.73s total wall, 376x 
Pass: Batch: 4.561490ms GPU, 1.72s total GPU, 1.72s total wall, 376x
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.107611ms GPU, 0.134596ms CPU, 0.04s total GPU, 0.05s total wall, 340x 
Pass: Batch: 0.099327ms GPU, 1.46s total GPU, 1.46s total wall, 14685x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.099358ms GPU, 0.123072ms CPU, 0.03s total GPU, 0.04s total wall, 270x 
Pass: Batch: 0.092107ms GPU, 1.48s total GPU, 1.48s total wall, 16059x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.199606ms GPU, 0.226584ms CPU, 0.09s total GPU, 0.11s total wall, 432x 
Pass: Batch: 0.196736ms GPU, 0.51s total GPU, 0.51s total wall, 2569x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.735819ms GPU, 0.759658ms CPU, 0.26s total GPU, 0.28s total wall, 356x 
Pass: Batch: 0.733330ms GPU, 0.52s total GPU, 0.52s total wall, 715x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.249530ms GPU, 0.276588ms CPU, 0.08s total GPU, 0.09s total wall, 308x 
Pass: Batch: 0.249563ms GPU, 0.51s total GPU, 0.51s total wall, 2031x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 1.724404ms GPU, 1.748385ms CPU, 0.99s total GPU, 1.02s total wall, 576x 
Pass: Batch: 1.730574ms GPU, 1.00s total GPU, 1.00s total wall, 576x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.361544ms GPU, 0.388973ms CPU, 0.13s total GPU, 0.15s total wall, 356x 
Pass: Batch: 0.361172ms GPU, 0.52s total GPU, 0.52s total wall, 1451x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 2.296202ms GPU, 2.320409ms CPU, 1.00s total GPU, 1.02s total wall, 436x 
Pass: Batch: 2.297288ms GPU, 1.00s total GPU, 1.00s total wall, 436x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.704374ms GPU, 0.731776ms CPU, 0.27s total GPU, 0.29s total wall, 386x 
Pass: Batch: 0.712723ms GPU, 0.53s total GPU, 0.53s total wall, 737x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 3.201566ms GPU, 3.225805ms CPU, 1.33s total GPU, 1.35s total wall, 414x 
Pass: Batch: 3.200863ms GPU, 1.33s total GPU, 1.33s total wall, 414x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 1.331498ms GPU, 1.359002ms CPU, 0.44s total GPU, 0.46s total wall, 330x 
Pass: Batch: 1.349650ms GPU, 0.53s total GPU, 0.53s total wall, 390x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 3.463680ms GPU, 3.487961ms CPU, 1.24s total GPU, 1.26s total wall, 358x 
Pass: Batch: 3.465459ms GPU, 1.24s total GPU, 1.24s total wall, 358x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 2.439695ms GPU, 2.467385ms CPU, 1.69s total GPU, 1.73s total wall, 694x 
Pass: Batch: 2.460265ms GPU, 1.71s total GPU, 1.71s total wall, 694x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 2.451749ms GPU, 2.476680ms CPU, 0.95s total GPU, 0.97s total wall, 388x 
Pass: Batch: 2.448883ms GPU, 0.95s total GPU, 0.95s total wall, 388x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.108351ms GPU, 0.135777ms CPU, 0.03s total GPU, 0.05s total wall, 308x 
Pass: Batch: 0.099222ms GPU, 1.46s total GPU, 1.46s total wall, 14685x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.102343ms GPU, 0.125808ms CPU, 0.03s total GPU, 0.04s total wall, 304x 
Pass: Batch: 0.094183ms GPU, 1.48s total GPU, 1.48s total wall, 15732x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.132447ms GPU, 0.159146ms CPU, 0.04s total GPU, 0.06s total wall, 318x 
Pass: Batch: 0.130485ms GPU, 1.48s total GPU, 1.48s total wall, 11337x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.273683ms GPU, 0.297400ms CPU, 0.09s total GPU, 0.11s total wall, 332x 
Pass: Batch: 0.271333ms GPU, 0.51s total GPU, 0.51s total wall, 1882x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.190285ms GPU, 0.217278ms CPU, 0.07s total GPU, 0.08s total wall, 348x 
Pass: Batch: 0.189268ms GPU, 0.50s total GPU, 0.50s total wall, 2663x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.896580ms GPU, 0.920421ms CPU, 0.42s total GPU, 0.44s total wall, 470x 
Pass: Batch: 0.894826ms GPU, 0.52s total GPU, 0.52s total wall, 582x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.350988ms GPU, 0.378156ms CPU, 0.11s total GPU, 0.12s total wall, 310x 
Pass: Batch: 0.349245ms GPU, 0.52s total GPU, 0.52s total wall, 1485x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 1.345095ms GPU, 1.368868ms CPU, 0.66s total GPU, 0.68s total wall, 492x 
Pass: Batch: 1.343070ms GPU, 0.66s total GPU, 0.66s total wall, 492x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.691941ms GPU, 0.719236ms CPU, 0.24s total GPU, 0.25s total wall, 340x 
Pass: Batch: 0.692035ms GPU, 0.52s total GPU, 0.52s total wall, 758x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 2.054477ms GPU, 2.078479ms CPU, 0.80s total GPU, 0.81s total wall, 388x 
Pass: Batch: 2.053226ms GPU, 0.80s total GPU, 0.80s total wall, 388x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 1.221678ms GPU, 1.248918ms CPU, 0.52s total GPU, 0.54s total wall, 424x 
Pass: Batch: 1.220930ms GPU, 0.52s total GPU, 0.52s total wall, 426x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 2.517383ms GPU, 2.541225ms CPU, 1.02s total GPU, 1.04s total wall, 404x 
Pass: Batch: 2.518637ms GPU, 1.02s total GPU, 1.02s total wall, 404x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 2.286545ms GPU, 2.313993ms CPU, 1.05s total GPU, 1.07s total wall, 460x 
Pass: Batch: 2.286033ms GPU, 1.05s total GPU, 1.05s total wall, 460x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 2.487849ms GPU, 2.511732ms CPU, 1.13s total GPU, 1.16s total wall, 456x 
Pass: Batch: 2.489039ms GPU, 1.14s total GPU, 1.14s total wall, 456x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.107631ms GPU, 0.134396ms CPU, 0.06s total GPU, 0.09s total wall, 590x 
Pass: Batch: 0.099274ms GPU, 1.46s total GPU, 1.46s total wall, 14685x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.100273ms GPU, 0.123897ms CPU, 0.04s total GPU, 0.05s total wall, 362x 
Pass: Batch: 0.093129ms GPU, 1.48s total GPU, 1.48s total wall, 15894x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.282307ms GPU, 0.309273ms CPU, 0.09s total GPU, 0.11s total wall, 336x 
Pass: Batch: 0.278256ms GPU, 0.51s total GPU, 0.51s total wall, 1835x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.975363ms GPU, 0.999294ms CPU, 0.36s total GPU, 0.38s total wall, 368x 
Pass: Batch: 0.972953ms GPU, 0.52s total GPU, 0.52s total wall, 535x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.413063ms GPU, 0.440027ms CPU, 0.14s total GPU, 0.16s total wall, 348x 
Pass: Batch: 0.413359ms GPU, 0.52s total GPU, 0.52s total wall, 1247x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 2.303404ms GPU, 2.327333ms CPU, 0.91s total GPU, 0.92s total wall, 394x 
Pass: Batch: 2.300697ms GPU, 0.91s total GPU, 0.91s total wall, 394x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.494141ms GPU, 0.521365ms CPU, 0.15s total GPU, 0.17s total wall, 304x 
Pass: Batch: 0.497678ms GPU, 0.52s total GPU, 0.52s total wall, 1046x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 2.833822ms GPU, 2.857706ms CPU, 1.27s total GPU, 1.29s total wall, 448x 
Pass: Batch: 2.836958ms GPU, 1.27s total GPU, 1.27s total wall, 448x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 1.023836ms GPU, 1.051636ms CPU, 0.37s total GPU, 0.39s total wall, 362x 
Pass: Batch: 1.039364ms GPU, 0.53s total GPU, 0.53s total wall, 506x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 3.223204ms GPU, 3.247304ms CPU, 1.68s total GPU, 1.70s total wall, 520x 
Pass: Batch: 3.235464ms GPU, 1.68s total GPU, 1.68s total wall, 520x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 1.983195ms GPU, 2.010674ms CPU, 0.69s total GPU, 0.70s total wall, 346x 
Pass: Batch: 1.994098ms GPU, 0.69s total GPU, 0.69s total wall, 346x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 3.402174ms GPU, 3.426449ms CPU, 1.89s total GPU, 1.92s total wall, 556x 
Pass: Batch: 3.410283ms GPU, 1.90s total GPU, 1.90s total wall, 556x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 3.747838ms GPU, 3.775574ms CPU, 1.93s total GPU, 1.95s total wall, 514x 
Pass: Batch: 3.755592ms GPU, 1.93s total GPU, 1.93s total wall, 514x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 3.481180ms GPU, 3.505492ms CPU, 1.71s total GPU, 1.73s total wall, 492x 
Pass: Batch: 3.484551ms GPU, 1.71s total GPU, 1.71s total wall, 492x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.107943ms GPU, 0.134890ms CPU, 0.04s total GPU, 0.05s total wall, 336x 
Pass: Batch: 0.099322ms GPU, 1.47s total GPU, 1.47s total wall, 14826x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.098682ms GPU, 0.122305ms CPU, 0.03s total GPU, 0.05s total wall, 344x 
Pass: Batch: 0.089596ms GPU, 1.47s total GPU, 1.47s total wall, 16401x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.200264ms GPU, 0.227372ms CPU, 0.06s total GPU, 0.08s total wall, 310x 
Pass: Batch: 0.197298ms GPU, 0.51s total GPU, 0.51s total wall, 2569x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.774257ms GPU, 0.798181ms CPU, 0.32s total GPU, 0.34s total wall, 418x 
Pass: Batch: 0.772265ms GPU, 0.52s total GPU, 0.52s total wall, 678x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.251493ms GPU, 0.278622ms CPU, 0.11s total GPU, 0.13s total wall, 434x 
Pass: Batch: 0.252161ms GPU, 0.51s total GPU, 0.51s total wall, 2031x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 1.800259ms GPU, 1.824339ms CPU, 0.84s total GPU, 0.86s total wall, 464x 
Pass: Batch: 1.805919ms GPU, 0.84s total GPU, 0.84s total wall, 464x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.357461ms GPU, 0.384712ms CPU, 0.16s total GPU, 0.18s total wall, 434x 
Pass: Batch: 0.361590ms GPU, 0.52s total GPU, 0.52s total wall, 1431x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 2.083630ms GPU, 2.107959ms CPU, 1.57s total GPU, 1.60s total wall, 752x 
Pass: Batch: 2.093789ms GPU, 1.57s total GPU, 1.57s total wall, 752x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.713080ms GPU, 0.740949ms CPU, 0.25s total GPU, 0.27s total wall, 354x 
Pass: Batch: 0.722752ms GPU, 0.52s total GPU, 0.52s total wall, 726x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 2.444476ms GPU, 2.469037ms CPU, 0.84s total GPU, 0.86s total wall, 344x 
Pass: Batch: 2.446324ms GPU, 0.84s total GPU, 0.84s total wall, 344x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 1.358863ms GPU, 1.386492ms CPU, 0.56s total GPU, 0.58s total wall, 414x 
Pass: Batch: 1.361027ms GPU, 0.56s total GPU, 0.56s total wall, 414x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 2.634779ms GPU, 2.659556ms CPU, 1.00s total GPU, 1.02s total wall, 380x 
Pass: Batch: 2.634973ms GPU, 1.00s total GPU, 1.00s total wall, 380x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 2.485353ms GPU, 2.513415ms CPU, 1.34s total GPU, 1.36s total wall, 538x 
Pass: Batch: 2.493076ms GPU, 1.34s total GPU, 1.34s total wall, 538x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 2.292173ms GPU, 2.317250ms CPU, 0.73s total GPU, 0.75s total wall, 320x 
Pass: Batch: 2.305078ms GPU, 0.74s total GPU, 0.74s total wall, 320x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.108193ms GPU, 0.135548ms CPU, 0.03s total GPU, 0.05s total wall, 318x 
Pass: Batch: 0.099183ms GPU, 1.47s total GPU, 1.47s total wall, 14826x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.102269ms GPU, 0.125848ms CPU, 0.05s total GPU, 0.06s total wall, 446x 
Pass: Batch: 0.094172ms GPU, 1.47s total GPU, 1.47s total wall, 15573x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.185242ms GPU, 0.212179ms CPU, 0.09s total GPU, 0.11s total wall, 462x 
Pass: Batch: 0.181164ms GPU, 0.50s total GPU, 0.50s total wall, 2778x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.615128ms GPU, 0.639029ms CPU, 0.32s total GPU, 0.34s total wall, 516x 
Pass: Batch: 0.613032ms GPU, 0.53s total GPU, 0.53s total wall, 860x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.270376ms GPU, 0.297027ms CPU, 0.10s total GPU, 0.11s total wall, 358x 
Pass: Batch: 0.270662ms GPU, 0.51s total GPU, 0.51s total wall, 1896x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 1.635716ms GPU, 1.659625ms CPU, 0.61s total GPU, 0.62s total wall, 372x 
Pass: Batch: 1.635353ms GPU, 0.61s total GPU, 0.61s total wall, 372x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.354138ms GPU, 0.381101ms CPU, 0.12s total GPU, 0.13s total wall, 326x 
Pass: Batch: 0.354881ms GPU, 0.51s total GPU, 0.51s total wall, 1447x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 1.925741ms GPU, 1.949508ms CPU, 0.64s total GPU, 0.65s total wall, 330x 
Pass: Batch: 1.924956ms GPU, 0.64s total GPU, 0.64s total wall, 330x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.660061ms GPU, 0.687334ms CPU, 0.20s total GPU, 0.22s total wall, 310x 
Pass: Batch: 0.659231ms GPU, 0.52s total GPU, 0.52s total wall, 788x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 1.958730ms GPU, 1.982604ms CPU, 0.68s total GPU, 0.70s total wall, 348x 
Pass: Batch: 1.958453ms GPU, 0.68s total GPU, 0.68s total wall, 348x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 1.125042ms GPU, 1.152528ms CPU, 0.36s total GPU, 0.37s total wall, 316x 
Pass: Batch: 1.122736ms GPU, 0.52s total GPU, 0.52s total wall, 465x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 1.959441ms GPU, 1.983322ms CPU, 0.59s total GPU, 0.60s total wall, 300x 
Pass: Batch: 1.959489ms GPU, 0.59s total GPU, 0.59s total wall, 300x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 2.059469ms GPU, 2.087049ms CPU, 0.75s total GPU, 0.77s total wall, 366x 
Pass: Batch: 2.056757ms GPU, 0.75s total GPU, 0.75s total wall, 366x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 1.957985ms GPU, 1.981797ms CPU, 0.60s total GPU, 0.61s total wall, 306x 
Pass: Batch: 1.955392ms GPU, 0.60s total GPU, 0.60s total wall, 306x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.107449ms GPU, 0.134210ms CPU, 0.04s total GPU, 0.06s total wall, 406x 
Pass: Batch: 0.099123ms GPU, 1.47s total GPU, 1.47s total wall, 14826x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.102444ms GPU, 0.126088ms CPU, 0.04s total GPU, 0.05s total wall, 352x 
Pass: Batch: 0.094199ms GPU, 1.45s total GPU, 1.45s total wall, 15417x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.109378ms GPU, 0.136332ms CPU, 0.03s total GPU, 0.05s total wall, 302x 
Pass: Batch: 0.103444ms GPU, 1.46s total GPU, 1.46s total wall, 14145x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.102409ms GPU, 0.126029ms CPU, 0.05s total GPU, 0.06s total wall, 442x 
Pass: Batch: 0.094267ms GPU, 1.47s total GPU, 1.47s total wall, 15573x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.119717ms GPU, 0.146885ms CPU, 0.07s total GPU, 0.10s total wall, 596x 
Pass: Batch: 0.114608ms GPU, 1.46s total GPU, 1.46s total wall, 12741x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.102136ms GPU, 0.125739ms CPU, 0.03s total GPU, 0.04s total wall, 306x 
Pass: Batch: 0.094141ms GPU, 1.48s total GPU, 1.48s total wall, 15732x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.129234ms GPU, 0.156185ms CPU, 0.04s total GPU, 0.05s total wall, 308x 
Pass: Batch: 0.124581ms GPU, 1.48s total GPU, 1.48s total wall, 11859x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.102116ms GPU, 0.125671ms CPU, 0.03s total GPU, 0.05s total wall, 324x 
Pass: Batch: 0.094079ms GPU, 1.47s total GPU, 1.47s total wall, 15573x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.150528ms GPU, 0.177363ms CPU, 0.05s total GPU, 0.07s total wall, 350x 
Pass: Batch: 0.144714ms GPU, 0.50s total GPU, 0.50s total wall, 3472x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.102081ms GPU, 0.125625ms CPU, 0.03s total GPU, 0.04s total wall, 302x 
Pass: Batch: 0.094068ms GPU, 1.48s total GPU, 1.48s total wall, 15732x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.175556ms GPU, 0.202517ms CPU, 0.07s total GPU, 0.08s total wall, 374x 
Pass: Batch: 0.168576ms GPU, 0.50s total GPU, 0.50s total wall, 2970x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.102130ms GPU, 0.125753ms CPU, 0.03s total GPU, 0.04s total wall, 304x 
Pass: Batch: 0.094067ms GPU, 1.48s total GPU, 1.48s total wall, 15732x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.208713ms GPU, 0.235806ms CPU, 0.08s total GPU, 0.10s total wall, 402x 
Pass: Batch: 0.200227ms GPU, 0.51s total GPU, 0.51s total wall, 2531x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.102021ms GPU, 0.125628ms CPU, 0.03s total GPU, 0.05s total wall, 324x 
Pass: Batch: 0.094058ms GPU, 1.48s total GPU, 1.48s total wall, 15732x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.107738ms GPU, 0.134360ms CPU, 0.06s total GPU, 0.08s total wall, 536x 
Pass: Batch: 0.099392ms GPU, 1.46s total GPU, 1.46s total wall, 14685x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.098674ms GPU, 0.122235ms CPU, 0.05s total GPU, 0.06s total wall, 468x 
Pass: Batch: 0.089623ms GPU, 1.47s total GPU, 1.47s total wall, 16401x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.267871ms GPU, 0.295060ms CPU, 0.09s total GPU, 0.10s total wall, 326x 
Pass: Batch: 0.263988ms GPU, 0.51s total GPU, 0.51s total wall, 1932x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 1.362869ms GPU, 1.386889ms CPU, 0.59s total GPU, 0.61s total wall, 436x 
Pass: Batch: 1.359888ms GPU, 0.59s total GPU, 0.59s total wall, 436x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.350511ms GPU, 0.377690ms CPU, 0.14s total GPU, 0.17s total wall, 412x 
Pass: Batch: 0.350467ms GPU, 0.51s total GPU, 0.51s total wall, 1464x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 3.231143ms GPU, 3.255236ms CPU, 1.15s total GPU, 1.17s total wall, 356x 
Pass: Batch: 3.227452ms GPU, 1.15s total GPU, 1.15s total wall, 356x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.500302ms GPU, 0.527580ms CPU, 0.15s total GPU, 0.17s total wall, 302x 
Pass: Batch: 0.503380ms GPU, 0.52s total GPU, 0.52s total wall, 1032x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 3.664822ms GPU, 3.688777ms CPU, 1.41s total GPU, 1.43s total wall, 386x 
Pass: Batch: 3.654736ms GPU, 1.41s total GPU, 1.41s total wall, 386x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 1.100384ms GPU, 1.128031ms CPU, 0.40s total GPU, 0.42s total wall, 364x 
Pass: Batch: 1.106240ms GPU, 0.52s total GPU, 0.52s total wall, 474x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 3.716360ms GPU, 3.740369ms CPU, 1.41s total GPU, 1.43s total wall, 380x 
Pass: Batch: 3.710186ms GPU, 1.41s total GPU, 1.41s total wall, 380x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 2.112749ms GPU, 2.140430ms CPU, 1.33s total GPU, 1.36s total wall, 630x 
Pass: Batch: 2.121273ms GPU, 1.34s total GPU, 1.34s total wall, 630x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 3.797318ms GPU, 3.821512ms CPU, 1.88s total GPU, 1.90s total wall, 494x 
Pass: Batch: 3.805385ms GPU, 1.88s total GPU, 1.88s total wall, 494x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 3.996457ms GPU, 4.024267ms CPU, 1.43s total GPU, 1.45s total wall, 358x 
Pass: Batch: 3.995205ms GPU, 1.43s total GPU, 1.43s total wall, 358x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 3.828558ms GPU, 3.852921ms CPU, 0.73s total GPU, 0.74s total wall, 190x 
Pass: Batch: 3.834891ms GPU, 0.73s total GPU, 0.73s total wall, 190x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.108003ms GPU, 0.134803ms CPU, 0.03s total GPU, 0.05s total wall, 318x 
Pass: Batch: 0.099470ms GPU, 1.45s total GPU, 1.45s total wall, 14544x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.094500ms GPU, 0.118170ms CPU, 0.03s total GPU, 0.04s total wall, 302x 
Pass: Batch: 0.086157ms GPU, 1.46s total GPU, 1.46s total wall, 16944x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.262030ms GPU, 0.289300ms CPU, 0.09s total GPU, 0.10s total wall, 326x 
Pass: Batch: 0.257976ms GPU, 0.51s total GPU, 0.51s total wall, 1976x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 1.191873ms GPU, 1.215918ms CPU, 0.41s total GPU, 0.42s total wall, 342x 
Pass: Batch: 1.186631ms GPU, 0.52s total GPU, 0.52s total wall, 442x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.368409ms GPU, 0.395955ms CPU, 0.13s total GPU, 0.15s total wall, 356x 
Pass: Batch: 0.367425ms GPU, 0.52s total GPU, 0.52s total wall, 1408x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 2.803895ms GPU, 2.827891ms CPU, 1.02s total GPU, 1.04s total wall, 364x 
Pass: Batch: 2.803310ms GPU, 1.02s total GPU, 1.02s total wall, 364x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.513518ms GPU, 0.540749ms CPU, 0.18s total GPU, 0.19s total wall, 342x 
Pass: Batch: 0.511537ms GPU, 0.52s total GPU, 0.52s total wall, 1011x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 3.250735ms GPU, 3.274767ms CPU, 1.13s total GPU, 1.15s total wall, 348x 
Pass: Batch: 3.250196ms GPU, 1.13s total GPU, 1.13s total wall, 348x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.087122ms GPU, 1.114830ms CPU, 0.36s total GPU, 0.37s total wall, 330x 
Pass: Batch: 1.084669ms GPU, 0.52s total GPU, 0.52s total wall, 481x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 3.487724ms GPU, 3.511782ms CPU, 1.08s total GPU, 1.10s total wall, 310x 
Pass: Batch: 3.486370ms GPU, 1.08s total GPU, 1.08s total wall, 310x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 2.087106ms GPU, 2.114768ms CPU, 0.67s total GPU, 0.69s total wall, 322x 
Pass: Batch: 2.085036ms GPU, 0.67s total GPU, 0.67s total wall, 322x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 3.590689ms GPU, 3.614738ms CPU, 1.34s total GPU, 1.35s total wall, 372x 
Pass: Batch: 3.589687ms GPU, 1.34s total GPU, 1.34s total wall, 372x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 3.959850ms GPU, 3.987506ms CPU, 1.66s total GPU, 1.68s total wall, 420x 
Pass: Batch: 3.964028ms GPU, 1.66s total GPU, 1.66s total wall, 420x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 3.681611ms GPU, 3.705642ms CPU, 1.52s total GPU, 1.54s total wall, 412x 
Pass: Batch: 3.686992ms GPU, 1.52s total GPU, 1.52s total wall, 412x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA A40

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |              TF72_72b |   1048576 |    506x |   1.288 ms | 1.46% |   1.264 ms | 1.48% | 829.320M |    506x |   1.297 ms |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    448x |   1.296 ms | 1.52% |   1.272 ms | 1.55% | 824.411M |    448x |   1.296 ms |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    472x |   1.287 ms | 1.49% |   1.263 ms | 1.52% | 830.152M |   1173x |   1.283 ms |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    370x |   2.337 ms | 0.32% |   2.313 ms | 0.32% | 453.328M |    370x |   2.310 ms |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    348x |   2.337 ms | 0.29% |   2.313 ms | 0.30% | 453.358M |    348x |   2.310 ms |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    338x |   2.337 ms | 0.30% |   2.312 ms | 0.30% | 453.498M |    338x |   2.309 ms |      931956 |    FAIL |
|            Random | inline |           Native_FP64 |   1048576 |    458x |   1.921 ms | 0.58% |   1.897 ms | 0.59% | 552.632M |    458x |   1.888 ms |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |    350x |   1.914 ms | 0.12% |   1.890 ms | 0.12% | 554.768M |    350x |   1.889 ms |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |    376x |   1.915 ms | 0.07% |   1.891 ms | 0.02% | 554.456M |    376x |   1.889 ms |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    340x |   1.939 ms | 0.07% |   1.915 ms | 0.05% | 547.537M |    340x |   1.912 ms |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    308x |   1.939 ms | 0.04% |   1.915 ms | 0.03% | 547.634M |    308x |   1.912 ms |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    300x |   1.939 ms | 0.04% |   1.915 ms | 0.02% | 547.616M |    300x |   1.912 ms |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    810x |   2.028 ms | 0.92% |   2.004 ms | 0.93% | 523.216M |    810x |   2.053 ms |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    424x |   2.027 ms | 0.70% |   2.003 ms | 0.71% | 523.541M |    424x |   2.050 ms |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    612x |   2.037 ms | 0.86% |   2.013 ms | 0.87% | 520.977M |    612x |   2.071 ms |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    382x |   2.433 ms | 0.22% |   2.408 ms | 0.22% | 435.375M |    382x |   2.405 ms |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    354x |   2.431 ms | 0.20% |   2.406 ms | 0.20% | 435.802M |    354x |   2.404 ms |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    376x |   2.428 ms | 0.21% |   2.403 ms | 0.21% | 436.381M |    376x |   2.400 ms |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |    346x | 564.063 us | 1.37% | 539.894 us | 1.39% |   1.942G |    966x | 543.893 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    540x | 567.033 us | 0.81% | 542.739 us | 0.83% |   1.932G |    958x | 543.212 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |    326x | 553.716 us | 1.15% | 529.666 us | 1.17% |   1.980G |    992x | 524.126 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    346x |   1.286 ms | 0.60% |   1.262 ms | 0.62% | 831.103M |    417x |   1.260 ms |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    418x |   1.285 ms | 0.61% |   1.261 ms | 0.62% | 831.619M |    418x |   1.260 ms |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    406x |   1.284 ms | 0.59% |   1.260 ms | 0.60% | 832.307M |    418x |   1.258 ms |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |    300x | 124.456 us | 0.78% | 100.615 us | 0.45% |  10.422G |  15894x |  92.520 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    324x | 124.206 us | 0.58% | 100.665 us | 0.47% |  10.416G |  15894x |  92.604 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    312x | 124.381 us | 0.69% | 100.664 us | 0.47% |  10.417G |  15894x |  92.621 us |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    382x | 565.023 us | 1.31% | 541.055 us | 1.36% |   1.938G |    967x | 549.416 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    460x | 574.556 us | 0.86% | 550.427 us | 0.87% |   1.905G |    953x | 546.379 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    338x | 579.159 us | 1.04% | 555.208 us | 1.06% |   1.889G |    958x | 549.527 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    370x |   1.372 ms | 0.47% |   1.348 ms | 0.47% | 777.742M |    388x |   1.347 ms |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    402x |   1.372 ms | 0.47% |   1.348 ms | 0.47% | 777.867M |    402x |   1.347 ms |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    372x |   1.369 ms | 0.47% |   1.345 ms | 0.48% | 779.399M |    389x |   1.345 ms |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    456x |   2.074 ms | 0.50% |   2.050 ms | 0.50% | 511.495M |    456x |   2.038 ms |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    318x |   2.068 ms | 0.05% |   2.044 ms | 0.04% | 513.066M |    318x |   2.034 ms |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    410x |   2.078 ms | 0.41% |   2.054 ms | 0.41% | 510.415M |    410x |   2.030 ms |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    628x |   2.298 ms | 1.02% |   2.273 ms | 1.03% | 461.286M |    628x |   2.285 ms |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    304x |   2.287 ms | 0.40% |   2.263 ms | 0.39% | 463.388M |    304x |   2.283 ms |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    508x |   2.250 ms | 0.59% |   2.226 ms | 0.59% | 471.050M |    508x |   2.229 ms |         442 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    324x |   2.456 ms | 0.72% |   2.431 ms | 0.72% | 431.247M |    324x |   2.346 ms |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    320x |   2.444 ms | 0.04% |   2.420 ms | 0.03% | 433.280M |    320x |   2.346 ms |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    302x |   2.445 ms | 0.04% |   2.421 ms | 0.03% | 433.102M |    302x |   2.347 ms |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    462x |   4.562 ms | 0.20% |   4.538 ms | 0.20% | 231.061M |    462x |   4.538 ms |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    376x |   4.561 ms | 0.18% |   4.537 ms | 0.18% | 231.097M |    376x |   4.538 ms |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    454x |   4.562 ms | 0.19% |   4.538 ms | 0.19% | 231.053M |    454x |   4.537 ms |      425368 |    FAIL |
|            Random | inline |                 uFP64 |   1048576 |    750x |   2.161 ms | 0.50% |   2.137 ms | 0.50% | 490.647M |    750x |   2.098 ms |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    778x |   2.158 ms | 0.48% |   2.134 ms | 0.49% | 491.273M |    778x |   2.076 ms |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    362x |   2.148 ms | 0.14% |   2.124 ms | 0.14% | 493.750M |    362x |   2.064 ms |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    362x |   2.343 ms | 1.63% |   2.318 ms | 1.64% | 452.271M |    362x |   2.328 ms |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    686x |   2.331 ms | 0.64% |   2.306 ms | 0.65% | 454.763M |    686x |   2.319 ms |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    434x |   2.308 ms | 0.83% |   2.283 ms | 0.83% | 459.383M |    434x |   2.294 ms |           0 |    PASS |
|            Random | inline |        FP32_Expansion |   1048576 |    490x |   3.195 ms | 0.87% |   3.171 ms | 0.88% | 330.706M |    490x |   3.167 ms |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    556x |   2.497 ms | 1.43% |   2.473 ms | 1.44% | 424.025M |    556x |   2.472 ms |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    548x |   6.653 ms | 0.41% |   6.628 ms | 0.41% | 158.193M |    548x |   6.631 ms |      931956 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    334x |   3.957 ms | 0.06% |   3.933 ms | 0.06% | 266.626M |    334x |   3.782 ms |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    302x |   3.958 ms | 0.03% |   3.934 ms | 0.03% | 266.530M |    302x |   3.785 ms |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    326x |   4.169 ms | 0.02% |   4.146 ms | 0.02% | 252.942M |    326x |   4.004 ms |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    576x |   3.802 ms | 0.85% |   3.778 ms | 0.85% | 277.549M |    576x |   3.782 ms |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    448x |   3.808 ms | 0.60% |   3.784 ms | 0.60% | 277.127M |    448x |   3.781 ms |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    304x |   4.002 ms | 0.29% |   3.977 ms | 0.30% | 263.633M |    304x |   3.975 ms |           0 |    PASS |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    462x | 345.012 us | 1.84% | 320.927 us | 1.93% |   3.267G |   1601x | 324.059 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    452x | 344.178 us | 0.87% | 319.989 us | 0.87% |   3.277G |   1626x | 323.925 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    402x | 337.863 us | 1.40% | 313.897 us | 1.45% |   3.341G |   1674x | 313.142 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    328x |   1.423 ms | 0.32% |   1.399 ms | 0.32% | 749.336M |    375x |   1.398 ms |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    350x |   1.423 ms | 0.32% |   1.399 ms | 0.32% | 749.303M |    375x |   1.398 ms |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    396x |   1.423 ms | 0.33% |   1.399 ms | 0.33% | 749.268M |    396x |   1.398 ms |      931956 |    FAIL |
|            Random | inline |      SoftFloat_Inline |   1048576 |    318x |   7.149 ms | 0.05% |   7.125 ms | 0.05% | 147.168M |    318x |   6.844 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    314x |   6.844 ms | 0.03% |   6.819 ms | 0.03% | 153.764M |    314x |   6.542 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    366x |   6.280 ms | 0.07% |   6.256 ms | 0.07% | 167.609M |    366x |   6.019 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    766x |   3.668 ms | 0.87% |   3.644 ms | 0.87% | 287.770M |    766x |   3.663 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    424x |   3.263 ms | 0.46% |   3.239 ms | 0.46% | 323.756M |    424x |   3.249 ms |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    648x |   2.502 ms | 0.42% |   2.478 ms | 0.42% | 423.165M |    648x |   2.484 ms |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    482x |   1.680 ms | 1.03% |   1.656 ms | 1.04% | 633.336M |    482x |   1.541 ms |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    404x |   1.674 ms | 0.87% |   1.650 ms | 0.88% | 635.645M |    404x |   1.547 ms |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    366x |   1.659 ms | 0.88% |   1.635 ms | 0.89% | 641.464M |    366x |   1.539 ms |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    358x |   1.596 ms | 0.38% |   1.572 ms | 0.38% | 667.073M |    358x |   1.568 ms |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    344x |   1.600 ms | 0.37% |   1.575 ms | 0.38% | 665.895M |    344x |   1.570 ms |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    346x |   1.601 ms | 0.41% |   1.576 ms | 0.41% | 665.139M |    346x |   1.573 ms |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    462x |   2.200 ms | 1.73% |   2.176 ms | 1.74% | 481.926M |    462x |   2.179 ms |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    484x |   2.193 ms | 0.38% |   2.169 ms | 0.39% | 483.504M |    484x |   2.169 ms |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    440x |   2.224 ms | 0.43% |   2.200 ms | 0.43% | 476.625M |    440x |   2.200 ms |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    514x |   2.445 ms | 1.41% |   2.420 ms | 1.42% | 433.286M |    514x |   2.428 ms |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    362x |   2.429 ms | 0.82% |   2.404 ms | 0.83% | 436.194M |    362x |   2.416 ms |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    304x |   2.442 ms | 0.45% |   2.417 ms | 0.45% | 433.820M |    304x |   2.431 ms |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    362x |   3.732 ms | 1.07% |   3.708 ms | 1.07% | 282.789M |    362x |   3.689 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    504x |   3.301 ms | 0.42% |   3.277 ms | 0.42% | 319.993M |    504x |   3.277 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    352x |   2.626 ms | 0.30% |   2.602 ms | 0.30% | 402.991M |    352x |   2.594 ms |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    522x |   3.837 ms | 0.78% |   3.813 ms | 0.78% | 275.034M |    522x |   3.819 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    366x |   3.422 ms | 0.61% |   3.398 ms | 0.62% | 308.591M |    366x |   3.405 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    500x |   2.717 ms | 0.50% |   2.693 ms | 0.50% | 389.379M |    500x |   2.703 ms |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    514x |   1.847 ms | 0.73% |   1.823 ms | 0.74% | 575.202M |    514x |   1.752 ms |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    418x |   1.839 ms | 0.06% |   1.815 ms | 0.05% | 577.851M |    418x |   1.751 ms |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    342x |   1.838 ms | 0.05% |   1.814 ms | 0.04% | 578.179M |    342x |   1.750 ms |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    404x |   4.586 ms | 0.20% |   4.562 ms | 0.20% | 229.840M |    404x |   4.561 ms |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    412x |   4.586 ms | 0.19% |   4.562 ms | 0.19% | 229.846M |    412x |   4.561 ms |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    376x |   4.585 ms | 0.21% |   4.561 ms | 0.21% | 229.894M |    376x |   4.561 ms |      204580 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA A40

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |      uFP64_native |   1048576 |    340x | 134.596 us | 0.59% | 107.611 us | 0.62% |   9.744G |  14685x |  99.327 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |    270x | 123.072 us | 1.24% |  99.358 us | 0.44% |  10.553G |  16059x |  92.107 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    432x | 226.584 us | 0.41% | 199.606 us | 0.40% |   5.253G |   2569x | 196.736 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    356x | 759.658 us | 0.85% | 735.819 us | 0.88% |   1.425G |    715x | 733.330 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    308x | 276.588 us | 0.58% | 249.530 us | 0.61% |   4.202G |   2031x | 249.563 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    576x |   1.748 ms | 0.97% |   1.724 ms | 0.98% | 608.080M |    576x |   1.731 ms |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    356x | 388.973 us | 2.64% | 361.544 us | 2.82% |   2.900G |   1451x | 361.172 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    436x |   2.320 ms | 0.61% |   2.296 ms | 0.62% | 456.657M |    436x |   2.297 ms |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    386x | 731.776 us | 0.90% | 704.374 us | 0.93% |   1.489G |    737x | 712.723 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    414x |   3.226 ms | 0.33% |   3.202 ms | 0.32% | 327.520M |    414x |   3.201 ms |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    330x |   1.359 ms | 0.84% |   1.331 ms | 0.86% | 787.516M |    390x |   1.350 ms |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    358x |   3.488 ms | 0.27% |   3.464 ms | 0.27% | 302.735M |    358x |   3.465 ms |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    694x |   2.467 ms | 1.18% |   2.440 ms | 1.19% | 429.798M |    694x |   2.460 ms |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    388x |   2.477 ms | 0.33% |   2.452 ms | 0.33% | 427.685M |    388x |   2.449 ms |       100.00% |           0 |    PASS |
|    compact |       0% |    FP32_Expansion |   1048576 |    308x | 135.777 us | 0.80% | 108.351 us | 0.70% |   9.678G |  14685x |  99.222 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |    304x | 125.808 us | 0.75% | 102.343 us | 0.51% |  10.246G |  15732x |  94.183 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    318x | 159.146 us | 0.59% | 132.447 us | 0.63% |   7.917G |  11337x | 130.485 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    332x | 297.400 us | 0.92% | 273.683 us | 0.97% |   3.831G |   1882x | 271.333 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    348x | 217.278 us | 0.71% | 190.285 us | 0.78% |   5.511G |   2663x | 189.268 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    470x | 920.421 us | 0.84% | 896.580 us | 0.86% |   1.170G |    582x | 894.826 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    310x | 378.156 us | 0.64% | 350.988 us | 0.68% |   2.988G |   1485x | 349.245 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    492x |   1.369 ms | 0.74% |   1.345 ms | 0.76% | 779.555M |    492x |   1.343 ms |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    340x | 719.236 us | 0.75% | 691.941 us | 0.79% |   1.515G |    758x | 692.035 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    388x |   2.078 ms | 0.53% |   2.054 ms | 0.53% | 510.386M |    388x |   2.053 ms |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    424x |   1.249 ms | 0.89% |   1.222 ms | 0.90% | 858.308M |    426x |   1.221 ms |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    404x |   2.541 ms | 0.60% |   2.517 ms | 0.61% | 416.534M |    404x |   2.519 ms |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    460x |   2.314 ms | 0.81% |   2.287 ms | 0.82% | 458.585M |    460x |   2.286 ms |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    456x |   2.512 ms | 0.67% |   2.488 ms | 0.68% | 421.479M |    456x |   2.489 ms |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    590x | 134.396 us | 0.57% | 107.631 us | 0.61% |   9.742G |  14685x |  99.274 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |    362x | 123.897 us | 0.56% | 100.273 us | 0.54% |  10.457G |  15894x |  93.129 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    336x | 309.273 us | 0.31% | 282.307 us | 0.31% |   3.714G |   1835x | 278.256 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    368x | 999.294 us | 0.87% | 975.363 us | 0.90% |   1.075G |    535x | 972.953 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    348x | 440.027 us | 0.27% | 413.063 us | 0.27% |   2.539G |   1247x | 413.359 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    394x |   2.327 ms | 0.37% |   2.303 ms | 0.37% | 455.229M |    394x |   2.301 ms |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    304x | 521.365 us | 0.23% | 494.141 us | 0.22% |   2.122G |   1046x | 497.678 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    448x |   2.858 ms | 0.50% |   2.834 ms | 0.50% | 370.022M |    448x |   2.837 ms |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    362x |   1.052 ms | 0.32% |   1.024 ms | 0.33% |   1.024G |    506x |   1.039 ms |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    520x |   3.247 ms | 0.48% |   3.223 ms | 0.48% | 325.321M |    520x |   3.235 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    346x |   2.011 ms | 0.35% |   1.983 ms | 0.35% | 528.731M |    346x |   1.994 ms |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    556x |   3.426 ms | 0.57% |   3.402 ms | 0.57% | 308.208M |    556x |   3.410 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    514x |   3.776 ms | 0.29% |   3.748 ms | 0.29% | 279.782M |    514x |   3.756 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    492x |   3.505 ms | 0.49% |   3.481 ms | 0.49% | 301.213M |    492x |   3.485 ms |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    336x | 134.890 us | 0.56% | 107.943 us | 0.65% |   9.714G |  14826x |  99.322 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |    344x | 122.305 us | 0.66% |  98.682 us | 0.60% |  10.626G |  16401x |  89.596 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    310x | 227.372 us | 0.40% | 200.264 us | 0.34% |   5.236G |   2569x | 197.298 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    418x | 798.181 us | 0.78% | 774.257 us | 0.81% |   1.354G |    678x | 772.265 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    434x | 278.622 us | 0.53% | 251.493 us | 0.54% |   4.169G |   2031x | 252.161 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    464x |   1.824 ms | 0.51% |   1.800 ms | 0.51% | 582.459M |    464x |   1.806 ms |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    434x | 384.712 us | 0.88% | 357.461 us | 0.96% |   2.933G |   1431x | 361.590 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    752x |   2.108 ms | 0.56% |   2.084 ms | 0.57% | 503.245M |    752x |   2.094 ms |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    354x | 740.949 us | 0.91% | 713.080 us | 0.93% |   1.470G |    726x | 722.752 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    344x |   2.469 ms | 0.36% |   2.444 ms | 0.36% | 428.957M |    344x |   2.446 ms |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    414x |   1.386 ms | 0.95% |   1.359 ms | 0.97% | 771.657M |    414x |   1.361 ms |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    380x |   2.660 ms | 0.36% |   2.635 ms | 0.36% | 397.975M |    380x |   2.635 ms |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    538x |   2.513 ms | 0.52% |   2.485 ms | 0.53% | 421.902M |    538x |   2.493 ms |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    320x |   2.317 ms | 0.86% |   2.292 ms | 0.87% | 457.459M |    320x |   2.305 ms |       100.00% |           0 |    PASS |
|    compact |       0% |       Native_FP64 |   1048576 |    318x | 135.548 us | 0.71% | 108.193 us | 0.68% |   9.692G |  14826x |  99.183 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |    446x | 125.848 us | 0.65% | 102.269 us | 0.51% |  10.253G |  15573x |  94.172 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    462x | 212.179 us | 0.36% | 185.242 us | 0.37% |   5.661G |   2778x | 181.164 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    516x | 639.029 us | 1.18% | 615.128 us | 1.23% |   1.705G |    860x | 613.032 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    358x | 297.027 us | 0.31% | 270.376 us | 0.33% |   3.878G |   1896x | 270.662 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    372x |   1.660 ms | 0.47% |   1.636 ms | 0.48% | 641.050M |    372x |   1.635 ms |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    326x | 381.101 us | 0.26% | 354.138 us | 0.27% |   2.961G |   1447x | 354.881 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    330x |   1.950 ms | 0.22% |   1.926 ms | 0.22% | 544.505M |    330x |   1.925 ms |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    310x | 687.334 us | 0.18% | 660.061 us | 0.18% |   1.589G |    788x | 659.231 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    348x |   1.983 ms | 0.04% |   1.959 ms | 0.03% | 535.335M |    348x |   1.958 ms |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    316x |   1.153 ms | 0.09% |   1.125 ms | 0.09% | 932.033M |    465x |   1.123 ms |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    300x |   1.983 ms | 0.04% |   1.959 ms | 0.03% | 535.140M |    300x |   1.959 ms |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    366x |   2.087 ms | 0.05% |   2.059 ms | 0.05% | 509.149M |    366x |   2.057 ms |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    306x |   1.982 ms | 0.03% |   1.958 ms | 0.02% | 535.538M |    306x |   1.955 ms |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |    406x | 134.210 us | 0.62% | 107.449 us | 0.63% |   9.759G |  14826x |  99.123 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    352x | 126.088 us | 0.64% | 102.444 us | 0.52% |  10.236G |  15417x |  94.199 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    302x | 136.332 us | 0.66% | 109.378 us | 0.62% |   9.587G |  14145x | 103.444 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    442x | 126.029 us | 0.71% | 102.409 us | 0.47% |  10.239G |  15573x |  94.267 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    596x | 146.885 us | 0.71% | 119.717 us | 0.77% |   8.759G |  12741x | 114.608 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    306x | 125.739 us | 0.59% | 102.136 us | 0.52% |  10.266G |  15732x |  94.141 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    308x | 156.185 us | 0.74% | 129.234 us | 0.78% |   8.114G |  11859x | 124.581 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    324x | 125.671 us | 0.60% | 102.116 us | 0.50% |  10.268G |  15573x |  94.079 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    350x | 177.363 us | 0.56% | 150.528 us | 0.58% |   6.966G |   3472x | 144.714 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    302x | 125.625 us | 0.43% | 102.081 us | 0.52% |  10.272G |  15732x |  94.068 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    374x | 202.517 us | 0.60% | 175.556 us | 0.64% |   5.973G |   2970x | 168.576 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |    304x | 125.753 us | 0.70% | 102.130 us | 0.49% |  10.267G |  15732x |  94.067 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    402x | 235.806 us | 0.47% | 208.713 us | 0.44% |   5.024G |   2531x | 200.227 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    324x | 125.628 us | 0.55% | 102.021 us | 0.52% |  10.278G |  15732x |  94.058 us |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    536x | 134.360 us | 0.53% | 107.738 us | 0.61% |   9.733G |  14685x |  99.392 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |    468x | 122.235 us | 0.60% |  98.674 us | 0.59% |  10.627G |  16401x |  89.623 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    326x | 295.060 us | 0.24% | 267.871 us | 0.29% |   3.914G |   1932x | 263.988 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    436x |   1.387 ms | 0.94% |   1.363 ms | 0.96% | 769.389M |    436x |   1.360 ms |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    412x | 377.690 us | 0.26% | 350.511 us | 0.29% |   2.992G |   1464x | 350.467 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    356x |   3.255 ms | 0.32% |   3.231 ms | 0.32% | 324.522M |    356x |   3.227 ms |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    302x | 527.580 us | 0.19% | 500.302 us | 0.21% |   2.096G |   1032x | 503.380 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    386x |   3.689 ms | 0.45% |   3.665 ms | 0.45% | 286.119M |    386x |   3.655 ms |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    364x |   1.128 ms | 0.29% |   1.100 ms | 0.30% | 952.919M |    474x |   1.106 ms |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    380x |   3.740 ms | 0.51% |   3.716 ms | 0.51% | 282.151M |    380x |   3.710 ms |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    630x |   2.140 ms | 0.55% |   2.113 ms | 0.55% | 496.309M |    630x |   2.121 ms |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    494x |   3.822 ms | 0.48% |   3.797 ms | 0.48% | 276.136M |    494x |   3.805 ms |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    358x |   4.024 ms | 0.34% |   3.996 ms | 0.34% | 262.376M |    358x |   3.995 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    190x |   3.853 ms | 0.44% |   3.829 ms | 0.45% | 273.883M |    190x |   3.835 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |  SoftFloat_Inline |   1048576 |    318x | 134.803 us | 0.64% | 108.003 us | 0.58% |   9.709G |  14544x |  99.470 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |    302x | 118.170 us | 0.63% |  94.500 us | 0.51% |  11.096G |  16944x |  86.157 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    326x | 289.300 us | 0.36% | 262.030 us | 0.35% |   4.002G |   1976x | 257.976 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    342x |   1.216 ms | 0.60% |   1.192 ms | 0.61% | 879.771M |    442x |   1.187 ms |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |    356x | 395.955 us | 0.52% | 368.409 us | 0.31% |   2.846G |   1408x | 367.425 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    364x |   2.828 ms | 0.27% |   2.804 ms | 0.27% | 373.971M |    364x |   2.803 ms |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    342x | 540.749 us | 0.22% | 513.518 us | 0.21% |   2.042G |   1011x | 511.537 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    348x |   3.275 ms | 0.18% |   3.251 ms | 0.18% | 322.566M |    348x |   3.250 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    330x |   1.115 ms | 0.17% |   1.087 ms | 0.18% | 964.543M |    481x |   1.085 ms |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    310x |   3.512 ms | 0.07% |   3.488 ms | 0.07% | 300.648M |    310x |   3.486 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |    322x |   2.115 ms | 0.21% |   2.087 ms | 0.21% | 502.407M |    322x |   2.085 ms |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    372x |   3.615 ms | 0.06% |   3.591 ms | 0.05% | 292.026M |    372x |   3.590 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    420x |   3.988 ms | 0.25% |   3.960 ms | 0.25% | 264.802M |    420x |   3.964 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    412x |   3.706 ms | 0.47% |   3.682 ms | 0.47% | 284.814M |    412x |   3.687 ms |       100.00% |           0 |    PASS |
