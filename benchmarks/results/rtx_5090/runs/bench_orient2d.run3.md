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
Pass: Cold: 0.416035ms GPU, 0.430267ms CPU, 0.19s total GPU, 0.21s total wall, 448x 
Pass: Batch: 0.385962ms GPU, 0.52s total GPU, 0.52s total wall, 1359x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.417335ms GPU, 0.431713ms CPU, 0.19s total GPU, 0.22s total wall, 448x 
Pass: Batch: 0.386651ms GPU, 0.53s total GPU, 0.53s total wall, 1375x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.413945ms GPU, 0.428297ms CPU, 0.15s total GPU, 0.18s total wall, 370x 
Pass: Batch: 0.383997ms GPU, 0.53s total GPU, 0.53s total wall, 1383x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.563884ms GPU, 0.578741ms CPU, 0.21s total GPU, 0.24s total wall, 378x 
Pass: Batch: 0.560110ms GPU, 0.52s total GPU, 0.52s total wall, 934x
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.570325ms GPU, 0.584543ms CPU, 0.22s total GPU, 0.25s total wall, 388x 
Pass: Batch: 0.559729ms GPU, 0.51s total GPU, 0.51s total wall, 908x
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.560556ms GPU, 0.574950ms CPU, 0.21s total GPU, 0.23s total wall, 368x 
Pass: Batch: 0.548793ms GPU, 0.52s total GPU, 0.52s total wall, 942x
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.584542ms GPU, 0.599045ms CPU, 0.20s total GPU, 0.22s total wall, 342x 
Pass: Batch: 0.580119ms GPU, 0.52s total GPU, 0.52s total wall, 899x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.581700ms GPU, 0.595492ms CPU, 0.05s total GPU, 0.06s total wall, 90x 
Pass: Batch: 0.578043ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.581632ms GPU, 0.594817ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.577966ms GPU, 0.52s total GPU, 0.52s total wall, 903x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.599199ms GPU, 0.613071ms CPU, 0.30s total GPU, 0.33s total wall, 504x 
Pass: Batch: 0.590731ms GPU, 0.52s total GPU, 0.52s total wall, 884x
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600172ms GPU, 0.613867ms CPU, 0.18s total GPU, 0.20s total wall, 302x 
Pass: Batch: 0.590647ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600116ms GPU, 0.613889ms CPU, 0.25s total GPU, 0.28s total wall, 418x 
Pass: Batch: 0.590476ms GPU, 0.52s total GPU, 0.52s total wall, 884x
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.606939ms GPU, 0.620614ms CPU, 0.27s total GPU, 0.29s total wall, 440x 
Pass: Batch: 0.561562ms GPU, 0.53s total GPU, 0.53s total wall, 938x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.614099ms GPU, 0.627763ms CPU, 0.20s total GPU, 0.22s total wall, 326x 
Pass: Batch: 0.562059ms GPU, 0.52s total GPU, 0.52s total wall, 921x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.618431ms GPU, 0.631943ms CPU, 0.21s total GPU, 0.23s total wall, 342x 
Pass: Batch: 0.566624ms GPU, 0.52s total GPU, 0.52s total wall, 916x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 0.611636ms GPU, 0.625640ms CPU, 0.31s total GPU, 0.35s total wall, 514x 
Pass: Batch: 0.608274ms GPU, 0.52s total GPU, 0.52s total wall, 858x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.610693ms GPU, 0.624323ms CPU, 0.30s total GPU, 0.33s total wall, 484x 
Pass: Batch: 0.606796ms GPU, 0.52s total GPU, 0.52s total wall, 857x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.608150ms GPU, 0.621907ms CPU, 0.30s total GPU, 0.33s total wall, 498x 
Pass: Batch: 0.605127ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.168762ms GPU, 0.182420ms CPU, 0.06s total GPU, 0.08s total wall, 360x 
Pass: Batch: 0.167251ms GPU, 0.51s total GPU, 0.51s total wall, 3076x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.170444ms GPU, 0.184409ms CPU, 0.04s total GPU, 0.06s total wall, 246x 
Pass: Batch: 0.167049ms GPU, 0.51s total GPU, 0.51s total wall, 3037x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.168029ms GPU, 0.181519ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.162329ms GPU, 1.50s total GPU, 1.50s total wall, 9213x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.382523ms GPU, 0.396358ms CPU, 0.17s total GPU, 0.19s total wall, 434x 
Pass: Batch: 0.365969ms GPU, 0.52s total GPU, 0.52s total wall, 1413x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.380735ms GPU, 0.394359ms CPU, 0.12s total GPU, 0.14s total wall, 318x 
Pass: Batch: 0.365811ms GPU, 0.52s total GPU, 0.52s total wall, 1422x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.379010ms GPU, 0.392846ms CPU, 0.12s total GPU, 0.14s total wall, 324x 
Pass: Batch: 0.365759ms GPU, 0.52s total GPU, 0.52s total wall, 1429x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041180ms GPU, 0.054442ms CPU, 0.02s total GPU, 0.05s total wall, 436x 
Pass: Batch: 0.008866ms GPU, 0.63s total GPU, 0.63s total wall, 71097x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041214ms GPU, 0.054692ms CPU, 0.01s total GPU, 0.03s total wall, 306x 
Pass: Batch: 0.008943ms GPU, 0.89s total GPU, 0.89s total wall, 99882x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041206ms GPU, 0.054638ms CPU, 0.01s total GPU, 0.03s total wall, 308x 
Pass: Batch: 0.008694ms GPU, 0.85s total GPU, 0.85s total wall, 97899x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.172123ms GPU, 0.185651ms CPU, 0.04s total GPU, 0.05s total wall, 234x 
Pass: Batch: 0.168490ms GPU, 0.51s total GPU, 0.51s total wall, 3039x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.174190ms GPU, 0.188334ms CPU, 0.01s total GPU, 0.01s total wall, 56x 
Pass: Batch: 0.168367ms GPU, 0.50s total GPU, 0.50s total wall, 2995x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.174615ms GPU, 0.188345ms CPU, 0.06s total GPU, 0.08s total wall, 352x 
Pass: Batch: 0.169235ms GPU, 0.51s total GPU, 0.51s total wall, 2993x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.382116ms GPU, 0.395945ms CPU, 0.12s total GPU, 0.14s total wall, 312x 
Pass: Batch: 0.365588ms GPU, 0.52s total GPU, 0.52s total wall, 1416x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.380545ms GPU, 0.394284ms CPU, 0.12s total GPU, 0.14s total wall, 310x 
Pass: Batch: 0.365649ms GPU, 0.52s total GPU, 0.52s total wall, 1423x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.379499ms GPU, 0.393093ms CPU, 0.13s total GPU, 0.16s total wall, 354x 
Pass: Batch: 0.365440ms GPU, 0.52s total GPU, 0.52s total wall, 1413x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.527070ms GPU, 0.540788ms CPU, 0.19s total GPU, 0.21s total wall, 360x 
Pass: Batch: 0.491600ms GPU, 0.52s total GPU, 0.52s total wall, 1059x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.532573ms GPU, 0.546057ms CPU, 0.21s total GPU, 0.23s total wall, 394x 
Pass: Batch: 0.492261ms GPU, 0.52s total GPU, 0.52s total wall, 1049x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.529611ms GPU, 0.543470ms CPU, 0.22s total GPU, 0.24s total wall, 406x 
Pass: Batch: 0.486551ms GPU, 0.52s total GPU, 0.52s total wall, 1068x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.553012ms GPU, 0.566608ms CPU, 0.26s total GPU, 0.29s total wall, 472x 
Pass: Batch: 0.547775ms GPU, 0.52s total GPU, 0.52s total wall, 951x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.552696ms GPU, 0.566368ms CPU, 0.25s total GPU, 0.28s total wall, 450x 
Pass: Batch: 0.547340ms GPU, 0.52s total GPU, 0.52s total wall, 952x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.538277ms GPU, 0.551848ms CPU, 0.17s total GPU, 0.19s total wall, 324x 
Pass: Batch: 0.529180ms GPU, 0.52s total GPU, 0.52s total wall, 983x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.614642ms GPU, 0.628301ms CPU, 0.20s total GPU, 0.22s total wall, 322x 
Pass: Batch: 0.572901ms GPU, 0.52s total GPU, 0.52s total wall, 903x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.614430ms GPU, 0.628209ms CPU, 0.21s total GPU, 0.24s total wall, 348x 
Pass: Batch: 0.572297ms GPU, 0.52s total GPU, 0.52s total wall, 904x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.614149ms GPU, 0.627893ms CPU, 0.26s total GPU, 0.28s total wall, 418x 
Pass: Batch: 0.571278ms GPU, 0.52s total GPU, 0.52s total wall, 908x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.818325ms GPU, 0.831852ms CPU, 0.33s total GPU, 0.35s total wall, 400x 
Pass: Batch: 0.803171ms GPU, 0.52s total GPU, 0.52s total wall, 646x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.819018ms GPU, 0.832787ms CPU, 0.31s total GPU, 0.34s total wall, 382x 
Pass: Batch: 0.801639ms GPU, 0.52s total GPU, 0.52s total wall, 649x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.814695ms GPU, 0.828333ms CPU, 0.27s total GPU, 0.30s total wall, 336x 
Pass: Batch: 0.796818ms GPU, 0.52s total GPU, 0.52s total wall, 654x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.669008ms GPU, 0.682878ms CPU, 0.33s total GPU, 0.36s total wall, 486x 
Pass: Batch: 0.601258ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.668139ms GPU, 0.681723ms CPU, 0.29s total GPU, 0.32s total wall, 434x 
Pass: Batch: 0.599608ms GPU, 0.52s total GPU, 0.52s total wall, 866x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.697749ms GPU, 0.711551ms CPU, 0.28s total GPU, 0.31s total wall, 408x 
Pass: Batch: 0.624280ms GPU, 0.51s total GPU, 0.51s total wall, 824x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.613922ms GPU, 0.627672ms CPU, 0.47s total GPU, 0.52s total wall, 768x 
Pass: Batch: 0.615540ms GPU, 0.52s total GPU, 0.52s total wall, 851x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.618690ms GPU, 0.632500ms CPU, 0.30s total GPU, 0.33s total wall, 488x 
Pass: Batch: 0.615521ms GPU, 0.53s total GPU, 0.53s total wall, 855x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.616568ms GPU, 0.630280ms CPU, 0.34s total GPU, 0.37s total wall, 548x 
Pass: Batch: 0.615304ms GPU, 0.52s total GPU, 0.52s total wall, 850x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.498655ms GPU, 0.512536ms CPU, 0.16s total GPU, 0.19s total wall, 314x 
Pass: Batch: 0.458555ms GPU, 0.52s total GPU, 0.52s total wall, 1137x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.385371ms GPU, 0.399200ms CPU, 0.15s total GPU, 0.18s total wall, 384x 
Pass: Batch: 0.349398ms GPU, 0.52s total GPU, 0.52s total wall, 1496x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.314518ms GPU, 1.328293ms CPU, 0.45s total GPU, 0.49s total wall, 346x 
Pass: Batch: 1.309443ms GPU, 0.51s total GPU, 0.51s total wall, 393x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.007930ms GPU, 1.021529ms CPU, 0.44s total GPU, 0.47s total wall, 440x 
Pass: Batch: 0.915353ms GPU, 0.52s total GPU, 0.52s total wall, 569x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.015088ms GPU, 1.028833ms CPU, 0.39s total GPU, 0.41s total wall, 384x 
Pass: Batch: 0.916123ms GPU, 0.52s total GPU, 0.52s total wall, 568x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.065115ms GPU, 1.078634ms CPU, 0.34s total GPU, 0.36s total wall, 318x 
Pass: Batch: 0.966944ms GPU, 0.52s total GPU, 0.52s total wall, 540x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.989014ms GPU, 1.002861ms CPU, 0.42s total GPU, 0.44s total wall, 420x 
Pass: Batch: 0.986232ms GPU, 0.52s total GPU, 0.52s total wall, 528x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.991388ms GPU, 1.005012ms CPU, 0.40s total GPU, 0.43s total wall, 408x 
Pass: Batch: 0.986435ms GPU, 0.52s total GPU, 0.52s total wall, 529x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.042715ms GPU, 1.056489ms CPU, 0.33s total GPU, 0.35s total wall, 316x 
Pass: Batch: 1.034889ms GPU, 0.52s total GPU, 0.52s total wall, 505x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098775ms GPU, 0.112463ms CPU, 0.04s total GPU, 0.06s total wall, 396x 
Pass: Batch: 0.096632ms GPU, 0.53s total GPU, 0.53s total wall, 5442x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098837ms GPU, 0.112627ms CPU, 0.04s total GPU, 0.07s total wall, 438x 
Pass: Batch: 0.096504ms GPU, 0.51s total GPU, 0.51s total wall, 5319x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098304ms GPU, 0.112162ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.093623ms GPU, 1.50s total GPU, 1.50s total wall, 15972x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.379795ms GPU, 0.393944ms CPU, 0.13s total GPU, 0.15s total wall, 340x 
Pass: Batch: 0.365495ms GPU, 0.52s total GPU, 0.52s total wall, 1422x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.379577ms GPU, 0.393127ms CPU, 0.15s total GPU, 0.17s total wall, 388x 
Pass: Batch: 0.365548ms GPU, 0.52s total GPU, 0.52s total wall, 1422x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.379441ms GPU, 0.393221ms CPU, 0.14s total GPU, 0.16s total wall, 358x 
Pass: Batch: 0.365445ms GPU, 0.52s total GPU, 0.52s total wall, 1432x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.589047ms GPU, 1.602801ms CPU, 0.62s total GPU, 0.64s total wall, 388x 
Pass: Batch: 1.470071ms GPU, 0.57s total GPU, 0.57s total wall, 388x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.530422ms GPU, 1.544273ms CPU, 0.55s total GPU, 0.58s total wall, 362x 
Pass: Batch: 1.404676ms GPU, 0.53s total GPU, 0.53s total wall, 374x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.473061ms GPU, 1.486774ms CPU, 0.58s total GPU, 0.61s total wall, 396x 
Pass: Batch: 1.373670ms GPU, 0.54s total GPU, 0.54s total wall, 396x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.116378ms GPU, 1.130142ms CPU, 0.44s total GPU, 0.46s total wall, 394x 
Pass: Batch: 1.112240ms GPU, 0.52s total GPU, 0.52s total wall, 471x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.005490ms GPU, 1.019168ms CPU, 0.43s total GPU, 0.46s total wall, 428x 
Pass: Batch: 0.998066ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 0.772963ms GPU, 0.786899ms CPU, 0.24s total GPU, 0.26s total wall, 312x 
Pass: Batch: 0.764712ms GPU, 0.52s total GPU, 0.52s total wall, 682x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.530908ms GPU, 0.544518ms CPU, 0.19s total GPU, 0.21s total wall, 352x 
Pass: Batch: 0.458001ms GPU, 0.52s total GPU, 0.52s total wall, 1142x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.531846ms GPU, 0.545469ms CPU, 0.23s total GPU, 0.26s total wall, 436x 
Pass: Batch: 0.458843ms GPU, 0.52s total GPU, 0.52s total wall, 1139x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.560416ms GPU, 0.573986ms CPU, 0.17s total GPU, 0.19s total wall, 312x 
Pass: Batch: 0.483664ms GPU, 0.52s total GPU, 0.52s total wall, 1072x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.494986ms GPU, 0.508821ms CPU, 0.16s total GPU, 0.18s total wall, 322x 
Pass: Batch: 0.489853ms GPU, 0.53s total GPU, 0.53s total wall, 1072x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.500584ms GPU, 0.514125ms CPU, 0.17s total GPU, 0.19s total wall, 336x 
Pass: Batch: 0.490229ms GPU, 0.52s total GPU, 0.52s total wall, 1059x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.497946ms GPU, 0.511857ms CPU, 0.21s total GPU, 0.23s total wall, 414x 
Pass: Batch: 0.486424ms GPU, 0.52s total GPU, 0.52s total wall, 1070x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.502797ms GPU, 0.516505ms CPU, 0.16s total GPU, 0.18s total wall, 318x 
Pass: Batch: 0.472393ms GPU, 0.52s total GPU, 0.52s total wall, 1104x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.504050ms GPU, 0.517609ms CPU, 0.17s total GPU, 0.19s total wall, 338x 
Pass: Batch: 0.470501ms GPU, 0.52s total GPU, 0.52s total wall, 1109x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.503707ms GPU, 0.518103ms CPU, 0.21s total GPU, 0.24s total wall, 424x 
Pass: Batch: 0.479431ms GPU, 0.52s total GPU, 0.52s total wall, 1081x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.619984ms GPU, 0.633874ms CPU, 0.31s total GPU, 0.35s total wall, 508x 
Pass: Batch: 0.613387ms GPU, 0.53s total GPU, 0.53s total wall, 856x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.619370ms GPU, 0.633093ms CPU, 0.34s total GPU, 0.37s total wall, 548x 
Pass: Batch: 0.612096ms GPU, 0.52s total GPU, 0.52s total wall, 848x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.617224ms GPU, 0.631074ms CPU, 0.36s total GPU, 0.40s total wall, 590x 
Pass: Batch: 0.609983ms GPU, 0.52s total GPU, 0.52s total wall, 856x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.251034ms GPU, 1.264651ms CPU, 0.40s total GPU, 0.42s total wall, 320x 
Pass: Batch: 1.246417ms GPU, 0.52s total GPU, 0.52s total wall, 421x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.137160ms GPU, 1.150869ms CPU, 0.16s total GPU, 0.17s total wall, 142x 
Pass: Batch: 1.130712ms GPU, 0.52s total GPU, 0.52s total wall, 464x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 0.928018ms GPU, 0.941488ms CPU, 0.28s total GPU, 0.30s total wall, 306x 
Pass: Batch: 0.920510ms GPU, 0.52s total GPU, 0.52s total wall, 570x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.162127ms GPU, 1.175938ms CPU, 0.72s total GPU, 0.76s total wall, 616x 
Pass: Batch: 1.160508ms GPU, 0.71s total GPU, 0.71s total wall, 616x
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.056422ms GPU, 1.070161ms CPU, 0.42s total GPU, 0.44s total wall, 396x 
Pass: Batch: 1.052079ms GPU, 0.52s total GPU, 0.52s total wall, 497x
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 0.863468ms GPU, 0.877268ms CPU, 0.28s total GPU, 0.31s total wall, 330x 
Pass: Batch: 0.856276ms GPU, 0.52s total GPU, 0.52s total wall, 609x
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.448188ms GPU, 0.461709ms CPU, 0.15s total GPU, 0.17s total wall, 342x 
Pass: Batch: 0.416307ms GPU, 0.52s total GPU, 0.52s total wall, 1246x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.450370ms GPU, 0.464445ms CPU, 0.19s total GPU, 0.22s total wall, 432x 
Pass: Batch: 0.416425ms GPU, 0.52s total GPU, 0.52s total wall, 1243x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.448267ms GPU, 0.461914ms CPU, 0.16s total GPU, 0.18s total wall, 362x 
Pass: Batch: 0.411866ms GPU, 0.52s total GPU, 0.52s total wall, 1253x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.807680ms GPU, 0.821555ms CPU, 0.28s total GPU, 0.30s total wall, 346x 
Pass: Batch: 0.787966ms GPU, 0.52s total GPU, 0.52s total wall, 660x
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.806241ms GPU, 0.819969ms CPU, 0.27s total GPU, 0.29s total wall, 336x 
Pass: Batch: 0.786988ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.803285ms GPU, 0.817171ms CPU, 0.34s total GPU, 0.37s total wall, 422x 
Pass: Batch: 0.784140ms GPU, 0.52s total GPU, 0.52s total wall, 663x
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.043008ms GPU, 0.060878ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.21s total GPU, 1.21s total wall, 65439x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.040960ms GPU, 0.056097ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015597ms GPU, 1.19s total GPU, 1.20s total wall, 76617x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.085780ms GPU, 0.101728ms CPU, 0.03s total GPU, 0.05s total wall, 322x 
Pass: Batch: 0.055323ms GPU, 1.46s total GPU, 1.46s total wall, 26313x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.232656ms GPU, 0.246637ms CPU, 0.10s total GPU, 0.14s total wall, 444x 
Pass: Batch: 0.225988ms GPU, 0.51s total GPU, 0.51s total wall, 2276x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.100352ms GPU, 0.117266ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.073513ms GPU, 0.50s total GPU, 0.50s total wall, 6833x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 0.469611ms GPU, 0.483402ms CPU, 0.17s total GPU, 0.20s total wall, 354x 
Pass: Batch: 0.461121ms GPU, 0.52s total GPU, 0.52s total wall, 1134x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.126805ms GPU, 0.143687ms CPU, 0.05s total GPU, 0.08s total wall, 392x 
Pass: Batch: 0.100960ms GPU, 1.49s total GPU, 1.49s total wall, 14709x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 0.517087ms GPU, 0.531342ms CPU, 0.19s total GPU, 0.22s total wall, 368x 
Pass: Batch: 0.504802ms GPU, 0.52s total GPU, 0.52s total wall, 1025x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.223526ms GPU, 0.239897ms CPU, 0.08s total GPU, 0.11s total wall, 372x 
Pass: Batch: 0.197446ms GPU, 1.49s total GPU, 1.49s total wall, 7530x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 0.544166ms GPU, 0.557925ms CPU, 0.26s total GPU, 0.30s total wall, 480x 
Pass: Batch: 0.539150ms GPU, 0.52s total GPU, 0.52s total wall, 973x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 0.365847ms GPU, 0.382150ms CPU, 0.18s total GPU, 0.22s total wall, 504x 
Pass: Batch: 0.345626ms GPU, 0.53s total GPU, 0.53s total wall, 1523x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 0.611309ms GPU, 0.625213ms CPU, 0.20s total GPU, 0.22s total wall, 320x 
Pass: Batch: 0.602118ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 0.690949ms GPU, 0.707483ms CPU, 0.31s total GPU, 0.34s total wall, 448x 
Pass: Batch: 0.676768ms GPU, 0.52s total GPU, 0.52s total wall, 775x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 0.624064ms GPU, 0.637965ms CPU, 0.36s total GPU, 0.40s total wall, 582x 
Pass: Batch: 0.621599ms GPU, 0.52s total GPU, 0.52s total wall, 832x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.043007ms GPU, 0.062203ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.018441ms GPU, 1.17s total GPU, 1.17s total wall, 63258x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.041031ms GPU, 0.054416ms CPU, 0.01s total GPU, 0.03s total wall, 258x 
Pass: Batch: 0.015515ms GPU, 0.84s total GPU, 0.84s total wall, 54102x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.059389ms GPU, 0.075426ms CPU, 0.02s total GPU, 0.05s total wall, 400x 
Pass: Batch: 0.030737ms GPU, 1.31s total GPU, 1.31s total wall, 42756x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.120175ms GPU, 0.134252ms CPU, 0.04s total GPU, 0.06s total wall, 302x 
Pass: Batch: 0.058267ms GPU, 1.08s total GPU, 1.08s total wall, 18591x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.068912ms GPU, 0.085100ms CPU, 0.03s total GPU, 0.06s total wall, 374x 
Pass: Batch: 0.045357ms GPU, 1.41s total GPU, 1.41s total wall, 31110x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.252365ms GPU, 0.266186ms CPU, 0.13s total GPU, 0.18s total wall, 524x 
Pass: Batch: 0.138613ms GPU, 1.40s total GPU, 1.40s total wall, 10083x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.084253ms GPU, 0.100710ms CPU, 0.03s total GPU, 0.06s total wall, 340x 
Pass: Batch: 0.063223ms GPU, 1.44s total GPU, 1.44s total wall, 22854x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.312614ms GPU, 0.326495ms CPU, 0.10s total GPU, 0.13s total wall, 306x 
Pass: Batch: 0.192762ms GPU, 0.52s total GPU, 0.52s total wall, 2681x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.132944ms GPU, 0.149477ms CPU, 0.05s total GPU, 0.09s total wall, 376x 
Pass: Batch: 0.109177ms GPU, 1.37s total GPU, 1.37s total wall, 12537x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.351156ms GPU, 0.364798ms CPU, 0.11s total GPU, 0.14s total wall, 322x 
Pass: Batch: 0.261377ms GPU, 0.53s total GPU, 0.53s total wall, 2028x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.209050ms GPU, 0.225688ms CPU, 0.08s total GPU, 0.12s total wall, 386x 
Pass: Batch: 0.184268ms GPU, 0.51s total GPU, 0.51s total wall, 2749x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.380771ms GPU, 0.394450ms CPU, 0.12s total GPU, 0.15s total wall, 314x 
Pass: Batch: 0.313190ms GPU, 0.53s total GPU, 0.53s total wall, 1680x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.367867ms GPU, 0.384347ms CPU, 0.15s total GPU, 0.18s total wall, 398x 
Pass: Batch: 0.340597ms GPU, 0.52s total GPU, 0.52s total wall, 1520x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.391477ms GPU, 0.405297ms CPU, 0.16s total GPU, 0.20s total wall, 418x 
Pass: Batch: 0.354856ms GPU, 0.52s total GPU, 0.52s total wall, 1460x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.042997ms GPU, 0.059027ms CPU, 0.02s total GPU, 0.06s total wall, 552x 
Pass: Batch: 0.018441ms GPU, 1.17s total GPU, 1.17s total wall, 63339x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.041080ms GPU, 0.054830ms CPU, 0.03s total GPU, 0.07s total wall, 632x 
Pass: Batch: 0.015549ms GPU, 1.13s total GPU, 1.13s total wall, 72561x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.139597ms GPU, 0.156401ms CPU, 0.06s total GPU, 0.08s total wall, 408x 
Pass: Batch: 0.110537ms GPU, 0.52s total GPU, 0.52s total wall, 4693x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.360211ms GPU, 0.373888ms CPU, 0.13s total GPU, 0.16s total wall, 362x 
Pass: Batch: 0.354052ms GPU, 0.51s total GPU, 0.51s total wall, 1452x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.166688ms GPU, 0.183226ms CPU, 0.06s total GPU, 0.09s total wall, 370x 
Pass: Batch: 0.140081ms GPU, 0.51s total GPU, 0.51s total wall, 3659x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.785402ms GPU, 0.799315ms CPU, 0.29s total GPU, 0.33s total wall, 374x 
Pass: Batch: 0.779505ms GPU, 0.53s total GPU, 0.53s total wall, 675x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.200936ms GPU, 0.217289ms CPU, 0.09s total GPU, 0.12s total wall, 440x 
Pass: Batch: 0.176095ms GPU, 0.51s total GPU, 0.51s total wall, 2918x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 0.918566ms GPU, 0.932399ms CPU, 0.29s total GPU, 0.32s total wall, 316x 
Pass: Batch: 0.913011ms GPU, 0.52s total GPU, 0.52s total wall, 575x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.371222ms GPU, 0.387686ms CPU, 0.12s total GPU, 0.14s total wall, 312x 
Pass: Batch: 0.347297ms GPU, 0.52s total GPU, 0.52s total wall, 1496x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.016392ms GPU, 1.030152ms CPU, 0.34s total GPU, 0.37s total wall, 332x 
Pass: Batch: 1.013190ms GPU, 0.53s total GPU, 0.53s total wall, 519x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.618833ms GPU, 0.635454ms CPU, 0.23s total GPU, 0.25s total wall, 368x 
Pass: Batch: 0.599513ms GPU, 0.53s total GPU, 0.53s total wall, 876x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.065297ms GPU, 1.079129ms CPU, 0.37s total GPU, 0.39s total wall, 346x 
Pass: Batch: 1.058735ms GPU, 0.52s total GPU, 0.52s total wall, 495x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.177605ms GPU, 1.194109ms CPU, 0.37s total GPU, 0.39s total wall, 314x 
Pass: Batch: 1.153946ms GPU, 0.52s total GPU, 0.52s total wall, 453x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.094579ms GPU, 1.108353ms CPU, 0.53s total GPU, 0.56s total wall, 486x 
Pass: Batch: 1.093230ms GPU, 0.53s total GPU, 0.53s total wall, 486x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.043008ms GPU, 0.060191ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.30s total GPU, 1.30s total wall, 70488x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.040960ms GPU, 0.055064ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017792ms GPU, 1.18s total GPU, 1.18s total wall, 66141x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.087273ms GPU, 0.103825ms CPU, 0.04s total GPU, 0.07s total wall, 464x 
Pass: Batch: 0.057334ms GPU, 1.42s total GPU, 1.42s total wall, 24780x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.307752ms GPU, 0.321570ms CPU, 0.10s total GPU, 0.12s total wall, 312x 
Pass: Batch: 0.301517ms GPU, 0.51s total GPU, 0.51s total wall, 1682x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.102324ms GPU, 0.118990ms CPU, 0.04s total GPU, 0.06s total wall, 376x 
Pass: Batch: 0.075625ms GPU, 0.50s total GPU, 0.50s total wall, 6632x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.580022ms GPU, 0.593746ms CPU, 0.24s total GPU, 0.28s total wall, 416x 
Pass: Batch: 0.572313ms GPU, 0.52s total GPU, 0.52s total wall, 915x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.137890ms GPU, 0.153955ms CPU, 0.06s total GPU, 0.09s total wall, 436x 
Pass: Batch: 0.112633ms GPU, 0.51s total GPU, 0.51s total wall, 4491x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.610304ms GPU, 0.625729ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.600023ms GPU, 0.52s total GPU, 0.52s total wall, 869x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.234569ms GPU, 0.250946ms CPU, 0.09s total GPU, 0.11s total wall, 376x 
Pass: Batch: 0.209851ms GPU, 0.51s total GPU, 0.51s total wall, 2453x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.620240ms GPU, 0.633913ms CPU, 0.23s total GPU, 0.26s total wall, 374x 
Pass: Batch: 0.608920ms GPU, 0.52s total GPU, 0.52s total wall, 857x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.382355ms GPU, 0.398952ms CPU, 0.13s total GPU, 0.15s total wall, 338x 
Pass: Batch: 0.358895ms GPU, 0.52s total GPU, 0.52s total wall, 1450x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 0.640289ms GPU, 0.654018ms CPU, 0.21s total GPU, 0.23s total wall, 326x 
Pass: Batch: 0.630718ms GPU, 0.52s total GPU, 0.52s total wall, 826x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.712951ms GPU, 0.729459ms CPU, 0.27s total GPU, 0.29s total wall, 372x 
Pass: Batch: 0.692113ms GPU, 0.52s total GPU, 0.52s total wall, 752x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.656397ms GPU, 0.670142ms CPU, 0.31s total GPU, 0.34s total wall, 474x 
Pass: Batch: 0.658588ms GPU, 0.52s total GPU, 0.52s total wall, 794x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.043008ms GPU, 0.060060ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.18s total GPU, 1.18s total wall, 63912x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.040960ms GPU, 0.056075ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015527ms GPU, 1.23s total GPU, 1.23s total wall, 78945x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.075776ms GPU, 0.092745ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.047081ms GPU, 0.51s total GPU, 0.51s total wall, 10749x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.204970ms GPU, 0.218663ms CPU, 0.09s total GPU, 0.13s total wall, 446x 
Pass: Batch: 0.199941ms GPU, 0.51s total GPU, 0.51s total wall, 2553x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.104223ms GPU, 0.120880ms CPU, 0.04s total GPU, 0.07s total wall, 408x 
Pass: Batch: 0.077773ms GPU, 0.51s total GPU, 0.51s total wall, 6597x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.511160ms GPU, 0.524978ms CPU, 0.17s total GPU, 0.20s total wall, 334x 
Pass: Batch: 0.506032ms GPU, 0.52s total GPU, 0.52s total wall, 1020x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.131442ms GPU, 0.148541ms CPU, 0.04s total GPU, 0.06s total wall, 312x 
Pass: Batch: 0.106551ms GPU, 0.51s total GPU, 0.51s total wall, 4765x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.591861ms GPU, 0.605539ms CPU, 0.20s total GPU, 0.23s total wall, 340x 
Pass: Batch: 0.587465ms GPU, 0.52s total GPU, 0.52s total wall, 886x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.239889ms GPU, 0.256535ms CPU, 0.09s total GPU, 0.12s total wall, 382x 
Pass: Batch: 0.215121ms GPU, 0.52s total GPU, 0.52s total wall, 2414x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.609593ms GPU, 0.623353ms CPU, 0.25s total GPU, 0.28s total wall, 404x 
Pass: Batch: 0.604844ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.402690ms GPU, 0.418945ms CPU, 0.13s total GPU, 0.15s total wall, 330x 
Pass: Batch: 0.377447ms GPU, 0.52s total GPU, 0.52s total wall, 1385x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.610304ms GPU, 0.624864ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.605014ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.728185ms GPU, 0.744875ms CPU, 0.26s total GPU, 0.28s total wall, 356x 
Pass: Batch: 0.702354ms GPU, 0.52s total GPU, 0.52s total wall, 746x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.611065ms GPU, 0.624873ms CPU, 0.22s total GPU, 0.24s total wall, 354x 
Pass: Batch: 0.605077ms GPU, 0.52s total GPU, 0.52s total wall, 865x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.043008ms GPU, 0.061375ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.32s total GPU, 1.32s total wall, 71820x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.040810ms GPU, 0.054257ms CPU, 0.01s total GPU, 0.03s total wall, 300x 
Pass: Batch: 0.015498ms GPU, 1.14s total GPU, 1.14s total wall, 73314x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.049152ms GPU, 0.065560ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.020470ms GPU, 0.98s total GPU, 0.98s total wall, 47904x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.040884ms GPU, 0.054761ms CPU, 0.02s total GPU, 0.06s total wall, 546x 
Pass: Batch: 0.015714ms GPU, 1.11s total GPU, 1.11s total wall, 70893x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.050848ms GPU, 0.066735ms CPU, 0.02s total GPU, 0.04s total wall, 326x 
Pass: Batch: 0.024373ms GPU, 1.03s total GPU, 1.03s total wall, 42063x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.040900ms GPU, 0.055269ms CPU, 0.01s total GPU, 0.04s total wall, 320x 
Pass: Batch: 0.015762ms GPU, 1.12s total GPU, 1.12s total wall, 70893x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.051409ms GPU, 0.067310ms CPU, 0.02s total GPU, 0.04s total wall, 322x 
Pass: Batch: 0.026638ms GPU, 1.40s total GPU, 1.40s total wall, 52713x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054502ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015768ms GPU, 1.12s total GPU, 1.12s total wall, 70995x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.054074ms GPU, 0.070887ms CPU, 0.02s total GPU, 0.05s total wall, 394x 
Pass: Batch: 0.030704ms GPU, 1.41s total GPU, 1.41s total wall, 45855x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.055371ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015797ms GPU, 1.12s total GPU, 1.12s total wall, 70587x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.057333ms GPU, 0.072999ms CPU, 0.02s total GPU, 0.04s total wall, 314x 
Pass: Batch: 0.032759ms GPU, 1.01s total GPU, 1.01s total wall, 30876x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.055094ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015779ms GPU, 1.15s total GPU, 1.15s total wall, 72990x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.060139ms GPU, 0.076148ms CPU, 0.02s total GPU, 0.04s total wall, 316x 
Pass: Batch: 0.034799ms GPU, 1.50s total GPU, 1.50s total wall, 43092x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.040909ms GPU, 0.054381ms CPU, 0.01s total GPU, 0.04s total wall, 326x 
Pass: Batch: 0.015762ms GPU, 1.17s total GPU, 1.17s total wall, 74085x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.043062ms GPU, 0.059151ms CPU, 0.02s total GPU, 0.04s total wall, 364x 
Pass: Batch: 0.018441ms GPU, 1.28s total GPU, 1.28s total wall, 69396x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.041026ms GPU, 0.054598ms CPU, 0.01s total GPU, 0.02s total wall, 184x 
Pass: Batch: 0.017800ms GPU, 1.18s total GPU, 1.18s total wall, 66318x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.101604ms GPU, 0.117927ms CPU, 0.04s total GPU, 0.06s total wall, 356x 
Pass: Batch: 0.071698ms GPU, 1.49s total GPU, 1.49s total wall, 20721x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.440722ms GPU, 0.454562ms CPU, 0.14s total GPU, 0.17s total wall, 320x 
Pass: Batch: 0.436386ms GPU, 0.52s total GPU, 0.52s total wall, 1198x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.131072ms GPU, 0.147943ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.104419ms GPU, 0.51s total GPU, 0.51s total wall, 4886x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.885845ms GPU, 0.899623ms CPU, 0.29s total GPU, 0.32s total wall, 324x 
Pass: Batch: 0.880597ms GPU, 0.52s total GPU, 0.52s total wall, 595x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.178196ms GPU, 0.194535ms CPU, 0.06s total GPU, 0.09s total wall, 362x 
Pass: Batch: 0.153472ms GPU, 0.51s total GPU, 0.51s total wall, 3306x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.937769ms GPU, 0.951407ms CPU, 0.29s total GPU, 0.31s total wall, 306x 
Pass: Batch: 0.932919ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.331902ms GPU, 0.348254ms CPU, 0.20s total GPU, 0.23s total wall, 588x 
Pass: Batch: 0.310458ms GPU, 0.52s total GPU, 0.52s total wall, 1686x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.952872ms GPU, 0.966548ms CPU, 0.56s total GPU, 0.61s total wall, 588x 
Pass: Batch: 0.950504ms GPU, 0.56s total GPU, 0.56s total wall, 588x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.562252ms GPU, 0.578657ms CPU, 0.18s total GPU, 0.20s total wall, 316x 
Pass: Batch: 0.545100ms GPU, 0.53s total GPU, 0.53s total wall, 971x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.976776ms GPU, 0.990606ms CPU, 0.49s total GPU, 0.52s total wall, 498x 
Pass: Batch: 0.971835ms GPU, 0.52s total GPU, 0.52s total wall, 536x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.068556ms GPU, 1.085290ms CPU, 0.37s total GPU, 0.39s total wall, 342x 
Pass: Batch: 1.048605ms GPU, 0.52s total GPU, 0.52s total wall, 497x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.003091ms GPU, 1.016645ms CPU, 0.32s total GPU, 0.34s total wall, 320x 
Pass: Batch: 1.002282ms GPU, 0.52s total GPU, 0.52s total wall, 521x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.043008ms GPU, 0.062192ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018442ms GPU, 1.18s total GPU, 1.18s total wall, 63747x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.041111ms GPU, 0.054939ms CPU, 0.00s total GPU, 0.01s total wall, 54x 
Pass: Batch: 0.017806ms GPU, 1.18s total GPU, 1.18s total wall, 66498x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.124275ms GPU, 0.140884ms CPU, 0.07s total GPU, 0.11s total wall, 560x 
Pass: Batch: 0.094218ms GPU, 1.50s total GPU, 1.50s total wall, 15906x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.407616ms GPU, 0.421293ms CPU, 0.13s total GPU, 0.16s total wall, 318x 
Pass: Batch: 0.402430ms GPU, 0.52s total GPU, 0.52s total wall, 1293x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.147024ms GPU, 0.163451ms CPU, 0.06s total GPU, 0.09s total wall, 406x 
Pass: Batch: 0.120750ms GPU, 0.51s total GPU, 0.51s total wall, 4248x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.904311ms GPU, 0.918496ms CPU, 0.29s total GPU, 0.32s total wall, 326x 
Pass: Batch: 0.897734ms GPU, 0.52s total GPU, 0.52s total wall, 581x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.216565ms GPU, 0.233337ms CPU, 0.11s total GPU, 0.14s total wall, 488x 
Pass: Batch: 0.192474ms GPU, 0.51s total GPU, 0.51s total wall, 2647x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 1.055703ms GPU, 1.069491ms CPU, 0.32s total GPU, 0.34s total wall, 302x 
Pass: Batch: 1.049475ms GPU, 0.53s total GPU, 0.53s total wall, 501x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 0.395840ms GPU, 0.412551ms CPU, 0.15s total GPU, 0.17s total wall, 374x 
Pass: Batch: 0.373310ms GPU, 0.51s total GPU, 0.51s total wall, 1375x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.142512ms GPU, 1.156354ms CPU, 0.35s total GPU, 0.37s total wall, 302x 
Pass: Batch: 1.136607ms GPU, 0.53s total GPU, 0.53s total wall, 462x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 0.671744ms GPU, 0.688867ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.647617ms GPU, 0.52s total GPU, 0.52s total wall, 807x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 1.172017ms GPU, 1.185933ms CPU, 0.46s total GPU, 0.49s total wall, 394x 
Pass: Batch: 1.165844ms GPU, 0.52s total GPU, 0.52s total wall, 450x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.256523ms GPU, 1.273132ms CPU, 0.55s total GPU, 0.57s total wall, 434x 
Pass: Batch: 1.232641ms GPU, 0.53s total GPU, 0.54s total wall, 434x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.196123ms GPU, 1.210099ms CPU, 0.46s total GPU, 0.48s total wall, 382x 
Pass: Batch: 1.201415ms GPU, 0.53s total GPU, 0.53s total wall, 440x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |              TF72_72b |   1048576 |    448x | 430.267 us | 1.21% | 416.035 us | 1.21% |   2.520G |   1359x | 385.962 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    448x | 431.713 us | 1.18% | 417.335 us | 1.17% |   2.513G |   1375x | 386.651 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    370x | 428.297 us | 1.47% | 413.945 us | 1.15% |   2.533G |   1383x | 383.997 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    378x | 578.741 us | 0.91% | 563.884 us | 0.48% |   1.860G |    934x | 560.110 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    388x | 584.543 us | 0.59% | 570.325 us | 0.55% |   1.839G |    908x | 559.729 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    368x | 574.950 us | 0.60% | 560.556 us | 0.57% |   1.871G |    942x | 548.793 us |      931956 |    FAIL |
|            Random | inline |           Native_FP64 |   1048576 |    342x | 599.045 us | 0.33% | 584.542 us | 0.20% |   1.794G |    899x | 580.119 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |     90x | 595.492 us | 0.19% | 581.700 us | 0.06% |   1.803G |    905x | 578.043 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |     10x | 594.817 us | 0.06% | 581.632 us | 0.00% |   1.803G |    903x | 577.966 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    504x | 613.071 us | 0.41% | 599.199 us | 0.24% |   1.750G |    884x | 590.731 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    302x | 613.867 us | 0.19% | 600.172 us | 0.09% |   1.747G |    887x | 590.647 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    418x | 613.889 us | 0.18% | 600.116 us | 0.11% |   1.747G |    884x | 590.476 us |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    440x | 620.614 us | 0.92% | 606.939 us | 0.94% |   1.728G |    938x | 561.562 us |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    326x | 627.763 us | 0.87% | 614.099 us | 0.88% |   1.708G |    921x | 562.059 us |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    342x | 631.943 us | 0.81% | 618.431 us | 0.80% |   1.696G |    916x | 566.624 us |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    514x | 625.640 us | 0.61% | 611.636 us | 0.61% |   1.714G |    858x | 608.274 us |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    484x | 624.323 us | 0.63% | 610.693 us | 0.62% |   1.717G |    857x | 606.796 us |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    498x | 621.907 us | 0.56% | 608.150 us | 0.55% |   1.724G |    863x | 605.127 us |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |    360x | 182.420 us | 0.92% | 168.762 us | 0.87% |   6.213G |   3076x | 167.251 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    246x | 184.409 us | 0.75% | 170.444 us | 0.50% |   6.152G |   3037x | 167.049 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |     22x | 181.519 us | 0.67% | 168.029 us | 0.26% |   6.240G |   9213x | 162.329 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    434x | 396.358 us | 0.67% | 382.523 us | 0.62% |   2.741G |   1413x | 365.969 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    318x | 394.359 us | 0.50% | 380.735 us | 0.45% |   2.754G |   1422x | 365.811 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    324x | 392.846 us | 0.46% | 379.010 us | 0.40% |   2.767G |   1429x | 365.759 us |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |    436x |  54.442 us | 1.66% |  41.180 us | 1.55% |  25.463G |  71097x |   8.866 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    306x |  54.692 us | 1.71% |  41.214 us | 1.64% |  25.442G |  99882x |   8.943 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    308x |  54.638 us | 1.52% |  41.206 us | 1.67% |  25.447G |  97899x |   8.694 us |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    234x | 185.651 us | 0.61% | 172.123 us | 0.38% |   6.092G |   3039x | 168.490 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |     56x | 188.334 us | 0.62% | 174.190 us | 0.27% |   6.020G |   2995x | 168.367 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    352x | 188.345 us | 0.94% | 174.615 us | 0.62% |   6.005G |   2993x | 169.235 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    312x | 395.945 us | 0.61% | 382.116 us | 0.55% |   2.744G |   1416x | 365.588 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    310x | 394.284 us | 0.47% | 380.545 us | 0.41% |   2.755G |   1423x | 365.649 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    354x | 393.093 us | 0.44% | 379.499 us | 0.40% |   2.763G |   1413x | 365.440 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    360x | 540.788 us | 0.49% | 527.070 us | 0.51% |   1.989G |   1059x | 491.600 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    394x | 546.057 us | 0.45% | 532.573 us | 0.42% |   1.969G |   1049x | 492.261 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    406x | 543.470 us | 0.48% | 529.611 us | 0.45% |   1.980G |   1068x | 486.551 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    472x | 566.608 us | 0.51% | 553.012 us | 0.50% |   1.896G |    951x | 547.775 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    450x | 566.368 us | 0.59% | 552.696 us | 0.58% |   1.897G |    952x | 547.340 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    324x | 551.848 us | 0.36% | 538.277 us | 0.33% |   1.948G |    983x | 529.180 us |         442 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    322x | 628.301 us | 0.41% | 614.642 us | 0.37% |   1.706G |    903x | 572.901 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    348x | 628.209 us | 0.33% | 614.430 us | 0.29% |   1.707G |    904x | 572.297 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    418x | 627.893 us | 0.33% | 614.149 us | 0.29% |   1.707G |    908x | 571.278 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    400x | 831.852 us | 0.49% | 818.325 us | 0.49% |   1.281G |    646x | 803.171 us |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    382x | 832.787 us | 0.49% | 819.018 us | 0.47% |   1.280G |    649x | 801.639 us |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    336x | 828.333 us | 0.56% | 814.695 us | 0.55% |   1.287G |    654x | 796.818 us |      425368 |    FAIL |
|            Random | inline |                 uFP64 |   1048576 |    486x | 682.878 us | 0.60% | 669.008 us | 0.60% |   1.567G |    863x | 601.258 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    434x | 681.723 us | 0.57% | 668.139 us | 0.57% |   1.569G |    866x | 599.608 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    408x | 711.551 us | 0.47% | 697.749 us | 0.46% |   1.503G |    824x | 624.280 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    768x | 627.672 us | 1.30% | 613.922 us | 1.33% |   1.708G |    851x | 615.540 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    488x | 632.500 us | 0.65% | 618.690 us | 0.65% |   1.695G |    855x | 615.521 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    548x | 630.280 us | 0.60% | 616.568 us | 0.60% |   1.701G |    850x | 615.304 us |           0 |    PASS |
|            Random | inline |        FP32_Expansion |   1048576 |    314x | 512.536 us | 0.50% | 498.655 us | 0.48% |   2.103G |   1137x | 458.555 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    384x | 399.200 us | 0.60% | 385.371 us | 0.54% |   2.721G |   1496x | 349.398 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    346x |   1.328 ms | 0.67% |   1.315 ms | 0.66% | 797.688M |    393x |   1.309 ms |      931956 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    440x |   1.022 ms | 0.91% |   1.008 ms | 0.92% |   1.040G |    569x | 915.353 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    384x |   1.029 ms | 0.61% |   1.015 ms | 0.61% |   1.033G |    568x | 916.123 us |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    318x |   1.079 ms | 0.58% |   1.065 ms | 0.59% | 984.473M |    540x | 966.944 us |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    420x |   1.003 ms | 0.44% | 989.014 us | 0.43% |   1.060G |    528x | 986.232 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    408x |   1.005 ms | 0.39% | 991.388 us | 0.39% |   1.058G |    529x | 986.435 us |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    316x |   1.056 ms | 0.29% |   1.043 ms | 0.26% |   1.006G |    505x |   1.035 ms |           0 |    PASS |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    396x | 112.463 us | 1.03% |  98.775 us | 0.87% |  10.616G |   5442x |  96.632 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    438x | 112.627 us | 1.08% |  98.837 us | 0.91% |  10.609G |   5319x |  96.504 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |     10x | 112.162 us | 0.75% |  98.304 us | 0.00% |  10.667G |  15972x |  93.623 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    340x | 393.944 us | 0.46% | 379.795 us | 0.34% |   2.761G |   1422x | 365.495 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    388x | 393.127 us | 0.39% | 379.577 us | 0.33% |   2.762G |   1422x | 365.548 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    358x | 393.221 us | 0.42% | 379.441 us | 0.33% |   2.763G |   1432x | 365.445 us |      931956 |    FAIL |
|            Random | inline |      SoftFloat_Inline |   1048576 |    388x |   1.603 ms | 0.95% |   1.589 ms | 0.95% | 659.877M |    388x |   1.470 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    362x |   1.544 ms | 1.12% |   1.530 ms | 1.13% | 685.155M |    374x |   1.405 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    396x |   1.487 ms | 1.38% |   1.473 ms | 1.39% | 711.835M |    396x |   1.374 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    394x |   1.130 ms | 0.54% |   1.116 ms | 0.55% | 939.266M |    471x |   1.112 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    428x |   1.019 ms | 0.21% |   1.005 ms | 0.18% |   1.043G |    524x | 998.066 us |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    312x | 786.899 us | 0.41% | 772.963 us | 0.39% |   1.357G |    682x | 764.712 us |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    352x | 544.518 us | 0.53% | 530.908 us | 0.29% |   1.975G |   1142x | 458.001 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    436x | 545.469 us | 0.36% | 531.846 us | 0.34% |   1.972G |   1139x | 458.843 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    312x | 573.986 us | 0.34% | 560.416 us | 0.28% |   1.871G |   1072x | 483.664 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    322x | 508.821 us | 0.45% | 494.986 us | 0.41% |   2.118G |   1072x | 489.853 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    336x | 514.125 us | 0.47% | 500.584 us | 0.44% |   2.095G |   1059x | 490.229 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    414x | 511.857 us | 0.50% | 497.946 us | 0.46% |   2.106G |   1070x | 486.424 us |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    318x | 516.505 us | 1.05% | 502.797 us | 1.06% |   2.085G |   1104x | 472.393 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    338x | 517.609 us | 1.05% | 504.050 us | 1.06% |   2.080G |   1109x | 470.501 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    424x | 518.103 us | 2.65% | 503.707 us | 1.87% |   2.082G |   1081x | 479.431 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    508x | 633.874 us | 0.61% | 619.984 us | 0.61% |   1.691G |    856x | 613.387 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    548x | 633.093 us | 0.67% | 619.370 us | 0.63% |   1.693G |    848x | 612.096 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    590x | 631.074 us | 0.65% | 617.224 us | 0.63% |   1.699G |    856x | 609.983 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    320x |   1.265 ms | 0.37% |   1.251 ms | 0.36% | 838.168M |    421x |   1.246 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    142x |   1.151 ms | 0.14% |   1.137 ms | 0.10% | 922.101M |    464x |   1.131 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    306x | 941.488 us | 0.34% | 928.018 us | 0.33% |   1.130G |    570x | 920.510 us |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    616x |   1.176 ms | 0.36% |   1.162 ms | 0.36% | 902.290M |    616x |   1.161 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    396x |   1.070 ms | 0.20% |   1.056 ms | 0.18% | 992.573M |    497x |   1.052 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    330x | 877.268 us | 0.25% | 863.468 us | 0.19% |   1.214G |    609x | 856.276 us |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    342x | 461.709 us | 0.33% | 448.188 us | 0.25% |   2.340G |   1246x | 416.307 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    432x | 464.445 us | 0.44% | 450.370 us | 0.37% |   2.328G |   1243x | 416.425 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    362x | 461.914 us | 0.39% | 448.267 us | 0.33% |   2.339G |   1253x | 411.866 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    346x | 821.555 us | 0.53% | 807.680 us | 0.52% |   1.298G |    660x | 787.966 us |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    336x | 819.969 us | 0.45% | 806.241 us | 0.42% |   1.301G |    661x | 786.988 us |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    422x | 817.171 us | 0.39% | 803.285 us | 0.37% |   1.305G |    663x | 784.140 us |      204580 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA GeForce RTX 5090

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |      uFP64_native |   1048576 |     10x |  60.878 us | 0.94% |  43.008 us | 0.00% |  24.381G |  65439x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |     10x |  56.097 us | 2.04% |  40.960 us | 0.00% |  25.600G |  76617x |  15.597 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    322x | 101.728 us | 1.13% |  85.780 us | 0.70% |  12.224G |  26313x |  55.323 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    444x | 246.637 us | 2.68% | 232.656 us | 1.16% |   4.507G |   2276x | 225.988 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |     10x | 117.266 us | 0.74% | 100.352 us | 0.00% |  10.449G |   6833x |  73.513 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    354x | 483.402 us | 0.52% | 469.611 us | 0.52% |   2.233G |   1134x | 461.121 us |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    392x | 143.687 us | 1.17% | 126.805 us | 0.68% |   8.269G |  14709x | 100.960 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    368x | 531.342 us | 0.38% | 517.087 us | 0.28% |   2.028G |   1025x | 504.802 us |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    372x | 239.897 us | 1.70% | 223.526 us | 1.72% |   4.691G |   7530x | 197.446 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    480x | 557.925 us | 0.38% | 544.166 us | 0.34% |   1.927G |    973x | 539.150 us |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    504x | 382.150 us | 0.72% | 365.847 us | 0.67% |   2.866G |   1523x | 345.626 us |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    320x | 625.213 us | 0.57% | 611.309 us | 0.57% |   1.715G |    862x | 602.118 us |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    448x | 707.483 us | 0.82% | 690.949 us | 0.80% |   1.518G |    775x | 676.768 us |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    582x | 637.965 us | 0.77% | 624.064 us | 0.77% |   1.680G |    832x | 621.599 us |       100.00% |           0 |    PASS |
|    compact |       0% |    FP32_Expansion |   1048576 |     22x |  62.203 us | 3.19% |  43.007 us | 0.02% |  24.382G |  63258x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |    258x |  54.416 us | 1.48% |  41.031 us | 1.02% |  25.556G |  54102x |  15.515 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    400x |  75.426 us | 1.92% |  59.389 us | 1.62% |  17.656G |  42756x |  30.737 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    302x | 134.252 us | 1.48% | 120.175 us | 1.34% |   8.725G |  18591x |  58.267 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    374x |  85.100 us | 2.02% |  68.912 us | 1.79% |  15.216G |  31110x |  45.357 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    524x | 266.186 us | 0.80% | 252.365 us | 0.72% |   4.155G |  10083x | 138.613 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    340x | 100.710 us | 1.52% |  84.253 us | 1.29% |  12.446G |  22854x |  63.223 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    306x | 326.495 us | 0.66% | 312.614 us | 0.58% |   3.354G |   2681x | 192.762 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    376x | 149.477 us | 1.21% | 132.944 us | 1.04% |   7.887G |  12537x | 109.177 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    322x | 364.798 us | 0.54% | 351.156 us | 0.51% |   2.986G |   2028x | 261.377 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    386x | 225.688 us | 0.89% | 209.050 us | 0.76% |   5.016G |   2749x | 184.268 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    314x | 394.450 us | 0.51% | 380.771 us | 0.47% |   2.754G |   1680x | 313.190 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    398x | 384.347 us | 0.66% | 367.867 us | 0.60% |   2.850G |   1520x | 340.597 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    418x | 405.297 us | 0.57% | 391.477 us | 0.52% |   2.679G |   1460x | 354.856 us |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    552x |  59.027 us | 1.71% |  42.997 us | 0.75% |  24.387G |  63339x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |    632x |  54.830 us | 5.84% |  41.080 us | 1.23% |  25.525G |  72561x |  15.549 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    408x | 156.401 us | 0.90% | 139.597 us | 0.57% |   7.511G |   4693x | 110.537 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    362x | 373.888 us | 1.52% | 360.211 us | 1.56% |   2.911G |   1452x | 354.052 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    370x | 183.226 us | 0.88% | 166.688 us | 0.61% |   6.291G |   3659x | 140.081 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    374x | 799.315 us | 0.56% | 785.402 us | 0.54% |   1.335G |    675x | 779.505 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    440x | 217.289 us | 0.64% | 200.936 us | 0.39% |   5.218G |   2918x | 176.095 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    316x | 932.399 us | 0.29% | 918.566 us | 0.26% |   1.142G |    575x | 913.011 us |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    312x | 387.686 us | 0.41% | 371.222 us | 0.27% |   2.825G |   1496x | 347.297 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    332x |   1.030 ms | 0.18% |   1.016 ms | 0.14% |   1.032G |    519x |   1.013 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    368x | 635.454 us | 0.29% | 618.833 us | 0.21% |   1.694G |    876x | 599.513 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    346x |   1.079 ms | 0.20% |   1.065 ms | 0.18% | 984.304M |    495x |   1.059 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    314x |   1.194 ms | 0.28% |   1.178 ms | 0.27% | 890.431M |    453x |   1.154 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    486x |   1.108 ms | 0.41% |   1.095 ms | 0.42% | 957.972M |    486x |   1.093 ms |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |     10x |  60.191 us | 1.97% |  43.008 us | 0.00% |  24.381G |  70488x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |     10x |  55.064 us | 1.27% |  40.960 us | 0.00% |  25.600G |  66141x |  17.792 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    464x | 103.825 us | 1.50% |  87.273 us | 1.14% |  12.015G |  24780x |  57.334 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    312x | 321.570 us | 1.04% | 307.752 us | 1.01% |   3.407G |   1682x | 301.517 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    376x | 118.990 us | 0.96% | 102.324 us | 0.51% |  10.248G |   6632x |  75.625 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    416x | 593.746 us | 0.47% | 580.022 us | 0.43% |   1.808G |    915x | 572.313 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    436x | 153.955 us | 1.02% | 137.890 us | 0.71% |   7.604G |   4491x | 112.633 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |     10x | 625.729 us | 0.17% | 610.304 us | 0.00% |   1.718G |    869x | 600.023 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    376x | 250.946 us | 0.69% | 234.569 us | 0.44% |   4.470G |   2453x | 209.851 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    374x | 633.913 us | 0.25% | 620.240 us | 0.20% |   1.691G |    857x | 608.920 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    338x | 398.952 us | 0.68% | 382.355 us | 0.32% |   2.742G |   1450x | 358.895 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    326x | 654.018 us | 0.33% | 640.289 us | 0.30% |   1.638G |    826x | 630.718 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    372x | 729.459 us | 0.53% | 712.951 us | 0.47% |   1.471G |    752x | 692.113 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    474x | 670.142 us | 0.68% | 656.397 us | 0.67% |   1.597G |    794x | 658.588 us |       100.00% |           0 |    PASS |
|    compact |       0% |       Native_FP64 |   1048576 |     10x |  60.060 us | 1.42% |  43.008 us | 0.00% |  24.381G |  63912x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |     10x |  56.075 us | 4.13% |  40.960 us | 0.00% |  25.600G |  78945x |  15.527 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |     10x |  92.745 us | 1.02% |  75.776 us | 0.00% |  13.838G |  10749x |  47.081 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    446x | 218.663 us | 1.98% | 204.970 us | 2.04% |   5.116G |   2553x | 199.941 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    408x | 120.880 us | 1.13% | 104.223 us | 0.62% |  10.061G |   6597x |  77.773 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    334x | 524.978 us | 0.88% | 511.160 us | 0.88% |   2.051G |   1020x | 506.032 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    312x | 148.541 us | 0.99% | 131.442 us | 0.62% |   7.978G |   4765x | 106.551 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    340x | 605.539 us | 0.42% | 591.861 us | 0.41% |   1.772G |    886x | 587.465 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    382x | 256.535 us | 0.55% | 239.889 us | 0.30% |   4.371G |   2414x | 215.121 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    404x | 623.353 us | 0.22% | 609.593 us | 0.16% |   1.720G |    862x | 604.844 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    330x | 418.945 us | 0.37% | 402.690 us | 0.25% |   2.604G |   1385x | 377.447 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |     10x | 624.863 us | 0.16% | 610.304 us | 0.00% |   1.718G |    863x | 605.014 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    356x | 744.875 us | 0.22% | 728.185 us | 0.14% |   1.440G |    746x | 702.354 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    354x | 624.873 us | 0.23% | 611.065 us | 0.16% |   1.716G |    865x | 605.077 us |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |     10x |  61.375 us | 1.43% |  43.008 us | 0.00% |  24.381G |  71820x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    300x |  54.257 us | 1.57% |  40.810 us | 1.65% |  25.694G |  73314x |  15.498 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |     10x |  65.560 us | 1.70% |  49.152 us | 0.00% |  21.333G |  47904x |  20.470 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    546x |  54.761 us | 2.02% |  40.884 us | 1.38% |  25.647G |  70893x |  15.714 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    326x |  66.735 us | 1.77% |  50.848 us | 1.43% |  20.622G |  42063x |  24.373 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    320x |  55.269 us | 2.54% |  40.900 us | 1.41% |  25.637G |  70893x |  15.762 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    322x |  67.310 us | 1.80% |  51.409 us | 1.38% |  20.397G |  52713x |  26.638 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |     10x |  54.502 us | 0.99% |  40.960 us | 0.00% |  25.600G |  70995x |  15.768 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    394x |  70.887 us | 2.36% |  54.074 us | 1.92% |  19.392G |  45855x |  30.704 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |     10x |  55.371 us | 1.38% |  40.960 us | 0.00% |  25.600G |  70587x |  15.797 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    314x |  72.999 us | 1.38% |  57.333 us | 0.93% |  18.289G |  30876x |  32.759 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |     10x |  55.094 us | 1.66% |  40.960 us | 0.00% |  25.600G |  72990x |  15.779 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    316x |  76.148 us | 1.80% |  60.139 us | 1.68% |  17.436G |  43092x |  34.799 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    326x |  54.381 us | 1.41% |  40.909 us | 1.46% |  25.632G |  74085x |  15.762 us |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    364x |  59.151 us | 1.85% |  43.062 us | 1.06% |  24.350G |  69396x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |    184x |  54.598 us | 1.58% |  41.026 us | 0.89% |  25.559G |  66318x |  17.800 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    356x | 117.927 us | 1.29% | 101.604 us | 0.97% |  10.320G |  20721x |  71.698 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    320x | 454.562 us | 1.00% | 440.722 us | 1.02% |   2.379G |   1198x | 436.386 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |     10x | 147.943 us | 0.65% | 131.072 us | 0.00% |   8.000G |   4886x | 104.419 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    324x | 899.623 us | 0.46% | 885.845 us | 0.45% |   1.184G |    595x | 880.597 us |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    362x | 194.535 us | 0.67% | 178.196 us | 0.25% |   5.884G |   3306x | 153.472 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    306x | 951.407 us | 0.15% | 937.769 us | 0.11% |   1.118G |    562x | 932.919 us |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    588x | 348.254 us | 0.40% | 331.902 us | 0.20% |   3.159G |   1686x | 310.458 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    588x | 966.548 us | 0.54% | 952.872 us | 0.53% |   1.100G |    588x | 950.504 us |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    316x | 578.657 us | 0.38% | 562.252 us | 0.32% |   1.865G |    971x | 545.100 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    498x | 990.606 us | 0.29% | 976.776 us | 0.26% |   1.074G |    536x | 971.835 us |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    342x |   1.085 ms | 0.26% |   1.069 ms | 0.23% | 981.302M |    497x |   1.049 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    320x |   1.017 ms | 0.45% |   1.003 ms | 0.45% |   1.045G |    521x |   1.002 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |  SoftFloat_Inline |   1048576 |     10x |  62.192 us | 2.69% |  43.008 us | 0.00% |  24.381G |  63747x |  18.442 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |     54x |  54.939 us | 1.54% |  41.111 us | 1.32% |  25.506G |  66498x |  17.806 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    560x | 140.884 us | 2.81% | 124.275 us | 0.77% |   8.438G |  15906x |  94.218 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    318x | 421.293 us | 0.84% | 407.616 us | 0.83% |   2.572G |   1293x | 402.430 us |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |    406x | 163.451 us | 0.90% | 147.024 us | 0.60% |   7.132G |   4248x | 120.750 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    326x | 918.496 us | 0.82% | 904.311 us | 0.43% |   1.160G |    581x | 897.734 us |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    488x | 233.337 us | 0.64% | 216.565 us | 0.41% |   4.842G |   2647x | 192.474 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    302x |   1.069 ms | 0.21% |   1.056 ms | 0.19% | 993.249M |    501x |   1.049 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    374x | 412.551 us | 0.38% | 395.840 us | 0.28% |   2.649G |   1375x | 373.310 us |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    302x |   1.156 ms | 0.14% |   1.143 ms | 0.12% | 917.781M |    462x |   1.137 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |     10x | 688.867 us | 0.20% | 671.744 us | 0.00% |   1.561G |    807x | 647.617 us |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    394x |   1.186 ms | 0.14% |   1.172 ms | 0.12% | 894.676M |    450x |   1.166 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    434x |   1.273 ms | 0.28% |   1.257 ms | 0.28% | 834.506M |    434x |   1.233 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    382x |   1.210 ms | 0.15% |   1.196 ms | 0.12% | 876.646M |    440x |   1.201 ms |       100.00% |           0 |    PASS |
