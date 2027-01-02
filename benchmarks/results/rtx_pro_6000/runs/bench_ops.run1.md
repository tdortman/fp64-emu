# Devices

## [0] `NVIDIA RTX PRO 6000 Blackwell Server Edition`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 188
* SM Default Clock Rate: 2430 MHz
* Global Memory: 96753 MiB Free / 97311 MiB Total
* Global Memory Bus Peak: 1597 GB/sec (512-bit DDR @12481MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 131072 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/527] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.636761ms GPU, 1.651932ms CPU, 0.53s total GPU, 0.56s total wall, 324x 
Pass: Batch: 1.634111ms GPU, 0.53s total GPU, 0.53s total wall, 324x
Run:  [2/527] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.473872ms GPU, 0.488728ms CPU, 0.16s total GPU, 0.20s total wall, 346x 
Pass: Batch: 0.466186ms GPU, 0.52s total GPU, 0.52s total wall, 1116x
Run:  [3/527] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268408ms GPU, 0.283264ms CPU, 0.01s total GPU, 0.01s total wall, 34x 
Pass: Batch: 0.265165ms GPU, 0.52s total GPU, 0.52s total wall, 1954x
Run:  [4/527] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.040517ms GPU, 1.055381ms CPU, 0.54s total GPU, 0.60s total wall, 520x 
Pass: Batch: 1.040886ms GPU, 0.54s total GPU, 0.54s total wall, 520x
Run:  [5/527] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.529516ms GPU, 0.544418ms CPU, 0.19s total GPU, 0.22s total wall, 352x 
Pass: Batch: 0.525416ms GPU, 0.52s total GPU, 0.52s total wall, 985x
Run:  [6/527] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.412323ms GPU, 0.427254ms CPU, 0.17s total GPU, 0.21s total wall, 416x 
Pass: Batch: 0.407859ms GPU, 0.51s total GPU, 0.51s total wall, 1261x
Run:  [7/527] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.946165ms GPU, 0.961106ms CPU, 0.32s total GPU, 0.36s total wall, 338x 
Pass: Batch: 0.943009ms GPU, 0.52s total GPU, 0.52s total wall, 552x
Run:  [8/527] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.947249ms GPU, 0.962047ms CPU, 0.50s total GPU, 0.56s total wall, 530x 
Pass: Batch: 0.944259ms GPU, 0.52s total GPU, 0.52s total wall, 554x
Run:  [9/527] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.406687ms GPU, 2.421303ms CPU, 0.81s total GPU, 0.84s total wall, 336x 
Pass: Batch: 2.404703ms GPU, 0.81s total GPU, 0.81s total wall, 336x
Run:  [10/527] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.537132ms GPU, 2.551878ms CPU, 1.07s total GPU, 1.11s total wall, 422x 
Pass: Batch: 2.535936ms GPU, 1.07s total GPU, 1.07s total wall, 422x
Run:  [11/527] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.488904ms GPU, 0.503530ms CPU, 0.15s total GPU, 0.19s total wall, 314x 
Pass: Batch: 0.484251ms GPU, 0.52s total GPU, 0.52s total wall, 1068x
Run:  [12/527] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.047104ms GPU, 0.062749ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.044248ms GPU, 1.45s total GPU, 1.45s total wall, 32718x
Run:  [13/527] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.257105ms GPU, 1.271756ms CPU, 0.45s total GPU, 0.49s total wall, 360x 
Pass: Batch: 1.252808ms GPU, 0.52s total GPU, 0.52s total wall, 418x
Run:  [14/527] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.142779ms GPU, 2.157510ms CPU, 0.65s total GPU, 0.68s total wall, 304x 
Pass: Batch: 2.138291ms GPU, 0.65s total GPU, 0.65s total wall, 304x
Run:  [15/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.006593ms GPU, 1.021328ms CPU, 0.36s total GPU, 0.39s total wall, 354x 
Pass: Batch: 1.001659ms GPU, 0.52s total GPU, 0.52s total wall, 521x
Run:  [16/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.439292ms GPU, 1.454029ms CPU, 0.50s total GPU, 0.54s total wall, 350x 
Pass: Batch: 1.435355ms GPU, 0.52s total GPU, 0.52s total wall, 364x
Run:  [17/527] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.553640ms GPU, 1.568223ms CPU, 0.52s total GPU, 0.55s total wall, 332x 
Pass: Batch: 1.551530ms GPU, 0.52s total GPU, 0.52s total wall, 338x
Run:  [18/527] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.180911ms GPU, 0.195469ms CPU, 0.10s total GPU, 0.15s total wall, 534x 
Pass: Batch: 0.177552ms GPU, 0.51s total GPU, 0.51s total wall, 2869x
Run:  [19/527] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.198828ms GPU, 0.213443ms CPU, 0.07s total GPU, 0.10s total wall, 340x 
Pass: Batch: 0.195798ms GPU, 0.51s total GPU, 0.51s total wall, 2604x
Run:  [20/527] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.165936ms GPU, 1.180617ms CPU, 0.45s total GPU, 0.49s total wall, 386x 
Pass: Batch: 1.167754ms GPU, 0.53s total GPU, 0.53s total wall, 450x
Run:  [21/527] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.579077ms GPU, 0.593701ms CPU, 0.18s total GPU, 0.21s total wall, 314x 
Pass: Batch: 0.573712ms GPU, 0.52s total GPU, 0.52s total wall, 900x
Run:  [22/527] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.305177ms GPU, 0.319730ms CPU, 0.09s total GPU, 0.13s total wall, 308x 
Pass: Batch: 0.299700ms GPU, 0.51s total GPU, 0.51s total wall, 1703x
Run:  [23/527] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.404909ms GPU, 0.419521ms CPU, 0.31s total GPU, 0.39s total wall, 758x 
Pass: Batch: 0.400661ms GPU, 0.52s total GPU, 0.52s total wall, 1292x
Run:  [24/527] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.400995ms GPU, 0.415685ms CPU, 0.13s total GPU, 0.17s total wall, 328x 
Pass: Batch: 0.397761ms GPU, 0.52s total GPU, 0.52s total wall, 1305x
Run:  [25/527] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.858157ms GPU, 0.872871ms CPU, 0.11s total GPU, 0.13s total wall, 130x 
Pass: Batch: 0.855033ms GPU, 0.52s total GPU, 0.52s total wall, 611x
Run:  [26/527] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.855059ms GPU, 0.869776ms CPU, 0.26s total GPU, 0.29s total wall, 302x 
Pass: Batch: 0.851662ms GPU, 0.52s total GPU, 0.52s total wall, 612x
Run:  [27/527] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 2.134357ms GPU, 2.149169ms CPU, 0.73s total GPU, 0.76s total wall, 340x 
Pass: Batch: 2.131363ms GPU, 0.72s total GPU, 0.72s total wall, 340x
Run:  [28/527] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.278658ms GPU, 2.293418ms CPU, 0.77s total GPU, 0.81s total wall, 340x 
Pass: Batch: 2.276972ms GPU, 0.77s total GPU, 0.77s total wall, 340x
Run:  [29/527] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.430368ms GPU, 0.444964ms CPU, 0.13s total GPU, 0.16s total wall, 300x 
Pass: Batch: 0.425815ms GPU, 0.51s total GPU, 0.51s total wall, 1207x
Run:  [30/527] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.356352ms GPU, 0.371276ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.352406ms GPU, 0.51s total GPU, 0.51s total wall, 1453x
Run:  [31/527] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.440395ms GPU, 0.455042ms CPU, 0.14s total GPU, 0.18s total wall, 324x 
Pass: Batch: 0.437516ms GPU, 0.52s total GPU, 0.52s total wall, 1190x
Run:  [32/527] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.869393ms GPU, 0.884084ms CPU, 0.30s total GPU, 0.34s total wall, 346x 
Pass: Batch: 0.863627ms GPU, 0.52s total GPU, 0.52s total wall, 602x
Run:  [33/527] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.068291ms GPU, 2.082973ms CPU, 0.62s total GPU, 0.65s total wall, 300x 
Pass: Batch: 2.063613ms GPU, 0.62s total GPU, 0.62s total wall, 300x
Run:  [34/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.518860ms GPU, 0.533551ms CPU, 0.16s total GPU, 0.19s total wall, 310x 
Pass: Batch: 0.514116ms GPU, 0.52s total GPU, 0.52s total wall, 1013x
Run:  [35/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.989274ms GPU, 1.004007ms CPU, 0.30s total GPU, 0.33s total wall, 302x 
Pass: Batch: 0.984081ms GPU, 0.52s total GPU, 0.52s total wall, 531x
Run:  [36/527] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.553589ms GPU, 1.568182ms CPU, 0.55s total GPU, 0.59s total wall, 356x 
Pass: Batch: 1.551708ms GPU, 0.55s total GPU, 0.55s total wall, 356x
Run:  [37/527] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.406259ms GPU, 0.420827ms CPU, 0.13s total GPU, 0.16s total wall, 322x 
Pass: Batch: 0.403818ms GPU, 0.52s total GPU, 0.52s total wall, 1285x
Run:  [38/527] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.379384ms GPU, 0.394070ms CPU, 0.18s total GPU, 0.23s total wall, 478x 
Pass: Batch: 0.375949ms GPU, 0.51s total GPU, 0.51s total wall, 1369x
Run:  [39/527] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.236528ms GPU, 0.251140ms CPU, 0.09s total GPU, 0.14s total wall, 398x 
Pass: Batch: 0.231805ms GPU, 0.51s total GPU, 0.51s total wall, 2189x
Run:  [40/527] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.360693ms GPU, 0.375349ms CPU, 0.14s total GPU, 0.18s total wall, 382x 
Pass: Batch: 0.357037ms GPU, 0.51s total GPU, 0.51s total wall, 1441x
Run:  [41/527] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.322254ms GPU, 0.336984ms CPU, 0.11s total GPU, 0.15s total wall, 348x 
Pass: Batch: 0.317377ms GPU, 0.51s total GPU, 0.51s total wall, 1616x
Run:  [42/527] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.678652ms GPU, 1.693259ms CPU, 0.52s total GPU, 0.55s total wall, 308x 
Pass: Batch: 1.672979ms GPU, 0.52s total GPU, 0.52s total wall, 311x
Run:  [43/527] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.931417ms GPU, 0.946061ms CPU, 0.42s total GPU, 0.47s total wall, 452x 
Pass: Batch: 0.928650ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [44/527] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.795707ms GPU, 0.810378ms CPU, 0.25s total GPU, 0.28s total wall, 310x 
Pass: Batch: 0.791073ms GPU, 0.52s total GPU, 0.52s total wall, 659x
Run:  [45/527] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.336813ms GPU, 1.351411ms CPU, 0.40s total GPU, 0.44s total wall, 302x 
Pass: Batch: 1.333854ms GPU, 0.52s total GPU, 0.52s total wall, 392x
Run:  [46/527] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.355743ms GPU, 1.370459ms CPU, 0.56s total GPU, 0.60s total wall, 412x 
Pass: Batch: 1.352199ms GPU, 0.56s total GPU, 0.56s total wall, 412x
Run:  [47/527] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.970796ms GPU, 3.985503ms CPU, 1.68s total GPU, 1.73s total wall, 424x 
Pass: Batch: 3.969318ms GPU, 1.68s total GPU, 1.68s total wall, 424x
Run:  [48/527] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.792830ms GPU, 0.807455ms CPU, 0.45s total GPU, 0.51s total wall, 564x 
Pass: Batch: 0.787821ms GPU, 0.52s total GPU, 0.52s total wall, 659x
Run:  [49/527] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.276501ms GPU, 0.291115ms CPU, 0.09s total GPU, 0.12s total wall, 310x 
Pass: Batch: 0.273727ms GPU, 0.51s total GPU, 0.51s total wall, 1871x
Run:  [50/527] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.555227ms GPU, 0.569905ms CPU, 0.19s total GPU, 0.22s total wall, 338x 
Pass: Batch: 0.551236ms GPU, 0.52s total GPU, 0.52s total wall, 939x
Run:  [51/527] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.167936ms GPU, 0.182938ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.165774ms GPU, 0.51s total GPU, 0.51s total wall, 3105x
Run:  [52/527] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.168210ms GPU, 0.183036ms CPU, 0.05s total GPU, 0.08s total wall, 304x 
Pass: Batch: 0.165956ms GPU, 0.51s total GPU, 0.51s total wall, 3066x
Run:  [53/527] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.088064ms GPU, 0.103273ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.084605ms GPU, 1.49s total GPU, 1.49s total wall, 17613x
Run:  [54/527] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.473088ms GPU, 0.488103ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.471338ms GPU, 0.52s total GPU, 0.52s total wall, 1104x
Run:  [55/527] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.607923ms GPU, 2.622694ms CPU, 1.03s total GPU, 1.07s total wall, 396x 
Pass: Batch: 2.603548ms GPU, 1.03s total GPU, 1.03s total wall, 396x
Run:  [56/527] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.623977ms GPU, 4.638849ms CPU, 1.85s total GPU, 1.89s total wall, 400x 
Pass: Batch: 4.619935ms GPU, 1.85s total GPU, 1.85s total wall, 400x
Run:  [57/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.455641ms GPU, 1.470359ms CPU, 0.45s total GPU, 0.48s total wall, 308x 
Pass: Batch: 1.451326ms GPU, 0.52s total GPU, 0.52s total wall, 360x
Run:  [58/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.496163ms GPU, 3.511084ms CPU, 1.07s total GPU, 1.10s total wall, 306x 
Pass: Batch: 3.492452ms GPU, 1.07s total GPU, 1.07s total wall, 306x
Run:  [59/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.496135ms GPU, 3.510958ms CPU, 1.08s total GPU, 1.12s total wall, 310x 
Pass: Batch: 3.492715ms GPU, 1.08s total GPU, 1.08s total wall, 310x
Run:  [60/527] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.899714ms GPU, 2.914350ms CPU, 0.93s total GPU, 0.96s total wall, 320x 
Pass: Batch: 2.897401ms GPU, 0.93s total GPU, 0.93s total wall, 320x
Run:  [61/527] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.911071ms GPU, 2.925750ms CPU, 1.26s total GPU, 1.31s total wall, 434x 
Pass: Batch: 2.908802ms GPU, 1.26s total GPU, 1.26s total wall, 434x
Run:  [62/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.878146ms GPU, 1.892844ms CPU, 0.57s total GPU, 0.61s total wall, 306x 
Pass: Batch: 1.876176ms GPU, 0.57s total GPU, 0.57s total wall, 306x
Run:  [63/527] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.106496ms GPU, 0.121273ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.100644ms GPU, 1.47s total GPU, 1.47s total wall, 14580x
Run:  [64/527] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [65/527] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [66/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.105902ms GPU, 0.120535ms CPU, 0.04s total GPU, 0.08s total wall, 364x 
Pass: Batch: 0.099964ms GPU, 1.46s total GPU, 1.46s total wall, 14589x
Run:  [67/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.229376ms GPU, 0.244723ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.225372ms GPU, 0.51s total GPU, 0.51s total wall, 2264x
Run:  [68/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.222426ms GPU, 0.237059ms CPU, 0.09s total GPU, 0.13s total wall, 394x 
Pass: Batch: 0.218442ms GPU, 0.51s total GPU, 0.51s total wall, 2344x
Run:  [69/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.415790ms GPU, 0.430402ms CPU, 0.08s total GPU, 0.10s total wall, 196x 
Pass: Batch: 0.411387ms GPU, 0.51s total GPU, 0.51s total wall, 1250x
Run:  [70/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.305152ms GPU, 0.320243ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.301491ms GPU, 0.51s total GPU, 0.51s total wall, 1705x
Run:  [71/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.286720ms GPU, 0.301644ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.282437ms GPU, 0.52s total GPU, 0.52s total wall, 1827x
Run:  [72/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.217163ms GPU, 0.231789ms CPU, 0.09s total GPU, 0.13s total wall, 398x 
Pass: Batch: 0.212004ms GPU, 0.50s total GPU, 0.50s total wall, 2363x
Run:  [73/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [74/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [75/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.551032ms GPU, 0.565723ms CPU, 0.18s total GPU, 0.21s total wall, 322x 
Pass: Batch: 0.546408ms GPU, 0.52s total GPU, 0.52s total wall, 949x
Run:  [76/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.406473ms GPU, 0.421093ms CPU, 0.13s total GPU, 0.16s total wall, 310x 
Pass: Batch: 0.402427ms GPU, 0.51s total GPU, 0.51s total wall, 1278x
Run:  [77/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.301056ms GPU, 0.316332ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.296856ms GPU, 0.51s total GPU, 0.51s total wall, 1732x
Run:  [78/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.547884ms GPU, 0.562557ms CPU, 0.17s total GPU, 0.20s total wall, 302x 
Pass: Batch: 0.543562ms GPU, 0.52s total GPU, 0.52s total wall, 952x
Run:  [79/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.406515ms GPU, 0.421124ms CPU, 0.12s total GPU, 0.16s total wall, 304x 
Pass: Batch: 0.402434ms GPU, 0.51s total GPU, 0.51s total wall, 1279x
Run:  [80/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.301056ms GPU, 0.316365ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.296847ms GPU, 0.51s total GPU, 0.51s total wall, 1728x
Run:  [81/527] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.222634ms GPU, 1.237270ms CPU, 0.41s total GPU, 0.44s total wall, 334x 
Pass: Batch: 1.220703ms GPU, 0.52s total GPU, 0.52s total wall, 429x
Run:  [82/527] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.877426ms GPU, 0.892062ms CPU, 0.36s total GPU, 0.40s total wall, 408x 
Pass: Batch: 0.874861ms GPU, 0.52s total GPU, 0.52s total wall, 597x
Run:  [83/527] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [84/527] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000818ms GPU, 0.014168ms CPU, 0.00s total GPU, 0.05s total wall, 528x 
Pass: Batch: 0.000029ms GPU, 1.48s total GPU, 1.48s total wall, 51295806x
Skip: N/A
Run:  [85/527] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.612345ms GPU, 1.626996ms CPU, 0.49s total GPU, 0.53s total wall, 306x 
Pass: Batch: 1.611140ms GPU, 0.52s total GPU, 0.52s total wall, 325x
Run:  [86/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [87/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.301894ms GPU, 0.316632ms CPU, 0.09s total GPU, 0.12s total wall, 304x 
Pass: Batch: 0.297748ms GPU, 0.51s total GPU, 0.51s total wall, 1720x
Run:  [88/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [89/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [90/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.298432ms GPU, 1.313589ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.296267ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [91/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.165763ms GPU, 1.180499ms CPU, 0.37s total GPU, 0.41s total wall, 320x 
Pass: Batch: 1.162713ms GPU, 0.52s total GPU, 0.52s total wall, 450x
Run:  [92/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.418013ms GPU, 2.432703ms CPU, 0.81s total GPU, 0.85s total wall, 336x 
Pass: Batch: 2.415653ms GPU, 0.81s total GPU, 0.81s total wall, 336x
Run:  [93/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.156364ms GPU, 1.171033ms CPU, 0.35s total GPU, 0.38s total wall, 304x 
Pass: Batch: 1.153344ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [94/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.070004ms GPU, 1.084652ms CPU, 0.39s total GPU, 0.43s total wall, 364x 
Pass: Batch: 1.065925ms GPU, 0.52s total GPU, 0.52s total wall, 488x
Run:  [95/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.079251ms GPU, 2.093916ms CPU, 1.06s total GPU, 1.11s total wall, 510x 
Pass: Batch: 2.076574ms GPU, 1.06s total GPU, 1.06s total wall, 510x
Run:  [96/527] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.650746ms GPU, 5.665465ms CPU, 1.79s total GPU, 1.82s total wall, 316x 
Pass: Batch: 5.648283ms GPU, 1.78s total GPU, 1.78s total wall, 316x
Run:  [97/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.040969ms GPU, 6.055716ms CPU, 2.05s total GPU, 2.09s total wall, 340x 
Pass: Batch: 6.038844ms GPU, 2.05s total GPU, 2.05s total wall, 340x
Run:  [98/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.041560ms GPU, 6.058031ms CPU, 2.28s total GPU, 2.32s total wall, 378x 
Pass: Batch: 6.038839ms GPU, 2.28s total GPU, 2.28s total wall, 378x
Run:  [99/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.905345ms GPU, 9.921794ms CPU, 3.23s total GPU, 3.26s total wall, 326x 
Pass: Batch: 9.902894ms GPU, 3.23s total GPU, 3.23s total wall, 326x
Run:  [100/527] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.083666ms GPU, 3.100007ms CPU, 1.04s total GPU, 1.07s total wall, 336x 
Pass: Batch: 3.080963ms GPU, 1.04s total GPU, 1.04s total wall, 336x
Run:  [101/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.276902ms GPU, 3.293248ms CPU, 1.06s total GPU, 1.10s total wall, 324x 
Pass: Batch: 3.274161ms GPU, 1.06s total GPU, 1.06s total wall, 324x
Run:  [102/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.468845ms GPU, 3.485151ms CPU, 2.11s total GPU, 2.17s total wall, 608x 
Pass: Batch: 3.466099ms GPU, 2.11s total GPU, 2.11s total wall, 608x
Run:  [103/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.806978ms GPU, 3.823347ms CPU, 2.24s total GPU, 2.30s total wall, 588x 
Pass: Batch: 3.804383ms GPU, 2.24s total GPU, 2.24s total wall, 588x
Run:  [104/527] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.752886ms GPU, 3.769246ms CPU, 1.56s total GPU, 1.61s total wall, 416x 
Pass: Batch: 3.750356ms GPU, 1.56s total GPU, 1.56s total wall, 416x
Run:  [105/527] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.753132ms GPU, 3.769378ms CPU, 1.28s total GPU, 1.32s total wall, 342x 
Pass: Batch: 3.750523ms GPU, 1.28s total GPU, 1.28s total wall, 342x
Run:  [106/527] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.161010ms GPU, 5.177212ms CPU, 1.60s total GPU, 1.63s total wall, 310x 
Pass: Batch: 5.158139ms GPU, 1.60s total GPU, 1.60s total wall, 310x
Run:  [107/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.962622ms GPU, 4.978767ms CPU, 2.06s total GPU, 2.11s total wall, 416x 
Pass: Batch: 4.959845ms GPU, 2.06s total GPU, 2.06s total wall, 416x
Run:  [108/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.579049ms GPU, 3.595282ms CPU, 1.82s total GPU, 1.87s total wall, 508x 
Pass: Batch: 3.576225ms GPU, 1.82s total GPU, 1.82s total wall, 508x
Run:  [109/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.213428ms GPU, 3.229638ms CPU, 1.18s total GPU, 1.21s total wall, 366x 
Pass: Batch: 3.210805ms GPU, 1.18s total GPU, 1.18s total wall, 366x
Run:  [110/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.156534ms GPU, 5.172903ms CPU, 1.93s total GPU, 1.97s total wall, 374x 
Pass: Batch: 5.154039ms GPU, 1.93s total GPU, 1.93s total wall, 374x
Run:  [111/527] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.798038ms GPU, 4.814308ms CPU, 2.07s total GPU, 2.12s total wall, 432x 
Pass: Batch: 4.795382ms GPU, 2.07s total GPU, 2.07s total wall, 432x
Run:  [112/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.980197ms GPU, 6.996530ms CPU, 2.61s total GPU, 2.65s total wall, 374x 
Pass: Batch: 6.977416ms GPU, 2.61s total GPU, 2.61s total wall, 374x
Run:  [113/527] bench_math [Device=0 Op=asin Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.128721ms GPU, 8.145043ms CPU, 3.46s total GPU, 3.51s total wall, 426x 
Pass: Batch: 8.126224ms GPU, 3.46s total GPU, 3.46s total wall, 426x
Run:  [114/527] bench_math [Device=0 Op=acos Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.886480ms GPU, 8.902877ms CPU, 2.75s total GPU, 2.79s total wall, 310x 
Pass: Batch: 8.884164ms GPU, 2.75s total GPU, 2.75s total wall, 310x
Run:  [115/527] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.034608ms GPU, 16.051014ms CPU, 6.86s total GPU, 6.91s total wall, 428x 
Pass: Batch: 16.031466ms GPU, 6.86s total GPU, 6.86s total wall, 428x
Run:  [116/527] bench_math [Device=0 Op=powi Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.233742ms GPU, 16.250298ms CPU, 5.52s total GPU, 5.56s total wall, 340x 
Pass: Batch: 16.230195ms GPU, 5.52s total GPU, 5.52s total wall, 340x
Run:  [117/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.579709ms GPU, 2.596020ms CPU, 0.78s total GPU, 0.81s total wall, 302x 
Pass: Batch: 2.576899ms GPU, 0.78s total GPU, 0.78s total wall, 302x
Run:  [118/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.148240ms GPU, 3.164530ms CPU, 1.11s total GPU, 1.15s total wall, 352x 
Pass: Batch: 3.145565ms GPU, 1.11s total GPU, 1.11s total wall, 352x
Run:  [119/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.851381ms GPU, 2.867682ms CPU, 1.09s total GPU, 1.13s total wall, 382x 
Pass: Batch: 2.849449ms GPU, 1.09s total GPU, 1.09s total wall, 382x
Run:  [120/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.263524ms GPU, 2.279803ms CPU, 0.97s total GPU, 1.01s total wall, 428x 
Pass: Batch: 2.261274ms GPU, 0.97s total GPU, 0.97s total wall, 428x
Run:  [121/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.195813ms GPU, 4.212121ms CPU, 1.33s total GPU, 1.36s total wall, 316x 
Pass: Batch: 4.193471ms GPU, 1.33s total GPU, 1.33s total wall, 316x
Run:  [122/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.956634ms GPU, 4.972944ms CPU, 1.93s total GPU, 1.97s total wall, 390x 
Pass: Batch: 4.954304ms GPU, 1.93s total GPU, 1.93s total wall, 390x
Run:  [123/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.218658ms GPU, 4.235037ms CPU, 1.63s total GPU, 1.67s total wall, 386x 
Pass: Batch: 4.216333ms GPU, 1.63s total GPU, 1.63s total wall, 386x
Run:  [124/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.981443ms GPU, 4.997676ms CPU, 2.94s total GPU, 3.00s total wall, 590x 
Pass: Batch: 4.979094ms GPU, 2.94s total GPU, 2.94s total wall, 590x
Run:  [125/527] bench_math [Device=0 Op=norm Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.860198ms GPU, 5.876515ms CPU, 1.86s total GPU, 1.90s total wall, 318x 
Pass: Batch: 5.857605ms GPU, 1.86s total GPU, 1.86s total wall, 318x
Run:  [126/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.468355ms GPU, 5.484700ms CPU, 3.25s total GPU, 3.31s total wall, 594x 
Pass: Batch: 5.465102ms GPU, 3.25s total GPU, 3.25s total wall, 594x
Run:  [127/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.906285ms GPU, 1.922640ms CPU, 0.60s total GPU, 0.63s total wall, 314x 
Pass: Batch: 1.903587ms GPU, 0.60s total GPU, 0.60s total wall, 314x
Run:  [128/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.992397ms GPU, 4.008733ms CPU, 1.62s total GPU, 1.66s total wall, 406x 
Pass: Batch: 3.989153ms GPU, 1.62s total GPU, 1.62s total wall, 406x
Run:  [129/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.189472ms GPU, 7.205773ms CPU, 2.21s total GPU, 2.25s total wall, 308x 
Pass: Batch: 7.186538ms GPU, 2.21s total GPU, 2.21s total wall, 308x
Run:  [130/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.315885ms GPU, 12.332283ms CPU, 5.30s total GPU, 5.34s total wall, 430x 
Pass: Batch: 12.314133ms GPU, 5.30s total GPU, 5.30s total wall, 430x
Run:  [131/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.856829ms GPU, 7.873252ms CPU, 2.55s total GPU, 2.58s total wall, 324x 
Pass: Batch: 7.853814ms GPU, 2.54s total GPU, 2.54s total wall, 324x
Run:  [132/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.858674ms GPU, 7.875033ms CPU, 2.88s total GPU, 2.92s total wall, 366x 
Pass: Batch: 7.855837ms GPU, 2.88s total GPU, 2.88s total wall, 366x
Run:  [133/527] bench_math [Device=0 Op=erf Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.741096ms GPU, 8.757466ms CPU, 2.71s total GPU, 2.74s total wall, 310x 
Pass: Batch: 8.738430ms GPU, 2.71s total GPU, 2.71s total wall, 310x
Run:  [134/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.873297ms GPU, 11.889702ms CPU, 4.99s total GPU, 5.03s total wall, 420x 
Pass: Batch: 11.870535ms GPU, 4.99s total GPU, 4.99s total wall, 420x
Run:  [135/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.885326ms GPU, 7.901633ms CPU, 2.43s total GPU, 2.46s total wall, 308x 
Pass: Batch: 7.882669ms GPU, 2.43s total GPU, 2.43s total wall, 308x
Run:  [136/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.493262ms GPU, 9.509570ms CPU, 3.21s total GPU, 3.24s total wall, 338x 
Pass: Batch: 9.490035ms GPU, 3.21s total GPU, 3.21s total wall, 338x
Run:  [137/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.065744ms GPU, 10.082022ms CPU, 4.27s total GPU, 4.31s total wall, 424x 
Pass: Batch: 10.062896ms GPU, 4.27s total GPU, 4.27s total wall, 424x
Run:  [138/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.981280ms GPU, 13.997601ms CPU, 7.91s total GPU, 7.97s total wall, 566x 
Pass: Batch: 13.978329ms GPU, 7.91s total GPU, 7.91s total wall, 566x
Run:  [139/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.836400ms GPU, 10.852742ms CPU, 3.71s total GPU, 3.74s total wall, 342x 
Pass: Batch: 10.833450ms GPU, 3.71s total GPU, 3.71s total wall, 342x
Run:  [140/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.371037ms GPU, 13.387454ms CPU, 4.60s total GPU, 4.64s total wall, 344x 
Pass: Batch: 13.368120ms GPU, 4.60s total GPU, 4.60s total wall, 344x
Run:  [141/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.008764ms GPU, 6.025261ms CPU, 2.99s total GPU, 3.05s total wall, 498x 
Pass: Batch: 6.006257ms GPU, 2.99s total GPU, 2.99s total wall, 498x
Run:  [142/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.852112ms GPU, 3.868301ms CPU, 1.88s total GPU, 1.93s total wall, 488x 
Pass: Batch: 3.849271ms GPU, 1.88s total GPU, 1.88s total wall, 488x
Run:  [143/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.027593ms GPU, 4.043819ms CPU, 1.39s total GPU, 1.43s total wall, 346x 
Pass: Batch: 4.024826ms GPU, 1.39s total GPU, 1.39s total wall, 346x
Run:  [144/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.246673ms GPU, 4.262878ms CPU, 1.29s total GPU, 1.32s total wall, 304x 
Pass: Batch: 4.243725ms GPU, 1.29s total GPU, 1.29s total wall, 304x
Run:  [145/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.245494ms GPU, 4.261712ms CPU, 1.66s total GPU, 1.71s total wall, 392x 
Pass: Batch: 4.242651ms GPU, 1.66s total GPU, 1.66s total wall, 392x
Run:  [146/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.968250ms GPU, 12.984647ms CPU, 6.25s total GPU, 6.30s total wall, 482x 
Pass: Batch: 12.966077ms GPU, 6.25s total GPU, 6.25s total wall, 482x
Run:  [147/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.449607ms GPU, 13.466059ms CPU, 4.73s total GPU, 4.77s total wall, 352x 
Pass: Batch: 13.446930ms GPU, 4.73s total GPU, 4.73s total wall, 352x
Run:  [148/527] bench_math [Device=0 Op=jn Domain=Narrow Method=Native_FP64]
Pass: Cold: 55.228552ms GPU, 55.245685ms CPU, 15.02s total GPU, 15.05s total wall, 272x 
Pass: Batch: 55.225118ms GPU, 15.02s total GPU, 15.02s total wall, 272x
Run:  [149/527] bench_math [Device=0 Op=yn Domain=Narrow Method=Native_FP64]
Pass: Cold: 29.867883ms GPU, 29.884618ms CPU, 14.96s total GPU, 15.02s total wall, 501x 
Pass: Batch: 29.866079ms GPU, 14.96s total GPU, 14.96s total wall, 501x
Run:  [150/527] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 5.868700ms GPU, 5.885085ms CPU, 2.72s total GPU, 2.77s total wall, 464x 
Pass: Batch: 5.865554ms GPU, 2.72s total GPU, 2.72s total wall, 464x
Run:  [151/527] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.250153ms GPU, 6.266379ms CPU, 2.33s total GPU, 2.36s total wall, 372x 
Pass: Batch: 6.247928ms GPU, 2.32s total GPU, 2.32s total wall, 372x
Run:  [152/527] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.250159ms GPU, 6.266337ms CPU, 2.71s total GPU, 2.75s total wall, 434x 
Pass: Batch: 6.247620ms GPU, 2.71s total GPU, 2.71s total wall, 434x
Run:  [153/527] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 10.137453ms GPU, 10.153711ms CPU, 3.59s total GPU, 3.62s total wall, 354x 
Pass: Batch: 10.135679ms GPU, 3.59s total GPU, 3.59s total wall, 354x
Run:  [154/527] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 3.286903ms GPU, 3.303223ms CPU, 0.93s total GPU, 0.95s total wall, 282x 
Pass: Batch: 3.283845ms GPU, 0.93s total GPU, 0.93s total wall, 282x
Run:  [155/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.478938ms GPU, 3.495185ms CPU, 1.06s total GPU, 1.09s total wall, 306x 
Pass: Batch: 3.476186ms GPU, 1.06s total GPU, 1.06s total wall, 306x
Run:  [156/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.668413ms GPU, 3.684651ms CPU, 1.44s total GPU, 1.47s total wall, 392x 
Pass: Batch: 3.665672ms GPU, 1.44s total GPU, 1.44s total wall, 392x
Run:  [157/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 4.401352ms GPU, 4.417606ms CPU, 1.34s total GPU, 1.37s total wall, 304x 
Pass: Batch: 4.398131ms GPU, 1.34s total GPU, 1.34s total wall, 304x
Run:  [158/527] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.999976ms GPU, 4.016107ms CPU, 1.32s total GPU, 1.35s total wall, 330x 
Pass: Batch: 3.998301ms GPU, 1.32s total GPU, 1.32s total wall, 330x
Run:  [159/527] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.999641ms GPU, 4.015827ms CPU, 1.23s total GPU, 1.26s total wall, 308x 
Pass: Batch: 3.997174ms GPU, 1.23s total GPU, 1.23s total wall, 308x
Run:  [160/527] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 6.716653ms GPU, 6.731326ms CPU, 2.24s total GPU, 2.27s total wall, 334x 
Pass: Batch: 6.714610ms GPU, 2.24s total GPU, 2.24s total wall, 334x
Run:  [161/527] bench_math [Device=0 Op=sincos Domain=Wide Method=Native_FP64]
Pass: Cold: 5.164144ms GPU, 5.178756ms CPU, 1.93s total GPU, 1.97s total wall, 374x 
Pass: Batch: 5.162351ms GPU, 1.93s total GPU, 1.93s total wall, 374x
Run:  [162/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=Native_FP64]
Pass: Cold: 3.761934ms GPU, 3.778163ms CPU, 1.35s total GPU, 1.38s total wall, 358x 
Pass: Batch: 3.759250ms GPU, 1.35s total GPU, 1.35s total wall, 358x
Run:  [163/527] bench_math [Device=0 Op=cospi Domain=Wide Method=Native_FP64]
Pass: Cold: 3.387511ms GPU, 3.403800ms CPU, 1.04s total GPU, 1.07s total wall, 308x 
Pass: Batch: 3.384693ms GPU, 1.04s total GPU, 1.04s total wall, 308x
Run:  [164/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=Native_FP64]
Pass: Cold: 5.357575ms GPU, 5.373768ms CPU, 2.53s total GPU, 2.57s total wall, 472x 
Pass: Batch: 5.356095ms GPU, 2.53s total GPU, 2.53s total wall, 472x
Run:  [165/527] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.720430ms GPU, 5.736592ms CPU, 2.51s total GPU, 2.55s total wall, 438x 
Pass: Batch: 5.717474ms GPU, 2.50s total GPU, 2.50s total wall, 438x
Run:  [166/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 7.193824ms GPU, 7.210153ms CPU, 2.65s total GPU, 2.68s total wall, 368x 
Pass: Batch: 7.191421ms GPU, 2.65s total GPU, 2.65s total wall, 368x
Run:  [167/527] bench_math [Device=0 Op=asin Domain=Wide Method=Native_FP64]
Pass: Cold: 8.345905ms GPU, 8.362208ms CPU, 3.77s total GPU, 3.81s total wall, 452x 
Pass: Batch: 8.343951ms GPU, 3.77s total GPU, 3.77s total wall, 452x
Run:  [168/527] bench_math [Device=0 Op=acos Domain=Wide Method=Native_FP64]
Pass: Cold: 9.116756ms GPU, 9.133025ms CPU, 3.57s total GPU, 3.61s total wall, 392x 
Pass: Batch: 9.115134ms GPU, 3.57s total GPU, 3.57s total wall, 392x
Run:  [169/527] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 16.242852ms GPU, 16.259201ms CPU, 6.43s total GPU, 6.47s total wall, 396x 
Pass: Batch: 16.244896ms GPU, 6.43s total GPU, 6.43s total wall, 396x
Run:  [170/527] bench_math [Device=0 Op=powi Domain=Wide Method=Native_FP64]
Pass: Cold: 16.437637ms GPU, 16.454038ms CPU, 5.98s total GPU, 6.02s total wall, 364x 
Pass: Batch: 16.437408ms GPU, 5.98s total GPU, 5.98s total wall, 364x
Run:  [171/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.791409ms GPU, 2.807600ms CPU, 1.10s total GPU, 1.14s total wall, 394x 
Pass: Batch: 2.788677ms GPU, 1.10s total GPU, 1.10s total wall, 394x
Run:  [172/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 3.361196ms GPU, 3.377377ms CPU, 1.20s total GPU, 1.24s total wall, 358x 
Pass: Batch: 3.358952ms GPU, 1.20s total GPU, 1.20s total wall, 358x
Run:  [173/527] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 3.058033ms GPU, 3.074180ms CPU, 1.08s total GPU, 1.11s total wall, 352x 
Pass: Batch: 3.055430ms GPU, 1.08s total GPU, 1.08s total wall, 352x
Run:  [174/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.473597ms GPU, 2.489793ms CPU, 0.83s total GPU, 0.86s total wall, 334x 
Pass: Batch: 2.471314ms GPU, 0.83s total GPU, 0.83s total wall, 334x
Run:  [175/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 4.402663ms GPU, 4.418904ms CPU, 1.61s total GPU, 1.65s total wall, 366x 
Pass: Batch: 4.400469ms GPU, 1.61s total GPU, 1.61s total wall, 366x
Run:  [176/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 5.164251ms GPU, 5.180461ms CPU, 3.18s total GPU, 3.24s total wall, 616x 
Pass: Batch: 5.162035ms GPU, 3.18s total GPU, 3.18s total wall, 616x
Run:  [177/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 4.413696ms GPU, 4.429880ms CPU, 1.65s total GPU, 1.69s total wall, 374x 
Pass: Batch: 4.411578ms GPU, 1.65s total GPU, 1.65s total wall, 374x
Run:  [178/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 5.177116ms GPU, 5.193294ms CPU, 1.58s total GPU, 1.61s total wall, 306x 
Pass: Batch: 5.175708ms GPU, 1.58s total GPU, 1.58s total wall, 306x
Run:  [179/527] bench_math [Device=0 Op=norm Domain=Wide Method=Native_FP64]
Pass: Cold: 6.060153ms GPU, 6.076367ms CPU, 3.22s total GPU, 3.27s total wall, 532x 
Pass: Batch: 6.058860ms GPU, 3.22s total GPU, 3.22s total wall, 532x
Run:  [180/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=Native_FP64]
Pass: Cold: 5.673110ms GPU, 5.689443ms CPU, 1.71s total GPU, 1.74s total wall, 302x 
Pass: Batch: 5.670603ms GPU, 1.71s total GPU, 1.71s total wall, 302x
Run:  [181/527] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.708270ms GPU, 7.724568ms CPU, 2.37s total GPU, 2.40s total wall, 308x 
Pass: Batch: 7.706139ms GPU, 2.37s total GPU, 2.37s total wall, 308x
Run:  [182/527] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 4.197565ms GPU, 4.213915ms CPU, 1.39s total GPU, 1.42s total wall, 330x 
Pass: Batch: 4.195344ms GPU, 1.38s total GPU, 1.38s total wall, 330x
Run:  [183/527] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.408973ms GPU, 7.425236ms CPU, 3.17s total GPU, 3.21s total wall, 428x 
Pass: Batch: 7.405817ms GPU, 3.17s total GPU, 3.17s total wall, 428x
Run:  [184/527] bench_math [Device=0 Op=asinh Domain=Wide Method=Native_FP64]
Pass: Cold: 12.533163ms GPU, 12.549457ms CPU, 4.24s total GPU, 4.27s total wall, 338x 
Pass: Batch: 12.531915ms GPU, 4.24s total GPU, 4.24s total wall, 338x
Run:  [185/527] bench_math [Device=0 Op=acosh Domain=Wide Method=Native_FP64]
Pass: Cold: 12.136363ms GPU, 12.152662ms CPU, 4.00s total GPU, 4.04s total wall, 330x 
Pass: Batch: 12.134897ms GPU, 4.00s total GPU, 4.00s total wall, 330x
Run:  [186/527] bench_math [Device=0 Op=atanh Domain=Wide Method=Native_FP64]
Pass: Cold: 8.073167ms GPU, 8.089479ms CPU, 2.63s total GPU, 2.66s total wall, 326x 
Pass: Batch: 8.072000ms GPU, 2.63s total GPU, 2.63s total wall, 326x
Run:  [187/527] bench_math [Device=0 Op=erf Domain=Wide Method=Native_FP64]
Pass: Cold: 8.944654ms GPU, 8.960920ms CPU, 3.74s total GPU, 3.78s total wall, 418x 
Pass: Batch: 8.941936ms GPU, 3.74s total GPU, 3.74s total wall, 418x
Run:  [188/527] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 12.080660ms GPU, 12.096931ms CPU, 4.54s total GPU, 4.58s total wall, 376x 
Pass: Batch: 12.079373ms GPU, 4.54s total GPU, 4.54s total wall, 376x
Run:  [189/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=Native_FP64]
Pass: Cold: 14.504740ms GPU, 14.521116ms CPU, 5.25s total GPU, 5.28s total wall, 362x 
Pass: Batch: 14.503959ms GPU, 5.25s total GPU, 5.25s total wall, 362x
Run:  [190/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 9.700294ms GPU, 9.716688ms CPU, 3.76s total GPU, 3.80s total wall, 388x 
Pass: Batch: 9.699909ms GPU, 3.76s total GPU, 3.76s total wall, 388x
Run:  [191/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=Native_FP64]
Pass: Cold: 10.277223ms GPU, 10.291978ms CPU, 3.27s total GPU, 3.30s total wall, 318x 
Pass: Batch: 10.276945ms GPU, 3.27s total GPU, 3.27s total wall, 318x
Run:  [192/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=Native_FP64]
Pass: Cold: 14.188655ms GPU, 14.203446ms CPU, 4.91s total GPU, 4.94s total wall, 346x 
Pass: Batch: 14.187748ms GPU, 4.91s total GPU, 4.91s total wall, 346x
Run:  [193/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 11.043354ms GPU, 11.058129ms CPU, 4.24s total GPU, 4.28s total wall, 384x 
Pass: Batch: 11.041088ms GPU, 4.24s total GPU, 4.24s total wall, 384x
Run:  [194/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 32.007831ms GPU, 32.024570ms CPU, 13.64s total GPU, 13.68s total wall, 426x 
Pass: Batch: 32.010709ms GPU, 13.64s total GPU, 13.64s total wall, 426x
Run:  [195/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 54.044742ms GPU, 54.061546ms CPU, 15.02s total GPU, 15.05s total wall, 278x 
Pass: Batch: 54.047806ms GPU, 15.03s total GPU, 15.03s total wall, 278x
Run:  [196/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=Native_FP64]
Pass: Cold: 12.467711ms GPU, 12.483973ms CPU, 4.39s total GPU, 4.42s total wall, 352x 
Pass: Batch: 12.465597ms GPU, 4.39s total GPU, 4.39s total wall, 352x
Run:  [197/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=Native_FP64]
Pass: Cold: 12.606665ms GPU, 12.623040ms CPU, 3.81s total GPU, 3.84s total wall, 302x 
Pass: Batch: 12.605898ms GPU, 3.81s total GPU, 3.81s total wall, 302x
Run:  [198/527] bench_math [Device=0 Op=j0 Domain=Wide Method=Native_FP64]
Pass: Cold: 19.667594ms GPU, 19.684017ms CPU, 6.41s total GPU, 6.44s total wall, 326x 
Pass: Batch: 19.670603ms GPU, 6.41s total GPU, 6.41s total wall, 326x
Run:  [199/527] bench_math [Device=0 Op=j1 Domain=Wide Method=Native_FP64]
Pass: Cold: 19.862284ms GPU, 19.878695ms CPU, 7.55s total GPU, 7.58s total wall, 380x 
Pass: Batch: 19.865513ms GPU, 7.55s total GPU, 7.55s total wall, 380x
Run:  [200/527] bench_math [Device=0 Op=y0 Domain=Wide Method=Native_FP64]
Pass: Cold: 27.169176ms GPU, 27.185656ms CPU, 9.78s total GPU, 9.82s total wall, 360x 
Pass: Batch: 27.166732ms GPU, 9.78s total GPU, 9.78s total wall, 360x
Run:  [201/527] bench_math [Device=0 Op=y1 Domain=Wide Method=Native_FP64]
Pass: Cold: 29.666719ms GPU, 29.683479ms CPU, 13.29s total GPU, 13.33s total wall, 448x 
Pass: Batch: 29.663707ms GPU, 13.29s total GPU, 13.29s total wall, 448x
Run:  [202/527] bench_math [Device=0 Op=jn Domain=Wide Method=Native_FP64]
Pass: Cold: 90.539334ms GPU, 90.556713ms CPU, 15.03s total GPU, 15.05s total wall, 166x 
Pass: Batch: 90.551265ms GPU, 15.03s total GPU, 15.03s total wall, 166x
Run:  [203/527] bench_math [Device=0 Op=yn Domain=Wide Method=Native_FP64]
Pass: Cold: 60.696914ms GPU, 60.713819ms CPU, 14.99s total GPU, 15.02s total wall, 247x 
Pass: Batch: 60.697944ms GPU, 14.99s total GPU, 14.99s total wall, 247x
Run:  [204/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.707707ms GPU, 2.724169ms CPU, 1.40s total GPU, 1.47s total wall, 518x 
Pass: Batch: 2.707529ms GPU, 1.40s total GPU, 1.40s total wall, 518x
Run:  [205/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.836813ms GPU, 2.853293ms CPU, 1.06s total GPU, 1.11s total wall, 374x 
Pass: Batch: 2.834747ms GPU, 1.06s total GPU, 1.06s total wall, 374x
Run:  [206/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.912025ms GPU, 2.928453ms CPU, 1.23s total GPU, 1.28s total wall, 422x 
Pass: Batch: 2.910232ms GPU, 1.23s total GPU, 1.23s total wall, 422x
Run:  [207/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.313975ms GPU, 3.330202ms CPU, 1.34s total GPU, 1.39s total wall, 404x 
Pass: Batch: 3.311530ms GPU, 1.34s total GPU, 1.34s total wall, 404x
Run:  [208/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.834524ms GPU, 1.850561ms CPU, 0.57s total GPU, 0.61s total wall, 312x 
Pass: Batch: 1.834929ms GPU, 0.57s total GPU, 0.57s total wall, 312x
Run:  [209/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.949455ms GPU, 1.965441ms CPU, 0.73s total GPU, 0.77s total wall, 374x 
Pass: Batch: 1.949767ms GPU, 0.73s total GPU, 0.73s total wall, 374x
Run:  [210/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.916328ms GPU, 1.932508ms CPU, 0.68s total GPU, 0.72s total wall, 356x 
Pass: Batch: 1.916364ms GPU, 0.68s total GPU, 0.68s total wall, 356x
Run:  [211/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.084850ms GPU, 2.101112ms CPU, 0.77s total GPU, 0.82s total wall, 368x 
Pass: Batch: 2.084132ms GPU, 0.77s total GPU, 0.77s total wall, 368x
Run:  [212/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.914670ms GPU, 1.930792ms CPU, 0.67s total GPU, 0.72s total wall, 352x 
Pass: Batch: 1.913257ms GPU, 0.67s total GPU, 0.67s total wall, 352x
Run:  [213/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.831704ms GPU, 1.847808ms CPU, 0.70s total GPU, 0.74s total wall, 380x 
Pass: Batch: 1.831031ms GPU, 0.70s total GPU, 0.70s total wall, 380x
Run:  [214/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.541269ms GPU, 2.557460ms CPU, 0.86s total GPU, 0.91s total wall, 340x 
Pass: Batch: 2.537231ms GPU, 0.86s total GPU, 0.86s total wall, 340x
Run:  [215/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.693563ms GPU, 2.709897ms CPU, 1.08s total GPU, 1.13s total wall, 402x 
Pass: Batch: 2.691401ms GPU, 1.08s total GPU, 1.08s total wall, 402x
Run:  [216/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.952203ms GPU, 1.968453ms CPU, 0.68s total GPU, 0.72s total wall, 348x 
Pass: Batch: 1.950758ms GPU, 0.68s total GPU, 0.68s total wall, 348x
Run:  [217/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.038959ms GPU, 2.053540ms CPU, 0.79s total GPU, 0.83s total wall, 386x 
Pass: Batch: 2.038113ms GPU, 0.79s total GPU, 0.79s total wall, 386x
Run:  [218/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.873212ms GPU, 2.889509ms CPU, 1.39s total GPU, 1.45s total wall, 484x 
Pass: Batch: 2.871613ms GPU, 1.39s total GPU, 1.39s total wall, 484x
Run:  [219/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.442342ms GPU, 2.458596ms CPU, 1.18s total GPU, 1.24s total wall, 482x 
Pass: Batch: 2.440258ms GPU, 1.18s total GPU, 1.18s total wall, 482x
Run:  [220/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.564189ms GPU, 2.580423ms CPU, 1.01s total GPU, 1.06s total wall, 394x 
Pass: Batch: 2.563233ms GPU, 1.01s total GPU, 1.01s total wall, 394x
Run:  [221/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.937056ms GPU, 4.953182ms CPU, 2.84s total GPU, 2.91s total wall, 576x 
Pass: Batch: 4.935214ms GPU, 2.84s total GPU, 2.84s total wall, 576x
Run:  [222/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.550436ms GPU, 4.566637ms CPU, 1.42s total GPU, 1.46s total wall, 312x 
Pass: Batch: 4.548139ms GPU, 1.42s total GPU, 1.42s total wall, 312x
Run:  [223/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.029834ms GPU, 7.046193ms CPU, 5.31s total GPU, 5.40s total wall, 756x 
Pass: Batch: 7.024141ms GPU, 5.31s total GPU, 5.31s total wall, 756x
Run:  [224/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.464733ms GPU, 1.480778ms CPU, 0.60s total GPU, 0.65s total wall, 410x 
Pass: Batch: 1.463776ms GPU, 0.60s total GPU, 0.60s total wall, 410x
Run:  [225/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.229032ms GPU, 1.245183ms CPU, 0.41s total GPU, 0.44s total wall, 330x 
Pass: Batch: 1.225464ms GPU, 0.52s total GPU, 0.52s total wall, 427x
Run:  [226/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.509924ms GPU, 1.526149ms CPU, 0.61s total GPU, 0.65s total wall, 404x 
Pass: Batch: 1.506228ms GPU, 0.61s total GPU, 0.61s total wall, 404x
Run:  [227/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.196946ms GPU, 1.213064ms CPU, 0.61s total GPU, 0.67s total wall, 512x 
Pass: Batch: 1.193160ms GPU, 0.61s total GPU, 0.61s total wall, 512x
Run:  [228/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.538027ms GPU, 1.554192ms CPU, 0.59s total GPU, 0.63s total wall, 384x 
Pass: Batch: 1.534637ms GPU, 0.59s total GPU, 0.59s total wall, 384x
Run:  [229/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.393409ms GPU, 1.409630ms CPU, 0.52s total GPU, 0.55s total wall, 370x 
Pass: Batch: 1.389927ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [230/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.570851ms GPU, 1.586996ms CPU, 0.64s total GPU, 0.68s total wall, 408x 
Pass: Batch: 1.567305ms GPU, 0.64s total GPU, 0.64s total wall, 408x
Run:  [231/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.706203ms GPU, 1.722395ms CPU, 0.94s total GPU, 1.00s total wall, 552x 
Pass: Batch: 1.702695ms GPU, 0.94s total GPU, 0.94s total wall, 552x
Run:  [232/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.850579ms GPU, 1.866734ms CPU, 0.56s total GPU, 0.59s total wall, 300x 
Pass: Batch: 1.847320ms GPU, 0.55s total GPU, 0.55s total wall, 300x
Run:  [233/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.457979ms GPU, 1.474093ms CPU, 0.62s total GPU, 0.67s total wall, 428x 
Pass: Batch: 1.454331ms GPU, 0.62s total GPU, 0.62s total wall, 428x
Run:  [234/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.659684ms GPU, 1.675815ms CPU, 0.71s total GPU, 0.75s total wall, 426x 
Pass: Batch: 1.655976ms GPU, 0.71s total GPU, 0.71s total wall, 426x
Run:  [235/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.494672ms GPU, 1.510828ms CPU, 0.48s total GPU, 0.52s total wall, 318x 
Pass: Batch: 1.493371ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [236/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.430685ms GPU, 2.446657ms CPU, 0.76s total GPU, 0.80s total wall, 314x 
Pass: Batch: 2.428413ms GPU, 0.76s total GPU, 0.76s total wall, 314x
Run:  [237/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.803078ms GPU, 2.819350ms CPU, 0.99s total GPU, 1.04s total wall, 354x 
Pass: Batch: 2.801372ms GPU, 0.99s total GPU, 0.99s total wall, 354x
Run:  [238/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.124851ms GPU, 4.141070ms CPU, 1.93s total GPU, 1.99s total wall, 468x 
Pass: Batch: 4.121760ms GPU, 1.93s total GPU, 1.93s total wall, 468x
Run:  [239/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.739779ms GPU, 4.756124ms CPU, 1.86s total GPU, 1.91s total wall, 392x 
Pass: Batch: 4.738719ms GPU, 1.86s total GPU, 1.86s total wall, 392x
Run:  [240/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.387158ms GPU, 4.403534ms CPU, 2.09s total GPU, 2.14s total wall, 476x 
Pass: Batch: 4.384714ms GPU, 2.09s total GPU, 2.09s total wall, 476x
Run:  [241/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.010488ms GPU, 3.026910ms CPU, 1.20s total GPU, 1.26s total wall, 400x 
Pass: Batch: 3.009492ms GPU, 1.20s total GPU, 1.20s total wall, 400x
Run:  [242/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.206181ms GPU, 3.222512ms CPU, 1.16s total GPU, 1.20s total wall, 362x 
Pass: Batch: 3.204582ms GPU, 1.16s total GPU, 1.16s total wall, 362x
Run:  [243/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.627076ms GPU, 2.643281ms CPU, 0.98s total GPU, 1.03s total wall, 374x 
Pass: Batch: 2.626615ms GPU, 0.98s total GPU, 0.98s total wall, 374x
Run:  [244/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.211806ms GPU, 4.227976ms CPU, 1.51s total GPU, 1.55s total wall, 358x 
Pass: Batch: 4.206592ms GPU, 1.51s total GPU, 1.51s total wall, 358x
Run:  [245/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.426812ms GPU, 4.442999ms CPU, 1.72s total GPU, 1.76s total wall, 388x 
Pass: Batch: 4.422447ms GPU, 1.72s total GPU, 1.72s total wall, 388x
Run:  [246/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.420386ms GPU, 3.436774ms CPU, 1.24s total GPU, 1.29s total wall, 362x 
Pass: Batch: 3.417337ms GPU, 1.24s total GPU, 1.24s total wall, 362x
Run:  [247/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.394565ms GPU, 4.410880ms CPU, 1.63s total GPU, 1.67s total wall, 370x 
Pass: Batch: 4.392005ms GPU, 1.63s total GPU, 1.63s total wall, 370x
Run:  [248/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.733223ms GPU, 8.749608ms CPU, 4.80s total GPU, 4.88s total wall, 550x 
Pass: Batch: 8.733424ms GPU, 4.80s total GPU, 4.80s total wall, 550x
Run:  [249/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.730721ms GPU, 4.747035ms CPU, 2.04s total GPU, 2.10s total wall, 432x 
Pass: Batch: 4.727874ms GPU, 2.04s total GPU, 2.04s total wall, 432x
Run:  [250/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.201103ms GPU, 2.217431ms CPU, 0.72s total GPU, 0.76s total wall, 328x 
Pass: Batch: 2.198528ms GPU, 0.72s total GPU, 0.72s total wall, 328x
Run:  [251/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.452848ms GPU, 2.469111ms CPU, 1.00s total GPU, 1.04s total wall, 406x 
Pass: Batch: 2.450006ms GPU, 0.99s total GPU, 0.99s total wall, 406x
Run:  [252/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.757596ms GPU, 2.773723ms CPU, 0.94s total GPU, 0.98s total wall, 340x 
Pass: Batch: 2.755337ms GPU, 0.94s total GPU, 0.94s total wall, 340x
Run:  [253/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.212163ms GPU, 3.228288ms CPU, 1.21s total GPU, 1.26s total wall, 378x 
Pass: Batch: 3.208877ms GPU, 1.21s total GPU, 1.21s total wall, 378x
Run:  [254/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.013644ms GPU, 4.029864ms CPU, 2.10s total GPU, 2.16s total wall, 522x 
Pass: Batch: 4.011043ms GPU, 2.09s total GPU, 2.09s total wall, 522x
Run:  [255/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.099695ms GPU, 4.116146ms CPU, 1.69s total GPU, 1.74s total wall, 412x 
Pass: Batch: 4.098195ms GPU, 1.69s total GPU, 1.69s total wall, 412x
Run:  [256/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 26.157795ms GPU, 26.174528ms CPU, 8.95s total GPU, 8.98s total wall, 342x 
Pass: Batch: 26.155724ms GPU, 8.95s total GPU, 8.95s total wall, 342x
Run:  [257/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 15.626186ms GPU, 15.642577ms CPU, 10.31s total GPU, 10.39s total wall, 660x 
Pass: Batch: 15.616957ms GPU, 10.31s total GPU, 10.31s total wall, 660x
Run:  [258/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.665690ms GPU, 3.682003ms CPU, 1.62s total GPU, 1.68s total wall, 442x 
Pass: Batch: 3.661229ms GPU, 1.62s total GPU, 1.62s total wall, 442x
Run:  [259/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.898124ms GPU, 3.914447ms CPU, 1.82s total GPU, 1.88s total wall, 466x 
Pass: Batch: 3.896019ms GPU, 1.82s total GPU, 1.82s total wall, 466x
Run:  [260/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.975324ms GPU, 3.991745ms CPU, 2.45s total GPU, 2.52s total wall, 616x 
Pass: Batch: 3.972576ms GPU, 2.45s total GPU, 2.45s total wall, 616x
Run:  [261/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.977242ms GPU, 5.993615ms CPU, 2.14s total GPU, 2.19s total wall, 358x 
Pass: Batch: 5.975340ms GPU, 2.14s total GPU, 2.14s total wall, 358x
Run:  [262/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.093905ms GPU, 2.109887ms CPU, 0.73s total GPU, 0.77s total wall, 350x 
Pass: Batch: 2.090885ms GPU, 0.73s total GPU, 0.73s total wall, 350x
Run:  [263/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.230576ms GPU, 2.246590ms CPU, 0.68s total GPU, 0.72s total wall, 306x 
Pass: Batch: 2.227832ms GPU, 0.68s total GPU, 0.68s total wall, 306x
Run:  [264/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.179201ms GPU, 2.195231ms CPU, 0.69s total GPU, 0.72s total wall, 316x 
Pass: Batch: 2.176233ms GPU, 0.69s total GPU, 0.69s total wall, 316x
Run:  [265/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.582792ms GPU, 2.599149ms CPU, 0.98s total GPU, 1.03s total wall, 380x 
Pass: Batch: 2.578782ms GPU, 0.98s total GPU, 0.98s total wall, 380x
Run:  [266/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.265543ms GPU, 2.281888ms CPU, 0.93s total GPU, 0.99s total wall, 412x 
Pass: Batch: 2.261332ms GPU, 0.93s total GPU, 0.93s total wall, 412x
Run:  [267/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.227487ms GPU, 2.243878ms CPU, 1.21s total GPU, 1.28s total wall, 542x 
Pass: Batch: 2.223556ms GPU, 1.21s total GPU, 1.21s total wall, 542x
Run:  [268/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.150772ms GPU, 3.167191ms CPU, 1.35s total GPU, 1.41s total wall, 430x 
Pass: Batch: 3.146978ms GPU, 1.35s total GPU, 1.35s total wall, 430x
Run:  [269/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.361179ms GPU, 3.377620ms CPU, 1.36s total GPU, 1.42s total wall, 406x 
Pass: Batch: 3.356692ms GPU, 1.36s total GPU, 1.36s total wall, 406x
Run:  [270/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.237786ms GPU, 2.253959ms CPU, 0.80s total GPU, 0.85s total wall, 358x 
Pass: Batch: 2.233038ms GPU, 0.80s total GPU, 0.80s total wall, 358x
Run:  [271/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.235331ms GPU, 2.251494ms CPU, 0.75s total GPU, 0.79s total wall, 336x 
Pass: Batch: 2.230266ms GPU, 0.75s total GPU, 0.75s total wall, 336x
Run:  [272/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.290126ms GPU, 3.306505ms CPU, 1.44s total GPU, 1.50s total wall, 438x 
Pass: Batch: 3.283405ms GPU, 1.44s total GPU, 1.44s total wall, 438x
Run:  [273/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.940639ms GPU, 2.956697ms CPU, 1.17s total GPU, 1.22s total wall, 398x 
Pass: Batch: 2.937617ms GPU, 1.17s total GPU, 1.17s total wall, 398x
Run:  [274/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.108210ms GPU, 3.124539ms CPU, 1.44s total GPU, 1.50s total wall, 464x 
Pass: Batch: 3.105320ms GPU, 1.44s total GPU, 1.44s total wall, 464x
Run:  [275/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.439221ms GPU, 5.455212ms CPU, 2.13s total GPU, 2.17s total wall, 392x 
Pass: Batch: 5.436048ms GPU, 2.13s total GPU, 2.13s total wall, 392x
Run:  [276/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.959567ms GPU, 5.975724ms CPU, 2.06s total GPU, 2.10s total wall, 346x 
Pass: Batch: 5.956425ms GPU, 2.06s total GPU, 2.06s total wall, 346x
Run:  [277/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.745972ms GPU, 8.762329ms CPU, 4.01s total GPU, 4.06s total wall, 458x 
Pass: Batch: 8.746483ms GPU, 4.01s total GPU, 4.01s total wall, 458x
Run:  [278/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.640380ms GPU, 1.656398ms CPU, 0.54s total GPU, 0.58s total wall, 330x 
Pass: Batch: 1.638921ms GPU, 0.54s total GPU, 0.54s total wall, 330x
Run:  [279/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.302902ms GPU, 1.319012ms CPU, 0.50s total GPU, 0.54s total wall, 382x 
Pass: Batch: 1.298990ms GPU, 0.52s total GPU, 0.52s total wall, 402x
Run:  [280/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.589932ms GPU, 1.606087ms CPU, 0.56s total GPU, 0.59s total wall, 352x 
Pass: Batch: 1.586394ms GPU, 0.56s total GPU, 0.56s total wall, 352x
Run:  [281/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.458902ms GPU, 1.475036ms CPU, 0.45s total GPU, 0.48s total wall, 306x 
Pass: Batch: 1.455860ms GPU, 0.52s total GPU, 0.52s total wall, 359x
Run:  [282/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.740717ms GPU, 1.756815ms CPU, 0.74s total GPU, 0.78s total wall, 426x 
Pass: Batch: 1.737644ms GPU, 0.74s total GPU, 0.74s total wall, 426x
Run:  [283/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.677839ms GPU, 1.693954ms CPU, 0.53s total GPU, 0.56s total wall, 314x 
Pass: Batch: 1.674755ms GPU, 0.53s total GPU, 0.53s total wall, 314x
Run:  [284/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.880694ms GPU, 1.896901ms CPU, 0.64s total GPU, 0.68s total wall, 342x 
Pass: Batch: 1.877477ms GPU, 0.64s total GPU, 0.64s total wall, 342x
Run:  [285/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.985084ms GPU, 2.001275ms CPU, 0.61s total GPU, 0.64s total wall, 308x 
Pass: Batch: 1.981516ms GPU, 0.61s total GPU, 0.61s total wall, 308x
Run:  [286/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.180904ms GPU, 2.196988ms CPU, 0.76s total GPU, 0.79s total wall, 348x 
Pass: Batch: 2.177566ms GPU, 0.76s total GPU, 0.76s total wall, 348x
Run:  [287/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.923479ms GPU, 1.939646ms CPU, 0.73s total GPU, 0.77s total wall, 382x 
Pass: Batch: 1.919930ms GPU, 0.73s total GPU, 0.73s total wall, 382x
Run:  [288/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.130732ms GPU, 2.146885ms CPU, 0.64s total GPU, 0.67s total wall, 300x 
Pass: Batch: 2.127012ms GPU, 0.64s total GPU, 0.64s total wall, 300x
Run:  [289/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.767158ms GPU, 3.783128ms CPU, 1.50s total GPU, 1.55s total wall, 398x 
Pass: Batch: 3.764152ms GPU, 1.50s total GPU, 1.50s total wall, 398x
Run:  [290/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.766407ms GPU, 2.782517ms CPU, 1.07s total GPU, 1.12s total wall, 388x 
Pass: Batch: 2.763544ms GPU, 1.07s total GPU, 1.07s total wall, 388x
Run:  [291/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.515088ms GPU, 3.531097ms CPU, 1.28s total GPU, 1.33s total wall, 364x 
Pass: Batch: 3.511518ms GPU, 1.28s total GPU, 1.28s total wall, 364x
Run:  [292/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.899309ms GPU, 4.915569ms CPU, 2.63s total GPU, 2.69s total wall, 536x 
Pass: Batch: 4.892234ms GPU, 2.62s total GPU, 2.62s total wall, 536x
Run:  [293/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.487344ms GPU, 5.503592ms CPU, 2.40s total GPU, 2.46s total wall, 438x 
Pass: Batch: 5.483597ms GPU, 2.40s total GPU, 2.40s total wall, 438x
Run:  [294/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.461149ms GPU, 4.477442ms CPU, 1.91s total GPU, 1.96s total wall, 428x 
Pass: Batch: 4.458699ms GPU, 1.91s total GPU, 1.91s total wall, 428x
Run:  [295/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.601465ms GPU, 6.617733ms CPU, 3.53s total GPU, 3.60s total wall, 534x 
Pass: Batch: 6.598177ms GPU, 3.52s total GPU, 3.52s total wall, 534x
Run:  [296/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.132367ms GPU, 7.148609ms CPU, 3.55s total GPU, 3.61s total wall, 498x 
Pass: Batch: 7.128432ms GPU, 3.55s total GPU, 3.55s total wall, 498x
Run:  [297/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.533539ms GPU, 9.549917ms CPU, 3.95s total GPU, 4.00s total wall, 414x 
Pass: Batch: 9.526828ms GPU, 3.94s total GPU, 3.94s total wall, 414x
Run:  [298/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.263723ms GPU, 7.279895ms CPU, 2.83s total GPU, 2.87s total wall, 390x 
Pass: Batch: 7.257760ms GPU, 2.83s total GPU, 2.83s total wall, 390x
Run:  [299/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.497957ms GPU, 6.514175ms CPU, 2.61s total GPU, 2.65s total wall, 402x 
Pass: Batch: 6.492965ms GPU, 2.61s total GPU, 2.61s total wall, 402x
Run:  [300/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.201186ms GPU, 8.217464ms CPU, 2.89s total GPU, 2.93s total wall, 352x 
Pass: Batch: 8.196611ms GPU, 2.89s total GPU, 2.89s total wall, 352x
Run:  [301/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.468921ms GPU, 8.484953ms CPU, 3.17s total GPU, 3.21s total wall, 374x 
Pass: Batch: 8.462626ms GPU, 3.17s total GPU, 3.17s total wall, 374x
Run:  [302/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 21.123187ms GPU, 21.139640ms CPU, 14.91s total GPU, 15.01s total wall, 706x 
Pass: Batch: 21.108028ms GPU, 14.90s total GPU, 14.90s total wall, 706x
Run:  [303/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 25.854120ms GPU, 25.870742ms CPU, 14.94s total GPU, 15.02s total wall, 578x 
Pass: Batch: 25.837689ms GPU, 14.93s total GPU, 14.93s total wall, 578x
Run:  [304/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.900109ms GPU, 8.916218ms CPU, 3.12s total GPU, 3.15s total wall, 350x 
Pass: Batch: 8.897252ms GPU, 3.11s total GPU, 3.11s total wall, 350x
Run:  [305/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.995067ms GPU, 9.011354ms CPU, 2.81s total GPU, 2.84s total wall, 312x 
Pass: Batch: 8.991488ms GPU, 2.81s total GPU, 2.81s total wall, 312x
Run:  [306/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.871413ms GPU, 10.887824ms CPU, 6.48s total GPU, 6.56s total wall, 596x 
Pass: Batch: 10.866580ms GPU, 6.48s total GPU, 6.48s total wall, 596x
Run:  [307/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.469681ms GPU, 11.486023ms CPU, 6.77s total GPU, 6.85s total wall, 590x 
Pass: Batch: 11.468078ms GPU, 6.77s total GPU, 6.77s total wall, 590x
Run:  [308/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.795090ms GPU, 14.811627ms CPU, 9.47s total GPU, 9.55s total wall, 640x 
Pass: Batch: 14.786344ms GPU, 9.46s total GPU, 9.46s total wall, 640x
Run:  [309/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.565119ms GPU, 12.581484ms CPU, 8.09s total GPU, 8.18s total wall, 644x 
Pass: Batch: 12.561478ms GPU, 8.09s total GPU, 8.09s total wall, 644x
Run:  [310/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 71.613122ms GPU, 71.630108ms CPU, 15.04s total GPU, 15.07s total wall, 210x 
Pass: Batch: 71.595832ms GPU, 15.04s total GPU, 15.04s total wall, 210x
Run:  [311/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 39.348542ms GPU, 39.365951ms CPU, 14.95s total GPU, 15.00s total wall, 380x 
Pass: Batch: 39.328782ms GPU, 14.94s total GPU, 14.95s total wall, 380x
Run:  [312/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.708937ms GPU, 2.725202ms CPU, 0.99s total GPU, 1.03s total wall, 364x 
Pass: Batch: 2.706508ms GPU, 0.99s total GPU, 0.99s total wall, 364x
Run:  [313/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.836971ms GPU, 2.853327ms CPU, 1.27s total GPU, 1.33s total wall, 448x 
Pass: Batch: 2.833470ms GPU, 1.27s total GPU, 1.27s total wall, 448x
Run:  [314/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.910890ms GPU, 2.927183ms CPU, 1.29s total GPU, 1.35s total wall, 444x 
Pass: Batch: 2.909212ms GPU, 1.29s total GPU, 1.29s total wall, 444x
Run:  [315/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.314231ms GPU, 3.330723ms CPU, 1.35s total GPU, 1.40s total wall, 408x 
Pass: Batch: 3.312497ms GPU, 1.35s total GPU, 1.35s total wall, 408x
Run:  [316/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.830457ms GPU, 1.846548ms CPU, 0.62s total GPU, 0.66s total wall, 338x 
Pass: Batch: 1.829927ms GPU, 0.62s total GPU, 0.62s total wall, 338x
Run:  [317/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.943132ms GPU, 1.959283ms CPU, 0.69s total GPU, 0.74s total wall, 356x 
Pass: Batch: 1.943282ms GPU, 0.69s total GPU, 0.69s total wall, 356x
Run:  [318/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.917239ms GPU, 1.933414ms CPU, 0.66s total GPU, 0.70s total wall, 342x 
Pass: Batch: 1.916823ms GPU, 0.66s total GPU, 0.66s total wall, 342x
Run:  [319/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.086203ms GPU, 2.102390ms CPU, 1.10s total GPU, 1.17s total wall, 528x 
Pass: Batch: 2.084404ms GPU, 1.10s total GPU, 1.10s total wall, 528x
Run:  [320/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.918614ms GPU, 1.934717ms CPU, 0.77s total GPU, 0.82s total wall, 402x 
Pass: Batch: 1.918579ms GPU, 0.77s total GPU, 0.77s total wall, 402x
Run:  [321/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.832916ms GPU, 1.849085ms CPU, 0.68s total GPU, 0.73s total wall, 372x 
Pass: Batch: 1.832239ms GPU, 0.68s total GPU, 0.68s total wall, 372x
Run:  [322/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.538394ms GPU, 2.554874ms CPU, 1.02s total GPU, 1.07s total wall, 402x 
Pass: Batch: 2.536759ms GPU, 1.02s total GPU, 1.02s total wall, 402x
Run:  [323/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.693939ms GPU, 2.710316ms CPU, 0.98s total GPU, 1.03s total wall, 364x 
Pass: Batch: 2.691210ms GPU, 0.98s total GPU, 0.98s total wall, 364x
Run:  [324/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.953273ms GPU, 1.969363ms CPU, 0.59s total GPU, 0.62s total wall, 300x 
Pass: Batch: 1.951051ms GPU, 0.59s total GPU, 0.59s total wall, 300x
Run:  [325/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.039204ms GPU, 2.055372ms CPU, 0.80s total GPU, 0.85s total wall, 394x 
Pass: Batch: 2.037430ms GPU, 0.80s total GPU, 0.80s total wall, 394x
Run:  [326/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.872092ms GPU, 2.888354ms CPU, 1.25s total GPU, 1.31s total wall, 436x 
Pass: Batch: 2.868994ms GPU, 1.25s total GPU, 1.25s total wall, 436x
Run:  [327/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.424621ms GPU, 2.440923ms CPU, 1.01s total GPU, 1.07s total wall, 418x 
Pass: Batch: 2.422529ms GPU, 1.01s total GPU, 1.01s total wall, 418x
Run:  [328/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.566734ms GPU, 2.583149ms CPU, 1.26s total GPU, 1.33s total wall, 492x 
Pass: Batch: 2.562693ms GPU, 1.26s total GPU, 1.26s total wall, 492x
Run:  [329/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.936066ms GPU, 4.952174ms CPU, 1.74s total GPU, 1.78s total wall, 352x 
Pass: Batch: 4.934211ms GPU, 1.74s total GPU, 1.74s total wall, 352x
Run:  [330/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.549372ms GPU, 4.565554ms CPU, 1.38s total GPU, 1.42s total wall, 304x 
Pass: Batch: 4.547570ms GPU, 1.38s total GPU, 1.38s total wall, 304x
Run:  [331/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.035338ms GPU, 7.051703ms CPU, 3.77s total GPU, 3.83s total wall, 536x 
Pass: Batch: 7.036183ms GPU, 3.77s total GPU, 3.77s total wall, 536x
Run:  [332/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.465084ms GPU, 1.481126ms CPU, 0.69s total GPU, 0.75s total wall, 474x 
Pass: Batch: 1.461810ms GPU, 0.69s total GPU, 0.69s total wall, 474x
Run:  [333/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.229891ms GPU, 1.246117ms CPU, 0.43s total GPU, 0.46s total wall, 346x 
Pass: Batch: 1.226848ms GPU, 0.52s total GPU, 0.52s total wall, 427x
Run:  [334/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.509855ms GPU, 1.526086ms CPU, 0.73s total GPU, 0.78s total wall, 484x 
Pass: Batch: 1.506456ms GPU, 0.73s total GPU, 0.73s total wall, 484x
Run:  [335/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.197315ms GPU, 1.213414ms CPU, 0.44s total GPU, 0.48s total wall, 370x 
Pass: Batch: 1.193562ms GPU, 0.52s total GPU, 0.52s total wall, 439x
Run:  [336/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.538720ms GPU, 1.554961ms CPU, 0.56s total GPU, 0.60s total wall, 362x 
Pass: Batch: 1.534611ms GPU, 0.56s total GPU, 0.56s total wall, 362x
Run:  [337/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.395221ms GPU, 1.411421ms CPU, 0.52s total GPU, 0.56s total wall, 370x 
Pass: Batch: 1.391349ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [338/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.571311ms GPU, 1.587539ms CPU, 0.51s total GPU, 0.54s total wall, 322x 
Pass: Batch: 1.567529ms GPU, 0.52s total GPU, 0.52s total wall, 333x
Run:  [339/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.706097ms GPU, 1.722299ms CPU, 0.52s total GPU, 0.55s total wall, 306x 
Pass: Batch: 1.702015ms GPU, 0.52s total GPU, 0.52s total wall, 307x
Run:  [340/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.853286ms GPU, 1.869497ms CPU, 0.56s total GPU, 0.60s total wall, 304x 
Pass: Batch: 1.849233ms GPU, 0.56s total GPU, 0.56s total wall, 304x
Run:  [341/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.463600ms GPU, 1.479806ms CPU, 0.66s total GPU, 0.70s total wall, 448x 
Pass: Batch: 1.459895ms GPU, 0.65s total GPU, 0.65s total wall, 448x
Run:  [342/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.666020ms GPU, 1.682228ms CPU, 0.52s total GPU, 0.55s total wall, 310x 
Pass: Batch: 1.662345ms GPU, 0.52s total GPU, 0.52s total wall, 315x
Run:  [343/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.496108ms GPU, 1.512209ms CPU, 0.49s total GPU, 0.53s total wall, 326x 
Pass: Batch: 1.494007ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [344/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.429587ms GPU, 2.445703ms CPU, 1.41s total GPU, 1.48s total wall, 580x 
Pass: Batch: 2.426160ms GPU, 1.41s total GPU, 1.41s total wall, 580x
Run:  [345/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.803777ms GPU, 2.819844ms CPU, 1.18s total GPU, 1.23s total wall, 420x 
Pass: Batch: 2.803173ms GPU, 1.18s total GPU, 1.18s total wall, 420x
Run:  [346/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.125783ms GPU, 4.142045ms CPU, 1.69s total GPU, 1.75s total wall, 410x 
Pass: Batch: 4.122082ms GPU, 1.69s total GPU, 1.69s total wall, 410x
Run:  [347/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.739615ms GPU, 4.755910ms CPU, 1.83s total GPU, 1.88s total wall, 386x 
Pass: Batch: 4.738106ms GPU, 1.83s total GPU, 1.83s total wall, 386x
Run:  [348/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.387137ms GPU, 4.403424ms CPU, 2.44s total GPU, 2.50s total wall, 556x 
Pass: Batch: 4.382037ms GPU, 2.44s total GPU, 2.44s total wall, 556x
Run:  [349/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.008904ms GPU, 3.025125ms CPU, 1.16s total GPU, 1.21s total wall, 386x 
Pass: Batch: 3.007305ms GPU, 1.16s total GPU, 1.16s total wall, 386x
Run:  [350/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.201409ms GPU, 3.217675ms CPU, 1.82s total GPU, 1.88s total wall, 568x 
Pass: Batch: 3.199692ms GPU, 1.82s total GPU, 1.82s total wall, 568x
Run:  [351/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.625478ms GPU, 2.641649ms CPU, 0.97s total GPU, 1.01s total wall, 368x 
Pass: Batch: 2.624554ms GPU, 0.97s total GPU, 0.97s total wall, 368x
Run:  [352/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.208275ms GPU, 4.224434ms CPU, 1.59s total GPU, 1.63s total wall, 378x 
Pass: Batch: 4.200735ms GPU, 1.59s total GPU, 1.59s total wall, 378x
Run:  [353/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.426909ms GPU, 4.442954ms CPU, 1.67s total GPU, 1.71s total wall, 378x 
Pass: Batch: 4.420928ms GPU, 1.67s total GPU, 1.67s total wall, 378x
Run:  [354/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.414485ms GPU, 3.430757ms CPU, 1.39s total GPU, 1.45s total wall, 408x 
Pass: Batch: 3.414091ms GPU, 1.39s total GPU, 1.39s total wall, 408x
Run:  [355/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.382209ms GPU, 4.398388ms CPU, 2.05s total GPU, 2.10s total wall, 468x 
Pass: Batch: 4.378989ms GPU, 2.05s total GPU, 2.05s total wall, 468x
Run:  [356/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.733042ms GPU, 8.749564ms CPU, 3.98s total GPU, 4.04s total wall, 456x 
Pass: Batch: 8.732012ms GPU, 3.98s total GPU, 3.98s total wall, 456x
Run:  [357/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.737942ms GPU, 4.754217ms CPU, 1.93s total GPU, 1.99s total wall, 408x 
Pass: Batch: 4.736434ms GPU, 1.93s total GPU, 1.93s total wall, 408x
Run:  [358/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.201353ms GPU, 2.217532ms CPU, 0.72s total GPU, 0.76s total wall, 328x 
Pass: Batch: 2.198753ms GPU, 0.72s total GPU, 0.72s total wall, 328x
Run:  [359/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.452763ms GPU, 2.468862ms CPU, 0.79s total GPU, 0.82s total wall, 322x 
Pass: Batch: 2.450222ms GPU, 0.79s total GPU, 0.79s total wall, 322x
Run:  [360/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.756324ms GPU, 2.772330ms CPU, 1.03s total GPU, 1.07s total wall, 372x 
Pass: Batch: 2.753575ms GPU, 1.02s total GPU, 1.02s total wall, 372x
Run:  [361/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.208853ms GPU, 3.224988ms CPU, 1.18s total GPU, 1.23s total wall, 368x 
Pass: Batch: 3.207007ms GPU, 1.18s total GPU, 1.18s total wall, 368x
Run:  [362/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.046839ms GPU, 4.063044ms CPU, 2.13s total GPU, 2.20s total wall, 526x 
Pass: Batch: 4.045228ms GPU, 2.13s total GPU, 2.13s total wall, 526x
Run:  [363/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.103689ms GPU, 4.120073ms CPU, 2.62s total GPU, 2.70s total wall, 638x 
Pass: Batch: 4.100862ms GPU, 2.62s total GPU, 2.62s total wall, 638x
Run:  [364/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 26.199959ms GPU, 26.216651ms CPU, 8.44s total GPU, 8.47s total wall, 322x 
Pass: Batch: 26.198082ms GPU, 8.44s total GPU, 8.44s total wall, 322x
Run:  [365/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 15.655227ms GPU, 15.671606ms CPU, 11.46s total GPU, 11.55s total wall, 732x 
Pass: Batch: 15.640830ms GPU, 11.45s total GPU, 11.45s total wall, 732x
Run:  [366/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.664515ms GPU, 3.680906ms CPU, 1.40s total GPU, 1.45s total wall, 382x 
Pass: Batch: 3.661374ms GPU, 1.40s total GPU, 1.40s total wall, 382x
Run:  [367/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.893311ms GPU, 3.909728ms CPU, 1.64s total GPU, 1.69s total wall, 420x 
Pass: Batch: 3.889281ms GPU, 1.63s total GPU, 1.63s total wall, 420x
Run:  [368/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.974538ms GPU, 3.991076ms CPU, 1.97s total GPU, 2.03s total wall, 496x 
Pass: Batch: 3.972057ms GPU, 1.97s total GPU, 1.97s total wall, 496x
Run:  [369/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.973211ms GPU, 5.989693ms CPU, 2.26s total GPU, 2.31s total wall, 378x 
Pass: Batch: 5.969094ms GPU, 2.26s total GPU, 2.26s total wall, 378x
Run:  [370/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.087203ms GPU, 2.103375ms CPU, 0.71s total GPU, 0.75s total wall, 340x 
Pass: Batch: 2.084599ms GPU, 0.71s total GPU, 0.71s total wall, 340x
Run:  [371/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.224494ms GPU, 2.240695ms CPU, 0.99s total GPU, 1.04s total wall, 444x 
Pass: Batch: 2.221347ms GPU, 0.99s total GPU, 0.99s total wall, 444x
Run:  [372/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.169817ms GPU, 2.186017ms CPU, 0.85s total GPU, 0.89s total wall, 390x 
Pass: Batch: 2.167167ms GPU, 0.85s total GPU, 0.85s total wall, 390x
Run:  [373/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.573464ms GPU, 2.589660ms CPU, 1.18s total GPU, 1.24s total wall, 458x 
Pass: Batch: 2.570582ms GPU, 1.18s total GPU, 1.18s total wall, 458x
Run:  [374/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.255921ms GPU, 2.272347ms CPU, 0.97s total GPU, 1.03s total wall, 430x 
Pass: Batch: 2.250940ms GPU, 0.97s total GPU, 0.97s total wall, 430x
Run:  [375/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.227773ms GPU, 2.244117ms CPU, 0.93s total GPU, 0.98s total wall, 416x 
Pass: Batch: 2.224588ms GPU, 0.93s total GPU, 0.93s total wall, 416x
Run:  [376/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.149175ms GPU, 3.165550ms CPU, 1.25s total GPU, 1.29s total wall, 396x 
Pass: Batch: 3.145873ms GPU, 1.25s total GPU, 1.25s total wall, 396x
Run:  [377/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.359311ms GPU, 3.375611ms CPU, 1.16s total GPU, 1.20s total wall, 344x 
Pass: Batch: 3.354975ms GPU, 1.15s total GPU, 1.15s total wall, 344x
Run:  [378/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.225978ms GPU, 2.242178ms CPU, 0.97s total GPU, 1.02s total wall, 434x 
Pass: Batch: 2.221464ms GPU, 0.96s total GPU, 0.96s total wall, 434x
Run:  [379/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.239434ms GPU, 2.255607ms CPU, 0.87s total GPU, 0.92s total wall, 388x 
Pass: Batch: 2.234822ms GPU, 0.87s total GPU, 0.87s total wall, 388x
Run:  [380/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.295966ms GPU, 3.312263ms CPU, 1.60s total GPU, 1.66s total wall, 484x 
Pass: Batch: 3.288862ms GPU, 1.59s total GPU, 1.59s total wall, 484x
Run:  [381/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.936282ms GPU, 2.952568ms CPU, 1.06s total GPU, 1.10s total wall, 360x 
Pass: Batch: 2.932611ms GPU, 1.06s total GPU, 1.06s total wall, 360x
Run:  [382/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.096907ms GPU, 3.113320ms CPU, 1.02s total GPU, 1.06s total wall, 328x 
Pass: Batch: 3.093635ms GPU, 1.01s total GPU, 1.01s total wall, 328x
Run:  [383/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.439230ms GPU, 5.455370ms CPU, 1.99s total GPU, 2.03s total wall, 366x 
Pass: Batch: 5.435742ms GPU, 1.99s total GPU, 1.99s total wall, 366x
Run:  [384/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.960736ms GPU, 5.976928ms CPU, 2.49s total GPU, 2.54s total wall, 418x 
Pass: Batch: 5.957367ms GPU, 2.49s total GPU, 2.49s total wall, 418x
Run:  [385/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.745864ms GPU, 8.762318ms CPU, 5.47s total GPU, 5.54s total wall, 626x 
Pass: Batch: 8.742351ms GPU, 5.47s total GPU, 5.47s total wall, 626x
Run:  [386/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.640993ms GPU, 1.657082ms CPU, 0.50s total GPU, 0.53s total wall, 304x 
Pass: Batch: 1.638220ms GPU, 0.52s total GPU, 0.52s total wall, 319x
Run:  [387/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.303333ms GPU, 1.319511ms CPU, 0.43s total GPU, 0.46s total wall, 330x 
Pass: Batch: 1.299535ms GPU, 0.52s total GPU, 0.52s total wall, 402x
Run:  [388/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.592303ms GPU, 1.608489ms CPU, 0.64s total GPU, 0.68s total wall, 402x 
Pass: Batch: 1.589029ms GPU, 0.64s total GPU, 0.64s total wall, 402x
Run:  [389/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.449282ms GPU, 1.465466ms CPU, 0.43s total GPU, 0.46s total wall, 300x 
Pass: Batch: 1.446515ms GPU, 0.52s total GPU, 0.52s total wall, 361x
Run:  [390/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.729069ms GPU, 1.745240ms CPU, 0.53s total GPU, 0.56s total wall, 306x 
Pass: Batch: 1.726180ms GPU, 0.53s total GPU, 0.53s total wall, 306x
Run:  [391/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.673216ms GPU, 1.689936ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.669670ms GPU, 0.52s total GPU, 0.52s total wall, 313x
Run:  [392/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.874655ms GPU, 1.890980ms CPU, 0.57s total GPU, 0.60s total wall, 306x 
Pass: Batch: 1.871343ms GPU, 0.57s total GPU, 0.57s total wall, 306x
Run:  [393/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.979890ms GPU, 1.996087ms CPU, 0.64s total GPU, 0.67s total wall, 324x 
Pass: Batch: 1.976323ms GPU, 0.64s total GPU, 0.64s total wall, 324x
Run:  [394/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.167135ms GPU, 2.183340ms CPU, 0.95s total GPU, 1.00s total wall, 440x 
Pass: Batch: 2.163696ms GPU, 0.95s total GPU, 0.95s total wall, 440x
Run:  [395/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.924262ms GPU, 1.940479ms CPU, 0.61s total GPU, 0.64s total wall, 318x 
Pass: Batch: 1.920647ms GPU, 0.61s total GPU, 0.61s total wall, 318x
Run:  [396/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.131837ms GPU, 2.148050ms CPU, 0.70s total GPU, 0.74s total wall, 330x 
Pass: Batch: 2.128148ms GPU, 0.70s total GPU, 0.70s total wall, 330x
Run:  [397/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.763526ms GPU, 3.779815ms CPU, 1.31s total GPU, 1.35s total wall, 348x 
Pass: Batch: 3.760870ms GPU, 1.31s total GPU, 1.31s total wall, 348x
Run:  [398/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.778717ms GPU, 2.794707ms CPU, 1.03s total GPU, 1.07s total wall, 370x 
Pass: Batch: 2.774791ms GPU, 1.03s total GPU, 1.03s total wall, 370x
Run:  [399/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.512943ms GPU, 3.529262ms CPU, 1.80s total GPU, 1.86s total wall, 512x 
Pass: Batch: 3.509478ms GPU, 1.80s total GPU, 1.80s total wall, 512x
Run:  [400/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.891148ms GPU, 4.907329ms CPU, 2.13s total GPU, 2.19s total wall, 436x 
Pass: Batch: 4.887308ms GPU, 2.13s total GPU, 2.13s total wall, 436x
Run:  [401/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.478309ms GPU, 5.494631ms CPU, 1.93s total GPU, 1.98s total wall, 352x 
Pass: Batch: 5.474220ms GPU, 1.93s total GPU, 1.93s total wall, 352x
Run:  [402/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.458301ms GPU, 4.474698ms CPU, 2.07s total GPU, 2.12s total wall, 464x 
Pass: Batch: 4.455974ms GPU, 2.07s total GPU, 2.07s total wall, 464x
Run:  [403/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.603218ms GPU, 6.619582ms CPU, 3.28s total GPU, 3.34s total wall, 496x 
Pass: Batch: 6.597937ms GPU, 3.27s total GPU, 3.27s total wall, 496x
Run:  [404/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.137861ms GPU, 7.154272ms CPU, 3.75s total GPU, 3.81s total wall, 526x 
Pass: Batch: 7.134136ms GPU, 3.75s total GPU, 3.75s total wall, 526x
Run:  [405/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.533149ms GPU, 9.549533ms CPU, 4.06s total GPU, 4.12s total wall, 426x 
Pass: Batch: 9.529587ms GPU, 4.06s total GPU, 4.06s total wall, 426x
Run:  [406/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.267526ms GPU, 7.283837ms CPU, 3.04s total GPU, 3.08s total wall, 418x 
Pass: Batch: 7.262972ms GPU, 3.04s total GPU, 3.04s total wall, 418x
Run:  [407/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.492551ms GPU, 6.507230ms CPU, 4.01s total GPU, 4.07s total wall, 618x 
Pass: Batch: 6.486765ms GPU, 4.01s total GPU, 4.01s total wall, 618x
Run:  [408/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.195480ms GPU, 8.210310ms CPU, 3.39s total GPU, 3.45s total wall, 414x 
Pass: Batch: 8.193162ms GPU, 3.39s total GPU, 3.39s total wall, 414x
Run:  [409/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.456972ms GPU, 8.473114ms CPU, 3.38s total GPU, 3.43s total wall, 400x 
Pass: Batch: 8.452697ms GPU, 3.38s total GPU, 3.38s total wall, 400x
Run:  [410/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 21.047819ms GPU, 21.064530ms CPU, 14.92s total GPU, 15.02s total wall, 709x 
Pass: Batch: 21.037158ms GPU, 14.92s total GPU, 14.92s total wall, 709x
Run:  [411/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 25.891408ms GPU, 25.908155ms CPU, 13.52s total GPU, 13.59s total wall, 522x 
Pass: Batch: 25.877429ms GPU, 13.51s total GPU, 13.51s total wall, 522x
Run:  [412/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.893936ms GPU, 8.910261ms CPU, 3.02s total GPU, 3.06s total wall, 340x 
Pass: Batch: 8.891016ms GPU, 3.02s total GPU, 3.02s total wall, 340x
Run:  [413/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.996711ms GPU, 9.012966ms CPU, 4.50s total GPU, 4.55s total wall, 500x 
Pass: Batch: 8.993229ms GPU, 4.50s total GPU, 4.50s total wall, 500x
Run:  [414/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.861337ms GPU, 10.877806ms CPU, 4.78s total GPU, 4.84s total wall, 440x 
Pass: Batch: 10.859620ms GPU, 4.78s total GPU, 4.78s total wall, 440x
Run:  [415/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.488310ms GPU, 11.504876ms CPU, 6.46s total GPU, 6.53s total wall, 562x 
Pass: Batch: 11.482538ms GPU, 6.45s total GPU, 6.45s total wall, 562x
Run:  [416/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.787495ms GPU, 14.804008ms CPU, 9.73s total GPU, 9.81s total wall, 658x 
Pass: Batch: 14.782087ms GPU, 9.73s total GPU, 9.73s total wall, 658x
Run:  [417/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.524259ms GPU, 12.540828ms CPU, 6.94s total GPU, 7.01s total wall, 554x 
Pass: Batch: 12.519865ms GPU, 6.94s total GPU, 6.94s total wall, 554x
Run:  [418/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 71.604776ms GPU, 71.622579ms CPU, 15.04s total GPU, 15.06s total wall, 210x 
Pass: Batch: 71.592006ms GPU, 15.03s total GPU, 15.03s total wall, 210x
Run:  [419/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 39.381267ms GPU, 39.398519ms CPU, 14.96s total GPU, 15.02s total wall, 380x 
Pass: Batch: 39.361294ms GPU, 14.96s total GPU, 14.96s total wall, 380x
Run:  [420/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.383172ms GPU, 1.399390ms CPU, 0.48s total GPU, 0.52s total wall, 348x 
Pass: Batch: 1.379336ms GPU, 0.52s total GPU, 0.52s total wall, 378x
Run:  [421/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.364445ms GPU, 1.380616ms CPU, 0.48s total GPU, 0.52s total wall, 354x 
Pass: Batch: 1.360397ms GPU, 0.52s total GPU, 0.52s total wall, 384x
Run:  [422/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.409935ms GPU, 1.426246ms CPU, 0.42s total GPU, 0.45s total wall, 300x 
Pass: Batch: 1.405952ms GPU, 0.52s total GPU, 0.52s total wall, 372x
Run:  [423/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.446896ms GPU, 1.463083ms CPU, 0.53s total GPU, 0.57s total wall, 366x 
Pass: Batch: 1.443328ms GPU, 0.53s total GPU, 0.53s total wall, 366x
Run:  [424/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.385494ms GPU, 1.401709ms CPU, 0.46s total GPU, 0.50s total wall, 332x 
Pass: Batch: 1.382121ms GPU, 0.52s total GPU, 0.52s total wall, 378x
Run:  [425/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.389340ms GPU, 1.405527ms CPU, 0.42s total GPU, 0.45s total wall, 302x 
Pass: Batch: 1.386128ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [426/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.464498ms GPU, 1.480699ms CPU, 0.47s total GPU, 0.50s total wall, 318x 
Pass: Batch: 1.461751ms GPU, 0.52s total GPU, 0.52s total wall, 358x
Run:  [427/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.402203ms GPU, 1.418403ms CPU, 0.86s total GPU, 0.92s total wall, 612x 
Pass: Batch: 1.398888ms GPU, 0.86s total GPU, 0.86s total wall, 612x
Run:  [428/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.075200ms GPU, 1.091936ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.072626ms GPU, 0.52s total GPU, 0.52s total wall, 487x
Run:  [429/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.068125ms GPU, 1.084380ms CPU, 0.49s total GPU, 0.54s total wall, 456x 
Pass: Batch: 1.064989ms GPU, 0.52s total GPU, 0.52s total wall, 491x
Run:  [430/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.739719ms GPU, 1.755969ms CPU, 0.55s total GPU, 0.58s total wall, 316x 
Pass: Batch: 1.736014ms GPU, 0.55s total GPU, 0.55s total wall, 316x
Run:  [431/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.613997ms GPU, 1.630183ms CPU, 0.55s total GPU, 0.58s total wall, 340x 
Pass: Batch: 1.609948ms GPU, 0.55s total GPU, 0.55s total wall, 340x
Run:  [432/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.475481ms GPU, 3.491562ms CPU, 1.38s total GPU, 1.41s total wall, 396x 
Pass: Batch: 3.470913ms GPU, 1.37s total GPU, 1.37s total wall, 396x
Run:  [433/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.548399ms GPU, 3.564646ms CPU, 1.26s total GPU, 1.29s total wall, 354x 
Pass: Batch: 3.543809ms GPU, 1.25s total GPU, 1.25s total wall, 354x
Run:  [434/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.642604ms GPU, 3.658800ms CPU, 1.11s total GPU, 1.14s total wall, 304x 
Pass: Batch: 3.637972ms GPU, 1.11s total GPU, 1.11s total wall, 304x
Run:  [435/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.850167ms GPU, 2.866466ms CPU, 1.40s total GPU, 1.45s total wall, 492x 
Pass: Batch: 2.846610ms GPU, 1.40s total GPU, 1.40s total wall, 492x
Run:  [436/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.211843ms GPU, 2.228119ms CPU, 0.96s total GPU, 1.01s total wall, 436x 
Pass: Batch: 2.207977ms GPU, 0.96s total GPU, 0.96s total wall, 436x
Run:  [437/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.034191ms GPU, 3.050442ms CPU, 1.19s total GPU, 1.23s total wall, 392x 
Pass: Batch: 3.030147ms GPU, 1.19s total GPU, 1.19s total wall, 392x
Run:  [438/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.080171ms GPU, 3.094782ms CPU, 1.00s total GPU, 1.03s total wall, 324x 
Pass: Batch: 3.076820ms GPU, 1.00s total GPU, 1.00s total wall, 324x
Run:  [439/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.125164ms GPU, 4.139771ms CPU, 2.68s total GPU, 2.75s total wall, 650x 
Pass: Batch: 4.121413ms GPU, 2.68s total GPU, 2.68s total wall, 650x
Run:  [440/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.506266ms GPU, 0.520863ms CPU, 0.21s total GPU, 0.26s total wall, 418x 
Pass: Batch: 0.501547ms GPU, 0.51s total GPU, 0.51s total wall, 1024x
Run:  [441/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.911628ms GPU, 0.926243ms CPU, 0.42s total GPU, 0.47s total wall, 462x 
Pass: Batch: 0.908185ms GPU, 0.52s total GPU, 0.52s total wall, 575x
Run:  [442/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.068651ms GPU, 1.083217ms CPU, 0.42s total GPU, 0.46s total wall, 394x 
Pass: Batch: 1.065869ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [443/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.905467ms GPU, 0.920084ms CPU, 0.28s total GPU, 0.31s total wall, 310x 
Pass: Batch: 0.901935ms GPU, 0.52s total GPU, 0.52s total wall, 579x
Run:  [444/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.913940ms GPU, 0.928500ms CPU, 0.33s total GPU, 0.36s total wall, 356x 
Pass: Batch: 0.910172ms GPU, 0.52s total GPU, 0.52s total wall, 573x
Run:  [445/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.846198ms GPU, 0.860743ms CPU, 0.26s total GPU, 0.29s total wall, 306x 
Pass: Batch: 0.842772ms GPU, 0.52s total GPU, 0.52s total wall, 618x
Run:  [446/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.965695ms GPU, 0.980286ms CPU, 0.37s total GPU, 0.41s total wall, 384x 
Pass: Batch: 0.962709ms GPU, 0.52s total GPU, 0.52s total wall, 543x
Run:  [447/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.045735ms GPU, 1.060304ms CPU, 0.45s total GPU, 0.49s total wall, 428x 
Pass: Batch: 1.042889ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [448/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.174347ms GPU, 1.188872ms CPU, 0.37s total GPU, 0.40s total wall, 316x 
Pass: Batch: 1.171167ms GPU, 0.52s total GPU, 0.52s total wall, 447x
Run:  [449/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.274875ms GPU, 1.289526ms CPU, 0.46s total GPU, 0.50s total wall, 362x 
Pass: Batch: 1.271758ms GPU, 0.52s total GPU, 0.52s total wall, 411x
Run:  [450/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.482395ms GPU, 1.496984ms CPU, 0.55s total GPU, 0.58s total wall, 368x 
Pass: Batch: 1.479162ms GPU, 0.54s total GPU, 0.54s total wall, 368x
Run:  [451/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.809637ms GPU, 0.824214ms CPU, 0.28s total GPU, 0.32s total wall, 352x 
Pass: Batch: 0.805469ms GPU, 0.52s total GPU, 0.52s total wall, 647x
Run:  [452/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.828136ms GPU, 0.842730ms CPU, 0.31s total GPU, 0.34s total wall, 370x 
Pass: Batch: 0.823712ms GPU, 0.52s total GPU, 0.52s total wall, 630x
Run:  [453/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.421980ms GPU, 1.436577ms CPU, 0.43s total GPU, 0.46s total wall, 304x 
Pass: Batch: 1.418320ms GPU, 0.52s total GPU, 0.52s total wall, 369x
Run:  [454/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.346806ms GPU, 2.361345ms CPU, 1.25s total GPU, 1.30s total wall, 532x 
Pass: Batch: 2.343291ms GPU, 1.25s total GPU, 1.25s total wall, 532x
Run:  [455/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.625757ms GPU, 2.640346ms CPU, 0.91s total GPU, 0.94s total wall, 346x 
Pass: Batch: 2.622408ms GPU, 0.91s total GPU, 0.91s total wall, 346x
Run:  [456/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.247064ms GPU, 2.261660ms CPU, 2.13s total GPU, 2.23s total wall, 950x 
Pass: Batch: 2.243728ms GPU, 2.13s total GPU, 2.13s total wall, 950x
Run:  [457/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.488723ms GPU, 1.503344ms CPU, 0.58s total GPU, 0.62s total wall, 392x 
Pass: Batch: 1.485505ms GPU, 0.58s total GPU, 0.58s total wall, 392x
Run:  [458/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.658880ms GPU, 1.674097ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.656181ms GPU, 0.52s total GPU, 0.52s total wall, 316x
Run:  [459/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.727137ms GPU, 2.741747ms CPU, 0.94s total GPU, 0.98s total wall, 346x 
Pass: Batch: 2.723618ms GPU, 0.94s total GPU, 0.94s total wall, 346x
Run:  [460/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 10.368013ms GPU, 10.382762ms CPU, 3.59s total GPU, 3.62s total wall, 346x 
Pass: Batch: 10.365011ms GPU, 3.59s total GPU, 3.59s total wall, 346x
Run:  [461/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 12.299040ms GPU, 12.314012ms CPU, 4.01s total GPU, 4.04s total wall, 326x 
Pass: Batch: 12.296336ms GPU, 4.01s total GPU, 4.01s total wall, 326x
Run:  [462/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.053417ms GPU, 3.068081ms CPU, 1.14s total GPU, 1.17s total wall, 372x 
Pass: Batch: 3.050537ms GPU, 1.13s total GPU, 1.13s total wall, 372x
Run:  [463/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.025657ms GPU, 3.040302ms CPU, 1.20s total GPU, 1.24s total wall, 396x 
Pass: Batch: 3.018868ms GPU, 1.20s total GPU, 1.20s total wall, 396x
Run:  [464/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 7.951519ms GPU, 7.966271ms CPU, 2.62s total GPU, 2.66s total wall, 330x 
Pass: Batch: 7.947236ms GPU, 2.62s total GPU, 2.62s total wall, 330x
Run:  [465/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.751913ms GPU, 4.766562ms CPU, 1.60s total GPU, 1.63s total wall, 336x 
Pass: Batch: 4.748818ms GPU, 1.60s total GPU, 1.60s total wall, 336x
Run:  [466/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.115442ms GPU, 2.130077ms CPU, 0.72s total GPU, 0.76s total wall, 342x 
Pass: Batch: 2.111871ms GPU, 0.72s total GPU, 0.72s total wall, 342x
Run:  [467/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.385437ms GPU, 2.400052ms CPU, 0.73s total GPU, 0.77s total wall, 308x 
Pass: Batch: 2.382017ms GPU, 0.73s total GPU, 0.73s total wall, 308x
Run:  [468/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.638937ms GPU, 2.653574ms CPU, 0.81s total GPU, 0.84s total wall, 306x 
Pass: Batch: 2.634350ms GPU, 0.81s total GPU, 0.81s total wall, 306x
Run:  [469/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.823122ms GPU, 2.837751ms CPU, 0.87s total GPU, 0.90s total wall, 308x 
Pass: Batch: 2.818357ms GPU, 0.87s total GPU, 0.87s total wall, 308x
Run:  [470/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.649219ms GPU, 3.663821ms CPU, 1.20s total GPU, 1.24s total wall, 330x 
Pass: Batch: 3.645682ms GPU, 1.20s total GPU, 1.20s total wall, 330x
Run:  [471/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.868549ms GPU, 3.883078ms CPU, 1.19s total GPU, 1.22s total wall, 308x 
Pass: Batch: 3.847896ms GPU, 1.19s total GPU, 1.19s total wall, 308x
Run:  [472/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 25.934071ms GPU, 25.949101ms CPU, 11.31s total GPU, 11.35s total wall, 436x 
Pass: Batch: 25.933460ms GPU, 11.31s total GPU, 11.31s total wall, 436x
Run:  [473/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 14.968276ms GPU, 14.983116ms CPU, 4.94s total GPU, 4.97s total wall, 330x 
Pass: Batch: 14.965335ms GPU, 4.94s total GPU, 4.94s total wall, 330x
Run:  [474/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.537677ms GPU, 1.552290ms CPU, 0.48s total GPU, 0.51s total wall, 312x 
Pass: Batch: 1.534141ms GPU, 0.52s total GPU, 0.52s total wall, 341x
Run:  [475/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.537508ms GPU, 1.552132ms CPU, 0.53s total GPU, 0.56s total wall, 344x 
Pass: Batch: 1.537444ms GPU, 0.53s total GPU, 0.53s total wall, 344x
Run:  [476/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.582185ms GPU, 1.596832ms CPU, 0.66s total GPU, 0.70s total wall, 420x 
Pass: Batch: 1.578320ms GPU, 0.66s total GPU, 0.66s total wall, 420x
Run:  [477/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.512416ms GPU, 2.527080ms CPU, 0.75s total GPU, 0.78s total wall, 300x 
Pass: Batch: 2.508547ms GPU, 0.75s total GPU, 0.75s total wall, 300x
Run:  [478/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.482033ms GPU, 1.496695ms CPU, 0.63s total GPU, 0.67s total wall, 424x 
Pass: Batch: 1.478610ms GPU, 0.63s total GPU, 0.63s total wall, 424x
Run:  [479/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.488972ms GPU, 1.503579ms CPU, 0.47s total GPU, 0.50s total wall, 314x 
Pass: Batch: 1.485329ms GPU, 0.52s total GPU, 0.52s total wall, 352x
Run:  [480/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.560414ms GPU, 1.575056ms CPU, 0.59s total GPU, 0.62s total wall, 378x 
Pass: Batch: 1.557041ms GPU, 0.59s total GPU, 0.59s total wall, 378x
Run:  [481/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.540435ms GPU, 2.555122ms CPU, 0.80s total GPU, 0.83s total wall, 316x 
Pass: Batch: 2.538295ms GPU, 0.80s total GPU, 0.80s total wall, 316x
Run:  [482/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.272041ms GPU, 3.286796ms CPU, 1.20s total GPU, 1.24s total wall, 368x 
Pass: Batch: 3.268947ms GPU, 1.20s total GPU, 1.20s total wall, 368x
Run:  [483/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.222024ms GPU, 3.236620ms CPU, 1.55s total GPU, 1.60s total wall, 482x 
Pass: Batch: 3.219108ms GPU, 1.55s total GPU, 1.55s total wall, 482x
Run:  [484/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.687892ms GPU, 3.702502ms CPU, 1.14s total GPU, 1.16s total wall, 308x 
Pass: Batch: 3.684701ms GPU, 1.13s total GPU, 1.13s total wall, 308x
Run:  [485/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.426277ms GPU, 3.440873ms CPU, 1.22s total GPU, 1.25s total wall, 356x 
Pass: Batch: 3.422677ms GPU, 1.22s total GPU, 1.22s total wall, 356x
Run:  [486/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.006688ms GPU, 3.021407ms CPU, 1.00s total GPU, 1.03s total wall, 332x 
Pass: Batch: 3.005471ms GPU, 1.00s total GPU, 1.00s total wall, 332x
Run:  [487/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.000920ms GPU, 3.015514ms CPU, 1.03s total GPU, 1.06s total wall, 342x 
Pass: Batch: 2.999712ms GPU, 1.03s total GPU, 1.03s total wall, 342x
Run:  [488/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.167074ms GPU, 3.181690ms CPU, 1.14s total GPU, 1.17s total wall, 360x 
Pass: Batch: 3.166495ms GPU, 1.14s total GPU, 1.14s total wall, 360x
Run:  [489/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.656700ms GPU, 2.671346ms CPU, 0.95s total GPU, 0.98s total wall, 358x 
Pass: Batch: 2.654248ms GPU, 0.95s total GPU, 0.95s total wall, 358x
Run:  [490/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.284960ms GPU, 3.299658ms CPU, 1.24s total GPU, 1.28s total wall, 378x 
Pass: Batch: 3.283015ms GPU, 1.24s total GPU, 1.24s total wall, 378x
Run:  [491/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.995843ms GPU, 3.010456ms CPU, 1.38s total GPU, 1.43s total wall, 462x 
Pass: Batch: 2.992463ms GPU, 1.38s total GPU, 1.38s total wall, 462x
Run:  [492/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.542934ms GPU, 4.557607ms CPU, 1.57s total GPU, 1.60s total wall, 346x 
Pass: Batch: 4.539987ms GPU, 1.57s total GPU, 1.57s total wall, 346x
Run:  [493/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.555588ms GPU, 4.570274ms CPU, 1.80s total GPU, 1.84s total wall, 396x 
Pass: Batch: 4.553203ms GPU, 1.80s total GPU, 1.80s total wall, 396x
Run:  [494/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.545766ms GPU, 0.560364ms CPU, 0.27s total GPU, 0.32s total wall, 502x 
Pass: Batch: 0.541969ms GPU, 0.51s total GPU, 0.51s total wall, 948x
Run:  [495/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.957411ms GPU, 0.972045ms CPU, 0.29s total GPU, 0.32s total wall, 304x 
Pass: Batch: 0.953625ms GPU, 0.52s total GPU, 0.52s total wall, 547x
Run:  [496/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.116160ms GPU, 1.131159ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.115081ms GPU, 0.52s total GPU, 0.52s total wall, 467x
Run:  [497/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.895019ms GPU, 0.909590ms CPU, 0.28s total GPU, 0.30s total wall, 308x 
Pass: Batch: 0.889821ms GPU, 0.52s total GPU, 0.52s total wall, 583x
Run:  [498/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.045092ms GPU, 1.059737ms CPU, 0.36s total GPU, 0.39s total wall, 342x 
Pass: Batch: 1.042038ms GPU, 0.52s total GPU, 0.52s total wall, 499x
Run:  [499/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.063748ms GPU, 1.078413ms CPU, 0.39s total GPU, 0.42s total wall, 366x 
Pass: Batch: 1.059886ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [500/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.266838ms GPU, 1.281449ms CPU, 0.43s total GPU, 0.46s total wall, 338x 
Pass: Batch: 1.263653ms GPU, 0.52s total GPU, 0.52s total wall, 412x
Run:  [501/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.254541ms GPU, 1.269201ms CPU, 0.42s total GPU, 0.46s total wall, 338x 
Pass: Batch: 1.251232ms GPU, 0.52s total GPU, 0.52s total wall, 416x
Run:  [502/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.467523ms GPU, 1.482169ms CPU, 0.46s total GPU, 0.49s total wall, 316x 
Pass: Batch: 1.464274ms GPU, 0.52s total GPU, 0.52s total wall, 357x
Run:  [503/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.723225ms GPU, 1.737829ms CPU, 0.57s total GPU, 0.60s total wall, 330x 
Pass: Batch: 1.719982ms GPU, 0.57s total GPU, 0.57s total wall, 330x
Run:  [504/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.930053ms GPU, 1.944660ms CPU, 0.59s total GPU, 0.62s total wall, 304x 
Pass: Batch: 1.926606ms GPU, 0.59s total GPU, 0.59s total wall, 304x
Run:  [505/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.297152ms GPU, 2.311873ms CPU, 1.11s total GPU, 1.16s total wall, 484x 
Pass: Batch: 2.293902ms GPU, 1.11s total GPU, 1.11s total wall, 484x
Run:  [506/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.231505ms GPU, 2.246144ms CPU, 0.75s total GPU, 0.78s total wall, 336x 
Pass: Batch: 2.228123ms GPU, 0.75s total GPU, 0.75s total wall, 336x
Run:  [507/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.579926ms GPU, 1.594514ms CPU, 0.56s total GPU, 0.59s total wall, 352x 
Pass: Batch: 1.576241ms GPU, 0.55s total GPU, 0.55s total wall, 352x
Run:  [508/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.626794ms GPU, 3.641474ms CPU, 1.76s total GPU, 1.80s total wall, 484x 
Pass: Batch: 3.622123ms GPU, 1.75s total GPU, 1.75s total wall, 484x
Run:  [509/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.958853ms GPU, 3.973451ms CPU, 1.86s total GPU, 1.90s total wall, 470x 
Pass: Batch: 3.954660ms GPU, 1.86s total GPU, 1.86s total wall, 470x
Run:  [510/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.228022ms GPU, 2.242706ms CPU, 1.37s total GPU, 1.43s total wall, 614x 
Pass: Batch: 2.223721ms GPU, 1.37s total GPU, 1.37s total wall, 614x
Run:  [511/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.924232ms GPU, 6.938967ms CPU, 2.47s total GPU, 2.50s total wall, 356x 
Pass: Batch: 6.925205ms GPU, 2.47s total GPU, 2.47s total wall, 356x
Run:  [512/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 8.247698ms GPU, 8.262410ms CPU, 3.89s total GPU, 3.94s total wall, 472x 
Pass: Batch: 8.246686ms GPU, 3.89s total GPU, 3.89s total wall, 472x
Run:  [513/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.340358ms GPU, 6.355073ms CPU, 2.59s total GPU, 2.63s total wall, 408x 
Pass: Batch: 6.337957ms GPU, 2.59s total GPU, 2.59s total wall, 408x
Run:  [514/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 33.152167ms GPU, 33.167466ms CPU, 14.98s total GPU, 15.03s total wall, 452x 
Pass: Batch: 33.145144ms GPU, 14.98s total GPU, 14.98s total wall, 452x
Run:  [515/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 33.084869ms GPU, 33.099869ms CPU, 12.44s total GPU, 12.48s total wall, 376x 
Pass: Batch: 33.077408ms GPU, 12.44s total GPU, 12.44s total wall, 376x
Run:  [516/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 16.108548ms GPU, 16.123229ms CPU, 6.57s total GPU, 6.61s total wall, 408x 
Pass: Batch: 16.095809ms GPU, 6.57s total GPU, 6.57s total wall, 408x
Run:  [517/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.244963ms GPU, 6.259585ms CPU, 2.26s total GPU, 2.30s total wall, 362x 
Pass: Batch: 6.240270ms GPU, 2.26s total GPU, 2.26s total wall, 362x
Run:  [518/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 16.796232ms GPU, 16.811046ms CPU, 7.26s total GPU, 7.30s total wall, 432x 
Pass: Batch: 16.791720ms GPU, 7.25s total GPU, 7.25s total wall, 432x
Run:  [519/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 22.244449ms GPU, 22.259249ms CPU, 7.34s total GPU, 7.37s total wall, 330x 
Pass: Batch: 22.236250ms GPU, 7.34s total GPU, 7.34s total wall, 330x
Run:  [520/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 8.097247ms GPU, 8.113708ms CPU, 3.60s total GPU, 3.64s total wall, 444x 
Pass: Batch: 8.093765ms GPU, 3.59s total GPU, 3.59s total wall, 444x
Run:  [521/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 8.349749ms GPU, 8.364465ms CPU, 2.54s total GPU, 2.57s total wall, 304x 
Pass: Batch: 8.346779ms GPU, 2.54s total GPU, 2.54s total wall, 304x
Run:  [522/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 10.257690ms GPU, 10.272448ms CPU, 4.35s total GPU, 4.39s total wall, 424x 
Pass: Batch: 10.252725ms GPU, 4.35s total GPU, 4.35s total wall, 424x
Run:  [523/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 10.521188ms GPU, 10.536052ms CPU, 3.37s total GPU, 3.40s total wall, 320x 
Pass: Batch: 10.516272ms GPU, 3.37s total GPU, 3.37s total wall, 320x
Run:  [524/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 11.536956ms GPU, 11.551716ms CPU, 3.90s total GPU, 3.93s total wall, 338x 
Pass: Batch: 11.533179ms GPU, 3.90s total GPU, 3.90s total wall, 338x
Run:  [525/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 11.546324ms GPU, 11.561159ms CPU, 5.38s total GPU, 5.42s total wall, 466x 
Pass: Batch: 11.542596ms GPU, 5.38s total GPU, 5.38s total wall, 466x
Run:  [526/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 52.481063ms GPU, 52.497046ms CPU, 15.01s total GPU, 15.04s total wall, 286x 
Pass: Batch: 52.463429ms GPU, 15.00s total GPU, 15.00s total wall, 286x
Run:  [527/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 27.433181ms GPU, 27.448304ms CPU, 14.95s total GPU, 15.01s total wall, 545x 
Pass: Batch: 27.416022ms GPU, 14.94s total GPU, 14.94s total wall, 545x
```

# Benchmark Results

## bench_add

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 1182793728 |    324x |   1.652 ms | 0.11% |   1.637 ms | 0.10% | 722.643G |    324x |   1.634 ms |        0 ULP |
|              DF64_48b | 1182793728 |    346x | 488.728 us | 2.20% | 473.872 us | 2.23% |   2.496T |   1116x | 466.186 us | rel 2.57e-14 |
|      CCCL_fp32mp2_mid | 1182793728 |     34x | 283.264 us | 0.37% | 268.408 us | 0.18% |   4.407T |   1954x | 265.165 us | rel 8.22e-15 |
|              TF72_72b | 1182793728 |    520x |   1.055 ms | 0.44% |   1.041 ms | 0.44% |   1.137T |    520x |   1.041 ms | rel 4.54e-15 |
|             uFP64_61b | 1182793728 |    352x | 544.418 us | 0.30% | 529.516 us | 0.22% |   2.234T |    985x | 525.416 us | rel 4.54e-15 |
|        uFP64_DualPipe | 1182793728 |    416x | 427.254 us | 0.32% | 412.323 us | 0.24% |   2.869T |   1261x | 407.859 us |       finite |
|           uFP64_Exact | 1182793728 |    338x | 961.106 us | 0.26% | 946.165 us | 0.12% |   1.250T |    552x | 943.009 us |        0 ULP |
|    uFP64_Exact_Native | 1182793728 |    530x | 962.047 us | 0.23% | 947.249 us | 0.16% |   1.249T |    554x | 944.259 us |        0 ULP |
|             SoftFloat | 1182793728 |    336x |   2.421 ms | 0.13% |   2.407 ms | 0.13% | 491.461G |    336x |   2.405 ms |        0 ULP |
|          Mesa_float64 | 1182793728 |    422x |   2.552 ms | 0.24% |   2.537 ms | 0.24% | 466.193G |    422x |   2.536 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  887095296 |    314x | 503.530 us | 0.29% | 488.904 us | 0.24% |   1.814T |   1068x | 484.251 us |       finite |
|             BFP64_58b | 1182793728 |     10x |  62.749 us | 1.84% |  47.104 us | 0.00% |  25.110T |  32718x |  44.248 us |       finite |
|      CCCL_fp64emu_mid | 1182793728 |    360x |   1.272 ms | 0.15% |   1.257 ms | 0.14% | 940.887G |    418x |   1.253 ms | rel 4.11e-15 |
|     CCCL_fp64emu_high | 1182793728 |    304x |   2.158 ms | 0.07% |   2.143 ms | 0.06% | 551.990G |    304x |   2.138 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 1182793728 |    354x |   1.021 ms | 0.13% |   1.007 ms | 0.11% |   1.175T |    521x |   1.002 ms | rel 4.54e-15 |
| CCCL_fp64emu_unp_high | 1182793728 |    350x |   1.454 ms | 0.12% |   1.439 ms | 0.10% | 821.789G |    364x |   1.435 ms | rel 4.54e-15 |

## bench_mul

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 1182793728 |    332x |   1.568 ms | 0.08% |   1.554 ms | 0.08% | 761.305G |    338x |   1.552 ms |        0 ULP |
|              DF64_48b | 1182793728 |    534x | 195.469 us | 0.60% | 180.911 us | 0.54% |   6.538T |   2869x | 177.552 us | rel 1.16e-13 |
|      CCCL_fp32mp2_mid | 1182793728 |    340x | 213.443 us | 0.44% | 198.828 us | 0.29% |   5.949T |   2604x | 195.798 us | rel 1.18e-13 |
|              TF72_72b | 1182793728 |    386x |   1.181 ms | 0.11% |   1.166 ms | 0.09% |   1.014T |    450x |   1.168 ms | rel 1.33e-15 |
|         TF64_Anchored | 1182793728 |    314x | 593.701 us | 0.27% | 579.077 us | 0.24% |   2.043T |    900x | 573.712 us | rel 1.33e-15 |
|         TF64_DualPipe |  776208384 |    308x | 319.730 us | 0.31% | 305.177 us | 0.21% |   2.543T |   1703x | 299.700 us |       finite |
|             uFP64_61b | 1182793728 |    758x | 419.521 us | 0.33% | 404.909 us | 0.29% |   2.921T |   1292x | 400.661 us | rel 2.22e-15 |
|        uFP64_DualPipe | 1182793728 |    328x | 415.685 us | 0.30% | 400.995 us | 0.26% |   2.950T |   1305x | 397.761 us |       finite |
|           uFP64_Exact | 1182793728 |    130x | 872.871 us | 0.10% | 858.157 us | 0.07% |   1.378T |    611x | 855.033 us |        0 ULP |
|    uFP64_Exact_Native | 1182793728 |    302x | 869.776 us | 0.20% | 855.059 us | 0.18% |   1.383T |    612x | 851.662 us |        0 ULP |
|             SoftFloat | 1182793728 |    340x |   2.149 ms | 0.12% |   2.134 ms | 0.09% | 554.169G |    340x |   2.131 ms |        0 ULP |
|          Mesa_float64 | 1182793728 |    340x |   2.293 ms | 0.17% |   2.279 ms | 0.17% | 519.075G |    340x |   2.277 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  887095296 |    300x | 444.964 us | 0.23% | 430.368 us | 0.18% |   2.061T |   1207x | 425.815 us |       finite |
|             BFP64_58b | 1182793728 |     10x | 371.276 us | 0.26% | 356.352 us | 0.00% |   3.319T |   1453x | 352.406 us |       finite |
|        BFP64_DualPipe | 1774190592 |    324x | 455.042 us | 0.19% | 440.395 us | 0.09% |   4.029T |   1190x | 437.516 us |       finite |
|      CCCL_fp64emu_mid | 1182793728 |    346x | 884.084 us | 0.17% | 869.393 us | 0.12% |   1.360T |    602x | 863.627 us | rel 3.09e-14 |
|     CCCL_fp64emu_high | 1182793728 |    300x |   2.083 ms | 0.10% |   2.068 ms | 0.10% | 571.870G |    300x |   2.064 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 1182793728 |    310x | 533.551 us | 0.30% | 518.860 us | 0.22% |   2.280T |   1013x | 514.116 us | rel 1.78e-15 |
| CCCL_fp64emu_unp_high | 1182793728 |    302x |   1.004 ms | 0.20% | 989.274 us | 0.19% |   1.196T |    531x | 984.081 us | rel 1.33e-15 |

## bench_fma

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|               Native_FP64 | 1182793728 |    356x |   1.568 ms | 0.09% |   1.554 ms | 0.08% | 761.330G |    356x |   1.552 ms |        0 ULP |
|          DF64_Kouya26_48b | 1182793728 |    322x | 420.827 us | 0.31% | 406.259 us | 0.24% |   2.911T |   1285x | 403.818 us | rel 6.59e-14 |
|              DF64_Opt_48b | 1182793728 |    478x | 394.070 us | 0.99% | 379.384 us | 1.02% |   3.118T |   1369x | 375.949 us | rel 8.89e-14 |
|             DF64_Lazy_48b | 1182793728 |    398x | 251.140 us | 0.50% | 236.528 us | 0.43% |   5.001T |   2189x | 231.805 us | rel 1.15e-04 |
|          CCCL_fp32mp2_mid | 1182793728 |    382x | 375.349 us | 1.21% | 360.693 us | 1.23% |   3.279T |   1441x | 357.037 us | rel 6.01e-14 |
|          CCCL_fp32mp2_low | 1182793728 |    348x | 336.984 us | 0.36% | 322.254 us | 0.31% |   3.670T |   1616x | 317.377 us | rel 4.06e-13 |
|          TF72_Kouya26_72b | 1182793728 |    308x |   1.693 ms | 0.12% |   1.679 ms | 0.11% | 704.609G |    311x |   1.673 ms | rel 8.68e-16 |
|                 uFP64_61b | 1182793728 |    452x | 946.061 us | 0.19% | 931.417 us | 0.17% |   1.270T |    562x | 928.650 us | rel 1.08e-15 |
|            uFP64_DualPipe | 1478492160 |    310x | 810.378 us | 0.20% | 795.707 us | 0.18% |   1.858T |    659x | 791.073 us |       finite |
|               uFP64_Exact | 1182793728 |    302x |   1.351 ms | 0.14% |   1.337 ms | 0.13% | 884.786G |    392x |   1.334 ms |        0 ULP |
|        uFP64_Exact_Native | 1182793728 |    412x |   1.370 ms | 0.17% |   1.356 ms | 0.16% | 872.432G |    412x |   1.352 ms |        0 ULP |
|                 SoftFloat | 1182793728 |    424x |   3.986 ms | 0.10% |   3.971 ms | 0.10% | 297.873G |    424x |   3.969 ms |        0 ULP |
|      uFP64_Exact_DualPipe | 1182793728 |    564x | 807.455 us | 0.18% | 792.830 us | 0.15% |   1.492T |    659x | 787.821 us |       finite |
|        BFP64_SplitAcc_58b | 1182793728 |    310x | 291.115 us | 0.26% | 276.501 us | 0.09% |   4.278T |   1871x | 273.727 us |       finite |
|            BFP64_DualPipe | 2661285888 |    338x | 569.905 us | 0.27% | 555.227 us | 0.25% |   4.793T |    939x | 551.236 us |       finite |
|            TC_FP64_MMA_S8 | 1182793728 |     10x | 182.938 us | 0.50% | 167.936 us | 0.00% |   7.043T |   3105x | 165.774 us |       finite |
|             Ozaki2_CRT_S8 | 4731174912 |    304x | 183.036 us | 0.52% | 168.210 us | 0.42% |  28.127T |   3066x | 165.956 us |       finite |
|           Ozaki2_DualPipe | 2430271488 |     10x | 103.273 us | 1.01% |  88.064 us | 0.00% |  27.597T |  17613x |  84.605 us |       finite |
|     TriPipe_TC_BFP_Native | 2956984320 |     10x | 488.103 us | 0.16% | 473.088 us | 0.00% |   6.250T |   1104x | 471.338 us |       finite |
|      CCCL_fp64emu_mid_mad | 1182793728 |    396x |   2.623 ms | 0.06% |   2.608 ms | 0.05% | 453.539G |    396x |   2.604 ms | rel 6.51e-16 |
|     CCCL_fp64emu_high_fma | 1182793728 |    400x |   4.639 ms | 0.04% |   4.624 ms | 0.04% | 255.796G |    400x |   4.620 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid_mad | 1182793728 |    308x |   1.470 ms | 0.13% |   1.456 ms | 0.12% | 812.559G |    360x |   1.451 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma | 1182793728 |    306x |   3.511 ms | 0.06% |   3.496 ms | 0.04% | 338.312G |    306x |   3.492 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma | 1182793728 |    310x |   3.511 ms | 0.06% |   3.496 ms | 0.04% | 338.315G |    310x |   3.493 ms | rel 8.68e-16 |

## bench_div_sqrt

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |          Native_FP64 | 295698432 |    320x |   2.914 ms | 0.06% |   2.900 ms | 0.05% | 101.975G |    320x |   2.897 ms |        0 ULP |
|  sqrt |          Native_FP64 | 295698432 |    434x |   2.926 ms | 0.06% |   2.911 ms | 0.05% | 101.577G |    434x |   2.909 ms |        0 ULP |
| rsqrt |          Native_FP64 | 295698432 |    306x |   1.893 ms | 0.08% |   1.878 ms | 0.08% | 157.442G |    306x |   1.876 ms |        0 ULP |
|   div |         DF64_Opt_48b | 295698432 |     10x | 121.273 us | 0.78% | 106.496 us | 0.00% |   2.777T |  14580x | 100.644 us | rel 1.19e-13 |
|   div |     CCCL_fp32mp2_mid | 295698432 |    364x | 120.535 us | 0.96% | 105.902 us | 0.88% |   2.792T |  14589x |  99.964 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 295698432 |     10x | 244.723 us | 0.41% | 229.376 us | 0.00% |   1.289T |   2264x | 225.372 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 295698432 |    394x | 237.059 us | 0.54% | 222.426 us | 0.45% |   1.329T |   2344x | 218.442 us | rel 3.70e-15 |
|   div |      uFP64_Cubic_60b | 295698432 |    196x | 430.402 us | 0.19% | 415.790 us | 0.11% | 711.172G |   1250x | 411.387 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 295698432 |     10x | 320.243 us | 0.34% | 305.152 us | 0.00% | 969.020G |   1705x | 301.491 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 295698432 |     10x | 301.644 us | 0.30% | 286.720 us | 0.00% |   1.031T |   1827x | 282.437 us |        0 ULP |
|   div |       uFP64_DualPipe | 166330368 |    398x | 231.789 us | 0.38% | 217.163 us | 0.27% | 765.924G |   2363x | 212.004 us |       finite |
|   div |          uFP64_Exact | 295698432 |    322x | 565.723 us | 0.22% | 551.032 us | 0.18% | 536.627G |    949x | 546.408 us |        0 ULP |
|  sqrt |          uFP64_Exact | 295698432 |    310x | 421.093 us | 0.32% | 406.473 us | 0.27% | 727.473G |   1278x | 402.427 us |        0 ULP |
| rsqrt |          uFP64_Exact | 295698432 |     10x | 316.332 us | 0.24% | 301.056 us | 0.00% | 982.204G |   1732x | 296.856 us |        0 ULP |
|   div |   uFP64_Exact_Native | 295698432 |    302x | 562.557 us | 0.28% | 547.884 us | 0.24% | 539.710G |    952x | 543.562 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 295698432 |    304x | 421.124 us | 0.35% | 406.515 us | 0.29% | 727.398G |   1279x | 402.434 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 295698432 |     10x | 316.365 us | 0.37% | 301.056 us | 0.00% | 982.204G |   1728x | 296.847 us |        0 ULP |
|   div |            SoftFloat | 295698432 |    334x |   1.237 ms | 0.20% |   1.223 ms | 0.19% | 241.854G |    429x |   1.221 ms |        0 ULP |
|  sqrt |            SoftFloat | 295698432 |    408x | 892.062 us | 0.18% | 877.426 us | 0.16% | 337.007G |    597x | 874.861 us |        0 ULP |
|  sqrt |         Mesa_float64 | 295698432 |    306x |   1.627 ms | 0.18% |   1.612 ms | 0.18% | 183.396G |    325x |   1.611 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 175570944 |    304x | 316.632 us | 0.40% | 301.894 us | 0.34% | 581.565G |   1720x | 297.748 us |       finite |
|   div |    CCCL_fp64emu_high | 295698432 |     10x |   1.314 ms | 0.09% |   1.298 ms | 0.00% | 227.735G |    404x |   1.296 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 295698432 |    320x |   1.180 ms | 0.19% |   1.166 ms | 0.18% | 253.652G |    450x |   1.163 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 295698432 |    336x |   2.433 ms | 0.07% |   2.418 ms | 0.07% | 122.290G |    336x |   2.416 ms |        0 ULP |
|   div | CCCL_fp64emu_unp_mid | 295698432 |    304x |   1.171 ms | 0.16% |   1.156 ms | 0.16% | 255.714G |    454x |   1.153 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 295698432 |    364x |   1.085 ms | 0.17% |   1.070 ms | 0.16% | 276.353G |    488x |   1.066 ms |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 295698432 |    510x |   2.094 ms | 0.07% |   2.079 ms | 0.07% | 142.214G |    510x |   2.077 ms | rel 1.76e-16 |

## bench_math

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Op       | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |    SlowPath    |
|---------------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|----------------|
|           log | Narrow |        Native_FP64 | 147849216 |    316x |   5.665 ms | 0.03% |   5.651 ms | 0.03% |  26.165G |    316x |   5.648 ms |        0 ULP |              - |
|          log2 | Narrow |        Native_FP64 | 147849216 |    340x |   6.056 ms | 0.03% |   6.041 ms | 0.02% |  24.474G |    340x |   6.039 ms |        0 ULP |              - |
|         log10 | Narrow |        Native_FP64 | 147849216 |    378x |   6.058 ms | 0.03% |   6.042 ms | 0.02% |  24.472G |    378x |   6.039 ms |        0 ULP |              - |
|         log1p | Narrow |        Native_FP64 | 147849216 |    326x |   9.922 ms | 0.02% |   9.905 ms | 0.02% |  14.926G |    326x |   9.903 ms |        0 ULP |              - |
|           exp | Narrow |        Native_FP64 | 147849216 |    336x |   3.100 ms | 0.05% |   3.084 ms | 0.04% |  47.946G |    336x |   3.081 ms |        0 ULP |              - |
|          exp2 | Narrow |        Native_FP64 | 147849216 |    324x |   3.293 ms | 0.05% |   3.277 ms | 0.04% |  45.119G |    324x |   3.274 ms |        0 ULP |              - |
|         exp10 | Narrow |        Native_FP64 | 147849216 |    608x |   3.485 ms | 0.04% |   3.469 ms | 0.03% |  42.622G |    608x |   3.466 ms |        0 ULP |              - |
|         expm1 | Narrow |        Native_FP64 | 147849216 |    588x |   3.823 ms | 0.04% |   3.807 ms | 0.04% |  38.836G |    588x |   3.804 ms |        0 ULP |              - |
|           sin | Narrow |        Native_FP64 | 147849216 |    416x |   3.769 ms | 0.05% |   3.753 ms | 0.04% |  39.396G |    416x |   3.750 ms |        0 ULP |              - |
|           cos | Narrow |        Native_FP64 | 147849216 |    342x |   3.769 ms | 0.05% |   3.753 ms | 0.04% |  39.394G |    342x |   3.751 ms |        0 ULP |              - |
|           tan | Narrow |        Native_FP64 | 147849216 |    310x |   5.177 ms | 0.03% |   5.161 ms | 0.02% |  28.647G |    310x |   5.158 ms |        0 ULP |              - |
|        sincos | Narrow |        Native_FP64 | 147849216 |    416x |   4.979 ms | 0.03% |   4.963 ms | 0.03% |  29.793G |    416x |   4.960 ms |        0 ULP |              - |
|         sinpi | Narrow |        Native_FP64 | 147849216 |    508x |   3.595 ms | 0.05% |   3.579 ms | 0.04% |  41.310G |    508x |   3.576 ms |        0 ULP |              - |
|         cospi | Narrow |        Native_FP64 | 147849216 |    366x |   3.230 ms | 0.05% |   3.213 ms | 0.04% |  46.010G |    366x |   3.211 ms |        0 ULP |              - |
|      sincospi | Narrow |        Native_FP64 | 147849216 |    374x |   5.173 ms | 0.03% |   5.157 ms | 0.02% |  28.672G |    374x |   5.154 ms |        0 ULP |              - |
|          atan | Narrow |        Native_FP64 | 147849216 |    432x |   4.814 ms | 0.03% |   4.798 ms | 0.03% |  30.815G |    432x |   4.795 ms |        0 ULP |              - |
|         atan2 | Narrow |        Native_FP64 | 147849216 |    374x |   6.997 ms | 0.02% |   6.980 ms | 0.02% |  21.181G |    374x |   6.977 ms |        0 ULP |              - |
|          asin | Narrow |        Native_FP64 | 147849216 |    426x |   8.145 ms | 0.02% |   8.129 ms | 0.02% |  18.188G |    426x |   8.126 ms |        0 ULP |              - |
|          acos | Narrow |        Native_FP64 | 147849216 |    310x |   8.903 ms | 0.02% |   8.886 ms | 0.02% |  16.638G |    310x |   8.884 ms |        0 ULP |              - |
|           pow | Narrow |        Native_FP64 | 147849216 |    428x |  16.051 ms | 0.02% |  16.035 ms | 0.01% |   9.221G |    428x |  16.031 ms |        0 ULP |              - |
|          powi | Narrow |        Native_FP64 | 147849216 |    340x |  16.250 ms | 0.02% |  16.234 ms | 0.02% |   9.108G |    340x |  16.230 ms |        0 ULP |              - |
|          cbrt | Narrow |        Native_FP64 | 147849216 |    302x |   2.596 ms | 0.06% |   2.580 ms | 0.05% |  57.312G |    302x |   2.577 ms |        0 ULP |              - |
|         rcbrt | Narrow |        Native_FP64 | 147849216 |    352x |   3.165 ms | 0.05% |   3.148 ms | 0.04% |  46.962G |    352x |   3.146 ms |        0 ULP |              - |
|         hypot | Narrow |        Native_FP64 | 147849216 |    382x |   2.868 ms | 0.06% |   2.851 ms | 0.05% |  51.852G |    382x |   2.849 ms |        0 ULP |              - |
|        rhypot | Narrow |        Native_FP64 | 147849216 |    428x |   2.280 ms | 0.07% |   2.264 ms | 0.05% |  65.318G |    428x |   2.261 ms |        0 ULP |              - |
|        norm3d | Narrow |        Native_FP64 | 147849216 |    316x |   4.212 ms | 0.03% |   4.196 ms | 0.03% |  35.237G |    316x |   4.193 ms |        0 ULP |              - |
|        norm4d | Narrow |        Native_FP64 | 147849216 |    390x |   4.973 ms | 0.03% |   4.957 ms | 0.03% |  29.829G |    390x |   4.954 ms |        0 ULP |              - |
|       rnorm3d | Narrow |        Native_FP64 | 147849216 |    386x |   4.235 ms | 0.04% |   4.219 ms | 0.03% |  35.047G |    386x |   4.216 ms |        0 ULP |              - |
|       rnorm4d | Narrow |        Native_FP64 | 147849216 |    590x |   4.998 ms | 0.03% |   4.981 ms | 0.02% |  29.680G |    590x |   4.979 ms |        0 ULP |              - |
|          norm | Narrow |        Native_FP64 | 147849216 |    318x |   5.877 ms | 0.02% |   5.860 ms | 0.02% |  25.229G |    318x |   5.858 ms |        0 ULP |              - |
|         rnorm | Narrow |        Native_FP64 | 147849216 |    594x |   5.485 ms | 0.03% |   5.468 ms | 0.02% |  27.037G |    594x |   5.465 ms |        0 ULP |              - |
|          sinh | Narrow |        Native_FP64 | 147849216 |    314x |   1.923 ms | 0.06% |   1.906 ms | 0.04% |  77.559G |    314x |   1.904 ms |        0 ULP |              - |
|          cosh | Narrow |        Native_FP64 | 147849216 |    406x |   4.009 ms | 0.04% |   3.992 ms | 0.03% |  37.033G |    406x |   3.989 ms |        0 ULP |              - |
|          tanh | Narrow |        Native_FP64 | 147849216 |    308x |   7.206 ms | 0.03% |   7.189 ms | 0.03% |  20.565G |    308x |   7.187 ms |        0 ULP |              - |
|         asinh | Narrow |        Native_FP64 | 147849216 |    430x |  12.332 ms | 0.02% |  12.316 ms | 0.01% |  12.005G |    430x |  12.314 ms |        0 ULP |              - |
|         acosh | Narrow |        Native_FP64 | 147849216 |    324x |   7.873 ms | 0.02% |   7.857 ms | 0.02% |  18.818G |    324x |   7.854 ms |        0 ULP |              - |
|         atanh | Narrow |        Native_FP64 | 147849216 |    366x |   7.875 ms | 0.02% |   7.859 ms | 0.02% |  18.814G |    366x |   7.856 ms |        0 ULP |              - |
|           erf | Narrow |        Native_FP64 | 147849216 |    310x |   8.757 ms | 0.02% |   8.741 ms | 0.02% |  16.914G |    310x |   8.738 ms |        0 ULP |              - |
|          erfc | Narrow |        Native_FP64 | 147849216 |    420x |  11.890 ms | 0.02% |  11.873 ms | 0.02% |  12.452G |    420x |  11.871 ms |        0 ULP |              - |
|         erfcx | Narrow |        Native_FP64 | 147849216 |    308x |   7.902 ms | 0.02% |   7.885 ms | 0.02% |  18.750G |    308x |   7.883 ms |        0 ULP |              - |
|        erfinv | Narrow |        Native_FP64 | 147849216 |    338x |   9.510 ms | 0.02% |   9.493 ms | 0.02% |  15.574G |    338x |   9.490 ms |        0 ULP |              - |
|       erfcinv | Narrow |        Native_FP64 | 147849216 |    424x |  10.082 ms | 0.02% |  10.066 ms | 0.02% |  14.688G |    424x |  10.063 ms |        0 ULP |              - |
|       normcdf | Narrow |        Native_FP64 | 147849216 |    566x |  13.998 ms | 0.01% |  13.981 ms | 0.01% |  10.575G |    566x |  13.978 ms |        0 ULP |              - |
|    normcdfinv | Narrow |        Native_FP64 | 147849216 |    342x |  10.853 ms | 0.02% |  10.836 ms | 0.02% |  13.644G |    342x |  10.833 ms |        0 ULP |              - |
|        lgamma | Narrow |        Native_FP64 | 147849216 |    344x |  13.387 ms | 0.03% |  13.371 ms | 0.03% |  11.057G |    344x |  13.368 ms |        0 ULP |              - |
|        tgamma | Narrow |        Native_FP64 | 147849216 |    498x |   6.025 ms | 0.04% |   6.009 ms | 0.02% |  24.606G |    498x |   6.006 ms |        0 ULP |              - |
| cyl_bessel_i0 | Narrow |        Native_FP64 | 147849216 |    488x |   3.868 ms | 0.04% |   3.852 ms | 0.03% |  38.381G |    488x |   3.849 ms |        0 ULP |              - |
| cyl_bessel_i1 | Narrow |        Native_FP64 | 147849216 |    346x |   4.044 ms | 0.04% |   4.028 ms | 0.03% |  36.709G |    346x |   4.025 ms |        0 ULP |              - |
|            j0 | Narrow |        Native_FP64 | 147849216 |    304x |   4.263 ms | 0.04% |   4.247 ms | 0.03% |  34.815G |    304x |   4.244 ms |        0 ULP |              - |
|            j1 | Narrow |        Native_FP64 | 147849216 |    392x |   4.262 ms | 0.03% |   4.245 ms | 0.03% |  34.825G |    392x |   4.243 ms |        0 ULP |              - |
|            y0 | Narrow |        Native_FP64 | 147849216 |    482x |  12.985 ms | 0.02% |  12.968 ms | 0.01% |  11.401G |    482x |  12.966 ms |        0 ULP |              - |
|            y1 | Narrow |        Native_FP64 | 147849216 |    352x |  13.466 ms | 0.02% |  13.450 ms | 0.02% |  10.993G |    352x |  13.447 ms |        0 ULP |              - |
|            jn | Narrow |        Native_FP64 | 147849216 |    272x |  55.246 ms | 0.02% |  55.229 ms | 0.02% |   2.677G |    272x |  55.225 ms |        0 ULP |              - |
|            yn | Narrow |        Native_FP64 | 147849216 |    501x |  29.885 ms | 0.02% |  29.868 ms | 0.02% |   4.950G |    501x |  29.866 ms |        0 ULP |              - |
|           log |   Wide |        Native_FP64 | 147849216 |    464x |   5.885 ms | 0.03% |   5.869 ms | 0.02% |  25.193G |    464x |   5.866 ms |        0 ULP |              - |
|          log2 |   Wide |        Native_FP64 | 147849216 |    372x |   6.266 ms | 0.03% |   6.250 ms | 0.02% |  23.655G |    372x |   6.248 ms |        0 ULP |              - |
|         log10 |   Wide |        Native_FP64 | 147849216 |    434x |   6.266 ms | 0.03% |   6.250 ms | 0.03% |  23.655G |    434x |   6.248 ms |        0 ULP |              - |
|         log1p |   Wide |        Native_FP64 | 147849216 |    354x |  10.154 ms | 0.02% |  10.137 ms | 0.02% |  14.584G |    354x |  10.136 ms |        0 ULP |              - |
|           exp |   Wide |        Native_FP64 | 147849216 |    282x |   3.303 ms | 0.03% |   3.287 ms | 0.02% |  44.981G |    282x |   3.284 ms |        0 ULP |              - |
|          exp2 |   Wide |        Native_FP64 | 147849216 |    306x |   3.495 ms | 0.04% |   3.479 ms | 0.03% |  42.498G |    306x |   3.476 ms |        0 ULP |              - |
|         exp10 |   Wide |        Native_FP64 | 147849216 |    392x |   3.685 ms | 0.05% |   3.668 ms | 0.04% |  40.303G |    392x |   3.666 ms |        0 ULP |              - |
|         expm1 |   Wide |        Native_FP64 | 147849216 |    304x |   4.418 ms | 0.03% |   4.401 ms | 0.03% |  33.592G |    304x |   4.398 ms |        0 ULP |              - |
|           sin |   Wide |        Native_FP64 | 147849216 |    330x |   4.016 ms | 0.04% |   4.000 ms | 0.04% |  36.963G |    330x |   3.998 ms |        0 ULP |              - |
|           cos |   Wide |        Native_FP64 | 147849216 |    308x |   4.016 ms | 0.04% |   4.000 ms | 0.04% |  36.966G |    308x |   3.997 ms |        0 ULP |              - |
|           tan |   Wide |        Native_FP64 | 147849216 |    334x |   6.731 ms | 0.04% |   6.717 ms | 0.04% |  22.012G |    334x |   6.715 ms |        0 ULP |              - |
|        sincos |   Wide |        Native_FP64 | 147849216 |    374x |   5.179 ms | 0.03% |   5.164 ms | 0.03% |  28.630G |    374x |   5.162 ms |        0 ULP |              - |
|         sinpi |   Wide |        Native_FP64 | 147849216 |    358x |   3.778 ms | 0.04% |   3.762 ms | 0.03% |  39.301G |    358x |   3.759 ms |        0 ULP |              - |
|         cospi |   Wide |        Native_FP64 | 147849216 |    308x |   3.404 ms | 0.04% |   3.388 ms | 0.03% |  43.645G |    308x |   3.385 ms |        0 ULP |              - |
|      sincospi |   Wide |        Native_FP64 | 147849216 |    472x |   5.374 ms | 0.03% |   5.358 ms | 0.03% |  27.596G |    472x |   5.356 ms |        0 ULP |              - |
|          atan |   Wide |        Native_FP64 | 147849216 |    438x |   5.737 ms | 0.03% |   5.720 ms | 0.03% |  25.846G |    438x |   5.717 ms |        0 ULP |              - |
|         atan2 |   Wide |        Native_FP64 | 147849216 |    368x |   7.210 ms | 0.03% |   7.194 ms | 0.02% |  20.552G |    368x |   7.191 ms |        0 ULP |              - |
|          asin |   Wide |        Native_FP64 | 147849216 |    452x |   8.362 ms | 0.03% |   8.346 ms | 0.02% |  17.715G |    452x |   8.344 ms |        0 ULP |              - |
|          acos |   Wide |        Native_FP64 | 147849216 |    392x |   9.133 ms | 0.03% |   9.117 ms | 0.02% |  16.217G |    392x |   9.115 ms |        0 ULP |              - |
|           pow |   Wide |        Native_FP64 | 147849216 |    396x |  16.259 ms | 0.02% |  16.243 ms | 0.02% |   9.102G |    396x |  16.245 ms |        0 ULP |              - |
|          powi |   Wide |        Native_FP64 | 147849216 |    364x |  16.454 ms | 0.02% |  16.438 ms | 0.02% |   8.995G |    364x |  16.437 ms |        0 ULP |              - |
|          cbrt |   Wide |        Native_FP64 | 147849216 |    394x |   2.808 ms | 0.04% |   2.791 ms | 0.03% |  52.966G |    394x |   2.789 ms |        0 ULP |              - |
|         rcbrt |   Wide |        Native_FP64 | 147849216 |    358x |   3.377 ms | 0.04% |   3.361 ms | 0.03% |  43.987G |    358x |   3.359 ms |        0 ULP |              - |
|         hypot |   Wide |        Native_FP64 | 147849216 |    352x |   3.074 ms | 0.05% |   3.058 ms | 0.04% |  48.348G |    352x |   3.055 ms |        0 ULP |              - |
|        rhypot |   Wide |        Native_FP64 | 147849216 |    334x |   2.490 ms | 0.05% |   2.474 ms | 0.04% |  59.771G |    334x |   2.471 ms |        0 ULP |              - |
|        norm3d |   Wide |        Native_FP64 | 147849216 |    366x |   4.419 ms | 0.04% |   4.403 ms | 0.03% |  33.582G |    366x |   4.400 ms |        0 ULP |              - |
|        norm4d |   Wide |        Native_FP64 | 147849216 |    616x |   5.180 ms | 0.03% |   5.164 ms | 0.03% |  28.629G |    616x |   5.162 ms |        0 ULP |              - |
|       rnorm3d |   Wide |        Native_FP64 | 147849216 |    374x |   4.430 ms | 0.03% |   4.414 ms | 0.03% |  33.498G |    374x |   4.412 ms |        0 ULP |              - |
|       rnorm4d |   Wide |        Native_FP64 | 147849216 |    306x |   5.193 ms | 0.03% |   5.177 ms | 0.03% |  28.558G |    306x |   5.176 ms |        0 ULP |              - |
|          norm |   Wide |        Native_FP64 | 147849216 |    532x |   6.076 ms | 0.03% |   6.060 ms | 0.03% |  24.397G |    532x |   6.059 ms |        0 ULP |              - |
|         rnorm |   Wide |        Native_FP64 | 147849216 |    302x |   5.689 ms | 0.02% |   5.673 ms | 0.02% |  26.061G |    302x |   5.671 ms |        0 ULP |              - |
|          sinh |   Wide |        Native_FP64 | 147849216 |    308x |   7.725 ms | 0.03% |   7.708 ms | 0.03% |  19.181G |    308x |   7.706 ms |        0 ULP |              - |
|          cosh |   Wide |        Native_FP64 | 147849216 |    330x |   4.214 ms | 0.04% |   4.198 ms | 0.03% |  35.223G |    330x |   4.195 ms |        0 ULP |              - |
|          tanh |   Wide |        Native_FP64 | 147849216 |    428x |   7.425 ms | 0.03% |   7.409 ms | 0.02% |  19.955G |    428x |   7.406 ms |        0 ULP |              - |
|         asinh |   Wide |        Native_FP64 | 147849216 |    338x |  12.549 ms | 0.02% |  12.533 ms | 0.02% |  11.797G |    338x |  12.532 ms |        0 ULP |              - |
|         acosh |   Wide |        Native_FP64 | 147849216 |    330x |  12.153 ms | 0.02% |  12.136 ms | 0.02% |  12.182G |    330x |  12.135 ms |        0 ULP |              - |
|         atanh |   Wide |        Native_FP64 | 147849216 |    326x |   8.089 ms | 0.03% |   8.073 ms | 0.02% |  18.314G |    326x |   8.072 ms |        0 ULP |              - |
|           erf |   Wide |        Native_FP64 | 147849216 |    418x |   8.961 ms | 0.02% |   8.945 ms | 0.02% |  16.529G |    418x |   8.942 ms |        0 ULP |              - |
|          erfc |   Wide |        Native_FP64 | 147849216 |    376x |  12.097 ms | 0.02% |  12.081 ms | 0.02% |  12.239G |    376x |  12.079 ms |        0 ULP |              - |
|         erfcx |   Wide |        Native_FP64 | 147849216 |    362x |  14.521 ms | 0.02% |  14.505 ms | 0.02% |  10.193G |    362x |  14.504 ms |        0 ULP |              - |
|        erfinv |   Wide |        Native_FP64 | 147849216 |    388x |   9.717 ms | 0.03% |   9.700 ms | 0.03% |  15.242G |    388x |   9.700 ms |        0 ULP |              - |
|       erfcinv |   Wide |        Native_FP64 | 147849216 |    318x |  10.292 ms | 0.02% |  10.277 ms | 0.02% |  14.386G |    318x |  10.277 ms |        0 ULP |              - |
|       normcdf |   Wide |        Native_FP64 | 147849216 |    346x |  14.203 ms | 0.02% |  14.189 ms | 0.02% |  10.420G |    346x |  14.188 ms |        0 ULP |              - |
|    normcdfinv |   Wide |        Native_FP64 | 147849216 |    384x |  11.058 ms | 0.03% |  11.043 ms | 0.02% |  13.388G |    384x |  11.041 ms |        0 ULP |              - |
|        lgamma |   Wide |        Native_FP64 | 147849216 |    426x |  32.025 ms | 0.02% |  32.008 ms | 0.02% |   4.619G |    426x |  32.011 ms |        0 ULP |              - |
|        tgamma |   Wide |        Native_FP64 | 147849216 |    278x |  54.062 ms | 0.02% |  54.045 ms | 0.02% |   2.736G |    278x |  54.048 ms |        0 ULP |              - |
| cyl_bessel_i0 |   Wide |        Native_FP64 | 147849216 |    352x |  12.484 ms | 0.02% |  12.468 ms | 0.02% |  11.859G |    352x |  12.466 ms |        0 ULP |              - |
| cyl_bessel_i1 |   Wide |        Native_FP64 | 147849216 |    302x |  12.623 ms | 0.02% |  12.607 ms | 0.02% |  11.728G |    302x |  12.606 ms |        0 ULP |              - |
|            j0 |   Wide |        Native_FP64 | 147849216 |    326x |  19.684 ms | 0.02% |  19.668 ms | 0.02% |   7.517G |    326x |  19.671 ms |        0 ULP |              - |
|            j1 |   Wide |        Native_FP64 | 147849216 |    380x |  19.879 ms | 0.02% |  19.862 ms | 0.02% |   7.444G |    380x |  19.866 ms |        0 ULP |              - |
|            y0 |   Wide |        Native_FP64 | 147849216 |    360x |  27.186 ms | 0.01% |  27.169 ms | 0.01% |   5.442G |    360x |  27.167 ms |        0 ULP |              - |
|            y1 |   Wide |        Native_FP64 | 147849216 |    448x |  29.683 ms | 0.02% |  29.667 ms | 0.02% |   4.984G |    448x |  29.664 ms |        0 ULP |              - |
|            jn |   Wide |        Native_FP64 | 147849216 |    166x |  90.557 ms | 0.02% |  90.539 ms | 0.02% |   1.633G |    166x |  90.551 ms |        0 ULP |              - |
|            yn |   Wide |        Native_FP64 | 147849216 |    247x |  60.714 ms | 0.05% |  60.697 ms | 0.05% |   2.436G |    247x |  60.698 ms |        0 ULP |              - |
|           log | Narrow |        uFP64_Exact | 147849216 |    518x |   2.724 ms | 0.49% |   2.708 ms | 0.50% |  54.603G |    518x |   2.708 ms | rel 1.54e-16 | 0.0008% (1195) |
|          log2 | Narrow |        uFP64_Exact | 147849216 |    374x |   2.853 ms | 0.37% |   2.837 ms | 0.37% |  52.118G |    374x |   2.835 ms | rel 4.11e-16 | 0.0008% (1119) |
|         log10 | Narrow |        uFP64_Exact | 147849216 |    422x |   2.928 ms | 0.34% |   2.912 ms | 0.34% |  50.772G |    422x |   2.910 ms | rel 3.50e-16 | 0.0007% (1057) |
|         log1p | Narrow |        uFP64_Exact | 147849216 |    404x |   3.330 ms | 0.37% |   3.314 ms | 0.37% |  44.614G |    404x |   3.312 ms | rel 2.87e-16 | 0.0008% (1159) |
|           exp | Narrow |        uFP64_Exact | 147849216 |    312x |   1.851 ms | 0.47% |   1.835 ms | 0.48% |  80.593G |    312x |   1.835 ms | rel 2.70e-16 |  0.0001% (151) |
|          exp2 | Narrow |        uFP64_Exact | 147849216 |    374x |   1.965 ms | 0.21% |   1.949 ms | 0.21% |  75.841G |    374x |   1.950 ms | rel 3.17e-16 |  0.0001% (142) |
|         exp10 | Narrow |        uFP64_Exact | 147849216 |    356x |   1.933 ms | 0.11% |   1.916 ms | 0.09% |  77.152G |    356x |   1.916 ms | rel 2.72e-16 |   0.0001% (75) |
|         expm1 | Narrow |        uFP64_Exact | 147849216 |    368x |   2.101 ms | 0.93% |   2.085 ms | 0.93% |  70.916G |    368x |   2.084 ms | rel 3.48e-16 |  0.0004% (604) |
|           sin | Narrow |        uFP64_Exact | 147849216 |    352x |   1.931 ms | 0.74% |   1.915 ms | 0.75% |  77.219G |    352x |   1.913 ms | rel 2.38e-16 |  0.0001% (206) |
|           cos | Narrow |        uFP64_Exact | 147849216 |    380x |   1.848 ms | 0.23% |   1.832 ms | 0.22% |  80.717G |    380x |   1.831 ms | rel 2.58e-16 |  0.0001% (155) |
|           tan | Narrow |        uFP64_Exact | 147849216 |    340x |   2.557 ms | 0.41% |   2.541 ms | 0.41% |  58.179G |    340x |   2.537 ms | rel 2.04e-16 |  0.0002% (280) |
|        sincos | Narrow |        uFP64_Exact | 147849216 |    402x |   2.710 ms | 0.25% |   2.694 ms | 0.25% |  54.890G |    402x |   2.691 ms | rel 1.67e-16 |  0.0002% (361) |
|         sinpi | Narrow |        uFP64_Exact | 147849216 |    348x |   1.968 ms | 0.42% |   1.952 ms | 0.42% |  75.735G |    348x |   1.951 ms | rel 2.49e-16 |  0.0002% (253) |
|         cospi | Narrow |        uFP64_Exact | 147849216 |    386x |   2.054 ms | 0.49% |   2.039 ms | 0.50% |  72.512G |    386x |   2.038 ms | rel 7.60e-13 |  0.0002% (274) |
|      sincospi | Narrow |        uFP64_Exact | 147849216 |    484x |   2.890 ms | 0.62% |   2.873 ms | 0.63% |  51.458G |    484x |   2.872 ms | rel 2.65e-16 | 0.0011% (1687) |
|          atan | Narrow |        uFP64_Exact | 147849216 |    482x |   2.459 ms | 0.50% |   2.442 ms | 0.50% |  60.536G |    482x |   2.440 ms | rel 2.47e-16 |  0.0004% (569) |
|         atan2 | Narrow |        uFP64_Exact | 147849216 |    394x |   2.580 ms | 0.73% |   2.564 ms | 0.73% |  57.659G |    394x |   2.563 ms | rel 3.14e-16 |  0.0004% (569) |
|          asin | Narrow |        uFP64_Exact | 147849216 |    576x |   4.953 ms | 0.04% |   4.937 ms | 0.03% |  29.947G |    576x |   4.935 ms | rel 4.11e-16 |   0.0000% (20) |
|          acos | Narrow |        uFP64_Exact | 147849216 |    312x |   4.567 ms | 0.08% |   4.550 ms | 0.08% |  32.491G |    312x |   4.548 ms | rel 2.18e-16 |   0.0000% (36) |
|           pow | Narrow |        uFP64_Exact | 147849216 |    756x |   7.046 ms | 0.84% |   7.030 ms | 0.84% |  21.032G |    756x |   7.024 ms | rel 2.99e-16 | 0.0061% (9088) |
|          powi | Narrow |        uFP64_Exact | 147849216 |    410x |   1.481 ms | 1.04% |   1.465 ms | 1.04% | 100.939G |    410x |   1.464 ms | rel 3.70e-16 |   0.0001% (74) |
|          cbrt | Narrow |        uFP64_Exact | 147849216 |    330x |   1.245 ms | 0.17% |   1.229 ms | 0.15% | 120.297G |    427x |   1.225 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow |        uFP64_Exact | 147849216 |    404x |   1.526 ms | 0.12% |   1.510 ms | 0.11% |  97.918G |    404x |   1.506 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow |        uFP64_Exact | 147849216 |    512x |   1.213 ms | 0.16% |   1.197 ms | 0.15% | 123.522G |    512x |   1.193 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow |        uFP64_Exact | 147849216 |    384x |   1.554 ms | 0.12% |   1.538 ms | 0.10% |  96.129G |    384x |   1.535 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow |        uFP64_Exact | 147849216 |    370x |   1.410 ms | 0.11% |   1.393 ms | 0.09% | 106.106G |    376x |   1.390 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow |        uFP64_Exact | 147849216 |    408x |   1.587 ms | 0.12% |   1.571 ms | 0.10% |  94.120G |    408x |   1.567 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow |        uFP64_Exact | 147849216 |    552x |   1.722 ms | 0.11% |   1.706 ms | 0.10% |  86.654G |    552x |   1.703 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow |        uFP64_Exact | 147849216 |    300x |   1.867 ms | 0.10% |   1.851 ms | 0.08% |  79.893G |    300x |   1.847 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow |        uFP64_Exact | 147849216 |    428x |   1.474 ms | 0.14% |   1.458 ms | 0.12% | 101.407G |    428x |   1.454 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow |        uFP64_Exact | 147849216 |    426x |   1.676 ms | 0.11% |   1.660 ms | 0.09% |  89.083G |    426x |   1.656 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow |        uFP64_Exact | 147849216 |    318x |   1.511 ms | 0.65% |   1.495 ms | 0.65% |  98.917G |    351x |   1.493 ms | rel 4.19e-16 |  0.0002% (281) |
|          cosh | Narrow |        uFP64_Exact | 147849216 |    314x |   2.447 ms | 0.30% |   2.431 ms | 0.30% |  60.826G |    314x |   2.428 ms | rel 3.91e-16 |  0.0001% (129) |
|          tanh | Narrow |        uFP64_Exact | 147849216 |    354x |   2.819 ms | 0.33% |   2.803 ms | 0.33% |  52.745G |    354x |   2.801 ms | rel 2.49e-16 |  0.0002% (278) |
|         asinh | Narrow |        uFP64_Exact | 147849216 |    468x |   4.141 ms | 0.33% |   4.125 ms | 0.33% |  35.844G |    468x |   4.122 ms | rel 2.44e-16 |  0.0002% (292) |
|         acosh | Narrow |        uFP64_Exact | 147849216 |    392x |   4.756 ms | 0.15% |   4.740 ms | 0.15% |  31.193G |    392x |   4.739 ms | rel 3.55e-16 |  0.0002% (266) |
|         atanh | Narrow |        uFP64_Exact | 147849216 |    476x |   4.404 ms | 0.65% |   4.387 ms | 0.65% |  33.700G |    476x |   4.385 ms | rel 3.98e-16 | 0.0007% (1098) |
|           erf | Narrow |        uFP64_Exact | 147849216 |    400x |   3.027 ms | 0.25% |   3.010 ms | 0.24% |  49.111G |    400x |   3.009 ms | rel 2.25e-16 |  0.0002% (279) |
|          erfc | Narrow |        uFP64_Exact | 147849216 |    362x |   3.223 ms | 0.49% |   3.206 ms | 0.49% |  46.114G |    362x |   3.205 ms | rel 2.34e-16 | 0.0015% (2245) |
|         erfcx | Narrow |        uFP64_Exact | 147849216 |    374x |   2.643 ms | 0.29% |   2.627 ms | 0.29% |  56.279G |    374x |   2.627 ms | rel 3.57e-16 |   0.0000% (59) |
|        erfinv | Narrow |        uFP64_Exact | 147849216 |    358x |   4.228 ms | 0.52% |   4.212 ms | 0.52% |  35.104G |    358x |   4.207 ms | rel 4.54e-16 |    0.0000% (6) |
|       erfcinv | Narrow |        uFP64_Exact | 147849216 |    388x |   4.443 ms | 0.27% |   4.427 ms | 0.27% |  33.399G |    388x |   4.422 ms | rel 5.58e-16 |    0.0000% (7) |
|       normcdf | Narrow |        uFP64_Exact | 147849216 |    362x |   3.437 ms | 1.00% |   3.420 ms | 1.00% |  43.226G |    362x |   3.417 ms | rel 3.25e-16 |  0.0002% (265) |
|    normcdfinv | Narrow |        uFP64_Exact | 147849216 |    370x |   4.411 ms | 0.19% |   4.395 ms | 0.19% |  33.644G |    370x |   4.392 ms | rel 1.09e-13 |   0.0000% (13) |
|        lgamma | Narrow |        uFP64_Exact | 147849216 |    550x |   8.750 ms | 0.41% |   8.733 ms | 0.41% |  16.930G |    550x |   8.733 ms | rel 3.87e-16 |  0.0001% (160) |
|        tgamma | Narrow |        uFP64_Exact | 147849216 |    432x |   4.747 ms | 0.23% |   4.731 ms | 0.23% |  31.253G |    432x |   4.728 ms | rel 3.40e-16 |  0.0001% (113) |
| cyl_bessel_i0 | Narrow |        uFP64_Exact | 147849216 |    328x |   2.217 ms | 0.10% |   2.201 ms | 0.09% |  67.171G |    328x |   2.199 ms | rel 2.08e-16 |    0.0000% (9) |
| cyl_bessel_i1 | Narrow |        uFP64_Exact | 147849216 |    406x |   2.469 ms | 0.11% |   2.453 ms | 0.10% |  60.277G |    406x |   2.450 ms | rel 4.30e-16 |    0.0000% (9) |
|            j0 | Narrow |        uFP64_Exact | 147849216 |    340x |   2.774 ms | 0.11% |   2.758 ms | 0.11% |  53.615G |    340x |   2.755 ms | rel 5.91e-16 |   0.0000% (34) |
|            j1 | Narrow |        uFP64_Exact | 147849216 |    378x |   3.228 ms | 0.21% |   3.212 ms | 0.21% |  46.028G |    378x |   3.209 ms | rel 2.29e-16 |  0.0001% (112) |
|            y0 | Narrow |        uFP64_Exact | 147849216 |    522x |   4.030 ms | 0.38% |   4.014 ms | 0.38% |  36.837G |    522x |   4.011 ms | rel 4.94e-16 |  0.0001% (145) |
|            y1 | Narrow |        uFP64_Exact | 147849216 |    412x |   4.116 ms | 0.28% |   4.100 ms | 0.28% |  36.063G |    412x |   4.098 ms | rel 5.40e-16 |  0.0002% (330) |
|            jn | Narrow |        uFP64_Exact | 147849216 |    342x |  26.175 ms | 0.02% |  26.158 ms | 0.02% |   5.652G |    342x |  26.156 ms | rel 4.24e-16 |   0.0000% (18) |
|            yn | Narrow |        uFP64_Exact | 147849216 |    660x |  15.643 ms | 0.61% |  15.626 ms | 0.61% |   9.462G |    660x |  15.617 ms | rel 7.72e-16 |   0.0000% (73) |
|           log |   Wide |        uFP64_Exact | 147849216 |    442x |   3.682 ms | 0.81% |   3.666 ms | 0.81% |  40.333G |    442x |   3.661 ms |        0 ULP | 0.0008% (1176) |
|          log2 |   Wide |        uFP64_Exact | 147849216 |    466x |   3.914 ms | 0.70% |   3.898 ms | 0.71% |  37.928G |    466x |   3.896 ms | rel 2.50e-14 |  0.0006% (953) |
|         log10 |   Wide |        uFP64_Exact | 147849216 |    616x |   3.992 ms | 0.92% |   3.975 ms | 0.92% |  37.192G |    616x |   3.973 ms | rel 2.68e-14 | 0.0010% (1499) |
|         log1p |   Wide |        uFP64_Exact | 147849216 |    358x |   5.994 ms | 0.17% |   5.977 ms | 0.17% |  24.735G |    358x |   5.975 ms |        0 ULP |  0.0006% (863) |
|           exp |   Wide |        uFP64_Exact | 147849216 |    350x |   2.110 ms | 0.32% |   2.094 ms | 0.32% |  70.609G |    350x |   2.091 ms | rel 1.98e-16 |   0.0000% (54) |
|          exp2 |   Wide |        uFP64_Exact | 147849216 |    306x |   2.247 ms | 0.18% |   2.231 ms | 0.17% |  66.283G |    306x |   2.228 ms | rel 2.03e-16 |  0.0001% (124) |
|         exp10 |   Wide |        uFP64_Exact | 147849216 |    316x |   2.195 ms | 0.13% |   2.179 ms | 0.13% |  67.846G |    316x |   2.176 ms | rel 3.90e-16 |   0.0000% (36) |
|         expm1 |   Wide |        uFP64_Exact | 147849216 |    380x |   2.599 ms | 0.36% |   2.583 ms | 0.35% |  57.244G |    380x |   2.579 ms | rel 1.98e-16 |  0.0003% (426) |
|           sin |   Wide |        uFP64_Exact | 147849216 |    412x |   2.282 ms | 0.35% |   2.266 ms | 0.34% |  65.260G |    412x |   2.261 ms | rel 1.32e-15 | 0.0021% (3102) |
|           cos |   Wide |        uFP64_Exact | 147849216 |    542x |   2.244 ms | 0.38% |   2.227 ms | 0.38% |  66.375G |    542x |   2.224 ms | rel 2.84e-16 | 0.0021% (3064) |
|           tan |   Wide |        uFP64_Exact | 147849216 |    430x |   3.167 ms | 0.51% |   3.151 ms | 0.50% |  46.925G |    430x |   3.147 ms | rel 2.93e-16 | 0.0035% (5126) |
|        sincos |   Wide |        uFP64_Exact | 147849216 |    406x |   3.378 ms | 0.38% |   3.361 ms | 0.38% |  43.987G |    406x |   3.357 ms | rel 3.56e-16 | 0.0042% (6166) |
|         sinpi |   Wide |        uFP64_Exact | 147849216 |    358x |   2.254 ms | 0.58% |   2.238 ms | 0.58% |  66.069G |    358x |   2.233 ms | rel 6.21e-16 |  0.0002% (230) |
|         cospi |   Wide |        uFP64_Exact | 147849216 |    336x |   2.251 ms | 0.30% |   2.235 ms | 0.30% |  66.142G |    336x |   2.230 ms | rel 4.34e-16 |  0.0002% (263) |
|      sincospi |   Wide |        uFP64_Exact | 147849216 |    438x |   3.307 ms | 0.38% |   3.290 ms | 0.38% |  44.937G |    438x |   3.283 ms | rel 1.82e-15 | 0.0012% (1795) |
|          atan |   Wide |        uFP64_Exact | 147849216 |    398x |   2.957 ms | 0.29% |   2.941 ms | 0.29% |  50.278G |    398x |   2.938 ms | rel 8.48e-16 |  0.0002% (352) |
|         atan2 |   Wide |        uFP64_Exact | 147849216 |    464x |   3.125 ms | 0.30% |   3.108 ms | 0.30% |  47.567G |    464x |   3.105 ms | rel 6.53e-16 |  0.0003% (493) |
|          asin |   Wide |        uFP64_Exact | 147849216 |    392x |   5.455 ms | 0.09% |   5.439 ms | 0.09% |  27.182G |    392x |   5.436 ms | rel 2.03e-15 |   0.0000% (35) |
|          acos |   Wide |        uFP64_Exact | 147849216 |    346x |   5.976 ms | 0.05% |   5.960 ms | 0.04% |  24.809G |    346x |   5.956 ms | rel 2.86e-16 |   0.0000% (36) |
|           pow |   Wide |        uFP64_Exact | 147849216 |    458x |   8.762 ms | 0.37% |   8.746 ms | 0.37% |  16.905G |    458x |   8.746 ms | rel 3.90e-16 | 0.0063% (9324) |
|          powi |   Wide |        uFP64_Exact | 147849216 |    330x |   1.656 ms | 0.33% |   1.640 ms | 0.33% |  90.131G |    330x |   1.639 ms | rel 6.62e-13 |  0.0001% (105) |
|          cbrt |   Wide |        uFP64_Exact | 147849216 |    382x |   1.319 ms | 0.19% |   1.303 ms | 0.17% | 113.477G |    402x |   1.299 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide |        uFP64_Exact | 147849216 |    352x |   1.606 ms | 0.13% |   1.590 ms | 0.11% |  92.991G |    352x |   1.586 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide |        uFP64_Exact | 147849216 |    306x |   1.475 ms | 0.10% |   1.459 ms | 0.09% | 101.343G |    359x |   1.456 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide |        uFP64_Exact | 147849216 |    426x |   1.757 ms | 0.08% |   1.741 ms | 0.06% |  84.936G |    426x |   1.738 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide |        uFP64_Exact | 147849216 |    314x |   1.694 ms | 0.09% |   1.678 ms | 0.07% |  88.119G |    314x |   1.675 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide |        uFP64_Exact | 147849216 |    342x |   1.897 ms | 0.08% |   1.881 ms | 0.06% |  78.614G |    342x |   1.877 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide |        uFP64_Exact | 147849216 |    308x |   2.001 ms | 0.09% |   1.985 ms | 0.08% |  74.480G |    308x |   1.982 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide |        uFP64_Exact | 147849216 |    348x |   2.197 ms | 0.07% |   2.181 ms | 0.06% |  67.793G |    348x |   2.178 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide |        uFP64_Exact | 147849216 |    382x |   1.940 ms | 0.07% |   1.923 ms | 0.06% |  76.866G |    382x |   1.920 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide |        uFP64_Exact | 147849216 |    300x |   2.147 ms | 0.08% |   2.131 ms | 0.07% |  69.389G |    300x |   2.127 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide |        uFP64_Exact | 147849216 |    398x |   3.783 ms | 0.29% |   3.767 ms | 0.29% |  39.247G |    398x |   3.764 ms | rel 4.23e-16 |  0.0001% (195) |
|          cosh |   Wide |        uFP64_Exact | 147849216 |    388x |   2.783 ms | 0.37% |   2.766 ms | 0.37% |  53.444G |    388x |   2.764 ms | rel 2.10e-16 |  0.0001% (104) |
|          tanh |   Wide |        uFP64_Exact | 147849216 |    364x |   3.531 ms | 0.20% |   3.515 ms | 0.20% |  42.061G |    364x |   3.512 ms | rel 6.44e-16 |  0.0001% (195) |
|         asinh |   Wide |        uFP64_Exact | 147849216 |    536x |   4.916 ms | 0.61% |   4.899 ms | 0.61% |  30.178G |    536x |   4.892 ms | rel 3.42e-15 |  0.0001% (124) |
|         acosh |   Wide |        uFP64_Exact | 147849216 |    438x |   5.504 ms | 0.23% |   5.487 ms | 0.23% |  26.944G |    438x |   5.484 ms | rel 3.73e-16 |  0.0002% (230) |
|         atanh |   Wide |        uFP64_Exact | 147849216 |    428x |   4.477 ms | 0.27% |   4.461 ms | 0.27% |  33.142G |    428x |   4.459 ms | rel 3.15e-15 | 0.0007% (1057) |
|           erf |   Wide |        uFP64_Exact | 147849216 |    534x |   6.618 ms | 0.42% |   6.601 ms | 0.42% |  22.396G |    534x |   6.598 ms | rel 6.02e-16 |  0.0006% (858) |
|          erfc |   Wide |        uFP64_Exact | 147849216 |    498x |   7.149 ms | 0.44% |   7.132 ms | 0.44% |  20.729G |    498x |   7.128 ms | rel 3.59e-16 | 0.0016% (2383) |
|         erfcx |   Wide |        uFP64_Exact | 147849216 |    414x |   9.550 ms | 0.15% |   9.534 ms | 0.15% |  15.508G |    414x |   9.527 ms | rel 3.49e-16 |  0.0001% (194) |
|        erfinv |   Wide |        uFP64_Exact | 147849216 |    390x |   7.280 ms | 0.19% |   7.264 ms | 0.19% |  20.354G |    390x |   7.258 ms | rel 7.62e-15 |   0.0000% (17) |
|       erfcinv |   Wide |        uFP64_Exact | 147849216 |    402x |   6.514 ms | 0.03% |   6.498 ms | 0.03% |  22.753G |    402x |   6.493 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide |        uFP64_Exact | 147849216 |    352x |   8.217 ms | 0.18% |   8.201 ms | 0.18% |  18.028G |    352x |   8.197 ms | rel 2.20e-16 |  0.0005% (719) |
|    normcdfinv |   Wide |        uFP64_Exact | 147849216 |    374x |   8.485 ms | 0.50% |   8.469 ms | 0.50% |  17.458G |    374x |   8.463 ms | rel 1.39e-15 |   0.0000% (18) |
|        lgamma |   Wide |        uFP64_Exact | 147849216 |    706x |  21.140 ms | 0.22% |  21.123 ms | 0.22% |   6.999G |    706x |  21.108 ms | rel 4.29e-16 |  0.0002% (228) |
|        tgamma |   Wide |        uFP64_Exact | 147849216 |    578x |  25.871 ms | 0.20% |  25.854 ms | 0.20% |   5.719G |    578x |  25.838 ms | rel 3.42e-16 |  0.0002% (332) |
| cyl_bessel_i0 |   Wide |        uFP64_Exact | 147849216 |    350x |   8.916 ms | 0.05% |   8.900 ms | 0.05% |  16.612G |    350x |   8.897 ms | rel 3.59e-16 |   0.0000% (18) |
| cyl_bessel_i1 |   Wide |        uFP64_Exact | 147849216 |    312x |   9.011 ms | 0.03% |   8.995 ms | 0.03% |  16.437G |    312x |   8.991 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide |        uFP64_Exact | 147849216 |    596x |  10.888 ms | 0.29% |  10.871 ms | 0.29% |  13.600G |    596x |  10.867 ms | rel 1.15e-14 |  0.0005% (740) |
|            j1 |   Wide |        uFP64_Exact | 147849216 |    590x |  11.486 ms | 0.54% |  11.470 ms | 0.55% |  12.890G |    590x |  11.468 ms | rel 9.83e-13 | 0.0011% (1605) |
|            y0 |   Wide |        uFP64_Exact | 147849216 |    640x |  14.812 ms | 0.57% |  14.795 ms | 0.57% |   9.993G |    640x |  14.786 ms | rel 2.01e-13 | 0.0022% (3269) |
|            y1 |   Wide |        uFP64_Exact | 147849216 |    644x |  12.581 ms | 0.38% |  12.565 ms | 0.38% |  11.767G |    644x |  12.561 ms | rel 1.41e-14 |  0.0006% (838) |
|            jn |   Wide |        uFP64_Exact | 147849216 |    210x |  71.630 ms | 0.07% |  71.613 ms | 0.07% |   2.065G |    210x |  71.596 ms | rel 4.62e-13 |  0.0006% (882) |
|            yn |   Wide |        uFP64_Exact | 147849216 |    380x |  39.366 ms | 0.11% |  39.349 ms | 0.11% |   3.757G |    380x |  39.329 ms | rel 6.55e-16 |  0.0003% (405) |
|           log | Narrow | uFP64_Exact_Native | 147849216 |    364x |   2.725 ms | 0.45% |   2.709 ms | 0.46% |  54.578G |    364x |   2.707 ms | rel 1.54e-16 | 0.0008% (1195) |
|          log2 | Narrow | uFP64_Exact_Native | 147849216 |    448x |   2.853 ms | 0.38% |   2.837 ms | 0.38% |  52.115G |    448x |   2.833 ms | rel 4.11e-16 | 0.0008% (1119) |
|         log10 | Narrow | uFP64_Exact_Native | 147849216 |    444x |   2.927 ms | 0.35% |   2.911 ms | 0.36% |  50.792G |    444x |   2.909 ms | rel 3.50e-16 | 0.0007% (1057) |
|         log1p | Narrow | uFP64_Exact_Native | 147849216 |    408x |   3.331 ms | 0.40% |   3.314 ms | 0.39% |  44.610G |    408x |   3.312 ms | rel 2.87e-16 | 0.0008% (1159) |
|           exp | Narrow | uFP64_Exact_Native | 147849216 |    338x |   1.847 ms | 0.50% |   1.830 ms | 0.50% |  80.772G |    338x |   1.830 ms | rel 2.70e-16 |  0.0001% (151) |
|          exp2 | Narrow | uFP64_Exact_Native | 147849216 |    356x |   1.959 ms | 0.20% |   1.943 ms | 0.19% |  76.088G |    356x |   1.943 ms | rel 3.17e-16 |  0.0001% (142) |
|         exp10 | Narrow | uFP64_Exact_Native | 147849216 |    342x |   1.933 ms | 0.12% |   1.917 ms | 0.11% |  77.116G |    342x |   1.917 ms | rel 2.72e-16 |   0.0001% (75) |
|         expm1 | Narrow | uFP64_Exact_Native | 147849216 |    528x |   2.102 ms | 0.92% |   2.086 ms | 0.92% |  70.870G |    528x |   2.084 ms | rel 3.48e-16 |  0.0004% (604) |
|           sin | Narrow | uFP64_Exact_Native | 147849216 |    402x |   1.935 ms | 0.85% |   1.919 ms | 0.85% |  77.060G |    402x |   1.919 ms | rel 2.38e-16 |  0.0001% (206) |
|           cos | Narrow | uFP64_Exact_Native | 147849216 |    372x |   1.849 ms | 0.23% |   1.833 ms | 0.22% |  80.663G |    372x |   1.832 ms | rel 2.58e-16 |  0.0001% (155) |
|           tan | Narrow | uFP64_Exact_Native | 147849216 |    402x |   2.555 ms | 0.43% |   2.538 ms | 0.43% |  58.245G |    402x |   2.537 ms | rel 2.04e-16 |  0.0002% (280) |
|        sincos | Narrow | uFP64_Exact_Native | 147849216 |    364x |   2.710 ms | 0.23% |   2.694 ms | 0.23% |  54.882G |    364x |   2.691 ms | rel 1.67e-16 |  0.0002% (361) |
|         sinpi | Narrow | uFP64_Exact_Native | 147849216 |    300x |   1.969 ms | 0.31% |   1.953 ms | 0.32% |  75.693G |    300x |   1.951 ms | rel 2.49e-16 |  0.0002% (253) |
|         cospi | Narrow | uFP64_Exact_Native | 147849216 |    394x |   2.055 ms | 0.50% |   2.039 ms | 0.51% |  72.503G |    394x |   2.037 ms | rel 7.60e-13 |  0.0002% (274) |
|      sincospi | Narrow | uFP64_Exact_Native | 147849216 |    436x |   2.888 ms | 0.64% |   2.872 ms | 0.64% |  51.478G |    436x |   2.869 ms | rel 2.65e-16 | 0.0011% (1687) |
|          atan | Narrow | uFP64_Exact_Native | 147849216 |    418x |   2.441 ms | 0.59% |   2.425 ms | 0.59% |  60.978G |    418x |   2.423 ms | rel 2.47e-16 |  0.0004% (569) |
|         atan2 | Narrow | uFP64_Exact_Native | 147849216 |    492x |   2.583 ms | 0.74% |   2.567 ms | 0.75% |  57.602G |    492x |   2.563 ms | rel 3.14e-16 |  0.0004% (569) |
|          asin | Narrow | uFP64_Exact_Native | 147849216 |    352x |   4.952 ms | 0.05% |   4.936 ms | 0.05% |  29.953G |    352x |   4.934 ms | rel 4.11e-16 |   0.0000% (20) |
|          acos | Narrow | uFP64_Exact_Native | 147849216 |    304x |   4.566 ms | 0.08% |   4.549 ms | 0.08% |  32.499G |    304x |   4.548 ms | rel 2.18e-16 |   0.0000% (36) |
|           pow | Narrow | uFP64_Exact_Native | 147849216 |    536x |   7.052 ms | 0.79% |   7.035 ms | 0.79% |  21.015G |    536x |   7.036 ms | rel 2.99e-16 | 0.0061% (9088) |
|          powi | Narrow | uFP64_Exact_Native | 147849216 |    474x |   1.481 ms | 1.03% |   1.465 ms | 1.04% | 100.915G |    474x |   1.462 ms | rel 3.70e-16 |   0.0001% (74) |
|          cbrt | Narrow | uFP64_Exact_Native | 147849216 |    346x |   1.246 ms | 0.17% |   1.230 ms | 0.15% | 120.213G |    427x |   1.227 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow | uFP64_Exact_Native | 147849216 |    484x |   1.526 ms | 0.12% |   1.510 ms | 0.10% |  97.923G |    484x |   1.506 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow | uFP64_Exact_Native | 147849216 |    370x |   1.213 ms | 0.16% |   1.197 ms | 0.14% | 123.484G |    439x |   1.194 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow | uFP64_Exact_Native | 147849216 |    362x |   1.555 ms | 0.12% |   1.539 ms | 0.10% |  96.086G |    362x |   1.535 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow | uFP64_Exact_Native | 147849216 |    370x |   1.411 ms | 0.13% |   1.395 ms | 0.11% | 105.968G |    376x |   1.391 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow | uFP64_Exact_Native | 147849216 |    322x |   1.588 ms | 0.11% |   1.571 ms | 0.09% |  94.093G |    333x |   1.568 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow | uFP64_Exact_Native | 147849216 |    306x |   1.722 ms | 0.11% |   1.706 ms | 0.09% |  86.659G |    307x |   1.702 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow | uFP64_Exact_Native | 147849216 |    304x |   1.869 ms | 0.10% |   1.853 ms | 0.09% |  79.777G |    304x |   1.849 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow | uFP64_Exact_Native | 147849216 |    448x |   1.480 ms | 0.12% |   1.464 ms | 0.10% | 101.017G |    448x |   1.460 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow | uFP64_Exact_Native | 147849216 |    310x |   1.682 ms | 0.11% |   1.666 ms | 0.10% |  88.744G |    315x |   1.662 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow | uFP64_Exact_Native | 147849216 |    326x |   1.512 ms | 0.47% |   1.496 ms | 0.47% |  98.823G |    351x |   1.494 ms | rel 4.19e-16 |  0.0002% (281) |
|          cosh | Narrow | uFP64_Exact_Native | 147849216 |    580x |   2.446 ms | 0.35% |   2.430 ms | 0.35% |  60.854G |    580x |   2.426 ms | rel 3.91e-16 |  0.0001% (129) |
|          tanh | Narrow | uFP64_Exact_Native | 147849216 |    420x |   2.820 ms | 0.31% |   2.804 ms | 0.31% |  52.732G |    420x |   2.803 ms | rel 2.49e-16 |  0.0002% (278) |
|         asinh | Narrow | uFP64_Exact_Native | 147849216 |    410x |   4.142 ms | 0.37% |   4.126 ms | 0.37% |  35.835G |    410x |   4.122 ms | rel 2.44e-16 |  0.0002% (292) |
|         acosh | Narrow | uFP64_Exact_Native | 147849216 |    386x |   4.756 ms | 0.15% |   4.740 ms | 0.15% |  31.194G |    386x |   4.738 ms | rel 3.55e-16 |  0.0002% (266) |
|         atanh | Narrow | uFP64_Exact_Native | 147849216 |    556x |   4.403 ms | 0.60% |   4.387 ms | 0.60% |  33.701G |    556x |   4.382 ms | rel 3.98e-16 | 0.0007% (1098) |
|           erf | Narrow | uFP64_Exact_Native | 147849216 |    386x |   3.025 ms | 0.23% |   3.009 ms | 0.23% |  49.137G |    386x |   3.007 ms | rel 2.25e-16 |  0.0002% (279) |
|          erfc | Narrow | uFP64_Exact_Native | 147849216 |    568x |   3.218 ms | 0.49% |   3.201 ms | 0.49% |  46.183G |    568x |   3.200 ms | rel 2.34e-16 | 0.0015% (2245) |
|         erfcx | Narrow | uFP64_Exact_Native | 147849216 |    368x |   2.642 ms | 0.30% |   2.625 ms | 0.30% |  56.313G |    368x |   2.625 ms | rel 3.57e-16 |   0.0000% (59) |
|        erfinv | Narrow | uFP64_Exact_Native | 147849216 |    378x |   4.224 ms | 0.54% |   4.208 ms | 0.54% |  35.133G |    378x |   4.201 ms | rel 4.54e-16 |    0.0000% (6) |
|       erfcinv | Narrow | uFP64_Exact_Native | 147849216 |    378x |   4.443 ms | 0.39% |   4.427 ms | 0.39% |  33.398G |    378x |   4.421 ms | rel 5.58e-16 |    0.0000% (7) |
|       normcdf | Narrow | uFP64_Exact_Native | 147849216 |    408x |   3.431 ms | 1.10% |   3.414 ms | 1.10% |  43.301G |    408x |   3.414 ms | rel 3.25e-16 |  0.0002% (265) |
|    normcdfinv | Narrow | uFP64_Exact_Native | 147849216 |    468x |   4.398 ms | 0.13% |   4.382 ms | 0.13% |  33.739G |    468x |   4.379 ms | rel 1.09e-13 |   0.0000% (13) |
|        lgamma | Narrow | uFP64_Exact_Native | 147849216 |    456x |   8.750 ms | 0.39% |   8.733 ms | 0.40% |  16.930G |    456x |   8.732 ms | rel 3.87e-16 |  0.0001% (160) |
|        tgamma | Narrow | uFP64_Exact_Native | 147849216 |    408x |   4.754 ms | 0.21% |   4.738 ms | 0.20% |  31.205G |    408x |   4.736 ms | rel 3.40e-16 |  0.0001% (113) |
| cyl_bessel_i0 | Narrow | uFP64_Exact_Native | 147849216 |    328x |   2.218 ms | 0.19% |   2.201 ms | 0.19% |  67.163G |    328x |   2.199 ms | rel 2.08e-16 |    0.0000% (9) |
| cyl_bessel_i1 | Narrow | uFP64_Exact_Native | 147849216 |    322x |   2.469 ms | 0.09% |   2.453 ms | 0.08% |  60.279G |    322x |   2.450 ms | rel 4.30e-16 |    0.0000% (9) |
|            j0 | Narrow | uFP64_Exact_Native | 147849216 |    372x |   2.772 ms | 0.10% |   2.756 ms | 0.10% |  53.640G |    372x |   2.754 ms | rel 5.91e-16 |   0.0000% (34) |
|            j1 | Narrow | uFP64_Exact_Native | 147849216 |    368x |   3.225 ms | 0.19% |   3.209 ms | 0.19% |  46.075G |    368x |   3.207 ms | rel 2.29e-16 |  0.0001% (112) |
|            y0 | Narrow | uFP64_Exact_Native | 147849216 |    526x |   4.063 ms | 0.35% |   4.047 ms | 0.35% |  36.534G |    526x |   4.045 ms | rel 4.94e-16 |  0.0001% (145) |
|            y1 | Narrow | uFP64_Exact_Native | 147849216 |    638x |   4.120 ms | 0.28% |   4.104 ms | 0.28% |  36.028G |    638x |   4.101 ms | rel 5.40e-16 |  0.0002% (330) |
|            jn | Narrow | uFP64_Exact_Native | 147849216 |    322x |  26.217 ms | 0.02% |  26.200 ms | 0.02% |   5.643G |    322x |  26.198 ms | rel 4.24e-16 |   0.0000% (18) |
|            yn | Narrow | uFP64_Exact_Native | 147849216 |    732x |  15.672 ms | 0.61% |  15.655 ms | 0.61% |   9.444G |    732x |  15.641 ms | rel 7.72e-16 |   0.0000% (73) |
|           log |   Wide | uFP64_Exact_Native | 147849216 |    382x |   3.681 ms | 0.71% |   3.665 ms | 0.71% |  40.346G |    382x |   3.661 ms |        0 ULP | 0.0008% (1176) |
|          log2 |   Wide | uFP64_Exact_Native | 147849216 |    420x |   3.910 ms | 0.68% |   3.893 ms | 0.68% |  37.975G |    420x |   3.889 ms | rel 2.50e-14 |  0.0006% (953) |
|         log10 |   Wide | uFP64_Exact_Native | 147849216 |    496x |   3.991 ms | 0.97% |   3.975 ms | 0.98% |  37.199G |    496x |   3.972 ms | rel 2.68e-14 | 0.0010% (1499) |
|         log1p |   Wide | uFP64_Exact_Native | 147849216 |    378x |   5.990 ms | 0.18% |   5.973 ms | 0.18% |  24.752G |    378x |   5.969 ms |        0 ULP |  0.0006% (863) |
|           exp |   Wide | uFP64_Exact_Native | 147849216 |    340x |   2.103 ms | 0.27% |   2.087 ms | 0.26% |  70.836G |    340x |   2.085 ms | rel 1.98e-16 |   0.0000% (54) |
|          exp2 |   Wide | uFP64_Exact_Native | 147849216 |    444x |   2.241 ms | 0.18% |   2.224 ms | 0.17% |  66.464G |    444x |   2.221 ms | rel 2.03e-16 |  0.0001% (124) |
|         exp10 |   Wide | uFP64_Exact_Native | 147849216 |    390x |   2.186 ms | 0.12% |   2.170 ms | 0.11% |  68.139G |    390x |   2.167 ms | rel 3.90e-16 |   0.0000% (36) |
|         expm1 |   Wide | uFP64_Exact_Native | 147849216 |    458x |   2.590 ms | 0.34% |   2.573 ms | 0.34% |  57.451G |    458x |   2.571 ms | rel 1.98e-16 |  0.0003% (426) |
|           sin |   Wide | uFP64_Exact_Native | 147849216 |    430x |   2.272 ms | 0.35% |   2.256 ms | 0.35% |  65.538G |    430x |   2.251 ms | rel 1.32e-15 | 0.0021% (3102) |
|           cos |   Wide | uFP64_Exact_Native | 147849216 |    416x |   2.244 ms | 0.35% |   2.228 ms | 0.35% |  66.366G |    416x |   2.225 ms | rel 2.84e-16 | 0.0021% (3064) |
|           tan |   Wide | uFP64_Exact_Native | 147849216 |    396x |   3.166 ms | 0.47% |   3.149 ms | 0.47% |  46.949G |    396x |   3.146 ms | rel 2.93e-16 | 0.0035% (5126) |
|        sincos |   Wide | uFP64_Exact_Native | 147849216 |    344x |   3.376 ms | 0.40% |   3.359 ms | 0.40% |  44.012G |    344x |   3.355 ms | rel 3.56e-16 | 0.0042% (6166) |
|         sinpi |   Wide | uFP64_Exact_Native | 147849216 |    434x |   2.242 ms | 0.54% |   2.226 ms | 0.55% |  66.420G |    434x |   2.221 ms | rel 6.21e-16 |  0.0002% (230) |
|         cospi |   Wide | uFP64_Exact_Native | 147849216 |    388x |   2.256 ms | 0.31% |   2.239 ms | 0.31% |  66.021G |    388x |   2.235 ms | rel 4.34e-16 |  0.0002% (263) |
|      sincospi |   Wide | uFP64_Exact_Native | 147849216 |    484x |   3.312 ms | 0.38% |   3.296 ms | 0.38% |  44.858G |    484x |   3.289 ms | rel 1.82e-15 | 0.0012% (1795) |
|          atan |   Wide | uFP64_Exact_Native | 147849216 |    360x |   2.953 ms | 0.31% |   2.936 ms | 0.30% |  50.353G |    360x |   2.933 ms | rel 8.48e-16 |  0.0002% (352) |
|         atan2 |   Wide | uFP64_Exact_Native | 147849216 |    328x |   3.113 ms | 0.32% |   3.097 ms | 0.32% |  47.741G |    328x |   3.094 ms | rel 6.53e-16 |  0.0003% (493) |
|          asin |   Wide | uFP64_Exact_Native | 147849216 |    366x |   5.455 ms | 0.09% |   5.439 ms | 0.09% |  27.182G |    366x |   5.436 ms | rel 2.03e-15 |   0.0000% (35) |
|          acos |   Wide | uFP64_Exact_Native | 147849216 |    418x |   5.977 ms | 0.05% |   5.961 ms | 0.05% |  24.804G |    418x |   5.957 ms | rel 2.86e-16 |   0.0000% (36) |
|           pow |   Wide | uFP64_Exact_Native | 147849216 |    626x |   8.762 ms | 0.38% |   8.746 ms | 0.38% |  16.905G |    626x |   8.742 ms | rel 3.90e-16 | 0.0063% (9324) |
|          powi |   Wide | uFP64_Exact_Native | 147849216 |    304x |   1.657 ms | 0.33% |   1.641 ms | 0.33% |  90.097G |    319x |   1.638 ms | rel 6.62e-13 |  0.0001% (105) |
|          cbrt |   Wide | uFP64_Exact_Native | 147849216 |    330x |   1.320 ms | 0.15% |   1.303 ms | 0.14% | 113.439G |    402x |   1.300 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide | uFP64_Exact_Native | 147849216 |    402x |   1.608 ms | 0.13% |   1.592 ms | 0.11% |  92.852G |    402x |   1.589 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide | uFP64_Exact_Native | 147849216 |    300x |   1.465 ms | 0.12% |   1.449 ms | 0.10% | 102.015G |    361x |   1.447 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide | uFP64_Exact_Native | 147849216 |    306x |   1.745 ms | 0.08% |   1.729 ms | 0.06% |  85.508G |    306x |   1.726 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide | uFP64_Exact_Native | 147849216 |     10x |   1.690 ms | 0.04% |   1.673 ms | 0.00% |  88.362G |    313x |   1.670 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide | uFP64_Exact_Native | 147849216 |    306x |   1.891 ms | 0.10% |   1.875 ms | 0.07% |  78.867G |    306x |   1.871 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide | uFP64_Exact_Native | 147849216 |    324x |   1.996 ms | 0.10% |   1.980 ms | 0.08% |  74.675G |    324x |   1.976 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide | uFP64_Exact_Native | 147849216 |    440x |   2.183 ms | 0.08% |   2.167 ms | 0.07% |  68.223G |    440x |   2.164 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide | uFP64_Exact_Native | 147849216 |    318x |   1.940 ms | 0.11% |   1.924 ms | 0.10% |  76.834G |    318x |   1.921 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide | uFP64_Exact_Native | 147849216 |    330x |   2.148 ms | 0.09% |   2.132 ms | 0.08% |  69.353G |    330x |   2.128 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide | uFP64_Exact_Native | 147849216 |    348x |   3.780 ms | 0.30% |   3.764 ms | 0.30% |  39.285G |    348x |   3.761 ms | rel 4.23e-16 |  0.0001% (195) |
|          cosh |   Wide | uFP64_Exact_Native | 147849216 |    370x |   2.795 ms | 0.33% |   2.779 ms | 0.33% |  53.208G |    370x |   2.775 ms | rel 2.10e-16 |  0.0001% (104) |
|          tanh |   Wide | uFP64_Exact_Native | 147849216 |    512x |   3.529 ms | 0.19% |   3.513 ms | 0.20% |  42.087G |    512x |   3.509 ms | rel 6.44e-16 |  0.0001% (195) |
|         asinh |   Wide | uFP64_Exact_Native | 147849216 |    436x |   4.907 ms | 0.55% |   4.891 ms | 0.55% |  30.228G |    436x |   4.887 ms | rel 3.42e-15 |  0.0001% (124) |
|         acosh |   Wide | uFP64_Exact_Native | 147849216 |    352x |   5.495 ms | 0.23% |   5.478 ms | 0.23% |  26.988G |    352x |   5.474 ms | rel 3.73e-16 |  0.0002% (230) |
|         atanh |   Wide | uFP64_Exact_Native | 147849216 |    464x |   4.475 ms | 0.27% |   4.458 ms | 0.27% |  33.163G |    464x |   4.456 ms | rel 3.15e-15 | 0.0007% (1057) |
|           erf |   Wide | uFP64_Exact_Native | 147849216 |    496x |   6.620 ms | 0.46% |   6.603 ms | 0.46% |  22.390G |    496x |   6.598 ms | rel 6.02e-16 |  0.0006% (858) |
|          erfc |   Wide | uFP64_Exact_Native | 147849216 |    526x |   7.154 ms | 0.44% |   7.138 ms | 0.44% |  20.713G |    526x |   7.134 ms | rel 3.59e-16 | 0.0016% (2383) |
|         erfcx |   Wide | uFP64_Exact_Native | 147849216 |    426x |   9.550 ms | 0.13% |   9.533 ms | 0.13% |  15.509G |    426x |   9.530 ms | rel 3.49e-16 |  0.0001% (194) |
|        erfinv |   Wide | uFP64_Exact_Native | 147849216 |    418x |   7.284 ms | 0.15% |   7.268 ms | 0.15% |  20.344G |    418x |   7.263 ms | rel 7.62e-15 |   0.0000% (17) |
|       erfcinv |   Wide | uFP64_Exact_Native | 147849216 |    618x |   6.507 ms | 0.03% |   6.493 ms | 0.03% |  22.772G |    618x |   6.487 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide | uFP64_Exact_Native | 147849216 |    414x |   8.210 ms | 0.15% |   8.195 ms | 0.15% |  18.040G |    414x |   8.193 ms | rel 2.20e-16 |  0.0005% (719) |
|    normcdfinv |   Wide | uFP64_Exact_Native | 147849216 |    400x |   8.473 ms | 0.47% |   8.457 ms | 0.47% |  17.483G |    400x |   8.453 ms | rel 1.39e-15 |   0.0000% (18) |
|        lgamma |   Wide | uFP64_Exact_Native | 147849216 |    709x |  21.065 ms | 0.24% |  21.048 ms | 0.24% |   7.024G |    709x |  21.037 ms | rel 4.29e-16 |  0.0002% (228) |
|        tgamma |   Wide | uFP64_Exact_Native | 147849216 |    522x |  25.908 ms | 0.20% |  25.891 ms | 0.20% |   5.710G |    522x |  25.877 ms | rel 3.42e-16 |  0.0002% (332) |
| cyl_bessel_i0 |   Wide | uFP64_Exact_Native | 147849216 |    340x |   8.910 ms | 0.04% |   8.894 ms | 0.04% |  16.624G |    340x |   8.891 ms | rel 3.59e-16 |   0.0000% (18) |
| cyl_bessel_i1 |   Wide | uFP64_Exact_Native | 147849216 |    500x |   9.013 ms | 0.03% |   8.997 ms | 0.03% |  16.434G |    500x |   8.993 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide | uFP64_Exact_Native | 147849216 |    440x |  10.878 ms | 0.31% |  10.861 ms | 0.31% |  13.612G |    440x |  10.860 ms | rel 1.15e-14 |  0.0005% (740) |
|            j1 |   Wide | uFP64_Exact_Native | 147849216 |    562x |  11.505 ms | 0.55% |  11.488 ms | 0.55% |  12.870G |    562x |  11.483 ms | rel 9.83e-13 | 0.0011% (1605) |
|            y0 |   Wide | uFP64_Exact_Native | 147849216 |    658x |  14.804 ms | 0.58% |  14.787 ms | 0.58% |   9.998G |    658x |  14.782 ms | rel 2.01e-13 | 0.0022% (3269) |
|            y1 |   Wide | uFP64_Exact_Native | 147849216 |    554x |  12.541 ms | 0.38% |  12.524 ms | 0.38% |  11.805G |    554x |  12.520 ms | rel 1.41e-14 |  0.0006% (838) |
|            jn |   Wide | uFP64_Exact_Native | 147849216 |    210x |  71.623 ms | 0.08% |  71.605 ms | 0.08% |   2.065G |    210x |  71.592 ms | rel 4.62e-13 |  0.0006% (882) |
|            yn |   Wide | uFP64_Exact_Native | 147849216 |    380x |  39.399 ms | 0.11% |  39.381 ms | 0.11% |   3.754G |    380x |  39.361 ms | rel 6.55e-16 |  0.0003% (405) |
|           log | Narrow |         uFP64_Fast | 147849216 |    348x |   1.399 ms | 0.13% |   1.383 ms | 0.11% | 106.891G |    378x |   1.379 ms | rel 5.82e-16 |              - |
|          log2 | Narrow |         uFP64_Fast | 147849216 |    354x |   1.381 ms | 0.14% |   1.364 ms | 0.13% | 108.359G |    384x |   1.360 ms | rel 4.39e-16 |              - |
|         log10 | Narrow |         uFP64_Fast | 147849216 |    300x |   1.426 ms | 0.12% |   1.410 ms | 0.10% | 104.862G |    372x |   1.406 ms | rel 5.03e-16 |              - |
|         log1p | Narrow |         uFP64_Fast | 147849216 |    366x |   1.463 ms | 0.13% |   1.447 ms | 0.12% | 102.184G |    366x |   1.443 ms | rel 4.24e-16 |              - |
|           exp | Narrow |         uFP64_Fast | 147849216 |    332x |   1.402 ms | 0.14% |   1.385 ms | 0.12% | 106.712G |    378x |   1.382 ms | rel 4.06e-16 |              - |
|          exp2 | Narrow |         uFP64_Fast | 147849216 |    302x |   1.406 ms | 0.14% |   1.389 ms | 0.12% | 106.417G |    376x |   1.386 ms | rel 4.76e-16 |              - |
|         exp10 | Narrow |         uFP64_Fast | 147849216 |    318x |   1.481 ms | 0.14% |   1.464 ms | 0.12% | 100.956G |    358x |   1.462 ms | rel 5.60e-16 |              - |
|         expm1 | Narrow |         uFP64_Fast | 147849216 |    612x |   1.418 ms | 0.14% |   1.402 ms | 0.12% | 105.441G |    612x |   1.399 ms | rel 3.54e-16 |              - |
|           sin | Narrow |         uFP64_Fast | 147849216 |     10x |   1.092 ms | 0.07% |   1.075 ms | 0.00% | 137.509G |    487x |   1.073 ms | rel 4.55e-16 |              - |
|           cos | Narrow |         uFP64_Fast | 147849216 |    456x |   1.084 ms | 0.19% |   1.068 ms | 0.16% | 138.419G |    491x |   1.065 ms | rel 3.85e-16 |              - |
|           tan | Narrow |         uFP64_Fast | 147849216 |    316x |   1.756 ms | 0.11% |   1.740 ms | 0.10% |  84.985G |    316x |   1.736 ms | rel 6.03e-16 |              - |
|        sincos | Narrow |         uFP64_Fast | 147849216 |    340x |   1.630 ms | 0.13% |   1.614 ms | 0.12% |  91.604G |    340x |   1.610 ms | rel 4.96e-16 |              - |
|         sinpi | Narrow |         uFP64_Fast | 147849216 |    396x |   3.492 ms | 0.05% |   3.475 ms | 0.04% |  42.541G |    396x |   3.471 ms | rel 3.73e-16 |              - |
|         cospi | Narrow |         uFP64_Fast | 147849216 |    354x |   3.565 ms | 0.05% |   3.548 ms | 0.04% |  41.666G |    354x |   3.544 ms | rel 7.35e-14 |              - |
|      sincospi | Narrow |         uFP64_Fast | 147849216 |    304x |   3.659 ms | 0.05% |   3.643 ms | 0.04% |  40.589G |    304x |   3.638 ms | rel 5.10e-16 |              - |
|          atan | Narrow |         uFP64_Fast | 147849216 |    492x |   2.866 ms | 0.05% |   2.850 ms | 0.04% |  51.874G |    492x |   2.847 ms | rel 4.92e-16 |              - |
|         atan2 | Narrow |         uFP64_Fast | 147849216 |    436x |   2.228 ms | 0.11% |   2.212 ms | 0.06% |  66.844G |    436x |   2.208 ms | rel 4.69e-16 |              - |
|          asin | Narrow |         uFP64_Fast | 147849216 |    392x |   3.050 ms | 0.05% |   3.034 ms | 0.04% |  48.728G |    392x |   3.030 ms | rel 4.34e-16 |              - |
|          acos | Narrow |         uFP64_Fast | 147849216 |    324x |   3.095 ms | 0.05% |   3.080 ms | 0.04% |  48.000G |    324x |   3.077 ms | rel 4.31e-16 |              - |
|           pow | Narrow |         uFP64_Fast | 147849216 |    650x |   4.140 ms | 0.04% |   4.125 ms | 0.04% |  35.841G |    650x |   4.121 ms | rel 3.01e-16 |              - |
|          powi | Narrow |         uFP64_Fast | 147849216 |    418x | 520.863 us | 0.24% | 506.266 us | 0.18% | 292.038G |   1024x | 501.547 us | rel 5.52e-16 |              - |
|          cbrt | Narrow |         uFP64_Fast | 147849216 |    462x | 926.243 us | 0.18% | 911.628 us | 0.17% | 162.182G |    575x | 908.185 us | rel 4.31e-16 |              - |
|         rcbrt | Narrow |         uFP64_Fast | 147849216 |    394x |   1.083 ms | 0.18% |   1.069 ms | 0.16% | 138.351G |    490x |   1.066 ms | rel 5.25e-16 |              - |
|         hypot | Narrow |         uFP64_Fast | 147849216 |    310x | 920.084 us | 0.17% | 905.467 us | 0.15% | 163.285G |    579x | 901.935 us | rel 5.15e-16 |              - |
|        rhypot | Narrow |         uFP64_Fast | 147849216 |    356x | 928.500 us | 0.18% | 913.940 us | 0.17% | 161.771G |    573x | 910.172 us | rel 5.75e-16 |              - |
|        norm3d | Narrow |         uFP64_Fast | 147849216 |    306x | 860.743 us | 0.16% | 846.198 us | 0.13% | 174.722G |    618x | 842.772 us | rel 4.27e-16 |              - |
|        norm4d | Narrow |         uFP64_Fast | 147849216 |    384x | 980.286 us | 0.19% | 965.695 us | 0.17% | 153.101G |    543x | 962.709 us | rel 3.70e-16 |              - |
|       rnorm3d | Narrow |         uFP64_Fast | 147849216 |    428x |   1.060 ms | 0.17% |   1.046 ms | 0.16% | 141.383G |    502x |   1.043 ms | rel 5.22e-16 |              - |
|       rnorm4d | Narrow |         uFP64_Fast | 147849216 |    316x |   1.189 ms | 0.15% |   1.174 ms | 0.14% | 125.899G |    447x |   1.171 ms | rel 4.02e-16 |              - |
|          norm | Narrow |         uFP64_Fast | 147849216 |    362x |   1.290 ms | 0.17% |   1.275 ms | 0.13% | 115.972G |    411x |   1.272 ms | rel 4.14e-16 |              - |
|         rnorm | Narrow |         uFP64_Fast | 147849216 |    368x |   1.497 ms | 0.13% |   1.482 ms | 0.12% |  99.737G |    368x |   1.479 ms | rel 4.78e-16 |              - |
|          sinh | Narrow |         uFP64_Fast | 147849216 |    352x | 824.214 us | 0.17% | 809.637 us | 0.15% | 182.612G |    647x | 805.469 us | rel 4.40e-16 |              - |
|          cosh | Narrow |         uFP64_Fast | 147849216 |    370x | 842.730 us | 0.17% | 828.136 us | 0.15% | 178.533G |    630x | 823.712 us | rel 3.94e-16 |              - |
|          tanh | Narrow |         uFP64_Fast | 147849216 |    304x |   1.437 ms | 0.11% |   1.422 ms | 0.11% | 103.974G |    369x |   1.418 ms | rel 3.70e-16 |              - |
|         asinh | Narrow |         uFP64_Fast | 147849216 |    532x |   2.361 ms | 0.05% |   2.347 ms | 0.04% |  63.000G |    532x |   2.343 ms | rel 4.63e-16 |              - |
|         acosh | Narrow |         uFP64_Fast | 147849216 |    346x |   2.640 ms | 0.04% |   2.626 ms | 0.03% |  56.307G |    346x |   2.622 ms | rel 4.69e-16 |              - |
|         atanh | Narrow |         uFP64_Fast | 147849216 |    950x |   2.262 ms | 0.06% |   2.247 ms | 0.04% |  65.797G |    950x |   2.244 ms | rel 5.97e-16 |              - |
|           erf | Narrow |         uFP64_Fast | 147849216 |    392x |   1.503 ms | 0.07% |   1.489 ms | 0.05% |  99.313G |    392x |   1.486 ms | rel 4.33e-16 |              - |
|          erfc | Narrow |         uFP64_Fast | 147849216 |     10x |   1.674 ms | 0.07% |   1.659 ms | 0.00% |  89.126G |    316x |   1.656 ms | rel 3.55e-16 |              - |
|         erfcx | Narrow |         uFP64_Fast | 147849216 |    346x |   2.742 ms | 0.04% |   2.727 ms | 0.03% |  54.214G |    346x |   2.724 ms | rel 5.37e-16 |              - |
|        erfinv | Narrow |         uFP64_Fast | 147849216 |    346x |  10.383 ms | 0.02% |  10.368 ms | 0.02% |  14.260G |    346x |  10.365 ms | rel 4.77e-16 |              - |
|       erfcinv | Narrow |         uFP64_Fast | 147849216 |    326x |  12.314 ms | 0.04% |  12.299 ms | 0.04% |  12.021G |    326x |  12.296 ms | rel 4.54e-16 |              - |
|       normcdf | Narrow |         uFP64_Fast | 147849216 |    372x |   3.068 ms | 0.05% |   3.053 ms | 0.05% |  48.421G |    372x |   3.051 ms | rel 4.85e-16 |              - |
|    normcdfinv | Narrow |         uFP64_Fast | 147849216 |    396x |   3.040 ms | 0.06% |   3.026 ms | 0.05% |  48.865G |    396x |   3.019 ms | rel 6.72e-14 |              - |
|        lgamma | Narrow |         uFP64_Fast | 147849216 |    330x |   7.966 ms | 0.02% |   7.952 ms | 0.02% |  18.594G |    330x |   7.947 ms | rel 4.90e-16 |              - |
|        tgamma | Narrow |         uFP64_Fast | 147849216 |    336x |   4.767 ms | 0.04% |   4.752 ms | 0.03% |  31.114G |    336x |   4.749 ms | rel 4.41e-16 |              - |
| cyl_bessel_i0 | Narrow |         uFP64_Fast | 147849216 |    342x |   2.130 ms | 0.08% |   2.115 ms | 0.08% |  69.890G |    342x |   2.112 ms | rel 4.17e-16 |              - |
| cyl_bessel_i1 | Narrow |         uFP64_Fast | 147849216 |    308x |   2.400 ms | 0.05% |   2.385 ms | 0.04% |  61.980G |    308x |   2.382 ms | rel 4.43e-16 |              - |
|            j0 | Narrow |         uFP64_Fast | 147849216 |    306x |   2.654 ms | 0.05% |   2.639 ms | 0.04% |  56.026G |    306x |   2.634 ms | rel 5.98e-16 |              - |
|            j1 | Narrow |         uFP64_Fast | 147849216 |    308x |   2.838 ms | 0.05% |   2.823 ms | 0.04% |  52.371G |    308x |   2.818 ms | rel 3.56e-16 |              - |
|            y0 | Narrow |         uFP64_Fast | 147849216 |    330x |   3.664 ms | 0.04% |   3.649 ms | 0.04% |  40.515G |    330x |   3.646 ms | rel 4.94e-16 |              - |
|            y1 | Narrow |         uFP64_Fast | 147849216 |    308x |   3.883 ms | 0.05% |   3.869 ms | 0.04% |  38.218G |    308x |   3.848 ms | rel 5.63e-16 |              - |
|            jn | Narrow |         uFP64_Fast | 147849216 |    436x |  25.949 ms | 0.02% |  25.934 ms | 0.02% |   5.701G |    436x |  25.933 ms | rel 5.21e-16 |              - |
|            yn | Narrow |         uFP64_Fast | 147849216 |    330x |  14.983 ms | 0.03% |  14.968 ms | 0.03% |   9.878G |    330x |  14.965 ms | rel 6.36e-16 |              - |
|           log |   Wide |         uFP64_Fast | 147849216 |    312x |   1.552 ms | 0.40% |   1.538 ms | 0.41% |  96.151G |    341x |   1.534 ms | rel 2.13e-14 |              - |
|          log2 |   Wide |         uFP64_Fast | 147849216 |    344x |   1.552 ms | 0.62% |   1.538 ms | 0.62% |  96.162G |    344x |   1.537 ms | rel 2.36e-14 |              - |
|         log10 |   Wide |         uFP64_Fast | 147849216 |    420x |   1.597 ms | 0.56% |   1.582 ms | 0.56% |  93.446G |    420x |   1.578 ms | rel 2.22e-14 |              - |
|         log1p |   Wide |         uFP64_Fast | 147849216 |    300x |   2.527 ms | 0.04% |   2.512 ms | 0.03% |  58.847G |    300x |   2.509 ms | rel 4.58e-15 |              - |
|           exp |   Wide |         uFP64_Fast | 147849216 |    424x |   1.497 ms | 0.13% |   1.482 ms | 0.12% |  99.761G |    424x |   1.479 ms | rel 1.69e-13 |              - |
|          exp2 |   Wide |         uFP64_Fast | 147849216 |    314x |   1.504 ms | 0.14% |   1.489 ms | 0.13% |  99.296G |    352x |   1.485 ms | rel 1.16e-13 |              - |
|         exp10 |   Wide |         uFP64_Fast | 147849216 |    378x |   1.575 ms | 0.13% |   1.560 ms | 0.13% |  94.750G |    378x |   1.557 ms | rel 1.75e-13 |              - |
|         expm1 |   Wide |         uFP64_Fast | 147849216 |    316x |   2.555 ms | 0.05% |   2.540 ms | 0.04% |  58.198G |    316x |   2.538 ms | rel 1.69e-13 |              - |
|           sin |   Wide |         uFP64_Fast | 147849216 |    368x |   3.287 ms | 0.04% |   3.272 ms | 0.03% |  45.186G |    368x |   3.269 ms | rel 1.15e-08 |              - |
|           cos |   Wide |         uFP64_Fast | 147849216 |    482x |   3.237 ms | 0.04% |   3.222 ms | 0.04% |  45.887G |    482x |   3.219 ms | rel 2.22e-09 |              - |
|           tan |   Wide |         uFP64_Fast | 147849216 |    308x |   3.703 ms | 0.05% |   3.688 ms | 0.05% |  40.090G |    308x |   3.685 ms | rel 6.86e-07 |              - |
|        sincos |   Wide |         uFP64_Fast | 147849216 |    356x |   3.441 ms | 0.05% |   3.426 ms | 0.05% |  43.152G |    356x |   3.423 ms | rel 3.57e-09 |              - |
|         sinpi |   Wide |         uFP64_Fast | 147849216 |    332x |   3.021 ms | 0.16% |   3.007 ms | 0.16% |  49.173G |    332x |   3.005 ms | rel 2.72e-08 |              - |
|         cospi |   Wide |         uFP64_Fast | 147849216 |    342x |   3.016 ms | 0.15% |   3.001 ms | 0.15% |  49.268G |    342x |   3.000 ms | rel 2.64e-08 |              - |
|      sincospi |   Wide |         uFP64_Fast | 147849216 |    360x |   3.182 ms | 0.15% |   3.167 ms | 0.15% |  46.683G |    360x |   3.166 ms | rel 8.08e-08 |              - |
|          atan |   Wide |         uFP64_Fast | 147849216 |    358x |   2.671 ms | 0.23% |   2.657 ms | 0.23% |  55.651G |    358x |   2.654 ms | rel 1.08e-15 |              - |
|         atan2 |   Wide |         uFP64_Fast | 147849216 |    378x |   3.300 ms | 0.38% |   3.285 ms | 0.38% |  45.008G |    378x |   3.283 ms | rel 1.44e-15 |              - |
|          asin |   Wide |         uFP64_Fast | 147849216 |    462x |   3.010 ms | 0.04% |   2.996 ms | 0.03% |  49.351G |    462x |   2.992 ms | rel 7.05e-14 |              - |
|          acos |   Wide |         uFP64_Fast | 147849216 |    346x |   4.558 ms | 0.03% |   4.543 ms | 0.02% |  32.545G |    346x |   4.540 ms | rel 1.00e-15 |              - |
|           pow |   Wide |         uFP64_Fast | 147849216 |    396x |   4.570 ms | 0.31% |   4.556 ms | 0.31% |  32.454G |    396x |   4.553 ms | rel 5.84e-16 |              - |
|          powi |   Wide |         uFP64_Fast | 147849216 |    502x | 560.364 us | 0.25% | 545.766 us | 0.22% | 270.902G |    948x | 541.969 us | rel 5.66e-10 |              - |
|          cbrt |   Wide |         uFP64_Fast | 147849216 |    304x | 972.045 us | 0.13% | 957.411 us | 0.11% | 154.426G |    547x | 953.625 us | rel 2.90e-15 |              - |
|         rcbrt |   Wide |         uFP64_Fast | 147849216 |     10x |   1.131 ms | 0.09% |   1.116 ms | 0.00% | 132.462G |    467x |   1.115 ms | rel 1.36e-15 |              - |
|         hypot |   Wide |         uFP64_Fast | 147849216 |    308x | 909.590 us | 0.15% | 895.019 us | 0.13% | 165.191G |    583x | 889.821 us | rel 4.49e-16 |              - |
|        rhypot |   Wide |         uFP64_Fast | 147849216 |    342x |   1.060 ms | 0.13% |   1.045 ms | 0.11% | 141.470G |    499x |   1.042 ms | rel 7.20e-16 |              - |
|        norm3d |   Wide |         uFP64_Fast | 147849216 |    366x |   1.078 ms | 0.13% |   1.064 ms | 0.11% | 138.989G |    490x |   1.060 ms | rel 7.76e-16 |              - |
|        norm4d |   Wide |         uFP64_Fast | 147849216 |    338x |   1.281 ms | 0.15% |   1.267 ms | 0.14% | 116.707G |    412x |   1.264 ms | rel 7.76e-16 |              - |
|       rnorm3d |   Wide |         uFP64_Fast | 147849216 |    338x |   1.269 ms | 0.15% |   1.255 ms | 0.14% | 117.851G |    416x |   1.251 ms | rel 3.41e-16 |              - |
|       rnorm4d |   Wide |         uFP64_Fast | 147849216 |    316x |   1.482 ms | 0.13% |   1.468 ms | 0.12% | 100.747G |    357x |   1.464 ms | rel 5.93e-16 |              - |
|          norm |   Wide |         uFP64_Fast | 147849216 |    330x |   1.738 ms | 0.10% |   1.723 ms | 0.10% |  85.798G |    330x |   1.720 ms | rel 7.76e-16 |              - |
|         rnorm |   Wide |         uFP64_Fast | 147849216 |    304x |   1.945 ms | 0.11% |   1.930 ms | 0.11% |  76.604G |    304x |   1.927 ms | rel 4.73e-16 |              - |
|          sinh |   Wide |         uFP64_Fast | 147849216 |    484x |   2.312 ms | 0.55% |   2.297 ms | 0.55% |  64.362G |    484x |   2.294 ms | rel 1.73e-12 |              - |
|          cosh |   Wide |         uFP64_Fast | 147849216 |    336x |   2.246 ms | 0.42% |   2.232 ms | 0.42% |  66.255G |    336x |   2.228 ms | rel 1.08e-13 |              - |
|          tanh |   Wide |         uFP64_Fast | 147849216 |    352x |   1.595 ms | 0.39% |   1.580 ms | 0.39% |  93.580G |    352x |   1.576 ms | rel 1.29e-15 |              - |
|         asinh |   Wide |         uFP64_Fast | 147849216 |    484x |   3.641 ms | 0.04% |   3.627 ms | 0.03% |  40.766G |    484x |   3.622 ms | rel 9.61e-15 |              - |
|         acosh |   Wide |         uFP64_Fast | 147849216 |    470x |   3.973 ms | 0.03% |   3.959 ms | 0.03% |  37.346G |    470x |   3.955 ms | rel 5.60e-16 |              - |
|         atanh |   Wide |         uFP64_Fast | 147849216 |    614x |   2.243 ms | 0.08% |   2.228 ms | 0.08% |  66.359G |    614x |   2.224 ms | rel 1.08e-12 |              - |
|           erf |   Wide |         uFP64_Fast | 147849216 |    356x |   6.939 ms | 0.15% |   6.924 ms | 0.15% |  21.352G |    356x |   6.925 ms | rel 1.92e-15 |              - |
|          erfc |   Wide |         uFP64_Fast | 147849216 |    472x |   8.262 ms | 0.15% |   8.248 ms | 0.15% |  17.926G |    472x |   8.247 ms | rel 3.59e-16 |              - |
|         erfcx |   Wide |         uFP64_Fast | 147849216 |    408x |   6.355 ms | 0.11% |   6.340 ms | 0.11% |  23.319G |    408x |   6.338 ms | rel 1.32e-13 |              - |
|        erfinv |   Wide |         uFP64_Fast | 147849216 |    452x |  33.167 ms | 0.03% |  33.152 ms | 0.03% |   4.460G |    452x |  33.145 ms | rel 3.47e-13 |              - |
|       erfcinv |   Wide |         uFP64_Fast | 147849216 |    376x |  33.100 ms | 0.04% |  33.085 ms | 0.04% |   4.469G |    376x |  33.077 ms | rel 4.36e-14 |              - |
|       normcdf |   Wide |         uFP64_Fast | 147849216 |    408x |  16.123 ms | 0.13% |  16.109 ms | 0.13% |   9.178G |    408x |  16.096 ms | rel 4.40e-16 |              - |
|    normcdfinv |   Wide |         uFP64_Fast | 147849216 |    362x |   6.260 ms | 0.03% |   6.245 ms | 0.03% |  23.675G |    362x |   6.240 ms | rel 1.59e-13 |              - |
|        lgamma |   Wide |         uFP64_Fast | 147849216 |    432x |  16.811 ms | 0.02% |  16.796 ms | 0.02% |   8.803G |    432x |  16.792 ms | rel 1.07e-15 |              - |
|        tgamma |   Wide |         uFP64_Fast | 147849216 |    330x |  22.259 ms | 0.02% |  22.244 ms | 0.02% |   6.647G |    330x |  22.236 ms | rel 1.87e-13 |              - |
| cyl_bessel_i0 |   Wide |         uFP64_Fast | 147849216 |    444x |   8.114 ms | 0.48% |   8.097 ms | 0.02% |  18.259G |    444x |   8.094 ms | rel 7.15e-14 |              - |
| cyl_bessel_i1 |   Wide |         uFP64_Fast | 147849216 |    304x |   8.364 ms | 0.02% |   8.350 ms | 0.02% |  17.707G |    304x |   8.347 ms | rel 7.15e-14 |              - |
|            j0 |   Wide |         uFP64_Fast | 147849216 |    424x |  10.272 ms | 0.03% |  10.258 ms | 0.02% |  14.414G |    424x |  10.253 ms | rel 1.99e-14 |              - |
|            j1 |   Wide |         uFP64_Fast | 147849216 |    320x |  10.536 ms | 0.04% |  10.521 ms | 0.04% |  14.053G |    320x |  10.516 ms | rel 1.00e-12 |              - |
|            y0 |   Wide |         uFP64_Fast | 147849216 |    338x |  11.552 ms | 0.04% |  11.537 ms | 0.04% |  12.815G |    338x |  11.533 ms | rel 2.07e-13 |              - |
|            y1 |   Wide |         uFP64_Fast | 147849216 |    466x |  11.561 ms | 0.04% |  11.546 ms | 0.04% |  12.805G |    466x |  11.543 ms | rel 1.61e-14 |              - |
|            jn |   Wide |         uFP64_Fast | 147849216 |    286x |  52.497 ms | 0.25% |  52.481 ms | 0.25% |   2.817G |    286x |  52.463 ms | rel 4.81e-13 |              - |
|            yn |   Wide |         uFP64_Fast | 147849216 |    545x |  27.448 ms | 0.19% |  27.433 ms | 0.20% |   5.389G |    545x |  27.416 ms | rel 4.70e-15 |              - |
