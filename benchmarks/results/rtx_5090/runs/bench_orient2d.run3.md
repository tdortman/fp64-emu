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
Run:  [1/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.416008ms GPU, 0.429632ms CPU, 0.21s total GPU, 0.24s total wall, 496x 
Pass: Batch: 0.386466ms GPU, 0.53s total GPU, 0.53s total wall, 1363x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.416716ms GPU, 0.436080ms CPU, 0.13s total GPU, 0.15s total wall, 312x 
Pass: Batch: 0.386044ms GPU, 0.53s total GPU, 0.53s total wall, 1374x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.413811ms GPU, 0.427679ms CPU, 0.14s total GPU, 0.16s total wall, 336x 
Pass: Batch: 0.384544ms GPU, 0.53s total GPU, 0.53s total wall, 1375x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.563686ms GPU, 0.577842ms CPU, 0.19s total GPU, 0.21s total wall, 332x 
Pass: Batch: 0.559662ms GPU, 0.52s total GPU, 0.52s total wall, 938x
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.570544ms GPU, 0.584355ms CPU, 0.23s total GPU, 0.25s total wall, 396x 
Pass: Batch: 0.560513ms GPU, 0.52s total GPU, 0.52s total wall, 928x
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.560672ms GPU, 0.574307ms CPU, 0.20s total GPU, 0.22s total wall, 354x 
Pass: Batch: 0.548981ms GPU, 0.52s total GPU, 0.52s total wall, 950x
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.584362ms GPU, 0.598750ms CPU, 0.19s total GPU, 0.21s total wall, 330x 
Pass: Batch: 0.580543ms GPU, 0.52s total GPU, 0.52s total wall, 899x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.581666ms GPU, 0.594873ms CPU, 0.03s total GPU, 0.04s total wall, 60x 
Pass: Batch: 0.577977ms GPU, 0.52s total GPU, 0.52s total wall, 904x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.581632ms GPU, 0.595288ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.577932ms GPU, 0.52s total GPU, 0.52s total wall, 903x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.598016ms GPU, 0.611359ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.589868ms GPU, 0.53s total GPU, 0.53s total wall, 891x
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600219ms GPU, 0.613483ms CPU, 0.06s total GPU, 0.07s total wall, 106x 
Pass: Batch: 0.590633ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600151ms GPU, 0.613250ms CPU, 0.13s total GPU, 0.14s total wall, 212x 
Pass: Batch: 0.590478ms GPU, 0.52s total GPU, 0.52s total wall, 885x
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.606166ms GPU, 0.619486ms CPU, 0.27s total GPU, 0.29s total wall, 438x 
Pass: Batch: 0.561772ms GPU, 0.51s total GPU, 0.51s total wall, 911x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.613052ms GPU, 0.626003ms CPU, 0.19s total GPU, 0.21s total wall, 316x 
Pass: Batch: 0.561576ms GPU, 0.52s total GPU, 0.52s total wall, 921x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.618301ms GPU, 0.631511ms CPU, 0.30s total GPU, 0.33s total wall, 482x 
Pass: Batch: 0.566417ms GPU, 0.51s total GPU, 0.51s total wall, 906x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 0.611788ms GPU, 0.625126ms CPU, 0.28s total GPU, 0.31s total wall, 456x 
Pass: Batch: 0.607942ms GPU, 0.52s total GPU, 0.52s total wall, 860x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.611329ms GPU, 0.624653ms CPU, 0.32s total GPU, 0.35s total wall, 520x 
Pass: Batch: 0.606509ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.608594ms GPU, 0.622004ms CPU, 0.30s total GPU, 0.33s total wall, 486x 
Pass: Batch: 0.605134ms GPU, 0.52s total GPU, 0.52s total wall, 867x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.168754ms GPU, 0.182002ms CPU, 0.07s total GPU, 0.09s total wall, 394x 
Pass: Batch: 0.167263ms GPU, 0.52s total GPU, 0.52s total wall, 3100x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.170320ms GPU, 0.183394ms CPU, 0.05s total GPU, 0.07s total wall, 306x 
Pass: Batch: 0.167055ms GPU, 0.51s total GPU, 0.51s total wall, 3067x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.167936ms GPU, 0.181472ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.162038ms GPU, 0.50s total GPU, 0.50s total wall, 3102x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.382459ms GPU, 0.395582ms CPU, 0.16s total GPU, 0.19s total wall, 416x 
Pass: Batch: 0.365910ms GPU, 0.52s total GPU, 0.52s total wall, 1415x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.380470ms GPU, 0.393896ms CPU, 0.12s total GPU, 0.14s total wall, 326x 
Pass: Batch: 0.365728ms GPU, 0.51s total GPU, 0.51s total wall, 1385x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.379078ms GPU, 0.392371ms CPU, 0.11s total GPU, 0.13s total wall, 300x 
Pass: Batch: 0.365693ms GPU, 0.52s total GPU, 0.52s total wall, 1430x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041245ms GPU, 0.054667ms CPU, 0.01s total GPU, 0.03s total wall, 306x 
Pass: Batch: 0.008893ms GPU, 0.92s total GPU, 0.92s total wall, 103440x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041269ms GPU, 0.054451ms CPU, 0.02s total GPU, 0.05s total wall, 460x 
Pass: Batch: 0.008936ms GPU, 0.89s total GPU, 0.89s total wall, 99078x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041068ms GPU, 0.054664ms CPU, 0.00s total GPU, 0.01s total wall, 76x 
Pass: Batch: 0.008712ms GPU, 0.93s total GPU, 0.93s total wall, 106569x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.172159ms GPU, 0.185243ms CPU, 0.04s total GPU, 0.05s total wall, 226x 
Pass: Batch: 0.168437ms GPU, 0.51s total GPU, 0.51s total wall, 3040x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.172581ms GPU, 0.185893ms CPU, 0.09s total GPU, 0.12s total wall, 506x 
Pass: Batch: 0.168067ms GPU, 0.51s total GPU, 0.51s total wall, 3034x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.175560ms GPU, 0.188725ms CPU, 0.07s total GPU, 0.09s total wall, 386x 
Pass: Batch: 0.169325ms GPU, 0.50s total GPU, 0.50s total wall, 2975x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.381827ms GPU, 0.395322ms CPU, 0.16s total GPU, 0.18s total wall, 410x 
Pass: Batch: 0.365573ms GPU, 0.52s total GPU, 0.52s total wall, 1414x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.380789ms GPU, 0.394319ms CPU, 0.12s total GPU, 0.14s total wall, 308x 
Pass: Batch: 0.365540ms GPU, 0.51s total GPU, 0.51s total wall, 1407x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.379438ms GPU, 0.392739ms CPU, 0.14s total GPU, 0.17s total wall, 378x 
Pass: Batch: 0.365440ms GPU, 0.52s total GPU, 0.52s total wall, 1428x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.527299ms GPU, 0.540283ms CPU, 0.21s total GPU, 0.24s total wall, 402x 
Pass: Batch: 0.491853ms GPU, 0.52s total GPU, 0.52s total wall, 1054x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.532828ms GPU, 0.545974ms CPU, 0.21s total GPU, 0.23s total wall, 394x 
Pass: Batch: 0.492383ms GPU, 0.52s total GPU, 0.52s total wall, 1050x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.529397ms GPU, 0.542418ms CPU, 0.25s total GPU, 0.27s total wall, 464x 
Pass: Batch: 0.486534ms GPU, 0.52s total GPU, 0.52s total wall, 1064x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.553594ms GPU, 0.566915ms CPU, 0.28s total GPU, 0.31s total wall, 504x 
Pass: Batch: 0.547624ms GPU, 0.52s total GPU, 0.52s total wall, 952x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.549553ms GPU, 0.562681ms CPU, 0.29s total GPU, 0.32s total wall, 520x 
Pass: Batch: 0.543107ms GPU, 0.52s total GPU, 0.52s total wall, 960x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.534171ms GPU, 0.547531ms CPU, 0.17s total GPU, 0.19s total wall, 310x 
Pass: Batch: 0.528765ms GPU, 0.52s total GPU, 0.52s total wall, 989x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.613943ms GPU, 0.627008ms CPU, 0.25s total GPU, 0.27s total wall, 404x 
Pass: Batch: 0.572723ms GPU, 0.52s total GPU, 0.52s total wall, 902x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.614310ms GPU, 0.627520ms CPU, 0.24s total GPU, 0.26s total wall, 384x 
Pass: Batch: 0.572364ms GPU, 0.52s total GPU, 0.52s total wall, 906x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.618496ms GPU, 0.631859ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.572669ms GPU, 0.51s total GPU, 0.51s total wall, 898x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.818332ms GPU, 0.831661ms CPU, 0.33s total GPU, 0.36s total wall, 408x 
Pass: Batch: 0.803409ms GPU, 0.52s total GPU, 0.52s total wall, 648x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.819446ms GPU, 0.832684ms CPU, 0.29s total GPU, 0.31s total wall, 350x 
Pass: Batch: 0.802701ms GPU, 0.52s total GPU, 0.52s total wall, 644x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.814809ms GPU, 0.828573ms CPU, 0.30s total GPU, 0.32s total wall, 368x 
Pass: Batch: 0.797182ms GPU, 0.52s total GPU, 0.52s total wall, 655x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.670732ms GPU, 0.683677ms CPU, 0.23s total GPU, 0.25s total wall, 340x 
Pass: Batch: 0.602927ms GPU, 0.52s total GPU, 0.52s total wall, 866x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.670081ms GPU, 0.683309ms CPU, 0.23s total GPU, 0.25s total wall, 340x 
Pass: Batch: 0.601173ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.664224ms GPU, 0.677546ms CPU, 0.22s total GPU, 0.24s total wall, 332x 
Pass: Batch: 0.593830ms GPU, 0.52s total GPU, 0.52s total wall, 877x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.618046ms GPU, 0.631407ms CPU, 0.30s total GPU, 0.34s total wall, 492x 
Pass: Batch: 0.615811ms GPU, 0.53s total GPU, 0.53s total wall, 855x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.618259ms GPU, 0.631549ms CPU, 0.28s total GPU, 0.31s total wall, 452x 
Pass: Batch: 0.614408ms GPU, 0.52s total GPU, 0.52s total wall, 851x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.614527ms GPU, 0.627913ms CPU, 0.32s total GPU, 0.35s total wall, 522x 
Pass: Batch: 0.610770ms GPU, 0.53s total GPU, 0.53s total wall, 860x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.498452ms GPU, 0.511591ms CPU, 0.19s total GPU, 0.23s total wall, 382x 
Pass: Batch: 0.458520ms GPU, 0.52s total GPU, 0.52s total wall, 1138x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.385320ms GPU, 0.398546ms CPU, 0.29s total GPU, 0.36s total wall, 754x 
Pass: Batch: 0.349112ms GPU, 0.52s total GPU, 0.52s total wall, 1498x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.315499ms GPU, 1.328556ms CPU, 0.43s total GPU, 0.47s total wall, 330x 
Pass: Batch: 1.308873ms GPU, 0.53s total GPU, 0.53s total wall, 402x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.007860ms GPU, 1.021183ms CPU, 0.45s total GPU, 0.48s total wall, 446x 
Pass: Batch: 0.915605ms GPU, 0.52s total GPU, 0.52s total wall, 569x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.015636ms GPU, 1.028642ms CPU, 0.35s total GPU, 0.37s total wall, 344x 
Pass: Batch: 0.916348ms GPU, 0.52s total GPU, 0.52s total wall, 567x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.064667ms GPU, 1.077840ms CPU, 0.45s total GPU, 0.47s total wall, 420x 
Pass: Batch: 0.967297ms GPU, 0.52s total GPU, 0.52s total wall, 538x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.990367ms GPU, 1.003428ms CPU, 0.55s total GPU, 0.58s total wall, 554x 
Pass: Batch: 0.986683ms GPU, 0.55s total GPU, 0.55s total wall, 554x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.991427ms GPU, 1.004687ms CPU, 0.38s total GPU, 0.41s total wall, 386x 
Pass: Batch: 0.986514ms GPU, 0.52s total GPU, 0.52s total wall, 527x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.043494ms GPU, 1.056453ms CPU, 0.34s total GPU, 0.36s total wall, 322x 
Pass: Batch: 1.034854ms GPU, 0.52s total GPU, 0.52s total wall, 504x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098895ms GPU, 0.111913ms CPU, 0.05s total GPU, 0.08s total wall, 486x 
Pass: Batch: 0.096640ms GPU, 0.52s total GPU, 0.52s total wall, 5413x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098795ms GPU, 0.111746ms CPU, 0.04s total GPU, 0.06s total wall, 400x 
Pass: Batch: 0.096533ms GPU, 0.52s total GPU, 0.52s total wall, 5394x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098304ms GPU, 0.112014ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.093485ms GPU, 0.50s total GPU, 0.50s total wall, 5397x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.379819ms GPU, 0.393187ms CPU, 0.15s total GPU, 0.18s total wall, 406x 
Pass: Batch: 0.365454ms GPU, 0.52s total GPU, 0.52s total wall, 1416x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.379588ms GPU, 0.392875ms CPU, 0.21s total GPU, 0.25s total wall, 558x 
Pass: Batch: 0.365559ms GPU, 0.52s total GPU, 0.52s total wall, 1424x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.379331ms GPU, 0.392309ms CPU, 0.16s total GPU, 0.19s total wall, 426x 
Pass: Batch: 0.365185ms GPU, 0.52s total GPU, 0.52s total wall, 1422x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.589139ms GPU, 1.602545ms CPU, 0.57s total GPU, 0.59s total wall, 358x 
Pass: Batch: 1.470221ms GPU, 0.53s total GPU, 0.53s total wall, 358x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.530062ms GPU, 1.543197ms CPU, 0.55s total GPU, 0.57s total wall, 358x 
Pass: Batch: 1.404450ms GPU, 0.51s total GPU, 0.51s total wall, 364x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.472309ms GPU, 1.485673ms CPU, 0.65s total GPU, 0.68s total wall, 444x 
Pass: Batch: 1.375050ms GPU, 0.61s total GPU, 0.61s total wall, 444x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.115015ms GPU, 1.128150ms CPU, 0.49s total GPU, 0.52s total wall, 438x 
Pass: Batch: 1.112103ms GPU, 0.52s total GPU, 0.52s total wall, 471x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.003870ms GPU, 1.017253ms CPU, 0.32s total GPU, 0.34s total wall, 316x 
Pass: Batch: 0.997964ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 0.773665ms GPU, 0.786646ms CPU, 0.24s total GPU, 0.26s total wall, 316x 
Pass: Batch: 0.764636ms GPU, 0.52s total GPU, 0.52s total wall, 681x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.531730ms GPU, 0.544900ms CPU, 0.17s total GPU, 0.19s total wall, 320x 
Pass: Batch: 0.456454ms GPU, 0.52s total GPU, 0.52s total wall, 1143x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.532338ms GPU, 0.545354ms CPU, 0.28s total GPU, 0.31s total wall, 518x 
Pass: Batch: 0.459566ms GPU, 0.52s total GPU, 0.52s total wall, 1139x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.528630ms GPU, 0.541844ms CPU, 0.19s total GPU, 0.21s total wall, 350x 
Pass: Batch: 0.454439ms GPU, 0.52s total GPU, 0.52s total wall, 1143x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.494750ms GPU, 0.507833ms CPU, 0.15s total GPU, 0.17s total wall, 312x 
Pass: Batch: 0.489552ms GPU, 0.52s total GPU, 0.52s total wall, 1071x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.500736ms GPU, 0.514413ms CPU, 0.17s total GPU, 0.19s total wall, 332x 
Pass: Batch: 0.490202ms GPU, 0.52s total GPU, 0.52s total wall, 1054x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.495411ms GPU, 0.508523ms CPU, 0.20s total GPU, 0.22s total wall, 398x 
Pass: Batch: 0.483346ms GPU, 0.52s total GPU, 0.52s total wall, 1068x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.502038ms GPU, 0.515298ms CPU, 0.18s total GPU, 0.21s total wall, 366x 
Pass: Batch: 0.472062ms GPU, 0.53s total GPU, 0.53s total wall, 1114x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.504170ms GPU, 0.517069ms CPU, 0.17s total GPU, 0.19s total wall, 334x 
Pass: Batch: 0.470491ms GPU, 0.52s total GPU, 0.52s total wall, 1109x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.504046ms GPU, 0.517428ms CPU, 0.18s total GPU, 0.20s total wall, 350x 
Pass: Batch: 0.479403ms GPU, 0.52s total GPU, 0.52s total wall, 1089x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.620234ms GPU, 0.633518ms CPU, 0.30s total GPU, 0.33s total wall, 488x 
Pass: Batch: 0.613414ms GPU, 0.52s total GPU, 0.52s total wall, 854x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.618809ms GPU, 0.632369ms CPU, 0.30s total GPU, 0.33s total wall, 482x 
Pass: Batch: 0.611736ms GPU, 0.53s total GPU, 0.53s total wall, 860x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.617270ms GPU, 0.630419ms CPU, 0.35s total GPU, 0.39s total wall, 572x 
Pass: Batch: 0.609886ms GPU, 0.52s total GPU, 0.52s total wall, 848x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.250362ms GPU, 1.263451ms CPU, 0.45s total GPU, 0.47s total wall, 362x 
Pass: Batch: 1.246501ms GPU, 0.52s total GPU, 0.52s total wall, 420x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.137039ms GPU, 1.150073ms CPU, 0.50s total GPU, 0.53s total wall, 442x 
Pass: Batch: 1.130761ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 0.920035ms GPU, 0.933384ms CPU, 0.29s total GPU, 0.31s total wall, 314x 
Pass: Batch: 0.917094ms GPU, 0.53s total GPU, 0.53s total wall, 575x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.162108ms GPU, 1.175319ms CPU, 0.70s total GPU, 0.74s total wall, 604x 
Pass: Batch: 1.160194ms GPU, 0.70s total GPU, 0.70s total wall, 604x
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.055092ms GPU, 1.068389ms CPU, 0.33s total GPU, 0.35s total wall, 314x 
Pass: Batch: 1.051745ms GPU, 0.52s total GPU, 0.52s total wall, 497x
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 0.862191ms GPU, 0.875359ms CPU, 0.32s total GPU, 0.34s total wall, 368x 
Pass: Batch: 0.856051ms GPU, 0.52s total GPU, 0.52s total wall, 609x
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.447674ms GPU, 0.460870ms CPU, 0.15s total GPU, 0.17s total wall, 342x 
Pass: Batch: 0.416230ms GPU, 0.52s total GPU, 0.52s total wall, 1247x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.450152ms GPU, 0.463464ms CPU, 0.19s total GPU, 0.21s total wall, 416x 
Pass: Batch: 0.416291ms GPU, 0.52s total GPU, 0.52s total wall, 1244x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.448035ms GPU, 0.461297ms CPU, 0.17s total GPU, 0.19s total wall, 378x 
Pass: Batch: 0.411777ms GPU, 0.52s total GPU, 0.52s total wall, 1254x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.807160ms GPU, 0.820305ms CPU, 0.27s total GPU, 0.29s total wall, 330x 
Pass: Batch: 0.787735ms GPU, 0.52s total GPU, 0.52s total wall, 660x
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.806247ms GPU, 0.819655ms CPU, 0.28s total GPU, 0.30s total wall, 342x 
Pass: Batch: 0.786840ms GPU, 0.52s total GPU, 0.52s total wall, 662x
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.802952ms GPU, 0.815945ms CPU, 0.28s total GPU, 0.30s total wall, 348x 
Pass: Batch: 0.784148ms GPU, 0.52s total GPU, 0.52s total wall, 663x
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.043056ms GPU, 0.058731ms CPU, 0.02s total GPU, 0.05s total wall, 400x 
Pass: Batch: 0.018441ms GPU, 1.19s total GPU, 1.19s total wall, 64413x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.040960ms GPU, 0.054226ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015597ms GPU, 1.24s total GPU, 1.24s total wall, 79710x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.086016ms GPU, 0.102503ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.055323ms GPU, 1.46s total GPU, 1.46s total wall, 26343x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.232946ms GPU, 0.245994ms CPU, 0.08s total GPU, 0.11s total wall, 350x 
Pass: Batch: 0.225997ms GPU, 0.52s total GPU, 0.52s total wall, 2280x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.100135ms GPU, 0.116336ms CPU, 0.03s total GPU, 0.05s total wall, 300x 
Pass: Batch: 0.073419ms GPU, 0.51s total GPU, 0.51s total wall, 6919x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 0.469604ms GPU, 0.482644ms CPU, 0.15s total GPU, 0.18s total wall, 314x 
Pass: Batch: 0.462261ms GPU, 0.52s total GPU, 0.52s total wall, 1123x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.126976ms GPU, 0.143970ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.100920ms GPU, 0.50s total GPU, 0.50s total wall, 4997x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 0.516841ms GPU, 0.530235ms CPU, 0.16s total GPU, 0.19s total wall, 316x 
Pass: Batch: 0.505810ms GPU, 0.52s total GPU, 0.52s total wall, 1026x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.222985ms GPU, 0.239335ms CPU, 0.10s total GPU, 0.13s total wall, 442x 
Pass: Batch: 0.196511ms GPU, 0.52s total GPU, 0.52s total wall, 2639x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 0.543096ms GPU, 0.556263ms CPU, 0.21s total GPU, 0.25s total wall, 392x 
Pass: Batch: 0.538931ms GPU, 0.52s total GPU, 0.52s total wall, 974x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 0.365690ms GPU, 0.381474ms CPU, 0.12s total GPU, 0.14s total wall, 328x 
Pass: Batch: 0.345555ms GPU, 0.52s total GPU, 0.52s total wall, 1512x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 0.611038ms GPU, 0.624100ms CPU, 0.19s total GPU, 0.21s total wall, 310x 
Pass: Batch: 0.600965ms GPU, 0.52s total GPU, 0.52s total wall, 865x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 0.691414ms GPU, 0.707349ms CPU, 0.36s total GPU, 0.40s total wall, 522x 
Pass: Batch: 0.676934ms GPU, 0.52s total GPU, 0.52s total wall, 764x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 0.624952ms GPU, 0.638137ms CPU, 0.33s total GPU, 0.37s total wall, 532x 
Pass: Batch: 0.622253ms GPU, 0.52s total GPU, 0.52s total wall, 834x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.043012ms GPU, 0.058957ms CPU, 0.01s total GPU, 0.04s total wall, 340x 
Pass: Batch: 0.018441ms GPU, 1.27s total GPU, 1.27s total wall, 69009x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.040960ms GPU, 0.055037ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015517ms GPU, 1.12s total GPU, 1.12s total wall, 72453x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.059402ms GPU, 0.075710ms CPU, 0.03s total GPU, 0.06s total wall, 458x 
Pass: Batch: 0.030740ms GPU, 1.28s total GPU, 1.28s total wall, 41568x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.120090ms GPU, 0.133167ms CPU, 0.04s total GPU, 0.07s total wall, 318x 
Pass: Batch: 0.058256ms GPU, 1.11s total GPU, 1.11s total wall, 19014x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.068898ms GPU, 0.084812ms CPU, 0.03s total GPU, 0.07s total wall, 454x 
Pass: Batch: 0.045347ms GPU, 1.39s total GPU, 1.39s total wall, 30723x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.252404ms GPU, 0.265582ms CPU, 0.08s total GPU, 0.10s total wall, 302x 
Pass: Batch: 0.138583ms GPU, 1.40s total GPU, 1.40s total wall, 10074x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.084314ms GPU, 0.100136ms CPU, 0.03s total GPU, 0.06s total wall, 316x 
Pass: Batch: 0.063203ms GPU, 1.47s total GPU, 1.47s total wall, 23208x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.312659ms GPU, 0.325770ms CPU, 0.09s total GPU, 0.12s total wall, 302x 
Pass: Batch: 0.192749ms GPU, 0.52s total GPU, 0.52s total wall, 2688x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.132891ms GPU, 0.148950ms CPU, 0.05s total GPU, 0.08s total wall, 368x 
Pass: Batch: 0.109200ms GPU, 1.50s total GPU, 1.50s total wall, 13719x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.351044ms GPU, 0.364097ms CPU, 0.11s total GPU, 0.14s total wall, 304x 
Pass: Batch: 0.261403ms GPU, 0.53s total GPU, 0.53s total wall, 2030x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.209097ms GPU, 0.225422ms CPU, 0.09s total GPU, 0.13s total wall, 442x 
Pass: Batch: 0.184227ms GPU, 0.51s total GPU, 0.51s total wall, 2778x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.380731ms GPU, 0.393768ms CPU, 0.11s total GPU, 0.14s total wall, 302x 
Pass: Batch: 0.313259ms GPU, 0.53s total GPU, 0.53s total wall, 1684x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.367736ms GPU, 0.383969ms CPU, 0.27s total GPU, 0.33s total wall, 724x 
Pass: Batch: 0.340648ms GPU, 0.52s total GPU, 0.52s total wall, 1517x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.391582ms GPU, 0.404567ms CPU, 0.13s total GPU, 0.16s total wall, 322x 
Pass: Batch: 0.354902ms GPU, 0.52s total GPU, 0.52s total wall, 1456x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.043012ms GPU, 0.058807ms CPU, 0.01s total GPU, 0.04s total wall, 324x 
Pass: Batch: 0.018441ms GPU, 1.23s total GPU, 1.23s total wall, 66678x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.041055ms GPU, 0.054108ms CPU, 0.01s total GPU, 0.03s total wall, 302x 
Pass: Batch: 0.015550ms GPU, 1.12s total GPU, 1.12s total wall, 72243x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.139610ms GPU, 0.155736ms CPU, 0.05s total GPU, 0.07s total wall, 342x 
Pass: Batch: 0.110535ms GPU, 0.52s total GPU, 0.52s total wall, 4714x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.359920ms GPU, 0.373017ms CPU, 0.16s total GPU, 0.20s total wall, 446x 
Pass: Batch: 0.354010ms GPU, 0.52s total GPU, 0.52s total wall, 1462x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.166722ms GPU, 0.182567ms CPU, 0.05s total GPU, 0.07s total wall, 322x 
Pass: Batch: 0.140072ms GPU, 0.51s total GPU, 0.51s total wall, 3661x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.784985ms GPU, 0.798036ms CPU, 0.48s total GPU, 0.54s total wall, 614x 
Pass: Batch: 0.779261ms GPU, 0.52s total GPU, 0.52s total wall, 673x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.200898ms GPU, 0.216873ms CPU, 0.06s total GPU, 0.08s total wall, 304x 
Pass: Batch: 0.176084ms GPU, 0.52s total GPU, 0.52s total wall, 2935x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 0.918395ms GPU, 0.931496ms CPU, 0.38s total GPU, 0.42s total wall, 416x 
Pass: Batch: 0.912894ms GPU, 0.52s total GPU, 0.52s total wall, 572x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.371204ms GPU, 0.387100ms CPU, 0.23s total GPU, 0.27s total wall, 626x 
Pass: Batch: 0.348664ms GPU, 0.52s total GPU, 0.52s total wall, 1499x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.019297ms GPU, 1.032385ms CPU, 0.31s total GPU, 0.33s total wall, 300x 
Pass: Batch: 1.022891ms GPU, 0.53s total GPU, 0.53s total wall, 517x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.624551ms GPU, 0.640855ms CPU, 0.24s total GPU, 0.27s total wall, 392x 
Pass: Batch: 0.599866ms GPU, 0.52s total GPU, 0.52s total wall, 871x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.065138ms GPU, 1.078176ms CPU, 0.36s total GPU, 0.39s total wall, 338x 
Pass: Batch: 1.059003ms GPU, 0.52s total GPU, 0.52s total wall, 494x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.177325ms GPU, 1.193202ms CPU, 0.45s total GPU, 0.48s total wall, 384x 
Pass: Batch: 1.153815ms GPU, 0.52s total GPU, 0.52s total wall, 452x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.095531ms GPU, 1.108775ms CPU, 0.60s total GPU, 0.64s total wall, 550x 
Pass: Batch: 1.093299ms GPU, 0.60s total GPU, 0.60s total wall, 550x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.043072ms GPU, 0.059245ms CPU, 0.02s total GPU, 0.05s total wall, 442x 
Pass: Batch: 0.018441ms GPU, 1.18s total GPU, 1.18s total wall, 63747x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.040960ms GPU, 0.055106ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017790ms GPU, 1.18s total GPU, 1.18s total wall, 66408x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.086493ms GPU, 0.102711ms CPU, 0.03s total GPU, 0.05s total wall, 316x 
Pass: Batch: 0.057316ms GPU, 0.50s total GPU, 0.50s total wall, 8757x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.308301ms GPU, 0.321311ms CPU, 0.12s total GPU, 0.15s total wall, 386x 
Pass: Batch: 0.301660ms GPU, 0.51s total GPU, 0.51s total wall, 1681x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.102169ms GPU, 0.118318ms CPU, 0.03s total GPU, 0.05s total wall, 322x 
Pass: Batch: 0.075209ms GPU, 1.49s total GPU, 1.49s total wall, 19854x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.580537ms GPU, 0.593685ms CPU, 0.18s total GPU, 0.21s total wall, 316x 
Pass: Batch: 0.572659ms GPU, 0.52s total GPU, 0.52s total wall, 911x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.137306ms GPU, 0.153605ms CPU, 0.05s total GPU, 0.07s total wall, 346x 
Pass: Batch: 0.112169ms GPU, 0.51s total GPU, 0.51s total wall, 4520x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.609526ms GPU, 0.622626ms CPU, 0.20s total GPU, 0.23s total wall, 334x 
Pass: Batch: 0.600544ms GPU, 0.52s total GPU, 0.52s total wall, 869x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.233543ms GPU, 0.249515ms CPU, 0.09s total GPU, 0.12s total wall, 390x 
Pass: Batch: 0.208824ms GPU, 0.51s total GPU, 0.51s total wall, 2463x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.621011ms GPU, 0.634112ms CPU, 0.19s total GPU, 0.21s total wall, 302x 
Pass: Batch: 0.610164ms GPU, 0.52s total GPU, 0.52s total wall, 854x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.381107ms GPU, 0.396970ms CPU, 0.20s total GPU, 0.24s total wall, 528x 
Pass: Batch: 0.357994ms GPU, 0.52s total GPU, 0.52s total wall, 1466x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 0.642048ms GPU, 0.655084ms CPU, 0.24s total GPU, 0.27s total wall, 380x 
Pass: Batch: 0.631956ms GPU, 0.52s total GPU, 0.52s total wall, 821x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.711479ms GPU, 0.727586ms CPU, 0.27s total GPU, 0.29s total wall, 374x 
Pass: Batch: 0.695045ms GPU, 0.52s total GPU, 0.52s total wall, 752x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.657997ms GPU, 0.671068ms CPU, 0.33s total GPU, 0.36s total wall, 498x 
Pass: Batch: 0.655551ms GPU, 0.52s total GPU, 0.52s total wall, 797x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.043027ms GPU, 0.058916ms CPU, 0.02s total GPU, 0.05s total wall, 414x 
Pass: Batch: 0.018441ms GPU, 1.19s total GPU, 1.19s total wall, 64497x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.040960ms GPU, 0.054515ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015531ms GPU, 0.99s total GPU, 0.99s total wall, 63912x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.076084ms GPU, 0.092169ms CPU, 0.04s total GPU, 0.07s total wall, 484x 
Pass: Batch: 0.047081ms GPU, 1.48s total GPU, 1.48s total wall, 31467x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.205106ms GPU, 0.219136ms CPU, 0.07s total GPU, 0.10s total wall, 348x 
Pass: Batch: 0.200156ms GPU, 0.52s total GPU, 0.52s total wall, 2607x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.104221ms GPU, 0.120218ms CPU, 0.04s total GPU, 0.07s total wall, 410x 
Pass: Batch: 0.077771ms GPU, 0.51s total GPU, 0.51s total wall, 6506x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.510837ms GPU, 0.524601ms CPU, 0.17s total GPU, 0.20s total wall, 338x 
Pass: Batch: 0.506261ms GPU, 0.52s total GPU, 0.52s total wall, 1020x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.131350ms GPU, 0.147269ms CPU, 0.04s total GPU, 0.06s total wall, 328x 
Pass: Batch: 0.106549ms GPU, 0.51s total GPU, 0.51s total wall, 4813x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.592166ms GPU, 0.605293ms CPU, 0.21s total GPU, 0.25s total wall, 362x 
Pass: Batch: 0.587324ms GPU, 0.52s total GPU, 0.52s total wall, 890x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.239880ms GPU, 0.255764ms CPU, 0.08s total GPU, 0.10s total wall, 338x 
Pass: Batch: 0.215103ms GPU, 0.52s total GPU, 0.52s total wall, 2399x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.609531ms GPU, 0.622705ms CPU, 0.20s total GPU, 0.23s total wall, 324x 
Pass: Batch: 0.604813ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.402650ms GPU, 0.418769ms CPU, 0.14s total GPU, 0.16s total wall, 350x 
Pass: Batch: 0.377241ms GPU, 0.52s total GPU, 0.52s total wall, 1383x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.610304ms GPU, 0.623579ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.604916ms GPU, 0.52s total GPU, 0.52s total wall, 864x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.728046ms GPU, 0.743885ms CPU, 0.22s total GPU, 0.24s total wall, 308x 
Pass: Batch: 0.702262ms GPU, 0.52s total GPU, 0.52s total wall, 746x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.610903ms GPU, 0.624058ms CPU, 0.18s total GPU, 0.20s total wall, 300x 
Pass: Batch: 0.604952ms GPU, 0.52s total GPU, 0.52s total wall, 864x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.042998ms GPU, 0.059169ms CPU, 0.02s total GPU, 0.05s total wall, 454x 
Pass: Batch: 0.018441ms GPU, 1.19s total GPU, 1.19s total wall, 64752x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.040906ms GPU, 0.054010ms CPU, 0.01s total GPU, 0.03s total wall, 304x 
Pass: Batch: 0.015501ms GPU, 1.21s total GPU, 1.21s total wall, 78318x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.049299ms GPU, 0.065155ms CPU, 0.02s total GPU, 0.05s total wall, 390x 
Pass: Batch: 0.020470ms GPU, 1.36s total GPU, 1.36s total wall, 66588x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.040865ms GPU, 0.053926ms CPU, 0.01s total GPU, 0.03s total wall, 302x 
Pass: Batch: 0.015710ms GPU, 1.13s total GPU, 1.13s total wall, 72243x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.050776ms GPU, 0.066733ms CPU, 0.02s total GPU, 0.04s total wall, 318x 
Pass: Batch: 0.024276ms GPU, 1.44s total GPU, 1.44s total wall, 59232x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054395ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015756ms GPU, 1.16s total GPU, 1.16s total wall, 73755x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.051410ms GPU, 0.067154ms CPU, 0.02s total GPU, 0.04s total wall, 362x 
Pass: Batch: 0.026638ms GPU, 1.43s total GPU, 1.43s total wall, 53514x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054971ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015765ms GPU, 1.17s total GPU, 1.17s total wall, 74310x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.053976ms GPU, 0.070499ms CPU, 0.02s total GPU, 0.04s total wall, 308x 
Pass: Batch: 0.030703ms GPU, 1.49s total GPU, 1.49s total wall, 48612x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.040914ms GPU, 0.054043ms CPU, 0.01s total GPU, 0.04s total wall, 358x 
Pass: Batch: 0.015799ms GPU, 1.16s total GPU, 1.16s total wall, 73206x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.057291ms GPU, 0.073411ms CPU, 0.02s total GPU, 0.05s total wall, 398x 
Pass: Batch: 0.032759ms GPU, 1.44s total GPU, 1.44s total wall, 43896x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.041118ms GPU, 0.054378ms CPU, 0.00s total GPU, 0.00s total wall, 26x 
Pass: Batch: 0.015778ms GPU, 1.18s total GPU, 1.18s total wall, 74646x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.060095ms GPU, 0.076069ms CPU, 0.02s total GPU, 0.04s total wall, 344x 
Pass: Batch: 0.034799ms GPU, 1.45s total GPU, 1.45s total wall, 41673x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.040870ms GPU, 0.053866ms CPU, 0.00s total GPU, 0.01s total wall, 92x 
Pass: Batch: 0.015763ms GPU, 1.15s total GPU, 1.15s total wall, 72990x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.043015ms GPU, 0.059048ms CPU, 0.01s total GPU, 0.04s total wall, 320x 
Pass: Batch: 0.018441ms GPU, 1.19s total GPU, 1.19s total wall, 64581x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.040960ms GPU, 0.055247ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017794ms GPU, 1.18s total GPU, 1.18s total wall, 66231x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.101532ms GPU, 0.117679ms CPU, 0.05s total GPU, 0.08s total wall, 460x 
Pass: Batch: 0.071695ms GPU, 1.50s total GPU, 1.50s total wall, 20907x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.441181ms GPU, 0.454659ms CPU, 0.16s total GPU, 0.19s total wall, 364x 
Pass: Batch: 0.436393ms GPU, 0.52s total GPU, 0.52s total wall, 1202x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.131304ms GPU, 0.147463ms CPU, 0.07s total GPU, 0.10s total wall, 530x 
Pass: Batch: 0.104421ms GPU, 0.50s total GPU, 0.50s total wall, 4827x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.884953ms GPU, 0.898001ms CPU, 0.35s total GPU, 0.38s total wall, 396x 
Pass: Batch: 0.880158ms GPU, 0.52s total GPU, 0.52s total wall, 595x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.178176ms GPU, 0.195510ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.153466ms GPU, 0.51s total GPU, 0.51s total wall, 3345x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.937500ms GPU, 0.950587ms CPU, 0.21s total GPU, 0.23s total wall, 224x 
Pass: Batch: 0.932773ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.331816ms GPU, 0.347547ms CPU, 0.12s total GPU, 0.14s total wall, 362x 
Pass: Batch: 0.310158ms GPU, 0.52s total GPU, 0.52s total wall, 1682x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.949990ms GPU, 0.964658ms CPU, 0.50s total GPU, 0.54s total wall, 522x 
Pass: Batch: 0.951897ms GPU, 0.53s total GPU, 0.53s total wall, 555x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.567246ms GPU, 0.583485ms CPU, 0.19s total GPU, 0.21s total wall, 328x 
Pass: Batch: 0.545265ms GPU, 0.52s total GPU, 0.52s total wall, 953x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.975833ms GPU, 0.989672ms CPU, 0.40s total GPU, 0.43s total wall, 412x 
Pass: Batch: 0.971395ms GPU, 0.52s total GPU, 0.52s total wall, 538x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.067714ms GPU, 1.083828ms CPU, 0.36s total GPU, 0.38s total wall, 338x 
Pass: Batch: 1.048027ms GPU, 0.52s total GPU, 0.52s total wall, 498x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.003681ms GPU, 1.016691ms CPU, 0.41s total GPU, 0.43s total wall, 408x 
Pass: Batch: 1.002375ms GPU, 0.52s total GPU, 0.52s total wall, 518x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.043043ms GPU, 0.059190ms CPU, 0.01s total GPU, 0.04s total wall, 330x 
Pass: Batch: 0.018441ms GPU, 0.93s total GPU, 0.93s total wall, 50244x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.040960ms GPU, 0.055569ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017800ms GPU, 1.19s total GPU, 1.19s total wall, 66768x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.124243ms GPU, 0.140040ms CPU, 0.06s total GPU, 0.10s total wall, 508x 
Pass: Batch: 0.094240ms GPU, 0.50s total GPU, 0.50s total wall, 5350x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.408593ms GPU, 0.421530ms CPU, 0.14s total GPU, 0.16s total wall, 332x 
Pass: Batch: 0.402492ms GPU, 0.52s total GPU, 0.52s total wall, 1283x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.146971ms GPU, 0.163178ms CPU, 0.05s total GPU, 0.08s total wall, 372x 
Pass: Batch: 0.120734ms GPU, 0.51s total GPU, 0.51s total wall, 4239x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.903799ms GPU, 0.916857ms CPU, 0.29s total GPU, 0.31s total wall, 318x 
Pass: Batch: 0.897546ms GPU, 0.52s total GPU, 0.52s total wall, 583x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.217088ms GPU, 0.233639ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.192487ms GPU, 0.51s total GPU, 0.51s total wall, 2675x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 1.055394ms GPU, 1.068388ms CPU, 0.55s total GPU, 0.59s total wall, 520x 
Pass: Batch: 1.049314ms GPU, 0.55s total GPU, 0.55s total wall, 520x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 0.395698ms GPU, 0.411481ms CPU, 0.15s total GPU, 0.17s total wall, 374x 
Pass: Batch: 0.373347ms GPU, 0.52s total GPU, 0.52s total wall, 1401x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.142215ms GPU, 1.155438ms CPU, 0.35s total GPU, 0.37s total wall, 306x 
Pass: Batch: 1.136259ms GPU, 0.52s total GPU, 0.52s total wall, 460x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 0.670762ms GPU, 0.686692ms CPU, 0.25s total GPU, 0.28s total wall, 378x 
Pass: Batch: 0.647369ms GPU, 0.52s total GPU, 0.52s total wall, 806x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 1.171939ms GPU, 1.185008ms CPU, 0.36s total GPU, 0.38s total wall, 308x 
Pass: Batch: 1.165737ms GPU, 0.53s total GPU, 0.53s total wall, 451x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.256489ms GPU, 1.272681ms CPU, 0.57s total GPU, 0.60s total wall, 454x 
Pass: Batch: 1.232222ms GPU, 0.56s total GPU, 0.56s total wall, 454x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.195843ms GPU, 1.209153ms CPU, 0.43s total GPU, 0.45s total wall, 356x 
Pass: Batch: 1.200070ms GPU, 0.53s total GPU, 0.53s total wall, 441x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|--------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |              TF72_72b |   1048576 |    496x | 429.632 us |  1.21% | 416.008 us | 1.24% |   2.521G |   1363x | 386.466 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    312x | 436.080 us | 13.83% | 416.716 us | 1.17% |   2.516G |   1374x | 386.044 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    336x | 427.679 us |  1.09% | 413.811 us | 1.09% |   2.534G |   1375x | 384.544 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    332x | 577.842 us |  0.54% | 563.686 us | 0.48% |   1.860G |    938x | 559.662 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    396x | 584.355 us |  0.60% | 570.544 us | 0.58% |   1.838G |    928x | 560.513 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    354x | 574.307 us |  1.23% | 560.672 us | 0.62% |   1.870G |    950x | 548.981 us |      931956 |    FAIL |
|            Random | inline |           Native_FP64 |   1048576 |    330x | 598.750 us |  2.10% | 584.362 us | 0.20% |   1.794G |    899x | 580.543 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |     60x | 594.873 us |  0.15% | 581.666 us | 0.05% |   1.803G |    904x | 577.977 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |     10x | 595.288 us |  0.16% | 581.632 us | 0.00% |   1.803G |    903x | 577.932 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |     10x | 611.359 us |  0.10% | 598.016 us | 0.00% |   1.753G |    891x | 589.868 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    106x | 613.483 us |  0.14% | 600.219 us | 0.09% |   1.747G |    887x | 590.633 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    212x | 613.250 us |  0.12% | 600.151 us | 0.10% |   1.747G |    885x | 590.478 us |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    438x | 619.486 us |  0.85% | 606.166 us | 0.85% |   1.730G |    911x | 561.772 us |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    316x | 626.003 us |  0.89% | 613.052 us | 0.89% |   1.710G |    921x | 561.576 us |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    482x | 631.511 us |  0.79% | 618.301 us | 0.79% |   1.696G |    906x | 566.417 us |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    456x | 625.126 us |  1.09% | 611.788 us | 0.72% |   1.714G |    860x | 607.942 us |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    520x | 624.653 us |  0.64% | 611.329 us | 0.64% |   1.715G |    863x | 606.509 us |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    486x | 622.004 us |  0.59% | 608.594 us | 0.57% |   1.723G |    867x | 605.134 us |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |    394x | 182.002 us |  0.88% | 168.754 us | 0.82% |   6.214G |   3100x | 167.263 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    306x | 183.394 us |  0.78% | 170.320 us | 0.48% |   6.157G |   3067x | 167.055 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |     10x | 181.472 us |  0.49% | 167.936 us | 0.00% |   6.244G |   3102x | 162.038 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    416x | 395.582 us |  0.69% | 382.459 us | 0.66% |   2.742G |   1415x | 365.910 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    326x | 393.896 us |  0.51% | 380.470 us | 0.39% |   2.756G |   1385x | 365.728 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    300x | 392.371 us |  0.43% | 379.078 us | 0.40% |   2.766G |   1430x | 365.693 us |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |    306x |  54.667 us |  1.70% |  41.245 us | 1.73% |  25.423G | 103440x |   8.893 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    460x |  54.451 us |  1.72% |  41.269 us | 1.78% |  25.408G |  99078x |   8.936 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |     76x |  54.664 us |  1.74% |  41.068 us | 1.12% |  25.533G | 106569x |   8.712 us |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    226x | 185.243 us |  0.44% | 172.159 us | 0.31% |   6.091G |   3040x | 168.437 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    506x | 185.893 us |  0.65% | 172.581 us | 0.59% |   6.076G |   3034x | 168.067 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    386x | 188.725 us |  0.72% | 175.560 us | 0.60% |   5.973G |   2975x | 169.325 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    410x | 395.322 us |  0.56% | 381.827 us | 0.56% |   2.746G |   1414x | 365.573 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    308x | 394.319 us |  1.67% | 380.789 us | 0.42% |   2.754G |   1407x | 365.540 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    378x | 392.739 us |  0.41% | 379.438 us | 0.40% |   2.763G |   1428x | 365.440 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    402x | 540.283 us |  0.51% | 527.299 us | 0.51% |   1.989G |   1054x | 491.853 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    394x | 545.974 us |  0.44% | 532.828 us | 0.44% |   1.968G |   1050x | 492.383 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    464x | 542.418 us |  0.46% | 529.397 us | 0.46% |   1.981G |   1064x | 486.534 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    504x | 566.915 us |  0.36% | 553.594 us | 0.33% |   1.894G |    952x | 547.624 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    520x | 562.681 us |  0.40% | 549.553 us | 0.39% |   1.908G |    960x | 543.107 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    310x | 547.531 us |  0.35% | 534.171 us | 0.33% |   1.963G |    989x | 528.765 us |         442 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    404x | 627.008 us |  0.46% | 613.943 us | 0.46% |   1.708G |    902x | 572.723 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    384x | 627.520 us |  0.30% | 614.310 us | 0.29% |   1.707G |    906x | 572.364 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |     10x | 631.859 us |  0.13% | 618.496 us | 0.00% |   1.695G |    898x | 572.669 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    408x | 831.661 us |  0.47% | 818.332 us | 0.47% |   1.281G |    648x | 803.409 us |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    350x | 832.684 us |  0.54% | 819.446 us | 0.52% |   1.280G |    644x | 802.701 us |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    368x | 828.573 us |  0.53% | 814.809 us | 0.53% |   1.287G |    655x | 797.182 us |      425368 |    FAIL |
|            Random | inline |                 uFP64 |   1048576 |    340x | 683.677 us |  0.57% | 670.732 us | 0.57% |   1.563G |    866x | 602.927 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    340x | 683.309 us |  0.55% | 670.081 us | 0.56% |   1.565G |    863x | 601.173 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    332x | 677.546 us |  1.07% | 664.224 us | 0.80% |   1.579G |    877x | 593.830 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    492x | 631.407 us |  0.74% | 618.046 us | 0.75% |   1.697G |    855x | 615.811 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    452x | 631.549 us |  0.61% | 618.259 us | 0.62% |   1.696G |    851x | 614.408 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    522x | 627.913 us |  0.62% | 614.527 us | 0.61% |   1.706G |    860x | 610.770 us |           0 |    PASS |
|            Random | inline |        FP32_Expansion |   1048576 |    382x | 511.591 us |  0.48% | 498.452 us | 0.47% |   2.104G |   1138x | 458.520 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    754x | 398.546 us |  0.55% | 385.320 us | 0.55% |   2.721G |   1498x | 349.112 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    330x |   1.329 ms |  0.64% |   1.315 ms | 0.64% | 797.094M |    402x |   1.309 ms |      931956 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    446x |   1.021 ms |  0.91% |   1.008 ms | 0.92% |   1.040G |    569x | 915.605 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    344x |   1.029 ms |  0.67% |   1.016 ms | 0.68% |   1.032G |    567x | 916.348 us |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    420x |   1.078 ms |  0.59% |   1.065 ms | 0.60% | 984.886M |    538x | 967.297 us |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    554x |   1.003 ms |  0.42% | 990.367 us | 0.41% |   1.059G |    554x | 986.683 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    386x |   1.005 ms |  0.36% | 991.427 us | 0.35% |   1.058G |    527x | 986.514 us |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    322x |   1.056 ms |  0.26% |   1.043 ms | 0.24% |   1.005G |    504x |   1.035 ms |           0 |    PASS |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    486x | 111.913 us |  0.94% |  98.895 us | 0.94% |  10.603G |   5413x |  96.640 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    400x | 111.746 us |  1.04% |  98.795 us | 0.88% |  10.614G |   5394x |  96.533 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |     10x | 112.014 us |  1.07% |  98.304 us | 0.00% |  10.667G |   5397x |  93.485 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    406x | 393.187 us |  0.40% | 379.819 us | 0.36% |   2.761G |   1416x | 365.454 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    558x | 392.875 us |  0.35% | 379.588 us | 0.33% |   2.762G |   1424x | 365.559 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    426x | 392.309 us |  0.32% | 379.331 us | 0.31% |   2.764G |   1422x | 365.185 us |      931956 |    FAIL |
|            Random | inline |      SoftFloat_Inline |   1048576 |    358x |   1.603 ms |  0.95% |   1.589 ms | 0.96% | 659.839M |    358x |   1.470 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    358x |   1.543 ms |  1.08% |   1.530 ms | 1.09% | 685.316M |    364x |   1.404 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    444x |   1.486 ms |  1.33% |   1.472 ms | 1.34% | 712.198M |    444x |   1.375 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    438x |   1.128 ms |  0.61% |   1.115 ms | 0.61% | 940.414M |    471x |   1.112 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    316x |   1.017 ms |  0.37% |   1.004 ms | 0.37% |   1.045G |    524x | 997.964 us |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    316x | 786.646 us |  0.30% | 773.665 us | 0.30% |   1.355G |    681x | 764.636 us |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    320x | 544.900 us |  0.28% | 531.730 us | 0.26% |   1.972G |   1143x | 456.454 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    518x | 545.354 us |  0.32% | 532.338 us | 0.31% |   1.970G |   1139x | 459.566 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    350x | 541.844 us |  0.30% | 528.630 us | 0.29% |   1.984G |   1143x | 454.439 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    312x | 507.833 us |  0.44% | 494.750 us | 0.43% |   2.119G |   1071x | 489.552 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    332x | 514.413 us |  1.49% | 500.736 us | 0.50% |   2.094G |   1054x | 490.202 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    398x | 508.523 us |  0.57% | 495.411 us | 0.55% |   2.117G |   1068x | 483.346 us |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    366x | 515.298 us |  1.00% | 502.038 us | 1.01% |   2.089G |   1114x | 472.062 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    334x | 517.069 us |  1.07% | 504.170 us | 1.10% |   2.080G |   1109x | 470.491 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    350x | 517.428 us |  1.82% | 504.046 us | 1.77% |   2.080G |   1089x | 479.403 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    488x | 633.518 us |  0.70% | 620.234 us | 0.62% |   1.691G |    854x | 613.414 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    482x | 632.369 us |  0.61% | 618.809 us | 0.60% |   1.695G |    860x | 611.736 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    572x | 630.419 us |  0.60% | 617.270 us | 0.60% |   1.699G |    848x | 609.886 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    362x |   1.263 ms |  0.42% |   1.250 ms | 0.41% | 838.618M |    420x |   1.247 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    442x |   1.150 ms |  0.11% |   1.137 ms | 0.09% | 922.199M |    463x |   1.131 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    314x | 933.384 us |  0.32% | 920.035 us | 0.32% |   1.140G |    575x | 917.094 us |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    604x |   1.175 ms |  0.30% |   1.162 ms | 0.29% | 902.305M |    604x |   1.160 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    314x |   1.068 ms |  0.30% |   1.055 ms | 0.30% | 993.824M |    497x |   1.052 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    368x | 875.359 us |  0.34% | 862.191 us | 0.34% |   1.216G |    609x | 856.051 us |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    342x | 460.870 us |  0.43% | 447.674 us | 0.35% |   2.342G |   1247x | 416.230 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    416x | 463.464 us |  1.72% | 450.152 us | 0.33% |   2.329G |   1244x | 416.291 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    378x | 461.297 us |  0.40% | 448.035 us | 0.35% |   2.340G |   1254x | 411.777 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    330x | 820.305 us |  0.46% | 807.160 us | 0.46% |   1.299G |    660x | 787.735 us |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    342x | 819.655 us |  0.47% | 806.247 us | 0.46% |   1.301G |    662x | 786.840 us |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    348x | 815.945 us |  0.35% | 802.952 us | 0.35% |   1.306G |    663x | 784.148 us |      204580 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA GeForce RTX 5090

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |      uFP64_native |   1048576 |    400x |  58.731 us | 1.66% |  43.056 us | 1.07% |  24.354G |  64413x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |     10x |  54.226 us | 0.97% |  40.960 us | 0.00% |  25.600G |  79710x |  15.597 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |     10x | 102.503 us | 1.07% |  86.016 us | 0.00% |  12.190G |  26343x |  55.323 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    350x | 245.994 us | 1.14% | 232.946 us | 1.19% |   4.501G |   2280x | 225.997 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    300x | 116.336 us | 0.99% | 100.135 us | 0.62% |  10.472G |   6919x |  73.419 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    314x | 482.644 us | 0.47% | 469.604 us | 0.47% |   2.233G |   1123x | 462.261 us |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |     10x | 143.970 us | 0.64% | 126.976 us | 0.00% |   8.258G |   4997x | 100.920 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    316x | 530.235 us | 0.34% | 516.841 us | 0.30% |   2.029G |   1026x | 505.810 us |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    442x | 239.335 us | 1.90% | 222.985 us | 1.96% |   4.702G |   2639x | 196.511 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    392x | 556.263 us | 0.35% | 543.096 us | 0.34% |   1.931G |    974x | 538.931 us |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    328x | 381.474 us | 0.67% | 365.690 us | 0.65% |   2.867G |   1512x | 345.555 us |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    310x | 624.100 us | 0.53% | 611.038 us | 0.53% |   1.716G |    865x | 600.965 us |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    522x | 707.349 us | 0.78% | 691.414 us | 0.78% |   1.517G |    764x | 676.934 us |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    532x | 638.137 us | 0.78% | 624.952 us | 0.78% |   1.678G |    834x | 622.253 us |       100.00% |           0 |    PASS |
|    compact |       0% |    FP32_Expansion |   1048576 |    340x |  58.957 us | 1.82% |  43.012 us | 0.72% |  24.378G |  69009x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |     10x |  55.037 us | 2.59% |  40.960 us | 0.00% |  25.600G |  72453x |  15.517 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    458x |  75.710 us | 2.01% |  59.402 us | 1.69% |  17.652G |  41568x |  30.740 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    318x | 133.167 us | 1.24% | 120.090 us | 1.24% |   8.732G |  19014x |  58.256 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    454x |  84.812 us | 1.97% |  68.898 us | 1.90% |  15.219G |  30723x |  45.347 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    302x | 265.582 us | 0.73% | 252.404 us | 0.77% |   4.154G |  10074x | 138.583 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    316x | 100.136 us | 1.86% |  84.314 us | 1.39% |  12.437G |  23208x |  63.203 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    302x | 325.770 us | 0.53% | 312.659 us | 0.55% |   3.354G |   2688x | 192.749 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    368x | 148.950 us | 1.16% | 132.891 us | 1.05% |   7.890G |  13719x | 109.200 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    304x | 364.097 us | 0.50% | 351.044 us | 0.51% |   2.987G |   2030x | 261.403 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    442x | 225.422 us | 0.91% | 209.097 us | 0.81% |   5.015G |   2778x | 184.227 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    302x | 393.768 us | 0.47% | 380.731 us | 0.47% |   2.754G |   1684x | 313.259 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    724x | 383.969 us | 1.60% | 367.736 us | 0.56% |   2.851G |   1517x | 340.648 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    322x | 404.567 us | 0.51% | 391.582 us | 0.51% |   2.678G |   1456x | 354.902 us |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    324x |  58.807 us | 1.79% |  43.012 us | 0.81% |  24.379G |  66678x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |    302x |  54.108 us | 1.48% |  41.055 us | 1.13% |  25.541G |  72243x |  15.550 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    342x | 155.736 us | 0.78% | 139.610 us | 0.58% |   7.511G |   4714x | 110.535 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    446x | 373.017 us | 1.44% | 359.920 us | 1.48% |   2.913G |   1462x | 354.010 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    322x | 182.567 us | 0.77% | 166.722 us | 0.61% |   6.289G |   3661x | 140.072 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    614x | 798.036 us | 0.50% | 784.985 us | 0.51% |   1.336G |    673x | 779.261 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    304x | 216.873 us | 0.57% | 200.898 us | 0.37% |   5.219G |   2935x | 176.084 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    416x | 931.496 us | 0.26% | 918.395 us | 0.26% |   1.142G |    572x | 912.894 us |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    626x | 387.100 us | 0.38% | 371.204 us | 0.28% |   2.825G |   1499x | 348.664 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    300x |   1.032 ms | 0.18% |   1.019 ms | 0.17% |   1.029G |    517x |   1.023 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    392x | 640.855 us | 0.60% | 624.551 us | 0.20% |   1.679G |    871x | 599.866 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    338x |   1.078 ms | 0.16% |   1.065 ms | 0.15% | 984.451M |    494x |   1.059 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    384x |   1.193 ms | 0.26% |   1.177 ms | 0.25% | 890.643M |    452x |   1.154 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    550x |   1.109 ms | 0.29% |   1.096 ms | 0.29% | 957.139M |    550x |   1.093 ms |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    442x |  59.245 us | 1.98% |  43.072 us | 1.00% |  24.345G |  63747x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |     10x |  55.106 us | 3.28% |  40.960 us | 0.00% |  25.600G |  66408x |  17.790 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    316x | 102.711 us | 1.68% |  86.493 us | 1.03% |  12.123G |   8757x |  57.316 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    386x | 321.311 us | 0.90% | 308.301 us | 0.92% |   3.401G |   1681x | 301.660 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    322x | 118.318 us | 0.99% | 102.169 us | 0.63% |  10.263G |  19854x |  75.209 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    316x | 593.685 us | 0.43% | 580.537 us | 0.42% |   1.806G |    911x | 572.659 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    346x | 153.605 us | 4.42% | 137.306 us | 0.44% |   7.637G |   4520x | 112.169 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    334x | 622.626 us | 0.22% | 609.526 us | 0.19% |   1.720G |    869x | 600.544 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    390x | 249.515 us | 0.53% | 233.543 us | 0.33% |   4.490G |   2463x | 208.824 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    302x | 634.112 us | 0.24% | 621.011 us | 0.22% |   1.688G |    854x | 610.164 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    528x | 396.970 us | 0.50% | 381.107 us | 0.42% |   2.751G |   1466x | 357.994 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    380x | 655.084 us | 0.26% | 642.048 us | 0.24% |   1.633G |    821x | 631.956 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    374x | 727.586 us | 0.41% | 711.479 us | 0.39% |   1.474G |    752x | 695.045 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    498x | 671.068 us | 0.68% | 657.997 us | 0.69% |   1.594G |    797x | 655.551 us |       100.00% |           0 |    PASS |
|    compact |       0% |       Native_FP64 |   1048576 |    414x |  58.916 us | 1.77% |  43.027 us | 0.82% |  24.370G |  64497x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |     10x |  54.515 us | 1.26% |  40.960 us | 0.00% |  25.600G |  63912x |  15.531 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    484x |  92.169 us | 1.33% |  76.084 us | 1.02% |  13.782G |  31467x |  47.081 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    348x | 219.136 us | 2.12% | 205.106 us | 2.16% |   5.112G |   2607x | 200.156 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    410x | 120.218 us | 0.96% | 104.221 us | 0.60% |  10.061G |   6506x |  77.771 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    338x | 524.601 us | 2.48% | 510.837 us | 0.81% |   2.053G |   1020x | 506.261 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    328x | 147.269 us | 0.79% | 131.350 us | 0.59% |   7.983G |   4813x | 106.549 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    362x | 605.293 us | 0.42% | 592.166 us | 0.41% |   1.771G |    890x | 587.324 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    338x | 255.764 us | 0.53% | 239.880 us | 0.33% |   4.371G |   2399x | 215.103 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    324x | 622.705 us | 0.18% | 609.531 us | 0.16% |   1.720G |    863x | 604.813 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    350x | 418.769 us | 0.33% | 402.650 us | 0.25% |   2.604G |   1383x | 377.241 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |     10x | 623.579 us | 0.08% | 610.304 us | 0.00% |   1.718G |    864x | 604.916 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    308x | 743.885 us | 0.19% | 728.046 us | 0.15% |   1.440G |    746x | 702.262 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    300x | 624.058 us | 0.20% | 610.903 us | 0.15% |   1.716G |    864x | 604.952 us |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |    454x |  59.169 us | 1.90% |  42.998 us | 0.88% |  24.387G |  64752x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    304x |  54.010 us | 1.50% |  40.906 us | 1.51% |  25.634G |  78318x |  15.501 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    390x |  65.155 us | 1.72% |  49.299 us | 1.30% |  21.270G |  66588x |  20.470 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    302x |  53.926 us | 1.24% |  40.865 us | 1.40% |  25.659G |  72243x |  15.710 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    318x |  66.733 us | 1.85% |  50.776 us | 1.58% |  20.651G |  59232x |  24.276 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |     10x |  54.395 us | 1.30% |  40.960 us | 0.00% |  25.600G |  73755x |  15.756 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    362x |  67.154 us | 1.84% |  51.410 us | 1.44% |  20.396G |  53514x |  26.638 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |     10x |  54.971 us | 2.62% |  40.960 us | 0.00% |  25.600G |  74310x |  15.765 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    308x |  70.499 us | 2.13% |  53.976 us | 1.87% |  19.427G |  48612x |  30.703 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    358x |  54.043 us | 1.27% |  40.914 us | 1.50% |  25.629G |  73206x |  15.799 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    398x |  73.411 us | 1.51% |  57.291 us | 0.94% |  18.303G |  43896x |  32.759 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |     26x |  54.378 us | 1.82% |  41.118 us | 1.35% |  25.502G |  74646x |  15.778 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    344x |  76.069 us | 1.80% |  60.095 us | 1.64% |  17.449G |  41673x |  34.799 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |     92x |  53.866 us | 1.10% |  40.870 us | 1.03% |  25.656G |  72990x |  15.763 us |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    320x |  59.048 us | 1.77% |  43.015 us | 0.89% |  24.377G |  64581x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |     10x |  55.247 us | 3.29% |  40.960 us | 0.00% |  25.600G |  66231x |  17.794 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    460x | 117.679 us | 1.31% | 101.532 us | 0.98% |  10.328G |  20907x |  71.695 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    364x | 454.659 us | 1.06% | 441.181 us | 1.09% |   2.377G |   1202x | 436.393 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    530x | 147.463 us | 0.85% | 131.304 us | 0.53% |   7.986G |   4827x | 104.421 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    396x | 898.001 us | 0.47% | 884.953 us | 0.48% |   1.185G |    595x | 880.158 us |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |     10x | 195.510 us | 0.32% | 178.176 us | 0.00% |   5.885G |   3345x | 153.466 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    224x | 950.587 us | 0.15% | 937.500 us | 0.14% |   1.118G |    562x | 932.773 us |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    362x | 347.547 us | 0.37% | 331.816 us | 0.17% |   3.160G |   1682x | 310.158 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    522x | 964.658 us | 3.24% | 949.990 us | 0.49% |   1.104G |    555x | 951.897 us |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    328x | 583.485 us | 0.39% | 567.246 us | 0.35% |   1.849G |    953x | 545.265 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    412x | 989.672 us | 1.41% | 975.833 us | 0.29% |   1.075G |    538x | 971.395 us |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    338x |   1.084 ms | 0.47% |   1.068 ms | 0.29% | 982.076M |    498x |   1.048 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    408x |   1.017 ms | 0.37% |   1.004 ms | 0.38% |   1.045G |    518x |   1.002 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |  SoftFloat_Inline |   1048576 |    330x |  59.190 us | 2.01% |  43.043 us | 0.84% |  24.361G |  50244x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |     10x |  55.569 us | 1.86% |  40.960 us | 0.00% |  25.600G |  66768x |  17.800 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    508x | 140.040 us | 0.93% | 124.243 us | 0.76% |   8.440G |   5350x |  94.240 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    332x | 421.530 us | 0.90% | 408.593 us | 0.91% |   2.566G |   1283x | 402.492 us |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |    372x | 163.178 us | 0.79% | 146.971 us | 0.61% |   7.135G |   4239x | 120.734 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    318x | 916.857 us | 0.40% | 903.799 us | 0.40% |   1.160G |    583x | 897.546 us |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |     10x | 233.639 us | 0.37% | 217.088 us | 0.00% |   4.830G |   2675x | 192.487 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    520x |   1.068 ms | 0.19% |   1.055 ms | 0.19% | 993.540M |    520x |   1.049 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    374x | 411.481 us | 0.34% | 395.698 us | 0.28% |   2.650G |   1401x | 373.347 us |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    306x |   1.155 ms | 0.20% |   1.142 ms | 0.12% | 918.020M |    460x |   1.136 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |    378x | 686.692 us | 0.25% | 670.762 us | 0.20% |   1.563G |    806x | 647.369 us |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    308x |   1.185 ms | 0.13% |   1.172 ms | 0.12% | 894.736M |    451x |   1.166 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    454x |   1.273 ms | 0.30% |   1.256 ms | 0.30% | 834.528M |    454x |   1.232 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    356x |   1.209 ms | 0.18% |   1.196 ms | 0.13% | 876.851M |    441x |   1.200 ms |       100.00% |           0 |    PASS |
