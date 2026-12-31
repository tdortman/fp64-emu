# Devices

## [0] `NVIDIA RTX PRO 6000 Blackwell Server Edition`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 188
* SM Default Clock Rate: 2430 MHz
* Global Memory: 96751 MiB Free / 97311 MiB Total
* Global Memory Bus Peak: 1597 GB/sec (512-bit DDR @12481MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 131072 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.557434ms GPU, 1.572055ms CPU, 0.47s total GPU, 0.50s total wall, 300x 
Pass: Batch: 1.554985ms GPU, 0.52s total GPU, 0.52s total wall, 337x
Run:  [2/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.469171ms GPU, 0.483790ms CPU, 0.23s total GPU, 0.28s total wall, 494x 
Pass: Batch: 0.466529ms GPU, 0.52s total GPU, 0.52s total wall, 1114x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268288ms GPU, 0.283373ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.265051ms GPU, 0.52s total GPU, 0.52s total wall, 1949x
Run:  [4/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.040384ms GPU, 1.055737ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.041282ms GPU, 0.52s total GPU, 0.52s total wall, 504x
Run:  [5/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.530445ms GPU, 0.545041ms CPU, 0.16s total GPU, 0.19s total wall, 302x 
Pass: Batch: 0.525607ms GPU, 0.52s total GPU, 0.52s total wall, 985x
Run:  [6/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.412417ms GPU, 0.427012ms CPU, 0.17s total GPU, 0.21s total wall, 414x 
Pass: Batch: 0.408107ms GPU, 0.51s total GPU, 0.51s total wall, 1260x
Run:  [7/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.946254ms GPU, 0.960632ms CPU, 0.14s total GPU, 0.16s total wall, 150x 
Pass: Batch: 0.942112ms GPU, 0.52s total GPU, 0.52s total wall, 553x
Run:  [8/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.947045ms GPU, 0.961629ms CPU, 0.48s total GPU, 0.53s total wall, 508x 
Pass: Batch: 0.943269ms GPU, 0.52s total GPU, 0.52s total wall, 551x
Run:  [9/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.405934ms GPU, 2.420474ms CPU, 1.02s total GPU, 1.07s total wall, 426x 
Pass: Batch: 2.404073ms GPU, 1.02s total GPU, 1.02s total wall, 426x
Run:  [10/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.536425ms GPU, 2.551027ms CPU, 1.14s total GPU, 1.19s total wall, 450x 
Pass: Batch: 2.535201ms GPU, 1.14s total GPU, 1.14s total wall, 450x
Run:  [11/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.488008ms GPU, 0.502484ms CPU, 0.15s total GPU, 0.18s total wall, 302x 
Pass: Batch: 0.484211ms GPU, 0.52s total GPU, 0.52s total wall, 1071x
Run:  [12/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.047104ms GPU, 0.062001ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.044237ms GPU, 1.41s total GPU, 1.41s total wall, 31956x
Run:  [13/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.255424ms GPU, 1.270092ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.252632ms GPU, 0.52s total GPU, 0.52s total wall, 417x
Run:  [14/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.142617ms GPU, 2.157098ms CPU, 0.85s total GPU, 0.89s total wall, 398x 
Pass: Batch: 2.138140ms GPU, 0.85s total GPU, 0.85s total wall, 398x
Run:  [15/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.005568ms GPU, 1.020681ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.001499ms GPU, 0.52s total GPU, 0.52s total wall, 522x
Run:  [16/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.437895ms GPU, 1.452354ms CPU, 0.34s total GPU, 0.36s total wall, 234x 
Pass: Batch: 1.435132ms GPU, 0.52s total GPU, 0.52s total wall, 365x
Run:  [17/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.552384ms GPU, 1.567068ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.554596ms GPU, 0.53s total GPU, 0.53s total wall, 338x
Run:  [18/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.181303ms GPU, 0.195721ms CPU, 0.10s total GPU, 0.15s total wall, 530x 
Pass: Batch: 0.177395ms GPU, 0.51s total GPU, 0.51s total wall, 2864x
Run:  [19/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.198701ms GPU, 0.213186ms CPU, 0.06s total GPU, 0.09s total wall, 306x 
Pass: Batch: 0.195753ms GPU, 0.51s total GPU, 0.51s total wall, 2601x
Run:  [20/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.165951ms GPU, 1.180468ms CPU, 0.30s total GPU, 0.33s total wall, 258x 
Pass: Batch: 1.169191ms GPU, 0.52s total GPU, 0.52s total wall, 449x
Run:  [21/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.578543ms GPU, 0.592995ms CPU, 0.19s total GPU, 0.23s total wall, 334x 
Pass: Batch: 0.573931ms GPU, 0.52s total GPU, 0.52s total wall, 906x
Run:  [22/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.305203ms GPU, 0.319696ms CPU, 0.09s total GPU, 0.12s total wall, 302x 
Pass: Batch: 0.299872ms GPU, 0.51s total GPU, 0.51s total wall, 1704x
Run:  [23/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.403830ms GPU, 0.418258ms CPU, 0.09s total GPU, 0.11s total wall, 218x 
Pass: Batch: 0.400547ms GPU, 0.52s total GPU, 0.52s total wall, 1294x
Run:  [24/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.399993ms GPU, 0.414381ms CPU, 0.13s total GPU, 0.16s total wall, 314x 
Pass: Batch: 0.397433ms GPU, 0.52s total GPU, 0.52s total wall, 1305x
Run:  [25/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.856921ms GPU, 0.871390ms CPU, 0.27s total GPU, 0.30s total wall, 310x 
Pass: Batch: 0.853932ms GPU, 0.52s total GPU, 0.52s total wall, 610x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.854963ms GPU, 0.869513ms CPU, 0.32s total GPU, 0.36s total wall, 380x 
Pass: Batch: 0.850917ms GPU, 0.52s total GPU, 0.52s total wall, 610x
Run:  [27/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 2.133709ms GPU, 2.148167ms CPU, 0.64s total GPU, 0.68s total wall, 302x 
Pass: Batch: 2.130683ms GPU, 0.64s total GPU, 0.64s total wall, 302x
Run:  [28/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.277986ms GPU, 2.292458ms CPU, 0.96s total GPU, 1.01s total wall, 422x 
Pass: Batch: 2.276316ms GPU, 0.96s total GPU, 0.96s total wall, 422x
Run:  [29/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.430060ms GPU, 0.444535ms CPU, 0.21s total GPU, 0.26s total wall, 494x 
Pass: Batch: 0.425594ms GPU, 0.52s total GPU, 0.52s total wall, 1212x
Run:  [30/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.356352ms GPU, 0.371001ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.352541ms GPU, 0.52s total GPU, 0.52s total wall, 1461x
Run:  [31/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.440299ms GPU, 0.454915ms CPU, 0.01s total GPU, 0.02s total wall, 28x 
Pass: Batch: 0.437199ms GPU, 0.52s total GPU, 0.52s total wall, 1184x
Run:  [32/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.866304ms GPU, 0.881004ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.863281ms GPU, 0.52s total GPU, 0.52s total wall, 604x
Run:  [33/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.066432ms GPU, 2.081245ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 2.063167ms GPU, 0.52s total GPU, 0.52s total wall, 254x
Run:  [34/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.516826ms GPU, 0.531270ms CPU, 0.18s total GPU, 0.22s total wall, 350x 
Pass: Batch: 0.513821ms GPU, 0.52s total GPU, 0.52s total wall, 1009x
Run:  [35/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.987183ms GPU, 1.001628ms CPU, 0.13s total GPU, 0.14s total wall, 130x 
Pass: Batch: 0.983744ms GPU, 0.52s total GPU, 0.52s total wall, 531x
Run:  [36/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.556703ms GPU, 1.571107ms CPU, 0.78s total GPU, 0.83s total wall, 500x 
Pass: Batch: 1.555446ms GPU, 0.78s total GPU, 0.78s total wall, 500x
Run:  [37/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.406559ms GPU, 0.421000ms CPU, 0.15s total GPU, 0.19s total wall, 372x 
Pass: Batch: 0.403863ms GPU, 0.52s total GPU, 0.52s total wall, 1281x
Run:  [38/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.379014ms GPU, 0.393417ms CPU, 0.13s total GPU, 0.17s total wall, 356x 
Pass: Batch: 0.376494ms GPU, 0.52s total GPU, 0.52s total wall, 1370x
Run:  [39/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.236215ms GPU, 0.250632ms CPU, 0.08s total GPU, 0.12s total wall, 358x 
Pass: Batch: 0.231838ms GPU, 0.51s total GPU, 0.51s total wall, 2201x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.360617ms GPU, 0.375120ms CPU, 0.11s total GPU, 0.15s total wall, 314x 
Pass: Batch: 0.357247ms GPU, 0.51s total GPU, 0.51s total wall, 1440x
Run:  [41/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.321658ms GPU, 0.336112ms CPU, 0.11s total GPU, 0.14s total wall, 334x 
Pass: Batch: 0.317475ms GPU, 0.51s total GPU, 0.51s total wall, 1620x
Run:  [42/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.679989ms GPU, 1.694414ms CPU, 0.54s total GPU, 0.57s total wall, 320x 
Pass: Batch: 1.674179ms GPU, 0.54s total GPU, 0.54s total wall, 320x
Run:  [43/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.931570ms GPU, 0.946031ms CPU, 0.29s total GPU, 0.33s total wall, 314x 
Pass: Batch: 0.927137ms GPU, 0.52s total GPU, 0.52s total wall, 560x
Run:  [44/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.796038ms GPU, 0.810489ms CPU, 0.27s total GPU, 0.30s total wall, 334x 
Pass: Batch: 0.790917ms GPU, 0.52s total GPU, 0.52s total wall, 655x
Run:  [45/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.335562ms GPU, 1.350059ms CPU, 0.44s total GPU, 0.47s total wall, 326x 
Pass: Batch: 1.332556ms GPU, 0.52s total GPU, 0.52s total wall, 392x
Run:  [46/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.355697ms GPU, 1.370124ms CPU, 0.66s total GPU, 0.72s total wall, 490x 
Pass: Batch: 1.351364ms GPU, 0.66s total GPU, 0.66s total wall, 490x
Run:  [47/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.968360ms GPU, 3.982839ms CPU, 1.49s total GPU, 1.53s total wall, 376x 
Pass: Batch: 3.967216ms GPU, 1.49s total GPU, 1.49s total wall, 376x
Run:  [48/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.791106ms GPU, 0.805635ms CPU, 0.24s total GPU, 0.27s total wall, 302x 
Pass: Batch: 0.787496ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [49/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.276480ms GPU, 0.291198ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.273620ms GPU, 0.52s total GPU, 0.52s total wall, 1883x
Run:  [50/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.553056ms GPU, 0.567534ms CPU, 0.06s total GPU, 0.07s total wall, 102x 
Pass: Batch: 0.550889ms GPU, 0.52s total GPU, 0.52s total wall, 945x
Run:  [51/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.167936ms GPU, 0.182780ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.165598ms GPU, 0.51s total GPU, 0.51s total wall, 3102x
Run:  [52/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.167936ms GPU, 0.182780ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.165645ms GPU, 0.51s total GPU, 0.51s total wall, 3096x
Run:  [53/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.088064ms GPU, 0.102729ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.084444ms GPU, 1.49s total GPU, 1.49s total wall, 17640x
Run:  [54/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.473094ms GPU, 0.487620ms CPU, 0.16s total GPU, 0.20s total wall, 342x 
Pass: Batch: 0.471251ms GPU, 0.52s total GPU, 0.52s total wall, 1107x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.607446ms GPU, 2.621888ms CPU, 0.86s total GPU, 0.89s total wall, 330x 
Pass: Batch: 2.604538ms GPU, 0.86s total GPU, 0.86s total wall, 330x
Run:  [56/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.624498ms GPU, 4.639006ms CPU, 1.96s total GPU, 2.00s total wall, 424x 
Pass: Batch: 4.619764ms GPU, 1.96s total GPU, 1.96s total wall, 424x
Run:  [57/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.454332ms GPU, 1.468797ms CPU, 0.30s total GPU, 0.32s total wall, 208x 
Pass: Batch: 1.451465ms GPU, 0.52s total GPU, 0.52s total wall, 361x
Run:  [58/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.496167ms GPU, 3.510826ms CPU, 1.38s total GPU, 1.42s total wall, 394x 
Pass: Batch: 3.492851ms GPU, 1.38s total GPU, 1.38s total wall, 394x
Run:  [59/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.496428ms GPU, 3.510913ms CPU, 1.36s total GPU, 1.40s total wall, 390x 
Pass: Batch: 3.491541ms GPU, 1.36s total GPU, 1.36s total wall, 390x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.903709ms GPU, 2.918191ms CPU, 1.82s total GPU, 1.88s total wall, 626x 
Pass: Batch: 2.904681ms GPU, 1.82s total GPU, 1.82s total wall, 626x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.917760ms GPU, 2.932224ms CPU, 0.96s total GPU, 1.00s total wall, 330x 
Pass: Batch: 2.915582ms GPU, 0.96s total GPU, 0.96s total wall, 330x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.882577ms GPU, 1.897076ms CPU, 0.81s total GPU, 0.85s total wall, 430x 
Pass: Batch: 1.880336ms GPU, 0.81s total GPU, 0.81s total wall, 430x
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.106524ms GPU, 0.121009ms CPU, 0.01s total GPU, 0.03s total wall, 126x 
Pass: Batch: 0.100733ms GPU, 1.44s total GPU, 1.44s total wall, 14313x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.106496ms GPU, 0.121151ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.100073ms GPU, 1.43s total GPU, 1.43s total wall, 14334x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.229376ms GPU, 0.244314ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.225222ms GPU, 0.51s total GPU, 0.51s total wall, 2276x
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.221343ms GPU, 0.235863ms CPU, 0.07s total GPU, 0.10s total wall, 308x 
Pass: Batch: 0.218249ms GPU, 0.51s total GPU, 0.51s total wall, 2345x
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.414496ms GPU, 0.428933ms CPU, 0.14s total GPU, 0.17s total wall, 332x 
Pass: Batch: 0.411341ms GPU, 0.52s total GPU, 0.52s total wall, 1260x
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.305146ms GPU, 0.319552ms CPU, 0.08s total GPU, 0.11s total wall, 260x 
Pass: Batch: 0.301487ms GPU, 0.51s total GPU, 0.51s total wall, 1705x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.286878ms GPU, 0.301209ms CPU, 0.01s total GPU, 0.01s total wall, 26x 
Pass: Batch: 0.282333ms GPU, 0.51s total GPU, 0.51s total wall, 1813x
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.217181ms GPU, 0.232025ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.211992ms GPU, 0.51s total GPU, 0.51s total wall, 2392x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.550883ms GPU, 0.565382ms CPU, 0.19s total GPU, 0.22s total wall, 338x 
Pass: Batch: 0.546242ms GPU, 0.52s total GPU, 0.52s total wall, 947x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.405854ms GPU, 0.420315ms CPU, 0.05s total GPU, 0.07s total wall, 128x 
Pass: Batch: 0.402390ms GPU, 0.52s total GPU, 0.52s total wall, 1284x
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.301056ms GPU, 0.315897ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.296901ms GPU, 0.51s total GPU, 0.51s total wall, 1728x
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.547303ms GPU, 0.561741ms CPU, 0.11s total GPU, 0.13s total wall, 204x 
Pass: Batch: 0.543298ms GPU, 0.52s total GPU, 0.52s total wall, 956x
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.405650ms GPU, 0.420169ms CPU, 0.02s total GPU, 0.02s total wall, 42x 
Pass: Batch: 0.402297ms GPU, 0.52s total GPU, 0.52s total wall, 1287x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.299721ms GPU, 0.314154ms CPU, 0.09s total GPU, 0.12s total wall, 302x 
Pass: Batch: 0.296724ms GPU, 0.51s total GPU, 0.51s total wall, 1728x
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.221419ms GPU, 1.235836ms CPU, 0.37s total GPU, 0.41s total wall, 306x 
Pass: Batch: 1.219577ms GPU, 0.52s total GPU, 0.52s total wall, 429x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.876544ms GPU, 0.891563ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.873669ms GPU, 0.52s total GPU, 0.52s total wall, 598x
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000868ms GPU, 0.013959ms CPU, 0.00s total GPU, 0.05s total wall, 458x 
Pass: Batch: 0.000023ms GPU, 1.48s total GPU, 1.48s total wall, 64030106x
Skip: N/A
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.611717ms GPU, 1.626182ms CPU, 0.58s total GPU, 0.62s total wall, 360x 
Pass: Batch: 1.610394ms GPU, 0.58s total GPU, 0.58s total wall, 360x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.301526ms GPU, 0.315979ms CPU, 0.11s total GPU, 0.15s total wall, 364x 
Pass: Batch: 0.297651ms GPU, 0.51s total GPU, 0.51s total wall, 1720x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.298432ms GPU, 1.313659ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.295588ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.163723ms GPU, 1.178281ms CPU, 0.19s total GPU, 0.20s total wall, 160x 
Pass: Batch: 1.160919ms GPU, 0.52s total GPU, 0.52s total wall, 451x
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.417022ms GPU, 2.431521ms CPU, 0.75s total GPU, 0.78s total wall, 310x 
Pass: Batch: 2.414711ms GPU, 0.75s total GPU, 0.75s total wall, 310x
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.155072ms GPU, 1.169761ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.151747ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.069056ms GPU, 1.083970ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.065372ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.077441ms GPU, 2.092109ms CPU, 0.62s total GPU, 0.65s total wall, 300x 
Pass: Batch: 2.074795ms GPU, 0.62s total GPU, 0.62s total wall, 300x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.663867ms GPU, 5.678372ms CPU, 2.01s total GPU, 2.04s total wall, 354x 
Pass: Batch: 5.662888ms GPU, 2.00s total GPU, 2.00s total wall, 354x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.056522ms GPU, 6.071030ms CPU, 1.91s total GPU, 1.95s total wall, 316x 
Pass: Batch: 6.054649ms GPU, 1.91s total GPU, 1.91s total wall, 316x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.056871ms GPU, 6.072933ms CPU, 2.25s total GPU, 2.29s total wall, 372x 
Pass: Batch: 6.053384ms GPU, 2.25s total GPU, 2.25s total wall, 372x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.929058ms GPU, 9.945100ms CPU, 3.22s total GPU, 3.25s total wall, 324x 
Pass: Batch: 9.926178ms GPU, 3.22s total GPU, 3.22s total wall, 324x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.091364ms GPU, 3.107447ms CPU, 1.29s total GPU, 1.34s total wall, 418x 
Pass: Batch: 3.088262ms GPU, 1.29s total GPU, 1.29s total wall, 418x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.284375ms GPU, 3.300382ms CPU, 1.02s total GPU, 1.06s total wall, 312x 
Pass: Batch: 3.281526ms GPU, 1.02s total GPU, 1.02s total wall, 312x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.815735ms GPU, 3.831793ms CPU, 1.25s total GPU, 1.29s total wall, 328x 
Pass: Batch: 3.813442ms GPU, 1.25s total GPU, 1.25s total wall, 328x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.761853ms GPU, 3.777737ms CPU, 1.39s total GPU, 1.43s total wall, 370x 
Pass: Batch: 3.759082ms GPU, 1.39s total GPU, 1.39s total wall, 370x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.761888ms GPU, 3.778024ms CPU, 1.41s total GPU, 1.45s total wall, 374x 
Pass: Batch: 3.759361ms GPU, 1.41s total GPU, 1.41s total wall, 374x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.173061ms GPU, 5.189080ms CPU, 1.69s total GPU, 1.72s total wall, 326x 
Pass: Batch: 5.170553ms GPU, 1.69s total GPU, 1.69s total wall, 326x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.809560ms GPU, 4.825578ms CPU, 1.70s total GPU, 1.74s total wall, 354x 
Pass: Batch: 4.806679ms GPU, 1.70s total GPU, 1.70s total wall, 354x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.997313ms GPU, 7.013392ms CPU, 2.73s total GPU, 2.77s total wall, 390x 
Pass: Batch: 6.994083ms GPU, 2.73s total GPU, 2.73s total wall, 390x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.072119ms GPU, 16.088346ms CPU, 7.65s total GPU, 7.70s total wall, 476x 
Pass: Batch: 16.069342ms GPU, 7.65s total GPU, 7.65s total wall, 476x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.585289ms GPU, 2.601382ms CPU, 1.01s total GPU, 1.06s total wall, 392x 
Pass: Batch: 2.582693ms GPU, 1.01s total GPU, 1.01s total wall, 392x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.857899ms GPU, 2.873991ms CPU, 0.93s total GPU, 0.96s total wall, 324x 
Pass: Batch: 2.855190ms GPU, 0.93s total GPU, 0.93s total wall, 324x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.909964ms GPU, 1.926004ms CPU, 0.70s total GPU, 0.74s total wall, 368x 
Pass: Batch: 1.907044ms GPU, 0.70s total GPU, 0.70s total wall, 368x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.000746ms GPU, 4.016766ms CPU, 1.78s total GPU, 1.82s total wall, 444x 
Pass: Batch: 3.998220ms GPU, 1.78s total GPU, 1.78s total wall, 444x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.204746ms GPU, 7.220882ms CPU, 4.34s total GPU, 4.40s total wall, 602x 
Pass: Batch: 7.202159ms GPU, 4.34s total GPU, 4.34s total wall, 602x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.900221ms GPU, 11.916198ms CPU, 4.62s total GPU, 4.66s total wall, 388x 
Pass: Batch: 11.897433ms GPU, 4.62s total GPU, 4.62s total wall, 388x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 5.880525ms GPU, 5.896511ms CPU, 1.95s total GPU, 1.98s total wall, 332x 
Pass: Batch: 5.878007ms GPU, 1.95s total GPU, 1.95s total wall, 332x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.263322ms GPU, 6.280238ms CPU, 2.15s total GPU, 2.19s total wall, 344x 
Pass: Batch: 6.260581ms GPU, 2.15s total GPU, 2.15s total wall, 344x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.262897ms GPU, 6.278857ms CPU, 2.48s total GPU, 2.52s total wall, 396x 
Pass: Batch: 6.260167ms GPU, 2.48s total GPU, 2.48s total wall, 396x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 10.160525ms GPU, 10.176701ms CPU, 3.74s total GPU, 3.77s total wall, 368x 
Pass: Batch: 10.157777ms GPU, 3.74s total GPU, 3.74s total wall, 368x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 3.293013ms GPU, 3.308945ms CPU, 1.05s total GPU, 1.08s total wall, 320x 
Pass: Batch: 3.290323ms GPU, 1.05s total GPU, 1.05s total wall, 320x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.486388ms GPU, 3.502464ms CPU, 1.10s total GPU, 1.13s total wall, 316x 
Pass: Batch: 3.483570ms GPU, 1.10s total GPU, 1.10s total wall, 316x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 4.410362ms GPU, 4.426400ms CPU, 1.65s total GPU, 1.68s total wall, 374x 
Pass: Batch: 4.407657ms GPU, 1.65s total GPU, 1.65s total wall, 374x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 4.008102ms GPU, 4.024091ms CPU, 1.33s total GPU, 1.36s total wall, 332x 
Pass: Batch: 4.005373ms GPU, 1.33s total GPU, 1.33s total wall, 332x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 4.007201ms GPU, 4.023102ms CPU, 1.59s total GPU, 1.62s total wall, 396x 
Pass: Batch: 4.004862ms GPU, 1.59s total GPU, 1.59s total wall, 396x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 6.728335ms GPU, 6.744310ms CPU, 2.18s total GPU, 2.21s total wall, 324x 
Pass: Batch: 6.724254ms GPU, 2.18s total GPU, 2.18s total wall, 324x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.733118ms GPU, 5.749152ms CPU, 1.89s total GPU, 1.92s total wall, 330x 
Pass: Batch: 5.730776ms GPU, 1.89s total GPU, 1.89s total wall, 330x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 7.210941ms GPU, 7.227002ms CPU, 2.37s total GPU, 2.40s total wall, 328x 
Pass: Batch: 7.208001ms GPU, 2.36s total GPU, 2.36s total wall, 328x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 16.281258ms GPU, 16.297337ms CPU, 7.78s total GPU, 7.83s total wall, 478x 
Pass: Batch: 16.277605ms GPU, 7.78s total GPU, 7.78s total wall, 478x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.797041ms GPU, 2.813084ms CPU, 1.03s total GPU, 1.06s total wall, 368x 
Pass: Batch: 2.794226ms GPU, 1.03s total GPU, 1.03s total wall, 368x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 3.064226ms GPU, 3.080431ms CPU, 1.19s total GPU, 1.23s total wall, 388x 
Pass: Batch: 3.061636ms GPU, 1.19s total GPU, 1.19s total wall, 388x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.725154ms GPU, 7.741128ms CPU, 2.80s total GPU, 2.83s total wall, 362x 
Pass: Batch: 7.722646ms GPU, 2.80s total GPU, 2.80s total wall, 362x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 4.206191ms GPU, 4.222107ms CPU, 1.54s total GPU, 1.57s total wall, 366x 
Pass: Batch: 4.203685ms GPU, 1.54s total GPU, 1.54s total wall, 366x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.425111ms GPU, 7.441165ms CPU, 2.64s total GPU, 2.68s total wall, 356x 
Pass: Batch: 7.422300ms GPU, 2.64s total GPU, 2.64s total wall, 356x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 12.108937ms GPU, 12.124902ms CPU, 5.69s total GPU, 5.74s total wall, 470x 
Pass: Batch: 12.106569ms GPU, 5.69s total GPU, 5.69s total wall, 470x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.064620ms GPU, 4.080773ms CPU, 1.64s total GPU, 1.70s total wall, 404x 
Pass: Batch: 4.059901ms GPU, 1.64s total GPU, 1.64s total wall, 404x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.157924ms GPU, 4.174193ms CPU, 1.35s total GPU, 1.39s total wall, 324x 
Pass: Batch: 4.153372ms GPU, 1.35s total GPU, 1.35s total wall, 324x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.409471ms GPU, 4.425584ms CPU, 1.42s total GPU, 1.46s total wall, 322x 
Pass: Batch: 4.404987ms GPU, 1.42s total GPU, 1.42s total wall, 322x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.832838ms GPU, 6.849078ms CPU, 2.68s total GPU, 2.73s total wall, 392x 
Pass: Batch: 6.822544ms GPU, 2.67s total GPU, 2.67s total wall, 392x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.933997ms GPU, 1.950271ms CPU, 0.65s total GPU, 0.70s total wall, 338x 
Pass: Batch: 1.930473ms GPU, 0.65s total GPU, 0.65s total wall, 338x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.094339ms GPU, 2.110639ms CPU, 0.95s total GPU, 1.01s total wall, 452x 
Pass: Batch: 2.090827ms GPU, 0.95s total GPU, 0.95s total wall, 452x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.969977ms GPU, 3.986256ms CPU, 2.03s total GPU, 2.09s total wall, 512x 
Pass: Batch: 3.964872ms GPU, 2.03s total GPU, 2.03s total wall, 512x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.162114ms GPU, 5.178364ms CPU, 2.58s total GPU, 2.65s total wall, 500x 
Pass: Batch: 5.155334ms GPU, 2.58s total GPU, 2.58s total wall, 500x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.718590ms GPU, 4.734911ms CPU, 2.09s total GPU, 2.15s total wall, 442x 
Pass: Batch: 4.709955ms GPU, 2.08s total GPU, 2.08s total wall, 442x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.347150ms GPU, 11.363669ms CPU, 5.92s total GPU, 5.99s total wall, 522x 
Pass: Batch: 11.339193ms GPU, 5.92s total GPU, 5.92s total wall, 522x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.126117ms GPU, 8.142561ms CPU, 4.29s total GPU, 4.35s total wall, 528x 
Pass: Batch: 8.120378ms GPU, 4.29s total GPU, 4.29s total wall, 528x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.777427ms GPU, 9.793602ms CPU, 5.46s total GPU, 5.52s total wall, 558x 
Pass: Batch: 9.773254ms GPU, 5.45s total GPU, 5.45s total wall, 558x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.941796ms GPU, 11.958044ms CPU, 7.07s total GPU, 7.14s total wall, 592x 
Pass: Batch: 11.937287ms GPU, 7.07s total GPU, 7.07s total wall, 592x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.074505ms GPU, 3.090815ms CPU, 1.65s total GPU, 1.73s total wall, 538x 
Pass: Batch: 3.070327ms GPU, 1.65s total GPU, 1.65s total wall, 538x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.564905ms GPU, 3.581111ms CPU, 1.50s total GPU, 1.56s total wall, 422x 
Pass: Batch: 3.562086ms GPU, 1.50s total GPU, 1.50s total wall, 422x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 12.203215ms GPU, 12.219511ms CPU, 4.22s total GPU, 4.26s total wall, 346x 
Pass: Batch: 12.192957ms GPU, 4.22s total GPU, 4.22s total wall, 346x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.045901ms GPU, 5.062233ms CPU, 2.33s total GPU, 2.39s total wall, 462x 
Pass: Batch: 5.044390ms GPU, 2.33s total GPU, 2.33s total wall, 462x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.301049ms GPU, 7.317386ms CPU, 3.88s total GPU, 3.95s total wall, 532x 
Pass: Batch: 7.295904ms GPU, 3.88s total GPU, 3.88s total wall, 532x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.880734ms GPU, 11.897138ms CPU, 5.28s total GPU, 5.33s total wall, 444x 
Pass: Batch: 11.881733ms GPU, 5.28s total GPU, 5.28s total wall, 444x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.033308ms GPU, 5.049535ms CPU, 1.70s total GPU, 1.75s total wall, 338x 
Pass: Batch: 5.027692ms GPU, 1.70s total GPU, 1.70s total wall, 338x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.271126ms GPU, 5.287208ms CPU, 1.87s total GPU, 1.91s total wall, 354x 
Pass: Batch: 5.265107ms GPU, 1.86s total GPU, 1.86s total wall, 354x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.559529ms GPU, 5.575611ms CPU, 2.02s total GPU, 2.07s total wall, 364x 
Pass: Batch: 5.552119ms GPU, 2.02s total GPU, 2.02s total wall, 364x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.977764ms GPU, 9.993922ms CPU, 3.45s total GPU, 3.50s total wall, 346x 
Pass: Batch: 9.968684ms GPU, 3.45s total GPU, 3.45s total wall, 346x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.005124ms GPU, 2.021350ms CPU, 0.65s total GPU, 0.69s total wall, 324x 
Pass: Batch: 1.999900ms GPU, 0.65s total GPU, 0.65s total wall, 324x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.170362ms GPU, 3.184845ms CPU, 1.01s total GPU, 1.05s total wall, 318x 
Pass: Batch: 3.165058ms GPU, 1.01s total GPU, 1.01s total wall, 318x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.607608ms GPU, 8.622229ms CPU, 3.31s total GPU, 3.35s total wall, 384x 
Pass: Batch: 8.595173ms GPU, 3.30s total GPU, 3.30s total wall, 384x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.314860ms GPU, 8.331135ms CPU, 3.82s total GPU, 3.89s total wall, 460x 
Pass: Batch: 8.304201ms GPU, 3.82s total GPU, 3.82s total wall, 460x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.233087ms GPU, 8.249436ms CPU, 5.66s total GPU, 5.76s total wall, 688x 
Pass: Batch: 8.225061ms GPU, 5.66s total GPU, 5.66s total wall, 688x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 16.356457ms GPU, 16.372778ms CPU, 9.32s total GPU, 9.40s total wall, 570x 
Pass: Batch: 16.351858ms GPU, 9.32s total GPU, 9.32s total wall, 570x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.524140ms GPU, 9.540430ms CPU, 4.91s total GPU, 4.98s total wall, 516x 
Pass: Batch: 9.520683ms GPU, 4.91s total GPU, 4.91s total wall, 516x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 17.732156ms GPU, 17.748640ms CPU, 9.61s total GPU, 9.68s total wall, 542x 
Pass: Batch: 17.721914ms GPU, 9.61s total GPU, 9.61s total wall, 542x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 13.963709ms GPU, 13.980066ms CPU, 7.12s total GPU, 7.18s total wall, 510x 
Pass: Batch: 13.946810ms GPU, 7.11s total GPU, 7.11s total wall, 510x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.169147ms GPU, 3.185444ms CPU, 1.32s total GPU, 1.37s total wall, 416x 
Pass: Batch: 3.165014ms GPU, 1.32s total GPU, 1.32s total wall, 416x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.527411ms GPU, 3.543638ms CPU, 1.52s total GPU, 1.57s total wall, 430x 
Pass: Batch: 3.524644ms GPU, 1.52s total GPU, 1.52s total wall, 430x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.554380ms GPU, 12.570698ms CPU, 7.26s total GPU, 7.33s total wall, 578x 
Pass: Batch: 12.539486ms GPU, 7.25s total GPU, 7.25s total wall, 578x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.080658ms GPU, 10.096998ms CPU, 3.49s total GPU, 3.53s total wall, 346x 
Pass: Batch: 10.074920ms GPU, 3.49s total GPU, 3.49s total wall, 346x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.757849ms GPU, 11.774141ms CPU, 4.49s total GPU, 4.54s total wall, 382x 
Pass: Batch: 11.745572ms GPU, 4.49s total GPU, 4.49s total wall, 382x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 44.212306ms GPU, 44.229208ms CPU, 14.99s total GPU, 15.03s total wall, 339x 
Pass: Batch: 44.199171ms GPU, 14.98s total GPU, 14.98s total wall, 339x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.038316ms GPU, 4.054575ms CPU, 1.61s total GPU, 1.66s total wall, 398x 
Pass: Batch: 4.033050ms GPU, 1.61s total GPU, 1.61s total wall, 398x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.119515ms GPU, 4.135804ms CPU, 1.28s total GPU, 1.32s total wall, 310x 
Pass: Batch: 4.114306ms GPU, 1.28s total GPU, 1.28s total wall, 310x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.409058ms GPU, 4.425283ms CPU, 1.39s total GPU, 1.44s total wall, 316x 
Pass: Batch: 4.404120ms GPU, 1.39s total GPU, 1.39s total wall, 316x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.866321ms GPU, 6.882465ms CPU, 3.31s total GPU, 3.37s total wall, 482x 
Pass: Batch: 6.856674ms GPU, 3.30s total GPU, 3.30s total wall, 482x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.932757ms GPU, 1.949064ms CPU, 0.64s total GPU, 0.69s total wall, 332x 
Pass: Batch: 1.926594ms GPU, 0.64s total GPU, 0.64s total wall, 332x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.081411ms GPU, 2.097561ms CPU, 0.84s total GPU, 0.90s total wall, 404x 
Pass: Batch: 2.077311ms GPU, 0.84s total GPU, 0.84s total wall, 404x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.942992ms GPU, 3.959290ms CPU, 1.70s total GPU, 1.76s total wall, 432x 
Pass: Batch: 3.938093ms GPU, 1.70s total GPU, 1.70s total wall, 432x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.149696ms GPU, 5.166008ms CPU, 2.63s total GPU, 2.70s total wall, 510x 
Pass: Batch: 5.142640ms GPU, 2.62s total GPU, 2.62s total wall, 510x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.699280ms GPU, 4.715572ms CPU, 2.27s total GPU, 2.33s total wall, 482x 
Pass: Batch: 4.690627ms GPU, 2.26s total GPU, 2.26s total wall, 482x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.165711ms GPU, 11.182055ms CPU, 6.01s total GPU, 6.08s total wall, 538x 
Pass: Batch: 11.156830ms GPU, 6.00s total GPU, 6.00s total wall, 538x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.078784ms GPU, 8.095076ms CPU, 4.57s total GPU, 4.64s total wall, 566x 
Pass: Batch: 8.073082ms GPU, 4.57s total GPU, 4.57s total wall, 566x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.776026ms GPU, 9.792298ms CPU, 5.63s total GPU, 5.70s total wall, 576x 
Pass: Batch: 9.769811ms GPU, 5.63s total GPU, 5.63s total wall, 576x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.978867ms GPU, 11.995034ms CPU, 5.75s total GPU, 5.81s total wall, 480x 
Pass: Batch: 11.971614ms GPU, 5.75s total GPU, 5.75s total wall, 480x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.086392ms GPU, 3.102777ms CPU, 1.06s total GPU, 1.10s total wall, 342x 
Pass: Batch: 3.082513ms GPU, 1.05s total GPU, 1.05s total wall, 342x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.562945ms GPU, 3.579178ms CPU, 1.40s total GPU, 1.45s total wall, 392x 
Pass: Batch: 3.560704ms GPU, 1.40s total GPU, 1.40s total wall, 392x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 12.243090ms GPU, 12.259501ms CPU, 5.68s total GPU, 5.74s total wall, 464x 
Pass: Batch: 12.231263ms GPU, 5.68s total GPU, 5.68s total wall, 464x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.045882ms GPU, 5.062214ms CPU, 1.86s total GPU, 1.90s total wall, 368x 
Pass: Batch: 5.043050ms GPU, 1.86s total GPU, 1.86s total wall, 368x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.338985ms GPU, 7.353696ms CPU, 3.64s total GPU, 3.70s total wall, 496x 
Pass: Batch: 7.333135ms GPU, 3.64s total GPU, 3.64s total wall, 496x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.903793ms GPU, 11.918648ms CPU, 5.24s total GPU, 5.29s total wall, 440x 
Pass: Batch: 11.897658ms GPU, 5.23s total GPU, 5.24s total wall, 440x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.019842ms GPU, 5.034593ms CPU, 1.62s total GPU, 1.66s total wall, 322x 
Pass: Batch: 5.015199ms GPU, 1.61s total GPU, 1.61s total wall, 322x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.256938ms GPU, 5.272803ms CPU, 2.42s total GPU, 2.48s total wall, 460x 
Pass: Batch: 5.251174ms GPU, 2.42s total GPU, 2.42s total wall, 460x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.549723ms GPU, 5.565873ms CPU, 2.35s total GPU, 2.41s total wall, 424x 
Pass: Batch: 5.544354ms GPU, 2.35s total GPU, 2.35s total wall, 424x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.029247ms GPU, 10.045482ms CPU, 3.75s total GPU, 3.80s total wall, 374x 
Pass: Batch: 10.019142ms GPU, 3.75s total GPU, 3.75s total wall, 374x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.004497ms GPU, 2.020625ms CPU, 0.65s total GPU, 0.69s total wall, 322x 
Pass: Batch: 1.999767ms GPU, 0.64s total GPU, 0.64s total wall, 322x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.155097ms GPU, 3.171271ms CPU, 1.14s total GPU, 1.18s total wall, 360x 
Pass: Batch: 3.148800ms GPU, 1.13s total GPU, 1.13s total wall, 360x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.590224ms GPU, 8.606558ms CPU, 3.45s total GPU, 3.51s total wall, 402x 
Pass: Batch: 8.578007ms GPU, 3.45s total GPU, 3.45s total wall, 402x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.223942ms GPU, 8.240188ms CPU, 4.16s total GPU, 4.23s total wall, 506x 
Pass: Batch: 8.215967ms GPU, 4.16s total GPU, 4.16s total wall, 506x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.145451ms GPU, 8.161533ms CPU, 3.71s total GPU, 3.78s total wall, 456x 
Pass: Batch: 8.137950ms GPU, 3.71s total GPU, 3.71s total wall, 456x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.368018ms GPU, 16.384450ms CPU, 10.31s total GPU, 10.39s total wall, 630x 
Pass: Batch: 16.360480ms GPU, 10.31s total GPU, 10.31s total wall, 630x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.521057ms GPU, 9.537212ms CPU, 4.74s total GPU, 4.80s total wall, 498x 
Pass: Batch: 9.513931ms GPU, 4.74s total GPU, 4.74s total wall, 498x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 17.694385ms GPU, 17.710584ms CPU, 8.49s total GPU, 8.56s total wall, 480x 
Pass: Batch: 17.684898ms GPU, 8.49s total GPU, 8.49s total wall, 480x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.026706ms GPU, 14.043005ms CPU, 6.26s total GPU, 6.31s total wall, 446x 
Pass: Batch: 14.012407ms GPU, 6.25s total GPU, 6.25s total wall, 446x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.156832ms GPU, 3.173108ms CPU, 1.07s total GPU, 1.12s total wall, 340x 
Pass: Batch: 3.152652ms GPU, 1.07s total GPU, 1.07s total wall, 340x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.524383ms GPU, 3.540630ms CPU, 1.28s total GPU, 1.33s total wall, 364x 
Pass: Batch: 3.521620ms GPU, 1.28s total GPU, 1.28s total wall, 364x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.541157ms GPU, 12.557595ms CPU, 4.72s total GPU, 4.76s total wall, 376x 
Pass: Batch: 12.527254ms GPU, 4.71s total GPU, 4.71s total wall, 376x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.080140ms GPU, 10.096497ms CPU, 4.21s total GPU, 4.27s total wall, 418x 
Pass: Batch: 10.072968ms GPU, 4.21s total GPU, 4.21s total wall, 418x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.769883ms GPU, 11.786179ms CPU, 4.45s total GPU, 4.50s total wall, 378x 
Pass: Batch: 11.758624ms GPU, 4.44s total GPU, 4.44s total wall, 378x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 44.604955ms GPU, 44.621679ms CPU, 14.99s total GPU, 15.03s total wall, 336x 
Pass: Batch: 44.590855ms GPU, 14.98s total GPU, 14.98s total wall, 336x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.385266ms GPU, 1.401260ms CPU, 0.42s total GPU, 0.45s total wall, 300x 
Pass: Batch: 1.378711ms GPU, 0.52s total GPU, 0.52s total wall, 377x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.364510ms GPU, 1.380572ms CPU, 0.43s total GPU, 0.46s total wall, 316x 
Pass: Batch: 1.359399ms GPU, 0.52s total GPU, 0.52s total wall, 383x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.410133ms GPU, 1.426192ms CPU, 0.45s total GPU, 0.48s total wall, 316x 
Pass: Batch: 1.405221ms GPU, 0.52s total GPU, 0.52s total wall, 370x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.446616ms GPU, 1.462438ms CPU, 0.43s total GPU, 0.47s total wall, 300x 
Pass: Batch: 1.442496ms GPU, 0.52s total GPU, 0.52s total wall, 362x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.384617ms GPU, 1.400645ms CPU, 0.43s total GPU, 0.47s total wall, 314x 
Pass: Batch: 1.380444ms GPU, 0.52s total GPU, 0.52s total wall, 379x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.387025ms GPU, 1.401542ms CPU, 0.42s total GPU, 0.45s total wall, 302x 
Pass: Batch: 1.384529ms GPU, 0.52s total GPU, 0.52s total wall, 378x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.400910ms GPU, 1.415457ms CPU, 0.51s total GPU, 0.55s total wall, 366x 
Pass: Batch: 1.397562ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.073312ms GPU, 1.088062ms CPU, 0.04s total GPU, 0.04s total wall, 38x 
Pass: Batch: 1.070747ms GPU, 0.52s total GPU, 0.52s total wall, 488x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.067008ms GPU, 1.081923ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.063903ms GPU, 0.52s total GPU, 0.52s total wall, 491x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.738757ms GPU, 1.753294ms CPU, 0.53s total GPU, 0.56s total wall, 306x 
Pass: Batch: 1.735406ms GPU, 0.53s total GPU, 0.53s total wall, 306x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.847457ms GPU, 2.862037ms CPU, 0.85s total GPU, 0.89s total wall, 300x 
Pass: Batch: 2.844942ms GPU, 0.85s total GPU, 0.85s total wall, 300x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.209327ms GPU, 2.223921ms CPU, 0.99s total GPU, 1.04s total wall, 450x 
Pass: Batch: 2.206101ms GPU, 0.99s total GPU, 0.99s total wall, 450x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.124802ms GPU, 4.139354ms CPU, 1.66s total GPU, 1.70s total wall, 402x 
Pass: Batch: 4.120869ms GPU, 1.66s total GPU, 1.66s total wall, 402x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.911438ms GPU, 0.925881ms CPU, 0.02s total GPU, 0.03s total wall, 26x 
Pass: Batch: 0.907406ms GPU, 0.52s total GPU, 0.52s total wall, 576x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.905026ms GPU, 0.919586ms CPU, 0.51s total GPU, 0.56s total wall, 558x 
Pass: Batch: 0.900742ms GPU, 0.52s total GPU, 0.52s total wall, 579x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.808505ms GPU, 0.822996ms CPU, 0.30s total GPU, 0.34s total wall, 374x 
Pass: Batch: 0.804919ms GPU, 0.52s total GPU, 0.52s total wall, 647x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.827842ms GPU, 0.842401ms CPU, 0.09s total GPU, 0.10s total wall, 104x 
Pass: Batch: 0.823802ms GPU, 0.52s total GPU, 0.52s total wall, 633x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.421748ms GPU, 1.436293ms CPU, 0.44s total GPU, 0.47s total wall, 308x 
Pass: Batch: 1.418209ms GPU, 0.52s total GPU, 0.52s total wall, 368x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.659302ms GPU, 1.673953ms CPU, 0.52s total GPU, 0.55s total wall, 314x 
Pass: Batch: 1.655740ms GPU, 0.52s total GPU, 0.52s total wall, 316x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.537067ms GPU, 1.551538ms CPU, 0.69s total GPU, 0.73s total wall, 448x 
Pass: Batch: 1.534261ms GPU, 0.69s total GPU, 0.69s total wall, 448x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.539613ms GPU, 1.554032ms CPU, 0.54s total GPU, 0.57s total wall, 352x 
Pass: Batch: 1.536387ms GPU, 0.54s total GPU, 0.54s total wall, 352x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.580705ms GPU, 1.595181ms CPU, 0.73s total GPU, 0.77s total wall, 462x 
Pass: Batch: 1.577904ms GPU, 0.73s total GPU, 0.73s total wall, 462x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.510434ms GPU, 2.525044ms CPU, 1.04s total GPU, 1.08s total wall, 416x 
Pass: Batch: 2.506686ms GPU, 1.04s total GPU, 1.04s total wall, 416x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.481484ms GPU, 1.495988ms CPU, 0.71s total GPU, 0.76s total wall, 482x 
Pass: Batch: 1.477341ms GPU, 0.71s total GPU, 0.71s total wall, 482x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.488650ms GPU, 1.503061ms CPU, 0.45s total GPU, 0.48s total wall, 302x 
Pass: Batch: 1.484128ms GPU, 0.52s total GPU, 0.52s total wall, 352x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.540893ms GPU, 2.555408ms CPU, 1.09s total GPU, 1.13s total wall, 430x 
Pass: Batch: 2.538277ms GPU, 1.09s total GPU, 1.09s total wall, 430x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.271425ms GPU, 3.285869ms CPU, 0.99s total GPU, 1.02s total wall, 302x 
Pass: Batch: 3.268028ms GPU, 0.99s total GPU, 0.99s total wall, 302x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.221606ms GPU, 3.236085ms CPU, 1.24s total GPU, 1.28s total wall, 386x 
Pass: Batch: 3.218432ms GPU, 1.24s total GPU, 1.24s total wall, 386x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.687096ms GPU, 3.701519ms CPU, 1.16s total GPU, 1.19s total wall, 314x 
Pass: Batch: 3.683605ms GPU, 1.16s total GPU, 1.16s total wall, 314x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.654822ms GPU, 2.669368ms CPU, 1.07s total GPU, 1.10s total wall, 402x 
Pass: Batch: 2.652832ms GPU, 1.07s total GPU, 1.07s total wall, 402x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.280347ms GPU, 3.294840ms CPU, 1.23s total GPU, 1.26s total wall, 374x 
Pass: Batch: 3.279020ms GPU, 1.23s total GPU, 1.23s total wall, 374x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.552534ms GPU, 4.567026ms CPU, 2.48s total GPU, 2.53s total wall, 544x 
Pass: Batch: 4.554146ms GPU, 2.48s total GPU, 2.48s total wall, 544x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.954539ms GPU, 0.968995ms CPU, 0.30s total GPU, 0.32s total wall, 310x 
Pass: Batch: 0.951483ms GPU, 0.52s total GPU, 0.52s total wall, 547x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.893000ms GPU, 0.907657ms CPU, 0.03s total GPU, 0.03s total wall, 28x 
Pass: Batch: 0.889166ms GPU, 0.52s total GPU, 0.52s total wall, 586x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.297437ms GPU, 2.311866ms CPU, 0.96s total GPU, 1.00s total wall, 418x 
Pass: Batch: 2.294620ms GPU, 0.96s total GPU, 0.96s total wall, 418x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.234112ms GPU, 2.248682ms CPU, 1.10s total GPU, 1.15s total wall, 494x 
Pass: Batch: 2.228411ms GPU, 1.10s total GPU, 1.10s total wall, 494x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.578515ms GPU, 1.592976ms CPU, 0.64s total GPU, 0.68s total wall, 408x 
Pass: Batch: 1.576024ms GPU, 0.64s total GPU, 0.64s total wall, 408x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 8.246160ms GPU, 8.260654ms CPU, 3.30s total GPU, 3.34s total wall, 400x 
Pass: Batch: 8.244327ms GPU, 3.30s total GPU, 3.30s total wall, 400x
```

# Benchmark Results

## bench_add

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 1182793728 |    300x |   1.572 ms | 0.08% |   1.557 ms | 0.07% | 759.451G |    337x |   1.555 ms |        0 ULP |
|              DF64_48b | 1182793728 |    494x | 483.790 us | 0.32% | 469.171 us | 0.24% |   2.521T |   1114x | 466.529 us | rel 2.57e-14 |
|      CCCL_fp32mp2_mid | 1182793728 |     10x | 283.373 us | 0.38% | 268.288 us | 0.00% |   4.409T |   1949x | 265.051 us | rel 8.22e-15 |
|              TF72_72b | 1182793728 |     10x |   1.056 ms | 0.11% |   1.040 ms | 0.00% |   1.137T |    504x |   1.041 ms | rel 4.54e-15 |
|             uFP64_61b | 1182793728 |    302x | 545.041 us | 0.24% | 530.445 us | 0.21% |   2.230T |    985x | 525.607 us | rel 4.54e-15 |
|        uFP64_DualPipe | 1182793728 |    414x | 427.012 us | 0.31% | 412.417 us | 0.26% |   2.868T |   1260x | 408.107 us |       finite |
|           uFP64_Exact | 1182793728 |    150x | 960.632 us | 0.10% | 946.254 us | 0.09% |   1.250T |    553x | 942.112 us |        0 ULP |
|    uFP64_Exact_Native | 1182793728 |    508x | 961.629 us | 0.15% | 947.045 us | 0.13% |   1.249T |    551x | 943.269 us |        0 ULP |
|             SoftFloat | 1182793728 |    426x |   2.420 ms | 0.13% |   2.406 ms | 0.12% | 491.615G |    426x |   2.404 ms |        0 ULP |
|          Mesa_float64 | 1182793728 |    450x |   2.551 ms | 0.24% |   2.536 ms | 0.25% | 466.323G |    450x |   2.535 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  887095296 |    302x | 502.484 us | 0.21% | 488.008 us | 0.19% |   1.818T |   1071x | 484.211 us |       finite |
|             BFP64_58b | 1182793728 |     10x |  62.001 us | 1.90% |  47.104 us | 0.00% |  25.110T |  31956x |  44.237 us |       finite |
|      CCCL_fp64emu_mid | 1182793728 |     10x |   1.270 ms | 0.06% |   1.255 ms | 0.00% | 942.147G |    417x |   1.253 ms | rel 4.11e-15 |
|     CCCL_fp64emu_high | 1182793728 |    398x |   2.157 ms | 0.06% |   2.143 ms | 0.06% | 552.032G |    398x |   2.138 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 1182793728 |     10x |   1.021 ms | 0.16% |   1.006 ms | 0.00% |   1.176T |    522x |   1.001 ms | rel 4.54e-15 |
| CCCL_fp64emu_unp_high | 1182793728 |    234x |   1.452 ms | 0.07% |   1.438 ms | 0.04% | 822.587G |    365x |   1.435 ms | rel 4.54e-15 |

## bench_mul

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 1182793728 |     10x |   1.567 ms | 0.05% |   1.552 ms | 0.00% | 761.921G |    338x |   1.555 ms |        0 ULP |
|              DF64_48b | 1182793728 |    530x | 195.721 us | 0.61% | 181.303 us | 0.58% |   6.524T |   2864x | 177.395 us | rel 1.16e-13 |
|      CCCL_fp32mp2_mid | 1182793728 |    306x | 213.186 us | 0.32% | 198.701 us | 0.17% |   5.953T |   2601x | 195.753 us | rel 1.18e-13 |
|              TF72_72b | 1182793728 |    258x |   1.180 ms | 0.13% |   1.166 ms | 0.10% |   1.014T |    449x |   1.169 ms | rel 1.33e-15 |
|         TF64_Anchored | 1182793728 |    334x | 592.995 us | 0.24% | 578.543 us | 0.22% |   2.044T |    906x | 573.931 us | rel 1.33e-15 |
|         TF64_DualPipe |  776208384 |    302x | 319.696 us | 0.30% | 305.203 us | 0.22% |   2.543T |   1704x | 299.872 us |       finite |
|             uFP64_61b | 1182793728 |    218x | 418.258 us | 0.25% | 403.830 us | 0.20% |   2.929T |   1294x | 400.547 us | rel 2.22e-15 |
|        uFP64_DualPipe | 1182793728 |    314x | 414.381 us | 0.25% | 399.993 us | 0.24% |   2.957T |   1305x | 397.433 us |       finite |
|           uFP64_Exact | 1182793728 |    310x | 871.390 us | 0.14% | 856.921 us | 0.12% |   1.380T |    610x | 853.932 us |        0 ULP |
|    uFP64_Exact_Native | 1182793728 |    380x | 869.513 us | 0.20% | 854.963 us | 0.17% |   1.383T |    610x | 850.917 us |        0 ULP |
|             SoftFloat | 1182793728 |    302x |   2.148 ms | 0.07% |   2.134 ms | 0.05% | 554.337G |    302x |   2.131 ms |        0 ULP |
|          Mesa_float64 | 1182793728 |    422x |   2.292 ms | 0.16% |   2.278 ms | 0.16% | 519.228G |    422x |   2.276 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  887095296 |    494x | 444.535 us | 0.18% | 430.060 us | 0.13% |   2.063T |   1212x | 425.594 us |       finite |
|             BFP64_58b | 1182793728 |     10x | 371.001 us | 0.29% | 356.352 us | 0.00% |   3.319T |   1461x | 352.541 us |       finite |
|        BFP64_DualPipe | 1774190592 |     28x | 454.915 us | 0.12% | 440.299 us | 0.02% |   4.030T |   1184x | 437.199 us |       finite |
|      CCCL_fp64emu_mid | 1182793728 |     10x | 881.004 us | 0.10% | 866.304 us | 0.00% |   1.365T |    604x | 863.281 us | rel 3.09e-14 |
|     CCCL_fp64emu_high | 1182793728 |     10x |   2.081 ms | 0.05% |   2.066 ms | 0.00% | 572.385G |    254x |   2.063 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 1182793728 |    350x | 531.270 us | 0.23% | 516.826 us | 0.19% |   2.289T |   1009x | 513.821 us | rel 1.78e-15 |
| CCCL_fp64emu_unp_high | 1182793728 |    130x |   1.002 ms | 0.08% | 987.183 us | 0.03% |   1.198T |    531x | 983.744 us | rel 1.33e-15 |

## bench_fma

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|               Native_FP64 | 1182793728 |    500x |   1.571 ms | 0.16% |   1.557 ms | 0.15% | 759.807G |    500x |   1.555 ms |        0 ULP |
|          DF64_Kouya26_48b | 1182793728 |    372x | 421.000 us | 0.30% | 406.559 us | 0.27% |   2.909T |   1281x | 403.863 us | rel 6.59e-14 |
|              DF64_Opt_48b | 1182793728 |    356x | 393.417 us | 0.98% | 379.014 us | 0.99% |   3.121T |   1370x | 376.494 us | rel 8.89e-14 |
|             DF64_Lazy_48b | 1182793728 |    358x | 250.632 us | 0.46% | 236.215 us | 0.41% |   5.007T |   2201x | 231.838 us | rel 1.15e-04 |
|          CCCL_fp32mp2_mid | 1182793728 |    314x | 375.120 us | 1.22% | 360.617 us | 1.24% |   3.280T |   1440x | 357.247 us | rel 6.01e-14 |
|          CCCL_fp32mp2_low | 1182793728 |    334x | 336.112 us | 0.23% | 321.658 us | 0.15% |   3.677T |   1620x | 317.475 us | rel 4.06e-13 |
|          TF72_Kouya26_72b | 1182793728 |    320x |   1.694 ms | 0.14% |   1.680 ms | 0.11% | 704.049G |    320x |   1.674 ms | rel 8.68e-16 |
|                 uFP64_61b | 1182793728 |    314x | 946.031 us | 0.18% | 931.570 us | 0.14% |   1.270T |    560x | 927.137 us | rel 1.08e-15 |
|            uFP64_DualPipe | 1478492160 |    334x | 810.489 us | 0.21% | 796.038 us | 0.20% |   1.857T |    655x | 790.917 us |       finite |
|               uFP64_Exact | 1182793728 |    326x |   1.350 ms | 0.07% |   1.336 ms | 0.05% | 885.615G |    392x |   1.333 ms |        0 ULP |
|        uFP64_Exact_Native | 1182793728 |    490x |   1.370 ms | 0.13% |   1.356 ms | 0.12% | 872.461G |    490x |   1.351 ms |        0 ULP |
|                 SoftFloat | 1182793728 |    376x |   3.983 ms | 0.09% |   3.968 ms | 0.09% | 298.056G |    376x |   3.967 ms |        0 ULP |
|      uFP64_Exact_DualPipe | 1182793728 |    302x | 805.635 us | 0.15% | 791.106 us | 0.12% |   1.495T |    661x | 787.496 us |       finite |
|        BFP64_SplitAcc_58b | 1182793728 |     10x | 291.198 us | 0.29% | 276.480 us | 0.00% |   4.278T |   1883x | 273.620 us |       finite |
|            BFP64_DualPipe | 2661285888 |    102x | 567.534 us | 0.15% | 553.056 us | 0.08% |   4.812T |    945x | 550.889 us |       finite |
|            TC_FP64_MMA_S8 | 1182793728 |     10x | 182.780 us | 0.61% | 167.936 us | 0.00% |   7.043T |   3102x | 165.598 us |       finite |
|             Ozaki2_CRT_S8 | 4731174912 |     10x | 182.780 us | 0.59% | 167.936 us | 0.00% |  28.172T |   3096x | 165.645 us |       finite |
|           Ozaki2_DualPipe | 2430271488 |     10x | 102.729 us | 1.01% |  88.064 us | 0.00% |  27.597T |  17640x |  84.444 us |       finite |
|     TriPipe_TC_BFP_Native | 2956984320 |    342x | 487.620 us | 0.18% | 473.094 us | 0.06% |   6.250T |   1107x | 471.251 us |       finite |
|      CCCL_fp64emu_mid_mad | 1182793728 |    330x |   2.622 ms | 0.06% |   2.607 ms | 0.06% | 453.622G |    330x |   2.605 ms | rel 6.51e-16 |
|     CCCL_fp64emu_high_fma | 1182793728 |    424x |   4.639 ms | 0.03% |   4.624 ms | 0.03% | 255.767G |    424x |   4.620 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid_mad | 1182793728 |    208x |   1.469 ms | 0.07% |   1.454 ms | 0.05% | 813.290G |    361x |   1.451 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma | 1182793728 |    394x |   3.511 ms | 0.06% |   3.496 ms | 0.03% | 338.312G |    394x |   3.493 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma | 1182793728 |    390x |   3.511 ms | 0.04% |   3.496 ms | 0.04% | 338.286G |    390x |   3.492 ms | rel 8.68e-16 |

## bench_div_sqrt

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |          Native_FP64 | 295698432 |    626x |   2.918 ms | 0.16% |   2.904 ms | 0.16% | 101.835G |    626x |   2.905 ms |        0 ULP |
|  sqrt |          Native_FP64 | 295698432 |    330x |   2.932 ms | 0.04% |   2.918 ms | 0.04% | 101.344G |    330x |   2.916 ms |        0 ULP |
| rsqrt |          Native_FP64 | 295698432 |    430x |   1.897 ms | 0.05% |   1.883 ms | 0.05% | 157.071G |    430x |   1.880 ms |        0 ULP |
|   div |         DF64_Opt_48b | 295698432 |    126x | 121.009 us | 0.65% | 106.524 us | 0.24% |   2.776T |  14313x | 100.733 us | rel 1.19e-13 |
|   div |     CCCL_fp32mp2_mid | 295698432 |     10x | 121.151 us | 0.77% | 106.496 us | 0.00% |   2.777T |  14334x | 100.073 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 295698432 |     10x | 244.314 us | 0.37% | 229.376 us | 0.00% |   1.289T |   2276x | 225.222 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 295698432 |    308x | 235.863 us | 0.47% | 221.343 us | 0.26% |   1.336T |   2345x | 218.249 us | rel 3.70e-15 |
|   div |      uFP64_Cubic_60b | 295698432 |    332x | 428.933 us | 0.27% | 414.496 us | 0.24% | 713.393G |   1260x | 411.341 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 295698432 |    260x | 319.552 us | 0.27% | 305.146 us | 0.17% | 969.040G |   1705x | 301.487 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 295698432 |     26x | 301.209 us | 0.42% | 286.878 us | 0.19% |   1.031T |   1813x | 282.333 us |        0 ULP |
|   div |       uFP64_DualPipe | 166330368 |     22x | 232.025 us | 0.56% | 217.181 us | 0.20% | 765.860G |   2392x | 211.992 us |       finite |
|   div |          uFP64_Exact | 295698432 |    338x | 565.382 us | 0.34% | 550.883 us | 0.20% | 536.772G |    947x | 546.242 us |        0 ULP |
|  sqrt |          uFP64_Exact | 295698432 |    128x | 420.315 us | 0.26% | 405.854 us | 0.19% | 728.582G |   1284x | 402.390 us |        0 ULP |
| rsqrt |          uFP64_Exact | 295698432 |     10x | 315.897 us | 0.27% | 301.056 us | 0.00% | 982.204G |   1728x | 296.901 us |        0 ULP |
|   div |   uFP64_Exact_Native | 295698432 |    204x | 561.741 us | 0.22% | 547.303 us | 0.19% | 540.283G |    956x | 543.298 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 295698432 |     42x | 420.169 us | 0.24% | 405.650 us | 0.13% | 728.949G |   1287x | 402.297 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 295698432 |    302x | 314.154 us | 0.36% | 299.721 us | 0.33% | 986.578G |   1728x | 296.724 us |        0 ULP |
|   div |            SoftFloat | 295698432 |    306x |   1.236 ms | 0.16% |   1.221 ms | 0.16% | 242.094G |    429x |   1.220 ms |        0 ULP |
|  sqrt |            SoftFloat | 295698432 |     10x | 891.563 us | 0.11% | 876.544 us | 0.00% | 337.346G |    598x | 873.669 us |        0 ULP |
|  sqrt |         Mesa_float64 | 295698432 |    360x |   1.626 ms | 0.17% |   1.612 ms | 0.17% | 183.468G |    360x |   1.610 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 175570944 |    364x | 315.979 us | 0.35% | 301.526 us | 0.29% | 582.275G |   1720x | 297.651 us |       finite |
|   div |    CCCL_fp64emu_high | 295698432 |     10x |   1.314 ms | 0.12% |   1.298 ms | 0.00% | 227.735G |    404x |   1.296 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 295698432 |    160x |   1.178 ms | 0.10% |   1.164 ms | 0.09% | 254.097G |    451x |   1.161 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 295698432 |    310x |   2.432 ms | 0.06% |   2.417 ms | 0.05% | 122.340G |    310x |   2.415 ms |        0 ULP |
|   div | CCCL_fp64emu_unp_mid | 295698432 |     10x |   1.170 ms | 0.09% |   1.155 ms | 0.00% | 256.000G |    454x |   1.152 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 295698432 |     10x |   1.084 ms | 0.10% |   1.069 ms | 0.00% | 276.598G |    490x |   1.065 ms |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 295698432 |    300x |   2.092 ms | 0.08% |   2.077 ms | 0.05% | 142.338G |    300x |   2.075 ms | rel 1.76e-16 |

## bench_math

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Op   | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |     SlowPath     |
|-------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|------------------|
|   log | Narrow |        Native_FP64 | 147849216 |    354x |   5.678 ms | 0.10% |   5.664 ms | 0.10% |  26.104G |    354x |   5.663 ms |        0 ULP |                - |
|  log2 | Narrow |        Native_FP64 | 147849216 |    316x |   6.071 ms | 0.02% |   6.057 ms | 0.02% |  24.412G |    316x |   6.055 ms |        0 ULP |                - |
| log10 | Narrow |        Native_FP64 | 147849216 |    372x |   6.073 ms | 0.03% |   6.057 ms | 0.02% |  24.410G |    372x |   6.053 ms |        0 ULP |                - |
| log1p | Narrow |        Native_FP64 | 147849216 |    324x |   9.945 ms | 0.02% |   9.929 ms | 0.02% |  14.891G |    324x |   9.926 ms |        0 ULP |                - |
|   exp | Narrow |        Native_FP64 | 147849216 |    418x |   3.107 ms | 0.04% |   3.091 ms | 0.03% |  47.827G |    418x |   3.088 ms |        0 ULP |                - |
|  exp2 | Narrow |        Native_FP64 | 147849216 |    312x |   3.300 ms | 0.04% |   3.284 ms | 0.03% |  45.016G |    312x |   3.282 ms |        0 ULP |                - |
| expm1 | Narrow |        Native_FP64 | 147849216 |    328x |   3.832 ms | 0.04% |   3.816 ms | 0.03% |  38.747G |    328x |   3.813 ms |        0 ULP |                - |
|   sin | Narrow |        Native_FP64 | 147849216 |    370x |   3.778 ms | 0.05% |   3.762 ms | 0.04% |  39.302G |    370x |   3.759 ms |        0 ULP |                - |
|   cos | Narrow |        Native_FP64 | 147849216 |    374x |   3.778 ms | 0.05% |   3.762 ms | 0.04% |  39.302G |    374x |   3.759 ms |        0 ULP |                - |
|   tan | Narrow |        Native_FP64 | 147849216 |    326x |   5.189 ms | 0.03% |   5.173 ms | 0.02% |  28.581G |    326x |   5.171 ms |        0 ULP |                - |
|  atan | Narrow |        Native_FP64 | 147849216 |    354x |   4.826 ms | 0.03% |   4.810 ms | 0.03% |  30.741G |    354x |   4.807 ms |        0 ULP |                - |
| atan2 | Narrow |        Native_FP64 | 147849216 |    390x |   7.013 ms | 0.03% |   6.997 ms | 0.02% |  21.129G |    390x |   6.994 ms |        0 ULP |                - |
|   pow | Narrow |        Native_FP64 | 147849216 |    476x |  16.088 ms | 0.01% |  16.072 ms | 0.01% |   9.199G |    476x |  16.069 ms |        0 ULP |                - |
|  cbrt | Narrow |        Native_FP64 | 147849216 |    392x |   2.601 ms | 0.06% |   2.585 ms | 0.06% |  57.189G |    392x |   2.583 ms |        0 ULP |                - |
| hypot | Narrow |        Native_FP64 | 147849216 |    324x |   2.874 ms | 0.05% |   2.858 ms | 0.04% |  51.734G |    324x |   2.855 ms |        0 ULP |                - |
|  sinh | Narrow |        Native_FP64 | 147849216 |    368x |   1.926 ms | 0.07% |   1.910 ms | 0.06% |  77.409G |    368x |   1.907 ms |        0 ULP |                - |
|  cosh | Narrow |        Native_FP64 | 147849216 |    444x |   4.017 ms | 0.03% |   4.001 ms | 0.03% |  36.955G |    444x |   3.998 ms |        0 ULP |                - |
|  tanh | Narrow |        Native_FP64 | 147849216 |    602x |   7.221 ms | 0.02% |   7.205 ms | 0.02% |  20.521G |    602x |   7.202 ms |        0 ULP |                - |
|  erfc | Narrow |        Native_FP64 | 147849216 |    388x |  11.916 ms | 0.02% |  11.900 ms | 0.01% |  12.424G |    388x |  11.897 ms |        0 ULP |                - |
|   log |   Wide |        Native_FP64 | 147849216 |    332x |   5.897 ms | 0.03% |   5.881 ms | 0.02% |  25.142G |    332x |   5.878 ms |        0 ULP |                - |
|  log2 |   Wide |        Native_FP64 | 147849216 |    344x |   6.280 ms | 0.28% |   6.263 ms | 0.03% |  23.606G |    344x |   6.261 ms |        0 ULP |                - |
| log10 |   Wide |        Native_FP64 | 147849216 |    396x |   6.279 ms | 0.02% |   6.263 ms | 0.02% |  23.607G |    396x |   6.260 ms |        0 ULP |                - |
| log1p |   Wide |        Native_FP64 | 147849216 |    368x |  10.177 ms | 0.02% |  10.161 ms | 0.01% |  14.551G |    368x |  10.158 ms |        0 ULP |                - |
|   exp |   Wide |        Native_FP64 | 147849216 |    320x |   3.309 ms | 0.04% |   3.293 ms | 0.02% |  44.898G |    320x |   3.290 ms |        0 ULP |                - |
|  exp2 |   Wide |        Native_FP64 | 147849216 |    316x |   3.502 ms | 0.04% |   3.486 ms | 0.03% |  42.408G |    316x |   3.484 ms |        0 ULP |                - |
| expm1 |   Wide |        Native_FP64 | 147849216 |    374x |   4.426 ms | 0.03% |   4.410 ms | 0.02% |  33.523G |    374x |   4.408 ms |        0 ULP |                - |
|   sin |   Wide |        Native_FP64 | 147849216 |    332x |   4.024 ms | 0.05% |   4.008 ms | 0.04% |  36.888G |    332x |   4.005 ms |        0 ULP |                - |
|   cos |   Wide |        Native_FP64 | 147849216 |    396x |   4.023 ms | 0.04% |   4.007 ms | 0.04% |  36.896G |    396x |   4.005 ms |        0 ULP |                - |
|   tan |   Wide |        Native_FP64 | 147849216 |    324x |   6.744 ms | 0.08% |   6.728 ms | 0.08% |  21.974G |    324x |   6.724 ms |        0 ULP |                - |
|  atan |   Wide |        Native_FP64 | 147849216 |    330x |   5.749 ms | 0.03% |   5.733 ms | 0.02% |  25.789G |    330x |   5.731 ms |        0 ULP |                - |
| atan2 |   Wide |        Native_FP64 | 147849216 |    328x |   7.227 ms | 0.02% |   7.211 ms | 0.02% |  20.503G |    328x |   7.208 ms |        0 ULP |                - |
|   pow |   Wide |        Native_FP64 | 147849216 |    478x |  16.297 ms | 0.01% |  16.281 ms | 0.01% |   9.081G |    478x |  16.278 ms |        0 ULP |                - |
|  cbrt |   Wide |        Native_FP64 | 147849216 |    368x |   2.813 ms | 0.06% |   2.797 ms | 0.04% |  52.859G |    368x |   2.794 ms |        0 ULP |                - |
| hypot |   Wide |        Native_FP64 | 147849216 |    388x |   3.080 ms | 0.14% |   3.064 ms | 0.03% |  48.250G |    388x |   3.062 ms |        0 ULP |                - |
|  sinh |   Wide |        Native_FP64 | 147849216 |    362x |   7.741 ms | 0.02% |   7.725 ms | 0.01% |  19.139G |    362x |   7.723 ms |        0 ULP |                - |
|  cosh |   Wide |        Native_FP64 | 147849216 |    366x |   4.222 ms | 0.03% |   4.206 ms | 0.02% |  35.150G |    366x |   4.204 ms |        0 ULP |                - |
|  tanh |   Wide |        Native_FP64 | 147849216 |    356x |   7.441 ms | 0.02% |   7.425 ms | 0.02% |  19.912G |    356x |   7.422 ms |        0 ULP |                - |
|  erfc |   Wide |        Native_FP64 | 147849216 |    470x |  12.125 ms | 0.01% |  12.109 ms | 0.01% |  12.210G |    470x |  12.107 ms |        0 ULP |                - |
|   log | Narrow |        uFP64_Exact | 147849216 |    404x |   4.081 ms | 0.09% |   4.065 ms | 0.09% |  36.375G |    404x |   4.060 ms | rel 1.54e-16 |   0.0008% (1195) |
|  log2 | Narrow |        uFP64_Exact | 147849216 |    324x |   4.174 ms | 0.10% |   4.158 ms | 0.10% |  35.558G |    324x |   4.153 ms | rel 4.11e-16 |   0.0008% (1119) |
| log10 | Narrow |        uFP64_Exact | 147849216 |    322x |   4.426 ms | 0.09% |   4.409 ms | 0.09% |  33.530G |    322x |   4.405 ms | rel 3.50e-16 |   0.0007% (1057) |
| log1p | Narrow |        uFP64_Exact | 147849216 |    392x |   6.849 ms | 0.13% |   6.833 ms | 0.13% |  21.638G |    392x |   6.823 ms | rel 2.87e-16 |  0.0121% (17839) |
|   exp | Narrow |        uFP64_Exact | 147849216 |    338x |   1.950 ms | 0.30% |   1.934 ms | 0.30% |  76.447G |    338x |   1.930 ms | rel 2.70e-16 |   0.0008% (1142) |
|  exp2 | Narrow |        uFP64_Exact | 147849216 |    452x |   2.111 ms | 0.28% |   2.094 ms | 0.28% |  70.595G |    452x |   2.091 ms | rel 3.17e-16 |   0.0008% (1148) |
| expm1 | Narrow |        uFP64_Exact | 147849216 |    512x |   3.986 ms | 0.42% |   3.970 ms | 0.42% |  37.242G |    512x |   3.965 ms | rel 3.48e-16 |  0.0121% (17903) |
|   sin | Narrow |        uFP64_Exact | 147849216 |    500x |   5.178 ms | 0.45% |   5.162 ms | 0.45% |  28.641G |    500x |   5.155 ms | rel 2.38e-16 |  0.0486% (71904) |
|   cos | Narrow |        uFP64_Exact | 147849216 |    442x |   4.735 ms | 0.37% |   4.719 ms | 0.37% |  31.333G |    442x |   4.710 ms | rel 2.58e-16 |  0.0490% (72495) |
|   tan | Narrow |        uFP64_Exact | 147849216 |    522x |  11.364 ms | 0.32% |  11.347 ms | 0.32% |  13.030G |    522x |  11.339 ms | rel 2.04e-16 | 0.0977% (144412) |
|  atan | Narrow |        uFP64_Exact | 147849216 |    528x |   8.143 ms | 0.28% |   8.126 ms | 0.28% |  18.194G |    528x |   8.120 ms | rel 2.47e-16 |  0.0121% (17955) |
| atan2 | Narrow |        uFP64_Exact | 147849216 |    558x |   9.794 ms | 0.29% |   9.777 ms | 0.29% |  15.121G |    558x |   9.773 ms | rel 3.14e-16 |  0.0122% (18054) |
|   pow | Narrow |        uFP64_Exact | 147849216 |    592x |  11.958 ms | 0.16% |  11.942 ms | 0.16% |  12.381G |    592x |  11.937 ms | rel 2.99e-16 |   0.0061% (9089) |
|  cbrt | Narrow |        uFP64_Exact | 147849216 |    538x |   3.091 ms | 0.25% |   3.075 ms | 0.25% |  48.089G |    538x |   3.070 ms |        0 ULP |   0.0008% (1120) |
| hypot | Narrow |        uFP64_Exact | 147849216 |    422x |   3.581 ms | 0.21% |   3.565 ms | 0.21% |  41.474G |    422x |   3.562 ms | rel 2.59e-16 |   0.0008% (1192) |
|  sinh | Narrow |        uFP64_Exact | 147849216 |    346x |  12.220 ms | 0.11% |  12.203 ms | 0.11% |  12.116G |    346x |  12.193 ms | rel 4.19e-16 |  0.0487% (72051) |
|  cosh | Narrow |        uFP64_Exact | 147849216 |    462x |   5.062 ms | 0.25% |   5.046 ms | 0.25% |  29.301G |    462x |   5.044 ms | rel 3.91e-16 |   0.0015% (2209) |
|  tanh | Narrow |        uFP64_Exact | 147849216 |    532x |   7.317 ms | 0.31% |   7.301 ms | 0.31% |  20.250G |    532x |   7.296 ms | rel 2.49e-16 |  0.0243% (35937) |
|  erfc | Narrow |        uFP64_Exact | 147849216 |    444x |  11.897 ms | 0.12% |  11.881 ms | 0.12% |  12.444G |    444x |  11.882 ms | rel 2.34e-16 |   0.0030% (4465) |
|   log |   Wide |        uFP64_Exact | 147849216 |    338x |   5.050 ms | 0.10% |   5.033 ms | 0.10% |  29.374G |    338x |   5.028 ms |        0 ULP |   0.0008% (1176) |
|  log2 |   Wide |        uFP64_Exact | 147849216 |    354x |   5.287 ms | 0.14% |   5.271 ms | 0.14% |  28.049G |    354x |   5.265 ms | rel 2.50e-14 |    0.0006% (953) |
| log10 |   Wide |        uFP64_Exact | 147849216 |    364x |   5.576 ms | 0.18% |   5.560 ms | 0.18% |  26.594G |    364x |   5.552 ms | rel 2.68e-14 |   0.0010% (1499) |
| log1p |   Wide |        uFP64_Exact | 147849216 |    346x |   9.994 ms | 0.11% |   9.978 ms | 0.11% |  14.818G |    346x |   9.969 ms |        0 ULP |  0.0119% (17627) |
|   exp |   Wide |        uFP64_Exact | 147849216 |    324x |   2.021 ms | 0.33% |   2.005 ms | 0.32% |  73.736G |    324x |   2.000 ms | rel 1.98e-16 |   0.0007% (1062) |
|  exp2 |   Wide |        uFP64_Exact | 147849216 |    318x |   3.185 ms | 0.09% |   3.170 ms | 0.09% |  46.635G |    318x |   3.165 ms | rel 2.03e-16 |   0.0007% (1061) |
| expm1 |   Wide |        uFP64_Exact | 147849216 |    384x |   8.622 ms | 0.10% |   8.608 ms | 0.10% |  17.177G |    384x |   8.595 ms | rel 1.98e-16 |   0.0061% (8945) |
|   sin |   Wide |        uFP64_Exact | 147849216 |    460x |   8.331 ms | 0.30% |   8.315 ms | 0.31% |  17.781G |    460x |   8.304 ms | rel 1.32e-15 |  0.0483% (71450) |
|   cos |   Wide |        uFP64_Exact | 147849216 |    688x |   8.249 ms | 0.31% |   8.233 ms | 0.31% |  17.958G |    688x |   8.225 ms | rel 2.84e-16 |  0.0498% (73580) |
|   tan |   Wide |        uFP64_Exact | 147849216 |    570x |  16.373 ms | 0.32% |  16.356 ms | 0.32% |   9.039G |    570x |  16.352 ms | rel 2.93e-16 | 0.0984% (145520) |
|  atan |   Wide |        uFP64_Exact | 147849216 |    516x |   9.540 ms | 0.30% |   9.524 ms | 0.30% |  15.524G |    516x |   9.521 ms | rel 8.48e-16 |  0.0123% (18119) |
| atan2 |   Wide |        uFP64_Exact | 147849216 |    542x |  17.749 ms | 0.15% |  17.732 ms | 0.15% |   8.338G |    542x |  17.722 ms | rel 6.53e-16 |  0.0120% (17692) |
|   pow |   Wide |        uFP64_Exact | 147849216 |    510x |  13.980 ms | 0.09% |  13.964 ms | 0.09% |  10.588G |    510x |  13.947 ms | rel 3.90e-16 |   0.0063% (9324) |
|  cbrt |   Wide |        uFP64_Exact | 147849216 |    416x |   3.185 ms | 0.31% |   3.169 ms | 0.31% |  46.653G |    416x |   3.165 ms |        0 ULP |   0.0008% (1169) |
| hypot |   Wide |        uFP64_Exact | 147849216 |    430x |   3.544 ms | 0.27% |   3.527 ms | 0.27% |  41.914G |    430x |   3.525 ms | rel 2.24e-16 |   0.0007% (1075) |
|  sinh |   Wide |        uFP64_Exact | 147849216 |    578x |  12.571 ms | 0.12% |  12.554 ms | 0.12% |  11.777G |    578x |  12.539 ms | rel 4.23e-16 |  0.0243% (35984) |
|  cosh |   Wide |        uFP64_Exact | 147849216 |    346x |  10.097 ms | 0.04% |  10.081 ms | 0.04% |  14.667G |    346x |  10.075 ms | rel 2.10e-16 |   0.0012% (1817) |
|  tanh |   Wide |        uFP64_Exact | 147849216 |    382x |  11.774 ms | 0.12% |  11.758 ms | 0.12% |  12.575G |    382x |  11.746 ms | rel 6.44e-16 |  0.0239% (35306) |
|  erfc |   Wide |        uFP64_Exact | 147849216 |    339x |  44.229 ms | 0.24% |  44.212 ms | 0.24% |   3.344G |    339x |  44.199 ms | rel 3.59e-16 |   0.0032% (4710) |
|   log | Narrow | uFP64_Exact_Native | 147849216 |    398x |   4.055 ms | 0.08% |   4.038 ms | 0.08% |  36.612G |    398x |   4.033 ms | rel 1.54e-16 |   0.0008% (1195) |
|  log2 | Narrow | uFP64_Exact_Native | 147849216 |    310x |   4.136 ms | 0.11% |   4.120 ms | 0.11% |  35.890G |    310x |   4.114 ms | rel 4.11e-16 |   0.0008% (1119) |
| log10 | Narrow | uFP64_Exact_Native | 147849216 |    316x |   4.425 ms | 0.09% |   4.409 ms | 0.09% |  33.533G |    316x |   4.404 ms | rel 3.50e-16 |   0.0007% (1057) |
| log1p | Narrow | uFP64_Exact_Native | 147849216 |    482x |   6.882 ms | 0.13% |   6.866 ms | 0.13% |  21.533G |    482x |   6.857 ms | rel 2.87e-16 |  0.0121% (17839) |
|   exp | Narrow | uFP64_Exact_Native | 147849216 |    332x |   1.949 ms | 0.31% |   1.933 ms | 0.31% |  76.497G |    332x |   1.927 ms | rel 2.70e-16 |   0.0008% (1142) |
|  exp2 | Narrow | uFP64_Exact_Native | 147849216 |    404x |   2.098 ms | 0.30% |   2.081 ms | 0.30% |  71.033G |    404x |   2.077 ms | rel 3.17e-16 |   0.0008% (1148) |
| expm1 | Narrow | uFP64_Exact_Native | 147849216 |    432x |   3.959 ms | 0.39% |   3.943 ms | 0.39% |  37.497G |    432x |   3.938 ms | rel 3.48e-16 |  0.0121% (17903) |
|   sin | Narrow | uFP64_Exact_Native | 147849216 |    510x |   5.166 ms | 0.44% |   5.150 ms | 0.44% |  28.710G |    510x |   5.143 ms | rel 2.38e-16 |  0.0486% (71904) |
|   cos | Narrow | uFP64_Exact_Native | 147849216 |    482x |   4.716 ms | 0.37% |   4.699 ms | 0.37% |  31.462G |    482x |   4.691 ms | rel 2.58e-16 |  0.0490% (72495) |
|   tan | Narrow | uFP64_Exact_Native | 147849216 |    538x |  11.182 ms | 0.30% |  11.166 ms | 0.30% |  13.241G |    538x |  11.157 ms | rel 2.04e-16 | 0.0977% (144412) |
|  atan | Narrow | uFP64_Exact_Native | 147849216 |    566x |   8.095 ms | 0.29% |   8.079 ms | 0.29% |  18.301G |    566x |   8.073 ms | rel 2.47e-16 |  0.0121% (17955) |
| atan2 | Narrow | uFP64_Exact_Native | 147849216 |    576x |   9.792 ms | 0.30% |   9.776 ms | 0.31% |  15.124G |    576x |   9.770 ms | rel 3.14e-16 |  0.0122% (18054) |
|   pow | Narrow | uFP64_Exact_Native | 147849216 |    480x |  11.995 ms | 0.16% |  11.979 ms | 0.16% |  12.343G |    480x |  11.972 ms | rel 2.99e-16 |   0.0061% (9089) |
|  cbrt | Narrow | uFP64_Exact_Native | 147849216 |    342x |   3.103 ms | 0.26% |   3.086 ms | 0.26% |  47.904G |    342x |   3.083 ms |        0 ULP |   0.0008% (1120) |
| hypot | Narrow | uFP64_Exact_Native | 147849216 |    392x |   3.579 ms | 0.20% |   3.563 ms | 0.19% |  41.496G |    392x |   3.561 ms | rel 2.59e-16 |   0.0008% (1192) |
|  sinh | Narrow | uFP64_Exact_Native | 147849216 |    464x |  12.260 ms | 0.12% |  12.243 ms | 0.12% |  12.076G |    464x |  12.231 ms | rel 4.19e-16 |  0.0487% (72051) |
|  cosh | Narrow | uFP64_Exact_Native | 147849216 |    368x |   5.062 ms | 0.24% |   5.046 ms | 0.24% |  29.301G |    368x |   5.043 ms | rel 3.91e-16 |   0.0015% (2209) |
|  tanh | Narrow | uFP64_Exact_Native | 147849216 |    496x |   7.354 ms | 0.31% |   7.339 ms | 0.31% |  20.146G |    496x |   7.333 ms | rel 2.49e-16 |  0.0243% (35937) |
|  erfc | Narrow | uFP64_Exact_Native | 147849216 |    440x |  11.919 ms | 0.13% |  11.904 ms | 0.13% |  12.420G |    440x |  11.898 ms | rel 2.34e-16 |   0.0030% (4465) |
|   log |   Wide | uFP64_Exact_Native | 147849216 |    322x |   5.035 ms | 0.10% |   5.020 ms | 0.10% |  29.453G |    322x |   5.015 ms |        0 ULP |   0.0008% (1176) |
|  log2 |   Wide | uFP64_Exact_Native | 147849216 |    460x |   5.273 ms | 0.15% |   5.257 ms | 0.14% |  28.125G |    460x |   5.251 ms | rel 2.50e-14 |    0.0006% (953) |
| log10 |   Wide | uFP64_Exact_Native | 147849216 |    424x |   5.566 ms | 0.17% |   5.550 ms | 0.17% |  26.641G |    424x |   5.544 ms | rel 2.68e-14 |   0.0010% (1499) |
| log1p |   Wide | uFP64_Exact_Native | 147849216 |    374x |  10.045 ms | 0.11% |  10.029 ms | 0.11% |  14.742G |    374x |  10.019 ms |        0 ULP |  0.0119% (17627) |
|   exp |   Wide | uFP64_Exact_Native | 147849216 |    322x |   2.021 ms | 0.31% |   2.004 ms | 0.31% |  73.759G |    322x |   2.000 ms | rel 1.98e-16 |   0.0007% (1062) |
|  exp2 |   Wide | uFP64_Exact_Native | 147849216 |    360x |   3.171 ms | 0.08% |   3.155 ms | 0.08% |  46.860G |    360x |   3.149 ms | rel 2.03e-16 |   0.0007% (1061) |
| expm1 |   Wide | uFP64_Exact_Native | 147849216 |    402x |   8.607 ms | 0.10% |   8.590 ms | 0.10% |  17.211G |    402x |   8.578 ms | rel 1.98e-16 |   0.0061% (8945) |
|   sin |   Wide | uFP64_Exact_Native | 147849216 |    506x |   8.240 ms | 0.30% |   8.224 ms | 0.30% |  17.978G |    506x |   8.216 ms | rel 1.32e-15 |  0.0483% (71450) |
|   cos |   Wide | uFP64_Exact_Native | 147849216 |    456x |   8.162 ms | 0.32% |   8.145 ms | 0.32% |  18.151G |    456x |   8.138 ms | rel 2.84e-16 |  0.0498% (73580) |
|   tan |   Wide | uFP64_Exact_Native | 147849216 |    630x |  16.384 ms | 0.31% |  16.368 ms | 0.31% |   9.033G |    630x |  16.360 ms | rel 2.93e-16 | 0.0984% (145520) |
|  atan |   Wide | uFP64_Exact_Native | 147849216 |    498x |   9.537 ms | 0.30% |   9.521 ms | 0.30% |  15.529G |    498x |   9.514 ms | rel 8.48e-16 |  0.0123% (18119) |
| atan2 |   Wide | uFP64_Exact_Native | 147849216 |    480x |  17.711 ms | 0.15% |  17.694 ms | 0.15% |   8.356G |    480x |  17.685 ms | rel 6.53e-16 |  0.0120% (17692) |
|   pow |   Wide | uFP64_Exact_Native | 147849216 |    446x |  14.043 ms | 0.09% |  14.027 ms | 0.09% |  10.541G |    446x |  14.012 ms | rel 3.90e-16 |   0.0063% (9324) |
|  cbrt |   Wide | uFP64_Exact_Native | 147849216 |    340x |   3.173 ms | 0.32% |   3.157 ms | 0.31% |  46.835G |    340x |   3.153 ms |        0 ULP |   0.0008% (1169) |
| hypot |   Wide | uFP64_Exact_Native | 147849216 |    364x |   3.541 ms | 0.27% |   3.524 ms | 0.27% |  41.950G |    364x |   3.522 ms | rel 2.24e-16 |   0.0007% (1075) |
|  sinh |   Wide | uFP64_Exact_Native | 147849216 |    376x |  12.558 ms | 0.12% |  12.541 ms | 0.12% |  11.789G |    376x |  12.527 ms | rel 4.23e-16 |  0.0243% (35984) |
|  cosh |   Wide | uFP64_Exact_Native | 147849216 |    418x |  10.096 ms | 0.04% |  10.080 ms | 0.04% |  14.667G |    418x |  10.073 ms | rel 2.10e-16 |   0.0012% (1817) |
|  tanh |   Wide | uFP64_Exact_Native | 147849216 |    378x |  11.786 ms | 0.12% |  11.770 ms | 0.12% |  12.562G |    378x |  11.759 ms | rel 6.44e-16 |  0.0239% (35306) |
|  erfc |   Wide | uFP64_Exact_Native | 147849216 |    336x |  44.622 ms | 0.25% |  44.605 ms | 0.25% |   3.315G |    336x |  44.591 ms | rel 3.59e-16 |   0.0032% (4710) |
|   log | Narrow |         uFP64_Fast | 147849216 |    300x |   1.401 ms | 0.13% |   1.385 ms | 0.11% | 106.730G |    377x |   1.379 ms | rel 5.82e-16 |                - |
|  log2 | Narrow |         uFP64_Fast | 147849216 |    316x |   1.381 ms | 0.17% |   1.365 ms | 0.11% | 108.353G |    383x |   1.359 ms | rel 4.39e-16 |                - |
| log10 | Narrow |         uFP64_Fast | 147849216 |    316x |   1.426 ms | 0.15% |   1.410 ms | 0.12% | 104.848G |    370x |   1.405 ms | rel 5.03e-16 |                - |
| log1p | Narrow |         uFP64_Fast | 147849216 |    300x |   1.462 ms | 0.14% |   1.447 ms | 0.11% | 102.204G |    362x |   1.442 ms | rel 4.24e-16 |                - |
|   exp | Narrow |         uFP64_Fast | 147849216 |    314x |   1.401 ms | 0.10% |   1.385 ms | 0.06% | 106.780G |    379x |   1.380 ms | rel 4.06e-16 |                - |
|  exp2 | Narrow |         uFP64_Fast | 147849216 |    302x |   1.402 ms | 0.08% |   1.387 ms | 0.06% | 106.594G |    378x |   1.385 ms | rel 4.76e-16 |                - |
| expm1 | Narrow |         uFP64_Fast | 147849216 |    366x |   1.415 ms | 0.06% |   1.401 ms | 0.04% | 105.538G |    373x |   1.398 ms | rel 3.54e-16 |                - |
|   sin | Narrow |         uFP64_Fast | 147849216 |     38x |   1.088 ms | 0.10% |   1.073 ms | 0.05% | 137.750G |    488x |   1.071 ms | rel 4.55e-16 |                - |
|   cos | Narrow |         uFP64_Fast | 147849216 |     10x |   1.082 ms | 0.10% |   1.067 ms | 0.00% | 138.564G |    491x |   1.064 ms | rel 3.85e-16 |                - |
|   tan | Narrow |         uFP64_Fast | 147849216 |    306x |   1.753 ms | 0.06% |   1.739 ms | 0.05% |  85.032G |    306x |   1.735 ms | rel 6.03e-16 |                - |
|  atan | Narrow |         uFP64_Fast | 147849216 |    300x |   2.862 ms | 0.04% |   2.847 ms | 0.03% |  51.923G |    300x |   2.845 ms | rel 4.92e-16 |                - |
| atan2 | Narrow |         uFP64_Fast | 147849216 |    450x |   2.224 ms | 0.05% |   2.209 ms | 0.03% |  66.920G |    450x |   2.206 ms | rel 4.69e-16 |                - |
|   pow | Narrow |         uFP64_Fast | 147849216 |    402x |   4.139 ms | 0.03% |   4.125 ms | 0.03% |  35.844G |    402x |   4.121 ms | rel 3.01e-16 |                - |
|  cbrt | Narrow |         uFP64_Fast | 147849216 |     26x | 925.881 us | 0.13% | 911.438 us | 0.04% | 162.215G |    576x | 907.406 us | rel 4.31e-16 |                - |
| hypot | Narrow |         uFP64_Fast | 147849216 |    558x | 919.586 us | 0.13% | 905.026 us | 0.10% | 163.365G |    579x | 900.742 us | rel 5.15e-16 |                - |
|  sinh | Narrow |         uFP64_Fast | 147849216 |    374x | 822.996 us | 0.13% | 808.505 us | 0.11% | 182.867G |    647x | 804.919 us | rel 4.40e-16 |                - |
|  cosh | Narrow |         uFP64_Fast | 147849216 |    104x | 842.401 us | 0.15% | 827.842 us | 0.15% | 178.596G |    633x | 823.802 us | rel 3.94e-16 |                - |
|  tanh | Narrow |         uFP64_Fast | 147849216 |    308x |   1.436 ms | 0.09% |   1.422 ms | 0.08% | 103.991G |    368x |   1.418 ms | rel 3.70e-16 |                - |
|  erfc | Narrow |         uFP64_Fast | 147849216 |    314x |   1.674 ms | 0.14% |   1.659 ms | 0.05% |  89.103G |    316x |   1.656 ms | rel 3.55e-16 |                - |
|   log |   Wide |         uFP64_Fast | 147849216 |    448x |   1.552 ms | 0.56% |   1.537 ms | 0.57% |  96.189G |    448x |   1.534 ms | rel 2.13e-14 |                - |
|  log2 |   Wide |         uFP64_Fast | 147849216 |    352x |   1.554 ms | 0.48% |   1.540 ms | 0.48% |  96.030G |    352x |   1.536 ms | rel 2.36e-14 |                - |
| log10 |   Wide |         uFP64_Fast | 147849216 |    462x |   1.595 ms | 0.52% |   1.581 ms | 0.52% |  93.534G |    462x |   1.578 ms | rel 2.22e-14 |                - |
| log1p |   Wide |         uFP64_Fast | 147849216 |    416x |   2.525 ms | 0.04% |   2.510 ms | 0.03% |  58.894G |    416x |   2.507 ms | rel 4.58e-15 |                - |
|   exp |   Wide |         uFP64_Fast | 147849216 |    482x |   1.496 ms | 0.08% |   1.481 ms | 0.07% |  99.798G |    482x |   1.477 ms | rel 1.69e-13 |                - |
|  exp2 |   Wide |         uFP64_Fast | 147849216 |    302x |   1.503 ms | 0.07% |   1.489 ms | 0.06% |  99.318G |    352x |   1.484 ms | rel 1.16e-13 |                - |
| expm1 |   Wide |         uFP64_Fast | 147849216 |    430x |   2.555 ms | 0.04% |   2.541 ms | 0.04% |  58.188G |    430x |   2.538 ms | rel 1.69e-13 |                - |
|   sin |   Wide |         uFP64_Fast | 147849216 |    302x |   3.286 ms | 0.04% |   3.271 ms | 0.04% |  45.194G |    302x |   3.268 ms | rel 1.15e-08 |                - |
|   cos |   Wide |         uFP64_Fast | 147849216 |    386x |   3.236 ms | 0.04% |   3.222 ms | 0.04% |  45.893G |    386x |   3.218 ms | rel 2.22e-09 |                - |
|   tan |   Wide |         uFP64_Fast | 147849216 |    314x |   3.702 ms | 0.05% |   3.687 ms | 0.05% |  40.099G |    314x |   3.684 ms | rel 6.86e-07 |                - |
|  atan |   Wide |         uFP64_Fast | 147849216 |    402x |   2.669 ms | 0.21% |   2.655 ms | 0.21% |  55.691G |    402x |   2.653 ms | rel 1.08e-15 |                - |
| atan2 |   Wide |         uFP64_Fast | 147849216 |    374x |   3.295 ms | 0.45% |   3.280 ms | 0.45% |  45.071G |    374x |   3.279 ms | rel 1.44e-15 |                - |
|   pow |   Wide |         uFP64_Fast | 147849216 |    544x |   4.567 ms | 0.52% |   4.553 ms | 0.52% |  32.476G |    544x |   4.554 ms | rel 5.84e-16 |                - |
|  cbrt |   Wide |         uFP64_Fast | 147849216 |    310x | 968.995 us | 0.09% | 954.539 us | 0.06% | 154.891G |    547x | 951.483 us | rel 2.90e-15 |                - |
| hypot |   Wide |         uFP64_Fast | 147849216 |     28x | 907.657 us | 0.11% | 893.000 us | 0.04% | 165.565G |    586x | 889.166 us | rel 4.49e-16 |                - |
|  sinh |   Wide |         uFP64_Fast | 147849216 |    418x |   2.312 ms | 0.54% |   2.297 ms | 0.55% |  64.354G |    418x |   2.295 ms | rel 1.73e-12 |                - |
|  cosh |   Wide |         uFP64_Fast | 147849216 |    494x |   2.249 ms | 0.44% |   2.234 ms | 0.44% |  66.178G |    494x |   2.228 ms | rel 1.08e-13 |                - |
|  tanh |   Wide |         uFP64_Fast | 147849216 |    408x |   1.593 ms | 0.40% |   1.579 ms | 0.40% |  93.664G |    408x |   1.576 ms | rel 1.29e-15 |                - |
|  erfc |   Wide |         uFP64_Fast | 147849216 |    400x |   8.261 ms | 0.16% |   8.246 ms | 0.16% |  17.929G |    400x |   8.244 ms | rel 3.59e-16 |                - |
