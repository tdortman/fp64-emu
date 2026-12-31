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
Run:  [1/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041209ms GPU, 0.054930ms CPU, 0.03s total GPU, 0.07s total wall, 656x 
Pass: Batch: 0.008876ms GPU, 0.92s total GPU, 0.92s total wall, 103659x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041220ms GPU, 0.054965ms CPU, 0.01s total GPU, 0.03s total wall, 244x 
Pass: Batch: 0.008918ms GPU, 0.88s total GPU, 0.88s total wall, 98289x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041236ms GPU, 0.055218ms CPU, 0.02s total GPU, 0.06s total wall, 530x 
Pass: Batch: 0.008678ms GPU, 0.85s total GPU, 0.85s total wall, 97899x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.498449ms GPU, 0.512039ms CPU, 0.15s total GPU, 0.18s total wall, 310x 
Pass: Batch: 0.458192ms GPU, 0.52s total GPU, 0.52s total wall, 1137x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.385201ms GPU, 0.398935ms CPU, 0.14s total GPU, 0.18s total wall, 366x 
Pass: Batch: 0.348626ms GPU, 0.52s total GPU, 0.52s total wall, 1485x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.315733ms GPU, 1.329236ms CPU, 0.50s total GPU, 0.54s total wall, 382x 
Pass: Batch: 1.309199ms GPU, 0.52s total GPU, 0.52s total wall, 400x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.610138ms GPU, 0.623920ms CPU, 0.30s total GPU, 0.33s total wall, 484x 
Pass: Batch: 0.570143ms GPU, 0.52s total GPU, 0.52s total wall, 912x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.614158ms GPU, 0.627186ms CPU, 0.22s total GPU, 0.25s total wall, 364x 
Pass: Batch: 0.571849ms GPU, 0.52s total GPU, 0.52s total wall, 908x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.614439ms GPU, 0.627708ms CPU, 0.19s total GPU, 0.21s total wall, 314x 
Pass: Batch: 0.571095ms GPU, 0.52s total GPU, 0.52s total wall, 911x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.829369ms GPU, 0.842532ms CPU, 0.36s total GPU, 0.39s total wall, 434x 
Pass: Batch: 0.813662ms GPU, 0.52s total GPU, 0.52s total wall, 637x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.829542ms GPU, 0.843241ms CPU, 0.30s total GPU, 0.32s total wall, 360x 
Pass: Batch: 0.812551ms GPU, 0.52s total GPU, 0.52s total wall, 641x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.825416ms GPU, 0.838570ms CPU, 0.31s total GPU, 0.33s total wall, 372x 
Pass: Batch: 0.808099ms GPU, 0.52s total GPU, 0.52s total wall, 646x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.447402ms GPU, 0.460518ms CPU, 0.15s total GPU, 0.17s total wall, 330x 
Pass: Batch: 0.415733ms GPU, 0.52s total GPU, 0.52s total wall, 1244x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.448737ms GPU, 0.462248ms CPU, 0.20s total GPU, 0.23s total wall, 456x 
Pass: Batch: 0.415471ms GPU, 0.52s total GPU, 0.52s total wall, 1248x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.446973ms GPU, 0.460484ms CPU, 0.19s total GPU, 0.21s total wall, 414x 
Pass: Batch: 0.410892ms GPU, 0.52s total GPU, 0.52s total wall, 1258x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.806156ms GPU, 0.819269ms CPU, 0.27s total GPU, 0.29s total wall, 336x 
Pass: Batch: 0.786127ms GPU, 0.52s total GPU, 0.52s total wall, 664x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.805527ms GPU, 0.819056ms CPU, 0.36s total GPU, 0.39s total wall, 448x 
Pass: Batch: 0.785140ms GPU, 0.52s total GPU, 0.52s total wall, 662x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.802945ms GPU, 0.816100ms CPU, 0.35s total GPU, 0.37s total wall, 430x 
Pass: Batch: 0.783973ms GPU, 0.52s total GPU, 0.52s total wall, 668x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.005202ms GPU, 1.018472ms CPU, 0.51s total GPU, 0.54s total wall, 504x 
Pass: Batch: 0.915615ms GPU, 0.52s total GPU, 0.52s total wall, 568x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.010268ms GPU, 1.023521ms CPU, 0.33s total GPU, 0.35s total wall, 322x 
Pass: Batch: 0.916165ms GPU, 0.52s total GPU, 0.52s total wall, 568x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.060216ms GPU, 1.073421ms CPU, 0.34s total GPU, 0.35s total wall, 316x 
Pass: Batch: 0.966402ms GPU, 0.52s total GPU, 0.52s total wall, 540x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.988602ms GPU, 1.001619ms CPU, 0.43s total GPU, 0.46s total wall, 436x 
Pass: Batch: 0.985263ms GPU, 0.52s total GPU, 0.52s total wall, 528x
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.989304ms GPU, 1.002726ms CPU, 0.32s total GPU, 0.34s total wall, 324x 
Pass: Batch: 0.984731ms GPU, 0.52s total GPU, 0.52s total wall, 530x
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.042623ms GPU, 1.055739ms CPU, 0.34s total GPU, 0.36s total wall, 322x 
Pass: Batch: 1.034060ms GPU, 0.52s total GPU, 0.52s total wall, 505x
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.531527ms GPU, 0.544800ms CPU, 0.22s total GPU, 0.24s total wall, 406x 
Pass: Batch: 0.492979ms GPU, 0.52s total GPU, 0.52s total wall, 1053x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.532300ms GPU, 0.545343ms CPU, 0.21s total GPU, 0.23s total wall, 386x 
Pass: Batch: 0.492807ms GPU, 0.52s total GPU, 0.52s total wall, 1054x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.529199ms GPU, 0.542530ms CPU, 0.17s total GPU, 0.19s total wall, 324x 
Pass: Batch: 0.487054ms GPU, 0.52s total GPU, 0.52s total wall, 1067x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.552960ms GPU, 0.567183ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.547273ms GPU, 0.52s total GPU, 0.52s total wall, 959x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.553510ms GPU, 0.566964ms CPU, 0.19s total GPU, 0.21s total wall, 348x 
Pass: Batch: 0.548270ms GPU, 0.52s total GPU, 0.52s total wall, 955x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.537745ms GPU, 0.551082ms CPU, 0.27s total GPU, 0.31s total wall, 510x 
Pass: Batch: 0.530349ms GPU, 0.52s total GPU, 0.52s total wall, 986x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.172485ms GPU, 0.185924ms CPU, 0.07s total GPU, 0.09s total wall, 378x 
Pass: Batch: 0.168848ms GPU, 0.52s total GPU, 0.52s total wall, 3071x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.172474ms GPU, 0.185491ms CPU, 0.07s total GPU, 0.10s total wall, 414x 
Pass: Batch: 0.168550ms GPU, 0.52s total GPU, 0.52s total wall, 3077x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.174765ms GPU, 0.187993ms CPU, 0.07s total GPU, 0.09s total wall, 392x 
Pass: Batch: 0.169589ms GPU, 0.51s total GPU, 0.51s total wall, 2986x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.384846ms GPU, 0.397953ms CPU, 0.15s total GPU, 0.17s total wall, 380x 
Pass: Batch: 0.368478ms GPU, 0.52s total GPU, 0.52s total wall, 1399x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.383448ms GPU, 0.396790ms CPU, 0.16s total GPU, 0.19s total wall, 416x 
Pass: Batch: 0.368534ms GPU, 0.52s total GPU, 0.52s total wall, 1404x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.382044ms GPU, 0.395197ms CPU, 0.12s total GPU, 0.14s total wall, 308x 
Pass: Batch: 0.368284ms GPU, 0.52s total GPU, 0.52s total wall, 1421x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098307ms GPU, 0.111695ms CPU, 0.02s total GPU, 0.04s total wall, 222x 
Pass: Batch: 0.096039ms GPU, 0.52s total GPU, 0.52s total wall, 5392x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098927ms GPU, 0.111856ms CPU, 0.05s total GPU, 0.08s total wall, 498x 
Pass: Batch: 0.096400ms GPU, 0.52s total GPU, 0.52s total wall, 5343x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098304ms GPU, 0.111986ms CPU, 0.00s total GPU, 0.01s total wall, 36x 
Pass: Batch: 0.093405ms GPU, 0.51s total GPU, 0.51s total wall, 5433x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.379786ms GPU, 0.393219ms CPU, 0.14s total GPU, 0.16s total wall, 370x 
Pass: Batch: 0.365503ms GPU, 0.52s total GPU, 0.52s total wall, 1423x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.379507ms GPU, 0.392811ms CPU, 0.12s total GPU, 0.14s total wall, 320x 
Pass: Batch: 0.365569ms GPU, 0.52s total GPU, 0.52s total wall, 1421x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.379339ms GPU, 0.392346ms CPU, 0.12s total GPU, 0.14s total wall, 308x 
Pass: Batch: 0.365461ms GPU, 0.52s total GPU, 0.52s total wall, 1431x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.416391ms GPU, 0.429770ms CPU, 0.14s total GPU, 0.17s total wall, 348x 
Pass: Batch: 0.386682ms GPU, 0.53s total GPU, 0.53s total wall, 1376x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.420852ms GPU, 0.433850ms CPU, 0.14s total GPU, 0.16s total wall, 340x 
Pass: Batch: 0.387079ms GPU, 0.53s total GPU, 0.53s total wall, 1373x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.418668ms GPU, 0.431982ms CPU, 0.19s total GPU, 0.21s total wall, 442x 
Pass: Batch: 0.382684ms GPU, 0.52s total GPU, 0.52s total wall, 1358x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.571798ms GPU, 0.584951ms CPU, 0.18s total GPU, 0.20s total wall, 308x 
Pass: Batch: 0.569461ms GPU, 0.53s total GPU, 0.53s total wall, 922x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.578322ms GPU, 0.591625ms CPU, 0.22s total GPU, 0.24s total wall, 378x 
Pass: Batch: 0.569744ms GPU, 0.52s total GPU, 0.52s total wall, 915x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.568550ms GPU, 0.581638ms CPU, 0.22s total GPU, 0.24s total wall, 384x 
Pass: Batch: 0.557787ms GPU, 0.52s total GPU, 0.52s total wall, 936x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.168411ms GPU, 0.181745ms CPU, 0.06s total GPU, 0.09s total wall, 376x 
Pass: Batch: 0.168415ms GPU, 1.47s total GPU, 1.47s total wall, 8724x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.170475ms GPU, 0.183682ms CPU, 0.06s total GPU, 0.08s total wall, 354x 
Pass: Batch: 0.167694ms GPU, 0.52s total GPU, 0.52s total wall, 3077x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.168029ms GPU, 0.181650ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.162736ms GPU, 1.50s total GPU, 1.50s total wall, 9228x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.386860ms GPU, 0.400325ms CPU, 0.17s total GPU, 0.20s total wall, 438x 
Pass: Batch: 0.369945ms GPU, 0.52s total GPU, 0.52s total wall, 1394x
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.384743ms GPU, 0.398031ms CPU, 0.18s total GPU, 0.21s total wall, 466x 
Pass: Batch: 0.369888ms GPU, 0.52s total GPU, 0.52s total wall, 1399x
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.382938ms GPU, 0.395960ms CPU, 0.17s total GPU, 0.20s total wall, 450x 
Pass: Batch: 0.369780ms GPU, 0.52s total GPU, 0.52s total wall, 1409x
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.497216ms GPU, 0.510602ms CPU, 0.17s total GPU, 0.19s total wall, 334x 
Pass: Batch: 0.470793ms GPU, 0.53s total GPU, 0.53s total wall, 1128x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.503778ms GPU, 0.516864ms CPU, 0.17s total GPU, 0.19s total wall, 336x 
Pass: Batch: 0.470966ms GPU, 0.53s total GPU, 0.53s total wall, 1117x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.500376ms GPU, 0.513746ms CPU, 0.16s total GPU, 0.18s total wall, 324x 
Pass: Batch: 0.480254ms GPU, 0.52s total GPU, 0.52s total wall, 1093x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.621483ms GPU, 0.634619ms CPU, 0.33s total GPU, 0.36s total wall, 524x 
Pass: Batch: 0.614203ms GPU, 0.52s total GPU, 0.52s total wall, 847x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.619816ms GPU, 0.633625ms CPU, 0.40s total GPU, 0.44s total wall, 638x 
Pass: Batch: 0.612486ms GPU, 0.52s total GPU, 0.52s total wall, 846x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.617815ms GPU, 0.630970ms CPU, 0.31s total GPU, 0.34s total wall, 500x 
Pass: Batch: 0.610910ms GPU, 0.52s total GPU, 0.52s total wall, 855x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.593549ms GPU, 1.606866ms CPU, 0.77s total GPU, 0.81s total wall, 486x 
Pass: Batch: 1.475036ms GPU, 0.72s total GPU, 0.72s total wall, 486x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.531501ms GPU, 1.544731ms CPU, 0.60s total GPU, 0.63s total wall, 392x 
Pass: Batch: 1.404730ms GPU, 0.55s total GPU, 0.55s total wall, 392x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.471934ms GPU, 1.485555ms CPU, 0.57s total GPU, 0.59s total wall, 386x 
Pass: Batch: 1.373258ms GPU, 0.53s total GPU, 0.53s total wall, 387x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.116184ms GPU, 1.129353ms CPU, 0.49s total GPU, 0.52s total wall, 442x 
Pass: Batch: 1.111986ms GPU, 0.52s total GPU, 0.52s total wall, 471x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.004544ms GPU, 1.017927ms CPU, 0.32s total GPU, 0.34s total wall, 322x 
Pass: Batch: 0.998136ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 0.772835ms GPU, 0.785978ms CPU, 0.26s total GPU, 0.28s total wall, 330x 
Pass: Batch: 0.764638ms GPU, 0.52s total GPU, 0.52s total wall, 682x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.252024ms GPU, 1.265359ms CPU, 0.38s total GPU, 0.40s total wall, 306x 
Pass: Batch: 1.246467ms GPU, 0.52s total GPU, 0.52s total wall, 420x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.136591ms GPU, 1.149575ms CPU, 0.35s total GPU, 0.37s total wall, 306x 
Pass: Batch: 1.130520ms GPU, 0.52s total GPU, 0.52s total wall, 464x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 0.928598ms GPU, 0.941737ms CPU, 0.29s total GPU, 0.31s total wall, 314x 
Pass: Batch: 0.920378ms GPU, 0.52s total GPU, 0.52s total wall, 568x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.162101ms GPU, 1.175238ms CPU, 0.70s total GPU, 0.74s total wall, 604x 
Pass: Batch: 1.160499ms GPU, 0.70s total GPU, 0.70s total wall, 604x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.056166ms GPU, 1.069947ms CPU, 0.38s total GPU, 0.41s total wall, 364x 
Pass: Batch: 1.051974ms GPU, 0.52s total GPU, 0.52s total wall, 496x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 0.863409ms GPU, 0.876566ms CPU, 0.30s total GPU, 0.32s total wall, 344x 
Pass: Batch: 0.856243ms GPU, 0.52s total GPU, 0.52s total wall, 607x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.530254ms GPU, 0.543481ms CPU, 0.25s total GPU, 0.28s total wall, 472x 
Pass: Batch: 0.457611ms GPU, 0.52s total GPU, 0.52s total wall, 1141x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.530558ms GPU, 0.543561ms CPU, 0.17s total GPU, 0.19s total wall, 326x 
Pass: Batch: 0.456299ms GPU, 0.52s total GPU, 0.52s total wall, 1144x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.527121ms GPU, 0.540363ms CPU, 0.19s total GPU, 0.22s total wall, 368x 
Pass: Batch: 0.453308ms GPU, 0.52s total GPU, 0.52s total wall, 1149x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.494999ms GPU, 0.508345ms CPU, 0.18s total GPU, 0.20s total wall, 356x 
Pass: Batch: 0.490361ms GPU, 0.52s total GPU, 0.52s total wall, 1066x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.500651ms GPU, 0.513871ms CPU, 0.17s total GPU, 0.19s total wall, 334x 
Pass: Batch: 0.490661ms GPU, 0.52s total GPU, 0.52s total wall, 1058x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.495653ms GPU, 0.508714ms CPU, 0.19s total GPU, 0.21s total wall, 382x 
Pass: Batch: 0.483887ms GPU, 0.52s total GPU, 0.52s total wall, 1071x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.620022ms GPU, 0.633339ms CPU, 0.24s total GPU, 0.27s total wall, 392x 
Pass: Batch: 0.566180ms GPU, 0.52s total GPU, 0.52s total wall, 922x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.620029ms GPU, 0.633083ms CPU, 0.21s total GPU, 0.24s total wall, 346x 
Pass: Batch: 0.565024ms GPU, 0.52s total GPU, 0.52s total wall, 928x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.623941ms GPU, 0.637261ms CPU, 0.20s total GPU, 0.23s total wall, 328x 
Pass: Batch: 0.569126ms GPU, 0.52s total GPU, 0.52s total wall, 908x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 0.627032ms GPU, 0.640180ms CPU, 0.31s total GPU, 0.34s total wall, 492x 
Pass: Batch: 0.621806ms GPU, 0.53s total GPU, 0.53s total wall, 845x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.625260ms GPU, 0.638664ms CPU, 0.30s total GPU, 0.33s total wall, 482x 
Pass: Batch: 0.620628ms GPU, 0.52s total GPU, 0.52s total wall, 843x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.622902ms GPU, 0.636105ms CPU, 0.32s total GPU, 0.35s total wall, 508x 
Pass: Batch: 0.617983ms GPU, 0.52s total GPU, 0.52s total wall, 848x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.672676ms GPU, 0.685923ms CPU, 0.24s total GPU, 0.26s total wall, 356x 
Pass: Batch: 0.604815ms GPU, 0.52s total GPU, 0.52s total wall, 860x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.670787ms GPU, 0.683847ms CPU, 0.23s total GPU, 0.25s total wall, 336x 
Pass: Batch: 0.603042ms GPU, 0.52s total GPU, 0.52s total wall, 865x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.665360ms GPU, 0.678807ms CPU, 0.22s total GPU, 0.24s total wall, 326x 
Pass: Batch: 0.595308ms GPU, 0.52s total GPU, 0.52s total wall, 878x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.630674ms GPU, 0.644078ms CPU, 0.32s total GPU, 0.35s total wall, 502x 
Pass: Batch: 0.627595ms GPU, 0.53s total GPU, 0.53s total wall, 840x
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.629426ms GPU, 0.642773ms CPU, 0.33s total GPU, 0.37s total wall, 532x 
Pass: Batch: 0.626129ms GPU, 0.52s total GPU, 0.52s total wall, 836x
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.623805ms GPU, 0.636951ms CPU, 0.31s total GPU, 0.35s total wall, 504x 
Pass: Batch: 0.620813ms GPU, 0.53s total GPU, 0.53s total wall, 846x
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.585244ms GPU, 0.604408ms CPU, 0.20s total GPU, 0.22s total wall, 334x 
Pass: Batch: 0.580947ms GPU, 0.52s total GPU, 0.52s total wall, 900x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.583973ms GPU, 0.596935ms CPU, 0.05s total GPU, 0.05s total wall, 84x 
Pass: Batch: 0.580966ms GPU, 0.52s total GPU, 0.52s total wall, 900x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.583866ms GPU, 0.597069ms CPU, 0.12s total GPU, 0.13s total wall, 198x 
Pass: Batch: 0.580860ms GPU, 0.52s total GPU, 0.52s total wall, 899x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600269ms GPU, 0.613522ms CPU, 0.02s total GPU, 0.03s total wall, 40x 
Pass: Batch: 0.590627ms GPU, 0.52s total GPU, 0.52s total wall, 885x
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600253ms GPU, 0.613804ms CPU, 0.06s total GPU, 0.07s total wall, 108x 
Pass: Batch: 0.590656ms GPU, 0.52s total GPU, 0.52s total wall, 884x
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600037ms GPU, 0.613096ms CPU, 0.18s total GPU, 0.20s total wall, 300x 
Pass: Batch: 0.590397ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.043017ms GPU, 0.059118ms CPU, 0.02s total GPU, 0.04s total wall, 362x 
Pass: Batch: 0.018441ms GPU, 1.16s total GPU, 1.16s total wall, 62934x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.040891ms GPU, 0.054070ms CPU, 0.01s total GPU, 0.03s total wall, 304x 
Pass: Batch: 0.015491ms GPU, 1.14s total GPU, 1.14s total wall, 73863x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.049336ms GPU, 0.065301ms CPU, 0.02s total GPU, 0.05s total wall, 448x 
Pass: Batch: 0.020470ms GPU, 1.40s total GPU, 1.40s total wall, 68151x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054303ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015707ms GPU, 1.21s total GPU, 1.21s total wall, 77217x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.050745ms GPU, 0.067163ms CPU, 0.02s total GPU, 0.05s total wall, 404x 
Pass: Batch: 0.024486ms GPU, 1.42s total GPU, 1.42s total wall, 57981x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.040905ms GPU, 0.053964ms CPU, 0.01s total GPU, 0.04s total wall, 334x 
Pass: Batch: 0.015759ms GPU, 1.16s total GPU, 1.16s total wall, 73755x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.051406ms GPU, 0.067658ms CPU, 0.02s total GPU, 0.04s total wall, 340x 
Pass: Batch: 0.026638ms GPU, 1.45s total GPU, 1.45s total wall, 54399x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.055162ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015768ms GPU, 1.13s total GPU, 1.13s total wall, 71406x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.053955ms GPU, 0.069953ms CPU, 0.02s total GPU, 0.05s total wall, 416x 
Pass: Batch: 0.030705ms GPU, 1.48s total GPU, 1.48s total wall, 48231x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.040954ms GPU, 0.053970ms CPU, 0.01s total GPU, 0.04s total wall, 334x 
Pass: Batch: 0.015797ms GPU, 1.22s total GPU, 1.22s total wall, 77337x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.057304ms GPU, 0.073311ms CPU, 0.02s total GPU, 0.05s total wall, 412x 
Pass: Batch: 0.032758ms GPU, 1.43s total GPU, 1.43s total wall, 43704x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054047ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015777ms GPU, 1.19s total GPU, 1.19s total wall, 75330x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.059975ms GPU, 0.075604ms CPU, 0.03s total GPU, 0.06s total wall, 452x 
Pass: Batch: 0.034799ms GPU, 1.39s total GPU, 1.39s total wall, 39918x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054231ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015759ms GPU, 1.15s total GPU, 1.15s total wall, 72990x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.043006ms GPU, 0.059194ms CPU, 0.02s total GPU, 0.04s total wall, 388x 
Pass: Batch: 0.018441ms GPU, 1.26s total GPU, 1.26s total wall, 68244x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.040960ms GPU, 0.054970ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015542ms GPU, 1.22s total GPU, 1.22s total wall, 78195x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.059399ms GPU, 0.075388ms CPU, 0.02s total GPU, 0.05s total wall, 406x 
Pass: Batch: 0.030738ms GPU, 1.36s total GPU, 1.36s total wall, 44253x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.120013ms GPU, 0.133080ms CPU, 0.04s total GPU, 0.06s total wall, 308x 
Pass: Batch: 0.058274ms GPU, 1.12s total GPU, 1.12s total wall, 19281x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.069008ms GPU, 0.085668ms CPU, 0.03s total GPU, 0.06s total wall, 388x 
Pass: Batch: 0.045339ms GPU, 1.42s total GPU, 1.42s total wall, 31386x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.252263ms GPU, 0.265477ms CPU, 0.17s total GPU, 0.23s total wall, 668x 
Pass: Batch: 0.138611ms GPU, 1.41s total GPU, 1.41s total wall, 10143x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.083968ms GPU, 0.101223ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.063147ms GPU, 1.46s total GPU, 1.46s total wall, 23142x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.312521ms GPU, 0.325569ms CPU, 0.10s total GPU, 0.13s total wall, 316x 
Pass: Batch: 0.192724ms GPU, 0.51s total GPU, 0.51s total wall, 2655x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.132959ms GPU, 0.149089ms CPU, 0.05s total GPU, 0.08s total wall, 340x 
Pass: Batch: 0.109162ms GPU, 1.50s total GPU, 1.50s total wall, 13725x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.351258ms GPU, 0.364429ms CPU, 0.11s total GPU, 0.14s total wall, 312x 
Pass: Batch: 0.261378ms GPU, 0.53s total GPU, 0.53s total wall, 2029x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.209050ms GPU, 0.225274ms CPU, 0.07s total GPU, 0.10s total wall, 334x 
Pass: Batch: 0.184237ms GPU, 0.51s total GPU, 0.51s total wall, 2762x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.380643ms GPU, 0.393753ms CPU, 0.11s total GPU, 0.14s total wall, 302x 
Pass: Batch: 0.313103ms GPU, 0.53s total GPU, 0.53s total wall, 1685x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.367756ms GPU, 0.383871ms CPU, 0.14s total GPU, 0.18s total wall, 390x 
Pass: Batch: 0.340530ms GPU, 0.52s total GPU, 0.52s total wall, 1524x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.391700ms GPU, 0.405106ms CPU, 0.12s total GPU, 0.15s total wall, 308x 
Pass: Batch: 0.354778ms GPU, 0.52s total GPU, 0.52s total wall, 1470x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.043043ms GPU, 0.059297ms CPU, 0.01s total GPU, 0.04s total wall, 344x 
Pass: Batch: 0.018441ms GPU, 1.17s total GPU, 1.17s total wall, 63420x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.041053ms GPU, 0.054616ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.017803ms GPU, 1.20s total GPU, 1.20s total wall, 67221x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.101197ms GPU, 0.117144ms CPU, 0.05s total GPU, 0.08s total wall, 450x 
Pass: Batch: 0.071694ms GPU, 0.51s total GPU, 0.51s total wall, 7126x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.440335ms GPU, 0.453352ms CPU, 0.16s total GPU, 0.19s total wall, 366x 
Pass: Batch: 0.435954ms GPU, 0.52s total GPU, 0.52s total wall, 1190x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.131198ms GPU, 0.147363ms CPU, 0.04s total GPU, 0.06s total wall, 324x 
Pass: Batch: 0.104413ms GPU, 0.51s total GPU, 0.51s total wall, 4893x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.885100ms GPU, 0.898431ms CPU, 0.55s total GPU, 0.60s total wall, 620x 
Pass: Batch: 0.880386ms GPU, 0.55s total GPU, 0.55s total wall, 620x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.178182ms GPU, 0.194178ms CPU, 0.10s total GPU, 0.13s total wall, 548x 
Pass: Batch: 0.153461ms GPU, 0.51s total GPU, 0.51s total wall, 3318x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.937597ms GPU, 0.950670ms CPU, 0.18s total GPU, 0.19s total wall, 190x 
Pass: Batch: 0.932700ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.332030ms GPU, 0.348273ms CPU, 0.10s total GPU, 0.12s total wall, 310x 
Pass: Batch: 0.309890ms GPU, 0.52s total GPU, 0.52s total wall, 1689x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.958765ms GPU, 0.971936ms CPU, 0.31s total GPU, 0.33s total wall, 320x 
Pass: Batch: 0.952904ms GPU, 0.52s total GPU, 0.52s total wall, 548x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.567639ms GPU, 0.583783ms CPU, 0.19s total GPU, 0.22s total wall, 340x 
Pass: Batch: 0.545859ms GPU, 0.52s total GPU, 0.52s total wall, 956x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.977314ms GPU, 0.990379ms CPU, 0.39s total GPU, 0.42s total wall, 400x 
Pass: Batch: 0.973195ms GPU, 0.52s total GPU, 0.52s total wall, 536x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.069545ms GPU, 1.085571ms CPU, 0.37s total GPU, 0.40s total wall, 348x 
Pass: Batch: 1.049476ms GPU, 0.52s total GPU, 0.52s total wall, 498x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.005874ms GPU, 1.019006ms CPU, 0.41s total GPU, 0.44s total wall, 412x 
Pass: Batch: 1.004688ms GPU, 0.52s total GPU, 0.52s total wall, 518x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.043008ms GPU, 0.059845ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018442ms GPU, 1.17s total GPU, 1.17s total wall, 63585x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.040960ms GPU, 0.054762ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017808ms GPU, 1.16s total GPU, 1.16s total wall, 65094x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.124598ms GPU, 0.140643ms CPU, 0.05s total GPU, 0.08s total wall, 406x 
Pass: Batch: 0.094307ms GPU, 0.50s total GPU, 0.50s total wall, 5334x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.409719ms GPU, 0.422883ms CPU, 0.14s total GPU, 0.17s total wall, 346x 
Pass: Batch: 0.402561ms GPU, 0.52s total GPU, 0.52s total wall, 1291x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.147221ms GPU, 0.163414ms CPU, 0.06s total GPU, 0.08s total wall, 374x 
Pass: Batch: 0.120746ms GPU, 0.51s total GPU, 0.51s total wall, 4188x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.903761ms GPU, 0.917064ms CPU, 0.34s total GPU, 0.38s total wall, 380x 
Pass: Batch: 0.897696ms GPU, 0.52s total GPU, 0.52s total wall, 582x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.216470ms GPU, 0.232584ms CPU, 0.16s total GPU, 0.20s total wall, 718x 
Pass: Batch: 0.192480ms GPU, 0.51s total GPU, 0.51s total wall, 2663x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 1.055002ms GPU, 1.068150ms CPU, 0.33s total GPU, 0.36s total wall, 312x 
Pass: Batch: 1.049366ms GPU, 0.52s total GPU, 0.52s total wall, 499x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 0.395836ms GPU, 0.412090ms CPU, 0.13s total GPU, 0.15s total wall, 330x 
Pass: Batch: 0.373251ms GPU, 0.52s total GPU, 0.52s total wall, 1404x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.142128ms GPU, 1.155203ms CPU, 0.35s total GPU, 0.37s total wall, 306x 
Pass: Batch: 1.136292ms GPU, 0.52s total GPU, 0.52s total wall, 462x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 0.670788ms GPU, 0.686759ms CPU, 0.31s total GPU, 0.34s total wall, 460x 
Pass: Batch: 0.647476ms GPU, 0.52s total GPU, 0.52s total wall, 805x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 1.171727ms GPU, 1.185221ms CPU, 0.35s total GPU, 0.37s total wall, 302x 
Pass: Batch: 1.165596ms GPU, 0.52s total GPU, 0.52s total wall, 450x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.256078ms GPU, 1.272410ms CPU, 0.51s total GPU, 0.54s total wall, 406x 
Pass: Batch: 1.232683ms GPU, 0.53s total GPU, 0.53s total wall, 427x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.195943ms GPU, 1.211455ms CPU, 0.36s total GPU, 0.38s total wall, 300x 
Pass: Batch: 1.203674ms GPU, 0.53s total GPU, 0.53s total wall, 441x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.043014ms GPU, 0.059196ms CPU, 0.02s total GPU, 0.06s total wall, 496x 
Pass: Batch: 0.018441ms GPU, 1.18s total GPU, 1.18s total wall, 64161x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.040960ms GPU, 0.054333ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015549ms GPU, 1.23s total GPU, 1.23s total wall, 79200x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.139674ms GPU, 0.155569ms CPU, 0.06s total GPU, 0.10s total wall, 464x 
Pass: Batch: 0.110532ms GPU, 0.52s total GPU, 0.52s total wall, 4668x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.360353ms GPU, 0.373360ms CPU, 0.12s total GPU, 0.14s total wall, 322x 
Pass: Batch: 0.354182ms GPU, 0.52s total GPU, 0.52s total wall, 1471x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.166672ms GPU, 0.183010ms CPU, 0.06s total GPU, 0.08s total wall, 346x 
Pass: Batch: 0.140042ms GPU, 0.51s total GPU, 0.51s total wall, 3663x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.784953ms GPU, 0.798059ms CPU, 0.56s total GPU, 0.63s total wall, 716x 
Pass: Batch: 0.779138ms GPU, 0.56s total GPU, 0.56s total wall, 716x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.200800ms GPU, 0.216880ms CPU, 0.08s total GPU, 0.11s total wall, 394x 
Pass: Batch: 0.176067ms GPU, 0.52s total GPU, 0.52s total wall, 2933x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 0.918405ms GPU, 0.931771ms CPU, 0.32s total GPU, 0.35s total wall, 350x 
Pass: Batch: 0.912890ms GPU, 0.52s total GPU, 0.52s total wall, 575x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.371076ms GPU, 0.386964ms CPU, 0.13s total GPU, 0.16s total wall, 360x 
Pass: Batch: 0.347236ms GPU, 0.52s total GPU, 0.52s total wall, 1502x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.015889ms GPU, 1.029047ms CPU, 0.33s total GPU, 0.36s total wall, 328x 
Pass: Batch: 1.022761ms GPU, 0.53s total GPU, 0.53s total wall, 518x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.617153ms GPU, 0.633438ms CPU, 0.21s total GPU, 0.23s total wall, 340x 
Pass: Batch: 0.599260ms GPU, 0.53s total GPU, 0.53s total wall, 883x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.054198ms GPU, 1.067234ms CPU, 0.32s total GPU, 0.35s total wall, 306x 
Pass: Batch: 1.057841ms GPU, 0.53s total GPU, 0.53s total wall, 500x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.177421ms GPU, 1.193337ms CPU, 0.42s total GPU, 0.44s total wall, 354x 
Pass: Batch: 1.153376ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.094222ms GPU, 1.107522ms CPU, 0.62s total GPU, 0.65s total wall, 566x 
Pass: Batch: 1.092715ms GPU, 0.62s total GPU, 0.62s total wall, 566x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.043037ms GPU, 0.059066ms CPU, 0.02s total GPU, 0.05s total wall, 446x 
Pass: Batch: 0.018441ms GPU, 1.20s total GPU, 1.20s total wall, 64923x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.040960ms GPU, 0.056414ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015594ms GPU, 0.85s total GPU, 0.85s total wall, 54279x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.085847ms GPU, 0.101771ms CPU, 0.03s total GPU, 0.06s total wall, 406x 
Pass: Batch: 0.055323ms GPU, 1.43s total GPU, 1.43s total wall, 25833x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.232615ms GPU, 0.245690ms CPU, 0.07s total GPU, 0.10s total wall, 322x 
Pass: Batch: 0.225988ms GPU, 0.52s total GPU, 0.52s total wall, 2301x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.100116ms GPU, 0.116559ms CPU, 0.03s total GPU, 0.05s total wall, 310x 
Pass: Batch: 0.073371ms GPU, 0.50s total GPU, 0.50s total wall, 6824x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 0.469635ms GPU, 0.482705ms CPU, 0.14s total GPU, 0.17s total wall, 306x 
Pass: Batch: 0.460532ms GPU, 0.52s total GPU, 0.52s total wall, 1129x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.126634ms GPU, 0.143239ms CPU, 0.05s total GPU, 0.08s total wall, 424x 
Pass: Batch: 0.100936ms GPU, 1.49s total GPU, 1.49s total wall, 14751x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 0.515037ms GPU, 0.528310ms CPU, 0.20s total GPU, 0.24s total wall, 392x 
Pass: Batch: 0.504528ms GPU, 0.52s total GPU, 0.52s total wall, 1033x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.222881ms GPU, 0.238991ms CPU, 0.10s total GPU, 0.13s total wall, 436x 
Pass: Batch: 0.196425ms GPU, 0.51s total GPU, 0.51s total wall, 2584x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 0.541251ms GPU, 0.554336ms CPU, 0.18s total GPU, 0.21s total wall, 338x 
Pass: Batch: 0.537658ms GPU, 0.53s total GPU, 0.53s total wall, 981x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 0.368469ms GPU, 0.385759ms CPU, 0.13s total GPU, 0.16s total wall, 356x 
Pass: Batch: 0.346456ms GPU, 0.52s total GPU, 0.52s total wall, 1504x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 0.610119ms GPU, 0.623149ms CPU, 0.22s total GPU, 0.24s total wall, 354x 
Pass: Batch: 0.600516ms GPU, 0.52s total GPU, 0.52s total wall, 873x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 0.697629ms GPU, 0.713724ms CPU, 0.30s total GPU, 0.33s total wall, 434x 
Pass: Batch: 0.676321ms GPU, 0.52s total GPU, 0.52s total wall, 765x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 0.623466ms GPU, 0.636843ms CPU, 0.42s total GPU, 0.46s total wall, 672x 
Pass: Batch: 0.621208ms GPU, 0.52s total GPU, 0.52s total wall, 840x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.043039ms GPU, 0.058919ms CPU, 0.01s total GPU, 0.03s total wall, 304x 
Pass: Batch: 0.018441ms GPU, 1.25s total GPU, 1.25s total wall, 67776x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.040960ms GPU, 0.055225ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017791ms GPU, 1.18s total GPU, 1.18s total wall, 66408x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.086467ms GPU, 0.102587ms CPU, 0.07s total GPU, 0.12s total wall, 806x 
Pass: Batch: 0.057316ms GPU, 1.45s total GPU, 1.45s total wall, 25275x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.307967ms GPU, 0.321066ms CPU, 0.10s total GPU, 0.13s total wall, 326x 
Pass: Batch: 0.301736ms GPU, 0.52s total GPU, 0.52s total wall, 1734x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.102400ms GPU, 0.120018ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.075271ms GPU, 1.30s total GPU, 1.30s total wall, 17214x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.580652ms GPU, 0.593805ms CPU, 0.18s total GPU, 0.21s total wall, 316x 
Pass: Batch: 0.572796ms GPU, 0.52s total GPU, 0.52s total wall, 909x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.137318ms GPU, 0.154806ms CPU, 0.04s total GPU, 0.06s total wall, 302x 
Pass: Batch: 0.112197ms GPU, 0.51s total GPU, 0.51s total wall, 4512x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.609382ms GPU, 0.622478ms CPU, 0.20s total GPU, 0.23s total wall, 322x 
Pass: Batch: 0.600550ms GPU, 0.52s total GPU, 0.52s total wall, 868x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.233591ms GPU, 0.249651ms CPU, 0.07s total GPU, 0.09s total wall, 312x 
Pass: Batch: 0.208261ms GPU, 0.51s total GPU, 0.51s total wall, 2470x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.618598ms GPU, 0.631817ms CPU, 0.19s total GPU, 0.21s total wall, 302x 
Pass: Batch: 0.608062ms GPU, 0.52s total GPU, 0.52s total wall, 859x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.381255ms GPU, 0.397569ms CPU, 0.14s total GPU, 0.16s total wall, 366x 
Pass: Batch: 0.359129ms GPU, 0.52s total GPU, 0.52s total wall, 1458x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 0.640702ms GPU, 0.653739ms CPU, 0.20s total GPU, 0.23s total wall, 318x 
Pass: Batch: 0.631479ms GPU, 0.52s total GPU, 0.52s total wall, 826x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.710176ms GPU, 0.726211ms CPU, 0.27s total GPU, 0.29s total wall, 374x 
Pass: Batch: 0.690889ms GPU, 0.52s total GPU, 0.52s total wall, 754x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.657095ms GPU, 0.670093ms CPU, 0.29s total GPU, 0.32s total wall, 438x 
Pass: Batch: 0.658520ms GPU, 0.52s total GPU, 0.52s total wall, 795x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.042988ms GPU, 0.059184ms CPU, 0.02s total GPU, 0.04s total wall, 382x 
Pass: Batch: 0.018441ms GPU, 1.24s total GPU, 1.24s total wall, 67497x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.040991ms GPU, 0.054441ms CPU, 0.01s total GPU, 0.03s total wall, 316x 
Pass: Batch: 0.015532ms GPU, 1.16s total GPU, 1.16s total wall, 74646x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.076055ms GPU, 0.092087ms CPU, 0.03s total GPU, 0.06s total wall, 394x 
Pass: Batch: 0.047080ms GPU, 1.46s total GPU, 1.46s total wall, 31011x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.204365ms GPU, 0.217559ms CPU, 0.07s total GPU, 0.09s total wall, 320x 
Pass: Batch: 0.198902ms GPU, 0.52s total GPU, 0.52s total wall, 2627x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.103844ms GPU, 0.119893ms CPU, 0.04s total GPU, 0.07s total wall, 432x 
Pass: Batch: 0.076601ms GPU, 0.51s total GPU, 0.51s total wall, 6602x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.508143ms GPU, 0.521236ms CPU, 0.17s total GPU, 0.20s total wall, 326x 
Pass: Batch: 0.503822ms GPU, 0.52s total GPU, 0.52s total wall, 1028x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.131091ms GPU, 0.147080ms CPU, 0.05s total GPU, 0.08s total wall, 386x 
Pass: Batch: 0.106513ms GPU, 0.51s total GPU, 0.51s total wall, 4788x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.588611ms GPU, 0.601727ms CPU, 0.24s total GPU, 0.27s total wall, 400x 
Pass: Batch: 0.584151ms GPU, 0.52s total GPU, 0.52s total wall, 896x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.239616ms GPU, 0.255977ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.214636ms GPU, 0.52s total GPU, 0.52s total wall, 2419x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.606306ms GPU, 0.619452ms CPU, 0.03s total GPU, 0.03s total wall, 42x 
Pass: Batch: 0.601704ms GPU, 0.52s total GPU, 0.52s total wall, 869x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.401030ms GPU, 0.417080ms CPU, 0.14s total GPU, 0.16s total wall, 344x 
Pass: Batch: 0.376990ms GPU, 0.52s total GPU, 0.52s total wall, 1386x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.610304ms GPU, 0.623639ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.604951ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.728211ms GPU, 0.744336ms CPU, 0.24s total GPU, 0.26s total wall, 332x 
Pass: Batch: 0.702310ms GPU, 0.52s total GPU, 0.52s total wall, 746x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.610987ms GPU, 0.624040ms CPU, 0.26s total GPU, 0.29s total wall, 432x 
Pass: Batch: 0.605013ms GPU, 0.52s total GPU, 0.52s total wall, 864x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|--------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |        Int128_Bounded |   1048576 |    656x |  54.930 us |  6.08% |  41.209 us | 1.63% |  25.445G | 103659x |   8.876 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    244x |  54.965 us |  1.73% |  41.220 us | 1.66% |  25.439G |  98289x |   8.918 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    530x |  55.218 us |  2.08% |  41.236 us | 1.72% |  25.429G |  97899x |   8.678 us |      931956 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |    310x | 512.039 us |  0.47% | 498.449 us | 0.45% |   2.104G |   1137x | 458.192 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    366x | 398.935 us |  0.58% | 385.201 us | 0.55% |   2.722G |   1485x | 348.626 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    382x |   1.329 ms |  0.65% |   1.316 ms | 0.66% | 796.952M |    400x |   1.309 ms |      931956 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    484x | 623.920 us |  0.57% | 610.138 us | 0.58% |   1.719G |    912x | 570.143 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    364x | 627.186 us |  0.31% | 614.158 us | 0.30% |   1.707G |    908x | 571.849 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    314x | 627.708 us |  0.35% | 614.439 us | 0.33% |   1.707G |    911x | 571.095 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    434x | 842.532 us |  0.50% | 829.369 us | 0.49% |   1.264G |    637x | 813.662 us |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    360x | 843.241 us |  0.56% | 829.542 us | 0.54% |   1.264G |    641x | 812.551 us |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    372x | 838.570 us |  0.51% | 825.416 us | 0.50% |   1.270G |    646x | 808.099 us |      425368 |    FAIL |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    330x | 460.518 us |  0.35% | 447.402 us | 0.33% |   2.344G |   1244x | 415.733 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    456x | 462.248 us |  2.44% | 448.737 us | 0.40% |   2.337G |   1248x | 415.471 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    414x | 460.484 us |  0.43% | 446.973 us | 0.38% |   2.346G |   1258x | 410.892 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    336x | 819.269 us |  0.46% | 806.156 us | 0.46% |   1.301G |    664x | 786.127 us |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    448x | 819.056 us |  0.46% | 805.527 us | 0.45% |   1.302G |    662x | 785.140 us |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    430x | 816.100 us |  0.37% | 802.945 us | 0.36% |   1.306G |    668x | 783.973 us |      204580 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    504x |   1.018 ms |  0.81% |   1.005 ms | 0.83% |   1.043G |    568x | 915.615 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    322x |   1.024 ms |  0.77% |   1.010 ms | 0.65% |   1.038G |    568x | 916.165 us |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    316x |   1.073 ms |  0.55% |   1.060 ms | 0.56% | 989.021M |    540x | 966.402 us |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    436x |   1.002 ms |  0.40% | 988.602 us | 0.40% |   1.061G |    528x | 985.263 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    324x |   1.003 ms |  0.42% | 989.304 us | 0.41% |   1.060G |    530x | 984.731 us |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    322x |   1.056 ms |  0.26% |   1.043 ms | 0.25% |   1.006G |    505x |   1.034 ms |           0 |    PASS |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    406x | 544.800 us |  0.32% | 531.527 us | 0.30% |   1.973G |   1053x | 492.979 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    386x | 545.343 us |  0.37% | 532.300 us | 0.37% |   1.970G |   1054x | 492.807 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    324x | 542.530 us |  0.36% | 529.199 us | 0.35% |   1.981G |   1067x | 487.054 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |     10x | 567.183 us |  0.34% | 552.960 us | 0.00% |   1.896G |    959x | 547.273 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    348x | 566.964 us |  0.47% | 553.510 us | 0.45% |   1.894G |    955x | 548.270 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    510x | 551.082 us |  1.26% | 537.745 us | 0.57% |   1.950G |    986x | 530.349 us |         442 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    378x | 185.924 us |  0.67% | 172.485 us | 0.52% |   6.079G |   3071x | 168.848 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    414x | 185.491 us |  0.65% | 172.474 us | 0.60% |   6.080G |   3077x | 168.550 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    392x | 187.993 us |  0.69% | 174.765 us | 0.65% |   6.000G |   2986x | 169.589 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    380x | 397.953 us |  0.57% | 384.846 us | 0.56% |   2.725G |   1399x | 368.478 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    416x | 396.790 us |  0.41% | 383.448 us | 0.37% |   2.735G |   1404x | 368.534 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    308x | 395.197 us |  0.39% | 382.044 us | 0.38% |   2.745G |   1421x | 368.284 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    222x | 111.695 us |  0.67% |  98.307 us | 0.01% |  10.666G |   5392x |  96.039 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    498x | 111.856 us |  1.02% |  98.927 us | 0.95% |  10.600G |   5343x |  96.400 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |     36x | 111.986 us |  1.13% |  98.304 us | 0.01% |  10.667G |   5433x |  93.405 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    370x | 393.219 us |  0.38% | 379.786 us | 0.32% |   2.761G |   1423x | 365.503 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    320x | 392.811 us |  0.36% | 379.507 us | 0.33% |   2.763G |   1421x | 365.569 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    308x | 392.346 us |  0.33% | 379.339 us | 0.32% |   2.764G |   1431x | 365.461 us |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |    348x | 429.770 us |  1.01% | 416.391 us | 1.03% |   2.518G |   1376x | 386.682 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    340x | 433.850 us |  1.18% | 420.852 us | 1.20% |   2.492G |   1373x | 387.079 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    442x | 431.982 us |  1.11% | 418.668 us | 1.14% |   2.505G |   1358x | 382.684 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    308x | 584.951 us |  0.53% | 571.798 us | 0.53% |   1.834G |    922x | 569.461 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    378x | 591.625 us |  0.55% | 578.322 us | 0.54% |   1.813G |    915x | 569.744 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    384x | 581.638 us |  0.59% | 568.550 us | 0.60% |   1.844G |    936x | 557.787 us |      931956 |    FAIL |
|            Random | inline |              DF64_48b |   1048576 |    376x | 181.745 us |  0.65% | 168.411 us | 0.51% |   6.226G |   8724x | 168.415 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    354x | 183.682 us |  0.59% | 170.475 us | 0.52% |   6.151G |   3077x | 167.694 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |     22x | 181.650 us |  0.44% | 168.029 us | 0.26% |   6.240G |   9228x | 162.736 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    438x | 400.325 us |  1.30% | 386.860 us | 0.67% |   2.710G |   1394x | 369.945 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    466x | 398.031 us |  0.49% | 384.743 us | 0.46% |   2.725G |   1399x | 369.888 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    450x | 395.960 us |  0.42% | 382.938 us | 0.43% |   2.738G |   1409x | 369.780 us |      931956 |    FAIL |
|            Random | inline |            uFP64_fast |   1048576 |    334x | 510.602 us |  1.13% | 497.216 us | 1.16% |   2.109G |   1128x | 470.793 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    336x | 516.864 us |  1.05% | 503.778 us | 1.06% |   2.081G |   1117x | 470.966 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    324x | 513.746 us |  1.95% | 500.376 us | 1.98% |   2.096G |   1093x | 480.254 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    524x | 634.619 us |  0.63% | 621.483 us | 0.64% |   1.687G |    847x | 614.203 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    638x | 633.625 us |  1.20% | 619.816 us | 0.65% |   1.692G |    846x | 612.486 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    500x | 630.970 us |  0.65% | 617.815 us | 0.59% |   1.697G |    855x | 610.910 us |           0 |    PASS |
|            Random | inline |      SoftFloat_Inline |   1048576 |    486x |   1.607 ms |  0.88% |   1.594 ms | 0.89% | 658.013M |    486x |   1.475 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    392x |   1.545 ms |  1.11% |   1.532 ms | 1.12% | 684.672M |    392x |   1.405 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    386x |   1.486 ms |  1.30% |   1.472 ms | 1.31% | 712.380M |    387x |   1.373 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    442x |   1.129 ms |  0.50% |   1.116 ms | 0.50% | 939.430M |    471x |   1.112 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    322x |   1.018 ms |  0.29% |   1.005 ms | 0.30% |   1.044G |    524x | 998.136 us |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    330x | 785.978 us |  0.41% | 772.835 us | 0.41% |   1.357G |    682x | 764.638 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    306x |   1.265 ms |  0.29% |   1.252 ms | 0.28% | 837.505M |    420x |   1.246 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    306x |   1.150 ms |  0.24% |   1.137 ms | 0.23% | 922.562M |    464x |   1.131 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    314x | 941.737 us |  0.13% | 928.598 us | 0.12% |   1.129G |    568x | 920.378 us |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    604x |   1.175 ms |  0.40% |   1.162 ms | 0.37% | 902.310M |    604x |   1.160 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    364x |   1.070 ms |  0.24% |   1.056 ms | 0.21% | 992.814M |    496x |   1.052 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    344x | 876.566 us |  0.25% | 863.409 us | 0.23% |   1.214G |    607x | 856.243 us |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    472x | 543.481 us |  0.32% | 530.254 us | 0.33% |   1.977G |   1141x | 457.611 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    326x | 543.561 us |  0.36% | 530.558 us | 0.34% |   1.976G |   1144x | 456.299 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    368x | 540.363 us |  0.29% | 527.121 us | 0.25% |   1.989G |   1149x | 453.308 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    356x | 508.345 us |  0.45% | 494.999 us | 0.41% |   2.118G |   1066x | 490.361 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    334x | 513.871 us |  0.48% | 500.651 us | 0.46% |   2.094G |   1058x | 490.661 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    382x | 508.714 us |  0.46% | 495.653 us | 0.46% |   2.116G |   1071x | 483.887 us |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    392x | 633.339 us |  0.88% | 620.022 us | 0.89% |   1.691G |    922x | 566.180 us |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    346x | 633.083 us |  0.80% | 620.029 us | 0.82% |   1.691G |    928x | 565.024 us |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    328x | 637.261 us |  0.80% | 623.941 us | 0.79% |   1.681G |    908x | 569.126 us |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    492x | 640.180 us |  0.68% | 627.032 us | 0.68% |   1.672G |    845x | 621.806 us |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    482x | 638.664 us |  0.66% | 625.260 us | 0.67% |   1.677G |    843x | 620.628 us |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    508x | 636.105 us |  0.62% | 622.902 us | 0.62% |   1.683G |    848x | 617.983 us |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |    356x | 685.923 us |  0.55% | 672.676 us | 0.56% |   1.559G |    860x | 604.815 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    336x | 683.847 us |  0.60% | 670.787 us | 0.60% |   1.563G |    865x | 603.042 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    326x | 678.807 us |  0.68% | 665.360 us | 0.68% |   1.576G |    878x | 595.308 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    502x | 644.078 us |  1.05% | 630.674 us | 0.77% |   1.663G |    840x | 627.595 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    532x | 642.773 us |  0.63% | 629.426 us | 0.63% |   1.666G |    836x | 626.129 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    504x | 636.951 us |  0.61% | 623.805 us | 0.62% |   1.681G |    846x | 620.813 us |           0 |    PASS |
|            Random | inline |           Native_FP64 |   1048576 |    334x | 604.408 us | 12.60% | 585.244 us | 0.47% |   1.792G |    900x | 580.947 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |     84x | 596.935 us |  0.15% | 583.973 us | 0.12% |   1.796G |    900x | 580.966 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |    198x | 597.069 us |  0.14% | 583.866 us | 0.10% |   1.796G |    899x | 580.860 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |     40x | 613.522 us |  0.21% | 600.269 us | 0.10% |   1.747G |    885x | 590.627 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    108x | 613.804 us |  0.16% | 600.253 us | 0.10% |   1.747G |    884x | 590.656 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    300x | 613.096 us |  0.14% | 600.037 us | 0.10% |   1.748G |    887x | 590.397 us |           0 |    PASS |

## bench_orient2d_filtered

### [0] NVIDIA GeForce RTX 5090

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |    Int128_Bounded |   1048576 |    362x |  59.118 us | 1.82% |  43.017 us | 0.81% |  24.376G |  62934x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    304x |  54.070 us | 1.70% |  40.891 us | 1.57% |  25.643G |  73863x |  15.491 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    448x |  65.301 us | 1.85% |  49.336 us | 1.28% |  21.254G |  68151x |  20.470 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |     10x |  54.303 us | 1.57% |  40.960 us | 0.00% |  25.600G |  77217x |  15.707 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    404x |  67.163 us | 1.98% |  50.745 us | 1.67% |  20.664G |  57981x |  24.486 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    334x |  53.964 us | 1.57% |  40.905 us | 1.12% |  25.634G |  73755x |  15.759 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    340x |  67.658 us | 1.92% |  51.406 us | 1.36% |  20.398G |  54399x |  26.638 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |     10x |  55.162 us | 1.36% |  40.960 us | 0.00% |  25.600G |  71406x |  15.768 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    416x |  69.953 us | 1.91% |  53.955 us | 1.85% |  19.434G |  48231x |  30.705 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    334x |  53.970 us | 1.41% |  40.954 us | 1.31% |  25.604G |  77337x |  15.797 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    412x |  73.311 us | 1.67% |  57.304 us | 0.94% |  18.299G |  43704x |  32.758 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |     10x |  54.047 us | 0.87% |  40.960 us | 0.00% |  25.600G |  75330x |  15.777 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    452x |  75.604 us | 1.69% |  59.975 us | 1.62% |  17.484G |  39918x |  34.799 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |     10x |  54.231 us | 0.93% |  40.960 us | 0.00% |  25.600G |  72990x |  15.759 us |       100.00% |           0 |    PASS |
|    compact |       0% |    FP32_Expansion |   1048576 |    388x |  59.194 us | 3.11% |  43.006 us | 0.81% |  24.382G |  68244x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |     10x |  54.970 us | 1.80% |  40.960 us | 0.00% |  25.600G |  78195x |  15.542 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    406x |  75.388 us | 1.98% |  59.399 us | 1.87% |  17.653G |  44253x |  30.738 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    308x | 133.080 us | 1.27% | 120.013 us | 1.31% |   8.737G |  19281x |  58.274 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    388x |  85.668 us | 1.95% |  69.008 us | 1.76% |  15.195G |  31386x |  45.339 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    668x | 265.477 us | 1.36% | 252.263 us | 0.71% |   4.157G |  10143x | 138.611 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |     10x | 101.223 us | 0.92% |  83.968 us | 0.00% |  12.488G |  23142x |  63.147 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    316x | 325.569 us | 0.56% | 312.521 us | 0.55% |   3.355G |   2655x | 192.724 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    340x | 149.089 us | 1.14% | 132.959 us | 1.07% |   7.886G |  13725x | 109.162 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    312x | 364.429 us | 0.51% | 351.258 us | 0.50% |   2.985G |   2029x | 261.378 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    334x | 225.274 us | 2.41% | 209.050 us | 0.78% |   5.016G |   2762x | 184.237 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    302x | 393.753 us | 0.51% | 380.643 us | 0.48% |   2.755G |   1685x | 313.103 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    390x | 383.871 us | 0.60% | 367.756 us | 0.57% |   2.851G |   1524x | 340.530 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    308x | 405.106 us | 1.63% | 391.700 us | 0.56% |   2.677G |   1470x | 354.778 us |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    344x |  59.297 us | 1.87% |  43.043 us | 0.98% |  24.361G |  63420x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |     22x |  54.616 us | 1.29% |  41.053 us | 1.06% |  25.542G |  67221x |  17.803 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    450x | 117.144 us | 1.20% | 101.197 us | 0.99% |  10.362G |   7126x |  71.694 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    366x | 453.352 us | 0.96% | 440.335 us | 0.98% |   2.381G |   1190x | 435.954 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    324x | 147.363 us | 3.80% | 131.198 us | 0.44% |   7.992G |   4893x | 104.413 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    620x | 898.431 us | 0.76% | 885.100 us | 0.50% |   1.185G |    620x | 880.386 us |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    548x | 194.178 us | 0.56% | 178.182 us | 0.28% |   5.885G |   3318x | 153.461 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    190x | 950.670 us | 0.15% | 937.597 us | 0.14% |   1.118G |    562x | 932.700 us |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    310x | 348.273 us | 0.37% | 332.030 us | 0.22% |   3.158G |   1689x | 309.890 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    320x | 971.936 us | 0.46% | 958.765 us | 0.45% |   1.094G |    548x | 952.904 us |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    340x | 583.783 us | 0.37% | 567.639 us | 0.36% |   1.847G |    956x | 545.859 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    400x | 990.379 us | 0.47% | 977.314 us | 0.47% |   1.073G |    536x | 973.195 us |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    348x |   1.086 ms | 0.25% |   1.070 ms | 0.23% | 980.394M |    498x |   1.049 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    412x |   1.019 ms | 0.46% |   1.006 ms | 0.46% |   1.042G |    518x |   1.005 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |  SoftFloat_Inline |   1048576 |     10x |  59.845 us | 1.87% |  43.008 us | 0.00% |  24.381G |  63585x |  18.442 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |     10x |  54.762 us | 1.70% |  40.960 us | 0.00% |  25.600G |  65094x |  17.808 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    406x | 140.643 us | 0.85% | 124.598 us | 0.58% |   8.416G |   5334x |  94.307 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    346x | 422.883 us | 0.78% | 409.719 us | 0.80% |   2.559G |   1291x | 402.561 us |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |    374x | 163.414 us | 0.76% | 147.221 us | 0.53% |   7.122G |   4188x | 120.746 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    380x | 917.064 us | 0.49% | 903.761 us | 0.41% |   1.160G |    582x | 897.696 us |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    718x | 232.584 us | 0.58% | 216.470 us | 0.43% |   4.844G |   2663x | 192.480 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    312x |   1.068 ms | 0.19% |   1.055 ms | 0.18% | 993.909M |    499x |   1.049 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    330x | 412.090 us | 0.37% | 395.836 us | 0.27% |   2.649G |   1404x | 373.251 us |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    306x |   1.155 ms | 0.13% |   1.142 ms | 0.11% | 918.089M |    462x |   1.136 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |    460x | 686.759 us | 0.26% | 670.788 us | 0.21% |   1.563G |    805x | 647.476 us |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    302x |   1.185 ms | 0.62% |   1.172 ms | 0.12% | 894.898M |    450x |   1.166 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    406x |   1.272 ms | 0.31% |   1.256 ms | 0.30% | 834.802M |    427x |   1.233 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    300x |   1.211 ms | 3.45% |   1.196 ms | 0.14% | 876.777M |    441x |   1.204 ms |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    496x |  59.196 us | 2.01% |  43.014 us | 0.90% |  24.378G |  64161x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |     10x |  54.333 us | 0.84% |  40.960 us | 0.00% |  25.600G |  79200x |  15.549 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    464x | 155.569 us | 0.88% | 139.674 us | 0.61% |   7.507G |   4668x | 110.532 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    322x | 373.360 us | 1.43% | 360.353 us | 1.46% |   2.910G |   1471x | 354.182 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    346x | 183.010 us | 1.12% | 166.672 us | 0.62% |   6.291G |   3663x | 140.042 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    716x | 798.059 us | 0.54% | 784.953 us | 0.54% |   1.336G |    716x | 779.138 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    394x | 216.880 us | 0.60% | 200.800 us | 0.38% |   5.222G |   2933x | 176.067 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    350x | 931.771 us | 0.74% | 918.405 us | 0.28% |   1.142G |    575x | 912.890 us |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    360x | 386.964 us | 0.36% | 371.076 us | 0.27% |   2.826G |   1502x | 347.236 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    328x |   1.029 ms | 0.20% |   1.016 ms | 0.16% |   1.032G |    518x |   1.023 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    340x | 633.438 us | 0.49% | 617.153 us | 0.46% |   1.699G |    883x | 599.260 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    306x |   1.067 ms | 0.30% |   1.054 ms | 0.30% | 994.667M |    500x |   1.058 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    354x |   1.193 ms | 0.20% |   1.177 ms | 0.18% | 890.570M |    454x |   1.153 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    566x |   1.108 ms | 0.44% |   1.094 ms | 0.43% | 958.285M |    566x |   1.093 ms |       100.00% |           0 |    PASS |
|    compact |       0% |      uFP64_native |   1048576 |    446x |  59.066 us | 1.68% |  43.037 us | 0.94% |  24.364G |  64923x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |     10x |  56.414 us | 2.50% |  40.960 us | 0.00% |  25.600G |  54279x |  15.594 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    406x | 101.771 us | 1.02% |  85.847 us | 0.62% |  12.215G |  25833x |  55.323 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    322x | 245.690 us | 1.22% | 232.615 us | 1.26% |   4.508G |   2301x | 225.988 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    310x | 116.559 us | 1.05% | 100.116 us | 0.64% |  10.474G |   6824x |  73.371 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    306x | 482.705 us | 0.46% | 469.635 us | 0.47% |   2.233G |   1129x | 460.532 us |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    424x | 143.239 us | 7.33% | 126.634 us | 0.69% |   8.280G |  14751x | 100.936 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    392x | 528.310 us | 0.29% | 515.037 us | 0.24% |   2.036G |   1033x | 504.528 us |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    436x | 238.991 us | 1.92% | 222.881 us | 1.98% |   4.705G |   2584x | 196.425 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    338x | 554.336 us | 0.35% | 541.251 us | 0.34% |   1.937G |    981x | 537.658 us |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    356x | 385.759 us | 0.71% | 368.469 us | 0.69% |   2.846G |   1504x | 346.456 us |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    354x | 623.149 us | 0.51% | 610.119 us | 0.52% |   1.719G |    873x | 600.516 us |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    434x | 713.724 us | 0.86% | 697.629 us | 0.84% |   1.503G |    765x | 676.321 us |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    672x | 636.843 us | 1.30% | 623.466 us | 0.82% |   1.682G |    840x | 621.208 us |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    304x |  58.919 us | 1.64% |  43.039 us | 0.91% |  24.364G |  67776x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |     10x |  55.225 us | 2.62% |  40.960 us | 0.00% |  25.600G |  66408x |  17.791 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    806x | 102.587 us | 1.28% |  86.467 us | 1.03% |  12.127G |  25275x |  57.316 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    326x | 321.066 us | 0.87% | 307.967 us | 0.90% |   3.405G |   1734x | 301.736 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |     10x | 120.018 us | 0.61% | 102.400 us | 0.00% |  10.240G |  17214x |  75.271 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    316x | 593.805 us | 0.42% | 580.652 us | 0.41% |   1.806G |    909x | 572.796 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    302x | 154.806 us | 0.86% | 137.318 us | 0.40% |   7.636G |   4512x | 112.197 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    322x | 622.478 us | 0.23% | 609.382 us | 0.20% |   1.721G |    868x | 600.550 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    312x | 249.651 us | 0.49% | 233.591 us | 0.31% |   4.489G |   2470x | 208.261 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    302x | 631.817 us | 0.20% | 618.598 us | 0.16% |   1.695G |    859x | 608.062 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    366x | 397.569 us | 0.52% | 381.255 us | 0.40% |   2.750G |   1458x | 359.129 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    318x | 653.739 us | 0.45% | 640.702 us | 0.43% |   1.637G |    826x | 631.479 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    374x | 726.211 us | 0.56% | 710.176 us | 0.37% |   1.477G |    754x | 690.889 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    438x | 670.093 us | 0.51% | 657.095 us | 0.52% |   1.596G |    795x | 658.520 us |       100.00% |           0 |    PASS |
|    compact |       0% |       Native_FP64 |   1048576 |    382x |  59.184 us | 1.91% |  42.988 us | 0.87% |  24.392G |  67497x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |    316x |  54.441 us | 1.38% |  40.991 us | 0.84% |  25.580G |  74646x |  15.532 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    394x |  92.087 us | 1.37% |  76.055 us | 0.96% |  13.787G |  31011x |  47.080 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    320x | 217.559 us | 2.14% | 204.365 us | 2.22% |   5.131G |   2627x | 198.902 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    432x | 119.893 us | 1.18% | 103.844 us | 0.88% |  10.098G |   6602x |  76.601 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    326x | 521.236 us | 0.81% | 508.143 us | 0.82% |   2.064G |   1028x | 503.822 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    386x | 147.080 us | 0.75% | 131.091 us | 0.33% |   7.999G |   4788x | 106.513 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    400x | 601.727 us | 0.42% | 588.611 us | 0.40% |   1.781G |    896x | 584.151 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |     10x | 255.977 us | 0.35% | 239.616 us | 0.00% |   4.376G |   2419x | 214.636 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |     42x | 619.452 us | 0.10% | 606.306 us | 0.07% |   1.729G |    869x | 601.704 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    344x | 417.080 us | 0.33% | 401.030 us | 0.20% |   2.615G |   1386x | 376.990 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |     10x | 623.639 us | 0.07% | 610.304 us | 0.00% |   1.718G |    863x | 604.951 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    332x | 744.336 us | 0.19% | 728.211 us | 0.14% |   1.440G |    746x | 702.310 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    432x | 624.040 us | 0.18% | 610.987 us | 0.16% |   1.716G |    864x | 605.013 us |       100.00% |           0 |    PASS |
