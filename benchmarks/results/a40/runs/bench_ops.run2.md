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
Run:  [1/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.612660ms GPU, 2.636652ms CPU, 0.35s total GPU, 0.36s total wall, 134x 
Pass: Batch: 2.609582ms GPU, 0.52s total GPU, 0.52s total wall, 200x
Run:  [2/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.879836ms GPU, 1.903955ms CPU, 0.60s total GPU, 0.61s total wall, 318x 
Pass: Batch: 1.877253ms GPU, 0.60s total GPU, 0.60s total wall, 318x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 4.005286ms GPU, 4.029453ms CPU, 1.77s total GPU, 1.79s total wall, 442x 
Pass: Batch: 4.016392ms GPU, 1.78s total GPU, 1.78s total wall, 442x
Run:  [4/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 2.396098ms GPU, 2.420094ms CPU, 1.77s total GPU, 1.80s total wall, 738x 
Pass: Batch: 2.399268ms GPU, 1.77s total GPU, 1.77s total wall, 738x
Run:  [5/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.122606ms GPU, 0.146232ms CPU, 0.04s total GPU, 0.05s total wall, 314x 
Pass: Batch: 0.119289ms GPU, 1.47s total GPU, 1.47s total wall, 12333x
Run:  [6/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.831149ms GPU, 0.855371ms CPU, 0.31s total GPU, 0.32s total wall, 368x 
Pass: Batch: 0.832579ms GPU, 0.52s total GPU, 0.52s total wall, 626x
Run:  [7/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 4.126950ms GPU, 4.151116ms CPU, 1.63s total GPU, 1.65s total wall, 396x 
Pass: Batch: 4.112500ms GPU, 1.63s total GPU, 1.63s total wall, 396x
Run:  [8/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 3.428812ms GPU, 3.452935ms CPU, 1.14s total GPU, 1.15s total wall, 332x 
Pass: Batch: 3.428830ms GPU, 1.14s total GPU, 1.14s total wall, 332x
Run:  [9/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.638831ms GPU, 1.663170ms CPU, 0.74s total GPU, 0.76s total wall, 454x 
Pass: Batch: 1.645785ms GPU, 0.75s total GPU, 0.75s total wall, 454x
Run:  [10/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.619026ms GPU, 1.643353ms CPU, 0.53s total GPU, 0.54s total wall, 326x 
Pass: Batch: 1.632451ms GPU, 0.53s total GPU, 0.53s total wall, 326x
Run:  [11/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.924065ms GPU, 0.948157ms CPU, 0.30s total GPU, 0.31s total wall, 322x 
Pass: Batch: 0.919152ms GPU, 0.52s total GPU, 0.52s total wall, 568x
Run:  [12/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 1.222607ms GPU, 1.246593ms CPU, 0.77s total GPU, 0.79s total wall, 626x 
Pass: Batch: 1.226165ms GPU, 0.77s total GPU, 0.77s total wall, 626x
Run:  [13/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.465477ms GPU, 1.489823ms CPU, 0.44s total GPU, 0.45s total wall, 300x 
Pass: Batch: 1.497105ms GPU, 0.53s total GPU, 0.53s total wall, 353x
Run:  [14/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.375905ms GPU, 0.399874ms CPU, 0.21s total GPU, 0.24s total wall, 560x 
Pass: Batch: 0.374984ms GPU, 0.53s total GPU, 0.53s total wall, 1404x
Run:  [15/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.690910ms GPU, 0.715005ms CPU, 0.39s total GPU, 0.41s total wall, 562x 
Pass: Batch: 0.686579ms GPU, 0.52s total GPU, 0.52s total wall, 764x
Run:  [16/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 2.178145ms GPU, 2.202098ms CPU, 0.99s total GPU, 1.01s total wall, 456x 
Pass: Batch: 2.165383ms GPU, 0.99s total GPU, 0.99s total wall, 456x
Run:  [17/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.405662ms GPU, 1.429667ms CPU, 0.61s total GPU, 0.63s total wall, 434x 
Pass: Batch: 1.422209ms GPU, 0.62s total GPU, 0.62s total wall, 434x
Run:  [18/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.706560ms GPU, 0.731062ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707067ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [19/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.185826ms GPU, 3.210093ms CPU, 1.61s total GPU, 1.63s total wall, 504x 
Pass: Batch: 3.189994ms GPU, 1.61s total GPU, 1.61s total wall, 504x
Run:  [20/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.297262ms GPU, 1.321504ms CPU, 0.42s total GPU, 0.43s total wall, 322x 
Pass: Batch: 1.293615ms GPU, 0.52s total GPU, 0.52s total wall, 402x
Run:  [21/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.604904ms GPU, 0.628798ms CPU, 0.21s total GPU, 0.22s total wall, 340x 
Pass: Batch: 0.595807ms GPU, 0.51s total GPU, 0.51s total wall, 860x
Run:  [22/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.495028ms GPU, 0.519043ms CPU, 0.17s total GPU, 0.19s total wall, 348x 
Pass: Batch: 0.507531ms GPU, 0.53s total GPU, 0.53s total wall, 1046x
Run:  [23/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.715579ms GPU, 0.739708ms CPU, 0.24s total GPU, 0.25s total wall, 332x 
Pass: Batch: 0.721090ms GPU, 0.53s total GPU, 0.53s total wall, 730x
Run:  [24/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 3.571772ms GPU, 3.596090ms CPU, 1.51s total GPU, 1.53s total wall, 424x 
Pass: Batch: 3.571268ms GPU, 1.51s total GPU, 1.51s total wall, 424x
Run:  [25/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 3.022244ms GPU, 3.046555ms CPU, 0.91s total GPU, 0.93s total wall, 302x 
Pass: Batch: 3.028934ms GPU, 0.91s total GPU, 0.91s total wall, 302x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.418600ms GPU, 1.442841ms CPU, 1.00s total GPU, 1.03s total wall, 704x 
Pass: Batch: 1.421404ms GPU, 1.00s total GPU, 1.00s total wall, 704x
Run:  [27/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.391593ms GPU, 1.415874ms CPU, 0.44s total GPU, 0.45s total wall, 314x 
Pass: Batch: 1.401058ms GPU, 0.53s total GPU, 0.53s total wall, 376x
Run:  [28/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.578895ms GPU, 0.602896ms CPU, 0.18s total GPU, 0.19s total wall, 312x 
Pass: Batch: 0.580041ms GPU, 0.52s total GPU, 0.52s total wall, 903x
Run:  [29/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.696320ms GPU, 0.720890ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.697143ms GPU, 0.52s total GPU, 0.52s total wall, 750x
Run:  [30/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.454274ms GPU, 0.478310ms CPU, 0.15s total GPU, 0.17s total wall, 338x 
Pass: Batch: 0.463867ms GPU, 0.53s total GPU, 0.53s total wall, 1144x
Run:  [31/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.858769ms GPU, 0.883138ms CPU, 0.40s total GPU, 0.42s total wall, 460x 
Pass: Batch: 0.855134ms GPU, 0.52s total GPU, 0.52s total wall, 611x
Run:  [32/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.707068ms GPU, 1.731482ms CPU, 1.02s total GPU, 1.05s total wall, 600x 
Pass: Batch: 1.710942ms GPU, 1.03s total GPU, 1.03s total wall, 600x
Run:  [33/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.269066ms GPU, 0.293148ms CPU, 0.11s total GPU, 0.13s total wall, 412x 
Pass: Batch: 0.270643ms GPU, 0.53s total GPU, 0.53s total wall, 1946x
Run:  [34/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.268951ms GPU, 0.292789ms CPU, 0.11s total GPU, 0.13s total wall, 420x 
Pass: Batch: 0.267750ms GPU, 0.52s total GPU, 0.52s total wall, 1954x
Run:  [35/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 2.176700ms GPU, 2.200584ms CPU, 1.00s total GPU, 1.02s total wall, 460x 
Pass: Batch: 2.165540ms GPU, 1.00s total GPU, 1.00s total wall, 460x
Run:  [36/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 5.211976ms GPU, 5.236254ms CPU, 2.62s total GPU, 2.64s total wall, 502x 
Pass: Batch: 5.246097ms GPU, 2.63s total GPU, 2.63s total wall, 502x
Run:  [37/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 5.250957ms GPU, 5.275211ms CPU, 2.34s total GPU, 2.36s total wall, 446x 
Pass: Batch: 5.253237ms GPU, 2.34s total GPU, 2.34s total wall, 446x
Run:  [38/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 2.661717ms GPU, 2.685963ms CPU, 0.80s total GPU, 0.81s total wall, 300x 
Pass: Batch: 2.667452ms GPU, 0.80s total GPU, 0.80s total wall, 300x
Run:  [39/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 7.434443ms GPU, 7.458877ms CPU, 4.06s total GPU, 4.08s total wall, 546x 
Pass: Batch: 7.435249ms GPU, 4.06s total GPU, 4.06s total wall, 546x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 4.733193ms GPU, 4.757521ms CPU, 0.53s total GPU, 0.54s total wall, 112x 
Pass: Batch: 4.733897ms GPU, 0.53s total GPU, 0.53s total wall, 112x
Run:  [41/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.830096ms GPU, 0.853909ms CPU, 0.25s total GPU, 0.27s total wall, 306x 
Pass: Batch: 0.827278ms GPU, 0.52s total GPU, 0.52s total wall, 630x
Run:  [42/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.130040ms GPU, 0.153741ms CPU, 0.02s total GPU, 0.02s total wall, 128x 
Pass: Batch: 0.127046ms GPU, 1.50s total GPU, 1.50s total wall, 11769x
Run:  [43/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.235249ms GPU, 0.258907ms CPU, 0.08s total GPU, 0.10s total wall, 358x 
Pass: Batch: 0.232761ms GPU, 0.51s total GPU, 0.51s total wall, 2196x
Run:  [44/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.232892ms GPU, 0.256429ms CPU, 0.06s total GPU, 0.07s total wall, 268x 
Pass: Batch: 0.230161ms GPU, 0.51s total GPU, 0.51s total wall, 2215x
Run:  [45/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.973834ms GPU, 0.998008ms CPU, 0.32s total GPU, 0.33s total wall, 326x 
Pass: Batch: 0.982164ms GPU, 0.52s total GPU, 0.52s total wall, 534x
Run:  [46/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.482723ms GPU, 0.506585ms CPU, 0.20s total GPU, 0.22s total wall, 416x 
Pass: Batch: 0.480048ms GPU, 0.52s total GPU, 0.52s total wall, 1088x
Run:  [47/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 1.363508ms GPU, 1.387826ms CPU, 0.70s total GPU, 0.73s total wall, 516x 
Pass: Batch: 1.364996ms GPU, 0.70s total GPU, 0.70s total wall, 516x
Run:  [48/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 5.566702ms GPU, 5.591016ms CPU, 1.91s total GPU, 1.93s total wall, 344x 
Pass: Batch: 5.576138ms GPU, 1.92s total GPU, 1.92s total wall, 344x
Run:  [49/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 2.681427ms GPU, 2.705565ms CPU, 1.26s total GPU, 1.28s total wall, 470x 
Pass: Batch: 2.686843ms GPU, 1.26s total GPU, 1.26s total wall, 470x
Run:  [50/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 2.659210ms GPU, 2.683592ms CPU, 0.80s total GPU, 0.82s total wall, 302x 
Pass: Batch: 2.678584ms GPU, 0.81s total GPU, 0.81s total wall, 302x
Run:  [51/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 1.481391ms GPU, 1.505535ms CPU, 0.63s total GPU, 0.65s total wall, 426x 
Pass: Batch: 1.478476ms GPU, 0.63s total GPU, 0.63s total wall, 426x
Run:  [52/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.905236ms GPU, 1.929316ms CPU, 0.81s total GPU, 0.83s total wall, 424x 
Pass: Batch: 1.914936ms GPU, 0.81s total GPU, 0.81s total wall, 424x
Run:  [53/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 2.522672ms GPU, 2.547332ms CPU, 1.24s total GPU, 1.26s total wall, 492x 
Pass: Batch: 2.524260ms GPU, 1.24s total GPU, 1.24s total wall, 492x
Run:  [54/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.474933ms GPU, 0.499074ms CPU, 0.27s total GPU, 0.30s total wall, 576x 
Pass: Batch: 0.479780ms GPU, 0.53s total GPU, 0.53s total wall, 1102x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.520277ms GPU, 0.544548ms CPU, 0.22s total GPU, 0.24s total wall, 424x 
Pass: Batch: 0.525927ms GPU, 0.52s total GPU, 0.52s total wall, 998x
Run:  [56/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.355704ms GPU, 0.379794ms CPU, 0.15s total GPU, 0.17s total wall, 422x 
Pass: Batch: 0.356051ms GPU, 0.52s total GPU, 0.52s total wall, 1451x
Run:  [57/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.565881ms GPU, 0.589996ms CPU, 0.20s total GPU, 0.21s total wall, 348x 
Pass: Batch: 0.569806ms GPU, 0.54s total GPU, 0.54s total wall, 953x
Run:  [58/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.607324ms GPU, 0.631553ms CPU, 0.20s total GPU, 0.22s total wall, 334x 
Pass: Batch: 0.616716ms GPU, 0.52s total GPU, 0.52s total wall, 846x
Run:  [59/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 2.178481ms GPU, 2.202345ms CPU, 1.10s total GPU, 1.12s total wall, 504x 
Pass: Batch: 2.165059ms GPU, 1.09s total GPU, 1.09s total wall, 504x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.597709ms GPU, 1.621979ms CPU, 0.50s total GPU, 0.51s total wall, 312x 
Pass: Batch: 1.622182ms GPU, 0.53s total GPU, 0.53s total wall, 327x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.491504ms GPU, 1.515611ms CPU, 0.49s total GPU, 0.50s total wall, 326x 
Pass: Batch: 1.489059ms GPU, 0.52s total GPU, 0.52s total wall, 352x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.972351ms GPU, 2.996693ms CPU, 1.58s total GPU, 1.61s total wall, 532x 
Pass: Batch: 2.982537ms GPU, 1.59s total GPU, 1.59s total wall, 532x
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.767008ms GPU, 1.791429ms CPU, 0.87s total GPU, 0.89s total wall, 492x 
Pass: Batch: 1.773206ms GPU, 0.87s total GPU, 0.87s total wall, 492x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.715241ms GPU, 1.739355ms CPU, 0.52s total GPU, 0.53s total wall, 302x 
Pass: Batch: 1.716883ms GPU, 0.53s total GPU, 0.53s total wall, 306x
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 3.480213ms GPU, 3.504622ms CPU, 1.48s total GPU, 1.50s total wall, 426x 
Pass: Batch: 3.481720ms GPU, 1.48s total GPU, 1.48s total wall, 426x
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.484373ms GPU, 0.508556ms CPU, 0.19s total GPU, 0.21s total wall, 394x 
Pass: Batch: 0.492989ms GPU, 0.53s total GPU, 0.53s total wall, 1073x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.002048ms GPU, 0.023219ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.000045ms GPU, 0.50s total GPU, 0.50s total wall, 11031949x
Skip: N/A
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 2.563041ms GPU, 2.587138ms CPU, 1.71s total GPU, 1.74s total wall, 668x 
Pass: Batch: 2.577796ms GPU, 1.72s total GPU, 1.72s total wall, 668x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.686588ms GPU, 1.710712ms CPU, 0.78s total GPU, 0.80s total wall, 462x 
Pass: Batch: 1.690245ms GPU, 0.78s total GPU, 0.78s total wall, 462x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 1.337981ms GPU, 1.362068ms CPU, 0.41s total GPU, 0.43s total wall, 310x 
Pass: Batch: 1.345896ms GPU, 0.52s total GPU, 0.52s total wall, 390x
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.922739ms GPU, 0.947045ms CPU, 0.38s total GPU, 0.40s total wall, 410x 
Pass: Batch: 0.926432ms GPU, 0.52s total GPU, 0.52s total wall, 566x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.640548ms GPU, 0.664697ms CPU, 0.20s total GPU, 0.22s total wall, 314x 
Pass: Batch: 0.644630ms GPU, 0.53s total GPU, 0.53s total wall, 815x
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.481810ms GPU, 0.505641ms CPU, 0.17s total GPU, 0.18s total wall, 344x 
Pass: Batch: 0.486690ms GPU, 0.53s total GPU, 0.53s total wall, 1088x
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.916589ms GPU, 0.940891ms CPU, 0.27s total GPU, 0.29s total wall, 300x 
Pass: Batch: 0.925721ms GPU, 0.53s total GPU, 0.53s total wall, 569x
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.642656ms GPU, 0.666751ms CPU, 0.30s total GPU, 0.32s total wall, 472x 
Pass: Batch: 0.644891ms GPU, 0.52s total GPU, 0.52s total wall, 814x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.505856ms GPU, 0.530506ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.485993ms GPU, 0.50s total GPU, 0.50s total wall, 1032x
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.370857ms GPU, 0.394796ms CPU, 0.13s total GPU, 0.15s total wall, 352x 
Pass: Batch: 0.378256ms GPU, 0.53s total GPU, 0.53s total wall, 1400x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.714022ms GPU, 0.738025ms CPU, 0.26s total GPU, 0.28s total wall, 370x 
Pass: Batch: 0.714752ms GPU, 0.52s total GPU, 0.52s total wall, 734x
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.458065ms GPU, 0.481948ms CPU, 0.25s total GPU, 0.27s total wall, 536x 
Pass: Batch: 0.457392ms GPU, 0.52s total GPU, 0.52s total wall, 1142x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.457770ms GPU, 0.481663ms CPU, 0.15s total GPU, 0.16s total wall, 318x 
Pass: Batch: 0.462762ms GPU, 0.53s total GPU, 0.53s total wall, 1139x
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.147576ms GPU, 0.171374ms CPU, 0.06s total GPU, 0.07s total wall, 386x 
Pass: Batch: 0.152719ms GPU, 0.53s total GPU, 0.53s total wall, 3449x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.360073ms GPU, 0.383968ms CPU, 0.15s total GPU, 0.17s total wall, 426x 
Pass: Batch: 0.354239ms GPU, 0.52s total GPU, 0.52s total wall, 1468x
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.339134ms GPU, 0.362983ms CPU, 0.22s total GPU, 0.25s total wall, 646x 
Pass: Batch: 0.342504ms GPU, 0.52s total GPU, 0.52s total wall, 1511x
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.151148ms GPU, 0.174686ms CPU, 0.05s total GPU, 0.07s total wall, 344x 
Pass: Batch: 0.156729ms GPU, 0.53s total GPU, 0.53s total wall, 3359x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 4.067090ms GPU, 4.090959ms CPU, 1.31s total GPU, 1.32s total wall, 322x 
Pass: Batch: 4.046260ms GPU, 1.30s total GPU, 1.30s total wall, 322x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 4.062545ms GPU, 4.086443ms CPU, 3.13s total GPU, 3.16s total wall, 770x 
Pass: Batch: 4.059103ms GPU, 3.13s total GPU, 3.13s total wall, 770x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 2.621013ms GPU, 2.644936ms CPU, 1.33s total GPU, 1.35s total wall, 508x 
Pass: Batch: 2.617677ms GPU, 1.33s total GPU, 1.33s total wall, 508x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.212470ms GPU, 2.236552ms CPU, 0.69s total GPU, 0.71s total wall, 314x 
Pass: Batch: 2.261540ms GPU, 0.71s total GPU, 0.71s total wall, 314x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.237854ms GPU, 2.261962ms CPU, 1.10s total GPU, 1.12s total wall, 492x 
Pass: Batch: 2.242704ms GPU, 1.10s total GPU, 1.10s total wall, 492x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.330011ms GPU, 2.354169ms CPU, 1.53s total GPU, 1.56s total wall, 658x 
Pass: Batch: 2.341210ms GPU, 1.54s total GPU, 1.54s total wall, 658x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.332020ms GPU, 2.356338ms CPU, 0.60s total GPU, 0.61s total wall, 256x 
Pass: Batch: 2.354972ms GPU, 0.60s total GPU, 0.60s total wall, 256x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.098477ms GPU, 2.122742ms CPU, 0.63s total GPU, 0.65s total wall, 302x 
Pass: Batch: 2.111356ms GPU, 0.64s total GPU, 0.64s total wall, 302x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.115739ms GPU, 2.139836ms CPU, 0.85s total GPU, 0.87s total wall, 402x 
Pass: Batch: 2.118350ms GPU, 0.85s total GPU, 0.85s total wall, 402x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.177979ms GPU, 2.202126ms CPU, 0.71s total GPU, 0.72s total wall, 324x 
Pass: Batch: 2.186919ms GPU, 0.71s total GPU, 0.71s total wall, 324x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.800852ms GPU, 1.825103ms CPU, 0.55s total GPU, 0.56s total wall, 304x 
Pass: Batch: 1.800111ms GPU, 0.55s total GPU, 0.55s total wall, 304x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.789731ms GPU, 1.813849ms CPU, 0.57s total GPU, 0.59s total wall, 320x 
Pass: Batch: 1.790554ms GPU, 0.57s total GPU, 0.57s total wall, 320x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.879855ms GPU, 2.904154ms CPU, 0.88s total GPU, 0.89s total wall, 304x 
Pass: Batch: 2.892096ms GPU, 0.88s total GPU, 0.88s total wall, 304x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.254814ms GPU, 4.278947ms CPU, 1.45s total GPU, 1.46s total wall, 340x 
Pass: Batch: 4.254606ms GPU, 1.45s total GPU, 1.45s total wall, 340x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.638859ms GPU, 3.663062ms CPU, 1.29s total GPU, 1.30s total wall, 354x 
Pass: Batch: 3.642718ms GPU, 1.29s total GPU, 1.29s total wall, 354x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 6.419985ms GPU, 6.444508ms CPU, 0.78s total GPU, 0.79s total wall, 122x 
Pass: Batch: 6.452543ms GPU, 0.79s total GPU, 0.79s total wall, 122x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.570752ms GPU, 1.594872ms CPU, 0.47s total GPU, 0.49s total wall, 302x 
Pass: Batch: 1.591806ms GPU, 0.53s total GPU, 0.53s total wall, 333x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.388929ms GPU, 1.413119ms CPU, 0.37s total GPU, 0.38s total wall, 266x 
Pass: Batch: 1.408136ms GPU, 0.53s total GPU, 0.53s total wall, 377x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.369495ms GPU, 1.393726ms CPU, 0.40s total GPU, 0.41s total wall, 292x 
Pass: Batch: 1.379897ms GPU, 0.53s total GPU, 0.53s total wall, 383x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.349023ms GPU, 1.373322ms CPU, 0.37s total GPU, 0.38s total wall, 276x 
Pass: Batch: 1.350564ms GPU, 0.52s total GPU, 0.52s total wall, 388x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.427443ms GPU, 2.451710ms CPU, 0.73s total GPU, 0.74s total wall, 300x 
Pass: Batch: 2.436093ms GPU, 0.73s total GPU, 0.73s total wall, 300x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.618480ms GPU, 2.642771ms CPU, 0.46s total GPU, 0.46s total wall, 174x 
Pass: Batch: 2.640850ms GPU, 0.53s total GPU, 0.53s total wall, 200x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.446261ms GPU, 2.470591ms CPU, 1.66s total GPU, 1.69s total wall, 680x 
Pass: Batch: 2.450390ms GPU, 1.67s total GPU, 1.67s total wall, 680x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.442370ms GPU, 2.466739ms CPU, 0.77s total GPU, 0.78s total wall, 314x 
Pass: Batch: 2.440547ms GPU, 0.77s total GPU, 0.77s total wall, 314x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.517188ms GPU, 2.541634ms CPU, 0.79s total GPU, 0.80s total wall, 314x 
Pass: Batch: 2.516265ms GPU, 0.79s total GPU, 0.79s total wall, 314x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.144447ms GPU, 4.168885ms CPU, 1.25s total GPU, 1.27s total wall, 302x 
Pass: Batch: 4.149960ms GPU, 1.25s total GPU, 1.25s total wall, 302x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.307650ms GPU, 2.332057ms CPU, 0.96s total GPU, 0.98s total wall, 418x 
Pass: Batch: 2.309936ms GPU, 0.97s total GPU, 0.97s total wall, 418x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.316798ms GPU, 2.341122ms CPU, 1.15s total GPU, 1.18s total wall, 498x 
Pass: Batch: 2.320065ms GPU, 1.16s total GPU, 1.16s total wall, 498x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.948694ms GPU, 3.972967ms CPU, 1.54s total GPU, 1.56s total wall, 390x 
Pass: Batch: 3.941636ms GPU, 1.54s total GPU, 1.54s total wall, 390x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.191388ms GPU, 5.215770ms CPU, 1.74s total GPU, 1.76s total wall, 336x 
Pass: Batch: 5.194429ms GPU, 1.75s total GPU, 1.75s total wall, 336x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.115943ms GPU, 5.140182ms CPU, 2.02s total GPU, 2.03s total wall, 394x 
Pass: Batch: 5.117466ms GPU, 2.02s total GPU, 2.02s total wall, 394x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.929844ms GPU, 5.954252ms CPU, 1.83s total GPU, 1.84s total wall, 308x 
Pass: Batch: 5.932750ms GPU, 1.83s total GPU, 1.83s total wall, 308x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.480778ms GPU, 4.504918ms CPU, 2.33s total GPU, 2.35s total wall, 520x 
Pass: Batch: 4.485209ms GPU, 2.33s total GPU, 2.33s total wall, 520x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.140992ms GPU, 5.165438ms CPU, 3.36s total GPU, 3.39s total wall, 654x 
Pass: Batch: 5.145702ms GPU, 3.37s total GPU, 3.37s total wall, 654x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.127439ms GPU, 7.151896ms CPU, 2.85s total GPU, 2.87s total wall, 400x 
Pass: Batch: 7.130693ms GPU, 2.85s total GPU, 2.85s total wall, 400x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.689097ms GPU, 1.713511ms CPU, 0.56s total GPU, 0.58s total wall, 332x 
Pass: Batch: 1.688320ms GPU, 0.56s total GPU, 0.56s total wall, 332x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.376415ms GPU, 1.400962ms CPU, 0.75s total GPU, 0.77s total wall, 542x 
Pass: Batch: 1.383084ms GPU, 0.75s total GPU, 0.75s total wall, 542x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.828500ms GPU, 3.852723ms CPU, 1.43s total GPU, 1.45s total wall, 374x 
Pass: Batch: 3.823753ms GPU, 1.43s total GPU, 1.43s total wall, 374x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.731261ms GPU, 3.755451ms CPU, 1.35s total GPU, 1.37s total wall, 362x 
Pass: Batch: 3.727476ms GPU, 1.35s total GPU, 1.35s total wall, 362x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.644746ms GPU, 2.669115ms CPU, 1.51s total GPU, 1.53s total wall, 570x 
Pass: Batch: 2.650568ms GPU, 1.51s total GPU, 1.51s total wall, 570x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 13.725095ms GPU, 13.749725ms CPU, 6.75s total GPU, 6.78s total wall, 492x 
Pass: Batch: 13.719494ms GPU, 6.75s total GPU, 6.75s total wall, 492x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.364874ms GPU, 4.389570ms CPU, 2.13s total GPU, 2.15s total wall, 488x 
Pass: Batch: 4.371183ms GPU, 2.13s total GPU, 2.13s total wall, 488x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.676240ms GPU, 5.700631ms CPU, 2.12s total GPU, 2.14s total wall, 374x 
Pass: Batch: 5.682485ms GPU, 2.13s total GPU, 2.13s total wall, 374x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.814783ms GPU, 5.839179ms CPU, 4.11s total GPU, 4.14s total wall, 706x 
Pass: Batch: 5.817837ms GPU, 4.11s total GPU, 4.11s total wall, 706x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.793188ms GPU, 6.817977ms CPU, 3.70s total GPU, 3.72s total wall, 544x 
Pass: Batch: 6.798197ms GPU, 3.70s total GPU, 3.70s total wall, 544x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.958980ms GPU, 2.983433ms CPU, 1.49s total GPU, 1.51s total wall, 504x 
Pass: Batch: 2.965407ms GPU, 1.49s total GPU, 1.49s total wall, 504x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.137378ms GPU, 3.161895ms CPU, 1.05s total GPU, 1.07s total wall, 336x 
Pass: Batch: 3.136905ms GPU, 1.05s total GPU, 1.05s total wall, 336x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.737274ms GPU, 5.761836ms CPU, 3.26s total GPU, 3.28s total wall, 568x 
Pass: Batch: 5.741397ms GPU, 3.26s total GPU, 3.26s total wall, 568x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.465300ms GPU, 7.490212ms CPU, 4.61s total GPU, 4.64s total wall, 618x 
Pass: Batch: 7.472560ms GPU, 4.62s total GPU, 4.62s total wall, 618x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.460699ms GPU, 6.485469ms CPU, 3.72s total GPU, 3.75s total wall, 576x 
Pass: Batch: 6.465582ms GPU, 3.72s total GPU, 3.72s total wall, 576x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 17.317319ms GPU, 17.342533ms CPU, 14.96s total GPU, 15.00s total wall, 864x 
Pass: Batch: 17.325160ms GPU, 14.97s total GPU, 14.97s total wall, 864x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.966100ms GPU, 11.990901ms CPU, 8.42s total GPU, 8.46s total wall, 704x 
Pass: Batch: 11.975560ms GPU, 8.43s total GPU, 8.43s total wall, 704x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 14.905175ms GPU, 14.930053ms CPU, 10.40s total GPU, 10.44s total wall, 698x 
Pass: Batch: 14.908357ms GPU, 10.41s total GPU, 10.41s total wall, 698x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 15.656118ms GPU, 15.680886ms CPU, 7.30s total GPU, 7.32s total wall, 466x 
Pass: Batch: 15.648087ms GPU, 7.29s total GPU, 7.29s total wall, 466x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.929946ms GPU, 4.954392ms CPU, 2.27s total GPU, 2.29s total wall, 460x 
Pass: Batch: 4.934687ms GPU, 2.27s total GPU, 2.27s total wall, 460x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.497065ms GPU, 5.521759ms CPU, 2.03s total GPU, 2.05s total wall, 370x 
Pass: Batch: 5.497098ms GPU, 2.03s total GPU, 2.03s total wall, 370x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.406420ms GPU, 11.431524ms CPU, 7.62s total GPU, 7.65s total wall, 668x 
Pass: Batch: 11.411703ms GPU, 7.62s total GPU, 7.62s total wall, 668x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.801217ms GPU, 7.825813ms CPU, 3.96s total GPU, 3.99s total wall, 508x 
Pass: Batch: 7.807569ms GPU, 3.97s total GPU, 3.97s total wall, 508x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.080551ms GPU, 11.105584ms CPU, 7.91s total GPU, 7.94s total wall, 714x 
Pass: Batch: 11.082576ms GPU, 7.91s total GPU, 7.91s total wall, 714x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 12.041996ms GPU, 12.066712ms CPU, 8.69s total GPU, 8.73s total wall, 722x 
Pass: Batch: 12.050081ms GPU, 8.70s total GPU, 8.70s total wall, 722x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.962140ms GPU, 6.986515ms CPU, 2.73s total GPU, 2.75s total wall, 392x 
Pass: Batch: 6.952801ms GPU, 2.73s total GPU, 2.73s total wall, 392x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.975041ms GPU, 6.999559ms CPU, 2.97s total GPU, 2.99s total wall, 426x 
Pass: Batch: 6.974199ms GPU, 2.97s total GPU, 2.97s total wall, 426x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.318312ms GPU, 7.342734ms CPU, 2.74s total GPU, 2.75s total wall, 374x 
Pass: Batch: 7.316765ms GPU, 2.74s total GPU, 2.74s total wall, 374x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 13.867482ms GPU, 13.892155ms CPU, 6.32s total GPU, 6.34s total wall, 456x 
Pass: Batch: 13.868189ms GPU, 6.32s total GPU, 6.32s total wall, 456x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.981224ms GPU, 3.005569ms CPU, 1.79s total GPU, 1.82s total wall, 602x 
Pass: Batch: 2.991602ms GPU, 1.80s total GPU, 1.80s total wall, 602x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.238702ms GPU, 3.263043ms CPU, 1.77s total GPU, 1.79s total wall, 546x 
Pass: Batch: 3.245984ms GPU, 1.77s total GPU, 1.77s total wall, 546x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.823743ms GPU, 7.848222ms CPU, 3.05s total GPU, 3.07s total wall, 390x 
Pass: Batch: 7.812676ms GPU, 3.05s total GPU, 3.05s total wall, 390x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.880201ms GPU, 11.905067ms CPU, 8.46s total GPU, 8.49s total wall, 712x 
Pass: Batch: 11.895171ms GPU, 8.47s total GPU, 8.47s total wall, 712x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.747350ms GPU, 11.772287ms CPU, 8.20s total GPU, 8.23s total wall, 698x 
Pass: Batch: 11.761482ms GPU, 8.21s total GPU, 8.21s total wall, 698x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 26.610334ms GPU, 26.635504ms CPU, 14.98s total GPU, 15.01s total wall, 563x 
Pass: Batch: 26.601681ms GPU, 14.98s total GPU, 14.98s total wall, 563x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.447093ms GPU, 14.471950ms CPU, 9.28s total GPU, 9.30s total wall, 642x 
Pass: Batch: 14.455442ms GPU, 9.28s total GPU, 9.28s total wall, 642x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 17.348634ms GPU, 17.373480ms CPU, 13.05s total GPU, 13.08s total wall, 752x 
Pass: Batch: 17.358030ms GPU, 13.05s total GPU, 13.05s total wall, 752x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 17.853631ms GPU, 17.878429ms CPU, 9.57s total GPU, 9.59s total wall, 536x 
Pass: Batch: 17.850362ms GPU, 9.57s total GPU, 9.57s total wall, 536x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.976567ms GPU, 5.001226ms CPU, 3.23s total GPU, 3.27s total wall, 650x 
Pass: Batch: 4.985243ms GPU, 3.24s total GPU, 3.24s total wall, 650x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.604318ms GPU, 5.628826ms CPU, 2.01s total GPU, 2.02s total wall, 358x 
Pass: Batch: 5.609283ms GPU, 2.01s total GPU, 2.01s total wall, 358x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.945211ms GPU, 16.970023ms CPU, 9.05s total GPU, 9.07s total wall, 534x 
Pass: Batch: 16.940314ms GPU, 9.05s total GPU, 9.05s total wall, 534x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.009911ms GPU, 10.034404ms CPU, 4.58s total GPU, 4.61s total wall, 458x 
Pass: Batch: 10.008243ms GPU, 4.58s total GPU, 4.58s total wall, 458x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.312115ms GPU, 11.337087ms CPU, 7.01s total GPU, 7.04s total wall, 620x 
Pass: Batch: 11.319778ms GPU, 7.02s total GPU, 7.02s total wall, 620x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 61.866810ms GPU, 61.892948ms CPU, 15.03s total GPU, 15.05s total wall, 243x 
Pass: Batch: 61.880938ms GPU, 15.04s total GPU, 15.04s total wall, 243x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.255716ms GPU, 4.280297ms CPU, 2.97s total GPU, 3.00s total wall, 698x 
Pass: Batch: 4.272865ms GPU, 2.98s total GPU, 2.98s total wall, 698x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.581142ms GPU, 5.605382ms CPU, 2.08s total GPU, 2.09s total wall, 372x 
Pass: Batch: 5.571003ms GPU, 2.07s total GPU, 2.07s total wall, 372x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.839271ms GPU, 5.863651ms CPU, 2.62s total GPU, 2.64s total wall, 448x 
Pass: Batch: 5.837842ms GPU, 2.62s total GPU, 2.62s total wall, 448x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.240504ms GPU, 9.264952ms CPU, 4.45s total GPU, 4.48s total wall, 482x 
Pass: Batch: 9.237436ms GPU, 4.45s total GPU, 4.45s total wall, 482x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.924887ms GPU, 2.949168ms CPU, 1.67s total GPU, 1.69s total wall, 570x 
Pass: Batch: 2.936011ms GPU, 1.67s total GPU, 1.67s total wall, 570x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.109143ms GPU, 3.133546ms CPU, 1.39s total GPU, 1.41s total wall, 448x 
Pass: Batch: 3.114235ms GPU, 1.40s total GPU, 1.40s total wall, 448x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.712915ms GPU, 5.737389ms CPU, 3.35s total GPU, 3.37s total wall, 586x 
Pass: Batch: 5.718472ms GPU, 3.35s total GPU, 3.35s total wall, 586x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.408562ms GPU, 7.433303ms CPU, 4.85s total GPU, 4.88s total wall, 654x 
Pass: Batch: 7.416048ms GPU, 4.85s total GPU, 4.85s total wall, 654x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.671765ms GPU, 6.696370ms CPU, 3.27s total GPU, 3.29s total wall, 490x 
Pass: Batch: 6.677983ms GPU, 3.27s total GPU, 3.27s total wall, 490x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 17.519686ms GPU, 17.544852ms CPU, 14.96s total GPU, 15.00s total wall, 854x 
Pass: Batch: 17.552650ms GPU, 14.99s total GPU, 14.99s total wall, 854x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.934173ms GPU, 11.958964ms CPU, 8.38s total GPU, 8.41s total wall, 702x 
Pass: Batch: 11.940963ms GPU, 8.38s total GPU, 8.38s total wall, 702x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 14.876850ms GPU, 14.901685ms CPU, 10.53s total GPU, 10.57s total wall, 708x 
Pass: Batch: 14.880701ms GPU, 10.54s total GPU, 10.54s total wall, 708x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 15.643256ms GPU, 15.668107ms CPU, 9.29s total GPU, 9.32s total wall, 594x 
Pass: Batch: 15.639445ms GPU, 9.29s total GPU, 9.29s total wall, 594x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.899831ms GPU, 4.924219ms CPU, 2.17s total GPU, 2.19s total wall, 442x 
Pass: Batch: 4.905159ms GPU, 2.17s total GPU, 2.17s total wall, 442x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.489767ms GPU, 5.514206ms CPU, 3.16s total GPU, 3.19s total wall, 576x 
Pass: Batch: 5.491083ms GPU, 3.16s total GPU, 3.16s total wall, 576x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.392324ms GPU, 11.417344ms CPU, 7.68s total GPU, 7.71s total wall, 674x 
Pass: Batch: 11.402802ms GPU, 7.69s total GPU, 7.69s total wall, 674x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.825221ms GPU, 7.849746ms CPU, 4.44s total GPU, 4.47s total wall, 568x 
Pass: Batch: 7.833315ms GPU, 4.45s total GPU, 4.45s total wall, 568x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.055134ms GPU, 11.080161ms CPU, 5.97s total GPU, 5.99s total wall, 540x 
Pass: Batch: 11.057869ms GPU, 5.97s total GPU, 5.97s total wall, 540x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 16.353487ms GPU, 16.378277ms CPU, 7.03s total GPU, 7.05s total wall, 430x 
Pass: Batch: 16.345517ms GPU, 7.03s total GPU, 7.03s total wall, 430x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.951851ms GPU, 6.976239ms CPU, 2.77s total GPU, 2.78s total wall, 398x 
Pass: Batch: 6.949981ms GPU, 2.77s total GPU, 2.77s total wall, 398x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.045824ms GPU, 7.070300ms CPU, 3.42s total GPU, 3.45s total wall, 486x 
Pass: Batch: 7.042964ms GPU, 3.42s total GPU, 3.42s total wall, 486x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.355389ms GPU, 7.379745ms CPU, 2.63s total GPU, 2.65s total wall, 358x 
Pass: Batch: 7.353630ms GPU, 2.63s total GPU, 2.63s total wall, 358x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 13.794740ms GPU, 13.819467ms CPU, 7.34s total GPU, 7.36s total wall, 532x 
Pass: Batch: 13.791471ms GPU, 7.34s total GPU, 7.34s total wall, 532x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.977064ms GPU, 3.001447ms CPU, 2.18s total GPU, 2.21s total wall, 732x 
Pass: Batch: 2.985735ms GPU, 2.19s total GPU, 2.19s total wall, 732x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.230675ms GPU, 3.255150ms CPU, 1.85s total GPU, 1.88s total wall, 574x 
Pass: Batch: 3.237055ms GPU, 1.86s total GPU, 1.86s total wall, 574x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.834441ms GPU, 7.858887ms CPU, 3.24s total GPU, 3.26s total wall, 414x 
Pass: Batch: 7.824399ms GPU, 3.24s total GPU, 3.24s total wall, 414x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.850007ms GPU, 11.874819ms CPU, 8.39s total GPU, 8.42s total wall, 708x 
Pass: Batch: 11.852048ms GPU, 8.39s total GPU, 8.39s total wall, 708x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.692120ms GPU, 11.716996ms CPU, 7.60s total GPU, 7.63s total wall, 650x 
Pass: Batch: 11.693057ms GPU, 7.60s total GPU, 7.60s total wall, 650x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 26.687844ms GPU, 26.712921ms CPU, 15.00s total GPU, 15.02s total wall, 562x 
Pass: Batch: 26.699524ms GPU, 15.01s total GPU, 15.01s total wall, 562x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.458043ms GPU, 14.482786ms CPU, 7.52s total GPU, 7.54s total wall, 520x 
Pass: Batch: 14.462685ms GPU, 7.52s total GPU, 7.52s total wall, 520x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 23.038369ms GPU, 23.063380ms CPU, 12.67s total GPU, 12.70s total wall, 550x 
Pass: Batch: 23.031075ms GPU, 12.67s total GPU, 12.67s total wall, 550x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 17.935846ms GPU, 17.960588ms CPU, 10.01s total GPU, 10.03s total wall, 558x 
Pass: Batch: 17.932513ms GPU, 10.01s total GPU, 10.01s total wall, 558x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.937968ms GPU, 4.962511ms CPU, 2.34s total GPU, 2.36s total wall, 474x 
Pass: Batch: 4.947080ms GPU, 2.34s total GPU, 2.34s total wall, 474x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.560053ms GPU, 5.584506ms CPU, 2.77s total GPU, 2.79s total wall, 498x 
Pass: Batch: 5.597087ms GPU, 2.79s total GPU, 2.79s total wall, 498x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 16.966036ms GPU, 16.990630ms CPU, 8.69s total GPU, 8.71s total wall, 512x 
Pass: Batch: 16.957862ms GPU, 8.68s total GPU, 8.68s total wall, 512x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.999062ms GPU, 10.023557ms CPU, 4.40s total GPU, 4.42s total wall, 440x 
Pass: Batch: 9.997058ms GPU, 4.40s total GPU, 4.40s total wall, 440x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.255366ms GPU, 11.280085ms CPU, 7.63s total GPU, 7.66s total wall, 678x 
Pass: Batch: 11.302062ms GPU, 7.66s total GPU, 7.66s total wall, 678x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 62.388122ms GPU, 62.414248ms CPU, 15.04s total GPU, 15.05s total wall, 241x 
Pass: Batch: 62.373728ms GPU, 15.03s total GPU, 15.03s total wall, 241x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.149314ms GPU, 8.173650ms CPU, 2.98s total GPU, 3.00s total wall, 366x 
Pass: Batch: 8.147548ms GPU, 2.98s total GPU, 2.98s total wall, 366x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.691605ms GPU, 8.715691ms CPU, 2.64s total GPU, 2.66s total wall, 304x 
Pass: Batch: 8.689522ms GPU, 2.64s total GPU, 2.64s total wall, 304x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.691553ms GPU, 8.715878ms CPU, 3.13s total GPU, 3.15s total wall, 360x 
Pass: Batch: 8.689556ms GPU, 3.13s total GPU, 3.13s total wall, 360x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.082011ms GPU, 14.106377ms CPU, 4.31s total GPU, 4.32s total wall, 306x 
Pass: Batch: 14.079953ms GPU, 4.31s total GPU, 4.31s total wall, 306x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.311439ms GPU, 4.335390ms CPU, 2.22s total GPU, 2.24s total wall, 514x 
Pass: Batch: 4.309183ms GPU, 2.21s total GPU, 2.21s total wall, 514x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.578341ms GPU, 4.602262ms CPU, 1.79s total GPU, 1.80s total wall, 390x 
Pass: Batch: 4.576099ms GPU, 1.78s total GPU, 1.78s total wall, 390x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.310810ms GPU, 5.334844ms CPU, 2.66s total GPU, 2.68s total wall, 500x 
Pass: Batch: 5.308731ms GPU, 2.65s total GPU, 2.65s total wall, 500x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.942013ms GPU, 4.966223ms CPU, 1.74s total GPU, 1.76s total wall, 352x 
Pass: Batch: 4.939959ms GPU, 1.74s total GPU, 1.74s total wall, 352x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.930811ms GPU, 4.954890ms CPU, 2.18s total GPU, 2.20s total wall, 442x 
Pass: Batch: 4.928813ms GPU, 2.18s total GPU, 2.18s total wall, 442x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.941421ms GPU, 6.965491ms CPU, 2.10s total GPU, 2.11s total wall, 302x 
Pass: Batch: 6.939370ms GPU, 2.10s total GPU, 2.10s total wall, 302x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.691191ms GPU, 6.715395ms CPU, 1.79s total GPU, 1.81s total wall, 268x 
Pass: Batch: 6.689146ms GPU, 1.79s total GPU, 1.79s total wall, 268x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.046286ms GPU, 10.070435ms CPU, 4.56s total GPU, 4.58s total wall, 454x 
Pass: Batch: 10.044209ms GPU, 4.56s total GPU, 4.56s total wall, 454x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 22.654582ms GPU, 22.679177ms CPU, 6.84s total GPU, 6.86s total wall, 302x 
Pass: Batch: 22.652613ms GPU, 6.84s total GPU, 6.84s total wall, 302x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.127420ms GPU, 4.151440ms CPU, 1.53s total GPU, 1.54s total wall, 370x 
Pass: Batch: 4.125414ms GPU, 1.53s total GPU, 1.53s total wall, 370x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.987456ms GPU, 4.012386ms CPU, 0.04s total GPU, 0.04s total wall, 10x 
Pass: Batch: 3.985564ms GPU, 0.52s total GPU, 0.52s total wall, 131x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.656220ms GPU, 2.680201ms CPU, 0.91s total GPU, 0.93s total wall, 344x 
Pass: Batch: 2.654113ms GPU, 0.91s total GPU, 0.91s total wall, 344x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.830642ms GPU, 5.854661ms CPU, 3.00s total GPU, 3.02s total wall, 514x 
Pass: Batch: 5.828572ms GPU, 3.00s total GPU, 3.00s total wall, 514x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.025734ms GPU, 10.050096ms CPU, 3.17s total GPU, 3.18s total wall, 316x 
Pass: Batch: 10.023696ms GPU, 3.17s total GPU, 3.17s total wall, 316x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.565435ms GPU, 16.589825ms CPU, 5.27s total GPU, 5.28s total wall, 318x 
Pass: Batch: 16.563362ms GPU, 5.27s total GPU, 5.27s total wall, 318x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 8.442174ms GPU, 8.466626ms CPU, 2.85s total GPU, 2.87s total wall, 338x 
Pass: Batch: 8.440496ms GPU, 2.85s total GPU, 2.85s total wall, 338x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.984345ms GPU, 9.008853ms CPU, 3.47s total GPU, 3.49s total wall, 386x 
Pass: Batch: 8.983215ms GPU, 3.47s total GPU, 3.47s total wall, 386x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.984300ms GPU, 9.008656ms CPU, 3.32s total GPU, 3.34s total wall, 370x 
Pass: Batch: 8.983176ms GPU, 3.32s total GPU, 3.32s total wall, 370x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 14.404817ms GPU, 14.429430ms CPU, 5.50s total GPU, 5.52s total wall, 382x 
Pass: Batch: 14.403863ms GPU, 5.50s total GPU, 5.50s total wall, 382x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 4.591391ms GPU, 4.615551ms CPU, 1.54s total GPU, 1.56s total wall, 336x 
Pass: Batch: 4.589995ms GPU, 1.54s total GPU, 1.54s total wall, 336x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 4.857880ms GPU, 4.882039ms CPU, 2.04s total GPU, 2.06s total wall, 420x 
Pass: Batch: 4.856500ms GPU, 2.04s total GPU, 2.04s total wall, 420x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.143052ms GPU, 6.167240ms CPU, 2.48s total GPU, 2.50s total wall, 404x 
Pass: Batch: 6.141625ms GPU, 2.48s total GPU, 2.48s total wall, 404x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 5.282054ms GPU, 5.306246ms CPU, 1.92s total GPU, 1.94s total wall, 364x 
Pass: Batch: 5.280976ms GPU, 1.92s total GPU, 1.92s total wall, 364x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 5.283417ms GPU, 5.307648ms CPU, 2.32s total GPU, 2.34s total wall, 440x 
Pass: Batch: 5.282204ms GPU, 2.32s total GPU, 2.32s total wall, 440x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 9.093781ms GPU, 9.118229ms CPU, 2.87s total GPU, 2.89s total wall, 316x 
Pass: Batch: 9.092209ms GPU, 2.87s total GPU, 2.87s total wall, 316x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 7.986213ms GPU, 8.010524ms CPU, 2.41s total GPU, 2.43s total wall, 302x 
Pass: Batch: 7.984820ms GPU, 2.41s total GPU, 2.41s total wall, 302x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 10.340368ms GPU, 10.364942ms CPU, 3.25s total GPU, 3.26s total wall, 314x 
Pass: Batch: 10.338956ms GPU, 3.25s total GPU, 3.25s total wall, 314x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 22.946497ms GPU, 22.971428ms CPU, 8.49s total GPU, 8.51s total wall, 370x 
Pass: Batch: 22.945494ms GPU, 8.49s total GPU, 8.49s total wall, 370x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 4.421435ms GPU, 4.445523ms CPU, 1.68s total GPU, 1.70s total wall, 380x 
Pass: Batch: 4.419848ms GPU, 1.68s total GPU, 1.68s total wall, 380x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 4.271805ms GPU, 4.295980ms CPU, 1.53s total GPU, 1.55s total wall, 358x 
Pass: Batch: 4.270309ms GPU, 1.53s total GPU, 1.53s total wall, 358x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.752115ms GPU, 10.776506ms CPU, 4.30s total GPU, 4.32s total wall, 400x 
Pass: Batch: 10.750909ms GPU, 4.30s total GPU, 4.30s total wall, 400x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.115895ms GPU, 6.140194ms CPU, 3.51s total GPU, 3.54s total wall, 574x 
Pass: Batch: 6.114473ms GPU, 3.51s total GPU, 3.51s total wall, 574x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.330145ms GPU, 10.354577ms CPU, 3.97s total GPU, 3.98s total wall, 384x 
Pass: Batch: 10.328730ms GPU, 3.97s total GPU, 3.97s total wall, 384x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 16.856675ms GPU, 16.881387ms CPU, 5.19s total GPU, 5.21s total wall, 308x 
Pass: Batch: 16.855273ms GPU, 5.19s total GPU, 5.19s total wall, 308x
```

# Benchmark Results

## bench_add

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 528482304 |    134x |   2.637 ms | 0.08% |   2.613 ms | 0.07% | 202.277G |    200x |   2.610 ms | rel 4.54e-15 |
|  CCCL_fp64emu_unp_mid | 528482304 |    318x |   1.904 ms | 0.04% |   1.880 ms | 0.03% | 281.132G |    318x |   1.877 ms | rel 4.54e-15 |
|     CCCL_fp64emu_high | 528482304 |    442x |   4.029 ms | 0.49% |   4.005 ms | 0.49% | 131.946G |    442x |   4.016 ms |        0 ULP |
|      CCCL_fp64emu_mid | 528482304 |    738x |   2.420 ms | 0.41% |   2.396 ms | 0.42% | 220.560G |    738x |   2.399 ms | rel 4.11e-15 |
|             BFP64_58b | 528482304 |    314x | 146.232 us | 0.48% | 122.606 us | 0.37% |   4.310T |  12333x | 119.289 us |       finite |
|  uFP64_Exact_DualPipe | 396361728 |    368x | 855.371 us | 1.29% | 831.149 us | 1.33% | 476.884G |    626x | 832.579 us |       finite |
|          Mesa_float64 | 528482304 |    396x |   4.151 ms | 0.86% |   4.127 ms | 0.87% | 128.056G |    396x |   4.113 ms |        0 ULP |
|             SoftFloat | 528482304 |    332x |   3.453 ms | 0.23% |   3.429 ms | 0.23% | 154.130G |    332x |   3.429 ms |        0 ULP |
|    uFP64_Exact_Native | 528482304 |    454x |   1.663 ms | 0.79% |   1.639 ms | 0.79% | 322.475G |    454x |   1.646 ms |        0 ULP |
|           uFP64_Exact | 528482304 |    326x |   1.643 ms | 0.52% |   1.619 ms | 0.53% | 326.420G |    326x |   1.632 ms |        0 ULP |
|        uFP64_DualPipe | 528482304 |    322x | 948.157 us | 1.08% | 924.065 us | 1.10% | 571.910G |    568x | 919.152 us |       finite |
|             uFP64_61b | 528482304 |    626x |   1.247 ms | 0.68% |   1.223 ms | 0.69% | 432.259G |    626x |   1.226 ms | rel 4.54e-15 |
|              TF72_72b | 528482304 |    300x |   1.490 ms | 1.26% |   1.465 ms | 1.28% | 360.621G |    353x |   1.497 ms | rel 4.54e-15 |
|      CCCL_fp32mp2_mid | 528482304 |    560x | 399.874 us | 1.92% | 375.905 us | 2.03% |   1.406T |   1404x | 374.984 us | rel 8.22e-15 |
|              DF64_48b | 528482304 |    562x | 715.005 us | 1.70% | 690.910 us | 1.76% | 764.907G |    764x | 686.579 us | rel 2.57e-14 |
|           Native_FP64 | 528482304 |    456x |   2.202 ms | 1.02% |   2.178 ms | 1.02% | 242.630G |    456x |   2.165 ms |        0 ULP |

## bench_mul

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 528482304 |    434x |   1.430 ms | 0.80% |   1.406 ms | 0.81% | 375.967G |    434x |   1.422 ms | rel 1.33e-15 |
|  CCCL_fp64emu_unp_mid | 528482304 |     10x | 731.062 us | 0.12% | 706.560 us | 0.00% | 747.965G |    739x | 707.067 us | rel 1.78e-15 |
|     CCCL_fp64emu_high | 528482304 |    504x |   3.210 ms | 0.63% |   3.186 ms | 0.63% | 165.885G |    504x |   3.190 ms |        0 ULP |
|      CCCL_fp64emu_mid | 528482304 |    322x |   1.322 ms | 0.70% |   1.297 ms | 0.71% | 407.383G |    402x |   1.294 ms | rel 3.09e-14 |
|        BFP64_DualPipe | 792723456 |    340x | 628.798 us | 1.01% | 604.904 us | 1.02% |   1.310T |    860x | 595.807 us |       finite |
|             BFP64_58b | 528482304 |    348x | 519.043 us | 1.19% | 495.028 us | 1.24% |   1.068T |   1046x | 507.531 us |       finite |
|  uFP64_Exact_DualPipe | 396361728 |    332x | 739.708 us | 0.49% | 715.579 us | 0.50% | 553.904G |    730x | 721.090 us |       finite |
|          Mesa_float64 | 528482304 |    424x |   3.596 ms | 0.47% |   3.572 ms | 0.47% | 147.961G |    424x |   3.571 ms |        0 ULP |
|             SoftFloat | 528482304 |    302x |   3.047 ms | 0.42% |   3.022 ms | 0.43% | 174.864G |    302x |   3.029 ms |        0 ULP |
|    uFP64_Exact_Native | 528482304 |    704x |   1.443 ms | 0.58% |   1.419 ms | 0.59% | 372.538G |    704x |   1.421 ms |        0 ULP |
|           uFP64_Exact | 528482304 |    314x |   1.416 ms | 0.36% |   1.392 ms | 0.37% | 379.768G |    376x |   1.401 ms |        0 ULP |
|        uFP64_DualPipe | 528482304 |    312x | 602.896 us | 0.72% | 578.895 us | 0.72% | 912.916G |    903x | 580.041 us |       finite |
|             uFP64_61b | 528482304 |     10x | 720.890 us | 0.09% | 696.320 us | 0.00% | 758.965G |    750x | 697.143 us | rel 2.22e-15 |
|         TF64_DualPipe | 346816512 |    338x | 478.310 us | 0.69% | 454.274 us | 0.72% | 763.451G |   1144x | 463.867 us |       finite |
|         TF64_Anchored | 528482304 |    460x | 883.138 us | 0.54% | 858.769 us | 0.55% | 615.395G |    611x | 855.134 us | rel 1.33e-15 |
|              TF72_72b | 528482304 |    600x |   1.731 ms | 1.34% |   1.707 ms | 1.36% | 309.585G |    600x |   1.711 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid | 528482304 |    412x | 293.148 us | 1.81% | 269.066 us | 1.91% |   1.964T |   1946x | 270.643 us | rel 1.18e-13 |
|              DF64_48b | 528482304 |    420x | 292.789 us | 1.50% | 268.951 us | 1.53% |   1.965T |   1954x | 267.750 us | rel 1.16e-13 |
|           Native_FP64 | 528482304 |    460x |   2.201 ms | 0.79% |   2.177 ms | 0.80% | 242.791G |    460x |   2.166 ms |        0 ULP |

## bench_fma

### [0] NVIDIA A40

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high_fma |  528482304 |    502x |   5.236 ms | 0.91% |   5.212 ms | 0.91% | 101.398G |    502x |   5.246 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma |  528482304 |    446x |   5.275 ms | 0.44% |   5.251 ms | 0.44% | 100.645G |    446x |   5.253 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_mad |  528482304 |    300x |   2.686 ms | 0.19% |   2.662 ms | 0.19% | 198.549G |    300x |   2.667 ms | rel 8.68e-16 |
|     CCCL_fp64emu_high_fma |  528482304 |    546x |   7.459 ms | 0.48% |   7.434 ms | 0.48% |  71.086G |    546x |   7.435 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad |  528482304 |    112x |   4.758 ms | 0.23% |   4.733 ms | 0.23% | 111.655G |    112x |   4.734 ms | rel 6.51e-16 |
|     TriPipe_TC_BFP_Native | 1321205760 |    306x | 853.909 us | 0.22% | 830.096 us | 0.19% |   1.592T |    630x | 827.278 us |       finite |
|           Ozaki2_DualPipe | 1085865984 |    128x | 153.741 us | 0.72% | 130.040 us | 0.21% |   8.350T |  11769x | 127.046 us |       finite |
|             Ozaki2_CRT_S8 | 2113929216 |    358x | 258.907 us | 0.34% | 235.249 us | 0.20% |   8.986T |   2196x | 232.761 us |       finite |
|            TC_FP64_MMA_S8 |  528482304 |    268x | 256.429 us | 0.25% | 232.892 us | 0.22% |   2.269T |   2215x | 230.161 us |       finite |
|            BFP64_DualPipe | 1189085184 |    326x | 998.008 us | 0.72% | 973.834 us | 0.73% |   1.221T |    534x | 982.164 us |       finite |
|        BFP64_SplitAcc_58b |  528482304 |    416x | 506.585 us | 1.19% | 482.723 us | 1.22% |   1.095T |   1088x | 480.048 us |       finite |
|      uFP64_Exact_DualPipe |  528482304 |    516x |   1.388 ms | 0.89% |   1.364 ms | 0.91% | 387.590G |    516x |   1.365 ms |       finite |
|                 SoftFloat |  528482304 |    344x |   5.591 ms | 0.50% |   5.567 ms | 0.50% |  94.936G |    344x |   5.576 ms |        0 ULP |
|        uFP64_Exact_Native |  528482304 |    470x |   2.706 ms | 0.50% |   2.681 ms | 0.51% | 197.090G |    470x |   2.687 ms |        0 ULP |
|               uFP64_Exact |  528482304 |    302x |   2.684 ms | 0.53% |   2.659 ms | 0.53% | 198.737G |    302x |   2.679 ms |        0 ULP |
|            uFP64_DualPipe |  660602880 |    426x |   1.506 ms | 0.53% |   1.481 ms | 0.54% | 445.934G |    426x |   1.478 ms |       finite |
|                 uFP64_61b |  528482304 |    424x |   1.929 ms | 0.48% |   1.905 ms | 0.48% | 277.384G |    424x |   1.915 ms | rel 1.08e-15 |
|          TF72_Kouya26_72b |  528482304 |    492x |   2.547 ms | 1.02% |   2.523 ms | 1.03% | 209.493G |    492x |   2.524 ms | rel 8.68e-16 |
|          CCCL_fp32mp2_low |  528482304 |    576x | 499.074 us | 0.92% | 474.933 us | 0.93% |   1.113T |   1102x | 479.780 us | rel 4.06e-13 |
|          CCCL_fp32mp2_mid |  528482304 |    424x | 544.548 us | 0.66% | 520.277 us | 0.67% |   1.016T |    998x | 525.927 us | rel 6.01e-14 |
|             DF64_Lazy_48b |  528482304 |    422x | 379.794 us | 0.98% | 355.704 us | 1.00% |   1.486T |   1451x | 356.051 us | rel 1.15e-04 |
|              DF64_Opt_48b |  528482304 |    348x | 589.996 us | 0.34% | 565.881 us | 0.35% | 933.911G |    953x | 569.806 us | rel 8.89e-14 |
|          DF64_Kouya26_48b |  528482304 |    334x | 631.553 us | 1.53% | 607.324 us | 1.59% | 870.182G |    846x | 616.716 us | rel 6.59e-14 |
|               Native_FP64 |  528482304 |    504x |   2.202 ms | 1.20% |   2.178 ms | 1.21% | 242.592G |    504x |   2.165 ms |        0 ULP |

## bench_div_sqrt

### [0] NVIDIA A40

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div | CCCL_fp64emu_unp_mid | 132120576 |    312x |   1.622 ms | 0.83% |   1.598 ms | 0.84% |  82.694G |    327x |   1.622 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 132120576 |    326x |   1.516 ms | 0.37% |   1.492 ms | 0.36% |  88.582G |    352x |   1.489 ms |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 132120576 |    532x |   2.997 ms | 0.66% |   2.972 ms | 0.67% |  44.450G |    532x |   2.983 ms | rel 1.76e-16 |
|   div |    CCCL_fp64emu_high | 132120576 |    492x |   1.791 ms | 0.64% |   1.767 ms | 0.65% |  74.771G |    492x |   1.773 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 132120576 |    302x |   1.739 ms | 0.42% |   1.715 ms | 0.42% |  77.027G |    306x |   1.717 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 132120576 |    426x |   3.505 ms | 0.53% |   3.480 ms | 0.53% |  37.963G |    426x |   3.482 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe |  78446592 |    394x | 508.556 us | 0.89% | 484.373 us | 0.91% | 161.955G |   1073x | 492.989 us |       finite |
|  sqrt |         Mesa_float64 | 132120576 |    668x |   2.587 ms | 1.07% |   2.563 ms | 1.08% |  51.548G |    668x |   2.578 ms |        0 ULP |
|   div |            SoftFloat | 132120576 |    462x |   1.711 ms | 0.47% |   1.687 ms | 0.47% |  78.336G |    462x |   1.690 ms |        0 ULP |
|  sqrt |            SoftFloat | 132120576 |    310x |   1.362 ms | 0.19% |   1.338 ms | 0.18% |  98.746G |    390x |   1.346 ms |        0 ULP |
|   div |   uFP64_Exact_Native | 132120576 |    410x | 947.045 us | 0.35% | 922.739 us | 0.35% | 143.183G |    566x | 926.432 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 132120576 |    314x | 664.697 us | 0.23% | 640.548 us | 0.22% | 206.262G |    815x | 644.630 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 132120576 |    344x | 505.642 us | 1.06% | 481.810 us | 1.07% | 274.217G |   1088x | 486.690 us |        0 ULP |
|   div |          uFP64_Exact | 132120576 |    300x | 940.891 us | 0.87% | 916.589 us | 0.89% | 144.144G |    569x | 925.721 us |        0 ULP |
|  sqrt |          uFP64_Exact | 132120576 |    472x | 666.751 us | 0.58% | 642.656 us | 0.58% | 205.585G |    814x | 644.891 us |        0 ULP |
| rsqrt |          uFP64_Exact | 132120576 |     10x | 530.506 us | 0.20% | 505.856 us | 0.00% | 261.182G |   1032x | 485.993 us |        0 ULP |
|   div |       uFP64_DualPipe |  74317824 |    352x | 394.796 us | 0.26% | 370.857 us | 0.22% | 200.395G |   1400x | 378.256 us |       finite |
|   div |      uFP64_Cubic_60b | 132120576 |    370x | 738.025 us | 1.01% | 714.022 us | 1.03% | 185.037G |    734x | 714.752 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 132120576 |    536x | 481.948 us | 0.44% | 458.065 us | 0.45% | 288.432G |   1142x | 457.392 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 132120576 |    318x | 481.663 us | 0.51% | 457.770 us | 0.48% | 288.618G |   1139x | 462.762 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 132120576 |    386x | 171.374 us | 0.40% | 147.576 us | 0.33% | 895.274G |   3449x | 152.719 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 132120576 |    426x | 383.968 us | 2.78% | 360.073 us | 2.91% | 366.927G |   1468x | 354.239 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 132120576 |    646x | 362.983 us | 0.46% | 339.134 us | 0.45% | 389.582G |   1511x | 342.504 us | rel 3.70e-15 |
|   div |         DF64_Opt_48b | 132120576 |    344x | 174.686 us | 0.57% | 151.148 us | 0.39% | 874.116G |   3359x | 156.729 us | rel 1.19e-13 |
|   div |          Native_FP64 | 132120576 |    322x |   4.091 ms | 1.28% |   4.067 ms | 1.28% |  32.485G |    322x |   4.046 ms |        0 ULP |
|  sqrt |          Native_FP64 | 132120576 |    770x |   4.086 ms | 0.10% |   4.063 ms | 0.10% |  32.522G |    770x |   4.059 ms |        0 ULP |
| rsqrt |          Native_FP64 | 132120576 |    508x |   2.645 ms | 0.10% |   2.621 ms | 0.10% |  50.408G |    508x |   2.618 ms |        0 ULP |

## bench_math

### [0] NVIDIA A40

|  Op   | Domain |       Method       |   Ops    | Samples | CPU Time  | Noise | GPU Time  | Noise | Elem/s  | Samples | Batch GPU |    Verify    |    SlowPath     |
|-------|--------|--------------------|----------|---------|-----------|-------|-----------|-------|---------|---------|-----------|--------------|-----------------|
|   log | Narrow |         uFP64_Fast | 66060288 |    314x |  2.237 ms | 0.50% |  2.212 ms | 0.50% | 29.858G |    314x |  2.262 ms | rel 5.82e-16 |               - |
|  log2 | Narrow |         uFP64_Fast | 66060288 |    492x |  2.262 ms | 0.49% |  2.238 ms | 0.49% | 29.519G |    492x |  2.243 ms | rel 4.39e-16 |               - |
| log10 | Narrow |         uFP64_Fast | 66060288 |    658x |  2.354 ms | 0.69% |  2.330 ms | 0.69% | 28.352G |    658x |  2.341 ms | rel 5.03e-16 |               - |
| log1p | Narrow |         uFP64_Fast | 66060288 |    256x |  2.356 ms | 0.37% |  2.332 ms | 0.38% | 28.327G |    256x |  2.355 ms | rel 4.24e-16 |               - |
|   exp | Narrow |         uFP64_Fast | 66060288 |    302x |  2.123 ms | 0.35% |  2.098 ms | 0.35% | 31.480G |    302x |  2.111 ms | rel 4.06e-16 |               - |
|  exp2 | Narrow |         uFP64_Fast | 66060288 |    402x |  2.140 ms | 0.41% |  2.116 ms | 0.41% | 31.223G |    402x |  2.118 ms | rel 4.76e-16 |               - |
| expm1 | Narrow |         uFP64_Fast | 66060288 |    324x |  2.202 ms | 0.50% |  2.178 ms | 0.51% | 30.331G |    324x |  2.187 ms | rel 3.54e-16 |               - |
|   sin | Narrow |         uFP64_Fast | 66060288 |    304x |  1.825 ms | 0.44% |  1.801 ms | 0.44% | 36.683G |    304x |  1.800 ms | rel 4.55e-16 |               - |
|   cos | Narrow |         uFP64_Fast | 66060288 |    320x |  1.814 ms | 0.50% |  1.790 ms | 0.51% | 36.911G |    320x |  1.791 ms | rel 3.85e-16 |               - |
|   tan | Narrow |         uFP64_Fast | 66060288 |    304x |  2.904 ms | 0.38% |  2.880 ms | 0.39% | 22.939G |    304x |  2.892 ms | rel 6.03e-16 |               - |
|  atan | Narrow |         uFP64_Fast | 66060288 |    340x |  4.279 ms | 0.56% |  4.255 ms | 0.56% | 15.526G |    340x |  4.255 ms | rel 4.92e-16 |               - |
| atan2 | Narrow |         uFP64_Fast | 66060288 |    354x |  3.663 ms | 0.50% |  3.639 ms | 0.50% | 18.154G |    354x |  3.643 ms | rel 4.69e-16 |               - |
|   pow | Narrow |         uFP64_Fast | 66060288 |    122x |  6.445 ms | 0.51% |  6.420 ms | 0.51% | 10.290G |    122x |  6.453 ms | rel 3.01e-16 |               - |
|  cbrt | Narrow |         uFP64_Fast | 66060288 |    302x |  1.595 ms | 0.58% |  1.571 ms | 0.59% | 42.056G |    333x |  1.592 ms | rel 4.31e-16 |               - |
| hypot | Narrow |         uFP64_Fast | 66060288 |    266x |  1.413 ms | 0.44% |  1.389 ms | 0.44% | 47.562G |    377x |  1.408 ms | rel 5.15e-16 |               - |
|  sinh | Narrow |         uFP64_Fast | 66060288 |    292x |  1.394 ms | 0.54% |  1.369 ms | 0.54% | 48.237G |    383x |  1.380 ms | rel 4.40e-16 |               - |
|  cosh | Narrow |         uFP64_Fast | 66060288 |    276x |  1.373 ms | 0.40% |  1.349 ms | 0.40% | 48.969G |    388x |  1.351 ms | rel 3.94e-16 |               - |
|  tanh | Narrow |         uFP64_Fast | 66060288 |    300x |  2.452 ms | 0.41% |  2.427 ms | 0.41% | 27.214G |    300x |  2.436 ms | rel 3.70e-16 |               - |
|  erfc | Narrow |         uFP64_Fast | 66060288 |    174x |  2.643 ms | 0.33% |  2.618 ms | 0.33% | 25.228G |    200x |  2.641 ms | rel 3.55e-16 |               - |
|   log |   Wide |         uFP64_Fast | 66060288 |    680x |  2.471 ms | 1.10% |  2.446 ms | 1.11% | 27.005G |    680x |  2.450 ms | rel 2.13e-14 |               - |
|  log2 |   Wide |         uFP64_Fast | 66060288 |    314x |  2.467 ms | 0.97% |  2.442 ms | 0.98% | 27.048G |    314x |  2.441 ms | rel 2.36e-14 |               - |
| log10 |   Wide |         uFP64_Fast | 66060288 |    314x |  2.542 ms | 0.93% |  2.517 ms | 0.94% | 26.244G |    314x |  2.516 ms | rel 2.22e-14 |               - |
| log1p |   Wide |         uFP64_Fast | 66060288 |    302x |  4.169 ms | 0.09% |  4.144 ms | 0.09% | 15.939G |    302x |  4.150 ms | rel 4.58e-15 |               - |
|   exp |   Wide |         uFP64_Fast | 66060288 |    418x |  2.332 ms | 0.64% |  2.308 ms | 0.65% | 28.627G |    418x |  2.310 ms | rel 1.69e-13 |               - |
|  exp2 |   Wide |         uFP64_Fast | 66060288 |    498x |  2.341 ms | 0.54% |  2.317 ms | 0.54% | 28.514G |    498x |  2.320 ms | rel 1.16e-13 |               - |
| expm1 |   Wide |         uFP64_Fast | 66060288 |    390x |  3.973 ms | 0.46% |  3.949 ms | 0.46% | 16.730G |    390x |  3.942 ms | rel 1.69e-13 |               - |
|   sin |   Wide |         uFP64_Fast | 66060288 |    336x |  5.216 ms | 0.50% |  5.191 ms | 0.50% | 12.725G |    336x |  5.194 ms | rel 1.15e-08 |               - |
|   cos |   Wide |         uFP64_Fast | 66060288 |    394x |  5.140 ms | 0.30% |  5.116 ms | 0.30% | 12.913G |    394x |  5.117 ms | rel 2.22e-09 |               - |
|   tan |   Wide |         uFP64_Fast | 66060288 |    308x |  5.954 ms | 0.33% |  5.930 ms | 0.33% | 11.140G |    308x |  5.933 ms | rel 6.86e-07 |               - |
|  atan |   Wide |         uFP64_Fast | 66060288 |    520x |  4.505 ms | 0.57% |  4.481 ms | 0.57% | 14.743G |    520x |  4.485 ms | rel 1.08e-15 |               - |
| atan2 |   Wide |         uFP64_Fast | 66060288 |    654x |  5.165 ms | 0.54% |  5.141 ms | 0.54% | 12.850G |    654x |  5.146 ms | rel 1.44e-15 |               - |
|   pow |   Wide |         uFP64_Fast | 66060288 |    400x |  7.152 ms | 0.45% |  7.127 ms | 0.45% |  9.268G |    400x |  7.131 ms | rel 5.84e-16 |               - |
|  cbrt |   Wide |         uFP64_Fast | 66060288 |    332x |  1.714 ms | 0.74% |  1.689 ms | 0.75% | 39.110G |    332x |  1.688 ms | rel 2.90e-15 |               - |
| hypot |   Wide |         uFP64_Fast | 66060288 |    542x |  1.401 ms | 0.66% |  1.376 ms | 0.66% | 47.994G |    542x |  1.383 ms | rel 4.49e-16 |               - |
|  sinh |   Wide |         uFP64_Fast | 66060288 |    374x |  3.853 ms | 0.71% |  3.829 ms | 0.71% | 17.255G |    374x |  3.824 ms | rel 1.73e-12 |               - |
|  cosh |   Wide |         uFP64_Fast | 66060288 |    362x |  3.755 ms | 0.11% |  3.731 ms | 0.11% | 17.705G |    362x |  3.727 ms | rel 1.08e-13 |               - |
|  tanh |   Wide |         uFP64_Fast | 66060288 |    570x |  2.669 ms | 0.71% |  2.645 ms | 0.72% | 24.978G |    570x |  2.651 ms | rel 1.29e-15 |               - |
|  erfc |   Wide |         uFP64_Fast | 66060288 |    492x | 13.750 ms | 0.43% | 13.725 ms | 0.44% |  4.813G |    492x | 13.719 ms | rel 3.59e-16 |               - |
|   log | Narrow | uFP64_Exact_Native | 66060288 |    488x |  4.390 ms | 0.86% |  4.365 ms | 0.87% | 15.135G |    488x |  4.371 ms | rel 1.54e-16 |   0.0008% (528) |
|  log2 | Narrow | uFP64_Exact_Native | 66060288 |    374x |  5.701 ms | 0.34% |  5.676 ms | 0.34% | 11.638G |    374x |  5.682 ms | rel 4.11e-16 |   0.0008% (518) |
| log10 | Narrow | uFP64_Exact_Native | 66060288 |    706x |  5.839 ms | 0.32% |  5.815 ms | 0.32% | 11.361G |    706x |  5.818 ms | rel 3.50e-16 |   0.0007% (474) |
| log1p | Narrow | uFP64_Exact_Native | 66060288 |    544x |  6.818 ms | 0.83% |  6.793 ms | 0.83% |  9.724G |    544x |  6.798 ms | rel 2.87e-16 |  0.0121% (7978) |
|   exp | Narrow | uFP64_Exact_Native | 66060288 |    504x |  2.983 ms | 0.71% |  2.959 ms | 0.71% | 22.325G |    504x |  2.965 ms | rel 2.70e-16 |   0.0008% (531) |
|  exp2 | Narrow | uFP64_Exact_Native | 66060288 |    336x |  3.162 ms | 0.44% |  3.137 ms | 0.44% | 21.056G |    336x |  3.137 ms | rel 3.17e-16 |   0.0008% (531) |
| expm1 | Narrow | uFP64_Exact_Native | 66060288 |    568x |  5.762 ms | 0.64% |  5.737 ms | 0.64% | 11.514G |    568x |  5.741 ms | rel 3.48e-16 |  0.0120% (7929) |
|   sin | Narrow | uFP64_Exact_Native | 66060288 |    618x |  7.490 ms | 0.82% |  7.465 ms | 0.82% |  8.849G |    618x |  7.473 ms | rel 2.38e-16 | 0.0487% (32159) |
|   cos | Narrow | uFP64_Exact_Native | 66060288 |    576x |  6.485 ms | 0.69% |  6.461 ms | 0.69% | 10.225G |    576x |  6.466 ms | rel 2.58e-16 | 0.0492% (32524) |
|   tan | Narrow | uFP64_Exact_Native | 66060288 |    864x | 17.343 ms | 0.69% | 17.317 ms | 0.69% |  3.815G |    864x | 17.325 ms | rel 2.04e-16 | 0.0972% (64201) |
|  atan | Narrow | uFP64_Exact_Native | 66060288 |    704x | 11.991 ms | 0.58% | 11.966 ms | 0.58% |  5.521G |    704x | 11.976 ms | rel 2.47e-16 |  0.0121% (8016) |
| atan2 | Narrow | uFP64_Exact_Native | 66060288 |    698x | 14.930 ms | 0.51% | 14.905 ms | 0.51% |  4.432G |    698x | 14.908 ms | rel 3.14e-16 |  0.0121% (7991) |
|   pow | Narrow | uFP64_Exact_Native | 66060288 |    466x | 15.681 ms | 0.25% | 15.656 ms | 0.25% |  4.219G |    466x | 15.648 ms | rel 2.99e-16 |  0.0062% (4103) |
|  cbrt | Narrow | uFP64_Exact_Native | 66060288 |    460x |  4.954 ms | 0.59% |  4.930 ms | 0.59% | 13.400G |    460x |  4.935 ms |        0 ULP |   0.0008% (518) |
| hypot | Narrow | uFP64_Exact_Native | 66060288 |    370x |  5.522 ms | 0.37% |  5.497 ms | 0.37% | 12.017G |    370x |  5.497 ms | rel 2.59e-16 |   0.0008% (534) |
|  sinh | Narrow | uFP64_Exact_Native | 66060288 |    668x | 11.432 ms | 0.59% | 11.406 ms | 0.59% |  5.792G |    668x | 11.412 ms | rel 4.19e-16 | 0.0487% (32146) |
|  cosh | Narrow | uFP64_Exact_Native | 66060288 |    508x |  7.826 ms | 0.44% |  7.801 ms | 0.44% |  8.468G |    508x |  7.808 ms | rel 3.91e-16 |   0.0015% (986) |
|  tanh | Narrow | uFP64_Exact_Native | 66060288 |    714x | 11.106 ms | 0.59% | 11.081 ms | 0.59% |  5.962G |    714x | 11.083 ms | rel 2.49e-16 | 0.0245% (16152) |
|  erfc | Narrow | uFP64_Exact_Native | 66060288 |    722x | 12.067 ms | 0.71% | 12.042 ms | 0.71% |  5.486G |    722x | 12.050 ms | rel 2.34e-16 |  0.0029% (1935) |
|   log |   Wide | uFP64_Exact_Native | 66060288 |    392x |  6.987 ms | 0.29% |  6.962 ms | 0.29% |  9.489G |    392x |  6.953 ms |        0 ULP |   0.0008% (525) |
|  log2 |   Wide | uFP64_Exact_Native | 66060288 |    426x |  7.000 ms | 0.11% |  6.975 ms | 0.11% |  9.471G |    426x |  6.974 ms | rel 2.50e-14 |   0.0006% (422) |
| log10 |   Wide | uFP64_Exact_Native | 66060288 |    374x |  7.343 ms | 0.10% |  7.318 ms | 0.10% |  9.027G |    374x |  7.317 ms | rel 2.68e-14 |   0.0010% (669) |
| log1p |   Wide | uFP64_Exact_Native | 66060288 |    456x | 13.892 ms | 0.15% | 13.867 ms | 0.15% |  4.764G |    456x | 13.868 ms |        0 ULP |  0.0119% (7873) |
|   exp |   Wide | uFP64_Exact_Native | 66060288 |    602x |  3.006 ms | 0.98% |  2.981 ms | 0.99% | 22.159G |    602x |  2.992 ms | rel 1.98e-16 |   0.0007% (475) |
|  exp2 |   Wide | uFP64_Exact_Native | 66060288 |    546x |  3.263 ms | 0.54% |  3.239 ms | 0.54% | 20.397G |    546x |  3.246 ms | rel 2.03e-16 |   0.0007% (475) |
| expm1 |   Wide | uFP64_Exact_Native | 66060288 |    390x |  7.848 ms | 0.37% |  7.824 ms | 0.37% |  8.444G |    390x |  7.813 ms | rel 1.98e-16 |  0.0060% (3987) |
|   sin |   Wide | uFP64_Exact_Native | 66060288 |    712x | 11.905 ms | 0.56% | 11.880 ms | 0.56% |  5.561G |    712x | 11.895 ms | rel 1.32e-15 | 0.0483% (31924) |
|   cos |   Wide | uFP64_Exact_Native | 66060288 |    698x | 11.772 ms | 0.58% | 11.747 ms | 0.58% |  5.623G |    698x | 11.761 ms | rel 2.84e-16 | 0.0498% (32891) |
|   tan |   Wide | uFP64_Exact_Native | 66060288 |    563x | 26.636 ms | 0.47% | 26.610 ms | 0.47% |  2.483G |    563x | 26.602 ms | rel 2.93e-16 | 0.0985% (65080) |
|  atan |   Wide | uFP64_Exact_Native | 66060288 |    642x | 14.472 ms | 0.37% | 14.447 ms | 0.37% |  4.573G |    642x | 14.455 ms | rel 8.48e-16 |  0.0123% (8096) |
| atan2 |   Wide | uFP64_Exact_Native | 66060288 |    752x | 17.373 ms | 0.49% | 17.349 ms | 0.49% |  3.808G |    752x | 17.358 ms | rel 6.53e-16 |  0.0120% (7912) |
|   pow |   Wide | uFP64_Exact_Native | 66060288 |    536x | 17.878 ms | 0.25% | 17.854 ms | 0.25% |  3.700G |    536x | 17.850 ms | rel 3.90e-16 |  0.0063% (4161) |
|  cbrt |   Wide | uFP64_Exact_Native | 66060288 |    650x |  5.001 ms | 0.89% |  4.977 ms | 0.89% | 13.274G |    650x |  4.985 ms |        0 ULP |   0.0008% (524) |
| hypot |   Wide | uFP64_Exact_Native | 66060288 |    358x |  5.629 ms | 0.20% |  5.604 ms | 0.20% | 11.787G |    358x |  5.609 ms | rel 2.24e-16 |   0.0007% (480) |
|  sinh |   Wide | uFP64_Exact_Native | 66060288 |    534x | 16.970 ms | 0.21% | 16.945 ms | 0.21% |  3.898G |    534x | 16.940 ms | rel 4.23e-16 | 0.0244% (16101) |
|  cosh |   Wide | uFP64_Exact_Native | 66060288 |    458x | 10.034 ms | 0.17% | 10.010 ms | 0.17% |  6.599G |    458x | 10.008 ms | rel 2.10e-16 |   0.0012% (813) |
|  tanh |   Wide | uFP64_Exact_Native | 66060288 |    620x | 11.337 ms | 0.56% | 11.312 ms | 0.56% |  5.840G |    620x | 11.320 ms | rel 6.44e-16 | 0.0239% (15788) |
|  erfc |   Wide | uFP64_Exact_Native | 66060288 |    243x | 61.893 ms | 0.34% | 61.867 ms | 0.34% |  1.068G |    243x | 61.881 ms | rel 3.59e-16 |  0.0032% (2095) |
|   log | Narrow |        uFP64_Exact | 66060288 |    698x |  4.280 ms | 0.78% |  4.256 ms | 0.78% | 15.523G |    698x |  4.273 ms | rel 1.54e-16 |   0.0008% (528) |
|  log2 | Narrow |        uFP64_Exact | 66060288 |    372x |  5.605 ms | 0.44% |  5.581 ms | 0.44% | 11.836G |    372x |  5.571 ms | rel 4.11e-16 |   0.0008% (518) |
| log10 | Narrow |        uFP64_Exact | 66060288 |    448x |  5.864 ms | 0.13% |  5.839 ms | 0.13% | 11.313G |    448x |  5.838 ms | rel 3.50e-16 |   0.0007% (474) |
| log1p | Narrow |        uFP64_Exact | 66060288 |    482x |  9.265 ms | 0.20% |  9.241 ms | 0.20% |  7.149G |    482x |  9.237 ms | rel 2.87e-16 |  0.0121% (7978) |
|   exp | Narrow |        uFP64_Exact | 66060288 |    570x |  2.949 ms | 0.74% |  2.925 ms | 0.75% | 22.586G |    570x |  2.936 ms | rel 2.70e-16 |   0.0008% (531) |
|  exp2 | Narrow |        uFP64_Exact | 66060288 |    448x |  3.134 ms | 0.59% |  3.109 ms | 0.59% | 21.247G |    448x |  3.114 ms | rel 3.17e-16 |   0.0008% (531) |
| expm1 | Narrow |        uFP64_Exact | 66060288 |    586x |  5.737 ms | 0.61% |  5.713 ms | 0.62% | 11.563G |    586x |  5.718 ms | rel 3.48e-16 |  0.0120% (7929) |
|   sin | Narrow |        uFP64_Exact | 66060288 |    654x |  7.433 ms | 0.86% |  7.409 ms | 0.86% |  8.917G |    654x |  7.416 ms | rel 2.38e-16 | 0.0487% (32159) |
|   cos | Narrow |        uFP64_Exact | 66060288 |    490x |  6.696 ms | 0.66% |  6.672 ms | 0.67% |  9.901G |    490x |  6.678 ms | rel 2.58e-16 | 0.0492% (32524) |
|   tan | Narrow |        uFP64_Exact | 66060288 |    854x | 17.545 ms | 0.66% | 17.520 ms | 0.66% |  3.771G |    854x | 17.553 ms | rel 2.04e-16 | 0.0972% (64201) |
|  atan | Narrow |        uFP64_Exact | 66060288 |    702x | 11.959 ms | 0.69% | 11.934 ms | 0.69% |  5.535G |    702x | 11.941 ms | rel 2.47e-16 |  0.0121% (8016) |
| atan2 | Narrow |        uFP64_Exact | 66060288 |    708x | 14.902 ms | 0.54% | 14.877 ms | 0.54% |  4.440G |    708x | 14.881 ms | rel 3.14e-16 |  0.0121% (7991) |
|   pow | Narrow |        uFP64_Exact | 66060288 |    594x | 15.668 ms | 0.25% | 15.643 ms | 0.25% |  4.223G |    594x | 15.639 ms | rel 2.99e-16 |  0.0062% (4103) |
|  cbrt | Narrow |        uFP64_Exact | 66060288 |    442x |  4.924 ms | 0.62% |  4.900 ms | 0.62% | 13.482G |    442x |  4.905 ms |        0 ULP |   0.0008% (518) |
| hypot | Narrow |        uFP64_Exact | 66060288 |    576x |  5.514 ms | 0.31% |  5.490 ms | 0.32% | 12.033G |    576x |  5.491 ms | rel 2.59e-16 |   0.0008% (534) |
|  sinh | Narrow |        uFP64_Exact | 66060288 |    674x | 11.417 ms | 0.56% | 11.392 ms | 0.56% |  5.799G |    674x | 11.403 ms | rel 4.19e-16 | 0.0487% (32146) |
|  cosh | Narrow |        uFP64_Exact | 66060288 |    568x |  7.850 ms | 0.57% |  7.825 ms | 0.57% |  8.442G |    568x |  7.833 ms | rel 3.91e-16 |   0.0015% (986) |
|  tanh | Narrow |        uFP64_Exact | 66060288 |    540x | 11.080 ms | 0.53% | 11.055 ms | 0.53% |  5.976G |    540x | 11.058 ms | rel 2.49e-16 | 0.0245% (16152) |
|  erfc | Narrow |        uFP64_Exact | 66060288 |    430x | 16.378 ms | 0.22% | 16.353 ms | 0.22% |  4.040G |    430x | 16.346 ms | rel 2.34e-16 |  0.0029% (1935) |
|   log |   Wide |        uFP64_Exact | 66060288 |    398x |  6.976 ms | 0.14% |  6.952 ms | 0.14% |  9.503G |    398x |  6.950 ms |        0 ULP |   0.0008% (525) |
|  log2 |   Wide |        uFP64_Exact | 66060288 |    486x |  7.070 ms | 0.09% |  7.046 ms | 0.09% |  9.376G |    486x |  7.043 ms | rel 2.50e-14 |   0.0006% (422) |
| log10 |   Wide |        uFP64_Exact | 66060288 |    358x |  7.380 ms | 0.10% |  7.355 ms | 0.10% |  8.981G |    358x |  7.354 ms | rel 2.68e-14 |   0.0010% (669) |
| log1p |   Wide |        uFP64_Exact | 66060288 |    532x | 13.819 ms | 0.16% | 13.795 ms | 0.16% |  4.789G |    532x | 13.791 ms |        0 ULP |  0.0119% (7873) |
|   exp |   Wide |        uFP64_Exact | 66060288 |    732x |  3.001 ms | 0.79% |  2.977 ms | 0.80% | 22.190G |    732x |  2.986 ms | rel 1.98e-16 |   0.0007% (475) |
|  exp2 |   Wide |        uFP64_Exact | 66060288 |    574x |  3.255 ms | 0.61% |  3.231 ms | 0.61% | 20.448G |    574x |  3.237 ms | rel 2.03e-16 |   0.0007% (475) |
| expm1 |   Wide |        uFP64_Exact | 66060288 |    414x |  7.859 ms | 0.37% |  7.834 ms | 0.37% |  8.432G |    414x |  7.824 ms | rel 1.98e-16 |  0.0060% (3987) |
|   sin |   Wide |        uFP64_Exact | 66060288 |    708x | 11.875 ms | 0.47% | 11.850 ms | 0.47% |  5.575G |    708x | 11.852 ms | rel 1.32e-15 | 0.0483% (31924) |
|   cos |   Wide |        uFP64_Exact | 66060288 |    650x | 11.717 ms | 0.51% | 11.692 ms | 0.51% |  5.650G |    650x | 11.693 ms | rel 2.84e-16 | 0.0498% (32891) |
|   tan |   Wide |        uFP64_Exact | 66060288 |    562x | 26.713 ms | 0.51% | 26.688 ms | 0.51% |  2.475G |    562x | 26.700 ms | rel 2.93e-16 | 0.0985% (65080) |
|  atan |   Wide |        uFP64_Exact | 66060288 |    520x | 14.483 ms | 0.45% | 14.458 ms | 0.45% |  4.569G |    520x | 14.463 ms | rel 8.48e-16 |  0.0123% (8096) |
| atan2 |   Wide |        uFP64_Exact | 66060288 |    550x | 23.063 ms | 0.20% | 23.038 ms | 0.20% |  2.867G |    550x | 23.031 ms | rel 6.53e-16 |  0.0120% (7912) |
|   pow |   Wide |        uFP64_Exact | 66060288 |    558x | 17.961 ms | 0.19% | 17.936 ms | 0.19% |  3.683G |    558x | 17.933 ms | rel 3.90e-16 |  0.0063% (4161) |
|  cbrt |   Wide |        uFP64_Exact | 66060288 |    474x |  4.963 ms | 0.47% |  4.938 ms | 0.47% | 13.378G |    474x |  4.947 ms |        0 ULP |   0.0008% (524) |
| hypot |   Wide |        uFP64_Exact | 66060288 |    498x |  5.585 ms | 0.16% |  5.560 ms | 0.16% | 11.881G |    498x |  5.597 ms | rel 2.24e-16 |   0.0007% (480) |
|  sinh |   Wide |        uFP64_Exact | 66060288 |    512x | 16.991 ms | 0.23% | 16.966 ms | 0.23% |  3.894G |    512x | 16.958 ms | rel 4.23e-16 | 0.0244% (16101) |
|  cosh |   Wide |        uFP64_Exact | 66060288 |    440x | 10.024 ms | 0.18% |  9.999 ms | 0.18% |  6.607G |    440x |  9.997 ms | rel 2.10e-16 |   0.0012% (813) |
|  tanh |   Wide |        uFP64_Exact | 66060288 |    678x | 11.280 ms | 0.60% | 11.255 ms | 0.60% |  5.869G |    678x | 11.302 ms | rel 6.44e-16 | 0.0239% (15788) |
|  erfc |   Wide |        uFP64_Exact | 66060288 |    241x | 62.414 ms | 0.33% | 62.388 ms | 0.33% |  1.059G |    241x | 62.374 ms | rel 3.59e-16 |  0.0032% (2095) |
|   log | Narrow |        Native_FP64 | 66060288 |    366x |  8.174 ms | 0.06% |  8.149 ms | 0.06% |  8.106G |    366x |  8.148 ms |        0 ULP |               - |
|  log2 | Narrow |        Native_FP64 | 66060288 |    304x |  8.716 ms | 0.01% |  8.692 ms | 0.01% |  7.600G |    304x |  8.690 ms |        0 ULP |               - |
| log10 | Narrow |        Native_FP64 | 66060288 |    360x |  8.716 ms | 0.01% |  8.692 ms | 0.01% |  7.601G |    360x |  8.690 ms |        0 ULP |               - |
| log1p | Narrow |        Native_FP64 | 66060288 |    306x | 14.106 ms | 0.01% | 14.082 ms | 0.01% |  4.691G |    306x | 14.080 ms |        0 ULP |               - |
|   exp | Narrow |        Native_FP64 | 66060288 |    514x |  4.335 ms | 0.02% |  4.311 ms | 0.01% | 15.322G |    514x |  4.309 ms |        0 ULP |               - |
|  exp2 | Narrow |        Native_FP64 | 66060288 |    390x |  4.602 ms | 0.02% |  4.578 ms | 0.01% | 14.429G |    390x |  4.576 ms |        0 ULP |               - |
| expm1 | Narrow |        Native_FP64 | 66060288 |    500x |  5.335 ms | 0.02% |  5.311 ms | 0.01% | 12.439G |    500x |  5.309 ms |        0 ULP |               - |
|   sin | Narrow |        Native_FP64 | 66060288 |    352x |  4.966 ms | 0.02% |  4.942 ms | 0.02% | 13.367G |    352x |  4.940 ms |        0 ULP |               - |
|   cos | Narrow |        Native_FP64 | 66060288 |    442x |  4.955 ms | 0.02% |  4.931 ms | 0.02% | 13.397G |    442x |  4.929 ms |        0 ULP |               - |
|   tan | Narrow |        Native_FP64 | 66060288 |    302x |  6.965 ms | 0.01% |  6.941 ms | 0.01% |  9.517G |    302x |  6.939 ms |        0 ULP |               - |
|  atan | Narrow |        Native_FP64 | 66060288 |    268x |  6.715 ms | 0.01% |  6.691 ms | 0.01% |  9.873G |    268x |  6.689 ms |        0 ULP |               - |
| atan2 | Narrow |        Native_FP64 | 66060288 |    454x | 10.070 ms | 0.01% | 10.046 ms | 0.01% |  6.576G |    454x | 10.044 ms |        0 ULP |               - |
|   pow | Narrow |        Native_FP64 | 66060288 |    302x | 22.679 ms | 0.00% | 22.655 ms | 0.00% |  2.916G |    302x | 22.653 ms |        0 ULP |               - |
|  cbrt | Narrow |        Native_FP64 | 66060288 |    370x |  4.151 ms | 0.02% |  4.127 ms | 0.01% | 16.005G |    370x |  4.125 ms |        0 ULP |               - |
| hypot | Narrow |        Native_FP64 | 66060288 |     10x |  4.012 ms | 0.03% |  3.987 ms | 0.00% | 16.567G |    131x |  3.986 ms |        0 ULP |               - |
|  sinh | Narrow |        Native_FP64 | 66060288 |    344x |  2.680 ms | 0.02% |  2.656 ms | 0.02% | 24.870G |    344x |  2.654 ms |        0 ULP |               - |
|  cosh | Narrow |        Native_FP64 | 66060288 |    514x |  5.855 ms | 0.01% |  5.831 ms | 0.01% | 11.330G |    514x |  5.829 ms |        0 ULP |               - |
|  tanh | Narrow |        Native_FP64 | 66060288 |    316x | 10.050 ms | 0.01% | 10.026 ms | 0.01% |  6.589G |    316x | 10.024 ms |        0 ULP |               - |
|  erfc | Narrow |        Native_FP64 | 66060288 |    318x | 16.590 ms | 0.01% | 16.565 ms | 0.00% |  3.988G |    318x | 16.563 ms |        0 ULP |               - |
|   log |   Wide |        Native_FP64 | 66060288 |    338x |  8.467 ms | 0.01% |  8.442 ms | 0.01% |  7.825G |    338x |  8.440 ms |        0 ULP |               - |
|  log2 |   Wide |        Native_FP64 | 66060288 |    386x |  9.009 ms | 0.01% |  8.984 ms | 0.01% |  7.353G |    386x |  8.983 ms |        0 ULP |               - |
| log10 |   Wide |        Native_FP64 | 66060288 |    370x |  9.009 ms | 0.01% |  8.984 ms | 0.01% |  7.353G |    370x |  8.983 ms |        0 ULP |               - |
| log1p |   Wide |        Native_FP64 | 66060288 |    382x | 14.429 ms | 0.01% | 14.405 ms | 0.00% |  4.586G |    382x | 14.404 ms |        0 ULP |               - |
|   exp |   Wide |        Native_FP64 | 66060288 |    336x |  4.616 ms | 0.01% |  4.591 ms | 0.01% | 14.388G |    336x |  4.590 ms |        0 ULP |               - |
|  exp2 |   Wide |        Native_FP64 | 66060288 |    420x |  4.882 ms | 0.01% |  4.858 ms | 0.01% | 13.599G |    420x |  4.857 ms |        0 ULP |               - |
| expm1 |   Wide |        Native_FP64 | 66060288 |    404x |  6.167 ms | 0.01% |  6.143 ms | 0.01% | 10.754G |    404x |  6.142 ms |        0 ULP |               - |
|   sin |   Wide |        Native_FP64 | 66060288 |    364x |  5.306 ms | 0.02% |  5.282 ms | 0.02% | 12.507G |    364x |  5.281 ms |        0 ULP |               - |
|   cos |   Wide |        Native_FP64 | 66060288 |    440x |  5.308 ms | 0.03% |  5.283 ms | 0.02% | 12.503G |    440x |  5.282 ms |        0 ULP |               - |
|   tan |   Wide |        Native_FP64 | 66060288 |    316x |  9.118 ms | 0.08% |  9.094 ms | 0.08% |  7.264G |    316x |  9.092 ms |        0 ULP |               - |
|  atan |   Wide |        Native_FP64 | 66060288 |    302x |  8.011 ms | 0.01% |  7.986 ms | 0.01% |  8.272G |    302x |  7.985 ms |        0 ULP |               - |
| atan2 |   Wide |        Native_FP64 | 66060288 |    314x | 10.365 ms | 0.01% | 10.340 ms | 0.01% |  6.389G |    314x | 10.339 ms |        0 ULP |               - |
|   pow |   Wide |        Native_FP64 | 66060288 |    370x | 22.971 ms | 0.01% | 22.946 ms | 0.00% |  2.879G |    370x | 22.945 ms |        0 ULP |               - |
|  cbrt |   Wide |        Native_FP64 | 66060288 |    380x |  4.446 ms | 0.02% |  4.421 ms | 0.01% | 14.941G |    380x |  4.420 ms |        0 ULP |               - |
| hypot |   Wide |        Native_FP64 | 66060288 |    358x |  4.296 ms | 0.02% |  4.272 ms | 0.01% | 15.464G |    358x |  4.270 ms |        0 ULP |               - |
|  sinh |   Wide |        Native_FP64 | 66060288 |    400x | 10.777 ms | 0.01% | 10.752 ms | 0.00% |  6.144G |    400x | 10.751 ms |        0 ULP |               - |
|  cosh |   Wide |        Native_FP64 | 66060288 |    574x |  6.140 ms | 0.01% |  6.116 ms | 0.01% | 10.801G |    574x |  6.114 ms |        0 ULP |               - |
|  tanh |   Wide |        Native_FP64 | 66060288 |    384x | 10.355 ms | 0.01% | 10.330 ms | 0.01% |  6.395G |    384x | 10.329 ms |        0 ULP |               - |
|  erfc |   Wide |        Native_FP64 | 66060288 |    308x | 16.881 ms | 0.01% | 16.857 ms | 0.00% |  3.919G |    308x | 16.855 ms |        0 ULP |               - |
