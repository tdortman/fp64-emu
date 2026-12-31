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
Run:  [1/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.778206ms GPU, 0.802341ms CPU, 0.23s total GPU, 0.26s total wall, 300x 
Pass: Batch: 0.773650ms GPU, 0.52s total GPU, 0.52s total wall, 673x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.778388ms GPU, 0.802292ms CPU, 0.36s total GPU, 0.40s total wall, 466x 
Pass: Batch: 0.773625ms GPU, 0.52s total GPU, 0.52s total wall, 673x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.778184ms GPU, 0.801971ms CPU, 0.25s total GPU, 0.27s total wall, 318x 
Pass: Batch: 0.773660ms GPU, 0.52s total GPU, 0.52s total wall, 673x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.801017ms GPU, 0.825603ms CPU, 0.46s total GPU, 0.50s total wall, 570x 
Pass: Batch: 0.781364ms GPU, 0.52s total GPU, 0.52s total wall, 666x
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.800960ms GPU, 0.825727ms CPU, 0.24s total GPU, 0.27s total wall, 304x 
Pass: Batch: 0.781318ms GPU, 0.52s total GPU, 0.52s total wall, 667x
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.800820ms GPU, 0.824826ms CPU, 0.27s total GPU, 0.29s total wall, 332x 
Pass: Batch: 0.781231ms GPU, 0.52s total GPU, 0.52s total wall, 668x
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.954467ms GPU, 0.979723ms CPU, 0.41s total GPU, 0.44s total wall, 428x 
Pass: Batch: 0.888796ms GPU, 0.51s total GPU, 0.51s total wall, 578x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.955810ms GPU, 0.980313ms CPU, 0.37s total GPU, 0.39s total wall, 382x 
Pass: Batch: 0.888557ms GPU, 0.52s total GPU, 0.52s total wall, 588x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.949334ms GPU, 0.973824ms CPU, 0.42s total GPU, 0.46s total wall, 444x 
Pass: Batch: 0.881366ms GPU, 0.52s total GPU, 0.52s total wall, 587x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.884401ms GPU, 0.914132ms CPU, 0.30s total GPU, 0.33s total wall, 342x 
Pass: Batch: 0.898323ms GPU, 0.54s total GPU, 0.54s total wall, 596x
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.896138ms GPU, 0.927139ms CPU, 0.51s total GPU, 0.56s total wall, 564x 
Pass: Batch: 0.897789ms GPU, 0.54s total GPU, 0.54s total wall, 598x
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.887123ms GPU, 0.921745ms CPU, 0.47s total GPU, 0.52s total wall, 528x 
Pass: Batch: 0.891249ms GPU, 0.53s total GPU, 0.53s total wall, 597x
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.905877ms GPU, 0.933639ms CPU, 0.42s total GPU, 0.46s total wall, 464x 
Pass: Batch: 0.859568ms GPU, 1.49s total GPU, 1.49s total wall, 1731x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.902850ms GPU, 0.930588ms CPU, 0.47s total GPU, 0.52s total wall, 526x 
Pass: Batch: 0.858578ms GPU, 1.49s total GPU, 1.49s total wall, 1740x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.899964ms GPU, 0.925868ms CPU, 0.42s total GPU, 0.46s total wall, 462x 
Pass: Batch: 0.851261ms GPU, 1.50s total GPU, 1.50s total wall, 1761x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 0.867407ms GPU, 0.892613ms CPU, 0.34s total GPU, 0.37s total wall, 390x 
Pass: Batch: 0.881144ms GPU, 0.54s total GPU, 0.54s total wall, 609x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.875009ms GPU, 0.901488ms CPU, 0.49s total GPU, 0.53s total wall, 556x 
Pass: Batch: 0.876441ms GPU, 0.53s total GPU, 0.53s total wall, 608x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.877803ms GPU, 0.904747ms CPU, 0.44s total GPU, 0.49s total wall, 504x 
Pass: Batch: 0.880439ms GPU, 0.53s total GPU, 0.53s total wall, 601x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.800465ms GPU, 0.824829ms CPU, 0.30s total GPU, 0.33s total wall, 372x 
Pass: Batch: 0.713392ms GPU, 0.52s total GPU, 0.52s total wall, 729x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.798019ms GPU, 0.821802ms CPU, 0.31s total GPU, 0.34s total wall, 390x 
Pass: Batch: 0.713840ms GPU, 0.52s total GPU, 0.52s total wall, 730x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.794844ms GPU, 0.820057ms CPU, 0.32s total GPU, 0.36s total wall, 408x 
Pass: Batch: 0.710770ms GPU, 0.52s total GPU, 0.52s total wall, 731x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.691555ms GPU, 0.716888ms CPU, 0.30s total GPU, 0.34s total wall, 438x 
Pass: Batch: 0.675909ms GPU, 0.52s total GPU, 0.52s total wall, 769x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.699527ms GPU, 0.723517ms CPU, 0.39s total GPU, 0.44s total wall, 560x 
Pass: Batch: 0.678093ms GPU, 0.52s total GPU, 0.52s total wall, 763x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.692479ms GPU, 0.717530ms CPU, 0.24s total GPU, 0.27s total wall, 350x 
Pass: Batch: 0.675573ms GPU, 0.52s total GPU, 0.52s total wall, 771x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.548403ms GPU, 1.571840ms CPU, 0.47s total GPU, 0.50s total wall, 306x 
Pass: Batch: 1.538334ms GPU, 0.52s total GPU, 0.52s total wall, 340x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.370168ms GPU, 1.394778ms CPU, 0.45s total GPU, 0.48s total wall, 330x 
Pass: Batch: 1.361392ms GPU, 0.52s total GPU, 0.52s total wall, 384x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.095608ms GPU, 1.120505ms CPU, 0.46s total GPU, 0.49s total wall, 420x 
Pass: Batch: 1.086008ms GPU, 0.52s total GPU, 0.52s total wall, 481x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.532767ms GPU, 1.557169ms CPU, 0.54s total GPU, 0.57s total wall, 354x 
Pass: Batch: 1.524039ms GPU, 0.54s total GPU, 0.54s total wall, 354x
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.357650ms GPU, 1.381183ms CPU, 0.55s total GPU, 0.58s total wall, 406x 
Pass: Batch: 1.348502ms GPU, 0.55s total GPU, 0.55s total wall, 406x
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.086601ms GPU, 1.110479ms CPU, 0.55s total GPU, 0.59s total wall, 502x 
Pass: Batch: 1.079027ms GPU, 0.54s total GPU, 0.54s total wall, 502x
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 3.351429ms GPU, 3.375731ms CPU, 1.71s total GPU, 1.75s total wall, 510x 
Pass: Batch: 3.191088ms GPU, 1.63s total GPU, 1.63s total wall, 510x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 3.226792ms GPU, 3.250727ms CPU, 2.05s total GPU, 2.09s total wall, 634x 
Pass: Batch: 3.051011ms GPU, 1.93s total GPU, 1.93s total wall, 634x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 2.947018ms GPU, 2.971609ms CPU, 1.90s total GPU, 1.95s total wall, 644x 
Pass: Batch: 2.803132ms GPU, 1.81s total GPU, 1.81s total wall, 644x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.515059ms GPU, 1.539973ms CPU, 0.78s total GPU, 0.82s total wall, 512x 
Pass: Batch: 1.505600ms GPU, 0.77s total GPU, 0.77s total wall, 512x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.337531ms GPU, 1.361436ms CPU, 0.48s total GPU, 0.51s total wall, 362x 
Pass: Batch: 1.326645ms GPU, 0.52s total GPU, 0.52s total wall, 395x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.039372ms GPU, 1.063115ms CPU, 0.48s total GPU, 0.52s total wall, 466x 
Pass: Batch: 1.028274ms GPU, 0.52s total GPU, 0.52s total wall, 507x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.909868ms GPU, 0.942843ms CPU, 0.34s total GPU, 0.37s total wall, 372x 
Pass: Batch: 0.900388ms GPU, 0.51s total GPU, 0.51s total wall, 564x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.908411ms GPU, 0.934330ms CPU, 0.64s total GPU, 0.70s total wall, 702x 
Pass: Batch: 0.897682ms GPU, 0.63s total GPU, 0.63s total wall, 702x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.922694ms GPU, 0.946155ms CPU, 0.39s total GPU, 0.42s total wall, 420x 
Pass: Batch: 0.911786ms GPU, 0.52s total GPU, 0.52s total wall, 572x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.932080ms GPU, 0.956507ms CPU, 0.52s total GPU, 0.57s total wall, 560x 
Pass: Batch: 0.944021ms GPU, 0.53s total GPU, 0.53s total wall, 564x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.935524ms GPU, 0.959724ms CPU, 0.33s total GPU, 0.36s total wall, 352x 
Pass: Batch: 0.933184ms GPU, 0.53s total GPU, 0.53s total wall, 569x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.948831ms GPU, 0.973390ms CPU, 0.68s total GPU, 0.74s total wall, 712x 
Pass: Batch: 0.942723ms GPU, 0.67s total GPU, 0.67s total wall, 712x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.225072ms GPU, 0.248532ms CPU, 0.08s total GPU, 0.10s total wall, 334x 
Pass: Batch: 0.216559ms GPU, 0.51s total GPU, 0.51s total wall, 2357x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.225734ms GPU, 0.248942ms CPU, 0.08s total GPU, 0.11s total wall, 342x 
Pass: Batch: 0.216146ms GPU, 0.51s total GPU, 0.51s total wall, 2357x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.223953ms GPU, 0.247547ms CPU, 0.09s total GPU, 0.13s total wall, 416x 
Pass: Batch: 0.211773ms GPU, 0.50s total GPU, 0.50s total wall, 2368x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.559109ms GPU, 0.583257ms CPU, 0.28s total GPU, 0.32s total wall, 496x 
Pass: Batch: 0.536853ms GPU, 0.52s total GPU, 0.52s total wall, 962x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.558829ms GPU, 0.583378ms CPU, 0.22s total GPU, 0.26s total wall, 400x 
Pass: Batch: 0.536747ms GPU, 0.52s total GPU, 0.52s total wall, 970x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.559028ms GPU, 0.583518ms CPU, 0.25s total GPU, 0.29s total wall, 450x 
Pass: Batch: 0.536991ms GPU, 0.52s total GPU, 0.52s total wall, 975x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.557831ms GPU, 0.582358ms CPU, 0.30s total GPU, 0.34s total wall, 536x 
Pass: Batch: 0.535671ms GPU, 1.46s total GPU, 1.46s total wall, 2733x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.559227ms GPU, 0.583751ms CPU, 0.33s total GPU, 0.38s total wall, 586x 
Pass: Batch: 0.534711ms GPU, 1.45s total GPU, 1.45s total wall, 2703x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.558538ms GPU, 0.583168ms CPU, 0.33s total GPU, 0.37s total wall, 584x 
Pass: Batch: 0.534572ms GPU, 1.49s total GPU, 1.49s total wall, 2778x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.808497ms GPU, 0.833020ms CPU, 0.37s total GPU, 0.41s total wall, 462x 
Pass: Batch: 0.792104ms GPU, 0.52s total GPU, 0.52s total wall, 660x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.808556ms GPU, 0.833222ms CPU, 0.57s total GPU, 0.63s total wall, 704x 
Pass: Batch: 0.792038ms GPU, 0.56s total GPU, 0.56s total wall, 704x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.808453ms GPU, 0.833282ms CPU, 0.33s total GPU, 0.36s total wall, 406x 
Pass: Batch: 0.792076ms GPU, 0.52s total GPU, 0.52s total wall, 659x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.135586ms GPU, 0.158917ms CPU, 0.05s total GPU, 0.08s total wall, 392x 
Pass: Batch: 0.128086ms GPU, 1.50s total GPU, 1.50s total wall, 11679x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.135834ms GPU, 0.159866ms CPU, 0.06s total GPU, 0.09s total wall, 416x 
Pass: Batch: 0.128296ms GPU, 1.50s total GPU, 1.50s total wall, 11664x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.133912ms GPU, 0.157221ms CPU, 0.05s total GPU, 0.07s total wall, 340x 
Pass: Batch: 0.124592ms GPU, 1.46s total GPU, 1.46s total wall, 11679x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.556160ms GPU, 0.579837ms CPU, 0.25s total GPU, 0.29s total wall, 458x 
Pass: Batch: 0.533864ms GPU, 0.52s total GPU, 0.52s total wall, 969x
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.556107ms GPU, 0.580415ms CPU, 0.24s total GPU, 0.28s total wall, 436x 
Pass: Batch: 0.533731ms GPU, 0.52s total GPU, 0.52s total wall, 975x
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.556023ms GPU, 0.579869ms CPU, 0.26s total GPU, 0.30s total wall, 462x 
Pass: Batch: 0.533722ms GPU, 0.52s total GPU, 0.52s total wall, 973x
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.232205ms GPU, 0.256190ms CPU, 0.10s total GPU, 0.14s total wall, 436x 
Pass: Batch: 0.215377ms GPU, 0.51s total GPU, 0.51s total wall, 2357x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.233415ms GPU, 0.257500ms CPU, 0.13s total GPU, 0.17s total wall, 558x 
Pass: Batch: 0.217645ms GPU, 0.50s total GPU, 0.50s total wall, 2315x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.239545ms GPU, 0.264495ms CPU, 0.09s total GPU, 0.12s total wall, 364x 
Pass: Batch: 0.218088ms GPU, 1.47s total GPU, 1.47s total wall, 6759x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.558459ms GPU, 0.582913ms CPU, 0.17s total GPU, 0.20s total wall, 306x 
Pass: Batch: 0.536242ms GPU, 0.52s total GPU, 0.52s total wall, 967x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.558373ms GPU, 0.583243ms CPU, 0.24s total GPU, 0.28s total wall, 432x 
Pass: Batch: 0.536246ms GPU, 0.52s total GPU, 0.52s total wall, 966x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.558381ms GPU, 0.582758ms CPU, 0.24s total GPU, 0.27s total wall, 428x 
Pass: Batch: 0.536094ms GPU, 0.52s total GPU, 0.52s total wall, 973x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.870851ms GPU, 0.896409ms CPU, 0.37s total GPU, 0.41s total wall, 428x 
Pass: Batch: 0.842919ms GPU, 0.52s total GPU, 0.52s total wall, 617x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.870823ms GPU, 0.895997ms CPU, 0.29s total GPU, 0.32s total wall, 336x 
Pass: Batch: 0.842870ms GPU, 0.51s total GPU, 0.51s total wall, 601x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.872515ms GPU, 0.897851ms CPU, 0.33s total GPU, 0.36s total wall, 378x 
Pass: Batch: 0.844795ms GPU, 0.51s total GPU, 0.51s total wall, 599x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.907329ms GPU, 0.941343ms CPU, 0.52s total GPU, 0.57s total wall, 574x 
Pass: Batch: 0.896514ms GPU, 0.53s total GPU, 0.53s total wall, 590x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.911846ms GPU, 0.943069ms CPU, 0.38s total GPU, 0.42s total wall, 416x 
Pass: Batch: 0.892959ms GPU, 0.53s total GPU, 0.53s total wall, 589x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.910400ms GPU, 0.941881ms CPU, 0.33s total GPU, 0.36s total wall, 360x 
Pass: Batch: 0.886412ms GPU, 0.52s total GPU, 0.52s total wall, 589x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.693783ms GPU, 1.718765ms CPU, 0.77s total GPU, 0.81s total wall, 454x 
Pass: Batch: 1.597099ms GPU, 0.73s total GPU, 0.73s total wall, 454x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.694084ms GPU, 1.719048ms CPU, 1.02s total GPU, 1.07s total wall, 602x 
Pass: Batch: 1.596607ms GPU, 0.96s total GPU, 0.96s total wall, 602x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.793891ms GPU, 1.817966ms CPU, 1.11s total GPU, 1.16s total wall, 620x 
Pass: Batch: 1.689710ms GPU, 1.05s total GPU, 1.05s total wall, 620x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.525363ms GPU, 1.550055ms CPU, 0.58s total GPU, 0.61s total wall, 378x 
Pass: Batch: 1.509685ms GPU, 0.57s total GPU, 0.57s total wall, 378x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.530153ms GPU, 1.555286ms CPU, 0.50s total GPU, 0.52s total wall, 326x 
Pass: Batch: 1.511729ms GPU, 0.52s total GPU, 0.52s total wall, 346x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.636022ms GPU, 1.659358ms CPU, 0.71s total GPU, 0.74s total wall, 432x 
Pass: Batch: 1.617571ms GPU, 0.70s total GPU, 0.70s total wall, 432x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.792674ms GPU, 0.817747ms CPU, 0.26s total GPU, 0.28s total wall, 322x 
Pass: Batch: 0.753018ms GPU, 0.52s total GPU, 0.52s total wall, 691x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.792365ms GPU, 0.817851ms CPU, 0.26s total GPU, 0.29s total wall, 328x 
Pass: Batch: 0.752662ms GPU, 0.52s total GPU, 0.52s total wall, 690x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.791306ms GPU, 0.816490ms CPU, 0.39s total GPU, 0.43s total wall, 496x 
Pass: Batch: 0.751045ms GPU, 0.52s total GPU, 0.52s total wall, 689x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.179863ms GPU, 1.204424ms CPU, 0.50s total GPU, 0.53s total wall, 420x 
Pass: Batch: 1.149611ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.180204ms GPU, 1.204583ms CPU, 0.57s total GPU, 0.62s total wall, 486x 
Pass: Batch: 1.149861ms GPU, 0.56s total GPU, 0.56s total wall, 486x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.180031ms GPU, 1.204327ms CPU, 0.60s total GPU, 0.64s total wall, 508x 
Pass: Batch: 1.149591ms GPU, 0.58s total GPU, 0.58s total wall, 508x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.040931ms GPU, 1.066257ms CPU, 0.46s total GPU, 0.50s total wall, 444x 
Pass: Batch: 0.989126ms GPU, 0.52s total GPU, 0.52s total wall, 528x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.041025ms GPU, 1.066894ms CPU, 0.41s total GPU, 0.44s total wall, 394x 
Pass: Batch: 0.989130ms GPU, 0.52s total GPU, 0.52s total wall, 528x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.041442ms GPU, 1.067030ms CPU, 0.45s total GPU, 0.49s total wall, 434x 
Pass: Batch: 0.989568ms GPU, 0.52s total GPU, 0.52s total wall, 528x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.178640ms GPU, 1.204299ms CPU, 0.95s total GPU, 1.03s total wall, 810x 
Pass: Batch: 1.153736ms GPU, 0.93s total GPU, 0.93s total wall, 810x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.178740ms GPU, 1.203912ms CPU, 0.55s total GPU, 0.59s total wall, 464x 
Pass: Batch: 1.147083ms GPU, 0.53s total GPU, 0.53s total wall, 464x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.179792ms GPU, 1.204719ms CPU, 0.38s total GPU, 0.41s total wall, 324x 
Pass: Batch: 1.145719ms GPU, 0.52s total GPU, 0.52s total wall, 456x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.777935ms GPU, 0.802824ms CPU, 0.38s total GPU, 0.43s total wall, 494x 
Pass: Batch: 0.748769ms GPU, 0.52s total GPU, 0.52s total wall, 696x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.605287ms GPU, 0.628824ms CPU, 0.30s total GPU, 0.35s total wall, 500x 
Pass: Batch: 0.571196ms GPU, 0.52s total GPU, 0.52s total wall, 914x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.595180ms GPU, 1.620022ms CPU, 0.71s total GPU, 0.75s total wall, 446x 
Pass: Batch: 1.561090ms GPU, 0.70s total GPU, 0.70s total wall, 446x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.080456ms GPU, 0.104507ms CPU, 0.03s total GPU, 0.05s total wall, 328x 
Pass: Batch: 0.011981ms GPU, 0.71s total GPU, 0.71s total wall, 59304x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.080511ms GPU, 0.104901ms CPU, 0.02s total GPU, 0.05s total wall, 302x 
Pass: Batch: 0.012283ms GPU, 0.73s total GPU, 0.73s total wall, 59304x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.080511ms GPU, 0.104695ms CPU, 0.04s total GPU, 0.08s total wall, 492x 
Pass: Batch: 0.011878ms GPU, 0.70s total GPU, 0.70s total wall, 59304x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.085200ms GPU, 0.114503ms CPU, 0.03s total GPU, 0.06s total wall, 366x 
Pass: Batch: 0.024007ms GPU, 1.02s total GPU, 1.02s total wall, 42681x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.080404ms GPU, 0.104270ms CPU, 0.03s total GPU, 0.05s total wall, 324x 
Pass: Batch: 0.021383ms GPU, 1.00s total GPU, 1.00s total wall, 46725x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.163714ms GPU, 0.193412ms CPU, 0.06s total GPU, 0.10s total wall, 388x 
Pass: Batch: 0.097492ms GPU, 1.42s total GPU, 1.42s total wall, 14544x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.277595ms GPU, 0.301207ms CPU, 0.11s total GPU, 0.14s total wall, 398x 
Pass: Batch: 0.263997ms GPU, 0.51s total GPU, 0.51s total wall, 1932x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.164432ms GPU, 0.193275ms CPU, 0.08s total GPU, 0.13s total wall, 504x 
Pass: Batch: 0.099573ms GPU, 1.43s total GPU, 1.43s total wall, 14409x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.697627ms GPU, 0.721401ms CPU, 0.30s total GPU, 0.34s total wall, 436x 
Pass: Batch: 0.684201ms GPU, 0.52s total GPU, 0.52s total wall, 762x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.238511ms GPU, 0.274184ms CPU, 0.07s total GPU, 0.10s total wall, 308x 
Pass: Batch: 0.175885ms GPU, 1.48s total GPU, 1.48s total wall, 8424x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.810104ms GPU, 0.834818ms CPU, 0.33s total GPU, 0.36s total wall, 402x 
Pass: Batch: 0.795040ms GPU, 0.52s total GPU, 0.52s total wall, 653x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.287609ms GPU, 0.315391ms CPU, 0.09s total GPU, 0.12s total wall, 326x 
Pass: Batch: 0.226010ms GPU, 1.50s total GPU, 1.50s total wall, 6615x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.817713ms GPU, 0.841168ms CPU, 0.27s total GPU, 0.30s total wall, 336x 
Pass: Batch: 0.800353ms GPU, 0.52s total GPU, 0.52s total wall, 652x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.485773ms GPU, 0.514237ms CPU, 0.18s total GPU, 0.21s total wall, 366x 
Pass: Batch: 0.420807ms GPU, 0.51s total GPU, 0.51s total wall, 1220x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.818177ms GPU, 0.841801ms CPU, 0.31s total GPU, 0.34s total wall, 376x 
Pass: Batch: 0.800421ms GPU, 0.52s total GPU, 0.52s total wall, 652x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.878507ms GPU, 0.916541ms CPU, 0.30s total GPU, 0.33s total wall, 338x 
Pass: Batch: 0.810808ms GPU, 0.52s total GPU, 0.52s total wall, 640x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.817387ms GPU, 0.840639ms CPU, 0.38s total GPU, 0.42s total wall, 462x 
Pass: Batch: 0.800483ms GPU, 0.52s total GPU, 0.52s total wall, 652x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.085426ms GPU, 0.113804ms CPU, 0.04s total GPU, 0.08s total wall, 428x 
Pass: Batch: 0.024276ms GPU, 1.01s total GPU, 1.01s total wall, 41673x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.082037ms GPU, 0.105948ms CPU, 0.03s total GPU, 0.06s total wall, 366x 
Pass: Batch: 0.021241ms GPU, 1.02s total GPU, 1.02s total wall, 48183x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.175728ms GPU, 0.205750ms CPU, 0.07s total GPU, 0.10s total wall, 388x 
Pass: Batch: 0.109476ms GPU, 1.44s total GPU, 1.44s total wall, 13161x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.344677ms GPU, 0.369458ms CPU, 0.16s total GPU, 0.19s total wall, 454x 
Pass: Batch: 0.337096ms GPU, 0.52s total GPU, 0.52s total wall, 1552x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.176071ms GPU, 0.204862ms CPU, 0.06s total GPU, 0.09s total wall, 330x 
Pass: Batch: 0.111626ms GPU, 1.42s total GPU, 1.42s total wall, 12741x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.759154ms GPU, 0.783458ms CPU, 0.53s total GPU, 0.59s total wall, 700x 
Pass: Batch: 0.748564ms GPU, 0.52s total GPU, 0.52s total wall, 700x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.202995ms GPU, 0.232680ms CPU, 0.12s total GPU, 0.17s total wall, 598x 
Pass: Batch: 0.141723ms GPU, 1.46s total GPU, 1.46s total wall, 10278x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.841290ms GPU, 0.864996ms CPU, 0.42s total GPU, 0.47s total wall, 504x 
Pass: Batch: 0.827759ms GPU, 0.52s total GPU, 0.52s total wall, 631x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.314829ms GPU, 0.342829ms CPU, 0.18s total GPU, 0.23s total wall, 580x 
Pass: Batch: 0.254180ms GPU, 0.51s total GPU, 0.51s total wall, 1992x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.931325ms GPU, 0.955015ms CPU, 0.31s total GPU, 0.34s total wall, 334x 
Pass: Batch: 0.918184ms GPU, 0.52s total GPU, 0.52s total wall, 569x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.532742ms GPU, 0.561879ms CPU, 0.19s total GPU, 0.22s total wall, 362x 
Pass: Batch: 0.476430ms GPU, 0.52s total GPU, 0.52s total wall, 1101x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 1.008119ms GPU, 1.032133ms CPU, 0.45s total GPU, 0.49s total wall, 446x 
Pass: Batch: 0.986863ms GPU, 0.52s total GPU, 0.52s total wall, 529x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.970734ms GPU, 0.999867ms CPU, 0.59s total GPU, 0.65s total wall, 612x 
Pass: Batch: 0.923389ms GPU, 0.57s total GPU, 0.57s total wall, 612x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.883930ms GPU, 0.916571ms CPU, 0.38s total GPU, 0.42s total wall, 432x 
Pass: Batch: 0.884388ms GPU, 0.53s total GPU, 0.53s total wall, 598x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.085534ms GPU, 0.114575ms CPU, 0.04s total GPU, 0.09s total wall, 520x 
Pass: Batch: 0.024271ms GPU, 1.01s total GPU, 1.01s total wall, 41673x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.081792ms GPU, 0.105915ms CPU, 0.03s total GPU, 0.05s total wall, 324x 
Pass: Batch: 0.021240ms GPU, 1.02s total GPU, 1.02s total wall, 48183x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.174499ms GPU, 0.203195ms CPU, 0.06s total GPU, 0.09s total wall, 362x 
Pass: Batch: 0.108321ms GPU, 1.44s total GPU, 1.44s total wall, 13317x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.328577ms GPU, 0.353117ms CPU, 0.13s total GPU, 0.16s total wall, 390x 
Pass: Batch: 0.318086ms GPU, 0.52s total GPU, 0.52s total wall, 1631x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.174941ms GPU, 0.204180ms CPU, 0.06s total GPU, 0.09s total wall, 334x 
Pass: Batch: 0.110492ms GPU, 1.42s total GPU, 1.42s total wall, 12870x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 0.726135ms GPU, 0.750639ms CPU, 0.39s total GPU, 0.44s total wall, 540x 
Pass: Batch: 0.712794ms GPU, 0.52s total GPU, 0.52s total wall, 731x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.201646ms GPU, 0.230482ms CPU, 0.06s total GPU, 0.09s total wall, 308x 
Pass: Batch: 0.140640ms GPU, 1.46s total GPU, 1.46s total wall, 10347x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 0.817633ms GPU, 0.841174ms CPU, 0.34s total GPU, 0.37s total wall, 416x 
Pass: Batch: 0.801608ms GPU, 0.52s total GPU, 0.52s total wall, 650x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.313451ms GPU, 0.341566ms CPU, 0.11s total GPU, 0.13s total wall, 336x 
Pass: Batch: 0.252348ms GPU, 0.50s total GPU, 0.50s total wall, 1984x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 0.935726ms GPU, 0.959687ms CPU, 0.33s total GPU, 0.36s total wall, 350x 
Pass: Batch: 0.920663ms GPU, 0.52s total GPU, 0.52s total wall, 566x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 0.532754ms GPU, 0.561730ms CPU, 0.23s total GPU, 0.27s total wall, 438x 
Pass: Batch: 0.476389ms GPU, 0.53s total GPU, 0.53s total wall, 1105x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 1.012145ms GPU, 1.036489ms CPU, 0.49s total GPU, 0.53s total wall, 480x 
Pass: Batch: 0.992318ms GPU, 0.52s total GPU, 0.52s total wall, 526x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 0.971450ms GPU, 1.000608ms CPU, 0.60s total GPU, 0.65s total wall, 614x 
Pass: Batch: 0.921577ms GPU, 0.57s total GPU, 0.57s total wall, 614x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 0.874471ms GPU, 0.901422ms CPU, 0.49s total GPU, 0.54s total wall, 566x 
Pass: Batch: 0.871197ms GPU, 0.53s total GPU, 0.53s total wall, 603x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.085356ms GPU, 0.113955ms CPU, 0.05s total GPU, 0.09s total wall, 530x 
Pass: Batch: 0.024189ms GPU, 1.03s total GPU, 1.03s total wall, 42570x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.081639ms GPU, 0.105588ms CPU, 0.03s total GPU, 0.05s total wall, 328x 
Pass: Batch: 0.021269ms GPU, 1.02s total GPU, 1.02s total wall, 48183x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.237978ms GPU, 0.271336ms CPU, 0.10s total GPU, 0.14s total wall, 414x 
Pass: Batch: 0.171545ms GPU, 1.49s total GPU, 1.49s total wall, 8664x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.418239ms GPU, 0.446210ms CPU, 0.32s total GPU, 0.38s total wall, 764x 
Pass: Batch: 0.411350ms GPU, 0.52s total GPU, 0.52s total wall, 1265x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.238513ms GPU, 0.269509ms CPU, 0.09s total GPU, 0.12s total wall, 374x 
Pass: Batch: 0.173970ms GPU, 1.48s total GPU, 1.48s total wall, 8517x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.986046ms GPU, 1.009820ms CPU, 0.79s total GPU, 0.86s total wall, 802x 
Pass: Batch: 0.980488ms GPU, 0.79s total GPU, 0.79s total wall, 802x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.280948ms GPU, 0.310113ms CPU, 0.17s total GPU, 0.22s total wall, 588x 
Pass: Batch: 0.218734ms GPU, 1.50s total GPU, 1.50s total wall, 6858x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 1.198206ms GPU, 1.223196ms CPU, 0.97s total GPU, 1.04s total wall, 810x 
Pass: Batch: 1.190309ms GPU, 0.96s total GPU, 0.96s total wall, 810x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.451997ms GPU, 0.479862ms CPU, 0.14s total GPU, 0.16s total wall, 306x 
Pass: Batch: 0.390942ms GPU, 0.51s total GPU, 0.51s total wall, 1311x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.316975ms GPU, 1.343757ms CPU, 0.61s total GPU, 0.65s total wall, 464x 
Pass: Batch: 1.309014ms GPU, 0.61s total GPU, 0.61s total wall, 464x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.812494ms GPU, 0.843407ms CPU, 0.40s total GPU, 0.45s total wall, 498x 
Pass: Batch: 0.748323ms GPU, 0.52s total GPU, 0.52s total wall, 692x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.360206ms GPU, 1.385174ms CPU, 0.47s total GPU, 0.50s total wall, 344x 
Pass: Batch: 1.352381ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.528395ms GPU, 1.558726ms CPU, 0.57s total GPU, 0.61s total wall, 376x 
Pass: Batch: 1.461986ms GPU, 0.55s total GPU, 0.55s total wall, 376x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.390016ms GPU, 1.414352ms CPU, 0.48s total GPU, 0.51s total wall, 346x 
Pass: Batch: 1.382833ms GPU, 0.52s total GPU, 0.52s total wall, 378x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.085517ms GPU, 0.114425ms CPU, 0.03s total GPU, 0.06s total wall, 332x 
Pass: Batch: 0.024391ms GPU, 1.01s total GPU, 1.01s total wall, 41568x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.081124ms GPU, 0.104728ms CPU, 0.03s total GPU, 0.07s total wall, 416x 
Pass: Batch: 0.021624ms GPU, 1.04s total GPU, 1.04s total wall, 48183x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.189257ms GPU, 0.217357ms CPU, 0.06s total GPU, 0.09s total wall, 320x 
Pass: Batch: 0.122615ms GPU, 1.45s total GPU, 1.45s total wall, 11787x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.529494ms GPU, 0.554058ms CPU, 0.22s total GPU, 0.25s total wall, 418x 
Pass: Batch: 0.513728ms GPU, 0.52s total GPU, 0.52s total wall, 1011x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.190058ms GPU, 0.218066ms CPU, 0.08s total GPU, 0.11s total wall, 416x 
Pass: Batch: 0.125821ms GPU, 1.45s total GPU, 1.45s total wall, 11505x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 1.192827ms GPU, 1.216947ms CPU, 0.46s total GPU, 0.49s total wall, 388x 
Pass: Batch: 1.183572ms GPU, 0.51s total GPU, 0.51s total wall, 429x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.285306ms GPU, 0.314498ms CPU, 0.09s total GPU, 0.12s total wall, 326x 
Pass: Batch: 0.223751ms GPU, 0.50s total GPU, 0.50s total wall, 2235x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 1.377823ms GPU, 1.401279ms CPU, 0.46s total GPU, 0.49s total wall, 336x 
Pass: Batch: 1.368885ms GPU, 0.52s total GPU, 0.52s total wall, 382x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 0.480791ms GPU, 0.509099ms CPU, 0.18s total GPU, 0.21s total wall, 378x 
Pass: Batch: 0.417642ms GPU, 0.51s total GPU, 0.51s total wall, 1226x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.480823ms GPU, 1.505414ms CPU, 0.75s total GPU, 0.79s total wall, 506x 
Pass: Batch: 1.471304ms GPU, 0.74s total GPU, 0.74s total wall, 506x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 0.873145ms GPU, 0.902896ms CPU, 0.53s total GPU, 0.58s total wall, 604x 
Pass: Batch: 0.806826ms GPU, 0.52s total GPU, 0.52s total wall, 644x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 1.517212ms GPU, 1.543361ms CPU, 0.66s total GPU, 0.70s total wall, 438x 
Pass: Batch: 1.508086ms GPU, 0.66s total GPU, 0.66s total wall, 438x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.657870ms GPU, 1.688416ms CPU, 1.05s total GPU, 1.10s total wall, 632x 
Pass: Batch: 1.592727ms GPU, 1.01s total GPU, 1.01s total wall, 632x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.549348ms GPU, 1.573687ms CPU, 0.58s total GPU, 0.61s total wall, 372x 
Pass: Batch: 1.539488ms GPU, 0.57s total GPU, 0.57s total wall, 372x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.085384ms GPU, 0.114297ms CPU, 0.04s total GPU, 0.08s total wall, 456x 
Pass: Batch: 0.024184ms GPU, 1.01s total GPU, 1.01s total wall, 41673x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.081707ms GPU, 0.105651ms CPU, 0.05s total GPU, 0.10s total wall, 590x 
Pass: Batch: 0.021266ms GPU, 1.02s total GPU, 1.02s total wall, 48183x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.239147ms GPU, 0.269913ms CPU, 0.14s total GPU, 0.19s total wall, 572x 
Pass: Batch: 0.172843ms GPU, 1.48s total GPU, 1.48s total wall, 8565x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.606238ms GPU, 0.630862ms CPU, 0.39s total GPU, 0.44s total wall, 648x 
Pass: Batch: 0.598937ms GPU, 0.53s total GPU, 0.53s total wall, 878x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.239788ms GPU, 0.268645ms CPU, 0.11s total GPU, 0.15s total wall, 460x 
Pass: Batch: 0.175150ms GPU, 1.48s total GPU, 1.48s total wall, 8472x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 1.351356ms GPU, 1.375399ms CPU, 0.60s total GPU, 0.63s total wall, 442x 
Pass: Batch: 1.337863ms GPU, 0.59s total GPU, 0.59s total wall, 442x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.287284ms GPU, 0.315555ms CPU, 0.11s total GPU, 0.14s total wall, 374x 
Pass: Batch: 0.225820ms GPU, 0.50s total GPU, 0.50s total wall, 2215x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 1.515461ms GPU, 1.541012ms CPU, 0.51s total GPU, 0.54s total wall, 336x 
Pass: Batch: 1.499388ms GPU, 0.52s total GPU, 0.52s total wall, 349x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.477147ms GPU, 0.505711ms CPU, 0.22s total GPU, 0.26s total wall, 462x 
Pass: Batch: 0.415747ms GPU, 0.51s total GPU, 0.51s total wall, 1229x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 1.525702ms GPU, 1.550374ms CPU, 0.53s total GPU, 0.56s total wall, 346x 
Pass: Batch: 1.507868ms GPU, 0.52s total GPU, 0.52s total wall, 347x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.865360ms GPU, 0.895035ms CPU, 0.43s total GPU, 0.47s total wall, 500x 
Pass: Batch: 0.799844ms GPU, 0.52s total GPU, 0.52s total wall, 649x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 1.528388ms GPU, 1.553816ms CPU, 0.55s total GPU, 0.58s total wall, 360x 
Pass: Batch: 1.510744ms GPU, 0.54s total GPU, 0.54s total wall, 360x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.634623ms GPU, 1.663915ms CPU, 0.65s total GPU, 0.68s total wall, 398x 
Pass: Batch: 1.566352ms GPU, 0.62s total GPU, 0.62s total wall, 398x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.531263ms GPU, 1.556668ms CPU, 0.53s total GPU, 0.56s total wall, 348x 
Pass: Batch: 1.513948ms GPU, 0.53s total GPU, 0.53s total wall, 348x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.085234ms GPU, 0.114522ms CPU, 0.04s total GPU, 0.07s total wall, 414x 
Pass: Batch: 0.024108ms GPU, 1.00s total GPU, 1.00s total wall, 41673x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.080401ms GPU, 0.104843ms CPU, 0.05s total GPU, 0.10s total wall, 572x 
Pass: Batch: 0.021360ms GPU, 1.00s total GPU, 1.00s total wall, 46725x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.113793ms GPU, 0.142383ms CPU, 0.04s total GPU, 0.07s total wall, 326x 
Pass: Batch: 0.045180ms GPU, 1.27s total GPU, 1.27s total wall, 28035x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.148904ms GPU, 0.173177ms CPU, 0.05s total GPU, 0.09s total wall, 356x 
Pass: Batch: 0.095379ms GPU, 1.43s total GPU, 1.43s total wall, 14970x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.129963ms GPU, 0.158336ms CPU, 0.05s total GPU, 0.08s total wall, 384x 
Pass: Batch: 0.067135ms GPU, 1.34s total GPU, 1.34s total wall, 19968x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.296960ms GPU, 0.321110ms CPU, 0.11s total GPU, 0.14s total wall, 360x 
Pass: Batch: 0.205282ms GPU, 1.48s total GPU, 1.48s total wall, 7203x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.156447ms GPU, 0.184814ms CPU, 0.06s total GPU, 0.10s total wall, 382x 
Pass: Batch: 0.102047ms GPU, 1.38s total GPU, 1.38s total wall, 13533x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.382224ms GPU, 0.407708ms CPU, 0.12s total GPU, 0.15s total wall, 324x 
Pass: Batch: 0.280846ms GPU, 0.50s total GPU, 0.50s total wall, 1789x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.240915ms GPU, 0.269195ms CPU, 0.11s total GPU, 0.15s total wall, 446x 
Pass: Batch: 0.205505ms GPU, 0.50s total GPU, 0.50s total wall, 2435x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.462830ms GPU, 0.486185ms CPU, 0.18s total GPU, 0.22s total wall, 392x 
Pass: Batch: 0.383738ms GPU, 0.52s total GPU, 0.52s total wall, 1345x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.387260ms GPU, 0.420570ms CPU, 0.19s total GPU, 0.24s total wall, 488x 
Pass: Batch: 0.350366ms GPU, 0.51s total GPU, 0.51s total wall, 1468x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.542524ms GPU, 0.565822ms CPU, 0.21s total GPU, 0.24s total wall, 378x 
Pass: Batch: 0.475951ms GPU, 0.52s total GPU, 0.52s total wall, 1100x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.669446ms GPU, 0.698617ms CPU, 0.45s total GPU, 0.51s total wall, 666x 
Pass: Batch: 0.629400ms GPU, 0.52s total GPU, 0.52s total wall, 833x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.610399ms GPU, 0.634509ms CPU, 0.52s total GPU, 0.59s total wall, 844x 
Pass: Batch: 0.572813ms GPU, 0.52s total GPU, 0.52s total wall, 912x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.085018ms GPU, 0.114299ms CPU, 0.03s total GPU, 0.06s total wall, 322x 
Pass: Batch: 0.023938ms GPU, 1.03s total GPU, 1.03s total wall, 42831x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.080486ms GPU, 0.104511ms CPU, 0.04s total GPU, 0.07s total wall, 442x 
Pass: Batch: 0.021264ms GPU, 1.02s total GPU, 1.02s total wall, 48183x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.091920ms GPU, 0.119621ms CPU, 0.04s total GPU, 0.08s total wall, 470x 
Pass: Batch: 0.025383ms GPU, 1.09s total GPU, 1.09s total wall, 42831x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.080494ms GPU, 0.104122ms CPU, 0.04s total GPU, 0.07s total wall, 442x 
Pass: Batch: 0.021436ms GPU, 0.97s total GPU, 0.97s total wall, 45351x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.092457ms GPU, 0.120374ms CPU, 0.04s total GPU, 0.08s total wall, 476x 
Pass: Batch: 0.027991ms GPU, 1.13s total GPU, 1.13s total wall, 40377x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.080491ms GPU, 0.104273ms CPU, 0.03s total GPU, 0.05s total wall, 330x 
Pass: Batch: 0.021508ms GPU, 1.00s total GPU, 1.01s total wall, 46725x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.094161ms GPU, 0.122469ms CPU, 0.03s total GPU, 0.06s total wall, 358x 
Pass: Batch: 0.031981ms GPU, 1.17s total GPU, 1.17s total wall, 36711x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.080412ms GPU, 0.104743ms CPU, 0.03s total GPU, 0.07s total wall, 400x 
Pass: Batch: 0.021507ms GPU, 1.01s total GPU, 1.01s total wall, 46992x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.097439ms GPU, 0.126486ms CPU, 0.06s total GPU, 0.11s total wall, 628x 
Pass: Batch: 0.034765ms GPU, 1.20s total GPU, 1.20s total wall, 34407x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.080439ms GPU, 0.104429ms CPU, 0.03s total GPU, 0.07s total wall, 412x 
Pass: Batch: 0.021527ms GPU, 1.01s total GPU, 1.01s total wall, 46725x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.103976ms GPU, 0.132379ms CPU, 0.03s total GPU, 0.06s total wall, 318x 
Pass: Batch: 0.038094ms GPU, 1.25s total GPU, 1.25s total wall, 32916x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.080435ms GPU, 0.103972ms CPU, 0.03s total GPU, 0.06s total wall, 384x 
Pass: Batch: 0.021554ms GPU, 0.95s total GPU, 0.95s total wall, 44094x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.112766ms GPU, 0.142777ms CPU, 0.03s total GPU, 0.06s total wall, 308x 
Pass: Batch: 0.041563ms GPU, 1.31s total GPU, 1.31s total wall, 31467x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.080456ms GPU, 0.104802ms CPU, 0.04s total GPU, 0.08s total wall, 458x 
Pass: Batch: 0.021523ms GPU, 1.01s total GPU, 1.01s total wall, 46725x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 4090

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |           Native_FP64 |   1048576 |    300x | 802.341 us | 0.49% | 778.206 us | 0.07% |   1.347G |    673x | 773.650 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |    466x | 802.292 us | 0.39% | 778.388 us | 0.08% |   1.347G |    673x | 773.625 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |    318x | 801.971 us | 0.28% | 778.184 us | 0.07% |   1.347G |    673x | 773.660 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    570x | 825.603 us | 0.69% | 801.017 us | 0.15% |   1.309G |    666x | 781.364 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    304x | 825.727 us | 0.90% | 800.960 us | 0.13% |   1.309G |    667x | 781.318 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    332x | 824.826 us | 0.42% | 800.820 us | 0.13% |   1.309G |    668x | 781.231 us |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |    428x | 979.723 us | 0.99% | 954.467 us | 0.42% |   1.099G |    578x | 888.796 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    382x | 980.313 us | 0.74% | 955.810 us | 0.44% |   1.097G |    588x | 888.557 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    444x | 973.824 us | 0.94% | 949.334 us | 0.44% |   1.105G |    587x | 881.366 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    342x | 914.132 us | 1.70% | 884.401 us | 0.49% |   1.186G |    596x | 898.323 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    564x | 927.139 us | 1.83% | 896.138 us | 1.20% |   1.170G |    598x | 897.789 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    528x | 921.745 us | 2.94% | 887.123 us | 0.60% |   1.182G |    597x | 891.249 us |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    464x | 933.639 us | 1.50% | 905.877 us | 1.36% |   1.158G |   1731x | 859.568 us |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    526x | 930.588 us | 1.52% | 902.850 us | 1.16% |   1.161G |   1740x | 858.578 us |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    462x | 925.868 us | 1.39% | 899.964 us | 1.13% |   1.165G |   1761x | 851.261 us |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    390x | 892.613 us | 1.01% | 867.407 us | 0.60% |   1.209G |    609x | 881.144 us |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    556x | 901.488 us | 1.37% | 875.009 us | 0.77% |   1.198G |    608x | 876.441 us |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    504x | 904.747 us | 1.34% | 877.803 us | 0.43% |   1.195G |    601x | 880.439 us |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    372x | 824.829 us | 1.12% | 800.465 us | 1.05% |   1.310G |    729x | 713.392 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    390x | 821.802 us | 0.59% | 798.019 us | 0.14% |   1.314G |    730x | 713.840 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    408x | 820.057 us | 1.15% | 794.844 us | 0.15% |   1.319G |    731x | 710.770 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    438x | 716.888 us | 1.31% | 691.555 us | 0.39% |   1.516G |    769x | 675.909 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    560x | 723.517 us | 0.87% | 699.527 us | 0.68% |   1.499G |    763x | 678.093 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    350x | 717.530 us | 1.16% | 692.479 us | 0.59% |   1.514G |    771x | 675.573 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    306x |   1.572 ms | 0.15% |   1.548 ms | 0.05% | 677.199M |    340x |   1.538 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    330x |   1.395 ms | 0.48% |   1.370 ms | 0.06% | 765.290M |    384x |   1.361 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    420x |   1.121 ms | 0.67% |   1.096 ms | 0.06% | 957.073M |    481x |   1.086 ms |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    354x |   1.557 ms | 0.38% |   1.533 ms | 0.06% | 684.107M |    354x |   1.524 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    406x |   1.381 ms | 0.12% |   1.358 ms | 0.07% | 772.346M |    406x |   1.349 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    502x |   1.110 ms | 0.26% |   1.087 ms | 0.10% | 965.006M |    502x |   1.079 ms |           0 |    PASS |
|            Random | inline |      SoftFloat_Inline |   1048576 |    510x |   3.376 ms | 0.25% |   3.351 ms | 0.23% | 312.874M |    510x |   3.191 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    634x |   3.251 ms | 0.12% |   3.227 ms | 0.04% | 324.959M |    634x |   3.051 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    644x |   2.972 ms | 0.24% |   2.947 ms | 0.08% | 355.809M |    644x |   2.803 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    512x |   1.540 ms | 0.48% |   1.515 ms | 0.18% | 692.102M |    512x |   1.506 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    362x |   1.361 ms | 0.28% |   1.338 ms | 0.14% | 783.964M |    395x |   1.327 ms |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    466x |   1.063 ms | 0.28% |   1.039 ms | 0.15% |   1.009G |    507x |   1.028 ms |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    372x | 942.843 us | 1.12% | 909.868 us | 0.06% |   1.152G |    564x | 900.388 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    702x | 934.330 us | 0.69% | 908.411 us | 0.09% |   1.154G |    702x | 897.682 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    420x | 946.155 us | 0.21% | 922.694 us | 0.07% |   1.136G |    572x | 911.786 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    560x | 956.507 us | 0.62% | 932.080 us | 0.24% |   1.125G |    564x | 944.021 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    352x | 959.724 us | 0.62% | 935.524 us | 0.40% |   1.121G |    569x | 933.184 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    712x | 973.390 us | 0.85% | 948.831 us | 0.44% |   1.105G |    712x | 942.723 us |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |    334x | 248.532 us | 1.07% | 225.072 us | 0.41% |   4.659G |   2357x | 216.559 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    342x | 248.942 us | 1.57% | 225.734 us | 0.66% |   4.645G |   2357x | 216.146 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |    416x | 247.547 us | 1.35% | 223.953 us | 0.54% |   4.682G |   2368x | 211.773 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    496x | 583.257 us | 0.81% | 559.109 us | 0.32% |   1.875G |    962x | 536.853 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    400x | 583.378 us | 0.97% | 558.829 us | 0.30% |   1.876G |    970x | 536.747 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    450x | 583.518 us | 1.23% | 559.028 us | 0.31% |   1.876G |    975x | 536.991 us |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |    536x | 582.358 us | 1.31% | 557.831 us | 0.91% |   1.880G |   2733x | 535.671 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    586x | 583.751 us | 1.31% | 559.227 us | 0.92% |   1.875G |   2703x | 534.711 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    584x | 583.168 us | 1.29% | 558.538 us | 0.87% |   1.877G |   2778x | 534.572 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    462x | 833.020 us | 0.72% | 808.497 us | 0.31% |   1.297G |    660x | 792.104 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    704x | 833.222 us | 0.82% | 808.556 us | 0.31% |   1.297G |    704x | 792.038 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    406x | 833.282 us | 0.93% | 808.453 us | 0.29% |   1.297G |    659x | 792.076 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    392x | 158.917 us | 2.41% | 135.586 us | 0.63% |   7.734G |  11679x | 128.086 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    416x | 159.866 us | 5.81% | 135.834 us | 0.63% |   7.720G |  11664x | 128.296 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    340x | 157.221 us | 1.56% | 133.912 us | 0.60% |   7.830G |  11679x | 124.592 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    458x | 579.837 us | 0.74% | 556.160 us | 0.29% |   1.885G |    969x | 533.864 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    436x | 580.415 us | 1.15% | 556.107 us | 0.29% |   1.886G |    975x | 533.731 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    462x | 579.869 us | 0.96% | 556.023 us | 0.29% |   1.886G |    973x | 533.722 us |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    436x | 256.190 us | 1.83% | 232.205 us | 0.67% |   4.516G |   2357x | 215.377 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    558x | 257.500 us | 2.12% | 233.415 us | 0.87% |   4.492G |   2315x | 217.645 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    364x | 264.495 us | 3.57% | 239.545 us | 0.79% |   4.377G |   6759x | 218.088 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    306x | 582.913 us | 1.01% | 558.459 us | 0.31% |   1.878G |    967x | 536.242 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    432x | 583.243 us | 1.40% | 558.373 us | 0.33% |   1.878G |    966x | 536.246 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    428x | 582.758 us | 1.00% | 558.381 us | 0.34% |   1.878G |    973x | 536.094 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    428x | 896.409 us | 0.95% | 870.851 us | 0.10% |   1.204G |    617x | 842.919 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    336x | 895.997 us | 0.79% | 870.823 us | 0.10% |   1.204G |    601x | 842.870 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    378x | 897.851 us | 0.85% | 872.515 us | 0.10% |   1.202G |    599x | 844.795 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    574x | 941.343 us | 1.07% | 907.329 us | 0.15% |   1.156G |    590x | 896.514 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    416x | 943.069 us | 0.69% | 911.846 us | 0.44% |   1.150G |    589x | 892.959 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    360x | 941.881 us | 1.00% | 910.400 us | 0.37% |   1.152G |    589x | 886.412 us |         442 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    454x |   1.719 ms | 0.41% |   1.694 ms | 0.18% | 619.074M |    454x |   1.597 ms |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    602x |   1.719 ms | 0.43% |   1.694 ms | 0.20% | 618.963M |    602x |   1.597 ms |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    620x |   1.818 ms | 0.32% |   1.794 ms | 0.09% | 584.526M |    620x |   1.690 ms |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    378x |   1.550 ms | 0.41% |   1.525 ms | 0.08% | 687.427M |    378x |   1.510 ms |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    326x |   1.555 ms | 0.44% |   1.530 ms | 0.08% | 685.275M |    346x |   1.512 ms |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    432x |   1.659 ms | 0.08% |   1.636 ms | 0.08% | 640.930M |    432x |   1.618 ms |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    322x | 817.747 us | 0.92% | 792.674 us | 0.12% |   1.323G |    691x | 753.018 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    328x | 817.851 us | 0.98% | 792.365 us | 0.13% |   1.323G |    690x | 752.662 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    496x | 816.490 us | 0.93% | 791.306 us | 0.14% |   1.325G |    689x | 751.045 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    420x |   1.204 ms | 0.57% |   1.180 ms | 0.19% | 888.727M |    454x |   1.150 ms |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    486x |   1.205 ms | 0.48% |   1.180 ms | 0.20% | 888.470M |    486x |   1.150 ms |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    508x |   1.204 ms | 0.47% |   1.180 ms | 0.19% | 888.601M |    508x |   1.150 ms |      204580 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    444x |   1.066 ms | 0.75% |   1.041 ms | 0.08% |   1.007G |    528x | 989.126 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    394x |   1.067 ms | 0.82% |   1.041 ms | 0.07% |   1.007G |    528x | 989.130 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    434x |   1.067 ms | 0.69% |   1.041 ms | 0.07% |   1.007G |    528x | 989.568 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    810x |   1.204 ms | 0.62% |   1.179 ms | 0.20% | 889.649M |    810x |   1.154 ms |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    464x |   1.204 ms | 0.63% |   1.179 ms | 0.21% | 889.573M |    464x |   1.147 ms |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    324x |   1.205 ms | 0.61% |   1.180 ms | 0.32% | 888.781M |    456x |   1.146 ms |      425368 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |    494x | 802.824 us | 1.05% | 777.935 us | 0.32% |   1.348G |    696x | 748.769 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    500x | 628.824 us | 0.55% | 605.287 us | 0.37% |   1.732G |    914x | 571.196 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    446x |   1.620 ms | 0.56% |   1.595 ms | 0.40% | 657.340M |    446x |   1.561 ms |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |    328x | 104.507 us | 4.47% |  80.456 us | 0.67% |  13.033G |  59304x |  11.981 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    302x | 104.901 us | 5.29% |  80.511 us | 0.66% |  13.024G |  59304x |  12.283 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    492x | 104.695 us | 5.33% |  80.511 us | 0.63% |  13.024G |  59304x |  11.878 us |      931956 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA GeForce RTX 4090

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |       Native_FP64 |   1048576 |    366x | 114.503 us | 7.31% |  85.200 us | 0.71% |  12.307G |  42681x |  24.007 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |    324x | 104.270 us | 5.49% |  80.404 us | 0.69% |  13.041G |  46725x |  21.383 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    388x | 193.412 us | 3.57% | 163.714 us | 0.52% |   6.405G |  14544x |  97.492 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    398x | 301.207 us | 2.01% | 277.595 us | 1.62% |   3.777G |   1932x | 263.997 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    504x | 193.275 us | 2.95% | 164.432 us | 0.48% |   6.377G |  14409x |  99.573 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    436x | 721.401 us | 0.90% | 697.627 us | 0.68% |   1.503G |    762x | 684.201 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    308x | 274.184 us | 5.17% | 238.511 us | 0.32% |   4.396G |   8424x | 175.885 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    402x | 834.818 us | 0.77% | 810.104 us | 0.30% |   1.294G |    653x | 795.040 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    326x | 315.391 us | 0.92% | 287.609 us | 0.28% |   3.646G |   6615x | 226.010 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    336x | 841.168 us | 0.31% | 817.713 us | 0.13% |   1.282G |    652x | 800.353 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    366x | 514.237 us | 1.02% | 485.773 us | 0.20% |   2.159G |   1220x | 420.807 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    376x | 841.801 us | 0.46% | 818.177 us | 0.13% |   1.282G |    652x | 800.421 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    338x | 916.541 us | 1.86% | 878.507 us | 0.11% |   1.194G |    640x | 810.808 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    462x | 840.639 us | 0.13% | 817.387 us | 0.12% |   1.283G |    652x | 800.483 us |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    428x | 113.804 us | 5.30% |  85.426 us | 0.80% |  12.275G |  41673x |  24.276 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |    366x | 105.948 us | 5.23% |  82.037 us | 0.66% |  12.782G |  48183x |  21.241 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    388x | 205.750 us | 4.62% | 175.728 us | 0.48% |   5.967G |  13161x | 109.476 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    454x | 369.458 us | 2.09% | 344.677 us | 0.92% |   3.042G |   1552x | 337.096 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    330x | 204.862 us | 3.60% | 176.071 us | 0.47% |   5.955G |  12741x | 111.626 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    700x | 783.458 us | 0.71% | 759.154 us | 0.33% |   1.381G |    700x | 748.564 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    598x | 232.680 us | 3.85% | 202.995 us | 0.41% |   5.166G |  10278x | 141.723 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    504x | 864.996 us | 0.37% | 841.290 us | 0.26% |   1.246G |    631x | 827.759 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    580x | 342.829 us | 0.90% | 314.829 us | 0.34% |   3.331G |   1992x | 254.180 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    334x | 955.015 us | 0.49% | 931.325 us | 0.33% |   1.126G |    569x | 918.184 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    362x | 561.879 us | 1.48% | 532.742 us | 0.28% |   1.968G |   1101x | 476.430 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    446x |   1.032 ms | 0.85% |   1.008 ms | 0.78% |   1.040G |    529x | 986.863 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    612x | 999.867 us | 0.96% | 970.734 us | 0.66% |   1.080G |    612x | 923.389 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    432x | 916.571 us | 2.02% | 883.930 us | 0.78% |   1.186G |    598x | 884.388 us |       100.00% |           0 |    PASS |
|    compact |       0% |      uFP64_native |   1048576 |    520x | 114.575 us | 7.74% |  85.534 us | 0.74% |  12.259G |  41673x |  24.271 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |    324x | 105.915 us | 7.17% |  81.792 us | 0.60% |  12.820G |  48183x |  21.240 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    362x | 203.195 us | 3.40% | 174.499 us | 0.51% |   6.009G |  13317x | 108.321 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    390x | 353.117 us | 2.23% | 328.577 us | 1.04% |   3.191G |   1631x | 318.086 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    334x | 204.180 us | 4.93% | 174.941 us | 0.50% |   5.994G |  12870x | 110.492 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    540x | 750.639 us | 0.83% | 726.135 us | 0.22% |   1.444G |    731x | 712.794 us |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    308x | 230.482 us | 3.46% | 201.646 us | 0.43% |   5.200G |  10347x | 140.640 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    416x | 841.174 us | 0.57% | 817.633 us | 0.13% |   1.282G |    650x | 801.608 us |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    336x | 341.566 us | 0.99% | 313.451 us | 0.63% |   3.345G |   1984x | 252.348 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    350x | 959.687 us | 0.61% | 935.726 us | 0.31% |   1.121G |    566x | 920.663 us |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    438x | 561.730 us | 1.27% | 532.754 us | 0.56% |   1.968G |   1105x | 476.389 us |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    480x |   1.036 ms | 0.81% |   1.012 ms | 0.60% |   1.036G |    526x | 992.318 us |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    614x |   1.001 ms | 1.20% | 971.450 us | 1.00% |   1.079G |    614x | 921.577 us |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    566x | 901.422 us | 1.47% | 874.471 us | 0.80% |   1.199G |    603x | 871.197 us |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    530x | 113.955 us | 5.15% |  85.356 us | 0.73% |  12.285G |  42570x |  24.189 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |    328x | 105.588 us | 5.27% |  81.639 us | 0.67% |  12.844G |  48183x |  21.269 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    414x | 271.336 us | 5.09% | 237.978 us | 0.41% |   4.406G |   8664x | 171.545 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    764x | 446.210 us | 2.10% | 418.239 us | 1.11% |   2.507G |   1265x | 411.350 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    374x | 269.509 us | 4.29% | 238.513 us | 0.38% |   4.396G |   8517x | 173.970 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    802x |   1.010 ms | 0.61% | 986.046 us | 0.50% |   1.063G |    802x | 980.488 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    588x | 310.113 us | 2.23% | 280.948 us | 0.35% |   3.732G |   6858x | 218.734 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    810x |   1.223 ms | 0.67% |   1.198 ms | 0.36% | 875.122M |    810x |   1.190 ms |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    306x | 479.862 us | 0.53% | 451.997 us | 0.22% |   2.320G |   1311x | 390.942 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    464x |   1.344 ms | 0.56% |   1.317 ms | 0.11% | 796.200M |    464x |   1.309 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    498x | 843.407 us | 1.12% | 812.494 us | 0.13% |   1.291G |    692x | 748.323 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    344x |   1.385 ms | 0.53% |   1.360 ms | 0.07% | 770.895M |    387x |   1.352 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    376x |   1.559 ms | 0.73% |   1.528 ms | 0.08% | 686.064M |    376x |   1.462 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    346x |   1.414 ms | 0.33% |   1.390 ms | 0.07% | 754.363M |    378x |   1.383 ms |       100.00% |           0 |    PASS |
|    compact |       0% |  SoftFloat_Inline |   1048576 |    332x | 114.425 us | 7.09% |  85.517 us | 0.79% |  12.262G |  41568x |  24.391 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |    416x | 104.728 us | 3.34% |  81.124 us | 0.66% |  12.926G |  48183x |  21.624 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    320x | 217.357 us | 2.75% | 189.257 us | 0.53% |   5.540G |  11787x | 122.615 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    418x | 554.058 us | 1.54% | 529.494 us | 0.74% |   1.980G |   1011x | 513.728 us |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |    416x | 218.066 us | 2.41% | 190.058 us | 0.47% |   5.517G |  11505x | 125.821 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    388x |   1.217 ms | 0.54% |   1.193 ms | 0.36% | 879.068M |    429x |   1.184 ms |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    326x | 314.498 us | 2.89% | 285.306 us | 0.34% |   3.675G |   2235x | 223.751 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    336x |   1.401 ms | 0.28% |   1.378 ms | 0.18% | 761.038M |    382x |   1.369 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    378x | 509.099 us | 1.09% | 480.791 us | 0.22% |   2.181G |   1226x | 417.642 us |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    506x |   1.505 ms | 0.54% |   1.481 ms | 0.31% | 708.104M |    506x |   1.471 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |    604x | 902.896 us | 0.91% | 873.145 us | 0.21% |   1.201G |    644x | 806.826 us |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    438x |   1.543 ms | 0.61% |   1.517 ms | 0.19% | 691.120M |    438x |   1.508 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    632x |   1.688 ms | 0.65% |   1.658 ms | 0.29% | 632.484M |    632x |   1.593 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    372x |   1.574 ms | 0.42% |   1.549 ms | 0.11% | 676.785M |    372x |   1.539 ms |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    456x | 114.297 us | 6.22% |  85.384 us | 0.78% |  12.281G |  41673x |  24.184 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |    590x | 105.651 us | 3.81% |  81.707 us | 0.72% |  12.833G |  48183x |  21.266 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    572x | 269.913 us | 3.94% | 239.147 us | 0.40% |   4.385G |   8565x | 172.843 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    648x | 630.862 us | 1.25% | 606.238 us | 0.91% |   1.730G |    878x | 598.937 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    460x | 268.645 us | 2.66% | 239.788 us | 0.33% |   4.373G |   8472x | 175.150 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    442x |   1.375 ms | 0.34% |   1.351 ms | 0.18% | 775.944M |    442x |   1.338 ms |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    374x | 315.555 us | 1.75% | 287.284 us | 0.30% |   3.650G |   2215x | 225.820 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    336x |   1.541 ms | 0.51% |   1.515 ms | 0.05% | 691.919M |    349x |   1.499 ms |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    462x | 505.711 us | 1.06% | 477.147 us | 0.19% |   2.198G |   1229x | 415.747 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    346x |   1.550 ms | 0.40% |   1.526 ms | 0.05% | 687.275M |    347x |   1.508 ms |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    500x | 895.035 us | 0.83% | 865.360 us | 0.12% |   1.212G |    649x | 799.844 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    360x |   1.554 ms | 0.50% |   1.528 ms | 0.05% | 686.067M |    360x |   1.511 ms |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    398x |   1.664 ms | 0.39% |   1.635 ms | 0.06% | 641.479M |    398x |   1.566 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    348x |   1.557 ms | 0.52% |   1.531 ms | 0.06% | 684.778M |    348x |   1.514 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |    FP32_Expansion |   1048576 |    414x | 114.522 us | 7.15% |  85.234 us | 0.77% |  12.302G |  41673x |  24.108 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |    572x | 104.843 us | 7.15% |  80.401 us | 0.66% |  13.042G |  46725x |  21.360 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    326x | 142.383 us | 5.19% | 113.793 us | 0.88% |   9.215G |  28035x |  45.180 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    356x | 173.177 us | 4.12% | 148.904 us | 0.65% |   7.042G |  14970x |  95.379 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    384x | 158.336 us | 4.42% | 129.963 us | 0.78% |   8.068G |  19968x |  67.135 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    360x | 321.110 us | 1.73% | 296.960 us | 0.48% |   3.531G |   7203x | 205.282 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    382x | 184.814 us | 2.89% | 156.447 us | 0.62% |   6.702G |  13533x | 102.047 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    324x | 407.708 us | 2.24% | 382.224 us | 0.37% |   2.743G |   1789x | 280.846 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    446x | 269.195 us | 3.03% | 240.915 us | 0.82% |   4.352G |   2435x | 205.505 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    392x | 486.185 us | 0.78% | 462.830 us | 0.51% |   2.266G |   1345x | 383.738 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    488x | 420.570 us | 3.26% | 387.260 us | 1.01% |   2.708G |   1468x | 350.366 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    378x | 565.822 us | 0.66% | 542.524 us | 0.37% |   1.933G |   1100x | 475.951 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    666x | 698.617 us | 1.48% | 669.446 us | 1.20% |   1.566G |    833x | 629.400 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    844x | 634.509 us | 0.81% | 610.399 us | 0.28% |   1.718G |    912x | 572.813 us |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |    322x | 114.299 us | 8.25% |  85.018 us | 0.71% |  12.334G |  42831x |  23.938 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    442x | 104.511 us | 4.54% |  80.486 us | 0.62% |  13.028G |  48183x |  21.264 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    470x | 119.621 us | 3.46% |  91.920 us | 0.98% |  11.407G |  42831x |  25.383 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    442x | 104.122 us | 2.73% |  80.494 us | 0.68% |  13.027G |  45351x |  21.436 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    476x | 120.374 us | 4.13% |  92.457 us | 0.89% |  11.341G |  40377x |  27.991 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    330x | 104.273 us | 3.37% |  80.491 us | 0.64% |  13.027G |  46725x |  21.508 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    358x | 122.469 us | 5.04% |  94.161 us | 0.91% |  11.136G |  36711x |  31.981 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    400x | 104.743 us | 6.37% |  80.412 us | 0.65% |  13.040G |  46992x |  21.507 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    628x | 126.486 us | 6.26% |  97.439 us | 0.75% |  10.761G |  34407x |  34.765 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    412x | 104.429 us | 3.81% |  80.439 us | 0.66% |  13.036G |  46725x |  21.527 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    318x | 132.379 us | 6.43% | 103.976 us | 0.76% |  10.085G |  32916x |  38.094 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |    384x | 103.972 us | 2.74% |  80.435 us | 0.65% |  13.036G |  44094x |  21.554 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    308x | 142.777 us | 6.46% | 112.766 us | 0.90% |   9.299G |  31467x |  41.563 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    458x | 104.802 us | 5.90% |  80.456 us | 0.67% |  13.033G |  46725x |  21.523 us |       100.00% |           0 |    PASS |
