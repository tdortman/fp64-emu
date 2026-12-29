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
Pass: Cold: 0.040960ms GPU, 0.056429ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.008869ms GPU, 0.90s total GPU, 0.90s total wall, 101526x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041220ms GPU, 0.056069ms CPU, 0.02s total GPU, 0.05s total wall, 408x 
Pass: Batch: 0.008915ms GPU, 0.89s total GPU, 0.89s total wall, 99480x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041257ms GPU, 0.055879ms CPU, 0.01s total GPU, 0.04s total wall, 324x 
Pass: Batch: 0.008674ms GPU, 0.80s total GPU, 0.80s total wall, 92748x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.498461ms GPU, 0.512722ms CPU, 0.23s total GPU, 0.27s total wall, 460x 
Pass: Batch: 0.458258ms GPU, 0.52s total GPU, 0.52s total wall, 1143x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.385345ms GPU, 0.399411ms CPU, 0.13s total GPU, 0.16s total wall, 332x 
Pass: Batch: 0.348764ms GPU, 0.52s total GPU, 0.52s total wall, 1488x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.314697ms GPU, 1.329057ms CPU, 0.50s total GPU, 0.54s total wall, 378x 
Pass: Batch: 1.309137ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.610137ms GPU, 0.624086ms CPU, 0.29s total GPU, 0.32s total wall, 478x 
Pass: Batch: 0.570126ms GPU, 0.52s total GPU, 0.52s total wall, 911x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.614070ms GPU, 0.628041ms CPU, 0.19s total GPU, 0.21s total wall, 312x 
Pass: Batch: 0.571660ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.613914ms GPU, 0.627784ms CPU, 0.26s total GPU, 0.29s total wall, 426x 
Pass: Batch: 0.570402ms GPU, 0.52s total GPU, 0.52s total wall, 908x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.827927ms GPU, 0.841671ms CPU, 0.26s total GPU, 0.28s total wall, 318x 
Pass: Batch: 0.813069ms GPU, 0.52s total GPU, 0.52s total wall, 640x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.829116ms GPU, 0.842867ms CPU, 0.30s total GPU, 0.32s total wall, 360x 
Pass: Batch: 0.812163ms GPU, 0.52s total GPU, 0.52s total wall, 639x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.825102ms GPU, 0.838938ms CPU, 0.28s total GPU, 0.30s total wall, 342x 
Pass: Batch: 0.807043ms GPU, 0.52s total GPU, 0.52s total wall, 643x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.447221ms GPU, 0.460834ms CPU, 0.15s total GPU, 0.17s total wall, 332x 
Pass: Batch: 0.415419ms GPU, 0.52s total GPU, 0.52s total wall, 1247x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.447578ms GPU, 0.461247ms CPU, 0.18s total GPU, 0.20s total wall, 396x 
Pass: Batch: 0.415254ms GPU, 0.52s total GPU, 0.52s total wall, 1248x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.446667ms GPU, 0.460365ms CPU, 0.15s total GPU, 0.17s total wall, 326x 
Pass: Batch: 0.410873ms GPU, 0.51s total GPU, 0.51s total wall, 1253x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.805727ms GPU, 0.819523ms CPU, 0.32s total GPU, 0.34s total wall, 394x 
Pass: Batch: 0.785513ms GPU, 0.52s total GPU, 0.52s total wall, 663x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.805077ms GPU, 0.818996ms CPU, 0.26s total GPU, 0.28s total wall, 318x 
Pass: Batch: 0.784803ms GPU, 0.52s total GPU, 0.52s total wall, 664x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.802950ms GPU, 0.816576ms CPU, 0.24s total GPU, 0.26s total wall, 302x 
Pass: Batch: 0.784124ms GPU, 0.52s total GPU, 0.52s total wall, 666x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.004722ms GPU, 1.018270ms CPU, 0.46s total GPU, 0.49s total wall, 456x 
Pass: Batch: 0.915259ms GPU, 0.52s total GPU, 0.52s total wall, 568x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.009680ms GPU, 1.023279ms CPU, 0.38s total GPU, 0.40s total wall, 374x 
Pass: Batch: 0.915850ms GPU, 0.52s total GPU, 0.52s total wall, 566x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.059840ms GPU, 1.073505ms CPU, 0.33s total GPU, 0.35s total wall, 316x 
Pass: Batch: 0.966021ms GPU, 0.52s total GPU, 0.52s total wall, 539x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.987383ms GPU, 1.001254ms CPU, 0.43s total GPU, 0.46s total wall, 440x 
Pass: Batch: 0.984529ms GPU, 0.52s total GPU, 0.52s total wall, 529x
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.989156ms GPU, 1.002783ms CPU, 0.37s total GPU, 0.39s total wall, 372x 
Pass: Batch: 0.984453ms GPU, 0.52s total GPU, 0.52s total wall, 529x
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.041629ms GPU, 1.055389ms CPU, 0.32s total GPU, 0.34s total wall, 306x 
Pass: Batch: 1.033940ms GPU, 0.52s total GPU, 0.52s total wall, 505x
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.531525ms GPU, 0.544991ms CPU, 0.22s total GPU, 0.25s total wall, 418x 
Pass: Batch: 0.492957ms GPU, 0.52s total GPU, 0.52s total wall, 1054x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.531549ms GPU, 0.545031ms CPU, 0.17s total GPU, 0.19s total wall, 318x 
Pass: Batch: 0.492807ms GPU, 0.52s total GPU, 0.52s total wall, 1053x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.529227ms GPU, 0.542768ms CPU, 0.18s total GPU, 0.20s total wall, 340x 
Pass: Batch: 0.487078ms GPU, 0.52s total GPU, 0.52s total wall, 1064x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.554687ms GPU, 0.568403ms CPU, 0.31s total GPU, 0.35s total wall, 564x 
Pass: Batch: 0.548864ms GPU, 0.51s total GPU, 0.51s total wall, 933x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.550330ms GPU, 0.564159ms CPU, 0.29s total GPU, 0.32s total wall, 520x 
Pass: Batch: 0.547953ms GPU, 0.53s total GPU, 0.53s total wall, 962x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.538305ms GPU, 0.551974ms CPU, 0.23s total GPU, 0.25s total wall, 422x 
Pass: Batch: 0.530629ms GPU, 0.52s total GPU, 0.52s total wall, 981x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.174241ms GPU, 0.188219ms CPU, 0.01s total GPU, 0.02s total wall, 64x 
Pass: Batch: 0.169002ms GPU, 0.51s total GPU, 0.51s total wall, 3005x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.174102ms GPU, 0.187810ms CPU, 0.04s total GPU, 0.05s total wall, 210x 
Pass: Batch: 0.168683ms GPU, 0.51s total GPU, 0.51s total wall, 3026x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.174771ms GPU, 0.188359ms CPU, 0.07s total GPU, 0.09s total wall, 394x 
Pass: Batch: 0.169550ms GPU, 0.51s total GPU, 0.51s total wall, 2994x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.384743ms GPU, 0.398764ms CPU, 0.15s total GPU, 0.18s total wall, 392x 
Pass: Batch: 0.368468ms GPU, 0.52s total GPU, 0.52s total wall, 1407x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.383476ms GPU, 0.397216ms CPU, 0.13s total GPU, 0.16s total wall, 348x 
Pass: Batch: 0.368532ms GPU, 0.52s total GPU, 0.52s total wall, 1407x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.382090ms GPU, 0.395900ms CPU, 0.12s total GPU, 0.14s total wall, 322x 
Pass: Batch: 0.368340ms GPU, 0.52s total GPU, 0.52s total wall, 1404x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098307ms GPU, 0.111675ms CPU, 0.03s total GPU, 0.05s total wall, 340x 
Pass: Batch: 0.096093ms GPU, 0.51s total GPU, 0.51s total wall, 5305x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098815ms GPU, 0.112579ms CPU, 0.04s total GPU, 0.07s total wall, 414x 
Pass: Batch: 0.096430ms GPU, 0.52s total GPU, 0.52s total wall, 5383x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098305ms GPU, 0.111941ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.093535ms GPU, 1.50s total GPU, 1.50s total wall, 16008x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.379626ms GPU, 0.393343ms CPU, 0.11s total GPU, 0.13s total wall, 302x 
Pass: Batch: 0.365487ms GPU, 0.52s total GPU, 0.52s total wall, 1423x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.379674ms GPU, 0.393293ms CPU, 0.16s total GPU, 0.19s total wall, 420x 
Pass: Batch: 0.365571ms GPU, 0.52s total GPU, 0.52s total wall, 1422x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.379264ms GPU, 0.393081ms CPU, 0.12s total GPU, 0.13s total wall, 304x 
Pass: Batch: 0.365376ms GPU, 0.52s total GPU, 0.52s total wall, 1432x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.418531ms GPU, 0.432155ms CPU, 0.19s total GPU, 0.21s total wall, 446x 
Pass: Batch: 0.386751ms GPU, 0.53s total GPU, 0.53s total wall, 1361x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.421157ms GPU, 0.434665ms CPU, 0.15s total GPU, 0.17s total wall, 356x 
Pass: Batch: 0.386565ms GPU, 0.52s total GPU, 0.52s total wall, 1348x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.419087ms GPU, 0.432598ms CPU, 0.14s total GPU, 0.16s total wall, 332x 
Pass: Batch: 0.382743ms GPU, 0.52s total GPU, 0.52s total wall, 1347x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.573314ms GPU, 0.587077ms CPU, 0.29s total GPU, 0.32s total wall, 506x 
Pass: Batch: 0.569717ms GPU, 0.52s total GPU, 0.52s total wall, 915x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.578169ms GPU, 0.591796ms CPU, 0.24s total GPU, 0.27s total wall, 414x 
Pass: Batch: 0.569103ms GPU, 0.53s total GPU, 0.53s total wall, 925x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.568338ms GPU, 0.582280ms CPU, 0.19s total GPU, 0.21s total wall, 336x 
Pass: Batch: 0.557196ms GPU, 0.52s total GPU, 0.52s total wall, 931x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.170077ms GPU, 0.183552ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.167740ms GPU, 0.52s total GPU, 0.52s total wall, 3075x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.170570ms GPU, 0.184357ms CPU, 0.05s total GPU, 0.07s total wall, 310x 
Pass: Batch: 0.167606ms GPU, 0.52s total GPU, 0.52s total wall, 3075x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.168034ms GPU, 0.181670ms CPU, 0.01s total GPU, 0.01s total wall, 42x 
Pass: Batch: 0.162472ms GPU, 0.50s total GPU, 0.50s total wall, 3078x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.386704ms GPU, 0.400462ms CPU, 0.16s total GPU, 0.19s total wall, 412x 
Pass: Batch: 0.369748ms GPU, 0.52s total GPU, 0.52s total wall, 1398x
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.384816ms GPU, 0.398355ms CPU, 0.19s total GPU, 0.22s total wall, 492x 
Pass: Batch: 0.369775ms GPU, 0.52s total GPU, 0.52s total wall, 1398x
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.382989ms GPU, 0.396765ms CPU, 0.12s total GPU, 0.14s total wall, 304x 
Pass: Batch: 0.369632ms GPU, 0.52s total GPU, 0.52s total wall, 1414x
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.497101ms GPU, 0.510746ms CPU, 0.22s total GPU, 0.25s total wall, 440x 
Pass: Batch: 0.470913ms GPU, 0.53s total GPU, 0.53s total wall, 1116x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.503120ms GPU, 0.516773ms CPU, 0.16s total GPU, 0.18s total wall, 314x 
Pass: Batch: 0.470590ms GPU, 0.52s total GPU, 0.52s total wall, 1110x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.499115ms GPU, 0.512608ms CPU, 0.16s total GPU, 0.18s total wall, 326x 
Pass: Batch: 0.479668ms GPU, 0.52s total GPU, 0.52s total wall, 1084x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.619515ms GPU, 0.633216ms CPU, 0.21s total GPU, 0.23s total wall, 336x 
Pass: Batch: 0.613209ms GPU, 0.53s total GPU, 0.53s total wall, 857x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.618092ms GPU, 0.631887ms CPU, 0.21s total GPU, 0.23s total wall, 338x 
Pass: Batch: 0.612035ms GPU, 0.52s total GPU, 0.52s total wall, 845x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.616806ms GPU, 0.630573ms CPU, 0.30s total GPU, 0.33s total wall, 484x 
Pass: Batch: 0.609646ms GPU, 0.52s total GPU, 0.52s total wall, 856x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.593520ms GPU, 1.607260ms CPU, 0.54s total GPU, 0.56s total wall, 338x 
Pass: Batch: 1.475155ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.531415ms GPU, 1.545293ms CPU, 0.61s total GPU, 0.64s total wall, 400x 
Pass: Batch: 1.405256ms GPU, 0.56s total GPU, 0.56s total wall, 400x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.472693ms GPU, 1.486452ms CPU, 0.68s total GPU, 0.71s total wall, 462x 
Pass: Batch: 1.372679ms GPU, 0.63s total GPU, 0.63s total wall, 462x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.116291ms GPU, 1.130081ms CPU, 0.44s total GPU, 0.46s total wall, 392x 
Pass: Batch: 1.112177ms GPU, 0.52s total GPU, 0.52s total wall, 471x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.005296ms GPU, 1.019083ms CPU, 0.31s total GPU, 0.33s total wall, 308x 
Pass: Batch: 0.997576ms GPU, 0.52s total GPU, 0.52s total wall, 522x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 0.766601ms GPU, 0.780338ms CPU, 0.25s total GPU, 0.27s total wall, 322x 
Pass: Batch: 0.763429ms GPU, 0.53s total GPU, 0.53s total wall, 688x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.251853ms GPU, 1.265595ms CPU, 0.38s total GPU, 0.40s total wall, 302x 
Pass: Batch: 1.246608ms GPU, 0.52s total GPU, 0.52s total wall, 420x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.136700ms GPU, 1.150283ms CPU, 0.35s total GPU, 0.36s total wall, 304x 
Pass: Batch: 1.130803ms GPU, 0.52s total GPU, 0.52s total wall, 464x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 0.926897ms GPU, 0.940364ms CPU, 0.29s total GPU, 0.31s total wall, 312x 
Pass: Batch: 0.920416ms GPU, 0.52s total GPU, 0.52s total wall, 568x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.161814ms GPU, 1.175662ms CPU, 0.69s total GPU, 0.73s total wall, 596x 
Pass: Batch: 1.159953ms GPU, 0.69s total GPU, 0.69s total wall, 596x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.055732ms GPU, 1.069740ms CPU, 0.39s total GPU, 0.41s total wall, 370x 
Pass: Batch: 1.051386ms GPU, 0.52s total GPU, 0.52s total wall, 497x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 0.863338ms GPU, 0.877132ms CPU, 0.28s total GPU, 0.30s total wall, 322x 
Pass: Batch: 0.855734ms GPU, 0.52s total GPU, 0.52s total wall, 608x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.529218ms GPU, 0.542631ms CPU, 0.17s total GPU, 0.19s total wall, 324x 
Pass: Batch: 0.455103ms GPU, 0.52s total GPU, 0.52s total wall, 1145x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.529287ms GPU, 0.542898ms CPU, 0.17s total GPU, 0.19s total wall, 322x 
Pass: Batch: 0.457251ms GPU, 0.52s total GPU, 0.52s total wall, 1141x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.557751ms GPU, 0.571293ms CPU, 0.19s total GPU, 0.21s total wall, 334x 
Pass: Batch: 0.482167ms GPU, 0.52s total GPU, 0.52s total wall, 1080x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.495367ms GPU, 0.509354ms CPU, 0.19s total GPU, 0.21s total wall, 378x 
Pass: Batch: 0.490127ms GPU, 0.53s total GPU, 0.53s total wall, 1075x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.500536ms GPU, 0.514169ms CPU, 0.16s total GPU, 0.19s total wall, 328x 
Pass: Batch: 0.490368ms GPU, 0.52s total GPU, 0.52s total wall, 1067x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.497739ms GPU, 0.511535ms CPU, 0.19s total GPU, 0.21s total wall, 380x 
Pass: Batch: 0.486480ms GPU, 0.52s total GPU, 0.52s total wall, 1063x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.619025ms GPU, 0.632569ms CPU, 0.27s total GPU, 0.29s total wall, 430x 
Pass: Batch: 0.566020ms GPU, 0.52s total GPU, 0.52s total wall, 920x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.620634ms GPU, 0.634234ms CPU, 0.20s total GPU, 0.22s total wall, 318x 
Pass: Batch: 0.564893ms GPU, 0.52s total GPU, 0.52s total wall, 929x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.624134ms GPU, 0.637701ms CPU, 0.20s total GPU, 0.22s total wall, 320x 
Pass: Batch: 0.569381ms GPU, 0.52s total GPU, 0.52s total wall, 918x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 0.626396ms GPU, 0.640229ms CPU, 0.30s total GPU, 0.33s total wall, 480x 
Pass: Batch: 0.621987ms GPU, 0.52s total GPU, 0.52s total wall, 843x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.625299ms GPU, 0.639048ms CPU, 0.30s total GPU, 0.33s total wall, 480x 
Pass: Batch: 0.620009ms GPU, 0.52s total GPU, 0.52s total wall, 839x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.622221ms GPU, 0.636139ms CPU, 0.33s total GPU, 0.36s total wall, 528x 
Pass: Batch: 0.617484ms GPU, 0.52s total GPU, 0.52s total wall, 843x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.670551ms GPU, 0.683994ms CPU, 0.25s total GPU, 0.28s total wall, 378x 
Pass: Batch: 0.603480ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.669418ms GPU, 0.683176ms CPU, 0.21s total GPU, 0.23s total wall, 310x 
Pass: Batch: 0.601815ms GPU, 0.52s total GPU, 0.52s total wall, 864x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.698113ms GPU, 0.711729ms CPU, 0.24s total GPU, 0.26s total wall, 340x 
Pass: Batch: 0.626397ms GPU, 0.52s total GPU, 0.52s total wall, 827x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.626127ms GPU, 0.640009ms CPU, 0.49s total GPU, 0.54s total wall, 782x 
Pass: Batch: 0.627746ms GPU, 0.53s total GPU, 0.53s total wall, 840x
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.629602ms GPU, 0.643454ms CPU, 0.30s total GPU, 0.33s total wall, 476x 
Pass: Batch: 0.625733ms GPU, 0.52s total GPU, 0.52s total wall, 828x
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.626570ms GPU, 0.640290ms CPU, 0.31s total GPU, 0.34s total wall, 488x 
Pass: Batch: 0.623302ms GPU, 0.53s total GPU, 0.53s total wall, 844x
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.592053ms GPU, 0.606803ms CPU, 0.02s total GPU, 0.02s total wall, 34x 
Pass: Batch: 0.581041ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.583904ms GPU, 0.597368ms CPU, 0.17s total GPU, 0.18s total wall, 284x 
Pass: Batch: 0.580933ms GPU, 0.52s total GPU, 0.52s total wall, 899x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.583823ms GPU, 0.596932ms CPU, 0.05s total GPU, 0.06s total wall, 86x 
Pass: Batch: 0.580829ms GPU, 0.52s total GPU, 0.52s total wall, 900x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600111ms GPU, 0.613995ms CPU, 0.18s total GPU, 0.20s total wall, 302x 
Pass: Batch: 0.590591ms GPU, 0.52s total GPU, 0.52s total wall, 884x
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600206ms GPU, 0.613652ms CPU, 0.04s total GPU, 0.05s total wall, 72x 
Pass: Batch: 0.590645ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600049ms GPU, 0.613836ms CPU, 0.08s total GPU, 0.09s total wall, 136x 
Pass: Batch: 0.590411ms GPU, 0.52s total GPU, 0.52s total wall, 886x
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.043021ms GPU, 0.059063ms CPU, 0.01s total GPU, 0.03s total wall, 306x 
Pass: Batch: 0.018441ms GPU, 1.16s total GPU, 1.16s total wall, 63096x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.040905ms GPU, 0.054499ms CPU, 0.02s total GPU, 0.06s total wall, 508x 
Pass: Batch: 0.015495ms GPU, 1.14s total GPU, 1.14s total wall, 73533x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.049295ms GPU, 0.065779ms CPU, 0.02s total GPU, 0.04s total wall, 356x 
Pass: Batch: 0.020470ms GPU, 1.31s total GPU, 1.31s total wall, 64080x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.040889ms GPU, 0.054384ms CPU, 0.02s total GPU, 0.05s total wall, 464x 
Pass: Batch: 0.015705ms GPU, 1.11s total GPU, 1.11s total wall, 70587x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.050742ms GPU, 0.067422ms CPU, 0.02s total GPU, 0.05s total wall, 394x 
Pass: Batch: 0.024516ms GPU, 0.98s total GPU, 0.98s total wall, 39951x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.040934ms GPU, 0.054427ms CPU, 0.02s total GPU, 0.05s total wall, 468x 
Pass: Batch: 0.015758ms GPU, 1.14s total GPU, 1.14s total wall, 72561x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.051416ms GPU, 0.067801ms CPU, 0.02s total GPU, 0.05s total wall, 440x 
Pass: Batch: 0.026638ms GPU, 1.29s total GPU, 1.29s total wall, 48516x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.040931ms GPU, 0.055575ms CPU, 0.01s total GPU, 0.03s total wall, 304x 
Pass: Batch: 0.015772ms GPU, 1.15s total GPU, 1.15s total wall, 72774x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.053927ms GPU, 0.069664ms CPU, 0.02s total GPU, 0.05s total wall, 382x 
Pass: Batch: 0.030705ms GPU, 1.45s total GPU, 1.45s total wall, 47082x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.040948ms GPU, 0.054333ms CPU, 0.01s total GPU, 0.04s total wall, 352x 
Pass: Batch: 0.015801ms GPU, 1.12s total GPU, 1.12s total wall, 71097x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.057342ms GPU, 0.074115ms CPU, 0.02s total GPU, 0.05s total wall, 374x 
Pass: Batch: 0.032759ms GPU, 1.38s total GPU, 1.38s total wall, 42171x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054791ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015780ms GPU, 1.13s total GPU, 1.13s total wall, 71613x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.060009ms GPU, 0.076789ms CPU, 0.02s total GPU, 0.04s total wall, 328x 
Pass: Batch: 0.034799ms GPU, 1.45s total GPU, 1.45s total wall, 41568x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.040947ms GPU, 0.054323ms CPU, 0.01s total GPU, 0.04s total wall, 360x 
Pass: Batch: 0.015765ms GPU, 1.16s total GPU, 1.16s total wall, 73755x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.043008ms GPU, 0.059814ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.23s total GPU, 1.23s total wall, 66948x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.040899ms GPU, 0.054569ms CPU, 0.00s total GPU, 0.00s total wall, 34x 
Pass: Batch: 0.015548ms GPU, 1.16s total GPU, 1.16s total wall, 74310x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.059468ms GPU, 0.075285ms CPU, 0.02s total GPU, 0.05s total wall, 346x 
Pass: Batch: 0.030738ms GPU, 1.30s total GPU, 1.30s total wall, 42279x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.120150ms GPU, 0.133917ms CPU, 0.04s total GPU, 0.07s total wall, 348x 
Pass: Batch: 0.058254ms GPU, 1.07s total GPU, 1.07s total wall, 18450x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.069017ms GPU, 0.085725ms CPU, 0.03s total GPU, 0.07s total wall, 442x 
Pass: Batch: 0.045384ms GPU, 1.39s total GPU, 1.39s total wall, 30702x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.252444ms GPU, 0.266076ms CPU, 0.08s total GPU, 0.11s total wall, 306x 
Pass: Batch: 0.138597ms GPU, 1.40s total GPU, 1.40s total wall, 10077x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.084299ms GPU, 0.100908ms CPU, 0.03s total GPU, 0.07s total wall, 374x 
Pass: Batch: 0.063200ms GPU, 1.26s total GPU, 1.26s total wall, 19920x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.312466ms GPU, 0.326289ms CPU, 0.10s total GPU, 0.13s total wall, 320x 
Pass: Batch: 0.192763ms GPU, 0.51s total GPU, 0.51s total wall, 2657x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.132838ms GPU, 0.149346ms CPU, 0.06s total GPU, 0.10s total wall, 418x 
Pass: Batch: 0.109156ms GPU, 1.47s total GPU, 1.47s total wall, 13455x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.351064ms GPU, 0.364722ms CPU, 0.21s total GPU, 0.27s total wall, 596x 
Pass: Batch: 0.261343ms GPU, 0.53s total GPU, 0.53s total wall, 2025x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.208953ms GPU, 0.225283ms CPU, 0.09s total GPU, 0.13s total wall, 414x 
Pass: Batch: 0.184212ms GPU, 0.51s total GPU, 0.51s total wall, 2755x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.380615ms GPU, 0.394511ms CPU, 0.12s total GPU, 0.15s total wall, 308x 
Pass: Batch: 0.313005ms GPU, 0.52s total GPU, 0.52s total wall, 1673x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.367732ms GPU, 0.384120ms CPU, 0.13s total GPU, 0.16s total wall, 342x 
Pass: Batch: 0.340492ms GPU, 0.51s total GPU, 0.51s total wall, 1508x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.391390ms GPU, 0.404918ms CPU, 0.13s total GPU, 0.16s total wall, 332x 
Pass: Batch: 0.354555ms GPU, 0.52s total GPU, 0.52s total wall, 1463x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.043064ms GPU, 0.059591ms CPU, 0.02s total GPU, 0.04s total wall, 362x 
Pass: Batch: 0.018441ms GPU, 1.13s total GPU, 1.13s total wall, 61293x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.040960ms GPU, 0.055087ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017814ms GPU, 1.20s total GPU, 1.20s total wall, 67221x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.101315ms GPU, 0.117948ms CPU, 0.04s total GPU, 0.06s total wall, 384x 
Pass: Batch: 0.071701ms GPU, 0.50s total GPU, 0.50s total wall, 6975x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.441196ms GPU, 0.454896ms CPU, 0.19s total GPU, 0.22s total wall, 422x 
Pass: Batch: 0.435964ms GPU, 0.53s total GPU, 0.53s total wall, 1211x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.131072ms GPU, 0.147503ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.104421ms GPU, 0.50s total GPU, 0.50s total wall, 4796x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.885223ms GPU, 0.898899ms CPU, 0.32s total GPU, 0.35s total wall, 362x 
Pass: Batch: 0.880131ms GPU, 0.52s total GPU, 0.52s total wall, 592x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.178157ms GPU, 0.194663ms CPU, 0.07s total GPU, 0.09s total wall, 370x 
Pass: Batch: 0.153461ms GPU, 0.51s total GPU, 0.51s total wall, 3304x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.937701ms GPU, 0.951417ms CPU, 0.29s total GPU, 0.31s total wall, 304x 
Pass: Batch: 0.932933ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.332000ms GPU, 0.348575ms CPU, 0.13s total GPU, 0.16s total wall, 392x 
Pass: Batch: 0.310798ms GPU, 0.52s total GPU, 0.52s total wall, 1686x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.950631ms GPU, 0.964475ms CPU, 0.29s total GPU, 0.32s total wall, 308x 
Pass: Batch: 0.952274ms GPU, 0.53s total GPU, 0.53s total wall, 554x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.567703ms GPU, 0.584456ms CPU, 0.19s total GPU, 0.21s total wall, 326x 
Pass: Batch: 0.545669ms GPU, 0.52s total GPU, 0.52s total wall, 956x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.977495ms GPU, 0.991248ms CPU, 0.45s total GPU, 0.49s total wall, 464x 
Pass: Batch: 0.972601ms GPU, 0.52s total GPU, 0.52s total wall, 536x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.068767ms GPU, 1.085121ms CPU, 0.44s total GPU, 0.47s total wall, 412x 
Pass: Batch: 1.048405ms GPU, 0.52s total GPU, 0.52s total wall, 497x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.004464ms GPU, 1.018174ms CPU, 0.42s total GPU, 0.44s total wall, 416x 
Pass: Batch: 1.003217ms GPU, 0.52s total GPU, 0.52s total wall, 520x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.043092ms GPU, 0.060489ms CPU, 0.01s total GPU, 0.03s total wall, 300x 
Pass: Batch: 0.018441ms GPU, 1.23s total GPU, 1.23s total wall, 66498x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.040960ms GPU, 0.055279ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017808ms GPU, 1.20s total GPU, 1.20s total wall, 67407x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.124434ms GPU, 0.140898ms CPU, 0.06s total GPU, 0.09s total wall, 482x 
Pass: Batch: 0.094306ms GPU, 0.50s total GPU, 0.50s total wall, 5317x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.410067ms GPU, 0.423796ms CPU, 0.17s total GPU, 0.21s total wall, 422x 
Pass: Batch: 0.402487ms GPU, 0.52s total GPU, 0.52s total wall, 1294x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.147456ms GPU, 0.164293ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.120781ms GPU, 0.51s total GPU, 0.51s total wall, 4204x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.904199ms GPU, 0.917942ms CPU, 0.37s total GPU, 0.40s total wall, 404x 
Pass: Batch: 0.897548ms GPU, 0.52s total GPU, 0.52s total wall, 582x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.216615ms GPU, 0.233254ms CPU, 0.09s total GPU, 0.12s total wall, 430x 
Pass: Batch: 0.192479ms GPU, 0.51s total GPU, 0.51s total wall, 2668x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 1.055291ms GPU, 1.068856ms CPU, 0.33s total GPU, 0.36s total wall, 312x 
Pass: Batch: 1.049612ms GPU, 0.52s total GPU, 0.52s total wall, 499x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 0.395914ms GPU, 0.412252ms CPU, 0.15s total GPU, 0.18s total wall, 384x 
Pass: Batch: 0.373316ms GPU, 0.52s total GPU, 0.52s total wall, 1401x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.142576ms GPU, 1.156204ms CPU, 0.36s total GPU, 0.38s total wall, 314x 
Pass: Batch: 1.136540ms GPU, 0.53s total GPU, 0.53s total wall, 462x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 0.671022ms GPU, 0.687396ms CPU, 0.25s total GPU, 0.28s total wall, 376x 
Pass: Batch: 0.647617ms GPU, 0.52s total GPU, 0.52s total wall, 807x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 1.172073ms GPU, 1.185718ms CPU, 0.37s total GPU, 0.39s total wall, 312x 
Pass: Batch: 1.165633ms GPU, 0.52s total GPU, 0.52s total wall, 450x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.256520ms GPU, 1.273196ms CPU, 0.50s total GPU, 0.52s total wall, 396x 
Pass: Batch: 1.245512ms GPU, 0.53s total GPU, 0.53s total wall, 428x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.196601ms GPU, 1.210590ms CPU, 0.36s total GPU, 0.38s total wall, 302x 
Pass: Batch: 1.197346ms GPU, 0.53s total GPU, 0.53s total wall, 442x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.043026ms GPU, 0.060075ms CPU, 0.02s total GPU, 0.04s total wall, 360x 
Pass: Batch: 0.018441ms GPU, 0.82s total GPU, 0.82s total wall, 44451x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.041134ms GPU, 0.054478ms CPU, 0.01s total GPU, 0.03s total wall, 306x 
Pass: Batch: 0.015552ms GPU, 1.14s total GPU, 1.14s total wall, 73098x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.139763ms GPU, 0.156132ms CPU, 0.05s total GPU, 0.08s total wall, 372x 
Pass: Batch: 0.110535ms GPU, 0.52s total GPU, 0.52s total wall, 4701x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.360205ms GPU, 0.373890ms CPU, 0.19s total GPU, 0.23s total wall, 514x 
Pass: Batch: 0.353968ms GPU, 0.52s total GPU, 0.52s total wall, 1464x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.166742ms GPU, 0.183362ms CPU, 0.05s total GPU, 0.07s total wall, 308x 
Pass: Batch: 0.140054ms GPU, 0.51s total GPU, 0.51s total wall, 3662x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.785331ms GPU, 0.799245ms CPU, 0.25s total GPU, 0.28s total wall, 322x 
Pass: Batch: 0.779626ms GPU, 0.52s total GPU, 0.52s total wall, 668x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.200861ms GPU, 0.217296ms CPU, 0.07s total GPU, 0.09s total wall, 326x 
Pass: Batch: 0.176078ms GPU, 0.52s total GPU, 0.52s total wall, 2950x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 0.918651ms GPU, 0.932328ms CPU, 0.30s total GPU, 0.33s total wall, 332x 
Pass: Batch: 0.913208ms GPU, 0.52s total GPU, 0.52s total wall, 574x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.371132ms GPU, 0.387818ms CPU, 0.20s total GPU, 0.23s total wall, 536x 
Pass: Batch: 0.347176ms GPU, 0.52s total GPU, 0.52s total wall, 1497x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.022841ms GPU, 1.036485ms CPU, 0.53s total GPU, 0.57s total wall, 516x 
Pass: Batch: 1.020618ms GPU, 0.53s total GPU, 0.53s total wall, 516x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.621900ms GPU, 0.638946ms CPU, 0.20s total GPU, 0.23s total wall, 328x 
Pass: Batch: 0.599785ms GPU, 0.52s total GPU, 0.52s total wall, 874x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.065624ms GPU, 1.079285ms CPU, 0.58s total GPU, 0.62s total wall, 546x 
Pass: Batch: 1.058550ms GPU, 0.58s total GPU, 0.58s total wall, 546x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.177315ms GPU, 1.193862ms CPU, 0.38s total GPU, 0.41s total wall, 326x 
Pass: Batch: 1.153402ms GPU, 0.52s total GPU, 0.52s total wall, 453x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.093730ms GPU, 1.107355ms CPU, 0.67s total GPU, 0.71s total wall, 610x 
Pass: Batch: 1.092167ms GPU, 0.67s total GPU, 0.67s total wall, 610x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.043065ms GPU, 0.059809ms CPU, 0.01s total GPU, 0.04s total wall, 324x 
Pass: Batch: 0.018441ms GPU, 1.23s total GPU, 1.23s total wall, 66948x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.040914ms GPU, 0.054344ms CPU, 0.01s total GPU, 0.01s total wall, 132x 
Pass: Batch: 0.015596ms GPU, 1.17s total GPU, 1.17s total wall, 75102x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.085792ms GPU, 0.102412ms CPU, 0.03s total GPU, 0.05s total wall, 306x 
Pass: Batch: 0.055323ms GPU, 1.44s total GPU, 1.44s total wall, 26079x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.232563ms GPU, 0.246333ms CPU, 0.10s total GPU, 0.13s total wall, 410x 
Pass: Batch: 0.226028ms GPU, 0.52s total GPU, 0.52s total wall, 2290x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.100122ms GPU, 0.116422ms CPU, 0.03s total GPU, 0.06s total wall, 348x 
Pass: Batch: 0.073481ms GPU, 1.49s total GPU, 1.49s total wall, 20271x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 0.469639ms GPU, 0.483391ms CPU, 0.15s total GPU, 0.18s total wall, 326x 
Pass: Batch: 0.460736ms GPU, 0.52s total GPU, 0.52s total wall, 1129x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.126591ms GPU, 0.143247ms CPU, 0.05s total GPU, 0.07s total wall, 372x 
Pass: Batch: 0.100927ms GPU, 0.50s total GPU, 0.50s total wall, 4997x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 0.515092ms GPU, 0.528821ms CPU, 0.16s total GPU, 0.19s total wall, 308x 
Pass: Batch: 0.504714ms GPU, 0.52s total GPU, 0.52s total wall, 1030x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.223893ms GPU, 0.240347ms CPU, 0.08s total GPU, 0.11s total wall, 370x 
Pass: Batch: 0.196406ms GPU, 0.50s total GPU, 0.50s total wall, 2565x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 0.540899ms GPU, 0.554939ms CPU, 0.21s total GPU, 0.24s total wall, 388x 
Pass: Batch: 0.535103ms GPU, 0.52s total GPU, 0.52s total wall, 981x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 0.368329ms GPU, 0.384767ms CPU, 0.12s total GPU, 0.14s total wall, 328x 
Pass: Batch: 0.346227ms GPU, 0.52s total GPU, 0.52s total wall, 1515x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 0.608823ms GPU, 0.622666ms CPU, 0.19s total GPU, 0.22s total wall, 314x 
Pass: Batch: 0.599439ms GPU, 0.52s total GPU, 0.52s total wall, 871x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 0.696932ms GPU, 0.713346ms CPU, 0.27s total GPU, 0.29s total wall, 382x 
Pass: Batch: 0.675309ms GPU, 0.53s total GPU, 0.53s total wall, 781x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 0.622525ms GPU, 0.636321ms CPU, 0.40s total GPU, 0.44s total wall, 642x 
Pass: Batch: 0.620167ms GPU, 0.52s total GPU, 0.52s total wall, 839x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.043066ms GPU, 0.059188ms CPU, 0.02s total GPU, 0.04s total wall, 362x 
Pass: Batch: 0.018441ms GPU, 1.23s total GPU, 1.23s total wall, 66948x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.040960ms GPU, 0.055178ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017799ms GPU, 0.89s total GPU, 0.89s total wall, 49788x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.087415ms GPU, 0.104229ms CPU, 0.03s total GPU, 0.05s total wall, 324x 
Pass: Batch: 0.057337ms GPU, 1.44s total GPU, 1.44s total wall, 25134x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.307878ms GPU, 0.321715ms CPU, 0.13s total GPU, 0.17s total wall, 426x 
Pass: Batch: 0.301635ms GPU, 0.52s total GPU, 0.52s total wall, 1708x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.102283ms GPU, 0.118923ms CPU, 0.06s total GPU, 0.10s total wall, 612x 
Pass: Batch: 0.075639ms GPU, 0.51s total GPU, 0.51s total wall, 6757x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.579961ms GPU, 0.593598ms CPU, 0.27s total GPU, 0.32s total wall, 472x 
Pass: Batch: 0.572437ms GPU, 0.52s total GPU, 0.52s total wall, 913x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.137858ms GPU, 0.154532ms CPU, 0.05s total GPU, 0.07s total wall, 350x 
Pass: Batch: 0.112631ms GPU, 0.51s total GPU, 0.51s total wall, 4487x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.609066ms GPU, 0.622744ms CPU, 0.19s total GPU, 0.21s total wall, 306x 
Pass: Batch: 0.599940ms GPU, 0.52s total GPU, 0.52s total wall, 872x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.234751ms GPU, 0.251385ms CPU, 0.10s total GPU, 0.13s total wall, 428x 
Pass: Batch: 0.209194ms GPU, 0.51s total GPU, 0.51s total wall, 2453x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.618015ms GPU, 0.631616ms CPU, 0.22s total GPU, 0.25s total wall, 362x 
Pass: Batch: 0.610408ms GPU, 0.52s total GPU, 0.52s total wall, 858x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.382407ms GPU, 0.402455ms CPU, 0.14s total GPU, 0.16s total wall, 364x 
Pass: Batch: 0.358303ms GPU, 0.51s total GPU, 0.51s total wall, 1435x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 0.638924ms GPU, 0.652683ms CPU, 0.20s total GPU, 0.23s total wall, 318x 
Pass: Batch: 0.634388ms GPU, 0.53s total GPU, 0.53s total wall, 829x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.712372ms GPU, 0.728704ms CPU, 0.27s total GPU, 0.29s total wall, 374x 
Pass: Batch: 0.690826ms GPU, 0.52s total GPU, 0.52s total wall, 753x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.655404ms GPU, 0.669043ms CPU, 0.31s total GPU, 0.34s total wall, 476x 
Pass: Batch: 0.657435ms GPU, 0.52s total GPU, 0.52s total wall, 796x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.043008ms GPU, 0.060141ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.20s total GPU, 1.20s total wall, 65007x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.041030ms GPU, 0.055150ms CPU, 0.00s total GPU, 0.01s total wall, 108x 
Pass: Batch: 0.015532ms GPU, 1.13s total GPU, 1.13s total wall, 72990x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.076067ms GPU, 0.092151ms CPU, 0.03s total GPU, 0.06s total wall, 396x 
Pass: Batch: 0.047081ms GPU, 1.39s total GPU, 1.39s total wall, 29475x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.204492ms GPU, 0.218133ms CPU, 0.06s total GPU, 0.09s total wall, 314x 
Pass: Batch: 0.199179ms GPU, 0.52s total GPU, 0.52s total wall, 2601x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.103824ms GPU, 0.120504ms CPU, 0.05s total GPU, 0.07s total wall, 440x 
Pass: Batch: 0.076758ms GPU, 0.50s total GPU, 0.50s total wall, 6565x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.508200ms GPU, 0.521900ms CPU, 0.16s total GPU, 0.19s total wall, 318x 
Pass: Batch: 0.503498ms GPU, 0.52s total GPU, 0.52s total wall, 1033x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.131144ms GPU, 0.147750ms CPU, 0.04s total GPU, 0.06s total wall, 304x 
Pass: Batch: 0.106531ms GPU, 0.51s total GPU, 0.51s total wall, 4741x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.592044ms GPU, 0.605990ms CPU, 0.19s total GPU, 0.22s total wall, 322x 
Pass: Batch: 0.587471ms GPU, 0.52s total GPU, 0.52s total wall, 893x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.239884ms GPU, 0.256609ms CPU, 0.11s total GPU, 0.14s total wall, 468x 
Pass: Batch: 0.215116ms GPU, 0.52s total GPU, 0.52s total wall, 2421x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.610304ms GPU, 0.625016ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.604878ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.402317ms GPU, 0.418939ms CPU, 0.16s total GPU, 0.18s total wall, 390x 
Pass: Batch: 0.377500ms GPU, 0.52s total GPU, 0.52s total wall, 1379x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.610304ms GPU, 0.623814ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.605026ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.728122ms GPU, 0.744723ms CPU, 0.31s total GPU, 0.34s total wall, 430x 
Pass: Batch: 0.702372ms GPU, 0.52s total GPU, 0.52s total wall, 745x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.611049ms GPU, 0.624690ms CPU, 0.19s total GPU, 0.21s total wall, 316x 
Pass: Batch: 0.605051ms GPU, 0.52s total GPU, 0.52s total wall, 864x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |        Int128_Bounded |   1048576 |     10x |  56.429 us | 4.67% |  40.960 us | 0.00% |  25.600G | 101526x |   8.869 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    408x |  56.069 us | 2.63% |  41.220 us | 1.67% |  25.438G |  99480x |   8.915 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    324x |  55.879 us | 2.73% |  41.257 us | 1.75% |  25.416G |  92748x |   8.674 us |      931956 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |    460x | 512.722 us | 0.52% | 498.461 us | 0.49% |   2.104G |   1143x | 458.258 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    332x | 399.411 us | 0.65% | 385.345 us | 0.58% |   2.721G |   1488x | 348.764 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    378x |   1.329 ms | 0.67% |   1.315 ms | 0.67% | 797.580M |    401x |   1.309 ms |      931956 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    478x | 624.086 us | 0.58% | 610.137 us | 0.59% |   1.719G |    911x | 570.126 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    312x | 628.041 us | 1.10% | 614.070 us | 0.28% |   1.708G |    905x | 571.660 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    426x | 627.784 us | 0.33% | 613.914 us | 0.28% |   1.708G |    908x | 570.402 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    318x | 841.671 us | 0.51% | 827.927 us | 0.51% |   1.267G |    640x | 813.069 us |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    360x | 842.867 us | 0.57% | 829.116 us | 0.54% |   1.265G |    639x | 812.163 us |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    342x | 838.938 us | 0.61% | 825.102 us | 0.59% |   1.271G |    643x | 807.043 us |      425368 |    FAIL |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    332x | 460.834 us | 0.34% | 447.221 us | 0.33% |   2.345G |   1247x | 415.419 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    396x | 461.247 us | 0.47% | 447.578 us | 0.43% |   2.343G |   1248x | 415.254 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    326x | 460.365 us | 0.40% | 446.667 us | 0.37% |   2.348G |   1253x | 410.873 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    394x | 819.523 us | 0.46% | 805.727 us | 0.44% |   1.301G |    663x | 785.513 us |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    318x | 818.996 us | 0.93% | 805.077 us | 0.38% |   1.302G |    664x | 784.803 us |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    302x | 816.576 us | 0.37% | 802.950 us | 0.36% |   1.306G |    666x | 784.124 us |      204580 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    456x |   1.018 ms | 0.84% |   1.005 ms | 0.84% |   1.044G |    568x | 915.259 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    374x |   1.023 ms | 0.66% |   1.010 ms | 0.67% |   1.039G |    566x | 915.850 us |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    316x |   1.074 ms | 0.58% |   1.060 ms | 0.58% | 989.372M |    539x | 966.021 us |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    440x |   1.001 ms | 0.38% | 987.383 us | 0.37% |   1.062G |    529x | 984.529 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    372x |   1.003 ms | 0.36% | 989.156 us | 0.34% |   1.060G |    529x | 984.453 us |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    306x |   1.055 ms | 0.32% |   1.042 ms | 0.30% |   1.007G |    505x |   1.034 ms |           0 |    PASS |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    418x | 544.991 us | 0.34% | 531.525 us | 0.30% |   1.973G |   1054x | 492.957 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    318x | 545.031 us | 0.45% | 531.549 us | 0.42% |   1.973G |   1053x | 492.807 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    340x | 542.768 us | 0.43% | 529.227 us | 0.39% |   1.981G |   1064x | 487.078 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    564x | 568.403 us | 0.40% | 554.687 us | 0.38% |   1.890G |    933x | 548.864 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    520x | 564.159 us | 0.43% | 550.330 us | 0.37% |   1.905G |    962x | 547.953 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    422x | 551.974 us | 0.50% | 538.305 us | 0.50% |   1.948G |    981x | 530.629 us |         442 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |     64x | 188.219 us | 0.82% | 174.241 us | 0.38% |   6.018G |   3005x | 169.002 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    210x | 187.810 us | 0.57% | 174.102 us | 0.30% |   6.023G |   3026x | 168.683 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    394x | 188.359 us | 0.99% | 174.771 us | 0.66% |   6.000G |   2994x | 169.550 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    392x | 398.764 us | 0.64% | 384.743 us | 0.55% |   2.725G |   1407x | 368.468 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    348x | 397.216 us | 0.46% | 383.476 us | 0.40% |   2.734G |   1407x | 368.532 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    322x | 395.900 us | 0.48% | 382.090 us | 0.40% |   2.744G |   1404x | 368.340 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    340x | 111.675 us | 0.57% |  98.307 us | 0.01% |  10.666G |   5305x |  96.093 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    414x | 112.579 us | 1.26% |  98.815 us | 0.89% |  10.611G |   5383x |  96.430 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |     22x | 111.941 us | 0.64% |  98.305 us | 0.01% |  10.667G |  16008x |  93.535 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    302x | 393.343 us | 0.46% | 379.626 us | 0.33% |   2.762G |   1423x | 365.487 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    420x | 393.293 us | 0.40% | 379.674 us | 0.34% |   2.762G |   1422x | 365.571 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    304x | 393.081 us | 0.41% | 379.264 us | 0.32% |   2.765G |   1432x | 365.376 us |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |    446x | 432.155 us | 1.19% | 418.531 us | 1.23% |   2.505G |   1361x | 386.751 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    356x | 434.665 us | 1.15% | 421.157 us | 1.15% |   2.490G |   1348x | 386.565 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    332x | 432.598 us | 1.12% | 419.087 us | 1.11% |   2.502G |   1347x | 382.743 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    506x | 587.077 us | 0.61% | 573.314 us | 0.59% |   1.829G |    915x | 569.717 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    414x | 591.796 us | 0.57% | 578.169 us | 0.57% |   1.814G |    925x | 569.103 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    336x | 582.280 us | 0.61% | 568.338 us | 0.60% |   1.845G |    931x | 557.196 us |      931956 |    FAIL |
|            Random | inline |              DF64_48b |   1048576 |     22x | 183.552 us | 0.62% | 170.077 us | 0.26% |   6.165G |   3075x | 167.740 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    310x | 184.357 us | 0.82% | 170.570 us | 0.55% |   6.147G |   3075x | 167.606 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |     42x | 181.670 us | 0.63% | 168.034 us | 0.26% |   6.240G |   3078x | 162.472 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    412x | 400.462 us | 0.70% | 386.704 us | 0.67% |   2.712G |   1398x | 369.748 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    492x | 398.355 us | 0.45% | 384.816 us | 0.41% |   2.725G |   1398x | 369.775 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    304x | 396.765 us | 0.53% | 382.989 us | 0.45% |   2.738G |   1414x | 369.632 us |      931956 |    FAIL |
|            Random | inline |            uFP64_fast |   1048576 |    440x | 510.746 us | 1.17% | 497.101 us | 1.20% |   2.109G |   1116x | 470.913 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    314x | 516.773 us | 1.09% | 503.120 us | 1.09% |   2.084G |   1110x | 470.590 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    326x | 512.608 us | 2.09% | 499.115 us | 2.14% |   2.101G |   1084x | 479.668 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    336x | 633.216 us | 0.61% | 619.515 us | 0.61% |   1.693G |    857x | 613.209 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    338x | 631.887 us | 0.67% | 618.092 us | 0.66% |   1.696G |    845x | 612.035 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    484x | 630.573 us | 0.60% | 616.806 us | 0.60% |   1.700G |    856x | 609.646 us |           0 |    PASS |
|            Random | inline |      SoftFloat_Inline |   1048576 |    338x |   1.607 ms | 0.98% |   1.594 ms | 0.99% | 658.025M |    351x |   1.475 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    400x |   1.545 ms | 1.17% |   1.531 ms | 1.18% | 684.710M |    400x |   1.405 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    462x |   1.486 ms | 1.31% |   1.473 ms | 1.32% | 712.012M |    462x |   1.373 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    392x |   1.130 ms | 0.53% |   1.116 ms | 0.54% | 939.340M |    471x |   1.112 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    308x |   1.019 ms | 0.38% |   1.005 ms | 0.17% |   1.043G |    522x | 997.576 us |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    322x | 780.338 us | 0.32% | 766.601 us | 0.29% |   1.368G |    688x | 763.429 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    302x |   1.266 ms | 0.33% |   1.252 ms | 0.31% | 837.619M |    420x |   1.247 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    304x |   1.150 ms | 0.26% |   1.137 ms | 0.24% | 922.474M |    464x |   1.131 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    312x | 940.364 us | 0.43% | 926.897 us | 0.41% |   1.131G |    568x | 920.416 us |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    596x |   1.176 ms | 0.36% |   1.162 ms | 0.35% | 902.534M |    596x |   1.160 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    370x |   1.070 ms | 0.26% |   1.056 ms | 0.23% | 993.221M |    497x |   1.051 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    322x | 877.132 us | 0.26% | 863.338 us | 0.21% |   1.215G |    608x | 855.734 us |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    324x | 542.631 us | 0.30% | 529.218 us | 0.26% |   1.981G |   1145x | 455.103 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    322x | 542.898 us | 0.31% | 529.287 us | 0.27% |   1.981G |   1141x | 457.251 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    334x | 571.293 us | 0.28% | 557.751 us | 0.24% |   1.880G |   1080x | 482.167 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    378x | 509.354 us | 0.48% | 495.367 us | 0.45% |   2.117G |   1075x | 490.127 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    328x | 514.169 us | 0.56% | 500.536 us | 0.51% |   2.095G |   1067x | 490.368 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    380x | 511.535 us | 0.52% | 497.739 us | 0.47% |   2.107G |   1063x | 486.480 us |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    430x | 632.569 us | 0.89% | 619.025 us | 0.89% |   1.694G |    920x | 566.020 us |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    318x | 634.234 us | 0.81% | 620.634 us | 0.83% |   1.690G |    929x | 564.893 us |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    320x | 637.701 us | 0.79% | 624.134 us | 0.79% |   1.680G |    918x | 569.381 us |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    480x | 640.229 us | 0.75% | 626.396 us | 0.76% |   1.674G |    843x | 621.987 us |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    480x | 639.048 us | 0.64% | 625.299 us | 0.62% |   1.677G |    839x | 620.009 us |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    528x | 636.139 us | 0.66% | 622.221 us | 0.65% |   1.685G |    843x | 617.484 us |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |    378x | 683.994 us | 0.67% | 670.551 us | 0.66% |   1.564G |    862x | 603.480 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    310x | 683.176 us | 0.59% | 669.418 us | 0.58% |   1.566G |    864x | 601.815 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    340x | 711.729 us | 0.44% | 698.113 us | 0.42% |   1.502G |    827x | 626.397 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    782x | 640.009 us | 1.39% | 626.127 us | 1.32% |   1.675G |    840x | 627.746 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    476x | 643.454 us | 0.77% | 629.602 us | 0.67% |   1.665G |    828x | 625.733 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    488x | 640.290 us | 0.59% | 626.570 us | 0.60% |   1.674G |    844x | 623.302 us |           0 |    PASS |
|            Random | inline |           Native_FP64 |   1048576 |     34x | 606.803 us | 0.21% | 592.053 us | 0.10% |   1.771G |    887x | 581.041 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |    284x | 597.368 us | 0.17% | 583.904 us | 0.11% |   1.796G |    899x | 580.933 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |     86x | 596.932 us | 0.14% | 583.823 us | 0.09% |   1.796G |    900x | 580.829 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    302x | 613.995 us | 0.21% | 600.111 us | 0.06% |   1.747G |    884x | 590.591 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |     72x | 613.652 us | 0.13% | 600.206 us | 0.09% |   1.747G |    887x | 590.645 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    136x | 613.836 us | 0.19% | 600.049 us | 0.10% |   1.747G |    886x | 590.411 us |           0 |    PASS |

## bench_orient2d_filtered

### [0] NVIDIA GeForce RTX 5090

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|--------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |    Int128_Bounded |   1048576 |    306x |  59.063 us |  1.90% |  43.021 us | 0.74% |  24.373G |  63096x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    508x |  54.499 us |  1.89% |  40.905 us | 1.52% |  25.634G |  73533x |  15.495 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    356x |  65.779 us |  2.13% |  49.295 us | 1.22% |  21.271G |  64080x |  20.470 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    464x |  54.384 us |  1.72% |  40.889 us | 1.35% |  25.644G |  70587x |  15.705 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    394x |  67.422 us |  2.10% |  50.742 us | 1.66% |  20.665G |  39951x |  24.516 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    468x |  54.427 us |  1.44% |  40.934 us | 1.21% |  25.616G |  72561x |  15.758 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    440x |  67.801 us |  1.93% |  51.416 us | 1.34% |  20.394G |  48516x |  26.638 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    304x |  55.575 us |  2.49% |  40.931 us | 1.47% |  25.618G |  72774x |  15.772 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    382x |  69.664 us |  1.93% |  53.927 us | 1.85% |  19.444G |  47082x |  30.705 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    352x |  54.333 us |  1.77% |  40.948 us | 1.69% |  25.607G |  71097x |  15.801 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    374x |  74.115 us |  2.08% |  57.342 us | 0.92% |  18.286G |  42171x |  32.759 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |     10x |  54.791 us |  1.92% |  40.960 us | 0.00% |  25.600G |  71613x |  15.780 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    328x |  76.789 us |  2.17% |  60.009 us | 1.60% |  17.474G |  41568x |  34.799 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    360x |  54.323 us |  1.67% |  40.947 us | 1.36% |  25.608G |  73755x |  15.765 us |       100.00% |           0 |    PASS |
|    compact |       0% |    FP32_Expansion |   1048576 |     10x |  59.814 us |  1.82% |  43.008 us | 0.00% |  24.381G |  66948x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |     34x |  54.569 us |  1.21% |  40.899 us | 0.86% |  25.638G |  74310x |  15.548 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    346x |  75.285 us |  1.96% |  59.468 us | 1.72% |  17.633G |  42279x |  30.738 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    348x | 133.917 us |  1.42% | 120.150 us | 1.32% |   8.727G |  18450x |  58.254 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    442x |  85.725 us |  2.01% |  69.017 us | 1.96% |  15.193G |  30702x |  45.384 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    306x | 266.076 us |  0.69% | 252.444 us | 0.66% |   4.154G |  10077x | 138.597 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    374x | 100.908 us |  1.65% |  84.299 us | 1.32% |  12.439G |  19920x |  63.200 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    320x | 326.289 us |  1.21% | 312.466 us | 0.61% |   3.356G |   2657x | 192.763 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    418x | 149.346 us |  1.23% | 132.838 us | 1.05% |   7.894G |  13455x | 109.156 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    596x | 364.722 us |  0.56% | 351.064 us | 0.51% |   2.987G |   2025x | 261.343 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    414x | 225.283 us |  0.94% | 208.953 us | 0.81% |   5.018G |   2755x | 184.212 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    308x | 394.511 us |  0.52% | 380.615 us | 0.50% |   2.755G |   1673x | 313.005 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    342x | 384.120 us |  0.56% | 367.732 us | 0.51% |   2.851G |   1508x | 340.492 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    332x | 404.918 us |  0.57% | 391.390 us | 0.54% |   2.679G |   1463x | 354.555 us |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    362x |  59.591 us |  1.83% |  43.064 us | 1.07% |  24.349G |  61293x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |     10x |  55.087 us |  2.25% |  40.960 us | 0.00% |  25.600G |  67221x |  17.814 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    384x | 117.948 us |  1.36% | 101.315 us | 1.01% |  10.350G |   6975x |  71.701 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    422x | 454.896 us |  1.00% | 441.196 us | 1.00% |   2.377G |   1211x | 435.964 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |     10x | 147.503 us |  0.72% | 131.072 us | 0.00% |   8.000G |   4796x | 104.421 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    362x | 898.899 us |  0.50% | 885.223 us | 0.49% |   1.185G |    592x | 880.131 us |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    370x | 194.663 us |  0.67% | 178.157 us | 0.21% |   5.886G |   3304x | 153.461 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    304x | 951.417 us |  0.16% | 937.701 us | 0.12% |   1.118G |    562x | 932.933 us |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    392x | 348.575 us |  0.38% | 332.000 us | 0.21% |   3.158G |   1686x | 310.798 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    308x | 964.475 us |  0.20% | 950.631 us | 0.16% |   1.103G |    554x | 952.274 us |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    326x | 584.456 us |  0.48% | 567.703 us | 0.40% |   1.847G |    956x | 545.669 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    464x | 991.248 us |  0.28% | 977.495 us | 0.27% |   1.073G |    536x | 972.601 us |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    412x |   1.085 ms |  0.24% |   1.069 ms | 0.21% | 981.108M |    497x |   1.048 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    416x |   1.018 ms |  0.33% |   1.004 ms | 0.33% |   1.044G |    520x |   1.003 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |  SoftFloat_Inline |   1048576 |    300x |  60.489 us |  2.22% |  43.092 us | 1.11% |  24.333G |  66498x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |     10x |  55.279 us |  1.65% |  40.960 us | 0.00% |  25.600G |  67407x |  17.808 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    482x | 140.898 us |  1.00% | 124.434 us | 0.71% |   8.427G |   5317x |  94.306 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    422x | 423.796 us |  0.80% | 410.067 us | 0.82% |   2.557G |   1294x | 402.487 us |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |     10x | 164.293 us |  0.54% | 147.456 us | 0.00% |   7.111G |   4204x | 120.781 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    404x | 917.942 us |  0.42% | 904.199 us | 0.40% |   1.160G |    582x | 897.548 us |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    430x | 233.254 us |  0.83% | 216.615 us | 0.41% |   4.841G |   2668x | 192.479 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    312x |   1.069 ms |  0.20% |   1.055 ms | 0.19% | 993.637M |    499x |   1.050 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    384x | 412.252 us |  0.41% | 395.914 us | 0.27% |   2.648G |   1401x | 373.316 us |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    314x |   1.156 ms |  0.16% |   1.143 ms | 0.12% | 917.730M |    462x |   1.137 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |    376x | 687.396 us |  0.27% | 671.022 us | 0.21% |   1.563G |    807x | 647.617 us |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    312x |   1.186 ms |  0.15% |   1.172 ms | 0.12% | 894.634M |    450x |   1.166 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    396x |   1.273 ms |  0.30% |   1.257 ms | 0.29% | 834.508M |    428x |   1.246 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    302x |   1.211 ms |  0.55% |   1.197 ms | 0.35% | 876.295M |    442x |   1.197 ms |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    360x |  60.075 us |  1.99% |  43.026 us | 0.88% |  24.371G |  44451x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |    306x |  54.478 us |  1.75% |  41.134 us | 1.45% |  25.492G |  73098x |  15.552 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    372x | 156.132 us |  0.89% | 139.763 us | 0.64% |   7.503G |   4701x | 110.535 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    514x | 373.890 us |  1.47% | 360.205 us | 1.53% |   2.911G |   1464x | 353.968 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    308x | 183.362 us |  0.86% | 166.742 us | 0.62% |   6.289G |   3662x | 140.054 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    322x | 799.245 us |  0.61% | 785.331 us | 0.53% |   1.335G |    668x | 779.626 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    326x | 217.296 us |  0.61% | 200.861 us | 0.39% |   5.220G |   2950x | 176.078 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    332x | 932.328 us |  0.28% | 918.651 us | 0.27% |   1.141G |    574x | 913.208 us |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    536x | 387.818 us |  1.23% | 371.132 us | 0.27% |   2.825G |   1497x | 347.176 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    516x |   1.036 ms |  0.51% |   1.023 ms | 0.51% |   1.025G |    516x |   1.021 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    328x | 638.946 us |  2.02% | 621.900 us | 0.19% |   1.686G |    874x | 599.785 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    546x |   1.079 ms |  0.17% |   1.066 ms | 0.16% | 984.002M |    546x |   1.059 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    326x |   1.194 ms |  0.31% |   1.177 ms | 0.32% | 890.651M |    453x |   1.153 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    610x |   1.107 ms |  0.36% |   1.094 ms | 0.36% | 958.715M |    610x |   1.092 ms |       100.00% |           0 |    PASS |
|    compact |       0% |      uFP64_native |   1048576 |    324x |  59.809 us |  2.25% |  43.065 us | 1.04% |  24.349G |  66948x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |    132x |  54.344 us |  1.32% |  40.914 us | 0.97% |  25.629G |  75102x |  15.596 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    306x | 102.412 us |  1.16% |  85.792 us | 0.73% |  12.222G |  26079x |  55.323 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    410x | 246.333 us |  1.15% | 232.563 us | 1.14% |   4.509G |   2290x | 226.028 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    348x | 116.422 us |  0.99% | 100.122 us | 0.63% |  10.473G |  20271x |  73.481 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    326x | 483.391 us |  0.51% | 469.639 us | 0.49% |   2.233G |   1129x | 460.736 us |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    372x | 143.247 us |  1.09% | 126.591 us | 0.67% |   8.283G |   4997x | 100.927 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    308x | 528.821 us |  0.29% | 515.092 us | 0.24% |   2.036G |   1030x | 504.714 us |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    370x | 240.347 us |  1.66% | 223.893 us | 1.73% |   4.683G |   2565x | 196.406 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    388x | 554.939 us |  1.06% | 540.899 us | 0.33% |   1.939G |    981x | 535.103 us |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    328x | 384.767 us |  0.68% | 368.329 us | 0.65% |   2.847G |   1515x | 346.227 us |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    314x | 622.666 us |  0.58% | 608.823 us | 0.57% |   1.722G |    871x | 599.439 us |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    382x | 713.346 us |  0.84% | 696.932 us | 0.84% |   1.505G |    781x | 675.309 us |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    642x | 636.321 us |  0.80% | 622.525 us | 0.81% |   1.684G |    839x | 620.167 us |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    362x |  59.188 us |  1.77% |  43.066 us | 0.99% |  24.348G |  66948x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |     10x |  55.178 us |  2.22% |  40.960 us | 0.00% |  25.600G |  49788x |  17.799 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    324x | 104.229 us |  1.65% |  87.415 us | 1.08% |  11.995G |  25134x |  57.337 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    426x | 321.715 us |  0.97% | 307.878 us | 0.96% |   3.406G |   1708x | 301.635 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    612x | 118.923 us |  1.05% | 102.283 us | 0.45% |  10.252G |   6757x |  75.639 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    472x | 593.598 us |  0.41% | 579.961 us | 0.40% |   1.808G |    913x | 572.437 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    350x | 154.532 us |  1.10% | 137.858 us | 0.71% |   7.606G |   4487x | 112.631 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    306x | 622.744 us |  0.26% | 609.066 us | 0.19% |   1.722G |    872x | 599.940 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    428x | 251.385 us |  0.64% | 234.751 us | 0.45% |   4.467G |   2453x | 209.194 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    362x | 631.616 us |  0.22% | 618.015 us | 0.17% |   1.697G |    858x | 610.408 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    364x | 402.455 us | 16.28% | 382.407 us | 0.42% |   2.742G |   1435x | 358.303 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    318x | 652.683 us |  0.39% | 638.924 us | 0.33% |   1.641G |    829x | 634.388 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    374x | 728.704 us |  0.64% | 712.372 us | 0.62% |   1.472G |    753x | 690.826 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    476x | 669.043 us |  0.64% | 655.404 us | 0.64% |   1.600G |    796x | 657.435 us |       100.00% |           0 |    PASS |
|    compact |       0% |       Native_FP64 |   1048576 |     10x |  60.141 us |  1.74% |  43.008 us | 0.00% |  24.381G |  65007x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |    108x |  55.150 us |  2.69% |  41.030 us | 1.18% |  25.556G |  72990x |  15.532 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    396x |  92.151 us |  1.49% |  76.067 us | 1.00% |  13.785G |  29475x |  47.081 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    314x | 218.133 us |  2.13% | 204.492 us | 2.24% |   5.128G |   2601x | 199.179 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    440x | 120.504 us |  1.32% | 103.824 us | 0.90% |  10.100G |   6565x |  76.758 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    318x | 521.900 us |  0.81% | 508.200 us | 0.83% |   2.063G |   1033x | 503.498 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    304x | 147.750 us |  0.84% | 131.144 us | 0.37% |   7.996G |   4741x | 106.531 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    322x | 605.990 us |  0.46% | 592.044 us | 0.42% |   1.771G |    893x | 587.471 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    468x | 256.609 us |  0.53% | 239.884 us | 0.30% |   4.371G |   2421x | 215.116 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |     10x | 625.016 us |  0.30% | 610.304 us | 0.00% |   1.718G |    863x | 604.878 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    390x | 418.939 us |  0.42% | 402.317 us | 0.31% |   2.606G |   1379x | 377.500 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |     10x | 623.814 us |  0.07% | 610.304 us | 0.00% |   1.718G |    862x | 605.026 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    430x | 744.723 us |  0.69% | 728.122 us | 0.14% |   1.440G |    745x | 702.372 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    316x | 624.690 us |  0.22% | 611.049 us | 0.16% |   1.716G |    864x | 605.051 us |       100.00% |           0 |    PASS |
