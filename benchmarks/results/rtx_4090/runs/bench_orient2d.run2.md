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
Run:  [1/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.080560ms GPU, 0.104274ms CPU, 0.02s total GPU, 0.05s total wall, 302x 
Pass: Batch: 0.011927ms GPU, 0.71s total GPU, 0.71s total wall, 59304x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.080529ms GPU, 0.104155ms CPU, 0.03s total GPU, 0.05s total wall, 324x 
Pass: Batch: 0.012093ms GPU, 0.69s total GPU, 0.69s total wall, 57108x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.080517ms GPU, 0.104977ms CPU, 0.03s total GPU, 0.06s total wall, 378x 
Pass: Batch: 0.011864ms GPU, 0.70s total GPU, 0.70s total wall, 59304x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.773806ms GPU, 0.797957ms CPU, 0.27s total GPU, 0.30s total wall, 346x 
Pass: Batch: 0.744290ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.602408ms GPU, 0.627169ms CPU, 0.23s total GPU, 0.27s total wall, 386x 
Pass: Batch: 0.567973ms GPU, 0.52s total GPU, 0.52s total wall, 911x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.595095ms GPU, 1.619436ms CPU, 1.01s total GPU, 1.07s total wall, 636x 
Pass: Batch: 1.560813ms GPU, 0.99s total GPU, 0.99s total wall, 636x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.020756ms GPU, 1.045170ms CPU, 0.33s total GPU, 0.35s total wall, 322x 
Pass: Batch: 0.987746ms GPU, 0.52s total GPU, 0.52s total wall, 529x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.020704ms GPU, 1.045359ms CPU, 0.52s total GPU, 0.56s total wall, 508x 
Pass: Batch: 0.987774ms GPU, 0.52s total GPU, 0.52s total wall, 528x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.020909ms GPU, 1.045295ms CPU, 0.54s total GPU, 0.58s total wall, 526x 
Pass: Batch: 0.987908ms GPU, 0.52s total GPU, 0.52s total wall, 528x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.180602ms GPU, 1.205167ms CPU, 0.56s total GPU, 0.61s total wall, 478x 
Pass: Batch: 1.153896ms GPU, 0.55s total GPU, 0.55s total wall, 478x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.187342ms GPU, 1.213646ms CPU, 0.37s total GPU, 0.40s total wall, 312x 
Pass: Batch: 1.153928ms GPU, 0.52s total GPU, 0.52s total wall, 452x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.187216ms GPU, 1.210945ms CPU, 0.49s total GPU, 0.53s total wall, 416x 
Pass: Batch: 1.153642ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.793505ms GPU, 0.818418ms CPU, 0.24s total GPU, 0.27s total wall, 304x 
Pass: Batch: 0.751589ms GPU, 0.52s total GPU, 0.52s total wall, 691x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.793108ms GPU, 0.817277ms CPU, 0.35s total GPU, 0.39s total wall, 444x 
Pass: Batch: 0.751382ms GPU, 0.52s total GPU, 0.52s total wall, 691x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.792788ms GPU, 0.817959ms CPU, 0.30s total GPU, 0.33s total wall, 380x 
Pass: Batch: 0.750842ms GPU, 0.52s total GPU, 0.52s total wall, 692x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.186379ms GPU, 1.210833ms CPU, 0.45s total GPU, 0.48s total wall, 378x 
Pass: Batch: 1.156607ms GPU, 0.52s total GPU, 0.52s total wall, 451x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.186546ms GPU, 1.210035ms CPU, 0.46s total GPU, 0.49s total wall, 384x 
Pass: Batch: 1.156709ms GPU, 0.52s total GPU, 0.52s total wall, 449x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.186466ms GPU, 1.210018ms CPU, 0.68s total GPU, 0.73s total wall, 576x 
Pass: Batch: 1.156626ms GPU, 0.67s total GPU, 0.67s total wall, 576x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.617738ms GPU, 1.642780ms CPU, 0.85s total GPU, 0.90s total wall, 528x 
Pass: Batch: 1.595776ms GPU, 0.84s total GPU, 0.84s total wall, 528x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.621234ms GPU, 1.645545ms CPU, 0.94s total GPU, 0.99s total wall, 580x 
Pass: Batch: 1.595577ms GPU, 0.93s total GPU, 0.93s total wall, 580x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.706170ms GPU, 1.730352ms CPU, 0.72s total GPU, 0.75s total wall, 422x 
Pass: Batch: 1.689678ms GPU, 0.71s total GPU, 0.71s total wall, 422x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.524741ms GPU, 1.549043ms CPU, 0.47s total GPU, 0.49s total wall, 306x 
Pass: Batch: 1.506786ms GPU, 0.52s total GPU, 0.52s total wall, 347x
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.526517ms GPU, 1.551111ms CPU, 0.78s total GPU, 0.82s total wall, 508x 
Pass: Batch: 1.508610ms GPU, 0.77s total GPU, 0.77s total wall, 508x
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.632072ms GPU, 1.657334ms CPU, 0.82s total GPU, 0.86s total wall, 502x 
Pass: Batch: 1.614093ms GPU, 0.81s total GPU, 0.81s total wall, 502x
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.871100ms GPU, 0.896753ms CPU, 0.32s total GPU, 0.35s total wall, 362x 
Pass: Batch: 0.843087ms GPU, 0.52s total GPU, 0.52s total wall, 618x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.871033ms GPU, 0.897111ms CPU, 0.30s total GPU, 0.33s total wall, 348x 
Pass: Batch: 0.842945ms GPU, 0.51s total GPU, 0.51s total wall, 600x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.872828ms GPU, 0.899043ms CPU, 0.27s total GPU, 0.29s total wall, 306x 
Pass: Batch: 0.844911ms GPU, 0.52s total GPU, 0.52s total wall, 617x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.905799ms GPU, 0.935808ms CPU, 0.33s total GPU, 0.36s total wall, 362x 
Pass: Batch: 0.888676ms GPU, 0.52s total GPU, 0.52s total wall, 590x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.915877ms GPU, 0.943717ms CPU, 0.62s total GPU, 0.67s total wall, 674x 
Pass: Batch: 0.895130ms GPU, 0.60s total GPU, 0.60s total wall, 674x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.910996ms GPU, 0.938977ms CPU, 0.29s total GPU, 0.32s total wall, 318x 
Pass: Batch: 0.887540ms GPU, 0.52s total GPU, 0.52s total wall, 588x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.230836ms GPU, 0.254939ms CPU, 0.13s total GPU, 0.18s total wall, 584x 
Pass: Batch: 0.215685ms GPU, 0.50s total GPU, 0.50s total wall, 2337x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.232248ms GPU, 0.256108ms CPU, 0.12s total GPU, 0.16s total wall, 502x 
Pass: Batch: 0.217859ms GPU, 0.50s total GPU, 0.50s total wall, 2304x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.237086ms GPU, 0.260716ms CPU, 0.07s total GPU, 0.10s total wall, 306x 
Pass: Batch: 0.218392ms GPU, 1.49s total GPU, 1.49s total wall, 6822x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.552694ms GPU, 0.577440ms CPU, 0.23s total GPU, 0.27s total wall, 418x 
Pass: Batch: 0.530291ms GPU, 0.52s total GPU, 0.52s total wall, 979x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.552564ms GPU, 0.576878ms CPU, 0.36s total GPU, 0.42s total wall, 660x 
Pass: Batch: 0.530037ms GPU, 0.52s total GPU, 0.52s total wall, 975x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.552799ms GPU, 0.576622ms CPU, 0.31s total GPU, 0.36s total wall, 566x 
Pass: Batch: 0.530891ms GPU, 0.51s total GPU, 0.51s total wall, 970x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.135267ms GPU, 0.159316ms CPU, 0.05s total GPU, 0.08s total wall, 348x 
Pass: Batch: 0.127893ms GPU, 1.49s total GPU, 1.49s total wall, 11679x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.135905ms GPU, 0.159529ms CPU, 0.06s total GPU, 0.10s total wall, 446x 
Pass: Batch: 0.128018ms GPU, 1.48s total GPU, 1.48s total wall, 11592x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.133490ms GPU, 0.157903ms CPU, 0.09s total GPU, 0.15s total wall, 688x 
Pass: Batch: 0.124483ms GPU, 1.48s total GPU, 1.48s total wall, 11859x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.550630ms GPU, 0.576390ms CPU, 0.43s total GPU, 0.49s total wall, 774x 
Pass: Batch: 0.527818ms GPU, 0.52s total GPU, 0.52s total wall, 984x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.550645ms GPU, 0.575685ms CPU, 0.19s total GPU, 0.22s total wall, 344x 
Pass: Batch: 0.528100ms GPU, 0.52s total GPU, 0.52s total wall, 980x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.550492ms GPU, 0.575852ms CPU, 0.27s total GPU, 0.31s total wall, 482x 
Pass: Batch: 0.527997ms GPU, 0.52s total GPU, 0.52s total wall, 986x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.557373ms GPU, 0.581617ms CPU, 0.36s total GPU, 0.41s total wall, 642x 
Pass: Batch: 0.532151ms GPU, 1.49s total GPU, 1.49s total wall, 2802x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.558372ms GPU, 0.583149ms CPU, 0.20s total GPU, 0.23s total wall, 352x 
Pass: Batch: 0.532041ms GPU, 1.49s total GPU, 1.49s total wall, 2808x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.558120ms GPU, 0.583023ms CPU, 0.42s total GPU, 0.48s total wall, 752x 
Pass: Batch: 0.531660ms GPU, 1.48s total GPU, 1.48s total wall, 2787x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.810093ms GPU, 0.835443ms CPU, 0.31s total GPU, 0.34s total wall, 378x 
Pass: Batch: 0.794085ms GPU, 0.52s total GPU, 0.52s total wall, 657x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.810243ms GPU, 0.835220ms CPU, 0.29s total GPU, 0.32s total wall, 360x 
Pass: Batch: 0.794093ms GPU, 0.52s total GPU, 0.52s total wall, 658x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.810062ms GPU, 0.834694ms CPU, 0.29s total GPU, 0.32s total wall, 362x 
Pass: Batch: 0.794056ms GPU, 0.52s total GPU, 0.52s total wall, 658x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.224969ms GPU, 0.248677ms CPU, 0.09s total GPU, 0.13s total wall, 414x 
Pass: Batch: 0.214737ms GPU, 0.50s total GPU, 0.50s total wall, 2346x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.226007ms GPU, 0.249747ms CPU, 0.08s total GPU, 0.10s total wall, 340x 
Pass: Batch: 0.218885ms GPU, 0.52s total GPU, 0.52s total wall, 2357x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.223974ms GPU, 0.248027ms CPU, 0.13s total GPU, 0.18s total wall, 574x 
Pass: Batch: 0.211746ms GPU, 0.50s total GPU, 0.50s total wall, 2370x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.554834ms GPU, 0.578431ms CPU, 0.28s total GPU, 0.32s total wall, 500x 
Pass: Batch: 0.532339ms GPU, 0.51s total GPU, 0.51s total wall, 966x
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.555165ms GPU, 0.579117ms CPU, 0.21s total GPU, 0.24s total wall, 384x 
Pass: Batch: 0.532426ms GPU, 0.52s total GPU, 0.52s total wall, 975x
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.554716ms GPU, 0.578333ms CPU, 0.22s total GPU, 0.26s total wall, 402x 
Pass: Batch: 0.532184ms GPU, 0.52s total GPU, 0.52s total wall, 977x
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.910682ms GPU, 0.939185ms CPU, 0.48s total GPU, 0.53s total wall, 530x 
Pass: Batch: 0.900569ms GPU, 0.51s total GPU, 0.51s total wall, 563x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.908190ms GPU, 0.944561ms CPU, 0.38s total GPU, 0.42s total wall, 420x 
Pass: Batch: 0.897580ms GPU, 0.52s total GPU, 0.52s total wall, 580x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.921861ms GPU, 0.945366ms CPU, 0.36s total GPU, 0.39s total wall, 394x 
Pass: Batch: 0.911662ms GPU, 0.51s total GPU, 0.51s total wall, 556x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.942629ms GPU, 0.967420ms CPU, 0.86s total GPU, 0.94s total wall, 914x 
Pass: Batch: 0.938628ms GPU, 0.86s total GPU, 0.86s total wall, 914x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.945727ms GPU, 0.970428ms CPU, 0.40s total GPU, 0.44s total wall, 428x 
Pass: Batch: 0.931629ms GPU, 0.52s total GPU, 0.52s total wall, 563x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.951808ms GPU, 0.976619ms CPU, 0.29s total GPU, 0.31s total wall, 302x 
Pass: Batch: 0.940813ms GPU, 0.52s total GPU, 0.52s total wall, 557x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 3.350195ms GPU, 3.374947ms CPU, 1.13s total GPU, 1.15s total wall, 336x 
Pass: Batch: 3.191793ms GPU, 1.07s total GPU, 1.07s total wall, 336x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 3.226930ms GPU, 3.251062ms CPU, 1.37s total GPU, 1.40s total wall, 424x 
Pass: Batch: 3.051032ms GPU, 1.29s total GPU, 1.29s total wall, 424x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 2.947125ms GPU, 2.971777ms CPU, 1.43s total GPU, 1.47s total wall, 486x 
Pass: Batch: 2.802991ms GPU, 1.36s total GPU, 1.36s total wall, 486x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.513682ms GPU, 1.538418ms CPU, 0.80s total GPU, 0.84s total wall, 530x 
Pass: Batch: 1.503686ms GPU, 0.80s total GPU, 0.80s total wall, 530x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.338004ms GPU, 1.361309ms CPU, 0.45s total GPU, 0.48s total wall, 338x 
Pass: Batch: 1.326588ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.039250ms GPU, 1.062982ms CPU, 0.32s total GPU, 0.34s total wall, 306x 
Pass: Batch: 1.028197ms GPU, 0.52s total GPU, 0.52s total wall, 508x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.545289ms GPU, 1.570359ms CPU, 0.64s total GPU, 0.67s total wall, 414x 
Pass: Batch: 1.535280ms GPU, 0.64s total GPU, 0.64s total wall, 414x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.367690ms GPU, 1.391970ms CPU, 0.65s total GPU, 0.69s total wall, 476x 
Pass: Batch: 1.358407ms GPU, 0.65s total GPU, 0.65s total wall, 476x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.093887ms GPU, 1.118732ms CPU, 0.37s total GPU, 0.39s total wall, 336x 
Pass: Batch: 1.083885ms GPU, 0.52s total GPU, 0.52s total wall, 482x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.529679ms GPU, 1.554176ms CPU, 0.85s total GPU, 0.90s total wall, 556x 
Pass: Batch: 1.520861ms GPU, 0.85s total GPU, 0.85s total wall, 556x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.355054ms GPU, 1.381071ms CPU, 0.44s total GPU, 0.47s total wall, 328x 
Pass: Batch: 1.346022ms GPU, 0.52s total GPU, 0.52s total wall, 388x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.084255ms GPU, 1.109054ms CPU, 0.40s total GPU, 0.43s total wall, 368x 
Pass: Batch: 1.076547ms GPU, 0.52s total GPU, 0.52s total wall, 485x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.795951ms GPU, 0.820540ms CPU, 0.35s total GPU, 0.39s total wall, 446x 
Pass: Batch: 0.713734ms GPU, 0.52s total GPU, 0.52s total wall, 728x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.796063ms GPU, 0.821218ms CPU, 0.27s total GPU, 0.29s total wall, 334x 
Pass: Batch: 0.714019ms GPU, 0.52s total GPU, 0.52s total wall, 729x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.791729ms GPU, 0.815847ms CPU, 0.69s total GPU, 0.75s total wall, 866x 
Pass: Batch: 0.708263ms GPU, 0.61s total GPU, 0.61s total wall, 866x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.697239ms GPU, 0.722438ms CPU, 0.42s total GPU, 0.47s total wall, 604x 
Pass: Batch: 0.685115ms GPU, 0.52s total GPU, 0.52s total wall, 762x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.701529ms GPU, 0.727189ms CPU, 0.31s total GPU, 0.35s total wall, 446x 
Pass: Batch: 0.684452ms GPU, 0.52s total GPU, 0.52s total wall, 758x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.698928ms GPU, 0.723947ms CPU, 0.35s total GPU, 0.39s total wall, 500x 
Pass: Batch: 0.682525ms GPU, 0.52s total GPU, 0.52s total wall, 766x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.904061ms GPU, 0.931753ms CPU, 0.44s total GPU, 0.49s total wall, 490x 
Pass: Batch: 0.856847ms GPU, 1.47s total GPU, 1.47s total wall, 1713x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.901187ms GPU, 0.929204ms CPU, 0.51s total GPU, 0.56s total wall, 568x 
Pass: Batch: 0.858222ms GPU, 1.47s total GPU, 1.47s total wall, 1710x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.898776ms GPU, 0.927583ms CPU, 0.60s total GPU, 0.66s total wall, 670x 
Pass: Batch: 0.854848ms GPU, 1.45s total GPU, 1.45s total wall, 1701x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 0.873882ms GPU, 0.903558ms CPU, 0.75s total GPU, 0.83s total wall, 856x 
Pass: Batch: 0.867954ms GPU, 0.74s total GPU, 0.74s total wall, 856x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.880728ms GPU, 0.911609ms CPU, 0.40s total GPU, 0.44s total wall, 456x 
Pass: Batch: 0.864744ms GPU, 0.53s total GPU, 0.53s total wall, 611x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.877721ms GPU, 0.905888ms CPU, 0.65s total GPU, 0.72s total wall, 746x 
Pass: Batch: 0.871816ms GPU, 0.65s total GPU, 0.65s total wall, 746x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.959508ms GPU, 0.983865ms CPU, 0.33s total GPU, 0.35s total wall, 342x 
Pass: Batch: 0.889764ms GPU, 0.51s total GPU, 0.51s total wall, 578x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.956109ms GPU, 0.980731ms CPU, 0.42s total GPU, 0.45s total wall, 436x 
Pass: Batch: 0.889484ms GPU, 0.51s total GPU, 0.51s total wall, 578x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.950145ms GPU, 0.974545ms CPU, 0.50s total GPU, 0.54s total wall, 522x 
Pass: Batch: 0.882806ms GPU, 0.51s total GPU, 0.51s total wall, 575x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.877673ms GPU, 0.904370ms CPU, 0.42s total GPU, 0.47s total wall, 484x 
Pass: Batch: 0.896438ms GPU, 0.54s total GPU, 0.54s total wall, 603x
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.884946ms GPU, 0.914148ms CPU, 0.39s total GPU, 0.43s total wall, 444x 
Pass: Batch: 0.890148ms GPU, 0.53s total GPU, 0.53s total wall, 600x
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.880485ms GPU, 0.910769ms CPU, 0.37s total GPU, 0.41s total wall, 424x 
Pass: Batch: 0.882271ms GPU, 0.53s total GPU, 0.53s total wall, 602x
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.782031ms GPU, 0.806109ms CPU, 0.44s total GPU, 0.49s total wall, 568x 
Pass: Batch: 0.774822ms GPU, 0.52s total GPU, 0.52s total wall, 672x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.779464ms GPU, 0.803501ms CPU, 0.29s total GPU, 0.32s total wall, 376x 
Pass: Batch: 0.774670ms GPU, 0.52s total GPU, 0.52s total wall, 672x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.779176ms GPU, 0.803118ms CPU, 0.29s total GPU, 0.32s total wall, 374x 
Pass: Batch: 0.774479ms GPU, 0.52s total GPU, 0.52s total wall, 673x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.801064ms GPU, 0.825067ms CPU, 0.35s total GPU, 0.39s total wall, 440x 
Pass: Batch: 0.781309ms GPU, 0.52s total GPU, 0.52s total wall, 668x
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.801054ms GPU, 0.824634ms CPU, 0.28s total GPU, 0.31s total wall, 350x 
Pass: Batch: 0.781372ms GPU, 0.52s total GPU, 0.52s total wall, 667x
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.800945ms GPU, 0.824514ms CPU, 0.37s total GPU, 0.41s total wall, 464x 
Pass: Batch: 0.781238ms GPU, 0.52s total GPU, 0.52s total wall, 665x
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.085177ms GPU, 0.114543ms CPU, 0.03s total GPU, 0.06s total wall, 314x 
Pass: Batch: 0.023967ms GPU, 1.02s total GPU, 1.02s total wall, 42609x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.080415ms GPU, 0.104905ms CPU, 0.04s total GPU, 0.07s total wall, 440x 
Pass: Batch: 0.021219ms GPU, 1.02s total GPU, 1.02s total wall, 47997x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.091751ms GPU, 0.119347ms CPU, 0.06s total GPU, 0.11s total wall, 624x 
Pass: Batch: 0.025321ms GPU, 1.08s total GPU, 1.08s total wall, 42831x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.080397ms GPU, 0.104729ms CPU, 0.03s total GPU, 0.06s total wall, 364x 
Pass: Batch: 0.021410ms GPU, 0.97s total GPU, 0.97s total wall, 45351x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.092314ms GPU, 0.119644ms CPU, 0.04s total GPU, 0.07s total wall, 402x 
Pass: Batch: 0.027878ms GPU, 1.10s total GPU, 1.10s total wall, 39534x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.080409ms GPU, 0.104056ms CPU, 0.03s total GPU, 0.07s total wall, 428x 
Pass: Batch: 0.021497ms GPU, 1.00s total GPU, 1.00s total wall, 46725x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.093968ms GPU, 0.121938ms CPU, 0.03s total GPU, 0.06s total wall, 338x 
Pass: Batch: 0.031905ms GPU, 1.15s total GPU, 1.15s total wall, 35937x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.080438ms GPU, 0.104880ms CPU, 0.02s total GPU, 0.05s total wall, 302x 
Pass: Batch: 0.021486ms GPU, 1.00s total GPU, 1.00s total wall, 46725x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.097341ms GPU, 0.125280ms CPU, 0.03s total GPU, 0.06s total wall, 352x 
Pass: Batch: 0.034708ms GPU, 1.19s total GPU, 1.19s total wall, 34335x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.080379ms GPU, 0.104892ms CPU, 0.02s total GPU, 0.05s total wall, 302x 
Pass: Batch: 0.021479ms GPU, 1.00s total GPU, 1.00s total wall, 46725x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.103899ms GPU, 0.131962ms CPU, 0.03s total GPU, 0.06s total wall, 308x 
Pass: Batch: 0.038038ms GPU, 1.25s total GPU, 1.25s total wall, 32805x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.080345ms GPU, 0.104850ms CPU, 0.02s total GPU, 0.05s total wall, 302x 
Pass: Batch: 0.021503ms GPU, 0.98s total GPU, 0.98s total wall, 45351x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.112683ms GPU, 0.141639ms CPU, 0.04s total GPU, 0.06s total wall, 332x 
Pass: Batch: 0.041523ms GPU, 1.26s total GPU, 1.26s total wall, 30327x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.080351ms GPU, 0.103549ms CPU, 0.02s total GPU, 0.05s total wall, 310x 
Pass: Batch: 0.021518ms GPU, 1.01s total GPU, 1.01s total wall, 46725x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.085254ms GPU, 0.113875ms CPU, 0.04s total GPU, 0.08s total wall, 476x 
Pass: Batch: 0.024174ms GPU, 1.03s total GPU, 1.03s total wall, 42570x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.080348ms GPU, 0.106056ms CPU, 0.03s total GPU, 0.05s total wall, 316x 
Pass: Batch: 0.021386ms GPU, 0.97s total GPU, 0.97s total wall, 45351x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.113746ms GPU, 0.142827ms CPU, 0.06s total GPU, 0.10s total wall, 496x 
Pass: Batch: 0.045211ms GPU, 1.24s total GPU, 1.24s total wall, 27534x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.148932ms GPU, 0.173976ms CPU, 0.05s total GPU, 0.08s total wall, 334x 
Pass: Batch: 0.095428ms GPU, 1.43s total GPU, 1.43s total wall, 14970x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.130030ms GPU, 0.159046ms CPU, 0.04s total GPU, 0.07s total wall, 342x 
Pass: Batch: 0.066853ms GPU, 1.34s total GPU, 1.34s total wall, 20025x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.297052ms GPU, 0.321951ms CPU, 0.12s total GPU, 0.16s total wall, 402x 
Pass: Batch: 0.205328ms GPU, 1.45s total GPU, 1.45s total wall, 7074x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.156551ms GPU, 0.184638ms CPU, 0.07s total GPU, 0.11s total wall, 436x 
Pass: Batch: 0.102116ms GPU, 1.39s total GPU, 1.39s total wall, 13620x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.382116ms GPU, 0.407280ms CPU, 0.17s total GPU, 0.21s total wall, 450x 
Pass: Batch: 0.280875ms GPU, 0.51s total GPU, 0.51s total wall, 1803x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.241121ms GPU, 0.270294ms CPU, 0.14s total GPU, 0.19s total wall, 572x 
Pass: Batch: 0.205669ms GPU, 0.50s total GPU, 0.50s total wall, 2436x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.462767ms GPU, 0.486642ms CPU, 0.17s total GPU, 0.21s total wall, 378x 
Pass: Batch: 0.383794ms GPU, 0.52s total GPU, 0.52s total wall, 1352x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.387363ms GPU, 0.422901ms CPU, 0.20s total GPU, 0.26s total wall, 520x 
Pass: Batch: 0.350467ms GPU, 1.40s total GPU, 1.40s total wall, 3993x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.542642ms GPU, 0.566118ms CPU, 0.19s total GPU, 0.22s total wall, 352x 
Pass: Batch: 0.476014ms GPU, 0.52s total GPU, 0.52s total wall, 1091x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.669877ms GPU, 0.699411ms CPU, 0.35s total GPU, 0.40s total wall, 520x 
Pass: Batch: 0.629739ms GPU, 0.52s total GPU, 0.52s total wall, 827x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.610343ms GPU, 0.635117ms CPU, 0.31s total GPU, 0.36s total wall, 506x 
Pass: Batch: 0.572713ms GPU, 0.52s total GPU, 0.52s total wall, 909x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.085444ms GPU, 0.114164ms CPU, 0.05s total GPU, 0.10s total wall, 550x 
Pass: Batch: 0.024263ms GPU, 0.98s total GPU, 0.98s total wall, 40575x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.081611ms GPU, 0.105610ms CPU, 0.03s total GPU, 0.07s total wall, 420x 
Pass: Batch: 0.021217ms GPU, 1.03s total GPU, 1.03s total wall, 48327x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.239055ms GPU, 0.270904ms CPU, 0.09s total GPU, 0.13s total wall, 394x 
Pass: Batch: 0.172762ms GPU, 1.48s total GPU, 1.48s total wall, 8565x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.606301ms GPU, 0.630255ms CPU, 0.23s total GPU, 0.26s total wall, 384x 
Pass: Batch: 0.598738ms GPU, 0.52s total GPU, 0.52s total wall, 868x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.239652ms GPU, 0.269680ms CPU, 0.12s total GPU, 0.17s total wall, 498x 
Pass: Batch: 0.175320ms GPU, 1.48s total GPU, 1.48s total wall, 8424x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 1.354055ms GPU, 1.378672ms CPU, 0.46s total GPU, 0.49s total wall, 340x 
Pass: Batch: 1.339815ms GPU, 0.52s total GPU, 0.52s total wall, 390x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.287323ms GPU, 0.314627ms CPU, 0.10s total GPU, 0.13s total wall, 334x 
Pass: Batch: 0.226365ms GPU, 1.50s total GPU, 1.50s total wall, 6615x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 1.520160ms GPU, 1.545201ms CPU, 0.73s total GPU, 0.77s total wall, 480x 
Pass: Batch: 1.503633ms GPU, 0.72s total GPU, 0.72s total wall, 480x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.478028ms GPU, 0.507013ms CPU, 0.20s total GPU, 0.24s total wall, 420x 
Pass: Batch: 0.415644ms GPU, 0.51s total GPU, 0.51s total wall, 1232x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 1.525614ms GPU, 1.550133ms CPU, 0.54s total GPU, 0.57s total wall, 354x 
Pass: Batch: 1.507768ms GPU, 0.53s total GPU, 0.53s total wall, 354x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.865099ms GPU, 0.894952ms CPU, 0.35s total GPU, 0.38s total wall, 404x 
Pass: Batch: 0.800419ms GPU, 0.52s total GPU, 0.52s total wall, 649x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 1.531486ms GPU, 1.555662ms CPU, 0.64s total GPU, 0.67s total wall, 418x 
Pass: Batch: 1.514278ms GPU, 0.63s total GPU, 0.63s total wall, 418x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.638080ms GPU, 1.667106ms CPU, 0.71s total GPU, 0.75s total wall, 436x 
Pass: Batch: 1.569616ms GPU, 0.68s total GPU, 0.68s total wall, 436x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.534481ms GPU, 1.558842ms CPU, 0.56s total GPU, 0.59s total wall, 366x 
Pass: Batch: 1.517229ms GPU, 0.56s total GPU, 0.56s total wall, 366x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.085439ms GPU, 0.114122ms CPU, 0.03s total GPU, 0.05s total wall, 304x 
Pass: Batch: 0.024309ms GPU, 1.04s total GPU, 1.04s total wall, 42831x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.081123ms GPU, 0.104485ms CPU, 0.03s total GPU, 0.07s total wall, 410x 
Pass: Batch: 0.021652ms GPU, 1.04s total GPU, 1.04s total wall, 48090x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.189248ms GPU, 0.217485ms CPU, 0.10s total GPU, 0.15s total wall, 530x 
Pass: Batch: 0.122650ms GPU, 1.33s total GPU, 1.33s total wall, 10857x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.528228ms GPU, 0.552670ms CPU, 0.26s total GPU, 0.30s total wall, 490x 
Pass: Batch: 0.513629ms GPU, 1.46s total GPU, 1.46s total wall, 2838x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.190160ms GPU, 0.218600ms CPU, 0.09s total GPU, 0.13s total wall, 456x 
Pass: Batch: 0.125744ms GPU, 1.45s total GPU, 1.45s total wall, 11493x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 1.193258ms GPU, 1.217355ms CPU, 0.59s total GPU, 0.63s total wall, 498x 
Pass: Batch: 1.183960ms GPU, 0.59s total GPU, 0.59s total wall, 498x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.285280ms GPU, 0.314420ms CPU, 0.14s total GPU, 0.19s total wall, 508x 
Pass: Batch: 0.223430ms GPU, 1.50s total GPU, 1.50s total wall, 6702x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 1.377623ms GPU, 1.401217ms CPU, 0.65s total GPU, 0.69s total wall, 474x 
Pass: Batch: 1.368997ms GPU, 0.65s total GPU, 0.65s total wall, 474x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 0.480907ms GPU, 0.509819ms CPU, 0.22s total GPU, 0.26s total wall, 466x 
Pass: Batch: 0.417701ms GPU, 0.51s total GPU, 0.51s total wall, 1223x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.480881ms GPU, 1.505888ms CPU, 0.77s total GPU, 0.81s total wall, 520x 
Pass: Batch: 1.471797ms GPU, 0.77s total GPU, 0.77s total wall, 520x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 0.872824ms GPU, 0.903475ms CPU, 0.34s total GPU, 0.38s total wall, 394x 
Pass: Batch: 0.806797ms GPU, 0.52s total GPU, 0.52s total wall, 643x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 1.517340ms GPU, 1.543118ms CPU, 0.83s total GPU, 0.87s total wall, 546x 
Pass: Batch: 1.507559ms GPU, 0.82s total GPU, 0.82s total wall, 546x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.657476ms GPU, 1.686911ms CPU, 0.67s total GPU, 0.70s total wall, 402x 
Pass: Batch: 1.590017ms GPU, 0.64s total GPU, 0.64s total wall, 402x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.545562ms GPU, 1.569503ms CPU, 0.83s total GPU, 0.87s total wall, 534x 
Pass: Batch: 1.538953ms GPU, 0.82s total GPU, 0.82s total wall, 534x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.085349ms GPU, 0.114148ms CPU, 0.04s total GPU, 0.09s total wall, 484x 
Pass: Batch: 0.024128ms GPU, 1.01s total GPU, 1.01s total wall, 41673x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.081540ms GPU, 0.105362ms CPU, 0.04s total GPU, 0.09s total wall, 516x 
Pass: Batch: 0.021218ms GPU, 0.99s total GPU, 0.99s total wall, 46725x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.237818ms GPU, 0.270998ms CPU, 0.08s total GPU, 0.11s total wall, 334x 
Pass: Batch: 0.171532ms GPU, 1.49s total GPU, 1.49s total wall, 8709x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.418954ms GPU, 0.446537ms CPU, 0.16s total GPU, 0.19s total wall, 386x 
Pass: Batch: 0.411549ms GPU, 0.52s total GPU, 0.52s total wall, 1262x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.238550ms GPU, 0.270115ms CPU, 0.08s total GPU, 0.11s total wall, 338x 
Pass: Batch: 0.174141ms GPU, 1.49s total GPU, 1.49s total wall, 8565x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.988046ms GPU, 1.011718ms CPU, 0.36s total GPU, 0.38s total wall, 360x 
Pass: Batch: 0.981026ms GPU, 0.53s total GPU, 0.53s total wall, 536x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.280663ms GPU, 0.309312ms CPU, 0.14s total GPU, 0.19s total wall, 510x 
Pass: Batch: 0.218874ms GPU, 0.50s total GPU, 0.50s total wall, 2294x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 1.198098ms GPU, 1.222432ms CPU, 0.71s total GPU, 0.76s total wall, 596x 
Pass: Batch: 1.190350ms GPU, 0.71s total GPU, 0.71s total wall, 596x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.452001ms GPU, 0.479591ms CPU, 0.17s total GPU, 0.20s total wall, 374x 
Pass: Batch: 0.390229ms GPU, 0.51s total GPU, 0.51s total wall, 1314x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.313559ms GPU, 1.340148ms CPU, 0.59s total GPU, 0.63s total wall, 450x 
Pass: Batch: 1.306226ms GPU, 0.59s total GPU, 0.59s total wall, 450x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.810848ms GPU, 0.842297ms CPU, 0.31s total GPU, 0.35s total wall, 388x 
Pass: Batch: 0.747829ms GPU, 0.52s total GPU, 0.52s total wall, 693x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.360141ms GPU, 1.385208ms CPU, 0.50s total GPU, 0.53s total wall, 366x 
Pass: Batch: 1.352442ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.528468ms GPU, 1.558310ms CPU, 0.52s total GPU, 0.55s total wall, 340x 
Pass: Batch: 1.462361ms GPU, 0.52s total GPU, 0.52s total wall, 357x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.390076ms GPU, 1.414414ms CPU, 0.49s total GPU, 0.52s total wall, 354x 
Pass: Batch: 1.382896ms GPU, 0.52s total GPU, 0.52s total wall, 378x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.085363ms GPU, 0.114059ms CPU, 0.03s total GPU, 0.05s total wall, 310x 
Pass: Batch: 0.024188ms GPU, 1.04s total GPU, 1.04s total wall, 42831x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.081750ms GPU, 0.105057ms CPU, 0.03s total GPU, 0.06s total wall, 368x 
Pass: Batch: 0.021240ms GPU, 0.99s total GPU, 0.99s total wall, 46725x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.174538ms GPU, 0.202859ms CPU, 0.08s total GPU, 0.12s total wall, 454x 
Pass: Batch: 0.108320ms GPU, 1.43s total GPU, 1.43s total wall, 13176x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.328403ms GPU, 0.353073ms CPU, 0.19s total GPU, 0.24s total wall, 580x 
Pass: Batch: 0.317762ms GPU, 0.52s total GPU, 0.52s total wall, 1636x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.174950ms GPU, 0.204329ms CPU, 0.09s total GPU, 0.13s total wall, 486x 
Pass: Batch: 0.110432ms GPU, 1.42s total GPU, 1.42s total wall, 12849x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 0.726246ms GPU, 0.750632ms CPU, 0.26s total GPU, 0.29s total wall, 364x 
Pass: Batch: 0.712726ms GPU, 0.52s total GPU, 0.52s total wall, 731x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.201776ms GPU, 0.230886ms CPU, 0.11s total GPU, 0.16s total wall, 552x 
Pass: Batch: 0.140144ms GPU, 1.44s total GPU, 1.44s total wall, 10278x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 0.817510ms GPU, 0.840690ms CPU, 0.33s total GPU, 0.36s total wall, 400x 
Pass: Batch: 0.801636ms GPU, 0.52s total GPU, 0.52s total wall, 649x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.313299ms GPU, 0.341137ms CPU, 0.11s total GPU, 0.14s total wall, 362x 
Pass: Batch: 0.252722ms GPU, 0.51s total GPU, 0.51s total wall, 2015x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 0.936191ms GPU, 0.960533ms CPU, 0.54s total GPU, 0.59s total wall, 580x 
Pass: Batch: 0.920655ms GPU, 0.53s total GPU, 0.53s total wall, 580x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 0.532983ms GPU, 0.561819ms CPU, 0.18s total GPU, 0.21s total wall, 338x 
Pass: Batch: 0.475653ms GPU, 0.52s total GPU, 0.52s total wall, 1095x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 1.013279ms GPU, 1.038282ms CPU, 0.40s total GPU, 0.43s total wall, 390x 
Pass: Batch: 0.992885ms GPU, 0.52s total GPU, 0.52s total wall, 526x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 0.971741ms GPU, 1.000714ms CPU, 0.67s total GPU, 0.73s total wall, 692x 
Pass: Batch: 0.923404ms GPU, 0.64s total GPU, 0.64s total wall, 692x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 0.875887ms GPU, 0.903938ms CPU, 0.50s total GPU, 0.55s total wall, 572x 
Pass: Batch: 0.868047ms GPU, 0.53s total GPU, 0.53s total wall, 608x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.085486ms GPU, 0.113834ms CPU, 0.05s total GPU, 0.10s total wall, 542x 
Pass: Batch: 0.024272ms GPU, 0.98s total GPU, 0.98s total wall, 40575x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.081998ms GPU, 0.106073ms CPU, 0.03s total GPU, 0.07s total wall, 390x 
Pass: Batch: 0.021230ms GPU, 1.02s total GPU, 1.02s total wall, 48183x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.175758ms GPU, 0.205239ms CPU, 0.08s total GPU, 0.11s total wall, 430x 
Pass: Batch: 0.109491ms GPU, 1.43s total GPU, 1.43s total wall, 13065x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.345125ms GPU, 0.369511ms CPU, 0.12s total GPU, 0.14s total wall, 340x 
Pass: Batch: 0.337251ms GPU, 0.52s total GPU, 0.52s total wall, 1529x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.176162ms GPU, 0.204727ms CPU, 0.08s total GPU, 0.12s total wall, 442x 
Pass: Batch: 0.112042ms GPU, 1.43s total GPU, 1.43s total wall, 12741x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.759295ms GPU, 0.783926ms CPU, 0.27s total GPU, 0.30s total wall, 358x 
Pass: Batch: 0.748411ms GPU, 0.52s total GPU, 0.52s total wall, 692x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.203045ms GPU, 0.232458ms CPU, 0.09s total GPU, 0.13s total wall, 432x 
Pass: Batch: 0.141968ms GPU, 1.46s total GPU, 1.46s total wall, 10278x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.841273ms GPU, 0.864932ms CPU, 0.37s total GPU, 0.41s total wall, 444x 
Pass: Batch: 0.827626ms GPU, 0.52s total GPU, 0.52s total wall, 627x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.314772ms GPU, 0.342236ms CPU, 0.10s total GPU, 0.12s total wall, 312x 
Pass: Batch: 0.254804ms GPU, 0.51s total GPU, 0.51s total wall, 1992x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.930964ms GPU, 0.954595ms CPU, 0.34s total GPU, 0.37s total wall, 370x 
Pass: Batch: 0.918264ms GPU, 0.52s total GPU, 0.52s total wall, 571x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.532692ms GPU, 0.560858ms CPU, 0.17s total GPU, 0.19s total wall, 310x 
Pass: Batch: 0.476734ms GPU, 0.53s total GPU, 0.53s total wall, 1110x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 1.011438ms GPU, 1.035546ms CPU, 0.38s total GPU, 0.41s total wall, 376x 
Pass: Batch: 0.987883ms GPU, 0.52s total GPU, 0.52s total wall, 522x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.972464ms GPU, 1.001067ms CPU, 0.62s total GPU, 0.67s total wall, 634x 
Pass: Batch: 0.925386ms GPU, 0.59s total GPU, 0.59s total wall, 634x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.884684ms GPU, 0.917296ms CPU, 0.38s total GPU, 0.42s total wall, 426x 
Pass: Batch: 0.887011ms GPU, 0.53s total GPU, 0.53s total wall, 595x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.085280ms GPU, 0.114429ms CPU, 0.03s total GPU, 0.06s total wall, 344x 
Pass: Batch: 0.023952ms GPU, 1.00s total GPU, 1.00s total wall, 41673x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.080368ms GPU, 0.104596ms CPU, 0.03s total GPU, 0.05s total wall, 320x 
Pass: Batch: 0.021403ms GPU, 1.00s total GPU, 1.00s total wall, 46725x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.163928ms GPU, 0.193565ms CPU, 0.08s total GPU, 0.12s total wall, 494x 
Pass: Batch: 0.097520ms GPU, 1.41s total GPU, 1.41s total wall, 14409x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.277606ms GPU, 0.301219ms CPU, 0.13s total GPU, 0.16s total wall, 460x 
Pass: Batch: 0.264120ms GPU, 0.51s total GPU, 0.51s total wall, 1939x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.164509ms GPU, 0.193357ms CPU, 0.05s total GPU, 0.08s total wall, 316x 
Pass: Batch: 0.099687ms GPU, 1.42s total GPU, 1.42s total wall, 14277x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.697948ms GPU, 0.722517ms CPU, 0.31s total GPU, 0.34s total wall, 442x 
Pass: Batch: 0.684556ms GPU, 0.53s total GPU, 0.53s total wall, 770x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.238597ms GPU, 0.272633ms CPU, 0.11s total GPU, 0.15s total wall, 452x 
Pass: Batch: 0.175962ms GPU, 1.48s total GPU, 1.48s total wall, 8415x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.810224ms GPU, 0.834889ms CPU, 0.32s total GPU, 0.35s total wall, 396x 
Pass: Batch: 0.795007ms GPU, 0.52s total GPU, 0.52s total wall, 658x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.287619ms GPU, 0.315281ms CPU, 0.13s total GPU, 0.17s total wall, 446x 
Pass: Batch: 0.226372ms GPU, 1.49s total GPU, 1.49s total wall, 6561x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.817606ms GPU, 0.841054ms CPU, 0.55s total GPU, 0.61s total wall, 674x 
Pass: Batch: 0.800364ms GPU, 0.54s total GPU, 0.54s total wall, 674x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.485740ms GPU, 0.513730ms CPU, 0.18s total GPU, 0.21s total wall, 374x 
Pass: Batch: 0.420887ms GPU, 0.51s total GPU, 0.51s total wall, 1217x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.818102ms GPU, 0.841622ms CPU, 0.40s total GPU, 0.44s total wall, 490x 
Pass: Batch: 0.800394ms GPU, 0.52s total GPU, 0.52s total wall, 652x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.878411ms GPU, 0.913086ms CPU, 0.35s total GPU, 0.39s total wall, 398x 
Pass: Batch: 0.811261ms GPU, 0.52s total GPU, 0.52s total wall, 640x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.817404ms GPU, 0.840805ms CPU, 0.33s total GPU, 0.37s total wall, 408x 
Pass: Batch: 0.800484ms GPU, 0.52s total GPU, 0.52s total wall, 652x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 4090

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |        Int128_Bounded |   1048576 |    302x | 104.274 us | 2.43% |  80.560 us | 0.67% |  13.016G |  59304x |  11.927 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    324x | 104.155 us | 5.53% |  80.529 us | 0.66% |  13.021G |  57108x |  12.093 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    378x | 104.977 us | 4.43% |  80.517 us | 0.67% |  13.023G |  59304x |  11.864 us |      931956 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |    346x | 797.957 us | 0.70% | 773.806 us | 0.42% |   1.355G |    702x | 744.290 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    386x | 627.169 us | 1.06% | 602.408 us | 0.38% |   1.741G |    911x | 567.973 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    636x |   1.619 ms | 0.45% |   1.595 ms | 0.36% | 657.375M |    636x |   1.561 ms |      931956 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    322x |   1.045 ms | 0.53% |   1.021 ms | 0.10% |   1.027G |    529x | 987.746 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    508x |   1.045 ms | 0.53% |   1.021 ms | 0.08% |   1.027G |    528x | 987.774 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    526x |   1.045 ms | 0.58% |   1.021 ms | 0.08% |   1.027G |    528x | 987.908 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    478x |   1.205 ms | 0.80% |   1.181 ms | 0.23% | 888.171M |    478x |   1.154 ms |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    312x |   1.214 ms | 3.77% |   1.187 ms | 0.26% | 883.129M |    452x |   1.154 ms |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    416x |   1.211 ms | 0.35% |   1.187 ms | 0.24% | 883.223M |    454x |   1.154 ms |      425368 |    FAIL |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    304x | 818.418 us | 0.86% | 793.505 us | 0.12% |   1.321G |    691x | 751.589 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    444x | 817.277 us | 0.65% | 793.108 us | 0.12% |   1.322G |    691x | 751.382 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    380x | 817.959 us | 0.97% | 792.788 us | 0.13% |   1.323G |    692x | 750.842 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    378x |   1.211 ms | 0.53% |   1.186 ms | 0.19% | 883.846M |    451x |   1.157 ms |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    384x |   1.210 ms | 0.22% |   1.187 ms | 0.19% | 883.721M |    449x |   1.157 ms |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    576x |   1.210 ms | 0.37% |   1.186 ms | 0.18% | 883.781M |    576x |   1.157 ms |      204580 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    528x |   1.643 ms | 0.60% |   1.618 ms | 0.44% | 648.174M |    528x |   1.596 ms |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    580x |   1.646 ms | 0.55% |   1.621 ms | 0.46% | 646.776M |    580x |   1.596 ms |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    422x |   1.730 ms | 0.63% |   1.706 ms | 0.58% | 614.579M |    422x |   1.690 ms |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    306x |   1.549 ms | 0.42% |   1.525 ms | 0.06% | 687.708M |    347x |   1.507 ms |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    508x |   1.551 ms | 0.44% |   1.527 ms | 0.06% | 686.907M |    508x |   1.509 ms |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    502x |   1.657 ms | 0.49% |   1.632 ms | 0.05% | 642.481M |    502x |   1.614 ms |           0 |    PASS |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    362x | 896.753 us | 0.95% | 871.100 us | 0.09% |   1.204G |    618x | 843.087 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    348x | 897.111 us | 1.05% | 871.033 us | 0.09% |   1.204G |    600x | 842.945 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    306x | 899.043 us | 1.46% | 872.828 us | 0.09% |   1.201G |    617x | 844.911 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    362x | 935.808 us | 1.02% | 905.799 us | 0.10% |   1.158G |    590x | 888.676 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    674x | 943.717 us | 0.65% | 915.877 us | 0.74% |   1.145G |    674x | 895.130 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    318x | 938.977 us | 0.80% | 910.996 us | 0.40% |   1.151G |    588x | 887.540 us |         442 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    584x | 254.939 us | 2.62% | 230.836 us | 0.75% |   4.543G |   2337x | 215.685 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    502x | 256.108 us | 2.14% | 232.248 us | 1.29% |   4.515G |   2304x | 217.859 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    306x | 260.716 us | 1.86% | 237.086 us | 0.73% |   4.423G |   6822x | 218.392 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    418x | 577.440 us | 2.33% | 552.694 us | 0.32% |   1.897G |    979x | 530.291 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    660x | 576.878 us | 0.97% | 552.564 us | 0.30% |   1.898G |    975x | 530.037 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    566x | 576.622 us | 0.88% | 552.799 us | 0.31% |   1.897G |    970x | 530.891 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    348x | 159.316 us | 4.98% | 135.267 us | 0.60% |   7.752G |  11679x | 127.893 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    446x | 159.529 us | 2.92% | 135.905 us | 0.44% |   7.715G |  11592x | 128.018 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    688x | 157.903 us | 6.06% | 133.490 us | 0.92% |   7.855G |  11859x | 124.483 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    774x | 576.390 us | 1.73% | 550.630 us | 0.29% |   1.904G |    984x | 527.818 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    344x | 575.685 us | 1.43% | 550.645 us | 0.29% |   1.904G |    980x | 528.100 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    482x | 575.852 us | 1.40% | 550.492 us | 0.29% |   1.905G |    986x | 527.997 us |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |    642x | 581.617 us | 1.26% | 557.373 us | 0.83% |   1.881G |   2802x | 532.151 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    352x | 583.149 us | 1.68% | 558.372 us | 0.87% |   1.878G |   2808x | 532.041 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    752x | 583.023 us | 1.56% | 558.120 us | 0.87% |   1.879G |   2787x | 531.660 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    378x | 835.443 us | 0.95% | 810.093 us | 0.33% |   1.294G |    657x | 794.085 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    360x | 835.220 us | 0.85% | 810.243 us | 0.35% |   1.294G |    658x | 794.093 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    362x | 834.694 us | 0.84% | 810.062 us | 0.34% |   1.294G |    658x | 794.056 us |      931956 |    FAIL |
|            Random | inline |              DF64_48b |   1048576 |    414x | 248.677 us | 1.39% | 224.969 us | 0.60% |   4.661G |   2346x | 214.737 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    340x | 249.747 us | 2.24% | 226.007 us | 0.70% |   4.640G |   2357x | 218.885 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |    574x | 248.027 us | 2.24% | 223.974 us | 0.93% |   4.682G |   2370x | 211.746 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    500x | 578.431 us | 0.56% | 554.834 us | 0.32% |   1.890G |    966x | 532.339 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    384x | 579.117 us | 0.74% | 555.165 us | 0.36% |   1.889G |    975x | 532.426 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    402x | 578.333 us | 0.59% | 554.716 us | 0.33% |   1.890G |    977x | 532.184 us |      931956 |    FAIL |
|            Random | inline |            uFP64_fast |   1048576 |    530x | 939.185 us | 0.85% | 910.682 us | 0.43% |   1.151G |    563x | 900.569 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    420x | 944.561 us | 0.78% | 908.190 us | 0.47% |   1.155G |    580x | 897.580 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    394x | 945.366 us | 0.25% | 921.861 us | 0.24% |   1.137G |    556x | 911.662 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    914x | 967.420 us | 1.35% | 942.629 us | 1.09% |   1.112G |    914x | 938.628 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    428x | 970.428 us | 0.83% | 945.727 us | 0.54% |   1.109G |    563x | 931.629 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    302x | 976.619 us | 0.91% | 951.808 us | 0.34% |   1.102G |    557x | 940.813 us |           0 |    PASS |
|            Random | inline |      SoftFloat_Inline |   1048576 |    336x |   3.375 ms | 0.40% |   3.350 ms | 0.37% | 312.990M |    336x |   3.192 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    424x |   3.251 ms | 0.14% |   3.227 ms | 0.05% | 324.945M |    424x |   3.051 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    486x |   2.972 ms | 0.25% |   2.947 ms | 0.08% | 355.796M |    486x |   2.803 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    530x |   1.538 ms | 0.44% |   1.514 ms | 0.11% | 692.732M |    530x |   1.504 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    338x |   1.361 ms | 0.17% |   1.338 ms | 0.12% | 783.687M |    393x |   1.327 ms |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    306x |   1.063 ms | 0.33% |   1.039 ms | 0.12% |   1.009G |    508x |   1.028 ms |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    414x |   1.570 ms | 0.47% |   1.545 ms | 0.04% | 678.563M |    414x |   1.535 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    476x |   1.392 ms | 0.28% |   1.368 ms | 0.05% | 766.677M |    476x |   1.358 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    336x |   1.119 ms | 0.59% |   1.094 ms | 0.11% | 958.578M |    482x |   1.084 ms |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    556x |   1.554 ms | 0.33% |   1.530 ms | 0.05% | 685.488M |    556x |   1.521 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    328x |   1.381 ms | 0.61% |   1.355 ms | 0.06% | 773.826M |    388x |   1.346 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    368x |   1.109 ms | 0.73% |   1.084 ms | 0.08% | 967.093M |    485x |   1.077 ms |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    446x | 820.540 us | 0.80% | 795.951 us | 0.14% |   1.317G |    728x | 713.734 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    334x | 821.218 us | 1.08% | 796.063 us | 0.15% |   1.317G |    729x | 714.019 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    866x | 815.847 us | 0.70% | 791.729 us | 0.26% |   1.324G |    866x | 708.263 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    604x | 722.438 us | 1.37% | 697.239 us | 0.41% |   1.504G |    762x | 685.115 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    446x | 727.189 us | 2.66% | 701.529 us | 0.60% |   1.495G |    758x | 684.452 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    500x | 723.947 us | 1.07% | 698.928 us | 0.41% |   1.500G |    766x | 682.525 us |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    490x | 931.753 us | 1.57% | 904.061 us | 1.21% |   1.160G |   1713x | 856.847 us |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    568x | 929.204 us | 1.51% | 901.187 us | 1.13% |   1.164G |   1710x | 858.222 us |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    670x | 927.583 us | 1.84% | 898.776 us | 1.13% |   1.167G |   1701x | 854.848 us |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    856x | 903.558 us | 2.17% | 873.882 us | 1.15% |   1.200G |    856x | 867.954 us |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    456x | 911.609 us | 1.77% | 880.728 us | 0.64% |   1.191G |    611x | 864.744 us |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    746x | 905.888 us | 1.71% | 877.721 us | 0.77% |   1.195G |    746x | 871.816 us |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |    342x | 983.865 us | 1.40% | 959.508 us | 1.23% |   1.093G |    578x | 889.764 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    436x | 980.731 us | 0.97% | 956.109 us | 0.35% |   1.097G |    578x | 889.484 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    522x | 974.545 us | 0.79% | 950.145 us | 0.32% |   1.104G |    575x | 882.806 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    484x | 904.370 us | 1.35% | 877.673 us | 0.49% |   1.195G |    603x | 896.438 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    444x | 914.148 us | 1.92% | 884.946 us | 1.14% |   1.185G |    600x | 890.148 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    424x | 910.769 us | 2.03% | 880.485 us | 0.83% |   1.191G |    602x | 882.271 us |           0 |    PASS |
|            Random | inline |           Native_FP64 |   1048576 |    568x | 806.109 us | 1.20% | 782.031 us | 0.94% |   1.341G |    672x | 774.822 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |    376x | 803.501 us | 0.57% | 779.464 us | 0.09% |   1.345G |    672x | 774.670 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |    374x | 803.118 us | 0.60% | 779.176 us | 0.08% |   1.346G |    673x | 774.479 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    440x | 825.067 us | 0.56% | 801.064 us | 0.13% |   1.309G |    668x | 781.309 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    350x | 824.634 us | 0.44% | 801.054 us | 0.13% |   1.309G |    667x | 781.372 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    464x | 824.514 us | 0.53% | 800.945 us | 0.12% |   1.309G |    665x | 781.238 us |           0 |    PASS |

## bench_orient2d_filtered

### [0] NVIDIA GeForce RTX 4090

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|--------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |    Int128_Bounded |   1048576 |    314x | 114.543 us |  7.69% |  85.177 us | 0.82% |  12.311G |  42609x |  23.967 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    440x | 104.905 us |  5.57% |  80.415 us | 0.67% |  13.040G |  47997x |  21.219 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    624x | 119.347 us |  2.88% |  91.751 us | 0.96% |  11.429G |  42831x |  25.321 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    364x | 104.729 us |  4.97% |  80.397 us | 0.69% |  13.043G |  45351x |  21.410 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    402x | 119.644 us |  3.12% |  92.314 us | 0.84% |  11.359G |  39534x |  27.878 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    428x | 104.056 us |  5.03% |  80.409 us | 0.65% |  13.041G |  46725x |  21.497 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    338x | 121.938 us |  4.75% |  93.968 us | 0.83% |  11.159G |  35937x |  31.905 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    302x | 104.880 us |  5.73% |  80.438 us | 0.67% |  13.036G |  46725x |  21.486 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    352x | 125.280 us |  5.17% |  97.341 us | 0.81% |  10.772G |  34335x |  34.708 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    302x | 104.892 us |  7.33% |  80.379 us | 0.67% |  13.045G |  46725x |  21.479 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    308x | 131.962 us |  6.06% | 103.899 us | 0.88% |  10.092G |  32805x |  38.038 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |    302x | 104.850 us |  7.88% |  80.345 us | 0.65% |  13.051G |  45351x |  21.503 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    332x | 141.639 us |  5.71% | 112.683 us | 0.87% |   9.306G |  30327x |  41.523 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    310x | 103.549 us |  2.78% |  80.351 us | 0.67% |  13.050G |  46725x |  21.518 us |       100.00% |           0 |    PASS |
|    compact |       0% |    FP32_Expansion |   1048576 |    476x | 113.875 us |  5.60% |  85.254 us | 0.81% |  12.299G |  42570x |  24.174 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |    316x | 106.056 us | 28.45% |  80.348 us | 0.67% |  13.050G |  45351x |  21.386 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    496x | 142.827 us |  4.77% | 113.746 us | 0.84% |   9.219G |  27534x |  45.211 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    334x | 173.976 us |  4.79% | 148.932 us | 0.78% |   7.041G |  14970x |  95.428 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    342x | 159.046 us |  4.76% | 130.030 us | 0.85% |   8.064G |  20025x |  66.853 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    402x | 321.951 us |  2.22% | 297.052 us | 0.50% |   3.530G |   7074x | 205.328 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    436x | 184.638 us |  1.71% | 156.551 us | 0.61% |   6.698G |  13620x | 102.116 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    450x | 407.280 us |  2.05% | 382.116 us | 0.41% |   2.744G |   1803x | 280.875 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    572x | 270.294 us |  3.51% | 241.121 us | 0.84% |   4.349G |   2436x | 205.669 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    378x | 486.642 us |  0.91% | 462.767 us | 0.43% |   2.266G |   1352x | 383.794 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    520x | 422.901 us |  3.83% | 387.363 us | 1.02% |   2.707G |   3993x | 350.467 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    352x | 566.118 us |  0.41% | 542.642 us | 0.39% |   1.932G |   1091x | 476.014 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    520x | 699.411 us |  1.42% | 669.877 us | 1.18% |   1.565G |    827x | 629.739 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    506x | 635.117 us |  2.47% | 610.343 us | 0.30% |   1.718G |    909x | 572.713 us |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    550x | 114.164 us |  5.03% |  85.444 us | 0.74% |  12.272G |  40575x |  24.263 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |    420x | 105.610 us |  3.51% |  81.611 us | 0.74% |  12.848G |  48327x |  21.217 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    394x | 270.904 us |  5.10% | 239.055 us | 0.38% |   4.386G |   8565x | 172.762 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    384x | 630.255 us |  1.23% | 606.301 us | 0.93% |   1.729G |    868x | 598.738 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    498x | 269.680 us |  3.22% | 239.652 us | 0.33% |   4.375G |   8424x | 175.320 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    340x |   1.379 ms |  0.47% |   1.354 ms | 0.19% | 774.397M |    390x |   1.340 ms |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    334x | 314.627 us |  0.41% | 287.323 us | 0.30% |   3.649G |   6615x | 226.365 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    480x |   1.545 ms |  0.57% |   1.520 ms | 0.05% | 689.780M |    480x |   1.504 ms |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    420x | 507.013 us |  1.46% | 478.028 us | 0.18% |   2.194G |   1232x | 415.644 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    354x |   1.550 ms |  0.43% |   1.526 ms | 0.06% | 687.314M |    354x |   1.508 ms |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    404x | 894.952 us |  0.90% | 865.099 us | 0.11% |   1.212G |    649x | 800.419 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    418x |   1.556 ms |  0.30% |   1.531 ms | 0.06% | 684.679M |    418x |   1.514 ms |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    436x |   1.667 ms |  0.38% |   1.638 ms | 0.06% | 640.125M |    436x |   1.570 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    366x |   1.559 ms |  0.38% |   1.534 ms | 0.06% | 683.342M |    366x |   1.517 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |  SoftFloat_Inline |   1048576 |    304x | 114.122 us |  6.60% |  85.439 us | 0.75% |  12.273G |  42831x |  24.309 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |    410x | 104.485 us |  2.23% |  81.123 us | 0.67% |  12.926G |  48090x |  21.652 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    530x | 217.485 us |  2.46% | 189.248 us | 0.56% |   5.541G |  10857x | 122.650 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    490x | 552.670 us |  1.29% | 528.228 us | 0.70% |   1.985G |   2838x | 513.629 us |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |    456x | 218.600 us |  2.47% | 190.160 us | 0.46% |   5.514G |  11493x | 125.744 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    498x |   1.217 ms |  0.56% |   1.193 ms | 0.37% | 878.750M |    498x |   1.184 ms |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    508x | 314.420 us |  2.23% | 285.280 us | 0.34% |   3.676G |   6702x | 223.430 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    474x |   1.401 ms |  0.29% |   1.378 ms | 0.18% | 761.149M |    474x |   1.369 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    466x | 509.819 us |  1.23% | 480.907 us | 0.23% |   2.180G |   1223x | 417.701 us |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    520x |   1.506 ms |  0.53% |   1.481 ms | 0.32% | 708.076M |    520x |   1.472 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |    394x | 903.475 us |  1.09% | 872.824 us | 0.21% |   1.201G |    643x | 806.797 us |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    546x |   1.543 ms |  0.52% |   1.517 ms | 0.19% | 691.062M |    546x |   1.508 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    402x |   1.687 ms |  0.49% |   1.657 ms | 0.28% | 632.634M |    402x |   1.590 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    534x |   1.570 ms |  0.27% |   1.546 ms | 0.12% | 678.443M |    534x |   1.539 ms |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    484x | 114.148 us |  5.74% |  85.349 us | 0.75% |  12.286G |  41673x |  24.128 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |    516x | 105.362 us |  5.48% |  81.540 us | 0.66% |  12.860G |  46725x |  21.218 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    334x | 270.998 us |  4.83% | 237.818 us | 0.41% |   4.409G |   8709x | 171.532 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    386x | 446.537 us |  2.15% | 418.954 us | 1.18% |   2.503G |   1262x | 411.549 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    338x | 270.115 us |  4.84% | 238.550 us | 0.33% |   4.396G |   8565x | 174.141 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    360x |   1.012 ms |  0.72% | 988.046 us | 0.49% |   1.061G |    536x | 981.026 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    510x | 309.312 us |  1.93% | 280.663 us | 0.36% |   3.736G |   2294x | 218.874 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    596x |   1.222 ms |  0.55% |   1.198 ms | 0.35% | 875.200M |    596x |   1.190 ms |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    374x | 479.591 us |  0.72% | 452.001 us | 0.20% |   2.320G |   1314x | 390.229 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    450x |   1.340 ms |  0.75% |   1.314 ms | 0.12% | 798.271M |    450x |   1.306 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    388x | 842.297 us |  1.20% | 810.848 us | 0.14% |   1.293G |    693x | 747.829 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    366x |   1.385 ms |  0.62% |   1.360 ms | 0.07% | 770.932M |    387x |   1.352 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    340x |   1.558 ms |  0.49% |   1.528 ms | 0.09% | 686.031M |    357x |   1.462 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    354x |   1.414 ms |  0.33% |   1.390 ms | 0.07% | 754.330M |    378x |   1.383 ms |       100.00% |           0 |    PASS |
|    compact |       0% |      uFP64_native |   1048576 |    310x | 114.059 us |  6.75% |  85.363 us | 0.76% |  12.284G |  42831x |  24.188 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |    368x | 105.057 us |  4.25% |  81.750 us | 0.65% |  12.827G |  46725x |  21.240 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    454x | 202.859 us |  2.57% | 174.538 us | 0.52% |   6.008G |  13176x | 108.320 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    580x | 353.073 us |  2.11% | 328.403 us | 1.05% |   3.193G |   1636x | 317.762 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    486x | 204.329 us |  4.07% | 174.950 us | 0.47% |   5.994G |  12849x | 110.432 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    364x | 750.632 us |  0.93% | 726.246 us | 0.20% |   1.444G |    731x | 712.726 us |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    552x | 230.886 us |  3.30% | 201.776 us | 0.42% |   5.197G |  10278x | 140.144 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    400x | 840.690 us |  0.15% | 817.510 us | 0.13% |   1.283G |    649x | 801.636 us |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    362x | 341.137 us |  1.42% | 313.299 us | 0.68% |   3.347G |   2015x | 252.722 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    580x | 960.533 us |  0.67% | 936.191 us | 0.36% |   1.120G |    580x | 920.655 us |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    338x | 561.819 us |  1.20% | 532.983 us | 0.62% |   1.967G |   1095x | 475.653 us |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    390x |   1.038 ms |  1.00% |   1.013 ms | 0.51% |   1.035G |    526x | 992.885 us |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    692x |   1.001 ms |  1.17% | 971.741 us | 0.96% |   1.079G |    692x | 923.404 us |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    572x | 903.938 us |  1.65% | 875.887 us | 0.82% |   1.197G |    608x | 868.047 us |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    542x | 113.834 us |  4.25% |  85.486 us | 0.72% |  12.266G |  40575x |  24.272 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |    390x | 106.073 us |  5.13% |  81.998 us | 0.68% |  12.788G |  48183x |  21.230 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    430x | 205.239 us |  4.82% | 175.758 us | 0.54% |   5.966G |  13065x | 109.491 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    340x | 369.511 us |  2.00% | 345.125 us | 1.02% |   3.038G |   1529x | 337.251 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    442x | 204.727 us |  2.91% | 176.162 us | 0.44% |   5.952G |  12741x | 112.042 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    358x | 783.926 us |  0.88% | 759.295 us | 0.34% |   1.381G |    692x | 748.411 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    432x | 232.458 us |  3.64% | 203.045 us | 0.42% |   5.164G |  10278x | 141.968 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    444x | 864.932 us |  0.40% | 841.273 us | 0.26% |   1.246G |    627x | 827.626 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    312x | 342.236 us |  0.75% | 314.772 us | 0.33% |   3.331G |   1992x | 254.804 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    370x | 954.595 us |  0.52% | 930.964 us | 0.34% |   1.126G |    571x | 918.264 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    310x | 560.858 us |  0.99% | 532.692 us | 0.27% |   1.968G |   1110x | 476.734 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    376x |   1.036 ms |  1.18% |   1.011 ms | 1.06% |   1.037G |    522x | 987.883 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    634x |   1.001 ms |  0.97% | 972.464 us | 0.74% |   1.078G |    634x | 925.386 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    426x | 917.296 us |  2.11% | 884.684 us | 0.77% |   1.185G |    595x | 887.011 us |       100.00% |           0 |    PASS |
|    compact |       0% |       Native_FP64 |   1048576 |    344x | 114.429 us |  8.16% |  85.280 us | 0.74% |  12.296G |  41673x |  23.952 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |    320x | 104.596 us |  4.16% |  80.368 us | 0.66% |  13.047G |  46725x |  21.403 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    494x | 193.565 us |  3.26% | 163.928 us | 0.54% |   6.397G |  14409x |  97.520 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    460x | 301.219 us |  2.26% | 277.606 us | 1.74% |   3.777G |   1939x | 264.120 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    316x | 193.357 us |  3.52% | 164.509 us | 0.46% |   6.374G |  14277x |  99.687 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    442x | 722.517 us |  1.11% | 697.948 us | 0.66% |   1.502G |    770x | 684.556 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    452x | 272.633 us |  4.94% | 238.597 us | 0.33% |   4.395G |   8415x | 175.962 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    396x | 834.889 us |  0.82% | 810.224 us | 0.30% |   1.294G |    658x | 795.007 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    446x | 315.281 us |  0.93% | 287.619 us | 0.26% |   3.646G |   6561x | 226.372 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    674x | 841.054 us |  0.23% | 817.606 us | 0.13% |   1.282G |    674x | 800.364 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    374x | 513.730 us |  0.80% | 485.740 us | 0.19% |   2.159G |   1217x | 420.887 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    490x | 841.622 us |  0.29% | 818.102 us | 0.12% |   1.282G |    652x | 800.394 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    398x | 913.086 us |  1.52% | 878.411 us | 0.11% |   1.194G |    640x | 811.261 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    408x | 840.805 us |  0.37% | 817.404 us | 0.13% |   1.283G |    652x | 800.484 us |       100.00% |           0 |    PASS |
