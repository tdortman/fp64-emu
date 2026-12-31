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
Run:  [1/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.555045ms GPU, 0.579254ms CPU, 0.22s total GPU, 0.25s total wall, 398x 
Pass: Batch: 0.532789ms GPU, 1.48s total GPU, 1.48s total wall, 2772x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.557046ms GPU, 0.581379ms CPU, 0.32s total GPU, 0.36s total wall, 566x 
Pass: Batch: 0.534727ms GPU, 0.50s total GPU, 0.50s total wall, 936x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.556756ms GPU, 0.581011ms CPU, 0.37s total GPU, 0.42s total wall, 664x 
Pass: Batch: 0.535013ms GPU, 1.40s total GPU, 1.40s total wall, 2613x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.804324ms GPU, 0.828309ms CPU, 0.25s total GPU, 0.28s total wall, 312x 
Pass: Batch: 0.787574ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.804073ms GPU, 0.829033ms CPU, 0.33s total GPU, 0.36s total wall, 406x 
Pass: Batch: 0.787759ms GPU, 0.52s total GPU, 0.52s total wall, 663x
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.804013ms GPU, 0.828054ms CPU, 0.34s total GPU, 0.37s total wall, 418x 
Pass: Batch: 0.787569ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.780285ms GPU, 0.804956ms CPU, 0.38s total GPU, 0.42s total wall, 484x 
Pass: Batch: 0.774883ms GPU, 0.52s total GPU, 0.52s total wall, 672x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.779631ms GPU, 0.804275ms CPU, 0.32s total GPU, 0.35s total wall, 410x 
Pass: Batch: 0.774871ms GPU, 0.52s total GPU, 0.52s total wall, 672x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.779273ms GPU, 0.803132ms CPU, 0.24s total GPU, 0.26s total wall, 304x 
Pass: Batch: 0.771864ms GPU, 0.52s total GPU, 0.52s total wall, 671x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.798404ms GPU, 0.823000ms CPU, 0.48s total GPU, 0.53s total wall, 598x 
Pass: Batch: 0.779177ms GPU, 0.52s total GPU, 0.52s total wall, 669x
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.798395ms GPU, 0.823442ms CPU, 0.29s total GPU, 0.32s total wall, 362x 
Pass: Batch: 0.779093ms GPU, 0.52s total GPU, 0.52s total wall, 670x
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.798215ms GPU, 0.823054ms CPU, 0.26s total GPU, 0.29s total wall, 330x 
Pass: Batch: 0.778990ms GPU, 0.52s total GPU, 0.52s total wall, 669x
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.902018ms GPU, 0.931255ms CPU, 0.44s total GPU, 0.49s total wall, 490x 
Pass: Batch: 0.856379ms GPU, 0.50s total GPU, 0.50s total wall, 588x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.901728ms GPU, 0.931050ms CPU, 0.58s total GPU, 0.65s total wall, 648x 
Pass: Batch: 0.856763ms GPU, 1.50s total GPU, 1.50s total wall, 1746x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.899761ms GPU, 0.926956ms CPU, 0.38s total GPU, 0.42s total wall, 424x 
Pass: Batch: 0.851859ms GPU, 0.51s total GPU, 0.51s total wall, 602x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 0.864392ms GPU, 0.889961ms CPU, 0.30s total GPU, 0.32s total wall, 342x 
Pass: Batch: 0.877722ms GPU, 0.54s total GPU, 0.54s total wall, 611x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.871770ms GPU, 0.898824ms CPU, 0.56s total GPU, 0.62s total wall, 648x 
Pass: Batch: 0.876620ms GPU, 0.57s total GPU, 0.57s total wall, 648x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.878321ms GPU, 0.908404ms CPU, 0.81s total GPU, 0.89s total wall, 922x 
Pass: Batch: 0.872639ms GPU, 0.80s total GPU, 0.80s total wall, 922x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.226507ms GPU, 0.250044ms CPU, 0.09s total GPU, 0.13s total wall, 404x 
Pass: Batch: 0.216180ms GPU, 0.51s total GPU, 0.51s total wall, 2378x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.225678ms GPU, 0.249156ms CPU, 0.09s total GPU, 0.12s total wall, 378x 
Pass: Batch: 0.216985ms GPU, 0.51s total GPU, 0.51s total wall, 2368x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.223924ms GPU, 0.247983ms CPU, 0.11s total GPU, 0.15s total wall, 496x 
Pass: Batch: 0.211807ms GPU, 0.50s total GPU, 0.50s total wall, 2368x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.559379ms GPU, 0.583540ms CPU, 0.19s total GPU, 0.22s total wall, 338x 
Pass: Batch: 0.537097ms GPU, 1.45s total GPU, 1.46s total wall, 2709x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.559057ms GPU, 0.583333ms CPU, 0.20s total GPU, 0.23s total wall, 352x 
Pass: Batch: 0.536877ms GPU, 0.52s total GPU, 0.52s total wall, 966x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.559002ms GPU, 0.583338ms CPU, 0.33s total GPU, 0.38s total wall, 588x 
Pass: Batch: 0.536803ms GPU, 0.52s total GPU, 0.52s total wall, 968x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.080456ms GPU, 0.104764ms CPU, 0.04s total GPU, 0.07s total wall, 438x 
Pass: Batch: 0.011936ms GPU, 0.71s total GPU, 0.71s total wall, 59304x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.080510ms GPU, 0.104465ms CPU, 0.03s total GPU, 0.06s total wall, 330x 
Pass: Batch: 0.012192ms GPU, 0.75s total GPU, 0.75s total wall, 61293x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.080503ms GPU, 0.104548ms CPU, 0.03s total GPU, 0.05s total wall, 312x 
Pass: Batch: 0.011933ms GPU, 0.71s total GPU, 0.71s total wall, 59304x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.230833ms GPU, 0.254673ms CPU, 0.07s total GPU, 0.10s total wall, 312x 
Pass: Batch: 0.216601ms GPU, 0.51s total GPU, 0.51s total wall, 2357x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.230992ms GPU, 0.255381ms CPU, 0.14s total GPU, 0.19s total wall, 606x 
Pass: Batch: 0.216611ms GPU, 0.51s total GPU, 0.51s total wall, 2346x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.236167ms GPU, 0.260764ms CPU, 0.09s total GPU, 0.12s total wall, 390x 
Pass: Batch: 0.218409ms GPU, 1.48s total GPU, 1.48s total wall, 6792x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.558436ms GPU, 0.583264ms CPU, 0.29s total GPU, 0.34s total wall, 528x 
Pass: Batch: 0.536131ms GPU, 0.52s total GPU, 0.52s total wall, 969x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.558367ms GPU, 0.582974ms CPU, 0.24s total GPU, 0.28s total wall, 436x 
Pass: Batch: 0.536140ms GPU, 0.52s total GPU, 0.52s total wall, 969x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.558272ms GPU, 0.582815ms CPU, 0.24s total GPU, 0.27s total wall, 422x 
Pass: Batch: 0.536200ms GPU, 0.52s total GPU, 0.52s total wall, 971x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.871932ms GPU, 0.897489ms CPU, 0.32s total GPU, 0.36s total wall, 372x 
Pass: Batch: 0.843025ms GPU, 0.51s total GPU, 0.51s total wall, 601x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.871946ms GPU, 0.897299ms CPU, 0.36s total GPU, 0.39s total wall, 408x 
Pass: Batch: 0.842978ms GPU, 0.51s total GPU, 0.51s total wall, 601x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.873606ms GPU, 0.898994ms CPU, 0.39s total GPU, 0.42s total wall, 442x 
Pass: Batch: 0.844924ms GPU, 0.51s total GPU, 0.51s total wall, 601x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.906201ms GPU, 0.934181ms CPU, 0.47s total GPU, 0.52s total wall, 520x 
Pass: Batch: 0.893488ms GPU, 0.53s total GPU, 0.53s total wall, 591x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.913966ms GPU, 0.944448ms CPU, 0.48s total GPU, 0.52s total wall, 520x 
Pass: Batch: 0.895301ms GPU, 0.53s total GPU, 0.53s total wall, 589x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.911796ms GPU, 0.941275ms CPU, 0.44s total GPU, 0.48s total wall, 484x 
Pass: Batch: 0.886430ms GPU, 0.52s total GPU, 0.52s total wall, 590x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.994894ms GPU, 1.019632ms CPU, 0.40s total GPU, 0.43s total wall, 402x 
Pass: Batch: 0.990667ms GPU, 0.52s total GPU, 0.52s total wall, 527x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.995110ms GPU, 1.019393ms CPU, 0.32s total GPU, 0.35s total wall, 324x 
Pass: Batch: 0.990661ms GPU, 0.52s total GPU, 0.52s total wall, 527x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.994124ms GPU, 1.018546ms CPU, 0.39s total GPU, 0.42s total wall, 392x 
Pass: Batch: 0.989913ms GPU, 0.52s total GPU, 0.52s total wall, 527x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.178434ms GPU, 1.203932ms CPU, 0.52s total GPU, 0.55s total wall, 438x 
Pass: Batch: 1.146882ms GPU, 0.52s total GPU, 0.52s total wall, 456x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.178271ms GPU, 1.203719ms CPU, 0.48s total GPU, 0.51s total wall, 406x 
Pass: Batch: 1.145410ms GPU, 0.51s total GPU, 0.51s total wall, 443x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.178735ms GPU, 1.204075ms CPU, 0.50s total GPU, 0.54s total wall, 428x 
Pass: Batch: 1.145255ms GPU, 0.52s total GPU, 0.52s total wall, 455x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.956632ms GPU, 0.981190ms CPU, 0.34s total GPU, 0.37s total wall, 360x 
Pass: Batch: 0.888513ms GPU, 0.51s total GPU, 0.51s total wall, 571x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.955205ms GPU, 0.979481ms CPU, 0.40s total GPU, 0.43s total wall, 418x 
Pass: Batch: 0.888286ms GPU, 0.52s total GPU, 0.52s total wall, 580x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.949626ms GPU, 0.974227ms CPU, 0.52s total GPU, 0.56s total wall, 546x 
Pass: Batch: 0.881958ms GPU, 0.51s total GPU, 0.51s total wall, 574x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.886156ms GPU, 0.915160ms CPU, 0.38s total GPU, 0.42s total wall, 424x 
Pass: Batch: 0.904242ms GPU, 0.54s total GPU, 0.54s total wall, 592x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.893656ms GPU, 0.925004ms CPU, 0.50s total GPU, 0.56s total wall, 562x 
Pass: Batch: 0.902248ms GPU, 0.53s total GPU, 0.53s total wall, 592x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.891031ms GPU, 0.923477ms CPU, 0.81s total GPU, 0.90s total wall, 912x 
Pass: Batch: 0.888997ms GPU, 0.81s total GPU, 0.81s total wall, 912x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.779404ms GPU, 0.804738ms CPU, 0.25s total GPU, 0.28s total wall, 324x 
Pass: Batch: 0.748614ms GPU, 0.52s total GPU, 0.52s total wall, 697x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.605157ms GPU, 0.628447ms CPU, 0.19s total GPU, 0.22s total wall, 320x 
Pass: Batch: 0.571223ms GPU, 0.52s total GPU, 0.52s total wall, 911x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.594313ms GPU, 1.618950ms CPU, 1.01s total GPU, 1.07s total wall, 632x 
Pass: Batch: 1.561061ms GPU, 0.99s total GPU, 0.99s total wall, 632x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.687327ms GPU, 1.711563ms CPU, 0.68s total GPU, 0.71s total wall, 404x 
Pass: Batch: 1.596083ms GPU, 0.64s total GPU, 0.64s total wall, 404x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.688446ms GPU, 1.712568ms CPU, 0.82s total GPU, 0.86s total wall, 484x 
Pass: Batch: 1.595836ms GPU, 0.77s total GPU, 0.77s total wall, 484x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.789613ms GPU, 1.814429ms CPU, 0.76s total GPU, 0.79s total wall, 424x 
Pass: Batch: 1.690153ms GPU, 0.72s total GPU, 0.72s total wall, 424x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.526457ms GPU, 1.551658ms CPU, 0.82s total GPU, 0.86s total wall, 538x 
Pass: Batch: 1.509985ms GPU, 0.81s total GPU, 0.81s total wall, 538x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.529510ms GPU, 1.554335ms CPU, 0.79s total GPU, 0.83s total wall, 516x 
Pass: Batch: 1.511801ms GPU, 0.78s total GPU, 0.78s total wall, 516x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.635358ms GPU, 1.658913ms CPU, 0.51s total GPU, 0.53s total wall, 312x 
Pass: Batch: 1.617727ms GPU, 0.52s total GPU, 0.52s total wall, 323x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.135537ms GPU, 0.158741ms CPU, 0.05s total GPU, 0.08s total wall, 356x 
Pass: Batch: 0.127892ms GPU, 1.49s total GPU, 1.49s total wall, 11679x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.135363ms GPU, 0.158550ms CPU, 0.07s total GPU, 0.11s total wall, 496x 
Pass: Batch: 0.127935ms GPU, 1.49s total GPU, 1.49s total wall, 11679x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.133573ms GPU, 0.158416ms CPU, 0.05s total GPU, 0.09s total wall, 404x 
Pass: Batch: 0.124763ms GPU, 1.46s total GPU, 1.46s total wall, 11679x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.550589ms GPU, 0.575759ms CPU, 0.21s total GPU, 0.25s total wall, 388x 
Pass: Batch: 0.527893ms GPU, 0.52s total GPU, 0.52s total wall, 986x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.550599ms GPU, 0.576063ms CPU, 0.21s total GPU, 0.24s total wall, 374x 
Pass: Batch: 0.528130ms GPU, 0.52s total GPU, 0.52s total wall, 984x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.550814ms GPU, 0.575959ms CPU, 0.20s total GPU, 0.23s total wall, 356x 
Pass: Batch: 0.528099ms GPU, 0.52s total GPU, 0.52s total wall, 982x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 3.345322ms GPU, 3.369766ms CPU, 1.09s total GPU, 1.12s total wall, 326x 
Pass: Batch: 3.180494ms GPU, 1.04s total GPU, 1.04s total wall, 326x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 3.225766ms GPU, 3.249613ms CPU, 1.62s total GPU, 1.66s total wall, 502x 
Pass: Batch: 3.048601ms GPU, 1.53s total GPU, 1.53s total wall, 502x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 2.943948ms GPU, 2.968537ms CPU, 1.98s total GPU, 2.03s total wall, 674x 
Pass: Batch: 2.802484ms GPU, 1.89s total GPU, 1.89s total wall, 674x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.513110ms GPU, 1.538804ms CPU, 0.54s total GPU, 0.57s total wall, 358x 
Pass: Batch: 1.505369ms GPU, 0.54s total GPU, 0.54s total wall, 358x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.337755ms GPU, 1.361311ms CPU, 0.49s total GPU, 0.52s total wall, 370x 
Pass: Batch: 1.326592ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.039097ms GPU, 1.063317ms CPU, 0.39s total GPU, 0.42s total wall, 380x 
Pass: Batch: 1.028017ms GPU, 0.52s total GPU, 0.52s total wall, 508x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.794461ms GPU, 0.819363ms CPU, 0.47s total GPU, 0.51s total wall, 586x 
Pass: Batch: 0.713759ms GPU, 0.52s total GPU, 0.52s total wall, 730x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.795009ms GPU, 0.820333ms CPU, 0.38s total GPU, 0.41s total wall, 474x 
Pass: Batch: 0.713942ms GPU, 0.52s total GPU, 0.52s total wall, 731x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.791737ms GPU, 0.815406ms CPU, 0.42s total GPU, 0.46s total wall, 534x 
Pass: Batch: 0.710599ms GPU, 0.52s total GPU, 0.52s total wall, 733x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.699145ms GPU, 0.724991ms CPU, 0.25s total GPU, 0.28s total wall, 362x 
Pass: Batch: 0.682849ms GPU, 0.52s total GPU, 0.52s total wall, 762x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.701736ms GPU, 0.726811ms CPU, 0.33s total GPU, 0.37s total wall, 466x 
Pass: Batch: 0.684548ms GPU, 0.52s total GPU, 0.52s total wall, 758x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.698655ms GPU, 0.724018ms CPU, 0.28s total GPU, 0.31s total wall, 398x 
Pass: Batch: 0.682309ms GPU, 0.52s total GPU, 0.52s total wall, 763x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.910049ms GPU, 0.941554ms CPU, 0.29s total GPU, 0.32s total wall, 320x 
Pass: Batch: 0.899473ms GPU, 0.52s total GPU, 0.52s total wall, 580x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.907121ms GPU, 0.935299ms CPU, 0.34s total GPU, 0.37s total wall, 372x 
Pass: Batch: 0.896406ms GPU, 0.51s total GPU, 0.51s total wall, 565x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.921069ms GPU, 0.944509ms CPU, 0.37s total GPU, 0.40s total wall, 398x 
Pass: Batch: 0.910639ms GPU, 0.52s total GPU, 0.52s total wall, 572x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.931271ms GPU, 0.955411ms CPU, 0.34s total GPU, 0.37s total wall, 360x 
Pass: Batch: 0.940120ms GPU, 0.54s total GPU, 0.54s total wall, 571x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.940156ms GPU, 0.964566ms CPU, 0.58s total GPU, 0.63s total wall, 614x 
Pass: Batch: 0.938960ms GPU, 0.58s total GPU, 0.58s total wall, 614x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.943342ms GPU, 0.967479ms CPU, 0.30s total GPU, 0.32s total wall, 316x 
Pass: Batch: 0.945793ms GPU, 0.53s total GPU, 0.53s total wall, 564x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.550149ms GPU, 1.573662ms CPU, 0.53s total GPU, 0.56s total wall, 342x 
Pass: Batch: 1.538587ms GPU, 0.53s total GPU, 0.53s total wall, 342x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.370397ms GPU, 1.395305ms CPU, 0.47s total GPU, 0.50s total wall, 342x 
Pass: Batch: 1.361513ms GPU, 0.52s total GPU, 0.52s total wall, 384x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.095793ms GPU, 1.120576ms CPU, 0.46s total GPU, 0.50s total wall, 424x 
Pass: Batch: 1.086177ms GPU, 0.52s total GPU, 0.52s total wall, 481x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.532790ms GPU, 1.558013ms CPU, 0.63s total GPU, 0.67s total wall, 414x 
Pass: Batch: 1.523789ms GPU, 0.63s total GPU, 0.63s total wall, 414x
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.357751ms GPU, 1.381216ms CPU, 0.47s total GPU, 0.50s total wall, 346x 
Pass: Batch: 1.348563ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.086390ms GPU, 1.110828ms CPU, 0.43s total GPU, 0.46s total wall, 396x 
Pass: Batch: 1.078537ms GPU, 0.52s total GPU, 0.52s total wall, 484x
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.793481ms GPU, 0.818234ms CPU, 0.38s total GPU, 0.42s total wall, 478x 
Pass: Batch: 0.753069ms GPU, 0.52s total GPU, 0.52s total wall, 688x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.793114ms GPU, 0.817600ms CPU, 0.38s total GPU, 0.42s total wall, 478x 
Pass: Batch: 0.752679ms GPU, 0.52s total GPU, 0.52s total wall, 689x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.792011ms GPU, 0.816775ms CPU, 0.32s total GPU, 0.35s total wall, 400x 
Pass: Batch: 0.751128ms GPU, 0.52s total GPU, 0.52s total wall, 690x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.186414ms GPU, 1.210018ms CPU, 0.56s total GPU, 0.60s total wall, 472x 
Pass: Batch: 1.156660ms GPU, 0.55s total GPU, 0.55s total wall, 472x
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.186482ms GPU, 1.210249ms CPU, 0.63s total GPU, 0.67s total wall, 528x 
Pass: Batch: 1.156542ms GPU, 0.61s total GPU, 0.61s total wall, 528x
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.186570ms GPU, 1.210057ms CPU, 0.51s total GPU, 0.54s total wall, 426x 
Pass: Batch: 1.156709ms GPU, 0.52s total GPU, 0.52s total wall, 453x
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.085448ms GPU, 0.114194ms CPU, 0.03s total GPU, 0.06s total wall, 322x 
Pass: Batch: 0.024246ms GPU, 1.01s total GPU, 1.01s total wall, 41601x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.081747ms GPU, 0.105669ms CPU, 0.04s total GPU, 0.08s total wall, 506x 
Pass: Batch: 0.021222ms GPU, 1.00s total GPU, 1.00s total wall, 46902x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.174478ms GPU, 0.202830ms CPU, 0.05s total GPU, 0.08s total wall, 308x 
Pass: Batch: 0.108259ms GPU, 1.43s total GPU, 1.43s total wall, 13185x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.328875ms GPU, 0.353179ms CPU, 0.20s total GPU, 0.25s total wall, 618x 
Pass: Batch: 0.318170ms GPU, 0.52s total GPU, 0.52s total wall, 1631x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.174805ms GPU, 0.203819ms CPU, 0.07s total GPU, 0.11s total wall, 416x 
Pass: Batch: 0.110372ms GPU, 1.42s total GPU, 1.42s total wall, 12864x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 0.725796ms GPU, 0.750373ms CPU, 0.37s total GPU, 0.42s total wall, 514x 
Pass: Batch: 0.712495ms GPU, 0.52s total GPU, 0.52s total wall, 734x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.201745ms GPU, 0.230729ms CPU, 0.08s total GPU, 0.12s total wall, 402x 
Pass: Batch: 0.139717ms GPU, 1.45s total GPU, 1.45s total wall, 10347x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 0.814965ms GPU, 0.839569ms CPU, 0.25s total GPU, 0.28s total wall, 310x 
Pass: Batch: 0.799618ms GPU, 0.52s total GPU, 0.52s total wall, 652x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.312102ms GPU, 0.339644ms CPU, 0.12s total GPU, 0.15s total wall, 374x 
Pass: Batch: 0.252658ms GPU, 0.51s total GPU, 0.51s total wall, 2015x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 0.935991ms GPU, 0.959994ms CPU, 0.31s total GPU, 0.34s total wall, 332x 
Pass: Batch: 0.920517ms GPU, 0.52s total GPU, 0.52s total wall, 570x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 0.530656ms GPU, 0.558819ms CPU, 0.18s total GPU, 0.21s total wall, 340x 
Pass: Batch: 0.475973ms GPU, 0.53s total GPU, 0.53s total wall, 1112x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 1.011959ms GPU, 1.036240ms CPU, 0.44s total GPU, 0.47s total wall, 432x 
Pass: Batch: 0.992301ms GPU, 0.52s total GPU, 0.52s total wall, 525x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 0.959335ms GPU, 0.989185ms CPU, 0.34s total GPU, 0.37s total wall, 352x 
Pass: Batch: 0.912098ms GPU, 0.53s total GPU, 0.53s total wall, 580x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 0.885122ms GPU, 0.919412ms CPU, 0.39s total GPU, 0.43s total wall, 438x 
Pass: Batch: 0.861145ms GPU, 0.51s total GPU, 0.51s total wall, 596x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.085363ms GPU, 0.114139ms CPU, 0.04s total GPU, 0.09s total wall, 516x 
Pass: Batch: 0.024233ms GPU, 1.00s total GPU, 1.00s total wall, 41463x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.080412ms GPU, 0.104896ms CPU, 0.03s total GPU, 0.05s total wall, 318x 
Pass: Batch: 0.021388ms GPU, 1.01s total GPU, 1.01s total wall, 47037x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.113806ms GPU, 0.142805ms CPU, 0.05s total GPU, 0.09s total wall, 436x 
Pass: Batch: 0.045229ms GPU, 1.25s total GPU, 1.25s total wall, 27534x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.148914ms GPU, 0.173500ms CPU, 0.05s total GPU, 0.09s total wall, 368x 
Pass: Batch: 0.095413ms GPU, 1.43s total GPU, 1.43s total wall, 14970x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.129972ms GPU, 0.158187ms CPU, 0.06s total GPU, 0.09s total wall, 430x 
Pass: Batch: 0.066803ms GPU, 1.34s total GPU, 1.34s total wall, 20025x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.296946ms GPU, 0.321316ms CPU, 0.14s total GPU, 0.18s total wall, 458x 
Pass: Batch: 0.205318ms GPU, 1.46s total GPU, 1.46s total wall, 7104x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.156326ms GPU, 0.183441ms CPU, 0.05s total GPU, 0.08s total wall, 316x 
Pass: Batch: 0.102101ms GPU, 1.41s total GPU, 1.41s total wall, 13767x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.382327ms GPU, 0.407675ms CPU, 0.18s total GPU, 0.23s total wall, 474x 
Pass: Batch: 0.280856ms GPU, 0.50s total GPU, 0.50s total wall, 1797x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.241118ms GPU, 0.269788ms CPU, 0.15s total GPU, 0.21s total wall, 620x 
Pass: Batch: 0.205561ms GPU, 0.51s total GPU, 0.51s total wall, 2460x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.462758ms GPU, 0.486140ms CPU, 0.16s total GPU, 0.19s total wall, 342x 
Pass: Batch: 0.383662ms GPU, 0.52s total GPU, 0.52s total wall, 1352x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.387412ms GPU, 0.420358ms CPU, 0.25s total GPU, 0.31s total wall, 636x 
Pass: Batch: 0.350412ms GPU, 0.51s total GPU, 0.51s total wall, 1447x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.542579ms GPU, 0.566094ms CPU, 0.33s total GPU, 0.39s total wall, 614x 
Pass: Batch: 0.475951ms GPU, 0.52s total GPU, 0.52s total wall, 1096x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.670286ms GPU, 0.699140ms CPU, 0.31s total GPU, 0.36s total wall, 462x 
Pass: Batch: 0.629708ms GPU, 0.52s total GPU, 0.52s total wall, 827x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.610236ms GPU, 0.634637ms CPU, 0.26s total GPU, 0.29s total wall, 418x 
Pass: Batch: 0.572780ms GPU, 0.52s total GPU, 0.52s total wall, 908x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.085280ms GPU, 0.114399ms CPU, 0.04s total GPU, 0.08s total wall, 440x 
Pass: Batch: 0.024128ms GPU, 1.01s total GPU, 1.01s total wall, 41673x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.081548ms GPU, 0.105441ms CPU, 0.04s total GPU, 0.07s total wall, 432x 
Pass: Batch: 0.021225ms GPU, 1.00s total GPU, 1.00s total wall, 46992x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.237911ms GPU, 0.271409ms CPU, 0.08s total GPU, 0.12s total wall, 354x 
Pass: Batch: 0.171536ms GPU, 1.48s total GPU, 1.48s total wall, 8652x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.418746ms GPU, 0.447615ms CPU, 0.19s total GPU, 0.22s total wall, 448x 
Pass: Batch: 0.411483ms GPU, 0.52s total GPU, 0.52s total wall, 1269x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.238463ms GPU, 0.270114ms CPU, 0.10s total GPU, 0.14s total wall, 412x 
Pass: Batch: 0.174052ms GPU, 1.47s total GPU, 1.47s total wall, 8433x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.988027ms GPU, 1.011860ms CPU, 0.49s total GPU, 0.53s total wall, 494x 
Pass: Batch: 0.980595ms GPU, 0.52s total GPU, 0.52s total wall, 534x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.280628ms GPU, 0.308901ms CPU, 0.09s total GPU, 0.12s total wall, 328x 
Pass: Batch: 0.218927ms GPU, 0.50s total GPU, 0.50s total wall, 2285x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 1.197526ms GPU, 1.221652ms CPU, 0.40s total GPU, 0.42s total wall, 332x 
Pass: Batch: 1.189914ms GPU, 0.52s total GPU, 0.52s total wall, 438x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.451576ms GPU, 0.480359ms CPU, 0.23s total GPU, 0.27s total wall, 506x 
Pass: Batch: 0.391220ms GPU, 0.51s total GPU, 0.51s total wall, 1314x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.316872ms GPU, 1.342819ms CPU, 0.47s total GPU, 0.50s total wall, 354x 
Pass: Batch: 1.308929ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.812354ms GPU, 0.842991ms CPU, 0.26s total GPU, 0.29s total wall, 324x 
Pass: Batch: 0.748162ms GPU, 0.52s total GPU, 0.52s total wall, 694x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.360288ms GPU, 1.385391ms CPU, 0.46s total GPU, 0.48s total wall, 336x 
Pass: Batch: 1.352252ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.528444ms GPU, 1.558351ms CPU, 0.92s total GPU, 0.97s total wall, 602x 
Pass: Batch: 1.462228ms GPU, 0.88s total GPU, 0.88s total wall, 602x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.389976ms GPU, 1.414298ms CPU, 0.58s total GPU, 0.62s total wall, 420x 
Pass: Batch: 1.382478ms GPU, 0.58s total GPU, 0.58s total wall, 420x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.085329ms GPU, 0.113538ms CPU, 0.03s total GPU, 0.05s total wall, 304x 
Pass: Batch: 0.024190ms GPU, 1.04s total GPU, 1.04s total wall, 42831x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.081988ms GPU, 0.105430ms CPU, 0.03s total GPU, 0.07s total wall, 396x 
Pass: Batch: 0.021270ms GPU, 1.02s total GPU, 1.02s total wall, 48183x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.175747ms GPU, 0.205360ms CPU, 0.09s total GPU, 0.13s total wall, 502x 
Pass: Batch: 0.109547ms GPU, 1.43s total GPU, 1.43s total wall, 13065x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.345088ms GPU, 0.369707ms CPU, 0.19s total GPU, 0.24s total wall, 560x 
Pass: Batch: 0.337351ms GPU, 0.51s total GPU, 0.51s total wall, 1516x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.176199ms GPU, 0.204707ms CPU, 0.11s total GPU, 0.16s total wall, 612x 
Pass: Batch: 0.111749ms GPU, 1.42s total GPU, 1.42s total wall, 12741x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.759416ms GPU, 0.783834ms CPU, 0.32s total GPU, 0.36s total wall, 426x 
Pass: Batch: 0.748794ms GPU, 0.52s total GPU, 0.52s total wall, 695x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.203071ms GPU, 0.232093ms CPU, 0.07s total GPU, 0.10s total wall, 348x 
Pass: Batch: 0.141673ms GPU, 1.45s total GPU, 1.45s total wall, 10212x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.841102ms GPU, 0.864724ms CPU, 0.44s total GPU, 0.48s total wall, 518x 
Pass: Batch: 0.827848ms GPU, 0.52s total GPU, 0.52s total wall, 628x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.314795ms GPU, 0.342243ms CPU, 0.16s total GPU, 0.20s total wall, 502x 
Pass: Batch: 0.255150ms GPU, 0.51s total GPU, 0.51s total wall, 1999x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.932114ms GPU, 0.955954ms CPU, 0.41s total GPU, 0.44s total wall, 436x 
Pass: Batch: 0.918528ms GPU, 0.52s total GPU, 0.52s total wall, 569x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.533042ms GPU, 0.561375ms CPU, 0.21s total GPU, 0.25s total wall, 400x 
Pass: Batch: 0.477189ms GPU, 0.52s total GPU, 0.52s total wall, 1095x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 1.005328ms GPU, 1.029829ms CPU, 0.60s total GPU, 0.65s total wall, 596x 
Pass: Batch: 0.987378ms GPU, 0.59s total GPU, 0.59s total wall, 596x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.973272ms GPU, 1.001892ms CPU, 0.54s total GPU, 0.59s total wall, 558x 
Pass: Batch: 0.925375ms GPU, 0.53s total GPU, 0.53s total wall, 571x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.883555ms GPU, 0.915970ms CPU, 0.43s total GPU, 0.47s total wall, 484x 
Pass: Batch: 0.887564ms GPU, 0.53s total GPU, 0.53s total wall, 596x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.085242ms GPU, 0.113987ms CPU, 0.05s total GPU, 0.09s total wall, 534x 
Pass: Batch: 0.024019ms GPU, 0.98s total GPU, 0.98s total wall, 40644x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.080362ms GPU, 0.104709ms CPU, 0.03s total GPU, 0.07s total wall, 430x 
Pass: Batch: 0.021367ms GPU, 1.00s total GPU, 1.00s total wall, 46857x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.163806ms GPU, 0.193321ms CPU, 0.06s total GPU, 0.10s total wall, 390x 
Pass: Batch: 0.097501ms GPU, 1.43s total GPU, 1.43s total wall, 14685x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.277688ms GPU, 0.301556ms CPU, 0.11s total GPU, 0.15s total wall, 410x 
Pass: Batch: 0.264269ms GPU, 1.37s total GPU, 1.37s total wall, 5193x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.164480ms GPU, 0.193425ms CPU, 0.09s total GPU, 0.13s total wall, 530x 
Pass: Batch: 0.099590ms GPU, 1.41s total GPU, 1.41s total wall, 14145x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.698083ms GPU, 0.721956ms CPU, 0.30s total GPU, 0.34s total wall, 436x 
Pass: Batch: 0.684682ms GPU, 0.53s total GPU, 0.53s total wall, 769x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.238558ms GPU, 0.270280ms CPU, 0.08s total GPU, 0.11s total wall, 340x 
Pass: Batch: 0.176192ms GPU, 1.49s total GPU, 1.49s total wall, 8472x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.810320ms GPU, 0.835068ms CPU, 0.40s total GPU, 0.44s total wall, 494x 
Pass: Batch: 0.795915ms GPU, 0.52s total GPU, 0.52s total wall, 657x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.287831ms GPU, 0.315586ms CPU, 0.09s total GPU, 0.11s total wall, 304x 
Pass: Batch: 0.226565ms GPU, 1.49s total GPU, 1.49s total wall, 6588x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.818879ms GPU, 0.843669ms CPU, 0.34s total GPU, 0.38s total wall, 416x 
Pass: Batch: 0.802020ms GPU, 0.52s total GPU, 0.52s total wall, 651x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.486320ms GPU, 0.514229ms CPU, 0.15s total GPU, 0.18s total wall, 310x 
Pass: Batch: 0.421196ms GPU, 0.51s total GPU, 0.51s total wall, 1218x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.819494ms GPU, 0.845436ms CPU, 0.36s total GPU, 0.39s total wall, 434x 
Pass: Batch: 0.801884ms GPU, 0.52s total GPU, 0.52s total wall, 649x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.879829ms GPU, 0.920512ms CPU, 0.36s total GPU, 0.41s total wall, 414x 
Pass: Batch: 0.812589ms GPU, 0.52s total GPU, 0.52s total wall, 640x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.818847ms GPU, 0.842719ms CPU, 0.35s total GPU, 0.38s total wall, 422x 
Pass: Batch: 0.801909ms GPU, 0.52s total GPU, 0.52s total wall, 650x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.085073ms GPU, 0.114563ms CPU, 0.03s total GPU, 0.05s total wall, 312x 
Pass: Batch: 0.023926ms GPU, 1.02s total GPU, 1.02s total wall, 42831x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.080353ms GPU, 0.103774ms CPU, 0.03s total GPU, 0.07s total wall, 390x 
Pass: Batch: 0.021259ms GPU, 0.94s total GPU, 0.94s total wall, 44094x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.091797ms GPU, 0.119204ms CPU, 0.05s total GPU, 0.09s total wall, 494x 
Pass: Batch: 0.025377ms GPU, 1.12s total GPU, 1.12s total wall, 44055x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.080431ms GPU, 0.104646ms CPU, 0.05s total GPU, 0.10s total wall, 572x 
Pass: Batch: 0.021435ms GPU, 1.03s total GPU, 1.03s total wall, 48183x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.092409ms GPU, 0.120332ms CPU, 0.05s total GPU, 0.10s total wall, 580x 
Pass: Batch: 0.027977ms GPU, 1.14s total GPU, 1.14s total wall, 40575x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.080443ms GPU, 0.104308ms CPU, 0.03s total GPU, 0.07s total wall, 396x 
Pass: Batch: 0.021502ms GPU, 0.50s total GPU, 0.50s total wall, 23254x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.094075ms GPU, 0.122055ms CPU, 0.04s total GPU, 0.08s total wall, 460x 
Pass: Batch: 0.031962ms GPU, 1.17s total GPU, 1.17s total wall, 36711x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.080365ms GPU, 0.104635ms CPU, 0.03s total GPU, 0.05s total wall, 318x 
Pass: Batch: 0.021500ms GPU, 1.00s total GPU, 1.00s total wall, 46725x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.097424ms GPU, 0.126528ms CPU, 0.06s total GPU, 0.11s total wall, 624x 
Pass: Batch: 0.034747ms GPU, 1.25s total GPU, 1.25s total wall, 35859x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.080360ms GPU, 0.104364ms CPU, 0.03s total GPU, 0.06s total wall, 332x 
Pass: Batch: 0.021524ms GPU, 1.01s total GPU, 1.01s total wall, 46812x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.103851ms GPU, 0.131975ms CPU, 0.03s total GPU, 0.06s total wall, 322x 
Pass: Batch: 0.038074ms GPU, 1.26s total GPU, 1.26s total wall, 32982x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.080403ms GPU, 0.104591ms CPU, 0.03s total GPU, 0.06s total wall, 356x 
Pass: Batch: 0.021552ms GPU, 0.98s total GPU, 0.98s total wall, 45432x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.112754ms GPU, 0.141449ms CPU, 0.04s total GPU, 0.07s total wall, 336x 
Pass: Batch: 0.041582ms GPU, 1.31s total GPU, 1.31s total wall, 31467x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.080376ms GPU, 0.104069ms CPU, 0.04s total GPU, 0.07s total wall, 440x 
Pass: Batch: 0.021535ms GPU, 1.01s total GPU, 1.01s total wall, 46725x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.085461ms GPU, 0.113808ms CPU, 0.03s total GPU, 0.07s total wall, 384x 
Pass: Batch: 0.024270ms GPU, 1.01s total GPU, 1.01s total wall, 41673x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.081611ms GPU, 0.106007ms CPU, 0.03s total GPU, 0.06s total wall, 380x 
Pass: Batch: 0.021204ms GPU, 1.02s total GPU, 1.02s total wall, 48183x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.239020ms GPU, 0.275398ms CPU, 0.09s total GPU, 0.12s total wall, 356x 
Pass: Batch: 0.172730ms GPU, 1.49s total GPU, 1.49s total wall, 8613x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.605523ms GPU, 0.630093ms CPU, 0.26s total GPU, 0.29s total wall, 422x 
Pass: Batch: 0.598108ms GPU, 0.52s total GPU, 0.52s total wall, 866x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.239595ms GPU, 0.271411ms CPU, 0.10s total GPU, 0.13s total wall, 406x 
Pass: Batch: 0.175109ms GPU, 1.48s total GPU, 1.48s total wall, 8424x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 1.351522ms GPU, 1.375611ms CPU, 0.50s total GPU, 0.53s total wall, 372x 
Pass: Batch: 1.337840ms GPU, 0.52s total GPU, 0.52s total wall, 390x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.287244ms GPU, 0.314761ms CPU, 0.12s total GPU, 0.15s total wall, 402x 
Pass: Batch: 0.226138ms GPU, 1.50s total GPU, 1.50s total wall, 6615x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 1.515516ms GPU, 1.541841ms CPU, 0.52s total GPU, 0.55s total wall, 344x 
Pass: Batch: 1.499526ms GPU, 0.52s total GPU, 0.52s total wall, 349x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.477066ms GPU, 0.505455ms CPU, 0.15s total GPU, 0.17s total wall, 306x 
Pass: Batch: 0.415694ms GPU, 0.51s total GPU, 0.51s total wall, 1235x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 1.525758ms GPU, 1.550370ms CPU, 0.49s total GPU, 0.51s total wall, 318x 
Pass: Batch: 1.507762ms GPU, 0.52s total GPU, 0.52s total wall, 347x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.864556ms GPU, 0.894586ms CPU, 0.45s total GPU, 0.49s total wall, 516x 
Pass: Batch: 0.799779ms GPU, 0.52s total GPU, 0.52s total wall, 649x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 1.528381ms GPU, 1.553457ms CPU, 0.64s total GPU, 0.67s total wall, 418x 
Pass: Batch: 1.510679ms GPU, 0.63s total GPU, 0.63s total wall, 418x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.634607ms GPU, 1.664281ms CPU, 0.68s total GPU, 0.72s total wall, 418x 
Pass: Batch: 1.566302ms GPU, 0.65s total GPU, 0.65s total wall, 418x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.531329ms GPU, 1.556038ms CPU, 0.49s total GPU, 0.51s total wall, 318x 
Pass: Batch: 1.513987ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.085513ms GPU, 0.113840ms CPU, 0.03s total GPU, 0.06s total wall, 326x 
Pass: Batch: 0.024303ms GPU, 1.01s total GPU, 1.01s total wall, 41673x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.081118ms GPU, 0.105437ms CPU, 0.03s total GPU, 0.07s total wall, 430x 
Pass: Batch: 0.021635ms GPU, 1.02s total GPU, 1.02s total wall, 47037x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.188908ms GPU, 0.216413ms CPU, 0.08s total GPU, 0.12s total wall, 436x 
Pass: Batch: 0.122639ms GPU, 1.43s total GPU, 1.43s total wall, 11688x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.528325ms GPU, 0.552857ms CPU, 0.21s total GPU, 0.24s total wall, 402x 
Pass: Batch: 0.513616ms GPU, 0.51s total GPU, 0.51s total wall, 996x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.190091ms GPU, 0.218193ms CPU, 0.09s total GPU, 0.13s total wall, 458x 
Pass: Batch: 0.125804ms GPU, 1.45s total GPU, 1.45s total wall, 11505x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 1.192713ms GPU, 1.217225ms CPU, 0.67s total GPU, 0.71s total wall, 558x 
Pass: Batch: 1.183135ms GPU, 0.66s total GPU, 0.66s total wall, 558x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.285139ms GPU, 0.314488ms CPU, 0.12s total GPU, 0.15s total wall, 414x 
Pass: Batch: 0.223326ms GPU, 1.50s total GPU, 1.50s total wall, 6708x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 1.377001ms GPU, 1.400242ms CPU, 0.50s total GPU, 0.53s total wall, 362x 
Pass: Batch: 1.368535ms GPU, 0.52s total GPU, 0.52s total wall, 383x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 0.480476ms GPU, 0.508721ms CPU, 0.19s total GPU, 0.22s total wall, 388x 
Pass: Batch: 0.417337ms GPU, 0.51s total GPU, 0.51s total wall, 1229x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.480191ms GPU, 1.505064ms CPU, 0.97s total GPU, 1.02s total wall, 656x 
Pass: Batch: 1.470892ms GPU, 0.96s total GPU, 0.96s total wall, 656x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 0.872099ms GPU, 0.902106ms CPU, 0.46s total GPU, 0.51s total wall, 532x 
Pass: Batch: 0.806104ms GPU, 0.52s total GPU, 0.52s total wall, 644x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 1.521261ms GPU, 1.545099ms CPU, 0.80s total GPU, 0.84s total wall, 526x 
Pass: Batch: 1.510848ms GPU, 0.79s total GPU, 0.79s total wall, 526x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.660882ms GPU, 1.692275ms CPU, 0.66s total GPU, 0.69s total wall, 396x 
Pass: Batch: 1.592938ms GPU, 0.63s total GPU, 0.63s total wall, 396x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.549413ms GPU, 1.574636ms CPU, 0.64s total GPU, 0.67s total wall, 412x 
Pass: Batch: 1.539428ms GPU, 0.63s total GPU, 0.63s total wall, 412x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 4090

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |              TF72_72b |   1048576 |    398x | 579.254 us | 1.35% | 555.045 us | 0.88% |   1.889G |   2772x | 532.789 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    566x | 581.379 us | 1.40% | 557.046 us | 0.87% |   1.882G |    936x | 534.727 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    664x | 581.011 us | 1.27% | 556.756 us | 0.89% |   1.883G |   2613x | 535.013 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    312x | 828.309 us | 0.52% | 804.324 us | 0.31% |   1.304G |    661x | 787.574 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    406x | 829.033 us | 0.87% | 804.073 us | 0.30% |   1.304G |    663x | 787.759 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    418x | 828.054 us | 0.87% | 804.013 us | 0.29% |   1.304G |    661x | 787.569 us |      931956 |    FAIL |
|            Random | inline |           Native_FP64 |   1048576 |    484x | 804.956 us | 0.72% | 780.285 us | 0.19% |   1.344G |    672x | 774.883 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |    410x | 804.275 us | 0.73% | 779.631 us | 0.10% |   1.345G |    672x | 774.871 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |    304x | 803.132 us | 0.53% | 779.273 us | 0.07% |   1.346G |    671x | 771.864 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    598x | 823.000 us | 0.64% | 798.404 us | 0.15% |   1.313G |    669x | 779.177 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    362x | 823.442 us | 0.84% | 798.395 us | 0.13% |   1.313G |    670x | 779.093 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    330x | 823.054 us | 0.90% | 798.215 us | 0.14% |   1.314G |    669x | 778.990 us |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    490x | 931.255 us | 1.66% | 902.018 us | 1.17% |   1.162G |    588x | 856.379 us |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    648x | 931.050 us | 1.57% | 901.728 us | 1.16% |   1.163G |   1746x | 856.763 us |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    424x | 926.956 us | 1.39% | 899.761 us | 1.05% |   1.165G |    602x | 851.859 us |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    342x | 889.961 us | 1.02% | 864.392 us | 0.53% |   1.213G |    611x | 877.722 us |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    648x | 898.824 us | 1.44% | 871.770 us | 0.70% |   1.203G |    648x | 876.620 us |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    922x | 908.404 us | 1.89% | 878.321 us | 0.90% |   1.194G |    922x | 872.639 us |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |    404x | 250.044 us | 1.94% | 226.507 us | 1.48% |   4.629G |   2378x | 216.180 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    378x | 249.156 us | 1.23% | 225.678 us | 0.86% |   4.646G |   2368x | 216.985 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |    496x | 247.983 us | 1.92% | 223.924 us | 0.83% |   4.683G |   2368x | 211.807 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    338x | 583.540 us | 0.81% | 559.379 us | 0.33% |   1.875G |   2709x | 537.097 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    352x | 583.333 us | 0.74% | 559.057 us | 0.34% |   1.876G |    966x | 536.877 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    588x | 583.338 us | 0.78% | 559.002 us | 0.30% |   1.876G |    968x | 536.803 us |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |    438x | 104.764 us | 6.02% |  80.456 us | 0.68% |  13.033G |  59304x |  11.936 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    330x | 104.465 us | 7.53% |  80.510 us | 0.68% |  13.024G |  61293x |  12.192 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    312x | 104.548 us | 5.40% |  80.503 us | 0.67% |  13.025G |  59304x |  11.933 us |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    312x | 254.673 us | 1.98% | 230.833 us | 0.83% |   4.543G |   2357x | 216.601 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    606x | 255.381 us | 2.29% | 230.992 us | 0.81% |   4.539G |   2346x | 216.611 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    390x | 260.764 us | 2.50% | 236.167 us | 0.84% |   4.440G |   6792x | 218.409 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    528x | 583.264 us | 1.05% | 558.436 us | 0.32% |   1.878G |    969x | 536.131 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    436x | 582.974 us | 1.02% | 558.367 us | 0.33% |   1.878G |    969x | 536.140 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    422x | 582.815 us | 1.00% | 558.272 us | 0.33% |   1.878G |    971x | 536.200 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    372x | 897.489 us | 0.92% | 871.932 us | 0.09% |   1.203G |    601x | 843.025 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    408x | 897.299 us | 0.85% | 871.946 us | 0.08% |   1.203G |    601x | 842.978 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    442x | 898.994 us | 0.83% | 873.606 us | 0.09% |   1.200G |    601x | 844.924 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    520x | 934.181 us | 0.82% | 906.201 us | 0.12% |   1.157G |    591x | 893.488 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    520x | 944.448 us | 0.74% | 913.966 us | 0.40% |   1.147G |    589x | 895.301 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    484x | 941.275 us | 1.05% | 911.796 us | 0.72% |   1.150G |    590x | 886.430 us |         442 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    402x |   1.020 ms | 0.65% | 994.894 us | 0.21% |   1.054G |    527x | 990.667 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    324x |   1.019 ms | 0.62% | 995.110 us | 0.34% |   1.054G |    527x | 990.661 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    392x |   1.019 ms | 0.58% | 994.124 us | 0.20% |   1.055G |    527x | 989.913 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    438x |   1.204 ms | 0.77% |   1.178 ms | 0.20% | 889.804M |    456x |   1.147 ms |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    406x |   1.204 ms | 0.64% |   1.178 ms | 0.22% | 889.928M |    443x |   1.145 ms |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    428x |   1.204 ms | 0.58% |   1.179 ms | 0.22% | 889.577M |    455x |   1.145 ms |      425368 |    FAIL |
|            Random | inline |                 uFP64 |   1048576 |    360x | 981.190 us | 0.91% | 956.632 us | 0.48% |   1.096G |    571x | 888.513 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    418x | 979.481 us | 0.70% | 955.205 us | 0.46% |   1.098G |    580x | 888.286 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    546x | 974.227 us | 0.85% | 949.626 us | 0.50% |   1.104G |    574x | 881.958 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    424x | 915.160 us | 1.60% | 886.156 us | 0.65% |   1.183G |    592x | 904.242 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    562x | 925.004 us | 1.52% | 893.656 us | 0.86% |   1.173G |    592x | 902.248 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    912x | 923.477 us | 1.77% | 891.031 us | 0.70% |   1.177G |    912x | 888.997 us |           0 |    PASS |
|            Random | inline |        FP32_Expansion |   1048576 |    324x | 804.738 us | 1.26% | 779.404 us | 0.86% |   1.345G |    697x | 748.614 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    320x | 628.447 us | 0.41% | 605.157 us | 0.35% |   1.733G |    911x | 571.223 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    632x |   1.619 ms | 0.48% |   1.594 ms | 0.36% | 657.698M |    632x |   1.561 ms |      931956 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    404x |   1.712 ms | 0.35% |   1.687 ms | 0.24% | 621.442M |    404x |   1.596 ms |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    484x |   1.713 ms | 0.34% |   1.688 ms | 0.24% | 621.030M |    484x |   1.596 ms |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    424x |   1.814 ms | 0.42% |   1.790 ms | 0.07% | 585.923M |    424x |   1.690 ms |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    538x |   1.552 ms | 0.45% |   1.526 ms | 0.12% | 686.934M |    538x |   1.510 ms |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    516x |   1.554 ms | 0.37% |   1.530 ms | 0.06% | 685.563M |    516x |   1.512 ms |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    312x |   1.659 ms | 0.18% |   1.635 ms | 0.06% | 641.190M |    323x |   1.618 ms |           0 |    PASS |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    356x | 158.741 us | 2.08% | 135.537 us | 0.76% |   7.736G |  11679x | 127.892 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    496x | 158.550 us | 1.97% | 135.363 us | 0.56% |   7.746G |  11679x | 127.935 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    404x | 158.416 us | 6.81% | 133.573 us | 0.60% |   7.850G |  11679x | 124.763 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    388x | 575.759 us | 1.40% | 550.589 us | 0.29% |   1.904G |    986x | 527.893 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    374x | 576.063 us | 1.44% | 550.599 us | 0.27% |   1.904G |    984x | 528.130 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    356x | 575.959 us | 1.28% | 550.814 us | 0.28% |   1.904G |    982x | 528.099 us |      931956 |    FAIL |
|            Random | inline |      SoftFloat_Inline |   1048576 |    326x |   3.370 ms | 0.19% |   3.345 ms | 0.13% | 313.446M |    326x |   3.180 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    502x |   3.250 ms | 0.11% |   3.226 ms | 0.05% | 325.063M |    502x |   3.049 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    674x |   2.969 ms | 0.26% |   2.944 ms | 0.16% | 356.180M |    674x |   2.802 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    358x |   1.539 ms | 0.67% |   1.513 ms | 0.17% | 692.994M |    358x |   1.505 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    370x |   1.361 ms | 0.24% |   1.338 ms | 0.13% | 783.833M |    394x |   1.327 ms |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    380x |   1.063 ms | 0.49% |   1.039 ms | 0.13% |   1.009G |    508x |   1.028 ms |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    586x | 819.363 us | 0.83% | 794.461 us | 0.14% |   1.320G |    730x | 713.759 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    474x | 820.333 us | 0.98% | 795.009 us | 0.14% |   1.319G |    731x | 713.942 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    534x | 815.406 us | 0.44% | 791.737 us | 0.13% |   1.324G |    733x | 710.599 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    362x | 724.991 us | 1.32% | 699.145 us | 0.33% |   1.500G |    762x | 682.849 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    466x | 726.811 us | 1.15% | 701.736 us | 0.61% |   1.494G |    758x | 684.548 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    398x | 724.018 us | 1.12% | 698.655 us | 0.34% |   1.501G |    763x | 682.309 us |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    320x | 941.554 us | 0.91% | 910.049 us | 0.28% |   1.152G |    580x | 899.473 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    372x | 935.299 us | 0.94% | 907.121 us | 0.28% |   1.156G |    565x | 896.406 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    398x | 944.509 us | 0.27% | 921.069 us | 0.26% |   1.138G |    572x | 910.639 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    360x | 955.411 us | 0.67% | 931.271 us | 0.16% |   1.126G |    571x | 940.120 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    614x | 964.566 us | 1.06% | 940.156 us | 0.90% |   1.115G |    614x | 938.960 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    316x | 967.479 us | 0.76% | 943.342 us | 0.54% |   1.112G |    564x | 945.793 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    342x |   1.574 ms | 0.39% |   1.550 ms | 0.36% | 676.436M |    342x |   1.539 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    342x |   1.395 ms | 0.49% |   1.370 ms | 0.06% | 765.162M |    384x |   1.362 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    424x |   1.121 ms | 0.62% |   1.096 ms | 0.06% | 956.911M |    481x |   1.086 ms |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    414x |   1.558 ms | 0.65% |   1.533 ms | 0.06% | 684.096M |    414x |   1.524 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    346x |   1.381 ms | 0.09% |   1.358 ms | 0.07% | 772.289M |    387x |   1.349 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    396x |   1.111 ms | 0.37% |   1.086 ms | 0.09% | 965.193M |    484x |   1.079 ms |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    478x | 818.234 us | 0.79% | 793.481 us | 0.14% |   1.321G |    688x | 753.069 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    478x | 817.600 us | 0.99% | 793.114 us | 0.13% |   1.322G |    689x | 752.679 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    400x | 816.775 us | 0.85% | 792.011 us | 0.17% |   1.324G |    690x | 751.128 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    472x |   1.210 ms | 0.23% |   1.186 ms | 0.17% | 883.820M |    472x |   1.157 ms |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    528x |   1.210 ms | 0.33% |   1.186 ms | 0.17% | 883.769M |    528x |   1.157 ms |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    426x |   1.210 ms | 0.25% |   1.187 ms | 0.19% | 883.703M |    453x |   1.157 ms |      204580 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA GeForce RTX 4090

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |      uFP64_native |   1048576 |    322x | 114.194 us | 6.23% |  85.448 us | 0.82% |  12.272G |  41601x |  24.246 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |    506x | 105.669 us | 4.65% |  81.747 us | 0.64% |  12.827G |  46902x |  21.222 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    308x | 202.830 us | 3.17% | 174.478 us | 0.46% |   6.010G |  13185x | 108.259 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    618x | 353.179 us | 1.90% | 328.875 us | 1.01% |   3.188G |   1631x | 318.170 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    416x | 203.819 us | 3.65% | 174.805 us | 0.48% |   5.999G |  12864x | 110.372 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    514x | 750.373 us | 0.75% | 725.796 us | 0.20% |   1.445G |    734x | 712.495 us |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    402x | 230.729 us | 3.48% | 201.745 us | 0.44% |   5.198G |  10347x | 139.717 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    310x | 839.569 us | 0.82% | 814.965 us | 0.10% |   1.287G |    652x | 799.618 us |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    374x | 339.644 us | 0.84% | 312.102 us | 0.64% |   3.360G |   2015x | 252.658 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    332x | 959.994 us | 0.56% | 935.991 us | 0.36% |   1.120G |    570x | 920.517 us |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    340x | 558.819 us | 0.89% | 530.656 us | 0.58% |   1.976G |   1112x | 475.973 us |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    432x |   1.036 ms | 0.70% |   1.012 ms | 0.46% |   1.036G |    525x | 992.301 us |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    352x | 989.185 us | 1.60% | 959.335 us | 0.62% |   1.093G |    580x | 912.098 us |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    438x | 919.412 us | 1.91% | 885.122 us | 0.71% |   1.185G |    596x | 861.145 us |       100.00% |           0 |    PASS |
|    compact |       0% |    FP32_Expansion |   1048576 |    516x | 114.139 us | 6.96% |  85.363 us | 0.72% |  12.284G |  41463x |  24.233 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |    318x | 104.896 us | 6.04% |  80.412 us | 0.67% |  13.040G |  47037x |  21.388 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    436x | 142.805 us | 4.86% | 113.806 us | 0.81% |   9.214G |  27534x |  45.229 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    368x | 173.500 us | 4.20% | 148.914 us | 0.76% |   7.041G |  14970x |  95.413 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    430x | 158.187 us | 4.11% | 129.972 us | 0.75% |   8.068G |  20025x |  66.803 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    458x | 321.316 us | 1.93% | 296.946 us | 0.51% |   3.531G |   7104x | 205.318 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    316x | 183.441 us | 0.79% | 156.326 us | 0.62% |   6.708G |  13767x | 102.101 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    474x | 407.675 us | 2.54% | 382.327 us | 0.46% |   2.743G |   1797x | 280.856 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    620x | 269.788 us | 2.28% | 241.118 us | 0.87% |   4.349G |   2460x | 205.561 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    342x | 486.140 us | 0.68% | 462.758 us | 0.48% |   2.266G |   1352x | 383.662 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    636x | 420.358 us | 3.14% | 387.412 us | 1.08% |   2.707G |   1447x | 350.412 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    614x | 566.094 us | 0.64% | 542.579 us | 0.37% |   1.933G |   1096x | 475.951 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    462x | 699.140 us | 1.43% | 670.286 us | 1.21% |   1.564G |    827x | 629.708 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    418x | 634.637 us | 0.93% | 610.236 us | 0.30% |   1.718G |    908x | 572.780 us |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    440x | 114.399 us | 7.25% |  85.280 us | 0.73% |  12.296G |  41673x |  24.128 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |    432x | 105.441 us | 4.15% |  81.548 us | 0.67% |  12.858G |  46992x |  21.225 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    354x | 271.409 us | 5.04% | 237.911 us | 0.40% |   4.407G |   8652x | 171.536 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    448x | 447.615 us | 2.31% | 418.746 us | 1.08% |   2.504G |   1269x | 411.483 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    412x | 270.114 us | 4.16% | 238.463 us | 0.36% |   4.397G |   8433x | 174.052 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    494x |   1.012 ms | 0.66% | 988.027 us | 0.46% |   1.061G |    534x | 980.595 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    328x | 308.901 us | 1.79% | 280.628 us | 0.33% |   3.737G |   2285x | 218.927 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    332x |   1.222 ms | 0.52% |   1.198 ms | 0.37% | 875.618M |    438x |   1.190 ms |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    506x | 480.359 us | 1.44% | 451.576 us | 0.19% |   2.322G |   1314x | 391.220 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    354x |   1.343 ms | 0.64% |   1.317 ms | 0.12% | 796.263M |    399x |   1.309 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    324x | 842.991 us | 1.10% | 812.354 us | 0.12% |   1.291G |    694x | 748.162 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    336x |   1.385 ms | 0.53% |   1.360 ms | 0.07% | 770.848M |    387x |   1.352 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    602x |   1.558 ms | 0.54% |   1.528 ms | 0.09% | 686.041M |    602x |   1.462 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    420x |   1.414 ms | 0.28% |   1.390 ms | 0.07% | 754.384M |    420x |   1.382 ms |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    304x | 113.538 us | 5.44% |  85.329 us | 0.79% |  12.289G |  42831x |  24.190 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |    396x | 105.430 us | 4.20% |  81.988 us | 0.67% |  12.789G |  48183x |  21.270 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    502x | 205.360 us | 4.07% | 175.747 us | 0.49% |   5.966G |  13065x | 109.547 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    560x | 369.707 us | 1.99% | 345.088 us | 0.98% |   3.039G |   1516x | 337.351 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    612x | 204.707 us | 2.65% | 176.199 us | 0.46% |   5.951G |  12741x | 111.749 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    426x | 783.834 us | 0.77% | 759.416 us | 0.31% |   1.381G |    695x | 748.794 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    348x | 232.093 us | 3.95% | 203.071 us | 0.45% |   5.164G |  10212x | 141.673 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    518x | 864.724 us | 0.38% | 841.102 us | 0.23% |   1.247G |    628x | 827.848 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    502x | 342.243 us | 0.58% | 314.795 us | 0.32% |   3.331G |   1999x | 255.150 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    436x | 955.954 us | 0.59% | 932.114 us | 0.44% |   1.125G |    569x | 918.528 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    400x | 561.375 us | 0.88% | 533.042 us | 0.28% |   1.967G |   1095x | 477.189 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    596x |   1.030 ms | 0.94% |   1.005 ms | 0.81% |   1.043G |    596x | 987.378 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    558x |   1.002 ms | 0.78% | 973.272 us | 0.56% |   1.077G |    571x | 925.375 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    484x | 915.970 us | 1.90% | 883.555 us | 0.67% |   1.187G |    596x | 887.564 us |       100.00% |           0 |    PASS |
|    compact |       0% |       Native_FP64 |   1048576 |    534x | 113.987 us | 5.79% |  85.242 us | 0.74% |  12.301G |  40644x |  24.019 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |    430x | 104.709 us | 5.33% |  80.362 us | 0.66% |  13.048G |  46857x |  21.367 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    390x | 193.321 us | 4.06% | 163.806 us | 0.55% |   6.401G |  14685x |  97.501 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    410x | 301.556 us | 2.36% | 277.688 us | 1.63% |   3.776G |   5193x | 264.269 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    530x | 193.425 us | 2.03% | 164.480 us | 0.46% |   6.375G |  14145x |  99.590 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    436x | 721.956 us | 0.92% | 698.083 us | 0.66% |   1.502G |    769x | 684.682 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    340x | 270.280 us | 4.93% | 238.558 us | 0.32% |   4.395G |   8472x | 176.192 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    494x | 835.068 us | 0.84% | 810.320 us | 0.30% |   1.294G |    657x | 795.915 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    304x | 315.586 us | 1.49% | 287.831 us | 0.29% |   3.643G |   6588x | 226.565 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    416x | 843.669 us | 0.80% | 818.879 us | 0.13% |   1.281G |    651x | 802.020 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    310x | 514.229 us | 0.90% | 486.320 us | 0.18% |   2.156G |   1218x | 421.196 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    434x | 845.436 us | 2.54% | 819.494 us | 0.13% |   1.280G |    649x | 801.884 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    414x | 920.512 us | 1.80% | 879.829 us | 0.11% |   1.192G |    640x | 812.589 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    422x | 842.719 us | 0.55% | 818.847 us | 0.13% |   1.281G |    650x | 801.909 us |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |    312x | 114.563 us | 9.16% |  85.073 us | 0.79% |  12.326G |  42831x |  23.926 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    390x | 103.774 us | 6.67% |  80.353 us | 0.63% |  13.050G |  44094x |  21.259 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    494x | 119.204 us | 2.73% |  91.797 us | 0.93% |  11.423G |  44055x |  25.377 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    572x | 104.646 us | 4.04% |  80.431 us | 0.65% |  13.037G |  48183x |  21.435 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    580x | 120.332 us | 4.02% |  92.409 us | 0.80% |  11.347G |  40575x |  27.977 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    396x | 104.308 us | 6.82% |  80.443 us | 0.63% |  13.035G |  23254x |  21.502 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    460x | 122.055 us | 4.48% |  94.075 us | 0.80% |  11.146G |  36711x |  31.962 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    318x | 104.635 us | 6.05% |  80.365 us | 0.67% |  13.048G |  46725x |  21.500 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    624x | 126.528 us | 6.50% |  97.424 us | 0.77% |  10.763G |  35859x |  34.747 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    332x | 104.364 us | 4.35% |  80.360 us | 0.65% |  13.049G |  46812x |  21.524 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    322x | 131.975 us | 4.94% | 103.851 us | 0.76% |  10.097G |  32982x |  38.074 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |    356x | 104.591 us | 5.76% |  80.403 us | 0.65% |  13.042G |  45432x |  21.552 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    336x | 141.449 us | 6.50% | 112.754 us | 0.90% |   9.300G |  31467x |  41.582 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    440x | 104.069 us | 5.83% |  80.376 us | 0.67% |  13.046G |  46725x |  21.535 us |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    384x | 113.808 us | 5.77% |  85.461 us | 0.72% |  12.270G |  41673x |  24.270 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |    380x | 106.007 us | 6.40% |  81.611 us | 0.71% |  12.848G |  48183x |  21.204 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    356x | 275.398 us | 5.51% | 239.020 us | 0.37% |   4.387G |   8613x | 172.730 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    422x | 630.093 us | 1.43% | 605.523 us | 0.92% |   1.732G |    866x | 598.108 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    406x | 271.411 us | 4.29% | 239.595 us | 0.35% |   4.376G |   8424x | 175.109 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    372x |   1.376 ms | 0.36% |   1.352 ms | 0.20% | 775.848M |    390x |   1.338 ms |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    402x | 314.761 us | 0.38% | 287.244 us | 0.29% |   3.650G |   6615x | 226.138 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    344x |   1.542 ms | 0.66% |   1.516 ms | 0.05% | 691.894M |    349x |   1.500 ms |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    306x | 505.455 us | 1.19% | 477.066 us | 0.19% |   2.198G |   1235x | 415.694 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    318x |   1.550 ms | 0.40% |   1.526 ms | 0.05% | 687.249M |    347x |   1.508 ms |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    516x | 894.586 us | 0.90% | 864.556 us | 0.16% |   1.213G |    649x | 799.779 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    418x |   1.553 ms | 0.41% |   1.528 ms | 0.05% | 686.070M |    418x |   1.511 ms |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    418x |   1.664 ms | 0.41% |   1.635 ms | 0.06% | 641.485M |    418x |   1.566 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    318x |   1.556 ms | 0.45% |   1.531 ms | 0.06% | 684.749M |    346x |   1.514 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |  SoftFloat_Inline |   1048576 |    326x | 113.840 us | 5.53% |  85.513 us | 0.69% |  12.262G |  41673x |  24.303 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |    430x | 105.437 us | 3.86% |  81.118 us | 0.64% |  12.926G |  47037x |  21.635 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    436x | 216.413 us | 1.46% | 188.908 us | 0.51% |   5.551G |  11688x | 122.639 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    402x | 552.857 us | 1.54% | 528.325 us | 0.72% |   1.985G |    996x | 513.616 us |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |    458x | 218.193 us | 2.22% | 190.091 us | 0.46% |   5.516G |  11505x | 125.804 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    558x |   1.217 ms | 0.62% |   1.193 ms | 0.36% | 879.152M |    558x |   1.183 ms |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    414x | 314.488 us | 2.73% | 285.139 us | 0.30% |   3.677G |   6708x | 223.326 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    362x |   1.400 ms | 0.18% |   1.377 ms | 0.18% | 761.493M |    383x |   1.369 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    388x | 508.721 us | 1.01% | 480.476 us | 0.23% |   2.182G |   1229x | 417.337 us |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    656x |   1.505 ms | 0.53% |   1.480 ms | 0.33% | 708.406M |    656x |   1.471 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |    532x | 902.106 us | 0.93% | 872.099 us | 0.20% |   1.202G |    644x | 806.104 us |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    526x |   1.545 ms | 0.26% |   1.521 ms | 0.18% | 689.281M |    526x |   1.511 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    396x |   1.692 ms | 0.68% |   1.661 ms | 0.26% | 631.337M |    396x |   1.593 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    412x |   1.575 ms | 0.47% |   1.549 ms | 0.10% | 676.757M |    412x |   1.539 ms |       100.00% |           0 |    PASS |
