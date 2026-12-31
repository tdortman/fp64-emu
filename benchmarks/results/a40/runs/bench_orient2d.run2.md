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
Run:  [1/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.100458ms GPU, 0.124103ms CPU, 0.03s total GPU, 0.04s total wall, 308x 
Pass: Batch: 0.092536ms GPU, 1.47s total GPU, 1.47s total wall, 15894x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.100688ms GPU, 0.124469ms CPU, 0.04s total GPU, 0.05s total wall, 384x 
Pass: Batch: 0.092619ms GPU, 1.49s total GPU, 1.49s total wall, 16059x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.100648ms GPU, 0.124380ms CPU, 0.03s total GPU, 0.04s total wall, 298x 
Pass: Batch: 0.092610ms GPU, 1.47s total GPU, 1.47s total wall, 15894x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 3.169869ms GPU, 3.193955ms CPU, 1.43s total GPU, 1.45s total wall, 452x 
Pass: Batch: 3.167461ms GPU, 1.43s total GPU, 1.43s total wall, 452x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 2.471159ms GPU, 2.495257ms CPU, 1.62s total GPU, 1.65s total wall, 654x 
Pass: Batch: 2.473002ms GPU, 1.62s total GPU, 1.62s total wall, 654x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 6.627776ms GPU, 6.652186ms CPU, 3.38s total GPU, 3.40s total wall, 510x 
Pass: Batch: 6.631255ms GPU, 3.38s total GPU, 3.38s total wall, 510x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.421476ms GPU, 2.445676ms CPU, 0.80s total GPU, 0.82s total wall, 332x 
Pass: Batch: 2.345549ms GPU, 0.78s total GPU, 0.78s total wall, 332x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.420988ms GPU, 2.445177ms CPU, 0.87s total GPU, 0.88s total wall, 358x 
Pass: Batch: 2.346670ms GPU, 0.84s total GPU, 0.84s total wall, 358x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.422444ms GPU, 2.446692ms CPU, 0.74s total GPU, 0.75s total wall, 304x 
Pass: Batch: 2.347702ms GPU, 0.71s total GPU, 0.71s total wall, 304x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 4.589566ms GPU, 4.613729ms CPU, 2.13s total GPU, 2.15s total wall, 464x 
Pass: Batch: 4.590188ms GPU, 2.13s total GPU, 2.13s total wall, 464x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 4.588858ms GPU, 4.612992ms CPU, 1.62s total GPU, 1.63s total wall, 352x 
Pass: Batch: 4.590126ms GPU, 1.62s total GPU, 1.62s total wall, 352x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 4.590284ms GPU, 4.614578ms CPU, 2.05s total GPU, 2.07s total wall, 446x 
Pass: Batch: 4.590865ms GPU, 2.05s total GPU, 2.05s total wall, 446x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.815339ms GPU, 1.839593ms CPU, 0.59s total GPU, 0.60s total wall, 326x 
Pass: Batch: 1.752023ms GPU, 0.57s total GPU, 0.57s total wall, 326x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.814941ms GPU, 1.839218ms CPU, 0.73s total GPU, 0.75s total wall, 404x 
Pass: Batch: 1.751876ms GPU, 0.71s total GPU, 0.71s total wall, 404x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.813215ms GPU, 1.837284ms CPU, 0.62s total GPU, 0.64s total wall, 344x 
Pass: Batch: 1.749864ms GPU, 0.60s total GPU, 0.60s total wall, 344x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 4.561460ms GPU, 4.585691ms CPU, 1.52s total GPU, 1.54s total wall, 334x 
Pass: Batch: 4.561187ms GPU, 1.52s total GPU, 1.52s total wall, 334x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 4.561623ms GPU, 4.585866ms CPU, 1.72s total GPU, 1.73s total wall, 376x 
Pass: Batch: 4.561561ms GPU, 1.72s total GPU, 1.72s total wall, 376x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 4.561160ms GPU, 4.585323ms CPU, 2.21s total GPU, 2.23s total wall, 484x 
Pass: Batch: 4.561061ms GPU, 2.21s total GPU, 2.21s total wall, 484x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 3.931207ms GPU, 3.955383ms CPU, 1.19s total GPU, 1.20s total wall, 302x 
Pass: Batch: 3.781981ms GPU, 1.14s total GPU, 1.14s total wall, 302x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 3.933465ms GPU, 3.957799ms CPU, 1.24s total GPU, 1.25s total wall, 314x 
Pass: Batch: 3.784606ms GPU, 1.19s total GPU, 1.19s total wall, 314x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 4.144477ms GPU, 4.168738ms CPU, 1.51s total GPU, 1.52s total wall, 364x 
Pass: Batch: 4.003055ms GPU, 1.46s total GPU, 1.46s total wall, 364x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 3.738551ms GPU, 3.762853ms CPU, 0.73s total GPU, 0.74s total wall, 196x 
Pass: Batch: 3.762082ms GPU, 0.74s total GPU, 0.74s total wall, 196x
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 3.758799ms GPU, 3.783333ms CPU, 1.73s total GPU, 1.75s total wall, 460x 
Pass: Batch: 3.758906ms GPU, 1.73s total GPU, 1.73s total wall, 460x
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 3.946934ms GPU, 3.971327ms CPU, 1.21s total GPU, 1.22s total wall, 306x 
Pass: Batch: 3.955665ms GPU, 1.21s total GPU, 1.21s total wall, 306x
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 2.048981ms GPU, 2.073073ms CPU, 1.02s total GPU, 1.04s total wall, 496x 
Pass: Batch: 2.024343ms GPU, 1.00s total GPU, 1.00s total wall, 496x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 2.043715ms GPU, 2.067986ms CPU, 0.75s total GPU, 0.77s total wall, 368x 
Pass: Batch: 2.024178ms GPU, 0.74s total GPU, 0.74s total wall, 368x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 2.049919ms GPU, 2.074088ms CPU, 0.62s total GPU, 0.63s total wall, 302x 
Pass: Batch: 2.030466ms GPU, 0.61s total GPU, 0.61s total wall, 302x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 2.256736ms GPU, 2.281371ms CPU, 0.70s total GPU, 0.71s total wall, 308x 
Pass: Batch: 2.281126ms GPU, 0.70s total GPU, 0.70s total wall, 308x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 2.268611ms GPU, 2.293166ms CPU, 0.95s total GPU, 0.97s total wall, 420x 
Pass: Batch: 2.277647ms GPU, 0.96s total GPU, 0.96s total wall, 420x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 2.221175ms GPU, 2.245519ms CPU, 1.07s total GPU, 1.09s total wall, 482x 
Pass: Batch: 2.226684ms GPU, 1.07s total GPU, 1.07s total wall, 482x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.545525ms GPU, 0.569797ms CPU, 0.21s total GPU, 0.22s total wall, 384x 
Pass: Batch: 0.549523ms GPU, 0.53s total GPU, 0.53s total wall, 957x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.549139ms GPU, 0.573472ms CPU, 0.25s total GPU, 0.26s total wall, 448x 
Pass: Batch: 0.546911ms GPU, 0.52s total GPU, 0.52s total wall, 958x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.554336ms GPU, 0.578642ms CPU, 0.19s total GPU, 0.21s total wall, 346x 
Pass: Batch: 0.548213ms GPU, 0.52s total GPU, 0.52s total wall, 957x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 1.413570ms GPU, 1.437685ms CPU, 0.56s total GPU, 0.58s total wall, 396x 
Pass: Batch: 1.411556ms GPU, 0.56s total GPU, 0.56s total wall, 396x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 1.413505ms GPU, 1.437579ms CPU, 0.50s total GPU, 0.52s total wall, 356x 
Pass: Batch: 1.411974ms GPU, 0.52s total GPU, 0.52s total wall, 370x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 1.410988ms GPU, 1.435112ms CPU, 0.49s total GPU, 0.50s total wall, 344x 
Pass: Batch: 1.409274ms GPU, 0.53s total GPU, 0.53s total wall, 373x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.321054ms GPU, 0.345254ms CPU, 0.15s total GPU, 0.17s total wall, 474x 
Pass: Batch: 0.323525ms GPU, 0.52s total GPU, 0.52s total wall, 1601x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.319254ms GPU, 0.343548ms CPU, 0.14s total GPU, 0.16s total wall, 438x 
Pass: Batch: 0.323612ms GPU, 0.53s total GPU, 0.53s total wall, 1631x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.313465ms GPU, 0.337642ms CPU, 0.12s total GPU, 0.14s total wall, 390x 
Pass: Batch: 0.312734ms GPU, 0.52s total GPU, 0.52s total wall, 1674x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.398826ms GPU, 1.422962ms CPU, 0.51s total GPU, 0.53s total wall, 366x 
Pass: Batch: 1.397711ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.398838ms GPU, 1.422909ms CPU, 0.45s total GPU, 0.46s total wall, 322x 
Pass: Batch: 1.397419ms GPU, 0.52s total GPU, 0.52s total wall, 375x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.398926ms GPU, 1.423134ms CPU, 0.48s total GPU, 0.50s total wall, 346x 
Pass: Batch: 1.397916ms GPU, 0.52s total GPU, 0.52s total wall, 374x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.266357ms GPU, 1.290424ms CPU, 0.52s total GPU, 0.53s total wall, 408x 
Pass: Batch: 1.319419ms GPU, 0.54s total GPU, 0.54s total wall, 408x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.268281ms GPU, 1.292560ms CPU, 0.63s total GPU, 0.65s total wall, 500x 
Pass: Batch: 1.303779ms GPU, 0.65s total GPU, 0.65s total wall, 500x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.258111ms GPU, 1.282268ms CPU, 0.64s total GPU, 0.66s total wall, 508x 
Pass: Batch: 1.292725ms GPU, 0.66s total GPU, 0.66s total wall, 508x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 2.382986ms GPU, 2.407539ms CPU, 0.78s total GPU, 0.79s total wall, 326x 
Pass: Batch: 2.379914ms GPU, 0.78s total GPU, 0.78s total wall, 326x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 2.382515ms GPU, 2.407002ms CPU, 0.94s total GPU, 0.96s total wall, 394x 
Pass: Batch: 2.379316ms GPU, 0.94s total GPU, 0.94s total wall, 394x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 2.381951ms GPU, 2.406141ms CPU, 0.88s total GPU, 0.90s total wall, 370x 
Pass: Batch: 2.379452ms GPU, 0.88s total GPU, 0.88s total wall, 370x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.538933ms GPU, 0.563236ms CPU, 0.21s total GPU, 0.23s total wall, 398x 
Pass: Batch: 0.545163ms GPU, 0.53s total GPU, 0.53s total wall, 966x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.541707ms GPU, 0.566192ms CPU, 0.21s total GPU, 0.22s total wall, 382x 
Pass: Batch: 0.543557ms GPU, 0.53s total GPU, 0.53s total wall, 966x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.530132ms GPU, 0.554273ms CPU, 0.18s total GPU, 0.20s total wall, 348x 
Pass: Batch: 0.525553ms GPU, 0.52s total GPU, 0.52s total wall, 992x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 1.322218ms GPU, 1.346638ms CPU, 0.49s total GPU, 0.50s total wall, 368x 
Pass: Batch: 1.320929ms GPU, 0.52s total GPU, 0.52s total wall, 395x
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 1.321512ms GPU, 1.345924ms CPU, 0.50s total GPU, 0.52s total wall, 382x 
Pass: Batch: 1.321523ms GPU, 0.52s total GPU, 0.52s total wall, 395x
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 1.320881ms GPU, 1.344988ms CPU, 0.50s total GPU, 0.52s total wall, 378x 
Pass: Batch: 1.319237ms GPU, 0.52s total GPU, 0.52s total wall, 397x
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 2.178644ms GPU, 2.202857ms CPU, 1.14s total GPU, 1.16s total wall, 522x 
Pass: Batch: 2.179943ms GPU, 1.14s total GPU, 1.14s total wall, 522x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 2.171151ms GPU, 2.195320ms CPU, 0.99s total GPU, 1.00s total wall, 454x 
Pass: Batch: 2.168979ms GPU, 0.98s total GPU, 0.98s total wall, 454x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 2.201874ms GPU, 2.226068ms CPU, 0.96s total GPU, 0.97s total wall, 434x 
Pass: Batch: 2.202985ms GPU, 0.96s total GPU, 0.96s total wall, 434x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 2.419973ms GPU, 2.444968ms CPU, 0.75s total GPU, 0.76s total wall, 310x 
Pass: Batch: 2.429443ms GPU, 0.75s total GPU, 0.75s total wall, 310x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 2.401294ms GPU, 2.426182ms CPU, 0.73s total GPU, 0.74s total wall, 302x 
Pass: Batch: 2.422760ms GPU, 0.73s total GPU, 0.73s total wall, 302x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 2.422841ms GPU, 2.447583ms CPU, 0.79s total GPU, 0.80s total wall, 324x 
Pass: Batch: 2.429099ms GPU, 0.79s total GPU, 0.79s total wall, 324x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 7.136597ms GPU, 7.160869ms CPU, 2.31s total GPU, 2.32s total wall, 324x 
Pass: Batch: 6.843970ms GPU, 2.22s total GPU, 2.22s total wall, 324x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 6.819163ms GPU, 6.843625ms CPU, 2.15s total GPU, 2.17s total wall, 316x 
Pass: Batch: 6.541150ms GPU, 2.07s total GPU, 2.07s total wall, 316x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 6.263158ms GPU, 6.287504ms CPU, 2.43s total GPU, 2.45s total wall, 388x 
Pass: Batch: 6.024685ms GPU, 2.34s total GPU, 2.34s total wall, 388x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 3.643659ms GPU, 3.667926ms CPU, 2.39s total GPU, 2.42s total wall, 656x 
Pass: Batch: 3.661078ms GPU, 2.40s total GPU, 2.40s total wall, 656x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 3.242508ms GPU, 3.267003ms CPU, 1.41s total GPU, 1.43s total wall, 436x 
Pass: Batch: 3.245803ms GPU, 1.42s total GPU, 1.42s total wall, 436x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 2.477924ms GPU, 2.502233ms CPU, 1.63s total GPU, 1.65s total wall, 656x 
Pass: Batch: 2.484742ms GPU, 1.63s total GPU, 1.63s total wall, 656x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 3.699870ms GPU, 3.723969ms CPU, 1.41s total GPU, 1.43s total wall, 382x 
Pass: Batch: 3.688711ms GPU, 1.41s total GPU, 1.41s total wall, 382x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 3.263114ms GPU, 3.287271ms CPU, 1.31s total GPU, 1.33s total wall, 402x 
Pass: Batch: 3.273746ms GPU, 1.32s total GPU, 1.32s total wall, 402x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 2.598838ms GPU, 2.623108ms CPU, 0.83s total GPU, 0.84s total wall, 320x 
Pass: Batch: 2.594499ms GPU, 0.83s total GPU, 0.83s total wall, 320x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 3.801997ms GPU, 3.826455ms CPU, 1.53s total GPU, 1.55s total wall, 402x 
Pass: Batch: 3.817609ms GPU, 1.53s total GPU, 1.53s total wall, 402x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 3.394004ms GPU, 3.418666ms CPU, 1.04s total GPU, 1.05s total wall, 306x 
Pass: Batch: 3.399386ms GPU, 1.04s total GPU, 1.04s total wall, 306x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 2.689343ms GPU, 2.713914ms CPU, 0.83s total GPU, 0.84s total wall, 308x 
Pass: Batch: 2.695311ms GPU, 0.83s total GPU, 0.83s total wall, 308x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 1.655294ms GPU, 1.679416ms CPU, 0.75s total GPU, 0.77s total wall, 454x 
Pass: Batch: 1.534805ms GPU, 0.70s total GPU, 0.70s total wall, 454x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 1.650189ms GPU, 1.674427ms CPU, 0.77s total GPU, 0.78s total wall, 464x 
Pass: Batch: 1.536580ms GPU, 0.71s total GPU, 0.71s total wall, 464x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 1.634885ms GPU, 1.658965ms CPU, 0.58s total GPU, 0.59s total wall, 354x 
Pass: Batch: 1.522378ms GPU, 0.54s total GPU, 0.54s total wall, 354x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 1.572798ms GPU, 1.597596ms CPU, 0.51s total GPU, 0.53s total wall, 326x 
Pass: Batch: 1.567759ms GPU, 0.53s total GPU, 0.53s total wall, 335x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 1.574283ms GPU, 1.599385ms CPU, 0.55s total GPU, 0.57s total wall, 350x 
Pass: Batch: 1.570734ms GPU, 0.55s total GPU, 0.55s total wall, 350x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 1.577373ms GPU, 1.602284ms CPU, 0.56s total GPU, 0.57s total wall, 352x 
Pass: Batch: 1.573513ms GPU, 0.55s total GPU, 0.55s total wall, 352x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 2.020960ms GPU, 2.045103ms CPU, 0.91s total GPU, 0.93s total wall, 450x 
Pass: Batch: 2.077398ms GPU, 0.93s total GPU, 0.93s total wall, 450x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 2.014650ms GPU, 2.038998ms CPU, 1.08s total GPU, 1.11s total wall, 538x 
Pass: Batch: 2.058069ms GPU, 1.11s total GPU, 1.11s total wall, 538x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 2.021475ms GPU, 2.045831ms CPU, 0.69s total GPU, 0.70s total wall, 342x 
Pass: Batch: 2.072627ms GPU, 0.71s total GPU, 0.71s total wall, 342x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 2.463223ms GPU, 2.488383ms CPU, 0.83s total GPU, 0.85s total wall, 338x 
Pass: Batch: 2.461199ms GPU, 0.83s total GPU, 0.83s total wall, 338x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 2.461937ms GPU, 2.487085ms CPU, 0.86s total GPU, 0.87s total wall, 348x 
Pass: Batch: 2.459748ms GPU, 0.86s total GPU, 0.86s total wall, 348x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 2.458837ms GPU, 2.483971ms CPU, 0.89s total GPU, 0.90s total wall, 360x 
Pass: Batch: 2.456943ms GPU, 0.88s total GPU, 0.88s total wall, 360x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 2.148926ms GPU, 2.173150ms CPU, 0.71s total GPU, 0.73s total wall, 332x 
Pass: Batch: 2.075611ms GPU, 1.49s total GPU, 1.49s total wall, 720x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 2.137557ms GPU, 2.161798ms CPU, 1.20s total GPU, 1.22s total wall, 562x 
Pass: Batch: 2.073201ms GPU, 1.17s total GPU, 1.17s total wall, 562x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 2.125263ms GPU, 2.149464ms CPU, 0.66s total GPU, 0.68s total wall, 312x 
Pass: Batch: 2.066234ms GPU, 1.43s total GPU, 1.43s total wall, 693x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 2.321620ms GPU, 2.346731ms CPU, 1.14s total GPU, 1.16s total wall, 492x 
Pass: Batch: 2.333090ms GPU, 1.15s total GPU, 1.15s total wall, 492x
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 2.303531ms GPU, 2.328895ms CPU, 0.82s total GPU, 0.84s total wall, 356x 
Pass: Batch: 2.323577ms GPU, 0.83s total GPU, 0.83s total wall, 356x
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 2.286869ms GPU, 2.312035ms CPU, 1.30s total GPU, 1.33s total wall, 570x 
Pass: Batch: 2.299239ms GPU, 1.31s total GPU, 1.31s total wall, 570x
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.905269ms GPU, 1.929354ms CPU, 0.90s total GPU, 0.92s total wall, 474x 
Pass: Batch: 1.887936ms GPU, 0.89s total GPU, 0.89s total wall, 474x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.890270ms GPU, 1.914475ms CPU, 0.57s total GPU, 0.58s total wall, 302x 
Pass: Batch: 1.888117ms GPU, 0.57s total GPU, 0.57s total wall, 302x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.891164ms GPU, 1.915357ms CPU, 0.58s total GPU, 0.59s total wall, 306x 
Pass: Batch: 1.888718ms GPU, 0.58s total GPU, 0.58s total wall, 306x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 1.915275ms GPU, 1.939270ms CPU, 0.67s total GPU, 0.68s total wall, 348x 
Pass: Batch: 1.912208ms GPU, 0.67s total GPU, 0.67s total wall, 348x
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 1.914819ms GPU, 1.939140ms CPU, 0.57s total GPU, 0.59s total wall, 300x 
Pass: Batch: 1.912095ms GPU, 0.57s total GPU, 0.57s total wall, 300x
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 1.914894ms GPU, 1.939053ms CPU, 1.03s total GPU, 1.06s total wall, 540x 
Pass: Batch: 1.912608ms GPU, 1.03s total GPU, 1.03s total wall, 540x
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.107479ms GPU, 0.134739ms CPU, 0.04s total GPU, 0.05s total wall, 348x 
Pass: Batch: 0.099123ms GPU, 1.47s total GPU, 1.47s total wall, 14826x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.102427ms GPU, 0.126184ms CPU, 0.03s total GPU, 0.04s total wall, 302x 
Pass: Batch: 0.094175ms GPU, 1.48s total GPU, 1.48s total wall, 15732x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.109358ms GPU, 0.136372ms CPU, 0.04s total GPU, 0.05s total wall, 326x 
Pass: Batch: 0.103412ms GPU, 1.46s total GPU, 1.46s total wall, 14145x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.102420ms GPU, 0.126221ms CPU, 0.04s total GPU, 0.05s total wall, 356x 
Pass: Batch: 0.094256ms GPU, 1.48s total GPU, 1.48s total wall, 15732x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.119703ms GPU, 0.146687ms CPU, 0.04s total GPU, 0.05s total wall, 302x 
Pass: Batch: 0.114600ms GPU, 1.47s total GPU, 1.47s total wall, 12849x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.102193ms GPU, 0.125909ms CPU, 0.04s total GPU, 0.05s total wall, 370x 
Pass: Batch: 0.094135ms GPU, 1.47s total GPU, 1.47s total wall, 15573x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.129090ms GPU, 0.156113ms CPU, 0.04s total GPU, 0.05s total wall, 310x 
Pass: Batch: 0.124610ms GPU, 1.49s total GPU, 1.49s total wall, 11952x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.102131ms GPU, 0.125937ms CPU, 0.03s total GPU, 0.04s total wall, 316x 
Pass: Batch: 0.094084ms GPU, 1.47s total GPU, 1.47s total wall, 15573x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.150627ms GPU, 0.177507ms CPU, 0.08s total GPU, 0.10s total wall, 504x 
Pass: Batch: 0.144753ms GPU, 0.50s total GPU, 0.50s total wall, 3472x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.102155ms GPU, 0.125887ms CPU, 0.05s total GPU, 0.07s total wall, 476x 
Pass: Batch: 0.094075ms GPU, 1.48s total GPU, 1.48s total wall, 15732x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.175451ms GPU, 0.202382ms CPU, 0.06s total GPU, 0.07s total wall, 334x 
Pass: Batch: 0.168563ms GPU, 0.50s total GPU, 0.50s total wall, 2988x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.102077ms GPU, 0.125867ms CPU, 0.03s total GPU, 0.05s total wall, 320x 
Pass: Batch: 0.094058ms GPU, 1.48s total GPU, 1.48s total wall, 15732x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.208749ms GPU, 0.235617ms CPU, 0.06s total GPU, 0.08s total wall, 306x 
Pass: Batch: 0.200188ms GPU, 0.51s total GPU, 0.51s total wall, 2544x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.102078ms GPU, 0.125754ms CPU, 0.04s total GPU, 0.06s total wall, 394x 
Pass: Batch: 0.094040ms GPU, 1.48s total GPU, 1.48s total wall, 15732x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.107578ms GPU, 0.134401ms CPU, 0.03s total GPU, 0.04s total wall, 300x 
Pass: Batch: 0.099175ms GPU, 1.46s total GPU, 1.46s total wall, 14685x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.102340ms GPU, 0.126109ms CPU, 0.09s total GPU, 0.13s total wall, 902x 
Pass: Batch: 0.094196ms GPU, 1.45s total GPU, 1.45s total wall, 15417x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.132373ms GPU, 0.159387ms CPU, 0.04s total GPU, 0.05s total wall, 300x 
Pass: Batch: 0.130462ms GPU, 1.49s total GPU, 1.49s total wall, 11421x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.273772ms GPU, 0.297830ms CPU, 0.10s total GPU, 0.11s total wall, 354x 
Pass: Batch: 0.271253ms GPU, 0.51s total GPU, 0.51s total wall, 1875x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.190406ms GPU, 0.217711ms CPU, 0.06s total GPU, 0.08s total wall, 320x 
Pass: Batch: 0.189249ms GPU, 0.51s total GPU, 0.51s total wall, 2676x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.896399ms GPU, 0.920275ms CPU, 0.33s total GPU, 0.35s total wall, 370x 
Pass: Batch: 0.894364ms GPU, 0.52s total GPU, 0.52s total wall, 586x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.350958ms GPU, 0.378338ms CPU, 0.11s total GPU, 0.13s total wall, 314x 
Pass: Batch: 0.349169ms GPU, 0.52s total GPU, 0.52s total wall, 1476x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 1.345885ms GPU, 1.369977ms CPU, 0.55s total GPU, 0.57s total wall, 410x 
Pass: Batch: 1.342916ms GPU, 0.55s total GPU, 0.55s total wall, 410x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.691913ms GPU, 0.719520ms CPU, 0.23s total GPU, 0.24s total wall, 326x 
Pass: Batch: 0.691135ms GPU, 0.52s total GPU, 0.52s total wall, 752x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 2.054103ms GPU, 2.078342ms CPU, 0.77s total GPU, 0.79s total wall, 374x 
Pass: Batch: 2.053796ms GPU, 0.77s total GPU, 0.77s total wall, 374x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 1.221899ms GPU, 1.249583ms CPU, 0.48s total GPU, 0.50s total wall, 392x 
Pass: Batch: 1.220458ms GPU, 0.52s total GPU, 0.52s total wall, 429x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 2.517996ms GPU, 2.542208ms CPU, 1.15s total GPU, 1.17s total wall, 458x 
Pass: Batch: 2.517410ms GPU, 1.15s total GPU, 1.15s total wall, 458x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 2.285795ms GPU, 2.313678ms CPU, 1.03s total GPU, 1.06s total wall, 452x 
Pass: Batch: 2.284349ms GPU, 1.03s total GPU, 1.03s total wall, 452x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 2.487333ms GPU, 2.511443ms CPU, 1.03s total GPU, 1.05s total wall, 416x 
Pass: Batch: 2.489433ms GPU, 1.04s total GPU, 1.04s total wall, 416x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.107704ms GPU, 0.134691ms CPU, 0.06s total GPU, 0.08s total wall, 530x 
Pass: Batch: 0.099333ms GPU, 1.46s total GPU, 1.46s total wall, 14685x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.098748ms GPU, 0.122492ms CPU, 0.04s total GPU, 0.05s total wall, 378x 
Pass: Batch: 0.089615ms GPU, 1.47s total GPU, 1.47s total wall, 16401x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.267961ms GPU, 0.295513ms CPU, 0.16s total GPU, 0.19s total wall, 588x 
Pass: Batch: 0.263850ms GPU, 0.51s total GPU, 0.51s total wall, 1939x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 1.362803ms GPU, 1.386967ms CPU, 0.56s total GPU, 0.57s total wall, 408x 
Pass: Batch: 1.361097ms GPU, 0.56s total GPU, 0.56s total wall, 408x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.350558ms GPU, 0.377774ms CPU, 0.12s total GPU, 0.14s total wall, 350x 
Pass: Batch: 0.350317ms GPU, 0.52s total GPU, 0.52s total wall, 1472x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 3.230372ms GPU, 3.254589ms CPU, 1.31s total GPU, 1.33s total wall, 406x 
Pass: Batch: 3.225824ms GPU, 1.31s total GPU, 1.31s total wall, 406x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.500372ms GPU, 0.528138ms CPU, 0.16s total GPU, 0.18s total wall, 318x 
Pass: Batch: 0.500612ms GPU, 0.52s total GPU, 0.52s total wall, 1036x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 3.664214ms GPU, 3.688466ms CPU, 1.30s total GPU, 1.32s total wall, 356x 
Pass: Batch: 3.655036ms GPU, 1.30s total GPU, 1.30s total wall, 356x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 1.093127ms GPU, 1.121083ms CPU, 0.50s total GPU, 0.52s total wall, 456x 
Pass: Batch: 1.110552ms GPU, 0.53s total GPU, 0.53s total wall, 478x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 3.707639ms GPU, 3.731955ms CPU, 1.42s total GPU, 1.43s total wall, 382x 
Pass: Batch: 3.711201ms GPU, 1.42s total GPU, 1.42s total wall, 382x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 2.113797ms GPU, 2.141888ms CPU, 0.98s total GPU, 1.00s total wall, 464x 
Pass: Batch: 2.115379ms GPU, 0.98s total GPU, 0.98s total wall, 464x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 3.797409ms GPU, 3.821693ms CPU, 1.22s total GPU, 1.24s total wall, 322x 
Pass: Batch: 3.799107ms GPU, 1.22s total GPU, 1.22s total wall, 322x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 3.994166ms GPU, 4.022429ms CPU, 1.83s total GPU, 1.85s total wall, 458x 
Pass: Batch: 3.997329ms GPU, 1.83s total GPU, 1.83s total wall, 458x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 3.828363ms GPU, 3.852774ms CPU, 0.62s total GPU, 0.63s total wall, 162x 
Pass: Batch: 3.826049ms GPU, 0.62s total GPU, 0.62s total wall, 162x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.107932ms GPU, 0.134912ms CPU, 0.04s total GPU, 0.06s total wall, 370x 
Pass: Batch: 0.099478ms GPU, 1.46s total GPU, 1.46s total wall, 14685x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.094405ms GPU, 0.118164ms CPU, 0.02s total GPU, 0.03s total wall, 260x 
Pass: Batch: 0.086141ms GPU, 1.48s total GPU, 1.48s total wall, 17124x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.262021ms GPU, 0.289256ms CPU, 0.08s total GPU, 0.10s total wall, 322x 
Pass: Batch: 0.257945ms GPU, 0.51s total GPU, 0.51s total wall, 1976x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 1.192586ms GPU, 1.216770ms CPU, 0.46s total GPU, 0.48s total wall, 386x 
Pass: Batch: 1.187507ms GPU, 0.52s total GPU, 0.52s total wall, 437x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.368203ms GPU, 0.395504ms CPU, 0.19s total GPU, 0.21s total wall, 506x 
Pass: Batch: 0.367199ms GPU, 0.51s total GPU, 0.51s total wall, 1396x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 2.805153ms GPU, 2.829377ms CPU, 1.06s total GPU, 1.08s total wall, 378x 
Pass: Batch: 2.803352ms GPU, 1.06s total GPU, 1.06s total wall, 378x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.513238ms GPU, 0.540679ms CPU, 0.22s total GPU, 0.24s total wall, 430x 
Pass: Batch: 0.511307ms GPU, 0.52s total GPU, 0.52s total wall, 1013x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 3.251441ms GPU, 3.275676ms CPU, 1.27s total GPU, 1.29s total wall, 390x 
Pass: Batch: 3.249231ms GPU, 1.27s total GPU, 1.27s total wall, 390x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.086582ms GPU, 1.114241ms CPU, 0.34s total GPU, 0.35s total wall, 312x 
Pass: Batch: 1.083849ms GPU, 0.52s total GPU, 0.52s total wall, 480x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 3.487747ms GPU, 3.511866ms CPU, 1.23s total GPU, 1.24s total wall, 352x 
Pass: Batch: 3.485859ms GPU, 1.23s total GPU, 1.23s total wall, 352x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 2.086885ms GPU, 2.114749ms CPU, 0.71s total GPU, 0.73s total wall, 342x 
Pass: Batch: 2.085409ms GPU, 0.71s total GPU, 0.71s total wall, 342x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 3.591425ms GPU, 3.615644ms CPU, 1.37s total GPU, 1.39s total wall, 382x 
Pass: Batch: 3.589404ms GPU, 1.37s total GPU, 1.37s total wall, 382x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 3.959538ms GPU, 3.987533ms CPU, 1.79s total GPU, 1.81s total wall, 452x 
Pass: Batch: 3.962352ms GPU, 1.79s total GPU, 1.79s total wall, 452x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 3.686328ms GPU, 3.710584ms CPU, 2.09s total GPU, 2.11s total wall, 566x 
Pass: Batch: 3.691115ms GPU, 2.09s total GPU, 2.09s total wall, 566x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.107582ms GPU, 0.134994ms CPU, 0.06s total GPU, 0.08s total wall, 560x 
Pass: Batch: 0.099267ms GPU, 1.46s total GPU, 1.46s total wall, 14685x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.100248ms GPU, 0.123984ms CPU, 0.03s total GPU, 0.05s total wall, 344x 
Pass: Batch: 0.093137ms GPU, 1.47s total GPU, 1.47s total wall, 15732x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.282236ms GPU, 0.309456ms CPU, 0.21s total GPU, 0.24s total wall, 728x 
Pass: Batch: 0.278244ms GPU, 0.51s total GPU, 0.51s total wall, 1842x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.975270ms GPU, 0.999303ms CPU, 0.35s total GPU, 0.36s total wall, 354x 
Pass: Batch: 0.973139ms GPU, 0.52s total GPU, 0.52s total wall, 534x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.413018ms GPU, 0.440371ms CPU, 0.14s total GPU, 0.16s total wall, 340x 
Pass: Batch: 0.413256ms GPU, 0.52s total GPU, 0.52s total wall, 1250x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 2.301618ms GPU, 2.325699ms CPU, 1.04s total GPU, 1.07s total wall, 454x 
Pass: Batch: 2.300759ms GPU, 1.04s total GPU, 1.04s total wall, 454x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.494076ms GPU, 0.521623ms CPU, 0.31s total GPU, 0.34s total wall, 618x 
Pass: Batch: 0.497190ms GPU, 0.52s total GPU, 0.52s total wall, 1051x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 2.838739ms GPU, 2.862875ms CPU, 1.56s total GPU, 1.58s total wall, 548x 
Pass: Batch: 2.838055ms GPU, 1.56s total GPU, 1.56s total wall, 548x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 1.029660ms GPU, 1.057408ms CPU, 0.46s total GPU, 0.48s total wall, 446x 
Pass: Batch: 1.035915ms GPU, 0.52s total GPU, 0.52s total wall, 505x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 3.221747ms GPU, 3.246132ms CPU, 1.20s total GPU, 1.22s total wall, 374x 
Pass: Batch: 3.233384ms GPU, 1.21s total GPU, 1.21s total wall, 374x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 1.982226ms GPU, 2.010260ms CPU, 0.69s total GPU, 0.71s total wall, 348x 
Pass: Batch: 1.993513ms GPU, 0.69s total GPU, 0.69s total wall, 348x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 3.399708ms GPU, 3.424306ms CPU, 1.37s total GPU, 1.39s total wall, 402x 
Pass: Batch: 3.407505ms GPU, 1.37s total GPU, 1.37s total wall, 402x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 3.747999ms GPU, 3.776191ms CPU, 2.02s total GPU, 2.05s total wall, 540x 
Pass: Batch: 3.754523ms GPU, 2.03s total GPU, 2.03s total wall, 540x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 3.475329ms GPU, 3.499879ms CPU, 1.27s total GPU, 1.28s total wall, 364x 
Pass: Batch: 3.482948ms GPU, 1.27s total GPU, 1.27s total wall, 364x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.107852ms GPU, 0.134915ms CPU, 0.03s total GPU, 0.05s total wall, 308x 
Pass: Batch: 0.099344ms GPU, 1.47s total GPU, 1.47s total wall, 14826x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.099304ms GPU, 0.123175ms CPU, 0.05s total GPU, 0.06s total wall, 466x 
Pass: Batch: 0.092104ms GPU, 1.48s total GPU, 1.48s total wall, 16059x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.199785ms GPU, 0.227134ms CPU, 0.07s total GPU, 0.09s total wall, 372x 
Pass: Batch: 0.196723ms GPU, 0.51s total GPU, 0.51s total wall, 2582x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.735944ms GPU, 0.760122ms CPU, 0.25s total GPU, 0.26s total wall, 334x 
Pass: Batch: 0.734068ms GPU, 0.53s total GPU, 0.53s total wall, 722x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.249594ms GPU, 0.276883ms CPU, 0.10s total GPU, 0.12s total wall, 406x 
Pass: Batch: 0.249810ms GPU, 0.51s total GPU, 0.51s total wall, 2055x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 1.732446ms GPU, 1.756706ms CPU, 0.86s total GPU, 0.89s total wall, 498x 
Pass: Batch: 1.732413ms GPU, 0.86s total GPU, 0.86s total wall, 498x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.361549ms GPU, 0.388921ms CPU, 0.12s total GPU, 0.13s total wall, 320x 
Pass: Batch: 0.362254ms GPU, 0.52s total GPU, 0.52s total wall, 1443x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 2.297372ms GPU, 2.321977ms CPU, 0.93s total GPU, 0.95s total wall, 406x 
Pass: Batch: 2.297236ms GPU, 0.93s total GPU, 0.93s total wall, 406x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.708380ms GPU, 0.736105ms CPU, 0.26s total GPU, 0.28s total wall, 364x 
Pass: Batch: 0.718047ms GPU, 0.52s total GPU, 0.52s total wall, 731x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 3.200804ms GPU, 3.225192ms CPU, 1.27s total GPU, 1.29s total wall, 396x 
Pass: Batch: 3.200383ms GPU, 1.27s total GPU, 1.27s total wall, 396x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 1.339136ms GPU, 1.367156ms CPU, 0.47s total GPU, 0.48s total wall, 348x 
Pass: Batch: 1.353280ms GPU, 0.52s total GPU, 0.52s total wall, 386x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 3.464572ms GPU, 3.489137ms CPU, 1.37s total GPU, 1.38s total wall, 394x 
Pass: Batch: 3.466562ms GPU, 1.37s total GPU, 1.37s total wall, 394x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 2.452082ms GPU, 2.480453ms CPU, 1.06s total GPU, 1.08s total wall, 432x 
Pass: Batch: 2.463263ms GPU, 1.06s total GPU, 1.06s total wall, 432x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 2.450326ms GPU, 2.475634ms CPU, 0.95s total GPU, 0.97s total wall, 388x 
Pass: Batch: 2.448413ms GPU, 0.95s total GPU, 0.95s total wall, 388x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.108278ms GPU, 0.135719ms CPU, 0.04s total GPU, 0.05s total wall, 354x 
Pass: Batch: 0.099344ms GPU, 1.46s total GPU, 1.46s total wall, 14685x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.098677ms GPU, 0.123325ms CPU, 0.03s total GPU, 0.04s total wall, 308x 
Pass: Batch: 0.089632ms GPU, 1.47s total GPU, 1.47s total wall, 16401x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.200376ms GPU, 0.227625ms CPU, 0.06s total GPU, 0.08s total wall, 318x 
Pass: Batch: 0.197323ms GPU, 0.51s total GPU, 0.51s total wall, 2582x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.774037ms GPU, 0.798074ms CPU, 0.26s total GPU, 0.27s total wall, 334x 
Pass: Batch: 0.771572ms GPU, 0.51s total GPU, 0.51s total wall, 664x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.251719ms GPU, 0.279350ms CPU, 0.08s total GPU, 0.10s total wall, 332x 
Pass: Batch: 0.251890ms GPU, 0.51s total GPU, 0.51s total wall, 2039x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 1.805806ms GPU, 1.830017ms CPU, 0.90s total GPU, 0.92s total wall, 496x 
Pass: Batch: 1.809235ms GPU, 0.90s total GPU, 0.90s total wall, 496x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.357516ms GPU, 0.384895ms CPU, 0.13s total GPU, 0.15s total wall, 364x 
Pass: Batch: 0.361862ms GPU, 0.52s total GPU, 0.52s total wall, 1447x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 2.083756ms GPU, 2.108255ms CPU, 1.45s total GPU, 1.49s total wall, 698x 
Pass: Batch: 2.090990ms GPU, 1.46s total GPU, 1.46s total wall, 698x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.712106ms GPU, 0.740109ms CPU, 0.25s total GPU, 0.26s total wall, 346x 
Pass: Batch: 0.722642ms GPU, 0.53s total GPU, 0.53s total wall, 729x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 2.444280ms GPU, 2.469172ms CPU, 0.92s total GPU, 0.94s total wall, 378x 
Pass: Batch: 2.445848ms GPU, 0.92s total GPU, 0.92s total wall, 378x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 1.354294ms GPU, 1.382605ms CPU, 0.46s total GPU, 0.48s total wall, 342x 
Pass: Batch: 1.363819ms GPU, 0.53s total GPU, 0.53s total wall, 385x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 2.634467ms GPU, 2.659492ms CPU, 0.99s total GPU, 1.00s total wall, 374x 
Pass: Batch: 2.635160ms GPU, 0.99s total GPU, 0.99s total wall, 374x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 2.480793ms GPU, 2.509100ms CPU, 0.81s total GPU, 0.83s total wall, 328x 
Pass: Batch: 2.494448ms GPU, 0.82s total GPU, 0.82s total wall, 328x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 2.289880ms GPU, 2.315091ms CPU, 0.70s total GPU, 0.71s total wall, 304x 
Pass: Batch: 2.302339ms GPU, 0.70s total GPU, 0.70s total wall, 304x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.108166ms GPU, 0.135522ms CPU, 0.04s total GPU, 0.05s total wall, 328x 
Pass: Batch: 0.099165ms GPU, 1.46s total GPU, 1.46s total wall, 14685x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.102337ms GPU, 0.126154ms CPU, 0.03s total GPU, 0.05s total wall, 326x 
Pass: Batch: 0.094182ms GPU, 1.48s total GPU, 1.48s total wall, 15732x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.185219ms GPU, 0.212297ms CPU, 0.06s total GPU, 0.07s total wall, 318x 
Pass: Batch: 0.181133ms GPU, 0.50s total GPU, 0.50s total wall, 2778x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.615314ms GPU, 0.639378ms CPU, 0.30s total GPU, 0.33s total wall, 494x 
Pass: Batch: 0.613428ms GPU, 0.52s total GPU, 0.52s total wall, 843x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.270396ms GPU, 0.297478ms CPU, 0.08s total GPU, 0.10s total wall, 310x 
Pass: Batch: 0.270683ms GPU, 0.51s total GPU, 0.51s total wall, 1896x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 1.637171ms GPU, 1.661353ms CPU, 0.56s total GPU, 0.57s total wall, 340x 
Pass: Batch: 1.634455ms GPU, 0.56s total GPU, 0.56s total wall, 340x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.354089ms GPU, 0.381249ms CPU, 0.14s total GPU, 0.16s total wall, 386x 
Pass: Batch: 0.354726ms GPU, 0.51s total GPU, 0.51s total wall, 1451x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 1.926127ms GPU, 1.950311ms CPU, 0.69s total GPU, 0.70s total wall, 356x 
Pass: Batch: 1.925005ms GPU, 0.69s total GPU, 0.69s total wall, 356x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.660016ms GPU, 0.687535ms CPU, 0.27s total GPU, 0.29s total wall, 406x 
Pass: Batch: 0.659138ms GPU, 0.52s total GPU, 0.52s total wall, 790x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 1.958664ms GPU, 1.982811ms CPU, 1.16s total GPU, 1.18s total wall, 590x 
Pass: Batch: 1.958421ms GPU, 1.16s total GPU, 1.16s total wall, 590x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 1.124989ms GPU, 1.152839ms CPU, 0.39s total GPU, 0.40s total wall, 344x 
Pass: Batch: 1.122714ms GPU, 0.52s total GPU, 0.52s total wall, 465x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 1.959414ms GPU, 1.983610ms CPU, 0.59s total GPU, 0.60s total wall, 300x 
Pass: Batch: 1.959513ms GPU, 0.59s total GPU, 0.59s total wall, 300x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 2.059576ms GPU, 2.087348ms CPU, 0.62s total GPU, 0.64s total wall, 302x 
Pass: Batch: 2.056738ms GPU, 0.62s total GPU, 0.62s total wall, 302x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 1.958004ms GPU, 1.982163ms CPU, 0.60s total GPU, 0.62s total wall, 308x 
Pass: Batch: 1.955385ms GPU, 0.60s total GPU, 0.60s total wall, 308x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA A40

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |        Int128_Bounded |   1048576 |    308x | 124.103 us | 0.66% | 100.458 us | 0.38% |  10.438G |  15894x |  92.536 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    384x | 124.469 us | 0.59% | 100.688 us | 0.48% |  10.414G |  16059x |  92.619 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    298x | 124.380 us | 0.60% | 100.648 us | 0.46% |  10.418G |  15894x |  92.610 us |      931956 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |    452x |   3.194 ms | 0.82% |   3.170 ms | 0.83% | 330.795M |    452x |   3.167 ms |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    654x |   2.495 ms | 1.38% |   2.471 ms | 1.40% | 424.326M |    654x |   2.473 ms |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    510x |   6.652 ms | 0.41% |   6.628 ms | 0.42% | 158.209M |    510x |   6.631 ms |      931956 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    332x |   2.446 ms | 0.09% |   2.421 ms | 0.08% | 433.032M |    332x |   2.346 ms |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    358x |   2.445 ms | 0.09% |   2.421 ms | 0.09% | 433.119M |    358x |   2.347 ms |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    304x |   2.447 ms | 0.04% |   2.422 ms | 0.03% | 432.859M |    304x |   2.348 ms |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    464x |   4.614 ms | 0.21% |   4.590 ms | 0.21% | 228.470M |    464x |   4.590 ms |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    352x |   4.613 ms | 0.21% |   4.589 ms | 0.21% | 228.505M |    352x |   4.590 ms |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    446x |   4.615 ms | 0.21% |   4.590 ms | 0.21% | 228.434M |    446x |   4.591 ms |      425368 |    FAIL |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    326x |   1.840 ms | 0.05% |   1.815 ms | 0.04% | 577.620M |    326x |   1.752 ms |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    404x |   1.839 ms | 0.05% |   1.815 ms | 0.04% | 577.747M |    404x |   1.752 ms |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    344x |   1.837 ms | 0.05% |   1.813 ms | 0.04% | 578.297M |    344x |   1.750 ms |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    334x |   4.586 ms | 0.19% |   4.561 ms | 0.19% | 229.877M |    334x |   4.561 ms |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    376x |   4.586 ms | 0.19% |   4.562 ms | 0.19% | 229.869M |    376x |   4.562 ms |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    484x |   4.585 ms | 0.19% |   4.561 ms | 0.19% | 229.892M |    484x |   4.561 ms |      204580 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    302x |   3.955 ms | 0.03% |   3.931 ms | 0.03% | 266.731M |    302x |   3.782 ms |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    314x |   3.958 ms | 0.03% |   3.933 ms | 0.03% | 266.578M |    314x |   3.785 ms |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    364x |   4.169 ms | 0.02% |   4.144 ms | 0.02% | 253.006M |    364x |   4.003 ms |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    196x |   3.763 ms | 0.57% |   3.739 ms | 0.57% | 280.477M |    196x |   3.762 ms |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    460x |   3.783 ms | 0.45% |   3.759 ms | 0.45% | 278.966M |    460x |   3.759 ms |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    306x |   3.971 ms | 0.14% |   3.947 ms | 0.13% | 265.668M |    306x |   3.956 ms |           0 |    PASS |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    496x |   2.073 ms | 0.38% |   2.049 ms | 0.38% | 511.755M |    496x |   2.024 ms |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    368x |   2.068 ms | 0.05% |   2.044 ms | 0.04% | 513.074M |    368x |   2.024 ms |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    302x |   2.074 ms | 0.11% |   2.050 ms | 0.11% | 511.521M |    302x |   2.030 ms |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    308x |   2.281 ms | 1.00% |   2.257 ms | 1.01% | 464.643M |    308x |   2.281 ms |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    420x |   2.293 ms | 0.62% |   2.269 ms | 0.62% | 462.211M |    420x |   2.278 ms |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    482x |   2.246 ms | 0.44% |   2.221 ms | 0.44% | 472.082M |    482x |   2.227 ms |         442 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    384x | 569.797 us | 0.92% | 545.525 us | 0.94% |   1.922G |    957x | 549.523 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    448x | 573.472 us | 0.82% | 549.139 us | 0.85% |   1.909G |    958x | 546.911 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    346x | 578.642 us | 1.10% | 554.336 us | 1.12% |   1.892G |    957x | 548.213 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    396x |   1.438 ms | 0.31% |   1.414 ms | 0.32% | 741.793M |    396x |   1.412 ms |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    356x |   1.438 ms | 0.33% |   1.414 ms | 0.33% | 741.827M |    370x |   1.412 ms |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    344x |   1.435 ms | 0.33% |   1.411 ms | 0.33% | 743.150M |    373x |   1.409 ms |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    474x | 345.254 us | 1.92% | 321.054 us | 2.00% |   3.266G |   1601x | 323.525 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    438x | 343.548 us | 0.74% | 319.254 us | 0.74% |   3.284G |   1631x | 323.612 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    390x | 337.642 us | 1.11% | 313.465 us | 1.11% |   3.345G |   1674x | 312.734 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    366x |   1.423 ms | 0.34% |   1.399 ms | 0.34% | 749.611M |    373x |   1.398 ms |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    322x |   1.423 ms | 0.32% |   1.399 ms | 0.33% | 749.605M |    375x |   1.397 ms |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    346x |   1.423 ms | 0.32% |   1.399 ms | 0.33% | 749.558M |    374x |   1.398 ms |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |    408x |   1.290 ms | 1.00% |   1.266 ms | 1.01% | 828.026M |    408x |   1.319 ms |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    500x |   1.293 ms | 0.96% |   1.268 ms | 0.98% | 826.769M |    500x |   1.304 ms |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    508x |   1.282 ms | 1.01% |   1.258 ms | 1.03% | 833.453M |    508x |   1.293 ms |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    326x |   2.408 ms | 0.30% |   2.383 ms | 0.30% | 440.026M |    326x |   2.380 ms |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    394x |   2.407 ms | 0.28% |   2.383 ms | 0.28% | 440.113M |    394x |   2.379 ms |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    370x |   2.406 ms | 0.27% |   2.382 ms | 0.27% | 440.217M |    370x |   2.379 ms |      931956 |    FAIL |
|            Random | inline |              DF64_48b |   1048576 |    398x | 563.236 us | 0.97% | 538.933 us | 0.99% |   1.946G |    966x | 545.163 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    382x | 566.192 us | 0.63% | 541.707 us | 0.63% |   1.936G |    966x | 543.557 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |    348x | 554.273 us | 1.11% | 530.132 us | 1.11% |   1.978G |    992x | 525.553 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    368x |   1.347 ms | 0.37% |   1.322 ms | 0.38% | 793.043M |    395x |   1.321 ms |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    382x |   1.346 ms | 0.38% |   1.322 ms | 0.39% | 793.467M |    395x |   1.322 ms |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    378x |   1.345 ms | 0.38% |   1.321 ms | 0.38% | 793.846M |    397x |   1.319 ms |      931956 |    FAIL |
|            Random | inline |            uFP64_fast |   1048576 |    522x |   2.203 ms | 0.42% |   2.179 ms | 0.42% | 481.297M |    522x |   2.180 ms |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    454x |   2.195 ms | 0.36% |   2.171 ms | 0.37% | 482.959M |    454x |   2.169 ms |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    434x |   2.226 ms | 0.42% |   2.202 ms | 0.42% | 476.220M |    434x |   2.203 ms |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    310x |   2.445 ms | 1.56% |   2.420 ms | 1.58% | 433.301M |    310x |   2.429 ms |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    302x |   2.426 ms | 0.52% |   2.401 ms | 0.52% | 436.671M |    302x |   2.423 ms |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    324x |   2.448 ms | 0.73% |   2.423 ms | 0.74% | 432.788M |    324x |   2.429 ms |           0 |    PASS |
|            Random | inline |      SoftFloat_Inline |   1048576 |    324x |   7.161 ms | 0.72% |   7.137 ms | 0.72% | 146.929M |    324x |   6.844 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    316x |   6.844 ms | 0.04% |   6.819 ms | 0.04% | 153.769M |    316x |   6.541 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    388x |   6.288 ms | 0.10% |   6.263 ms | 0.10% | 167.420M |    388x |   6.025 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    656x |   3.668 ms | 0.88% |   3.644 ms | 0.89% | 287.781M |    656x |   3.661 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    436x |   3.267 ms | 0.52% |   3.243 ms | 0.52% | 323.384M |    436x |   3.246 ms |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    656x |   2.502 ms | 0.26% |   2.478 ms | 0.26% | 423.167M |    656x |   2.485 ms |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    382x |   3.724 ms | 0.37% |   3.700 ms | 0.37% | 283.409M |    382x |   3.689 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    402x |   3.287 ms | 0.03% |   3.263 ms | 0.02% | 321.342M |    402x |   3.274 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    320x |   2.623 ms | 0.03% |   2.599 ms | 0.03% | 403.479M |    320x |   2.594 ms |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    402x |   3.826 ms | 0.79% |   3.802 ms | 0.79% | 275.796M |    402x |   3.818 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    306x |   3.419 ms | 0.53% |   3.394 ms | 0.54% | 308.950M |    306x |   3.399 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    308x |   2.714 ms | 0.36% |   2.689 ms | 0.37% | 389.900M |    308x |   2.695 ms |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    454x |   1.679 ms | 1.00% |   1.655 ms | 1.01% | 633.468M |    454x |   1.535 ms |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    464x |   1.674 ms | 0.88% |   1.650 ms | 0.89% | 635.428M |    464x |   1.537 ms |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    354x |   1.659 ms | 0.83% |   1.635 ms | 0.84% | 641.376M |    354x |   1.522 ms |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    326x |   1.598 ms | 0.39% |   1.573 ms | 0.39% | 666.695M |    335x |   1.568 ms |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    350x |   1.599 ms | 0.37% |   1.574 ms | 0.38% | 666.066M |    350x |   1.571 ms |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    352x |   1.602 ms | 0.40% |   1.577 ms | 0.40% | 664.761M |    352x |   1.574 ms |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    450x |   2.045 ms | 1.47% |   2.021 ms | 1.47% | 518.851M |    450x |   2.077 ms |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    538x |   2.039 ms | 0.75% |   2.015 ms | 0.76% | 520.476M |    538x |   2.058 ms |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    342x |   2.046 ms | 0.79% |   2.021 ms | 0.80% | 518.718M |    342x |   2.073 ms |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    338x |   2.488 ms | 0.30% |   2.463 ms | 0.30% | 425.693M |    338x |   2.461 ms |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    348x |   2.487 ms | 0.28% |   2.462 ms | 0.29% | 425.915M |    348x |   2.460 ms |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    360x |   2.484 ms | 0.27% |   2.459 ms | 0.27% | 426.452M |    360x |   2.457 ms |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |    332x |   2.173 ms | 1.29% |   2.149 ms | 1.30% | 487.954M |    720x |   2.076 ms |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    562x |   2.162 ms | 0.27% |   2.138 ms | 0.26% | 490.549M |    562x |   2.073 ms |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    312x |   2.149 ms | 0.13% |   2.125 ms | 0.13% | 493.387M |    693x |   2.066 ms |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    492x |   2.347 ms | 1.48% |   2.322 ms | 1.49% | 451.657M |    492x |   2.333 ms |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    356x |   2.329 ms | 0.88% |   2.304 ms | 0.89% | 455.204M |    356x |   2.324 ms |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    570x |   2.312 ms | 0.73% |   2.287 ms | 0.73% | 458.520M |    570x |   2.299 ms |           0 |    PASS |
|            Random | inline |           Native_FP64 |   1048576 |    474x |   1.929 ms | 1.94% |   1.905 ms | 1.95% | 550.356M |    474x |   1.888 ms |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |    302x |   1.914 ms | 0.05% |   1.890 ms | 0.03% | 554.723M |    302x |   1.888 ms |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |    306x |   1.915 ms | 0.04% |   1.891 ms | 0.03% | 554.461M |    306x |   1.889 ms |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    348x |   1.939 ms | 0.06% |   1.915 ms | 0.05% | 547.481M |    348x |   1.912 ms |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    300x |   1.939 ms | 0.05% |   1.915 ms | 0.03% | 547.611M |    300x |   1.912 ms |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    540x |   1.939 ms | 0.05% |   1.915 ms | 0.03% | 547.590M |    540x |   1.913 ms |           0 |    PASS |

## bench_orient2d_filtered

### [0] NVIDIA A40

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |    Int128_Bounded |   1048576 |    348x | 134.739 us | 1.16% | 107.479 us | 0.61% |   9.756G |  14826x |  99.123 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    302x | 126.184 us | 0.59% | 102.427 us | 0.48% |  10.237G |  15732x |  94.175 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    326x | 136.372 us | 0.76% | 109.358 us | 0.66% |   9.588G |  14145x | 103.412 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    356x | 126.221 us | 0.57% | 102.420 us | 0.48% |  10.238G |  15732x |  94.256 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    302x | 146.687 us | 0.72% | 119.703 us | 0.79% |   8.760G |  12849x | 114.600 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    370x | 125.909 us | 0.59% | 102.193 us | 0.52% |  10.261G |  15573x |  94.135 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    310x | 156.113 us | 0.67% | 129.090 us | 0.70% |   8.123G |  11952x | 124.610 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    316x | 125.937 us | 0.90% | 102.131 us | 0.50% |  10.267G |  15573x |  94.084 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    504x | 177.507 us | 0.52% | 150.627 us | 0.60% |   6.961G |   3472x | 144.753 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    476x | 125.887 us | 0.57% | 102.155 us | 0.52% |  10.265G |  15732x |  94.075 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    334x | 202.382 us | 0.48% | 175.451 us | 0.53% |   5.976G |   2988x | 168.563 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |    320x | 125.867 us | 0.63% | 102.077 us | 0.52% |  10.272G |  15732x |  94.058 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    306x | 235.617 us | 0.39% | 208.749 us | 0.45% |   5.023G |   2544x | 200.188 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    394x | 125.754 us | 0.56% | 102.078 us | 0.53% |  10.272G |  15732x |  94.040 us |       100.00% |           0 |    PASS |
|    compact |       0% |    FP32_Expansion |   1048576 |    300x | 134.401 us | 0.64% | 107.578 us | 0.64% |   9.747G |  14685x |  99.175 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |    902x | 126.109 us | 0.67% | 102.340 us | 0.49% |  10.246G |  15417x |  94.196 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    300x | 159.387 us | 0.60% | 132.373 us | 0.59% |   7.921G |  11421x | 130.462 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    354x | 297.830 us | 0.95% | 273.772 us | 1.00% |   3.830G |   1875x | 271.253 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    320x | 217.711 us | 0.71% | 190.406 us | 0.75% |   5.507G |   2676x | 189.249 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    370x | 920.275 us | 0.84% | 896.399 us | 0.86% |   1.170G |    586x | 894.364 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    314x | 378.338 us | 0.65% | 350.958 us | 0.69% |   2.988G |   1476x | 349.169 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    410x |   1.370 ms | 0.72% |   1.346 ms | 0.73% | 779.098M |    410x |   1.343 ms |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    326x | 719.520 us | 0.75% | 691.913 us | 0.79% |   1.515G |    752x | 691.135 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    374x |   2.078 ms | 0.53% |   2.054 ms | 0.54% | 510.479M |    374x |   2.054 ms |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    392x |   1.250 ms | 0.85% |   1.222 ms | 0.86% | 858.153M |    429x |   1.220 ms |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    458x |   2.542 ms | 0.59% |   2.518 ms | 0.59% | 416.433M |    458x |   2.517 ms |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    452x |   2.314 ms | 0.83% |   2.286 ms | 0.84% | 458.736M |    452x |   2.284 ms |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    416x |   2.511 ms | 0.63% |   2.487 ms | 0.64% | 421.566M |    416x |   2.489 ms |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    530x | 134.691 us | 0.62% | 107.704 us | 0.63% |   9.736G |  14685x |  99.333 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |    378x | 122.492 us | 0.55% |  98.748 us | 0.57% |  10.619G |  16401x |  89.615 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    588x | 295.513 us | 0.45% | 267.961 us | 0.28% |   3.913G |   1939x | 263.850 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    408x |   1.387 ms | 0.94% |   1.363 ms | 0.96% | 769.426M |    408x |   1.361 ms |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    350x | 377.774 us | 0.29% | 350.558 us | 0.29% |   2.991G |   1472x | 350.317 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    406x |   3.255 ms | 0.31% |   3.230 ms | 0.32% | 324.599M |    406x |   3.226 ms |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    318x | 528.138 us | 0.22% | 500.372 us | 0.21% |   2.096G |   1036x | 500.612 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    356x |   3.688 ms | 0.42% |   3.664 ms | 0.42% | 286.167M |    356x |   3.655 ms |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    456x |   1.121 ms | 0.09% |   1.093 ms | 0.09% | 959.244M |    478x |   1.111 ms |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    382x |   3.732 ms | 0.37% |   3.708 ms | 0.37% | 282.815M |    382x |   3.711 ms |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    464x |   2.142 ms | 0.40% |   2.114 ms | 0.40% | 496.063M |    464x |   2.115 ms |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    322x |   3.822 ms | 0.40% |   3.797 ms | 0.40% | 276.129M |    322x |   3.799 ms |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    458x |   4.022 ms | 0.40% |   3.994 ms | 0.40% | 262.527M |    458x |   3.997 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    162x |   3.853 ms | 0.37% |   3.828 ms | 0.37% | 273.897M |    162x |   3.826 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |  SoftFloat_Inline |   1048576 |    370x | 134.912 us | 0.59% | 107.932 us | 0.66% |   9.715G |  14685x |  99.478 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |    260x | 118.164 us | 0.59% |  94.405 us | 0.46% |  11.107G |  17124x |  86.141 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    322x | 289.256 us | 0.40% | 262.021 us | 0.37% |   4.002G |   1976x | 257.945 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    386x |   1.217 ms | 0.56% |   1.193 ms | 0.58% | 879.246M |    437x |   1.188 ms |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |    506x | 395.504 us | 0.27% | 368.203 us | 0.28% |   2.848G |   1396x | 367.199 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    378x |   2.829 ms | 0.28% |   2.805 ms | 0.28% | 373.803M |    378x |   2.803 ms |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    430x | 540.679 us | 0.22% | 513.238 us | 0.23% |   2.043G |   1013x | 511.307 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    390x |   3.276 ms | 0.18% |   3.251 ms | 0.18% | 322.496M |    390x |   3.249 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    312x |   1.114 ms | 0.17% |   1.087 ms | 0.16% | 965.022M |    480x |   1.084 ms |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    352x |   3.512 ms | 0.07% |   3.488 ms | 0.07% | 300.646M |    352x |   3.486 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |    342x |   2.115 ms | 0.21% |   2.087 ms | 0.21% | 502.460M |    342x |   2.085 ms |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    382x |   3.616 ms | 0.10% |   3.591 ms | 0.10% | 291.967M |    382x |   3.589 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    452x |   3.988 ms | 0.25% |   3.960 ms | 0.25% | 264.823M |    452x |   3.962 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    566x |   3.711 ms | 0.40% |   3.686 ms | 0.40% | 284.450M |    566x |   3.691 ms |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    560x | 134.994 us | 0.96% | 107.582 us | 0.61% |   9.747G |  14685x |  99.267 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |    344x | 123.984 us | 0.50% | 100.248 us | 0.55% |  10.460G |  15732x |  93.137 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    728x | 309.456 us | 0.33% | 282.236 us | 0.30% |   3.715G |   1842x | 278.244 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    354x | 999.303 us | 0.87% | 975.270 us | 0.87% |   1.075G |    534x | 973.139 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    340x | 440.371 us | 0.28% | 413.018 us | 0.29% |   2.539G |   1250x | 413.256 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    454x |   2.326 ms | 0.37% |   2.302 ms | 0.38% | 455.582M |    454x |   2.301 ms |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    618x | 521.623 us | 0.22% | 494.076 us | 0.22% |   2.122G |   1051x | 497.190 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    548x |   2.863 ms | 0.45% |   2.839 ms | 0.46% | 369.381M |    548x |   2.838 ms |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    446x |   1.057 ms | 0.51% |   1.030 ms | 0.53% |   1.018G |    505x |   1.036 ms |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    374x |   3.246 ms | 0.51% |   3.222 ms | 0.51% | 325.468M |    374x |   3.233 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    348x |   2.010 ms | 0.39% |   1.982 ms | 0.39% | 528.989M |    348x |   1.994 ms |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    402x |   3.424 ms | 0.59% |   3.400 ms | 0.60% | 308.431M |    402x |   3.408 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    540x |   3.776 ms | 0.39% |   3.748 ms | 0.39% | 279.770M |    540x |   3.755 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    364x |   3.500 ms | 0.61% |   3.475 ms | 0.62% | 301.720M |    364x |   3.483 ms |       100.00% |           0 |    PASS |
|    compact |       0% |      uFP64_native |   1048576 |    308x | 134.915 us | 0.62% | 107.852 us | 0.60% |   9.722G |  14826x |  99.344 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |    466x | 123.175 us | 0.56% |  99.304 us | 0.48% |  10.559G |  16059x |  92.104 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    372x | 227.134 us | 0.53% | 199.785 us | 0.38% |   5.249G |   2582x | 196.723 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    334x | 760.122 us | 0.95% | 735.944 us | 0.97% |   1.425G |    722x | 734.068 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    406x | 276.883 us | 0.59% | 249.594 us | 0.64% |   4.201G |   2055x | 249.810 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    498x |   1.757 ms | 0.74% |   1.732 ms | 0.75% | 605.258M |    498x |   1.732 ms |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    320x | 388.921 us | 2.51% | 361.549 us | 2.66% |   2.900G |   1443x | 362.254 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    406x |   2.322 ms | 0.59% |   2.297 ms | 0.60% | 456.424M |    406x |   2.297 ms |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    364x | 736.105 us | 0.85% | 708.380 us | 0.88% |   1.480G |    731x | 718.047 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    396x |   3.225 ms | 0.33% |   3.201 ms | 0.33% | 327.598M |    396x |   3.200 ms |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    348x |   1.367 ms | 1.04% |   1.339 ms | 1.06% | 783.024M |    386x |   1.353 ms |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    394x |   3.489 ms | 0.27% |   3.465 ms | 0.27% | 302.657M |    394x |   3.467 ms |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    432x |   2.480 ms | 1.07% |   2.452 ms | 1.09% | 427.627M |    432x |   2.463 ms |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    388x |   2.476 ms | 0.30% |   2.450 ms | 0.30% | 427.933M |    388x |   2.448 ms |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    354x | 135.719 us | 0.78% | 108.278 us | 0.68% |   9.684G |  14685x |  99.344 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |    308x | 123.325 us | 0.94% |  98.677 us | 0.58% |  10.626G |  16401x |  89.632 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    318x | 227.625 us | 0.41% | 200.376 us | 0.35% |   5.233G |   2582x | 197.323 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    334x | 798.074 us | 0.81% | 774.037 us | 0.83% |   1.355G |    664x | 771.572 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    332x | 279.350 us | 0.68% | 251.719 us | 0.59% |   4.166G |   2039x | 251.890 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    496x |   1.830 ms | 0.72% |   1.806 ms | 0.73% | 580.669M |    496x |   1.809 ms |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    364x | 384.895 us | 0.78% | 357.516 us | 0.82% |   2.933G |   1447x | 361.862 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    698x |   2.108 ms | 0.57% |   2.084 ms | 0.58% | 503.214M |    698x |   2.091 ms |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    346x | 740.109 us | 0.90% | 712.106 us | 0.93% |   1.472G |    729x | 722.642 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    378x |   2.469 ms | 0.35% |   2.444 ms | 0.35% | 428.992M |    378x |   2.446 ms |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    342x |   1.383 ms | 0.81% |   1.354 ms | 0.82% | 774.260M |    385x |   1.364 ms |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    374x |   2.659 ms | 0.37% |   2.634 ms | 0.37% | 398.022M |    374x |   2.635 ms |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    328x |   2.509 ms | 0.91% |   2.481 ms | 0.92% | 422.678M |    328x |   2.494 ms |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    304x |   2.315 ms | 1.21% |   2.290 ms | 1.21% | 457.918M |    304x |   2.302 ms |       100.00% |           0 |    PASS |
|    compact |       0% |       Native_FP64 |   1048576 |    328x | 135.522 us | 0.77% | 108.166 us | 0.71% |   9.694G |  14685x |  99.165 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |    326x | 126.154 us | 0.58% | 102.337 us | 0.52% |  10.246G |  15732x |  94.182 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    318x | 212.297 us | 0.35% | 185.219 us | 0.37% |   5.661G |   2778x | 181.133 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    494x | 639.378 us | 1.06% | 615.314 us | 1.11% |   1.704G |    843x | 613.428 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    310x | 297.478 us | 0.33% | 270.396 us | 0.35% |   3.878G |   1896x | 270.683 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    340x |   1.661 ms | 0.50% |   1.637 ms | 0.51% | 640.480M |    340x |   1.634 ms |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    386x | 381.249 us | 0.29% | 354.089 us | 0.29% |   2.961G |   1451x | 354.726 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    356x |   1.950 ms | 0.23% |   1.926 ms | 0.23% | 544.396M |    356x |   1.925 ms |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    406x | 687.535 us | 0.20% | 660.016 us | 0.20% |   1.589G |    790x | 659.138 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    590x |   1.983 ms | 0.04% |   1.959 ms | 0.03% | 535.353M |    590x |   1.958 ms |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    344x |   1.153 ms | 0.09% |   1.125 ms | 0.09% | 932.077M |    465x |   1.123 ms |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    300x |   1.984 ms | 0.04% |   1.959 ms | 0.03% | 535.148M |    300x |   1.960 ms |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    302x |   2.087 ms | 0.05% |   2.060 ms | 0.05% | 509.122M |    302x |   2.057 ms |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    308x |   1.982 ms | 0.03% |   1.958 ms | 0.02% | 535.533M |    308x |   1.955 ms |       100.00% |           0 |    PASS |
