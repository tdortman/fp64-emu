# Devices

## [0] `NVIDIA GeForce RTX 5070 Ti`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 70
* SM Default Clock Rate: 2452 MHz
* Global Memory: 15472 MiB Free / 15901 MiB Total
* Global Memory Bus Peak: 896 GB/sec (256-bit DDR @14001MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 49152 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.654760ms GPU, 1.676353ms CPU, 0.50s total GPU, 0.52s total wall, 300x 
Pass: Batch: 1.651140ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [2/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.653990ms GPU, 1.674079ms CPU, 0.65s total GPU, 0.68s total wall, 396x 
Pass: Batch: 1.650135ms GPU, 0.65s total GPU, 0.65s total wall, 396x
Run:  [3/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.654498ms GPU, 1.676339ms CPU, 0.57s total GPU, 0.59s total wall, 342x 
Pass: Batch: 1.651745ms GPU, 0.56s total GPU, 0.56s total wall, 342x
Run:  [4/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 1.681132ms GPU, 1.698889ms CPU, 0.91s total GPU, 0.95s total wall, 544x 
Pass: Batch: 1.675853ms GPU, 0.91s total GPU, 0.91s total wall, 544x
Run:  [5/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 1.681280ms GPU, 1.706798ms CPU, 0.64s total GPU, 0.67s total wall, 380x 
Pass: Batch: 1.676011ms GPU, 0.64s total GPU, 0.64s total wall, 380x
Run:  [6/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 1.681241ms GPU, 1.703094ms CPU, 0.53s total GPU, 0.56s total wall, 318x 
Pass: Batch: 1.675760ms GPU, 0.53s total GPU, 0.53s total wall, 318x
Run:  [7/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 1.555106ms GPU, 1.575061ms CPU, 0.56s total GPU, 0.59s total wall, 362x 
Pass: Batch: 1.510346ms GPU, 0.55s total GPU, 0.55s total wall, 362x
Run:  [8/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 1.551738ms GPU, 1.571044ms CPU, 0.49s total GPU, 0.51s total wall, 314x 
Pass: Batch: 1.506101ms GPU, 0.52s total GPU, 0.52s total wall, 348x
Run:  [9/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 1.558014ms GPU, 1.578577ms CPU, 0.70s total GPU, 0.73s total wall, 450x 
Pass: Batch: 1.512498ms GPU, 0.68s total GPU, 0.68s total wall, 450x
Run:  [10/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 1.402738ms GPU, 1.431354ms CPU, 0.43s total GPU, 0.46s total wall, 308x 
Pass: Batch: 1.393033ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [11/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 1.399567ms GPU, 1.432709ms CPU, 0.44s total GPU, 0.47s total wall, 314x 
Pass: Batch: 1.389609ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [12/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 1.404009ms GPU, 1.434031ms CPU, 0.63s total GPU, 0.66s total wall, 446x 
Pass: Batch: 1.394803ms GPU, 0.62s total GPU, 0.62s total wall, 446x
Run:  [13/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_pure]
Pass: Cold: 1.688927ms GPU, 1.713695ms CPU, 0.60s total GPU, 0.63s total wall, 356x 
Pass: Batch: 1.619255ms GPU, 0.58s total GPU, 0.58s total wall, 356x
Run:  [14/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_pure]
Pass: Cold: 1.686817ms GPU, 1.710656ms CPU, 0.59s total GPU, 0.61s total wall, 348x 
Pass: Batch: 1.616434ms GPU, 0.56s total GPU, 0.56s total wall, 348x
Run:  [15/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_pure]
Pass: Cold: 1.671544ms GPU, 1.695511ms CPU, 0.55s total GPU, 0.58s total wall, 332x 
Pass: Batch: 1.602292ms GPU, 0.53s total GPU, 0.53s total wall, 332x
Run:  [16/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_pure]
Pass: Cold: 1.493285ms GPU, 1.516356ms CPU, 0.57s total GPU, 0.60s total wall, 384x 
Pass: Batch: 1.486136ms GPU, 0.57s total GPU, 0.57s total wall, 384x
Run:  [17/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_pure]
Pass: Cold: 1.489077ms GPU, 1.516523ms CPU, 0.52s total GPU, 0.55s total wall, 352x 
Pass: Batch: 1.481812ms GPU, 0.52s total GPU, 0.52s total wall, 352x
Run:  [18/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_pure]
Pass: Cold: 1.475573ms GPU, 1.500942ms CPU, 0.60s total GPU, 0.63s total wall, 408x 
Pass: Batch: 1.468780ms GPU, 0.60s total GPU, 0.60s total wall, 408x
Run:  [19/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 1.026153ms GPU, 1.065672ms CPU, 0.43s total GPU, 0.47s total wall, 420x 
Pass: Batch: 1.007628ms GPU, 0.52s total GPU, 0.52s total wall, 516x
Run:  [20/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 1.026103ms GPU, 1.057207ms CPU, 0.42s total GPU, 0.45s total wall, 408x 
Pass: Batch: 1.005735ms GPU, 0.52s total GPU, 0.52s total wall, 520x
Run:  [21/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 1.026104ms GPU, 1.064082ms CPU, 0.37s total GPU, 0.40s total wall, 364x 
Pass: Batch: 1.007756ms GPU, 0.52s total GPU, 0.52s total wall, 520x
Run:  [22/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 1.063926ms GPU, 1.094483ms CPU, 0.47s total GPU, 0.51s total wall, 446x 
Pass: Batch: 1.056770ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [23/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 1.064102ms GPU, 1.090232ms CPU, 0.46s total GPU, 0.50s total wall, 436x 
Pass: Batch: 1.057149ms GPU, 0.52s total GPU, 0.52s total wall, 489x
Run:  [24/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 1.063625ms GPU, 1.097761ms CPU, 0.34s total GPU, 0.37s total wall, 322x 
Pass: Batch: 1.057071ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [25/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 3.447563ms GPU, 3.476654ms CPU, 1.41s total GPU, 1.45s total wall, 410x 
Pass: Batch: 3.439673ms GPU, 1.41s total GPU, 1.41s total wall, 410x
Run:  [26/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 3.126027ms GPU, 3.152197ms CPU, 1.09s total GPU, 1.12s total wall, 350x 
Pass: Batch: 3.118782ms GPU, 1.09s total GPU, 1.09s total wall, 350x
Run:  [27/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 2.547372ms GPU, 2.572446ms CPU, 0.98s total GPU, 1.01s total wall, 386x 
Pass: Batch: 2.540106ms GPU, 0.98s total GPU, 0.98s total wall, 386x
Run:  [28/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 3.146367ms GPU, 3.178037ms CPU, 1.20s total GPU, 1.23s total wall, 380x 
Pass: Batch: 3.143149ms GPU, 1.19s total GPU, 1.19s total wall, 380x
Run:  [29/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 2.835888ms GPU, 2.858964ms CPU, 0.88s total GPU, 0.90s total wall, 310x 
Pass: Batch: 2.833722ms GPU, 0.88s total GPU, 0.88s total wall, 310x
Run:  [30/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 2.337272ms GPU, 2.361741ms CPU, 0.93s total GPU, 0.96s total wall, 396x 
Pass: Batch: 2.334164ms GPU, 0.92s total GPU, 0.92s total wall, 396x
Run:  [31/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 1.238309ms GPU, 1.259134ms CPU, 0.39s total GPU, 0.41s total wall, 312x 
Pass: Batch: 1.231469ms GPU, 1.49s total GPU, 1.49s total wall, 1206x
Run:  [32/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 1.234268ms GPU, 1.256941ms CPU, 0.37s total GPU, 0.39s total wall, 300x 
Pass: Batch: 1.227700ms GPU, 1.45s total GPU, 1.45s total wall, 1185x
Run:  [33/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 1.256302ms GPU, 1.278992ms CPU, 0.46s total GPU, 0.49s total wall, 366x 
Pass: Batch: 1.277494ms GPU, 0.51s total GPU, 0.51s total wall, 396x
Run:  [34/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 1.289790ms GPU, 1.312736ms CPU, 0.42s total GPU, 0.45s total wall, 328x 
Pass: Batch: 1.279124ms GPU, 0.52s total GPU, 0.52s total wall, 407x
Run:  [35/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 1.285951ms GPU, 1.306934ms CPU, 0.44s total GPU, 0.46s total wall, 342x 
Pass: Batch: 1.275274ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [36/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 1.305775ms GPU, 1.329386ms CPU, 0.50s total GPU, 0.53s total wall, 380x 
Pass: Batch: 1.295514ms GPU, 0.52s total GPU, 0.52s total wall, 400x
Run:  [37/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.447110ms GPU, 0.471984ms CPU, 0.16s total GPU, 0.18s total wall, 354x 
Pass: Batch: 0.444026ms GPU, 0.52s total GPU, 0.52s total wall, 1161x
Run:  [38/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.447030ms GPU, 0.465931ms CPU, 0.14s total GPU, 0.16s total wall, 322x 
Pass: Batch: 0.444033ms GPU, 0.52s total GPU, 0.52s total wall, 1162x
Run:  [39/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.446778ms GPU, 0.465091ms CPU, 0.24s total GPU, 0.27s total wall, 530x 
Pass: Batch: 0.443908ms GPU, 0.52s total GPU, 0.52s total wall, 1166x
Run:  [40/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.817618ms GPU, 0.839921ms CPU, 0.27s total GPU, 0.30s total wall, 334x 
Pass: Batch: 0.809144ms GPU, 0.52s total GPU, 0.52s total wall, 644x
Run:  [41/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.817795ms GPU, 0.841031ms CPU, 0.33s total GPU, 0.36s total wall, 408x 
Pass: Batch: 0.809195ms GPU, 0.52s total GPU, 0.52s total wall, 646x
Run:  [42/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.817795ms GPU, 0.838920ms CPU, 0.34s total GPU, 0.37s total wall, 420x 
Pass: Batch: 0.809306ms GPU, 0.52s total GPU, 0.52s total wall, 643x
Run:  [43/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.129188ms GPU, 1.150625ms CPU, 0.38s total GPU, 0.40s total wall, 338x 
Pass: Batch: 1.127249ms GPU, 0.53s total GPU, 0.53s total wall, 467x
Run:  [44/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.129599ms GPU, 1.149578ms CPU, 0.40s total GPU, 0.42s total wall, 352x 
Pass: Batch: 1.125066ms GPU, 0.52s total GPU, 0.52s total wall, 466x
Run:  [45/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.129137ms GPU, 1.153121ms CPU, 0.39s total GPU, 0.41s total wall, 342x 
Pass: Batch: 1.126798ms GPU, 0.52s total GPU, 0.52s total wall, 460x
Run:  [46/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 1.198660ms GPU, 1.222378ms CPU, 0.56s total GPU, 0.59s total wall, 466x 
Pass: Batch: 1.192549ms GPU, 0.56s total GPU, 0.56s total wall, 466x
Run:  [47/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 1.198519ms GPU, 1.218606ms CPU, 0.37s total GPU, 0.39s total wall, 308x 
Pass: Batch: 1.192433ms GPU, 0.52s total GPU, 0.52s total wall, 437x
Run:  [48/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 1.198178ms GPU, 1.218504ms CPU, 0.37s total GPU, 0.40s total wall, 312x 
Pass: Batch: 1.192263ms GPU, 0.52s total GPU, 0.52s total wall, 438x
Run:  [49/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.260533ms GPU, 0.278685ms CPU, 0.08s total GPU, 0.10s total wall, 300x 
Pass: Batch: 0.256407ms GPU, 0.51s total GPU, 0.51s total wall, 1992x
Run:  [50/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.260489ms GPU, 0.281030ms CPU, 0.07s total GPU, 0.08s total wall, 256x 
Pass: Batch: 0.256558ms GPU, 0.50s total GPU, 0.50s total wall, 1968x
Run:  [51/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.258406ms GPU, 0.278206ms CPU, 0.10s total GPU, 0.13s total wall, 394x 
Pass: Batch: 0.254504ms GPU, 0.51s total GPU, 0.51s total wall, 1985x
Run:  [52/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.815678ms GPU, 0.843857ms CPU, 0.30s total GPU, 0.34s total wall, 372x 
Pass: Batch: 0.812825ms GPU, 0.53s total GPU, 0.53s total wall, 646x
Run:  [53/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.815630ms GPU, 0.839718ms CPU, 0.48s total GPU, 0.52s total wall, 588x 
Pass: Batch: 0.807308ms GPU, 0.52s total GPU, 0.52s total wall, 644x
Run:  [54/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.815599ms GPU, 0.839355ms CPU, 0.35s total GPU, 0.38s total wall, 426x 
Pass: Batch: 0.822549ms GPU, 0.53s total GPU, 0.53s total wall, 646x
Run:  [55/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.457411ms GPU, 0.479494ms CPU, 0.16s total GPU, 0.18s total wall, 342x 
Pass: Batch: 0.473185ms GPU, 0.54s total GPU, 0.54s total wall, 1145x
Run:  [56/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.457454ms GPU, 0.482006ms CPU, 0.16s total GPU, 0.19s total wall, 352x 
Pass: Batch: 0.471014ms GPU, 0.54s total GPU, 0.54s total wall, 1140x
Run:  [57/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.468339ms GPU, 0.493672ms CPU, 0.16s total GPU, 0.19s total wall, 342x 
Pass: Batch: 0.484178ms GPU, 0.53s total GPU, 0.53s total wall, 1094x
Run:  [58/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.818267ms GPU, 0.845366ms CPU, 0.28s total GPU, 0.31s total wall, 338x 
Pass: Batch: 0.824398ms GPU, 0.53s total GPU, 0.53s total wall, 645x
Run:  [59/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.818514ms GPU, 0.838790ms CPU, 0.31s total GPU, 0.34s total wall, 382x 
Pass: Batch: 0.810588ms GPU, 0.52s total GPU, 0.52s total wall, 643x
Run:  [60/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.818315ms GPU, 0.838383ms CPU, 0.40s total GPU, 0.43s total wall, 488x 
Pass: Batch: 0.810057ms GPU, 0.52s total GPU, 0.52s total wall, 642x
Run:  [61/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 1.360817ms GPU, 1.381731ms CPU, 0.50s total GPU, 0.53s total wall, 370x 
Pass: Batch: 1.317515ms GPU, 0.52s total GPU, 0.52s total wall, 395x
Run:  [62/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 1.360922ms GPU, 1.379749ms CPU, 0.42s total GPU, 0.44s total wall, 310x 
Pass: Batch: 1.317259ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [63/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 1.368972ms GPU, 1.389635ms CPU, 0.45s total GPU, 0.47s total wall, 326x 
Pass: Batch: 1.325796ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [64/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 1.403482ms GPU, 1.425985ms CPU, 0.50s total GPU, 0.52s total wall, 354x 
Pass: Batch: 1.394886ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [65/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 1.403538ms GPU, 1.425170ms CPU, 0.42s total GPU, 0.45s total wall, 302x 
Pass: Batch: 1.394724ms GPU, 0.52s total GPU, 0.52s total wall, 374x
Run:  [66/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 1.410264ms GPU, 1.430492ms CPU, 0.46s total GPU, 0.48s total wall, 326x 
Pass: Batch: 1.402551ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [67/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 2.526347ms GPU, 2.549167ms CPU, 1.33s total GPU, 1.37s total wall, 526x 
Pass: Batch: 2.514255ms GPU, 1.32s total GPU, 1.32s total wall, 526x
Run:  [68/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 2.529884ms GPU, 2.549040ms CPU, 1.09s total GPU, 1.12s total wall, 430x 
Pass: Batch: 2.530059ms GPU, 1.09s total GPU, 1.09s total wall, 430x
Run:  [69/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 2.721801ms GPU, 2.743070ms CPU, 0.94s total GPU, 0.97s total wall, 346x 
Pass: Batch: 2.631636ms GPU, 0.91s total GPU, 0.91s total wall, 346x
Run:  [70/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 2.600275ms GPU, 2.621279ms CPU, 0.80s total GPU, 0.82s total wall, 308x 
Pass: Batch: 2.595192ms GPU, 0.80s total GPU, 0.80s total wall, 308x
Run:  [71/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 2.603001ms GPU, 2.624507ms CPU, 0.82s total GPU, 0.85s total wall, 316x 
Pass: Batch: 2.598170ms GPU, 0.82s total GPU, 0.82s total wall, 316x
Run:  [72/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 2.802482ms GPU, 2.834291ms CPU, 1.04s total GPU, 1.07s total wall, 372x 
Pass: Batch: 2.797474ms GPU, 1.04s total GPU, 1.04s total wall, 372x
Run:  [73/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.156992ms GPU, 1.177764ms CPU, 0.35s total GPU, 0.37s total wall, 304x 
Pass: Batch: 1.124540ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [74/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.157020ms GPU, 1.180772ms CPU, 0.38s total GPU, 0.41s total wall, 330x 
Pass: Batch: 1.124976ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [75/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.161672ms GPU, 1.187338ms CPU, 0.36s total GPU, 0.38s total wall, 310x 
Pass: Batch: 1.129335ms GPU, 0.52s total GPU, 0.52s total wall, 462x
Run:  [76/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.743967ms GPU, 1.767808ms CPU, 0.57s total GPU, 0.60s total wall, 328x 
Pass: Batch: 1.728731ms GPU, 0.57s total GPU, 0.57s total wall, 328x
Run:  [77/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.744006ms GPU, 1.766428ms CPU, 0.59s total GPU, 0.61s total wall, 338x 
Pass: Batch: 1.728985ms GPU, 0.58s total GPU, 0.58s total wall, 338x
Run:  [78/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.744007ms GPU, 1.769533ms CPU, 1.03s total GPU, 1.08s total wall, 592x 
Pass: Batch: 1.728701ms GPU, 1.02s total GPU, 1.02s total wall, 592x
Run:  [79/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.608331ms GPU, 1.626511ms CPU, 0.52s total GPU, 0.54s total wall, 324x 
Pass: Batch: 1.569687ms GPU, 0.52s total GPU, 0.52s total wall, 333x
Run:  [80/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.608379ms GPU, 1.627857ms CPU, 0.49s total GPU, 0.51s total wall, 302x 
Pass: Batch: 1.570193ms GPU, 0.52s total GPU, 0.52s total wall, 332x
Run:  [81/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.611147ms GPU, 1.631290ms CPU, 0.58s total GPU, 0.60s total wall, 358x 
Pass: Batch: 1.572498ms GPU, 0.56s total GPU, 0.56s total wall, 358x
Run:  [82/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.745736ms GPU, 1.764630ms CPU, 0.62s total GPU, 0.65s total wall, 356x 
Pass: Batch: 1.730117ms GPU, 0.62s total GPU, 0.62s total wall, 356x
Run:  [83/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.745703ms GPU, 1.766146ms CPU, 0.54s total GPU, 0.57s total wall, 312x 
Pass: Batch: 1.730409ms GPU, 0.54s total GPU, 0.54s total wall, 312x
Run:  [84/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.745885ms GPU, 1.767919ms CPU, 0.62s total GPU, 0.64s total wall, 354x 
Pass: Batch: 1.730644ms GPU, 0.61s total GPU, 0.61s total wall, 354x
Run:  [85/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.965695ms GPU, 0.986310ms CPU, 0.46s total GPU, 0.50s total wall, 472x 
Pass: Batch: 0.933883ms GPU, 0.52s total GPU, 0.52s total wall, 558x
Run:  [86/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.758527ms GPU, 0.785370ms CPU, 0.25s total GPU, 0.29s total wall, 334x 
Pass: Batch: 0.729255ms GPU, 0.52s total GPU, 0.52s total wall, 710x
Run:  [87/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 2.148260ms GPU, 2.174031ms CPU, 0.84s total GPU, 0.89s total wall, 390x 
Pass: Batch: 2.129518ms GPU, 0.83s total GPU, 0.83s total wall, 390x
Run:  [88/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [89/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [90/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [91/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.080355ms GPU, 0.099925ms CPU, 0.02s total GPU, 0.05s total wall, 304x 
Pass: Batch: 0.034906ms GPU, 0.76s total GPU, 0.76s total wall, 21900x
Run:  [92/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.080439ms GPU, 0.097323ms CPU, 0.02s total GPU, 0.05s total wall, 308x 
Pass: Batch: 0.034948ms GPU, 0.78s total GPU, 0.78s total wall, 22296x
Run:  [93/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.080345ms GPU, 0.098315ms CPU, 0.04s total GPU, 0.07s total wall, 462x 
Pass: Batch: 0.034939ms GPU, 0.76s total GPU, 0.76s total wall, 21792x
Run:  [94/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [95/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [96/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [97/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.082149ms GPU, 0.104207ms CPU, 0.03s total GPU, 0.06s total wall, 382x 
Pass: Batch: 0.046659ms GPU, 0.94s total GPU, 0.94s total wall, 20106x
Run:  [98/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.079843ms GPU, 0.104926ms CPU, 0.03s total GPU, 0.05s total wall, 318x 
Pass: Batch: 0.042932ms GPU, 0.91s total GPU, 0.91s total wall, 21147x
Run:  [99/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.115799ms GPU, 0.138492ms CPU, 0.04s total GPU, 0.07s total wall, 346x 
Pass: Batch: 0.075765ms GPU, 1.15s total GPU, 1.15s total wall, 15213x
Run:  [100/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.526360ms GPU, 0.544101ms CPU, 0.18s total GPU, 0.20s total wall, 334x 
Pass: Batch: 0.522859ms GPU, 0.53s total GPU, 0.53s total wall, 1006x
Run:  [101/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.173410ms GPU, 0.195498ms CPU, 0.06s total GPU, 0.08s total wall, 336x 
Pass: Batch: 0.131520ms GPU, 1.31s total GPU, 1.31s total wall, 9960x
Run:  [102/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 1.404477ms GPU, 1.427606ms CPU, 0.56s total GPU, 0.59s total wall, 396x 
Pass: Batch: 1.400778ms GPU, 0.55s total GPU, 0.55s total wall, 396x
Run:  [103/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.257146ms GPU, 0.280805ms CPU, 0.08s total GPU, 0.10s total wall, 308x 
Pass: Batch: 0.215668ms GPU, 1.42s total GPU, 1.42s total wall, 6576x
Run:  [104/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 1.657373ms GPU, 1.677804ms CPU, 0.72s total GPU, 0.75s total wall, 434x 
Pass: Batch: 1.654199ms GPU, 0.72s total GPU, 0.72s total wall, 434x
Run:  [105/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.506018ms GPU, 0.526981ms CPU, 0.18s total GPU, 0.20s total wall, 354x 
Pass: Batch: 0.467965ms GPU, 0.51s total GPU, 0.51s total wall, 1092x
Run:  [106/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 1.694515ms GPU, 1.712557ms CPU, 0.59s total GPU, 0.62s total wall, 350x 
Pass: Batch: 1.691268ms GPU, 0.59s total GPU, 0.59s total wall, 350x
Run:  [107/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.927565ms GPU, 0.950696ms CPU, 0.28s total GPU, 0.30s total wall, 300x 
Pass: Batch: 0.887255ms GPU, 0.52s total GPU, 0.52s total wall, 583x
Run:  [108/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 1.694479ms GPU, 1.713679ms CPU, 0.77s total GPU, 0.80s total wall, 452x 
Pass: Batch: 1.691347ms GPU, 0.76s total GPU, 0.76s total wall, 452x
Run:  [109/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 1.740429ms GPU, 1.763554ms CPU, 0.71s total GPU, 0.74s total wall, 408x 
Pass: Batch: 1.701632ms GPU, 0.69s total GPU, 0.69s total wall, 408x
Run:  [110/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 1.694539ms GPU, 1.713664ms CPU, 0.52s total GPU, 0.54s total wall, 306x 
Pass: Batch: 1.691224ms GPU, 0.52s total GPU, 0.52s total wall, 309x
Run:  [111/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.082227ms GPU, 0.103002ms CPU, 0.03s total GPU, 0.05s total wall, 312x 
Pass: Batch: 0.047087ms GPU, 0.94s total GPU, 0.94s total wall, 19992x
Run:  [112/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.080094ms GPU, 0.097941ms CPU, 0.03s total GPU, 0.06s total wall, 362x 
Pass: Batch: 0.048052ms GPU, 1.06s total GPU, 1.06s total wall, 22026x
Run:  [113/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.131943ms GPU, 0.151692ms CPU, 0.04s total GPU, 0.06s total wall, 306x 
Pass: Batch: 0.091994ms GPU, 1.20s total GPU, 1.20s total wall, 13095x
Run:  [114/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.582825ms GPU, 0.602497ms CPU, 0.21s total GPU, 0.25s total wall, 364x 
Pass: Batch: 0.578176ms GPU, 0.50s total GPU, 0.50s total wall, 866x
Run:  [115/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.172226ms GPU, 0.192732ms CPU, 0.05s total GPU, 0.08s total wall, 308x 
Pass: Batch: 0.140280ms GPU, 1.41s total GPU, 1.41s total wall, 10050x
Run:  [116/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 1.302148ms GPU, 1.320620ms CPU, 0.53s total GPU, 0.57s total wall, 410x 
Pass: Batch: 1.295730ms GPU, 0.53s total GPU, 0.53s total wall, 410x
Run:  [117/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.249645ms GPU, 0.269258ms CPU, 0.10s total GPU, 0.13s total wall, 408x 
Pass: Batch: 0.213980ms GPU, 1.45s total GPU, 1.45s total wall, 6777x
Run:  [118/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 1.430316ms GPU, 1.450056ms CPU, 0.57s total GPU, 0.60s total wall, 398x 
Pass: Batch: 1.424695ms GPU, 0.57s total GPU, 0.57s total wall, 398x
Run:  [119/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.470639ms GPU, 0.490611ms CPU, 0.16s total GPU, 0.18s total wall, 334x 
Pass: Batch: 0.434378ms GPU, 0.51s total GPU, 0.51s total wall, 1170x
Run:  [120/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 1.444367ms GPU, 1.462928ms CPU, 0.66s total GPU, 0.70s total wall, 458x 
Pass: Batch: 1.437830ms GPU, 0.66s total GPU, 0.66s total wall, 458x
Run:  [121/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.857221ms GPU, 0.878940ms CPU, 0.29s total GPU, 0.32s total wall, 344x 
Pass: Batch: 0.823096ms GPU, 0.52s total GPU, 0.52s total wall, 630x
Run:  [122/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 1.449697ms GPU, 1.473774ms CPU, 0.47s total GPU, 0.49s total wall, 322x 
Pass: Batch: 1.440839ms GPU, 0.52s total GPU, 0.52s total wall, 362x
Run:  [123/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 1.610598ms GPU, 1.633885ms CPU, 0.50s total GPU, 0.52s total wall, 312x 
Pass: Batch: 1.574872ms GPU, 0.52s total GPU, 0.52s total wall, 331x
Run:  [124/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 1.448623ms GPU, 1.467334ms CPU, 0.48s total GPU, 0.51s total wall, 334x 
Pass: Batch: 1.441636ms GPU, 0.52s total GPU, 0.52s total wall, 362x
Run:  [125/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_pure]
Pass: Cold: 0.081920ms GPU, 0.102739ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.047084ms GPU, 0.80s total GPU, 0.80s total wall, 16959x
Run:  [126/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_pure]
Pass: Cold: 0.079872ms GPU, 0.100518ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.048381ms GPU, 1.05s total GPU, 1.05s total wall, 21648x
Run:  [127/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_pure]
Pass: Cold: 0.133580ms GPU, 0.152567ms CPU, 0.05s total GPU, 0.07s total wall, 352x 
Pass: Batch: 0.093527ms GPU, 1.20s total GPU, 1.20s total wall, 12798x
Run:  [128/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_pure]
Pass: Cold: 0.676449ms GPU, 0.694094ms CPU, 0.25s total GPU, 0.28s total wall, 366x 
Pass: Batch: 0.672555ms GPU, 0.52s total GPU, 0.52s total wall, 766x
Run:  [129/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_pure]
Pass: Cold: 0.192705ms GPU, 0.213079ms CPU, 0.07s total GPU, 0.09s total wall, 340x 
Pass: Batch: 0.155053ms GPU, 1.39s total GPU, 1.39s total wall, 8967x
Run:  [130/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_pure]
Pass: Cold: 1.395972ms GPU, 1.413267ms CPU, 0.44s total GPU, 0.46s total wall, 312x 
Pass: Batch: 1.389568ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [131/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_pure]
Pass: Cold: 0.272239ms GPU, 0.291699ms CPU, 0.10s total GPU, 0.13s total wall, 384x 
Pass: Batch: 0.231748ms GPU, 1.44s total GPU, 1.44s total wall, 6219x
Run:  [132/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_pure]
Pass: Cold: 1.504975ms GPU, 1.522033ms CPU, 0.45s total GPU, 0.48s total wall, 302x 
Pass: Batch: 1.499479ms GPU, 0.52s total GPU, 0.52s total wall, 349x
Run:  [133/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_pure]
Pass: Cold: 0.528631ms GPU, 0.549546ms CPU, 0.17s total GPU, 0.19s total wall, 324x 
Pass: Batch: 0.489602ms GPU, 0.51s total GPU, 0.51s total wall, 1041x
Run:  [134/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_pure]
Pass: Cold: 1.519393ms GPU, 1.537514ms CPU, 0.46s total GPU, 0.49s total wall, 306x 
Pass: Batch: 1.513626ms GPU, 0.52s total GPU, 0.52s total wall, 345x
Run:  [135/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_pure]
Pass: Cold: 0.976081ms GPU, 0.997041ms CPU, 0.33s total GPU, 0.35s total wall, 336x 
Pass: Batch: 0.938485ms GPU, 0.52s total GPU, 0.52s total wall, 552x
Run:  [136/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_pure]
Pass: Cold: 1.523937ms GPU, 1.541955ms CPU, 0.64s total GPU, 0.66s total wall, 418x 
Pass: Batch: 1.516412ms GPU, 0.63s total GPU, 0.63s total wall, 418x
Run:  [137/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_pure]
Pass: Cold: 1.845307ms GPU, 1.873717ms CPU, 0.67s total GPU, 0.70s total wall, 362x 
Pass: Batch: 1.806882ms GPU, 0.65s total GPU, 0.65s total wall, 362x
Run:  [138/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_pure]
Pass: Cold: 1.523930ms GPU, 1.542985ms CPU, 0.48s total GPU, 0.50s total wall, 316x 
Pass: Batch: 1.518009ms GPU, 0.52s total GPU, 0.52s total wall, 344x
Run:  [139/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.082107ms GPU, 0.101507ms CPU, 0.03s total GPU, 0.05s total wall, 318x 
Pass: Batch: 0.047080ms GPU, 0.97s total GPU, 0.97s total wall, 20499x
Run:  [140/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.079872ms GPU, 0.096838ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.043320ms GPU, 0.94s total GPU, 0.94s total wall, 21669x
Run:  [141/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.197445ms GPU, 0.219956ms CPU, 0.07s total GPU, 0.09s total wall, 340x 
Pass: Batch: 0.157070ms GPU, 1.32s total GPU, 1.32s total wall, 8373x
Run:  [142/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.888400ms GPU, 0.909454ms CPU, 0.34s total GPU, 0.38s total wall, 384x 
Pass: Batch: 0.884769ms GPU, 0.52s total GPU, 0.52s total wall, 589x
Run:  [143/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.269931ms GPU, 0.289527ms CPU, 0.11s total GPU, 0.15s total wall, 426x 
Pass: Batch: 0.230860ms GPU, 1.41s total GPU, 1.41s total wall, 6114x
Run:  [144/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 2.171403ms GPU, 2.191742ms CPU, 0.81s total GPU, 0.84s total wall, 372x 
Pass: Batch: 2.168758ms GPU, 0.81s total GPU, 0.81s total wall, 372x
Run:  [145/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.430118ms GPU, 0.450356ms CPU, 0.17s total GPU, 0.20s total wall, 390x 
Pass: Batch: 0.391780ms GPU, 1.50s total GPU, 1.50s total wall, 3825x
Run:  [146/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 2.563363ms GPU, 2.584262ms CPU, 1.08s total GPU, 1.12s total wall, 422x 
Pass: Batch: 2.559367ms GPU, 1.08s total GPU, 1.08s total wall, 422x
Run:  [147/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.877667ms GPU, 0.896999ms CPU, 0.31s total GPU, 0.33s total wall, 348x 
Pass: Batch: 0.839808ms GPU, 0.52s total GPU, 0.52s total wall, 615x
Run:  [148/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 2.819850ms GPU, 2.843031ms CPU, 1.42s total GPU, 1.46s total wall, 502x 
Pass: Batch: 2.813991ms GPU, 1.41s total GPU, 1.41s total wall, 502x
Run:  [149/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 1.651803ms GPU, 1.672909ms CPU, 0.63s total GPU, 0.66s total wall, 380x 
Pass: Batch: 1.617933ms GPU, 0.61s total GPU, 0.61s total wall, 380x
Run:  [150/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 2.901742ms GPU, 2.923766ms CPU, 1.01s total GPU, 1.04s total wall, 348x 
Pass: Batch: 2.898144ms GPU, 1.01s total GPU, 1.01s total wall, 348x
Run:  [151/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 3.199370ms GPU, 3.220639ms CPU, 1.70s total GPU, 1.74s total wall, 532x 
Pass: Batch: 3.163109ms GPU, 1.68s total GPU, 1.68s total wall, 532x
Run:  [152/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 2.958293ms GPU, 2.978404ms CPU, 1.00s total GPU, 1.02s total wall, 338x 
Pass: Batch: 2.955279ms GPU, 1.00s total GPU, 1.00s total wall, 338x
Run:  [153/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.082478ms GPU, 0.102961ms CPU, 0.03s total GPU, 0.05s total wall, 342x 
Pass: Batch: 0.047084ms GPU, 0.96s total GPU, 0.96s total wall, 20313x
Run:  [154/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.078544ms GPU, 0.094734ms CPU, 0.03s total GPU, 0.06s total wall, 378x 
Pass: Batch: 0.056667ms GPU, 1.23s total GPU, 1.23s total wall, 21705x
Run:  [155/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.258928ms GPU, 0.279612ms CPU, 0.08s total GPU, 0.11s total wall, 324x 
Pass: Batch: 0.115365ms GPU, 0.75s total GPU, 0.75s total wall, 6516x
Run:  [156/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 1.975866ms GPU, 1.998441ms CPU, 0.70s total GPU, 0.73s total wall, 356x 
Pass: Batch: 1.867359ms GPU, 0.66s total GPU, 0.66s total wall, 356x
Run:  [157/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.331937ms GPU, 0.351003ms CPU, 0.10s total GPU, 0.13s total wall, 316x 
Pass: Batch: 0.194701ms GPU, 0.98s total GPU, 0.98s total wall, 5034x
Run:  [158/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 2.905231ms GPU, 2.927356ms CPU, 1.08s total GPU, 1.11s total wall, 372x 
Pass: Batch: 2.829494ms GPU, 1.05s total GPU, 1.05s total wall, 372x
Run:  [159/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.457024ms GPU, 0.476638ms CPU, 0.15s total GPU, 0.17s total wall, 326x 
Pass: Batch: 0.312684ms GPU, 1.16s total GPU, 1.16s total wall, 3723x
Run:  [160/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 2.710455ms GPU, 2.730171ms CPU, 1.47s total GPU, 1.51s total wall, 544x 
Pass: Batch: 2.634852ms GPU, 1.43s total GPU, 1.43s total wall, 544x
Run:  [161/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.848599ms GPU, 0.871269ms CPU, 0.37s total GPU, 0.41s total wall, 440x 
Pass: Batch: 0.730439ms GPU, 1.40s total GPU, 1.40s total wall, 1917x
Run:  [162/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 2.557616ms GPU, 2.577611ms CPU, 1.10s total GPU, 1.13s total wall, 430x 
Pass: Batch: 2.506280ms GPU, 1.08s total GPU, 1.08s total wall, 430x
Run:  [163/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 1.660227ms GPU, 1.682329ms CPU, 0.65s total GPU, 0.68s total wall, 390x 
Pass: Batch: 1.590600ms GPU, 0.62s total GPU, 0.62s total wall, 390x
Run:  [164/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 2.577012ms GPU, 2.596424ms CPU, 1.21s total GPU, 1.24s total wall, 468x 
Pass: Batch: 2.528024ms GPU, 1.18s total GPU, 1.18s total wall, 468x
Run:  [165/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 3.193044ms GPU, 3.214956ms CPU, 1.72s total GPU, 1.76s total wall, 540x 
Pass: Batch: 3.123553ms GPU, 1.69s total GPU, 1.69s total wall, 540x
Run:  [166/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 2.599038ms GPU, 2.619733ms CPU, 1.00s total GPU, 1.03s total wall, 384x 
Pass: Batch: 2.552645ms GPU, 0.98s total GPU, 0.98s total wall, 384x
Run:  [167/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.082257ms GPU, 0.103636ms CPU, 0.02s total GPU, 0.05s total wall, 300x 
Pass: Batch: 0.047081ms GPU, 0.97s total GPU, 0.97s total wall, 20541x
Run:  [168/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.080178ms GPU, 0.099168ms CPU, 0.02s total GPU, 0.04s total wall, 274x 
Pass: Batch: 0.042990ms GPU, 0.92s total GPU, 0.92s total wall, 21432x
Run:  [169/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.100183ms GPU, 0.119454ms CPU, 0.05s total GPU, 0.09s total wall, 490x 
Pass: Batch: 0.062685ms GPU, 1.08s total GPU, 1.08s total wall, 17208x
Run:  [170/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.191884ms GPU, 0.210679ms CPU, 0.10s total GPU, 0.15s total wall, 522x 
Pass: Batch: 0.119505ms GPU, 1.37s total GPU, 1.37s total wall, 11475x
Run:  [171/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.127743ms GPU, 0.146332ms CPU, 0.04s total GPU, 0.07s total wall, 330x 
Pass: Batch: 0.110204ms GPU, 1.41s total GPU, 1.41s total wall, 12825x
Run:  [172/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.345198ms GPU, 0.361491ms CPU, 0.14s total GPU, 0.18s total wall, 408x 
Pass: Batch: 0.230829ms GPU, 0.51s total GPU, 0.51s total wall, 2213x
Run:  [173/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.165870ms GPU, 0.184408ms CPU, 0.06s total GPU, 0.10s total wall, 374x 
Pass: Batch: 0.147464ms GPU, 1.46s total GPU, 1.46s total wall, 9900x
Run:  [174/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.418967ms GPU, 0.435876ms CPU, 0.23s total GPU, 0.28s total wall, 544x 
Pass: Batch: 0.311388ms GPU, 0.53s total GPU, 0.53s total wall, 1709x
Run:  [175/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.279897ms GPU, 0.299642ms CPU, 0.09s total GPU, 0.12s total wall, 314x 
Pass: Batch: 0.260945ms GPU, 0.51s total GPU, 0.51s total wall, 1950x
Run:  [176/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.519114ms GPU, 0.535487ms CPU, 0.17s total GPU, 0.20s total wall, 322x 
Pass: Batch: 0.446282ms GPU, 0.52s total GPU, 0.52s total wall, 1162x
Run:  [177/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.460671ms GPU, 0.480992ms CPU, 0.18s total GPU, 0.22s total wall, 400x 
Pass: Batch: 0.443313ms GPU, 0.51s total GPU, 0.51s total wall, 1161x
Run:  [178/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.648309ms GPU, 0.666587ms CPU, 0.20s total GPU, 0.24s total wall, 316x 
Pass: Batch: 0.590737ms GPU, 0.52s total GPU, 0.52s total wall, 883x
Run:  [179/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.820588ms GPU, 0.845065ms CPU, 0.27s total GPU, 0.30s total wall, 326x 
Pass: Batch: 0.797488ms GPU, 0.52s total GPU, 0.52s total wall, 655x
Run:  [180/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.769971ms GPU, 0.793823ms CPU, 0.24s total GPU, 0.28s total wall, 316x 
Pass: Batch: 0.741392ms GPU, 0.52s total GPU, 0.52s total wall, 704x
Run:  [181/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.081920ms GPU, 0.100943ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.047075ms GPU, 0.96s total GPU, 0.96s total wall, 20430x
Run:  [182/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.079872ms GPU, 0.096053ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.042936ms GPU, 0.93s total GPU, 0.93s total wall, 21573x
Run:  [183/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.088509ms GPU, 0.107015ms CPU, 0.04s total GPU, 0.06s total wall, 404x 
Pass: Batch: 0.047225ms GPU, 0.97s total GPU, 0.97s total wall, 20439x
Run:  [184/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.079929ms GPU, 0.095611ms CPU, 0.03s total GPU, 0.05s total wall, 318x 
Pass: Batch: 0.043164ms GPU, 0.92s total GPU, 0.92s total wall, 21330x
Run:  [185/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.092521ms GPU, 0.114762ms CPU, 0.03s total GPU, 0.06s total wall, 336x 
Pass: Batch: 0.049269ms GPU, 1.03s total GPU, 1.03s total wall, 20934x
Run:  [186/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.079875ms GPU, 0.096832ms CPU, 0.04s total GPU, 0.07s total wall, 440x 
Pass: Batch: 0.043285ms GPU, 0.93s total GPU, 0.93s total wall, 21489x
Run:  [187/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.096800ms GPU, 0.116143ms CPU, 0.04s total GPU, 0.06s total wall, 390x 
Pass: Batch: 0.051351ms GPU, 1.08s total GPU, 1.08s total wall, 21075x
Run:  [188/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.079903ms GPU, 0.096011ms CPU, 0.04s total GPU, 0.07s total wall, 442x 
Pass: Batch: 0.043311ms GPU, 0.95s total GPU, 0.95s total wall, 22017x
Run:  [189/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.106496ms GPU, 0.125001ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.057295ms GPU, 1.17s total GPU, 1.17s total wall, 20430x
Run:  [190/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.079877ms GPU, 0.099236ms CPU, 0.03s total GPU, 0.06s total wall, 404x 
Pass: Batch: 0.043313ms GPU, 0.93s total GPU, 0.93s total wall, 21360x
Run:  [191/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.123265ms GPU, 0.141963ms CPU, 0.04s total GPU, 0.06s total wall, 320x 
Pass: Batch: 0.063465ms GPU, 1.18s total GPU, 1.18s total wall, 18597x
Run:  [192/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.079931ms GPU, 0.096797ms CPU, 0.03s total GPU, 0.05s total wall, 314x 
Pass: Batch: 0.043306ms GPU, 0.94s total GPU, 0.94s total wall, 21717x
Run:  [193/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.150252ms GPU, 0.172680ms CPU, 0.05s total GPU, 0.07s total wall, 306x 
Pass: Batch: 0.081485ms GPU, 1.28s total GPU, 1.28s total wall, 15678x
Run:  [194/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.079924ms GPU, 0.096417ms CPU, 0.03s total GPU, 0.05s total wall, 332x 
Pass: Batch: 0.043275ms GPU, 0.94s total GPU, 0.94s total wall, 21753x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 5070 Ti

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|--------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |           Native_FP64 |   1048576 |    300x |   1.676 ms |  0.49% |   1.655 ms | 0.39% | 633.673M |    317x |   1.651 ms |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |    396x |   1.674 ms |  0.34% |   1.654 ms | 0.11% | 633.967M |    396x |   1.650 ms |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |    342x |   1.676 ms |  1.61% |   1.654 ms | 0.11% | 633.773M |    342x |   1.652 ms |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    544x |   1.699 ms |  0.76% |   1.681 ms | 0.09% | 623.732M |    544x |   1.676 ms |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    380x |   1.707 ms |  2.19% |   1.681 ms | 0.09% | 623.677M |    380x |   1.676 ms |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    318x |   1.703 ms |  0.41% |   1.681 ms | 0.09% | 623.692M |    318x |   1.676 ms |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |    362x |   1.575 ms |  0.71% |   1.555 ms | 0.56% | 674.280M |    362x |   1.510 ms |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    314x |   1.571 ms |  0.59% |   1.552 ms | 0.56% | 675.743M |    348x |   1.506 ms |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    450x |   1.579 ms |  0.62% |   1.558 ms | 0.55% | 673.021M |    450x |   1.512 ms |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    308x |   1.431 ms |  1.83% |   1.403 ms | 0.10% | 747.521M |    373x |   1.393 ms |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    314x |   1.433 ms |  2.28% |   1.400 ms | 0.11% | 749.214M |    373x |   1.390 ms |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    446x |   1.434 ms |  1.80% |   1.404 ms | 0.12% | 746.844M |    446x |   1.395 ms |           0 |    PASS |
|            Random | inline |            uFP64_pure |   1048576 |    356x |   1.714 ms |  0.71% |   1.689 ms | 0.58% | 620.853M |    356x |   1.619 ms |           0 |    PASS |
|     NearCollinear | inline |            uFP64_pure |   1048576 |    348x |   1.711 ms |  0.82% |   1.687 ms | 0.61% | 621.630M |    348x |   1.616 ms |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_pure |   1048576 |    332x |   1.696 ms |  0.81% |   1.672 ms | 0.60% | 627.310M |    332x |   1.602 ms |           0 |    PASS |
|            Random |   call |            uFP64_pure |   1048576 |    384x |   1.516 ms |  0.38% |   1.493 ms | 0.13% | 702.194M |    384x |   1.486 ms |           0 |    PASS |
|     NearCollinear |   call |            uFP64_pure |   1048576 |    352x |   1.517 ms |  2.15% |   1.489 ms | 0.12% | 704.179M |    352x |   1.482 ms |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_pure |   1048576 |    408x |   1.501 ms |  0.71% |   1.476 ms | 0.13% | 710.623M |    408x |   1.469 ms |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    420x |   1.066 ms |  6.27% |   1.026 ms | 0.57% |   1.022G |    516x |   1.008 ms |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    408x |   1.057 ms |  0.78% |   1.026 ms | 0.52% |   1.022G |    520x |   1.006 ms |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    364x |   1.064 ms |  5.25% |   1.026 ms | 0.53% |   1.022G |    520x |   1.008 ms |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    446x |   1.094 ms |  0.86% |   1.064 ms | 0.22% | 985.573M |    490x |   1.057 ms |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    436x |   1.090 ms |  0.57% |   1.064 ms | 0.22% | 985.410M |    489x |   1.057 ms |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    322x |   1.098 ms |  4.13% |   1.064 ms | 0.22% | 985.852M |    490x |   1.057 ms |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    410x |   3.477 ms |  1.63% |   3.448 ms | 0.09% | 304.150M |    410x |   3.440 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    350x |   3.152 ms |  0.60% |   3.126 ms | 0.10% | 335.434M |    350x |   3.119 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    386x |   2.572 ms |  0.24% |   2.547 ms | 0.08% | 411.630M |    386x |   2.540 ms |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    380x |   3.178 ms |  0.44% |   3.146 ms | 0.07% | 333.266M |    380x |   3.143 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    310x |   2.859 ms |  0.26% |   2.836 ms | 0.07% | 369.752M |    310x |   2.834 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    396x |   2.362 ms |  0.65% |   2.337 ms | 0.08% | 448.632M |    396x |   2.334 ms |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    312x |   1.259 ms |  0.57% |   1.238 ms | 0.12% | 846.781M |   1206x |   1.231 ms |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    300x |   1.257 ms |  2.58% |   1.234 ms | 0.10% | 849.553M |   1185x |   1.228 ms |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    366x |   1.279 ms |  0.39% |   1.256 ms | 0.12% | 834.653M |    396x |   1.277 ms |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    328x |   1.313 ms |  0.73% |   1.290 ms | 0.09% | 812.982M |    407x |   1.279 ms |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    342x |   1.307 ms |  0.31% |   1.286 ms | 0.09% | 815.409M |    408x |   1.275 ms |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    380x |   1.329 ms |  0.66% |   1.306 ms | 0.10% | 803.030M |    400x |   1.296 ms |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |    354x | 471.984 us | 10.22% | 447.110 us | 0.28% |   2.345G |   1161x | 444.026 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    322x | 465.931 us |  1.56% | 447.030 us | 0.26% |   2.346G |   1162x | 444.033 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |    530x | 465.091 us |  1.05% | 446.778 us | 0.22% |   2.347G |   1166x | 443.908 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    334x | 839.921 us |  1.66% | 817.618 us | 0.25% |   1.282G |    644x | 809.144 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    408x | 841.031 us |  2.66% | 817.795 us | 0.24% |   1.282G |    646x | 809.195 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    420x | 838.920 us |  0.81% | 817.795 us | 0.26% |   1.282G |    643x | 809.306 us |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |    338x |   1.151 ms |  0.99% |   1.129 ms | 0.91% | 928.611M |    467x |   1.127 ms |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    352x |   1.150 ms |  1.40% |   1.130 ms | 0.83% | 928.273M |    466x |   1.125 ms |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    342x |   1.153 ms |  3.17% |   1.129 ms | 0.88% | 928.652M |    460x |   1.127 ms |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    466x |   1.222 ms |  0.82% |   1.199 ms | 0.26% | 874.790M |    466x |   1.193 ms |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    308x |   1.219 ms |  0.38% |   1.199 ms | 0.25% | 874.893M |    437x |   1.192 ms |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    312x |   1.219 ms |  0.67% |   1.198 ms | 0.24% | 875.142M |    438x |   1.192 ms |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    300x | 278.685 us |  1.46% | 260.533 us | 0.35% |   4.025G |   1992x | 256.407 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    256x | 281.030 us |  1.62% | 260.489 us | 0.35% |   4.025G |   1968x | 256.558 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    394x | 278.206 us |  3.23% | 258.406 us | 0.31% |   4.058G |   1985x | 254.504 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    372x | 843.857 us |  4.42% | 815.678 us | 0.22% |   1.286G |    646x | 812.825 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    588x | 839.718 us |  0.89% | 815.630 us | 0.21% |   1.286G |    644x | 807.308 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    426x | 839.355 us |  3.93% | 815.599 us | 0.21% |   1.286G |    646x | 822.549 us |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    342x | 479.494 us |  4.09% | 457.411 us | 0.23% |   2.292G |   1145x | 473.185 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    352x | 482.006 us |  5.30% | 457.454 us | 0.23% |   2.292G |   1140x | 471.014 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    342x | 493.672 us |  8.73% | 468.339 us | 0.34% |   2.239G |   1094x | 484.178 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    338x | 845.366 us |  3.44% | 818.267 us | 0.26% |   1.281G |    645x | 824.398 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    382x | 838.790 us |  0.52% | 818.514 us | 0.24% |   1.281G |    643x | 810.588 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    488x | 838.383 us |  0.51% | 818.315 us | 0.25% |   1.281G |    642x | 810.057 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    370x |   1.382 ms |  0.52% |   1.361 ms | 0.10% | 770.549M |    395x |   1.318 ms |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    310x |   1.380 ms |  0.31% |   1.361 ms | 0.09% | 770.489M |    394x |   1.317 ms |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    326x |   1.390 ms |  0.44% |   1.369 ms | 0.10% | 765.959M |    393x |   1.326 ms |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    354x |   1.426 ms |  0.89% |   1.403 ms | 0.15% | 747.125M |    373x |   1.395 ms |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    302x |   1.425 ms |  0.38% |   1.404 ms | 0.15% | 747.095M |    374x |   1.395 ms |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    326x |   1.430 ms |  0.29% |   1.410 ms | 0.10% | 743.532M |    373x |   1.403 ms |         442 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    526x |   2.549 ms |  0.61% |   2.526 ms | 0.57% | 415.056M |    526x |   2.514 ms |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    430x |   2.549 ms |  0.65% |   2.530 ms | 0.64% | 414.476M |    430x |   2.530 ms |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    346x |   2.743 ms |  0.33% |   2.722 ms | 0.13% | 385.251M |    346x |   2.632 ms |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    308x |   2.621 ms |  0.21% |   2.600 ms | 0.08% | 403.256M |    308x |   2.595 ms |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    316x |   2.625 ms |  0.20% |   2.603 ms | 0.09% | 402.833M |    316x |   2.598 ms |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    372x |   2.834 ms |  2.32% |   2.802 ms | 0.07% | 374.160M |    372x |   2.797 ms |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    304x |   1.178 ms |  1.67% |   1.157 ms | 0.11% | 906.295M |    463x |   1.125 ms |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    330x |   1.181 ms |  3.09% |   1.157 ms | 0.11% | 906.273M |    463x |   1.125 ms |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    310x |   1.187 ms |  2.12% |   1.162 ms | 0.12% | 902.644M |    462x |   1.129 ms |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    328x |   1.768 ms |  1.07% |   1.744 ms | 0.20% | 601.259M |    328x |   1.729 ms |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    338x |   1.766 ms |  0.59% |   1.744 ms | 0.19% | 601.246M |    338x |   1.729 ms |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    592x |   1.770 ms |  0.94% |   1.744 ms | 0.21% | 601.245M |    592x |   1.729 ms |      204580 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    324x |   1.627 ms |  0.21% |   1.608 ms | 0.09% | 651.965M |    333x |   1.570 ms |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    302x |   1.628 ms |  0.65% |   1.608 ms | 0.10% | 651.946M |    332x |   1.570 ms |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    358x |   1.631 ms |  0.42% |   1.611 ms | 0.10% | 650.826M |    358x |   1.572 ms |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    356x |   1.765 ms |  0.27% |   1.746 ms | 0.16% | 600.650M |    356x |   1.730 ms |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    312x |   1.766 ms |  0.25% |   1.746 ms | 0.16% | 600.661M |    312x |   1.730 ms |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    354x |   1.768 ms |  0.34% |   1.746 ms | 0.17% | 600.599M |    354x |   1.731 ms |      425368 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |    472x | 986.310 us |  0.82% | 965.695 us | 0.65% |   1.086G |    558x | 933.883 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    334x | 785.370 us |  5.74% | 758.527 us | 0.64% |   1.382G |    710x | 729.255 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    390x |   2.174 ms |  0.98% |   2.148 ms | 0.41% | 488.105M |    390x |   2.130 ms |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |    304x |  99.925 us | 31.24% |  80.355 us | 1.13% |  13.049G |  21900x |  34.906 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    308x |  97.323 us |  2.17% |  80.439 us | 1.17% |  13.036G |  22296x |  34.948 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    462x |  98.315 us |  4.64% |  80.345 us | 1.13% |  13.051G |  21792x |  34.939 us |      931956 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA GeForce RTX 5070 Ti

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|--------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |       Native_FP64 |   1048576 |    382x | 104.207 us |  6.12% |  82.149 us | 0.81% |  12.764G |  20106x |  46.659 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |    318x | 104.926 us | 39.40% |  79.843 us | 0.93% |  13.133G |  21147x |  42.932 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    346x | 138.492 us |  6.31% | 115.799 us | 0.97% |   9.055G |  15213x |  75.765 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    334x | 544.101 us |  1.56% | 526.360 us | 1.16% |   1.992G |   1006x | 522.859 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    336x | 195.498 us |  5.50% | 173.410 us | 0.66% |   6.047G |   9960x | 131.520 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    396x |   1.428 ms |  2.52% |   1.404 ms | 0.48% | 746.595M |    396x |   1.401 ms |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    308x | 280.805 us |  4.23% | 257.146 us | 0.46% |   4.078G |   6576x | 215.668 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    434x |   1.678 ms |  0.47% |   1.657 ms | 0.23% | 632.674M |    434x |   1.654 ms |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    354x | 526.981 us |  1.41% | 506.018 us | 0.40% |   2.072G |   1092x | 467.965 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    350x |   1.713 ms |  0.18% |   1.695 ms | 0.09% | 618.806M |    350x |   1.691 ms |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    300x | 950.696 us |  0.48% | 927.565 us | 0.21% |   1.130G |    583x | 887.255 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    452x |   1.714 ms |  0.32% |   1.694 ms | 0.09% | 618.819M |    452x |   1.691 ms |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    408x |   1.764 ms |  0.71% |   1.740 ms | 0.16% | 602.481M |    408x |   1.702 ms |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    306x |   1.714 ms |  0.20% |   1.695 ms | 0.08% | 618.797M |    309x |   1.691 ms |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    312x | 103.002 us |  5.60% |  82.227 us | 0.92% |  12.752G |  19992x |  47.087 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |    362x |  97.941 us |  7.31% |  80.094 us | 0.85% |  13.092G |  22026x |  48.052 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    306x | 151.692 us |  2.96% | 131.943 us | 0.78% |   7.947G |  13095x |  91.994 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    364x | 602.497 us |  2.08% | 582.825 us | 0.80% |   1.799G |    866x | 578.176 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    308x | 192.732 us |  3.04% | 172.226 us | 0.61% |   6.088G |  10050x | 140.280 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    410x |   1.321 ms |  0.56% |   1.302 ms | 0.31% | 805.266M |    410x |   1.296 ms |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    408x | 269.258 us |  1.22% | 249.645 us | 0.54% |   4.200G |   6777x | 213.980 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    398x |   1.450 ms |  0.37% |   1.430 ms | 0.13% | 733.108M |    398x |   1.425 ms |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    334x | 490.611 us |  1.43% | 470.639 us | 0.33% |   2.228G |   1170x | 434.378 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    458x |   1.463 ms |  0.33% |   1.444 ms | 0.13% | 725.976M |    458x |   1.438 ms |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    344x | 878.940 us |  0.50% | 857.221 us | 0.26% |   1.223G |    630x | 823.096 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    322x |   1.474 ms |  1.70% |   1.450 ms | 0.14% | 723.307M |    362x |   1.441 ms |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    312x |   1.634 ms |  0.91% |   1.611 ms | 0.15% | 651.048M |    331x |   1.575 ms |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    334x |   1.467 ms |  0.22% |   1.449 ms | 0.11% | 723.843M |    362x |   1.442 ms |       100.00% |           0 |    PASS |
|    compact |       0% |        uFP64_pure |   1048576 |     10x | 102.739 us |  2.75% |  81.920 us | 0.00% |  12.800G |  16959x |  47.084 us |         0.00% |           0 |    PASS |
|      fused |       0% |        uFP64_pure |   1048576 |     10x | 100.518 us |  4.13% |  79.872 us | 0.00% |  13.128G |  21648x |  48.381 us |         0.00% |           0 |    PASS |
|    compact |       1% |        uFP64_pure |   1048576 |    352x | 152.567 us |  1.35% | 133.580 us | 0.71% |   7.850G |  12798x |  93.527 us |         1.00% |           0 |    PASS |
|      fused |       1% |        uFP64_pure |   1048576 |    366x | 694.094 us |  0.94% | 676.449 us | 0.71% |   1.550G |    766x | 672.555 us |         1.00% |           0 |    PASS |
|    compact |       5% |        uFP64_pure |   1048576 |    340x | 213.079 us |  6.66% | 192.705 us | 0.53% |   5.441G |   8967x | 155.053 us |         5.00% |           0 |    PASS |
|      fused |       5% |        uFP64_pure |   1048576 |    312x |   1.413 ms |  0.23% |   1.396 ms | 0.19% | 751.144M |    376x |   1.390 ms |         5.00% |           0 |    PASS |
|    compact |      10% |        uFP64_pure |   1048576 |    384x | 291.699 us |  0.74% | 272.239 us | 0.46% |   3.852G |   6219x | 231.748 us |        10.00% |           0 |    PASS |
|      fused |      10% |        uFP64_pure |   1048576 |    302x |   1.522 ms |  0.16% |   1.505 ms | 0.11% | 696.740M |    349x |   1.499 ms |        10.00% |           0 |    PASS |
|    compact |      25% |        uFP64_pure |   1048576 |    324x | 549.546 us |  0.97% | 528.631 us | 0.30% |   1.984G |   1041x | 489.602 us |        25.00% |           0 |    PASS |
|      fused |      25% |        uFP64_pure |   1048576 |    306x |   1.538 ms |  0.31% |   1.519 ms | 0.13% | 690.128M |    345x |   1.514 ms |        25.00% |           0 |    PASS |
|    compact |      50% |        uFP64_pure |   1048576 |    336x | 997.041 us |  0.42% | 976.081 us | 0.27% |   1.074G |    552x | 938.485 us |        50.00% |           0 |    PASS |
|      fused |      50% |        uFP64_pure |   1048576 |    418x |   1.542 ms |  0.20% |   1.524 ms | 0.14% | 688.070M |    418x |   1.516 ms |        50.00% |           0 |    PASS |
|    compact |     100% |        uFP64_pure |   1048576 |    362x |   1.874 ms |  1.66% |   1.845 ms | 0.18% | 568.239M |    362x |   1.807 ms |       100.00% |           0 |    PASS |
|      fused |     100% |        uFP64_pure |   1048576 |    316x |   1.543 ms |  1.02% |   1.524 ms | 0.13% | 688.073M |    344x |   1.518 ms |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    318x | 101.507 us |  3.50% |  82.107 us | 0.76% |  12.771G |  20499x |  47.080 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |     10x |  96.838 us |  2.02% |  79.872 us | 0.00% |  13.128G |  21669x |  43.320 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    340x | 219.956 us |  6.82% | 197.445 us | 0.54% |   5.311G |   8373x | 157.070 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    384x | 909.454 us |  3.94% | 888.400 us | 0.81% |   1.180G |    589x | 884.769 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    426x | 289.527 us |  1.72% | 269.931 us | 0.50% |   3.885G |   6114x | 230.860 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    372x |   2.192 ms |  0.38% |   2.171 ms | 0.27% | 482.902M |    372x |   2.169 ms |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    390x | 450.356 us |  1.11% | 430.118 us | 0.36% |   2.438G |   3825x | 391.780 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    422x |   2.584 ms |  0.25% |   2.563 ms | 0.15% | 409.063M |    422x |   2.559 ms |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    348x | 896.999 us |  0.35% | 877.667 us | 0.23% |   1.195G |    615x | 839.808 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    502x |   2.843 ms |  1.29% |   2.820 ms | 0.32% | 371.855M |    502x |   2.814 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    380x |   1.673 ms |  0.60% |   1.652 ms | 0.16% | 634.807M |    380x |   1.618 ms |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    348x |   2.924 ms |  0.54% |   2.902 ms | 0.07% | 361.361M |    348x |   2.898 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    532x |   3.221 ms |  0.30% |   3.199 ms | 0.28% | 327.744M |    532x |   3.163 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    338x |   2.978 ms |  0.17% |   2.958 ms | 0.06% | 354.453M |    338x |   2.955 ms |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    342x | 102.961 us |  8.05% |  82.478 us | 1.13% |  12.713G |  20313x |  47.084 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |    378x |  94.734 us |  1.57% |  78.544 us | 1.25% |  13.350G |  21705x |  56.667 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    324x | 279.612 us |  2.27% | 258.928 us | 0.56% |   4.050G |   6516x | 115.365 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    356x |   1.998 ms |  0.88% |   1.976 ms | 0.57% | 530.692M |    356x |   1.867 ms |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    316x | 351.003 us |  0.66% | 331.937 us | 0.52% |   3.159G |   5034x | 194.701 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    372x |   2.927 ms |  0.40% |   2.905 ms | 0.30% | 360.927M |    372x |   2.829 ms |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    326x | 476.638 us |  1.68% | 457.024 us | 1.72% |   2.294G |   3723x | 312.684 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    544x |   2.730 ms |  0.72% |   2.710 ms | 0.69% | 386.864M |    544x |   2.635 ms |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    440x | 871.269 us |  2.68% | 848.599 us | 1.64% |   1.236G |   1917x | 730.439 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    430x |   2.578 ms |  0.57% |   2.558 ms | 0.48% | 409.982M |    430x |   2.506 ms |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    390x |   1.682 ms |  1.27% |   1.660 ms | 1.25% | 631.586M |    390x |   1.591 ms |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    468x |   2.596 ms |  0.67% |   2.577 ms | 0.59% | 406.896M |    468x |   2.528 ms |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    540x |   3.215 ms |  1.16% |   3.193 ms | 1.16% | 328.394M |    540x |   3.124 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    384x |   2.620 ms |  0.70% |   2.599 ms | 0.69% | 403.448M |    384x |   2.553 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |    FP32_Expansion |   1048576 |    300x | 103.636 us |  4.91% |  82.257 us | 0.97% |  12.748G |  20541x |  47.081 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |    274x |  99.168 us | 11.73% |  80.178 us | 0.94% |  13.078G |  21432x |  42.990 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    490x | 119.454 us |  2.97% | 100.183 us | 1.22% |  10.467G |  17208x |  62.685 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    522x | 210.679 us | 10.60% | 191.884 us | 0.94% |   5.465G |  11475x | 119.505 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    330x | 146.332 us |  1.36% | 127.743 us | 1.19% |   8.209G |  12825x | 110.204 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    408x | 361.491 us |  0.71% | 345.198 us | 0.57% |   3.038G |   2213x | 230.829 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    374x | 184.408 us |  0.92% | 165.870 us | 0.90% |   6.322G |   9900x | 147.464 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    544x | 435.876 us |  0.63% | 418.967 us | 0.50% |   2.503G |   1709x | 311.388 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    314x | 299.642 us |  1.05% | 279.897 us | 0.76% |   3.746G |   1950x | 260.945 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    322x | 535.487 us |  0.68% | 519.114 us | 0.58% |   2.020G |   1162x | 446.282 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    400x | 480.992 us |  0.98% | 460.671 us | 0.62% |   2.276G |   1161x | 443.313 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    316x | 666.587 us |  2.23% | 648.309 us | 0.70% |   1.617G |    883x | 590.737 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    326x | 845.065 us |  1.45% | 820.588 us | 0.57% |   1.278G |    655x | 797.488 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    316x | 793.823 us |  3.47% | 769.971 us | 0.67% |   1.362G |    704x | 741.392 us |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |     10x | 100.943 us |  1.20% |  81.920 us | 0.00% |  12.800G |  20430x |  47.075 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |     10x |  96.053 us |  1.08% |  79.872 us | 0.00% |  13.128G |  21573x |  42.936 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    404x | 107.015 us |  1.02% |  88.509 us | 1.00% |  11.847G |  20439x |  47.225 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    318x |  95.611 us |  1.26% |  79.929 us | 0.96% |  13.119G |  21330x |  43.164 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    336x | 114.762 us | 18.64% |  92.521 us | 1.05% |  11.333G |  20934x |  49.269 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    440x |  96.832 us |  5.22% |  79.875 us | 0.82% |  13.128G |  21489x |  43.285 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    390x | 116.143 us |  2.24% |  96.800 us | 1.14% |  10.832G |  21075x |  51.351 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    442x |  96.011 us |  2.14% |  79.903 us | 0.90% |  13.123G |  22017x |  43.311 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |     10x | 125.001 us |  0.50% | 106.496 us | 0.00% |   9.846G |  20430x |  57.295 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    404x |  99.236 us | 40.47% |  79.877 us | 0.86% |  13.127G |  21360x |  43.313 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    320x | 141.963 us |  1.27% | 123.265 us | 0.99% |   8.507G |  18597x |  63.465 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |    314x |  96.797 us | 10.02% |  79.931 us | 0.90% |  13.119G |  21717x |  43.306 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    306x | 172.680 us | 12.81% | 150.252 us | 0.76% |   6.979G |  15678x |  81.485 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    332x |  96.417 us |  4.97% |  79.924 us | 0.92% |  13.120G |  21753x |  43.275 us |       100.00% |           0 |    PASS |
