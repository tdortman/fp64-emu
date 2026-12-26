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
Run:  [1/74] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 0.710367ms GPU, 0.724027ms CPU, 0.23s total GPU, 0.25s total wall, 318x 
Pass: Batch: 0.707260ms GPU, 0.52s total GPU, 0.52s total wall, 740x
Run:  [2/74] bench_poly15 [Device=0 Input=Outliers_10pct Method=Native_FP64_Horner]
Pass: Cold: 0.710656ms GPU, 0.724834ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.707285ms GPU, 0.52s total GPU, 0.52s total wall, 739x
Run:  [3/74] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 0.755712ms GPU, 0.769524ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.751939ms GPU, 0.52s total GPU, 0.52s total wall, 697x
Run:  [4/74] bench_poly15 [Device=0 Input=Outliers_10pct Method=Native_FP64_PS]
Pass: Cold: 0.754770ms GPU, 0.768432ms CPU, 0.59s total GPU, 0.64s total wall, 776x 
Pass: Batch: 0.751967ms GPU, 0.58s total GPU, 0.58s total wall, 776x
Run:  [5/74] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 0.734914ms GPU, 0.748544ms CPU, 0.47s total GPU, 0.51s total wall, 636x 
Pass: Batch: 0.750255ms GPU, 0.52s total GPU, 0.52s total wall, 695x
Run:  [6/74] bench_poly15 [Device=0 Input=Outliers_10pct Method=uFP64_Horner]
Pass: Cold: 0.743534ms GPU, 0.757247ms CPU, 0.33s total GPU, 0.37s total wall, 448x 
Pass: Batch: 0.750994ms GPU, 0.52s total GPU, 0.52s total wall, 692x
Run:  [7/74] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.408588ms GPU, 0.422111ms CPU, 0.14s total GPU, 0.17s total wall, 352x 
Pass: Batch: 0.414742ms GPU, 0.53s total GPU, 0.53s total wall, 1268x
Run:  [8/74] bench_poly15 [Device=0 Input=Outliers_10pct Method=uFP64_Horner_DualPipe]
Pass: Cold: 0.409514ms GPU, 0.423035ms CPU, 0.23s total GPU, 0.27s total wall, 566x 
Pass: Batch: 0.415203ms GPU, 0.52s total GPU, 0.52s total wall, 1261x
Run:  [9/74] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 0.900929ms GPU, 0.914593ms CPU, 0.37s total GPU, 0.40s total wall, 408x 
Pass: Batch: 0.907078ms GPU, 0.52s total GPU, 0.52s total wall, 572x
Run:  [10/74] bench_poly15 [Device=0 Input=Outliers_10pct Method=TF72_Kouya26_72b]
Pass: Cold: 0.900502ms GPU, 0.914231ms CPU, 0.37s total GPU, 0.39s total wall, 406x 
Pass: Batch: 0.907580ms GPU, 0.52s total GPU, 0.52s total wall, 574x
Run:  [11/74] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 0.455437ms GPU, 0.469273ms CPU, 0.12s total GPU, 0.14s total wall, 262x 
Pass: Batch: 0.452334ms GPU, 0.52s total GPU, 0.52s total wall, 1159x
Run:  [12/74] bench_poly15 [Device=0 Input=Outliers_10pct Method=DF64_Opt_48b]
Pass: Cold: 0.454776ms GPU, 0.468253ms CPU, 0.10s total GPU, 0.12s total wall, 222x 
Pass: Batch: 0.452349ms GPU, 0.52s total GPU, 0.52s total wall, 1153x
Run:  [13/74] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.264192ms GPU, 0.278770ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.269526ms GPU, 0.53s total GPU, 0.53s total wall, 1969x
Run:  [14/74] bench_poly15 [Device=0 Input=Outliers_10pct Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268548ms GPU, 0.282109ms CPU, 0.08s total GPU, 0.10s total wall, 300x 
Pass: Batch: 0.271937ms GPU, 0.53s total GPU, 0.53s total wall, 1936x
Run:  [15/74] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.832122ms GPU, 0.845885ms CPU, 0.34s total GPU, 0.37s total wall, 412x 
Pass: Batch: 0.838762ms GPU, 0.52s total GPU, 0.52s total wall, 621x
Run:  [16/74] bench_poly15 [Device=0 Input=Outliers_10pct Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.832138ms GPU, 0.845701ms CPU, 0.35s total GPU, 0.38s total wall, 416x 
Pass: Batch: 0.838722ms GPU, 0.52s total GPU, 0.52s total wall, 619x
Run:  [17/74] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.153028ms GPU, 2.166635ms CPU, 0.71s total GPU, 0.74s total wall, 332x 
Pass: Batch: 2.159675ms GPU, 0.72s total GPU, 0.72s total wall, 332x
Run:  [18/74] bench_poly15 [Device=0 Input=Outliers_10pct Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.152057ms GPU, 2.165689ms CPU, 0.75s total GPU, 0.77s total wall, 348x 
Pass: Batch: 2.160811ms GPU, 0.75s total GPU, 0.75s total wall, 348x
Run:  [19/74] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.187384ms GPU, 0.200900ms CPU, 0.06s total GPU, 0.09s total wall, 336x 
Pass: Batch: 0.184344ms GPU, 0.51s total GPU, 0.51s total wall, 2772x
Run:  [20/74] bench_poly15 [Device=0 Input=Outliers_10pct Method=BFP64_Horner_58b]
Pass: Cold: 0.400378ms GPU, 0.413836ms CPU, 0.13s total GPU, 0.15s total wall, 322x 
Pass: Batch: 0.397282ms GPU, 0.52s total GPU, 0.52s total wall, 1311x
Run:  [21/74] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.147354ms GPU, 0.160547ms CPU, 0.04s total GPU, 0.06s total wall, 302x 
Pass: Batch: 0.143783ms GPU, 0.51s total GPU, 0.51s total wall, 3580x
Run:  [22/74] bench_poly15 [Device=0 Input=Outliers_10pct Method=BFP64_PS_58b]
Pass: Cold: 0.360861ms GPU, 0.374411ms CPU, 0.12s total GPU, 0.14s total wall, 336x 
Pass: Batch: 0.356075ms GPU, 0.52s total GPU, 0.52s total wall, 1455x
Run:  [23/74] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.131072ms GPU, 0.144764ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.129025ms GPU, 0.51s total GPU, 0.51s total wall, 3984x
Run:  [24/74] bench_poly15 [Device=0 Input=Outliers_10pct Method=BFP64_DualPipe]
Pass: Cold: 0.406427ms GPU, 0.420172ms CPU, 0.13s total GPU, 0.15s total wall, 308x 
Pass: Batch: 0.401223ms GPU, 0.52s total GPU, 0.52s total wall, 1292x
Run:  [25/74] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 0.397710ms GPU, 0.411229ms CPU, 0.38s total GPU, 0.45s total wall, 952x 
Pass: Batch: 0.407509ms GPU, 0.52s total GPU, 0.52s total wall, 1283x
Run:  [26/74] bench_poly15 [Device=0 Input=Outliers_10pct Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range
Run:  [27/74] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 0.589361ms GPU, 0.602987ms CPU, 0.17s total GPU, 0.19s total wall, 292x 
Pass: Batch: 0.587233ms GPU, 0.52s total GPU, 0.52s total wall, 890x
Run:  [28/74] bench_stencil27 [Device=0 Input=MixedScale Method=Native_FP64_ZStream]
Pass: Cold: 0.588957ms GPU, 0.602449ms CPU, 0.21s total GPU, 0.24s total wall, 354x 
Pass: Batch: 0.587401ms GPU, 0.52s total GPU, 0.52s total wall, 892x
Run:  [29/74] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 0.747291ms GPU, 0.762252ms CPU, 0.45s total GPU, 0.50s total wall, 600x 
Pass: Batch: 0.791682ms GPU, 0.52s total GPU, 0.52s total wall, 655x
Run:  [30/74] bench_stencil27 [Device=0 Input=MixedScale Method=uFP64_ZStream]
Pass: Cold: 0.749993ms GPU, 0.765111ms CPU, 0.48s total GPU, 0.54s total wall, 646x 
Pass: Batch: 0.792767ms GPU, 0.52s total GPU, 0.52s total wall, 658x
Run:  [31/74] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.466249ms GPU, 0.481332ms CPU, 0.15s total GPU, 0.17s total wall, 312x 
Pass: Batch: 0.501571ms GPU, 0.53s total GPU, 0.53s total wall, 1066x
Run:  [32/74] bench_stencil27 [Device=0 Input=MixedScale Method=uFP64_ZStream_DualPipe]
Pass: Cold: 0.476003ms GPU, 0.491046ms CPU, 0.43s total GPU, 0.50s total wall, 904x 
Pass: Batch: 0.506300ms GPU, 0.52s total GPU, 0.52s total wall, 1029x
Run:  [33/74] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.792124ms GPU, 0.807289ms CPU, 0.55s total GPU, 0.60s total wall, 690x 
Pass: Batch: 0.835722ms GPU, 0.58s total GPU, 0.58s total wall, 690x
Run:  [34/74] bench_stencil27 [Device=0 Input=MixedScale Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.790339ms GPU, 0.805405ms CPU, 0.51s total GPU, 0.56s total wall, 646x 
Pass: Batch: 0.835131ms GPU, 0.54s total GPU, 0.54s total wall, 646x
Run:  [35/74] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.256028ms GPU, 0.270975ms CPU, 0.10s total GPU, 0.13s total wall, 394x 
Pass: Batch: 0.260637ms GPU, 0.58s total GPU, 0.58s total wall, 2240x
Run:  [36/74] bench_stencil27 [Device=0 Input=MixedScale Method=BFP64_ZStream_58b]
Pass: Cold: 0.595728ms GPU, 0.610786ms CPU, 0.26s total GPU, 0.30s total wall, 444x 
Pass: Batch: 0.587236ms GPU, 1.44s total GPU, 1.44s total wall, 2457x
Run:  [37/74] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.266244ms GPU, 0.281488ms CPU, 0.08s total GPU, 0.11s total wall, 316x 
Pass: Batch: 0.249641ms GPU, 0.56s total GPU, 0.56s total wall, 2251x
Run:  [38/74] bench_stencil27 [Device=0 Input=MixedScale Method=BFP64_DualPipe]
Pass: Cold: 0.776714ms GPU, 0.791654ms CPU, 0.35s total GPU, 0.39s total wall, 454x 
Pass: Batch: 0.766404ms GPU, 0.59s total GPU, 0.59s total wall, 770x
Run:  [39/74] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.265810ms GPU, 0.280800ms CPU, 0.10s total GPU, 0.13s total wall, 378x 
Pass: Batch: 0.288043ms GPU, 0.56s total GPU, 0.56s total wall, 1959x
Run:  [40/74] bench_stencil27 [Device=0 Input=MixedScale Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [41/74] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 6.936665ms GPU, 6.951601ms CPU, 3.57s total GPU, 3.60s total wall, 514x 
Pass: Batch: 6.933448ms GPU, 3.56s total GPU, 3.56s total wall, 514x
Run:  [42/74] bench_nbody [Device=0 Input=Outliers_10pct Method=Native_FP64_Tiled]
Pass: Cold: 6.936340ms GPU, 6.950869ms CPU, 2.91s total GPU, 2.95s total wall, 420x 
Pass: Batch: 6.933146ms GPU, 2.91s total GPU, 2.91s total wall, 420x
Run:  [43/74] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 5.451275ms GPU, 5.468292ms CPU, 2.05s total GPU, 2.08s total wall, 376x 
Pass: Batch: 5.448320ms GPU, 2.05s total GPU, 2.05s total wall, 376x
Run:  [44/74] bench_nbody [Device=0 Input=Outliers_10pct Method=Native_FP64_Cubic]
Pass: Cold: 5.451533ms GPU, 5.467733ms CPU, 1.74s total GPU, 1.77s total wall, 320x 
Pass: Batch: 5.448538ms GPU, 1.74s total GPU, 1.74s total wall, 320x
Run:  [45/74] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 4.660157ms GPU, 4.676410ms CPU, 1.65s total GPU, 1.68s total wall, 354x 
Pass: Batch: 4.694398ms GPU, 1.66s total GPU, 1.66s total wall, 354x
Run:  [46/74] bench_nbody [Device=0 Input=Outliers_10pct Method=uFP64_SplitK]
Pass: Cold: 4.690310ms GPU, 4.707103ms CPU, 1.53s total GPU, 1.55s total wall, 326x 
Pass: Batch: 4.699858ms GPU, 1.53s total GPU, 1.53s total wall, 326x
Run:  [47/74] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.655063ms GPU, 1.670257ms CPU, 0.04s total GPU, 0.04s total wall, 22x 
Pass: Batch: 1.650911ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [48/74] bench_nbody [Device=0 Input=Outliers_10pct Method=DF64_Opt_48b_Tiled]
Pass: Cold: 1.654198ms GPU, 1.668702ms CPU, 0.60s total GPU, 0.62s total wall, 360x 
Pass: Batch: 1.651280ms GPU, 0.59s total GPU, 0.59s total wall, 360x
Run:  [49/74] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.228584ms GPU, 2.243853ms CPU, 0.62s total GPU, 0.64s total wall, 276x 
Pass: Batch: 2.224811ms GPU, 0.61s total GPU, 0.61s total wall, 276x
Run:  [50/74] bench_nbody [Device=0 Input=Outliers_10pct Method=CCCL_fp32mp2_mid]
Pass: Cold: 2.227854ms GPU, 2.242403ms CPU, 0.93s total GPU, 0.96s total wall, 418x 
Pass: Batch: 2.224848ms GPU, 0.93s total GPU, 0.93s total wall, 418x
Run:  [51/74] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.838149ms GPU, 15.853086ms CPU, 8.17s total GPU, 8.21s total wall, 516x 
Pass: Batch: 15.835284ms GPU, 8.17s total GPU, 8.17s total wall, 516x
Run:  [52/74] bench_nbody [Device=0 Input=Outliers_10pct Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 15.757190ms GPU, 15.772270ms CPU, 8.60s total GPU, 8.65s total wall, 546x 
Pass: Batch: 15.754242ms GPU, 8.60s total GPU, 8.60s total wall, 546x
Run:  [53/74] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 1.105664ms GPU, 1.122098ms CPU, 0.36s total GPU, 0.39s total wall, 328x 
Pass: Batch: 1.113504ms GPU, 0.52s total GPU, 0.52s total wall, 470x
Run:  [54/74] bench_nbody [Device=0 Input=Outliers_10pct Method=BFP64_Cubic_58b]
Pass: Cold: 2.323583ms GPU, 2.339698ms CPU, 1.18s total GPU, 1.22s total wall, 508x 
Pass: Batch: 2.323087ms GPU, 1.18s total GPU, 1.18s total wall, 508x
Run:  [55/74] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 1.163075ms GPU, 1.179738ms CPU, 0.38s total GPU, 0.41s total wall, 328x 
Pass: Batch: 1.164414ms GPU, 0.52s total GPU, 0.52s total wall, 447x
Run:  [56/74] bench_nbody [Device=0 Input=Outliers_10pct Method=BFP64_DualPipe]
Pass: Cold: 2.282593ms GPU, 2.298880ms CPU, 1.21s total GPU, 1.24s total wall, 528x 
Pass: Batch: 2.284048ms GPU, 1.21s total GPU, 1.21s total wall, 528x
Run:  [57/74] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 1.302818ms GPU, 1.317801ms CPU, 0.49s total GPU, 0.51s total wall, 374x 
Pass: Batch: 1.300617ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [58/74] bench_fir64 [Device=0 Input=MixedScale Method=Native_FP64]
Pass: Cold: 1.302642ms GPU, 1.317648ms CPU, 0.44s total GPU, 0.46s total wall, 336x 
Pass: Batch: 1.300610ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [59/74] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 1.404323ms GPU, 1.419749ms CPU, 0.74s total GPU, 0.77s total wall, 526x 
Pass: Batch: 1.444734ms GPU, 0.76s total GPU, 0.76s total wall, 526x
Run:  [60/74] bench_fir64 [Device=0 Input=MixedScale Method=uFP64]
Pass: Cold: 1.405426ms GPU, 1.420686ms CPU, 0.69s total GPU, 0.72s total wall, 488x 
Pass: Batch: 1.445747ms GPU, 0.71s total GPU, 0.71s total wall, 488x
Run:  [61/74] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 0.848887ms GPU, 0.864104ms CPU, 0.52s total GPU, 0.56s total wall, 608x 
Pass: Batch: 0.900544ms GPU, 0.55s total GPU, 0.55s total wall, 608x
Run:  [62/74] bench_fir64 [Device=0 Input=MixedScale Method=uFP64_DualPipe]
Pass: Cold: 0.849837ms GPU, 0.865313ms CPU, 0.53s total GPU, 0.57s total wall, 618x 
Pass: Batch: 0.901418ms GPU, 0.56s total GPU, 0.56s total wall, 618x
Run:  [63/74] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 17.268663ms GPU, 17.283821ms CPU, 7.05s total GPU, 7.07s total wall, 408x 
Pass: Batch: 17.268871ms GPU, 7.05s total GPU, 7.05s total wall, 408x
Run:  [64/74] bench_fir64 [Device=0 Input=MixedScale Method=TF72_Kouya26_72b]
Pass: Cold: 17.270450ms GPU, 17.285444ms CPU, 7.84s total GPU, 7.87s total wall, 454x 
Pass: Batch: 17.268260ms GPU, 7.84s total GPU, 7.84s total wall, 454x
Run:  [65/74] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.606282ms GPU, 1.621714ms CPU, 0.73s total GPU, 0.76s total wall, 456x 
Pass: Batch: 1.645795ms GPU, 0.75s total GPU, 0.75s total wall, 456x
Run:  [66/74] bench_fir64 [Device=0 Input=MixedScale Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.607835ms GPU, 1.623041ms CPU, 0.67s total GPU, 0.69s total wall, 414x 
Pass: Batch: 1.649043ms GPU, 0.68s total GPU, 0.68s total wall, 414x
Run:  [67/74] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.283128ms GPU, 0.298164ms CPU, 0.33s total GPU, 0.40s total wall, 1150x 
Pass: Batch: 0.311592ms GPU, 0.55s total GPU, 0.55s total wall, 1778x
Run:  [68/74] bench_fir64 [Device=0 Input=MixedScale Method=BFP64_58b]
Pass: Cold: 0.542701ms GPU, 0.557635ms CPU, 0.30s total GPU, 0.34s total wall, 562x 
Pass: Batch: 0.559132ms GPU, 0.54s total GPU, 0.54s total wall, 960x
Run:  [69/74] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.206538ms GPU, 0.222051ms CPU, 0.08s total GPU, 0.10s total wall, 378x 
Pass: Batch: 0.251144ms GPU, 0.61s total GPU, 0.61s total wall, 2436x
Run:  [70/74] bench_fir64 [Device=0 Input=MixedScale Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [71/74] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.218554ms GPU, 0.233530ms CPU, 0.07s total GPU, 0.09s total wall, 324x 
Pass: Batch: 0.269854ms GPU, 0.62s total GPU, 0.62s total wall, 2302x
Run:  [72/74] bench_fir64 [Device=0 Input=MixedScale Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [73/74] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.219357ms GPU, 0.234528ms CPU, 0.23s total GPU, 0.30s total wall, 1038x 
Pass: Batch: 0.254171ms GPU, 0.57s total GPU, 0.57s total wall, 2261x
Run:  [74/74] bench_fir64 [Device=0 Input=MixedScale Method=DualPipe_TC_Nat]
Skip: fixed exponent range
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA GeForce RTX 5090

|     Input      |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Rel Err | Verdict |
|----------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|        Uniform |    Native_FP64_Horner | 503316480 |    318x | 724.027 us | 0.17% | 710.367 us | 0.10% | 708.531G |    740x | 707.260 us |    0.00e+00 |    PASS |
| Outliers_10pct |    Native_FP64_Horner | 503316480 |     10x | 724.834 us | 0.15% | 710.656 us | 0.00% | 708.242G |    739x | 707.285 us |    0.00e+00 |    PASS |
|        Uniform |        Native_FP64_PS | 503316480 |     10x | 769.524 us | 0.12% | 755.712 us | 0.00% | 666.016G |    697x | 751.939 us |    7.06e-16 |    PASS |
| Outliers_10pct |        Native_FP64_PS | 503316480 |    776x | 768.432 us | 0.20% | 754.770 us | 0.14% | 666.847G |    776x | 751.967 us |    7.06e-16 |    PASS |
|        Uniform |          uFP64_Horner | 503316480 |    636x | 748.544 us | 1.10% | 734.914 us | 1.11% | 684.865G |    695x | 750.255 us |    0.00e+00 |    PASS |
| Outliers_10pct |          uFP64_Horner | 503316480 |    448x | 757.247 us | 0.72% | 743.534 us | 0.74% | 676.925G |    692x | 750.994 us |    0.00e+00 |    PASS |
|        Uniform | uFP64_Horner_DualPipe | 503316480 |    352x | 422.111 us | 0.58% | 408.588 us | 0.53% |   1.232T |   1268x | 414.742 us |    0.00e+00 |    PASS |
| Outliers_10pct | uFP64_Horner_DualPipe | 503316480 |    566x | 423.035 us | 0.67% | 409.514 us | 0.61% |   1.229T |   1261x | 415.203 us |    0.00e+00 |    PASS |
|        Uniform |      TF72_Kouya26_72b | 503316480 |    408x | 914.593 us | 0.56% | 900.929 us | 0.56% | 558.664G |    572x | 907.078 us |    1.09e-15 |    PASS |
| Outliers_10pct |      TF72_Kouya26_72b | 503316480 |    406x | 914.231 us | 0.74% | 900.502 us | 0.70% | 558.929G |    574x | 907.580 us |    1.09e-15 |    PASS |
|        Uniform |          DF64_Opt_48b | 503316480 |    262x | 469.273 us | 0.53% | 455.437 us | 0.47% |   1.105T |   1159x | 452.334 us |    9.18e-15 |    PASS |
| Outliers_10pct |          DF64_Opt_48b | 503316480 |    222x | 468.253 us | 0.23% | 454.776 us | 0.11% |   1.107T |   1153x | 452.349 us |    9.18e-15 |    PASS |
|        Uniform |      CCCL_fp32mp2_mid | 503316480 |     10x | 278.770 us | 0.36% | 264.192 us | 0.00% |   1.905T |   1969x | 269.526 us |    9.52e-15 |    PASS |
| Outliers_10pct |      CCCL_fp32mp2_mid | 503316480 |    300x | 282.109 us | 0.49% | 268.548 us | 0.38% |   1.874T |   1936x | 271.937 us |    9.52e-15 |    PASS |
|        Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    412x | 845.885 us | 0.68% | 832.122 us | 0.47% | 604.859G |    621x | 838.762 us |    9.24e-16 |    PASS |
| Outliers_10pct |  CCCL_fp64emu_unp_mid | 503316480 |    416x | 845.701 us | 0.44% | 832.138 us | 0.43% | 604.848G |    619x | 838.722 us |    9.24e-16 |    PASS |
|        Uniform | CCCL_fp64emu_unp_high | 503316480 |    332x |   2.167 ms | 0.47% |   2.153 ms | 0.47% | 233.771G |    332x |   2.160 ms |    9.24e-16 |    PASS |
| Outliers_10pct | CCCL_fp64emu_unp_high | 503316480 |    348x |   2.166 ms | 0.59% |   2.152 ms | 0.59% | 233.877G |    348x |   2.161 ms |    9.24e-16 |    PASS |
|        Uniform |      BFP64_Horner_58b | 503316480 |    336x | 200.900 us | 0.74% | 187.384 us | 0.63% |   2.686T |   2772x | 184.344 us |    9.82e-16 |    PASS |
| Outliers_10pct |      BFP64_Horner_58b | 503316480 |    322x | 413.836 us | 1.27% | 400.378 us | 1.29% |   1.257T |   1311x | 397.282 us |    9.82e-16 |    PASS |
|        Uniform |          BFP64_PS_58b | 503316480 |    302x | 160.547 us | 0.51% | 147.354 us | 0.30% |   3.416T |   3580x | 143.783 us |    1.06e-15 |    PASS |
| Outliers_10pct |          BFP64_PS_58b | 503316480 |    336x | 374.411 us | 1.57% | 360.861 us | 1.60% |   1.395T |   1455x | 356.075 us |    1.06e-15 |    PASS |
|        Uniform |        BFP64_DualPipe | 503316480 |     10x | 144.764 us | 0.83% | 131.072 us | 0.00% |   3.840T |   3984x | 129.025 us |    1.06e-15 |    PASS |
| Outliers_10pct |        BFP64_DualPipe | 503316480 |    308x | 420.172 us | 0.49% | 406.427 us | 0.41% |   1.238T |   1292x | 401.223 us |    1.06e-15 |    PASS |
|        Uniform |        TC_FP64_32lane | 503316480 |    952x | 411.229 us | 1.02% | 397.710 us | 1.03% |   1.266T |   1283x | 407.509 us |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA GeForce RTX 5090

|   Input    |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Rel Err | Verdict |
|------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|-------------|---------|
|     Smooth |    Native_FP64_ZStream | 452984832 |    292x | 602.987 us | 0.26% | 589.361 us | 0.20% | 768.604G | 460.848 GB/s | 25.72% |    890x | 587.233 us |    0.00e+00 |    PASS |
| MixedScale |    Native_FP64_ZStream | 452984832 |    354x | 602.449 us | 0.28% | 588.957 us | 0.25% | 769.131G | 461.164 GB/s | 25.73% |    892x | 587.401 us |    0.00e+00 |    PASS |
|     Smooth |          uFP64_ZStream | 452984832 |    600x | 762.252 us | 2.66% | 747.291 us | 2.72% | 606.169G | 363.454 GB/s | 20.28% |    655x | 791.682 us |    0.00e+00 |    PASS |
| MixedScale |          uFP64_ZStream | 452984832 |    646x | 765.111 us | 2.70% | 749.993 us | 2.74% | 603.985G | 362.144 GB/s | 20.21% |    658x | 792.767 us |    0.00e+00 |    PASS |
|     Smooth | uFP64_ZStream_DualPipe | 452984832 |    312x | 481.332 us | 0.58% | 466.249 us | 0.50% | 971.552G | 582.534 GB/s | 32.51% |   1066x | 501.571 us |    0.00e+00 |    PASS |
| MixedScale | uFP64_ZStream_DualPipe | 452984832 |    904x | 491.046 us | 1.69% | 476.003 us | 1.70% | 951.643G | 570.597 GB/s | 31.84% |   1029x | 506.300 us |    0.00e+00 |    PASS |
|     Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    690x | 807.289 us | 3.12% | 792.124 us | 3.17% | 571.861G | 342.883 GB/s | 19.13% |    690x | 835.722 us |    3.89e-16 |    PASS |
| MixedScale |   CCCL_fp64emu_unp_mid | 452984832 |    646x | 805.405 us | 3.19% | 790.339 us | 3.24% | 573.153G | 343.657 GB/s | 19.18% |    646x | 835.131 us |    6.29e-16 |    PASS |
|     Smooth |      BFP64_ZStream_58b | 452984832 |    394x | 270.975 us | 0.90% | 256.028 us | 0.85% |   1.769T |   1.061 TB/s | 59.19% |   2240x | 260.637 us |    1.67e-15 |    PASS |
| MixedScale |      BFP64_ZStream_58b | 452984832 |    444x | 610.786 us | 5.19% | 595.728 us | 5.30% | 760.389G | 455.923 GB/s | 25.44% |   2457x | 587.236 us |    1.67e-15 |    PASS |
|     Smooth |         BFP64_DualPipe | 452984832 |    316x | 281.488 us | 0.94% | 266.244 us | 0.68% |   1.701T |   1.020 TB/s | 56.92% |   2251x | 249.641 us |    1.67e-15 |    PASS |
| MixedScale |         BFP64_DualPipe | 452984832 |    454x | 791.654 us | 5.19% | 776.714 us | 5.30% | 583.207G | 349.686 GB/s | 19.51% |    770x | 766.404 us |    1.67e-15 |    PASS |
|     Smooth |        TC_FP64_ZStream | 452984832 |    378x | 280.800 us | 0.56% | 265.810 us | 0.43% |   1.704T |   1.022 TB/s | 57.02% |   1959x | 288.043 us |    9.09e-16 |    PASS |

## bench_nbody

### [0] NVIDIA GeForce RTX 5090

|     Input      |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Verdict |
|----------------|----------------------|--------------|---------|-----------|-------|-----------|-------|----------|---------|-----------|----------------|---------|
|        Uniform |    Native_FP64_Tiled |    268435456 |    514x |  6.952 ms | 0.02% |  6.937 ms | 0.01% |  38.698G |    514x |  6.933 ms |       9.51e+01 |    PASS |
| Outliers_10pct |    Native_FP64_Tiled |    268435456 |    420x |  6.951 ms | 0.02% |  6.936 ms | 0.01% |  38.700G |    420x |  6.933 ms |       9.52e+01 |    PASS |
|        Uniform |    Native_FP64_Cubic |    268435456 |    376x |  5.468 ms | 0.03% |  5.451 ms | 0.02% |  49.243G |    376x |  5.448 ms |       7.14e+00 |    PASS |
| Outliers_10pct |    Native_FP64_Cubic |    268435456 |    320x |  5.468 ms | 0.03% |  5.452 ms | 0.02% |  49.240G |    320x |  5.449 ms |       1.03e+01 |    PASS |
|        Uniform |         uFP64_SplitK |    268435456 |    354x |  4.676 ms | 0.54% |  4.660 ms | 0.55% |  57.602G |    354x |  4.694 ms |       7.14e+00 |    PASS |
| Outliers_10pct |         uFP64_SplitK |    268435456 |    326x |  4.707 ms | 0.25% |  4.690 ms | 0.07% |  57.232G |    326x |  4.700 ms |       1.03e+01 |    PASS |
|        Uniform |   DF64_Opt_48b_Tiled |    268435456 |     22x |  1.670 ms | 0.13% |  1.655 ms | 0.08% | 162.190G |    317x |  1.651 ms |       1.97e+05 |    FAIL |
| Outliers_10pct |   DF64_Opt_48b_Tiled |    268435456 |    360x |  1.669 ms | 0.09% |  1.654 ms | 0.06% | 162.275G |    360x |  1.651 ms |       2.38e+05 |    FAIL |
|        Uniform |     CCCL_fp32mp2_mid |    268435456 |    276x |  2.244 ms | 0.18% |  2.229 ms | 0.16% | 120.451G |    276x |  2.225 ms |       2.13e+03 |    FAIL |
| Outliers_10pct |     CCCL_fp32mp2_mid |    268435456 |    418x |  2.242 ms | 0.06% |  2.228 ms | 0.03% | 120.491G |    418x |  2.225 ms |       2.01e+03 |    FAIL |
|        Uniform | CCCL_fp64emu_unp_mid |    268435456 |    516x | 15.853 ms | 0.01% | 15.838 ms | 0.01% |  16.949G |    516x | 15.835 ms |       1.59e+01 |    PASS |
| Outliers_10pct | CCCL_fp64emu_unp_mid |    268435456 |    546x | 15.772 ms | 0.03% | 15.757 ms | 0.02% |  17.036G |    546x | 15.754 ms |       1.90e+01 |    PASS |
|        Uniform |      BFP64_Cubic_58b |    268435456 |    328x |  1.122 ms | 0.46% |  1.106 ms | 0.45% | 242.782G |    470x |  1.114 ms |       8.94e+00 |    PASS |
| Outliers_10pct |      BFP64_Cubic_58b |    268435456 |    508x |  2.340 ms | 2.23% |  2.324 ms | 2.24% | 115.527G |    508x |  2.323 ms |       8.78e+00 |    PASS |
|        Uniform |       BFP64_DualPipe |    268435456 |    328x |  1.180 ms | 0.31% |  1.163 ms | 0.32% | 230.798G |    447x |  1.164 ms |       8.87e+00 |    PASS |
| Outliers_10pct |       BFP64_DualPipe |    268435456 |    528x |  2.299 ms | 1.49% |  2.283 ms | 1.50% | 117.601G |    528x |  2.284 ms |       8.92e+00 |    PASS |

## bench_fir64

### [0] NVIDIA GeForce RTX 5090

|   Input    |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Rel Err | Verdict |
|------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|-------------|---------|
|     Smooth |          Native_FP64 | 1073741824 |    374x |   1.318 ms | 0.10% |   1.303 ms | 0.05% | 824.169G | 206.043 GB/s | 11.50% |    403x |   1.301 ms |    0.00e+00 |    PASS |
| MixedScale |          Native_FP64 | 1073741824 |    336x |   1.318 ms | 0.09% |   1.303 ms | 0.04% | 824.280G | 206.070 GB/s | 11.50% |    403x |   1.301 ms |    0.00e+00 |    PASS |
|     Smooth |                uFP64 | 1073741824 |    526x |   1.420 ms | 2.45% |   1.404 ms | 2.48% | 764.597G | 191.150 GB/s | 10.67% |    526x |   1.445 ms |    0.00e+00 |    PASS |
| MixedScale |                uFP64 | 1073741824 |    488x |   1.421 ms | 2.51% |   1.405 ms | 2.54% | 763.998G | 191.000 GB/s | 10.66% |    488x |   1.446 ms |    0.00e+00 |    PASS |
|     Smooth |       uFP64_DualPipe | 1073741824 |    608x | 864.104 us | 4.35% | 848.887 us | 4.42% |   1.265T | 316.221 GB/s | 17.65% |    608x | 900.544 us |    0.00e+00 |    PASS |
| MixedScale |       uFP64_DualPipe | 1073741824 |    618x | 865.313 us | 4.39% | 849.837 us | 4.43% |   1.263T | 315.867 GB/s | 17.63% |    618x | 901.418 us |    0.00e+00 |    PASS |
|     Smooth |     TF72_Kouya26_72b | 1073741824 |    408x |  17.284 ms | 0.01% |  17.269 ms | 0.01% |  62.179G |  15.545 GB/s |  0.87% |    408x |  17.269 ms |    8.88e-16 |    PASS |
| MixedScale |     TF72_Kouya26_72b | 1073741824 |    454x |  17.285 ms | 0.01% |  17.270 ms | 0.01% |  62.172G |  15.543 GB/s |  0.87% |    454x |  17.268 ms |    1.71e-15 |    PASS |
|     Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    456x |   1.622 ms | 2.22% |   1.606 ms | 2.24% | 668.464G | 167.116 GB/s |  9.33% |    456x |   1.646 ms |    8.88e-16 |    PASS |
| MixedScale | CCCL_fp64emu_unp_mid | 1073741824 |    414x |   1.623 ms | 2.25% |   1.608 ms | 2.27% | 667.818G | 166.955 GB/s |  9.32% |    414x |   1.649 ms |    1.71e-15 |    PASS |
|     Smooth |            BFP64_58b | 1073741824 |   1150x | 298.164 us | 2.04% | 283.128 us | 2.13% |   3.792T | 948.107 GB/s | 52.90% |   1778x | 311.592 us |    1.11e-15 |    PASS |
| MixedScale |            BFP64_58b | 1073741824 |    562x | 557.635 us | 1.83% | 542.701 us | 1.88% |   1.979T | 494.630 GB/s | 27.60% |    960x | 559.132 us |    1.11e-15 |    PASS |
|     Smooth |       TC_FP64_MMA_S8 | 1073741824 |    378x | 222.051 us | 2.81% | 206.538 us | 0.61% |   5.199T |   1.300 TB/s | 72.52% |   2436x | 251.144 us |    8.88e-16 |    PASS |
|     Smooth |        Ozaki2_CRT_S8 | 1073741824 |    324x | 233.530 us | 0.58% | 218.554 us | 0.48% |   4.913T |   1.228 TB/s | 68.54% |   2302x | 269.854 us |    8.88e-16 |    PASS |
|     Smooth |      DualPipe_TC_Nat | 1073741824 |   1038x | 234.528 us | 3.57% | 219.357 us | 3.31% |   4.895T |   1.224 TB/s | 68.28% |   2261x | 254.171 us |    8.88e-16 |    PASS |
