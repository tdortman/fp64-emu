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
Run:  [1/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.438499ms GPU, 1.453333ms CPU, 0.19s total GPU, 0.20s total wall, 130x 
Pass: Batch: 1.435125ms GPU, 0.52s total GPU, 0.52s total wall, 364x
Run:  [2/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.005450ms GPU, 1.020024ms CPU, 0.46s total GPU, 0.51s total wall, 458x 
Pass: Batch: 1.001560ms GPU, 0.52s total GPU, 0.52s total wall, 521x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.141943ms GPU, 2.156628ms CPU, 0.72s total GPU, 0.76s total wall, 338x 
Pass: Batch: 2.138642ms GPU, 0.72s total GPU, 0.72s total wall, 338x
Run:  [4/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.256137ms GPU, 1.270762ms CPU, 0.58s total GPU, 0.63s total wall, 464x 
Pass: Batch: 1.252646ms GPU, 0.58s total GPU, 0.58s total wall, 464x
Run:  [5/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.047101ms GPU, 0.061683ms CPU, 0.01s total GPU, 0.05s total wall, 304x 
Pass: Batch: 0.044232ms GPU, 1.45s total GPU, 1.45s total wall, 32676x
Run:  [6/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.488076ms GPU, 0.502743ms CPU, 0.15s total GPU, 0.18s total wall, 312x 
Pass: Batch: 0.484238ms GPU, 0.52s total GPU, 0.52s total wall, 1071x
Run:  [7/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.536956ms GPU, 2.551558ms CPU, 0.82s total GPU, 0.85s total wall, 322x 
Pass: Batch: 2.535115ms GPU, 0.82s total GPU, 0.82s total wall, 322x
Run:  [8/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.405810ms GPU, 2.420492ms CPU, 0.85s total GPU, 0.88s total wall, 352x 
Pass: Batch: 2.404273ms GPU, 0.85s total GPU, 0.85s total wall, 352x
Run:  [9/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.946268ms GPU, 0.960717ms CPU, 0.56s total GPU, 0.62s total wall, 592x 
Pass: Batch: 0.943208ms GPU, 0.56s total GPU, 0.56s total wall, 592x
Run:  [10/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.946407ms GPU, 0.961047ms CPU, 0.28s total GPU, 0.32s total wall, 300x 
Pass: Batch: 0.942026ms GPU, 0.52s total GPU, 0.52s total wall, 554x
Run:  [11/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.412486ms GPU, 0.426951ms CPU, 0.15s total GPU, 0.19s total wall, 370x 
Pass: Batch: 0.408080ms GPU, 0.51s total GPU, 0.51s total wall, 1260x
Run:  [12/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.529482ms GPU, 0.543983ms CPU, 0.23s total GPU, 0.28s total wall, 438x 
Pass: Batch: 0.525679ms GPU, 0.52s total GPU, 0.52s total wall, 984x
Run:  [13/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.040998ms GPU, 1.055458ms CPU, 0.31s total GPU, 0.35s total wall, 302x 
Pass: Batch: 1.041817ms GPU, 0.52s total GPU, 0.52s total wall, 503x
Run:  [14/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268493ms GPU, 0.283007ms CPU, 0.02s total GPU, 0.03s total wall, 80x 
Pass: Batch: 0.265226ms GPU, 0.51s total GPU, 0.51s total wall, 1939x
Run:  [15/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.468641ms GPU, 0.483069ms CPU, 0.19s total GPU, 0.23s total wall, 398x 
Pass: Batch: 0.467057ms GPU, 0.52s total GPU, 0.52s total wall, 1115x
Run:  [16/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.552567ms GPU, 1.567079ms CPU, 0.26s total GPU, 0.28s total wall, 168x 
Pass: Batch: 1.553460ms GPU, 0.53s total GPU, 0.53s total wall, 338x
Run:  [17/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.987742ms GPU, 1.002311ms CPU, 0.18s total GPU, 0.20s total wall, 182x 
Pass: Batch: 0.983730ms GPU, 0.52s total GPU, 0.52s total wall, 530x
Run:  [18/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.516904ms GPU, 0.531512ms CPU, 0.17s total GPU, 0.20s total wall, 320x 
Pass: Batch: 0.513806ms GPU, 0.52s total GPU, 0.52s total wall, 1013x
Run:  [19/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.066694ms GPU, 2.081124ms CPU, 0.79s total GPU, 0.82s total wall, 380x 
Pass: Batch: 2.063236ms GPU, 0.78s total GPU, 0.78s total wall, 380x
Run:  [20/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.866304ms GPU, 0.880936ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.863278ms GPU, 0.52s total GPU, 0.52s total wall, 604x
Run:  [21/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.440320ms GPU, 0.455525ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.437185ms GPU, 0.52s total GPU, 0.52s total wall, 1192x
Run:  [22/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.356352ms GPU, 0.371130ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.352236ms GPU, 0.52s total GPU, 0.52s total wall, 1465x
Run:  [23/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.430050ms GPU, 0.444505ms CPU, 0.23s total GPU, 0.28s total wall, 532x 
Pass: Batch: 0.425604ms GPU, 0.52s total GPU, 0.52s total wall, 1214x
Run:  [24/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.277871ms GPU, 2.292361ms CPU, 0.72s total GPU, 0.75s total wall, 316x 
Pass: Batch: 2.275490ms GPU, 0.72s total GPU, 0.72s total wall, 316x
Run:  [25/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 2.132540ms GPU, 2.147081ms CPU, 0.66s total GPU, 0.69s total wall, 308x 
Pass: Batch: 2.129770ms GPU, 0.66s total GPU, 0.66s total wall, 308x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.854106ms GPU, 0.868554ms CPU, 0.26s total GPU, 0.29s total wall, 300x 
Pass: Batch: 0.850480ms GPU, 0.52s total GPU, 0.52s total wall, 613x
Run:  [27/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.856952ms GPU, 0.871454ms CPU, 0.26s total GPU, 0.29s total wall, 304x 
Pass: Batch: 0.853525ms GPU, 0.52s total GPU, 0.52s total wall, 611x
Run:  [28/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.400021ms GPU, 0.414504ms CPU, 0.15s total GPU, 0.18s total wall, 366x 
Pass: Batch: 0.397428ms GPU, 0.52s total GPU, 0.52s total wall, 1309x
Run:  [29/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.403582ms GPU, 0.418058ms CPU, 0.06s total GPU, 0.07s total wall, 144x 
Pass: Batch: 0.400539ms GPU, 0.52s total GPU, 0.52s total wall, 1291x
Run:  [30/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.305153ms GPU, 0.319704ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.299837ms GPU, 0.51s total GPU, 0.51s total wall, 1705x
Run:  [31/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.579433ms GPU, 0.593916ms CPU, 0.25s total GPU, 0.30s total wall, 436x 
Pass: Batch: 0.573936ms GPU, 0.52s total GPU, 0.52s total wall, 902x
Run:  [32/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.167549ms GPU, 1.181984ms CPU, 0.63s total GPU, 0.68s total wall, 538x 
Pass: Batch: 1.168816ms GPU, 0.63s total GPU, 0.63s total wall, 538x
Run:  [33/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.198892ms GPU, 0.213409ms CPU, 0.06s total GPU, 0.09s total wall, 284x 
Pass: Batch: 0.195659ms GPU, 0.51s total GPU, 0.51s total wall, 2619x
Run:  [34/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.180638ms GPU, 0.195080ms CPU, 0.05s total GPU, 0.08s total wall, 270x 
Pass: Batch: 0.177415ms GPU, 0.51s total GPU, 0.51s total wall, 2880x
Run:  [35/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.556334ms GPU, 1.570796ms CPU, 0.77s total GPU, 0.82s total wall, 492x 
Pass: Batch: 1.555337ms GPU, 0.77s total GPU, 0.77s total wall, 492x
Run:  [36/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.494902ms GPU, 3.509408ms CPU, 1.43s total GPU, 1.48s total wall, 410x 
Pass: Batch: 3.492092ms GPU, 1.43s total GPU, 1.43s total wall, 410x
Run:  [37/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.495890ms GPU, 3.510483ms CPU, 2.29s total GPU, 2.36s total wall, 656x 
Pass: Batch: 3.491815ms GPU, 2.29s total GPU, 2.29s total wall, 656x
Run:  [38/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.454400ms GPU, 1.468929ms CPU, 0.09s total GPU, 0.10s total wall, 64x 
Pass: Batch: 1.451446ms GPU, 0.52s total GPU, 0.52s total wall, 360x
Run:  [39/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.624370ms GPU, 4.639049ms CPU, 1.60s total GPU, 1.64s total wall, 346x 
Pass: Batch: 4.620631ms GPU, 1.60s total GPU, 1.60s total wall, 346x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.608517ms GPU, 2.623017ms CPU, 0.82s total GPU, 0.85s total wall, 314x 
Pass: Batch: 2.604299ms GPU, 0.82s total GPU, 0.82s total wall, 314x
Run:  [41/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.473088ms GPU, 0.488183ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.471243ms GPU, 0.52s total GPU, 0.52s total wall, 1109x
Run:  [42/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.087762ms GPU, 0.102259ms CPU, 0.03s total GPU, 0.06s total wall, 310x 
Pass: Batch: 0.084441ms GPU, 1.49s total GPU, 1.49s total wall, 17607x
Run:  [43/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.167936ms GPU, 0.183319ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.165636ms GPU, 0.51s total GPU, 0.51s total wall, 3106x
Run:  [44/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.167936ms GPU, 0.183103ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.165591ms GPU, 0.52s total GPU, 0.52s total wall, 3111x
Run:  [45/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.553646ms GPU, 0.568153ms CPU, 0.28s total GPU, 0.34s total wall, 514x 
Pass: Batch: 0.550855ms GPU, 0.52s total GPU, 0.52s total wall, 944x
Run:  [46/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.276446ms GPU, 0.290964ms CPU, 0.07s total GPU, 0.10s total wall, 260x 
Pass: Batch: 0.273615ms GPU, 0.52s total GPU, 0.52s total wall, 1892x
Run:  [47/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.790943ms GPU, 0.805472ms CPU, 0.28s total GPU, 0.31s total wall, 348x 
Pass: Batch: 0.787880ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [48/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.968283ms GPU, 3.982815ms CPU, 1.40s total GPU, 1.44s total wall, 354x 
Pass: Batch: 3.966675ms GPU, 1.40s total GPU, 1.40s total wall, 354x
Run:  [49/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.354061ms GPU, 1.368557ms CPU, 0.33s total GPU, 0.35s total wall, 242x 
Pass: Batch: 1.351272ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [50/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.337251ms GPU, 1.351699ms CPU, 0.44s total GPU, 0.48s total wall, 330x 
Pass: Batch: 1.332879ms GPU, 0.52s total GPU, 0.52s total wall, 391x
Run:  [51/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.796076ms GPU, 0.810609ms CPU, 0.24s total GPU, 0.27s total wall, 300x 
Pass: Batch: 0.791059ms GPU, 0.52s total GPU, 0.52s total wall, 654x
Run:  [52/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.931513ms GPU, 0.946001ms CPU, 0.29s total GPU, 0.32s total wall, 310x 
Pass: Batch: 0.927115ms GPU, 0.52s total GPU, 0.52s total wall, 560x
Run:  [53/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.677795ms GPU, 1.692307ms CPU, 0.56s total GPU, 0.60s total wall, 336x 
Pass: Batch: 1.673563ms GPU, 0.56s total GPU, 0.56s total wall, 336x
Run:  [54/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.321698ms GPU, 0.336134ms CPU, 0.11s total GPU, 0.15s total wall, 352x 
Pass: Batch: 0.317286ms GPU, 0.51s total GPU, 0.51s total wall, 1620x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.360532ms GPU, 0.374988ms CPU, 0.14s total GPU, 0.17s total wall, 376x 
Pass: Batch: 0.357200ms GPU, 0.51s total GPU, 0.51s total wall, 1428x
Run:  [56/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.236244ms GPU, 0.250685ms CPU, 0.07s total GPU, 0.10s total wall, 302x 
Pass: Batch: 0.231729ms GPU, 0.51s total GPU, 0.51s total wall, 2198x
Run:  [57/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.379084ms GPU, 0.393546ms CPU, 0.23s total GPU, 0.29s total wall, 608x 
Pass: Batch: 0.375651ms GPU, 0.51s total GPU, 0.51s total wall, 1367x
Run:  [58/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.406357ms GPU, 0.420850ms CPU, 0.12s total GPU, 0.15s total wall, 300x 
Pass: Batch: 0.403639ms GPU, 0.52s total GPU, 0.52s total wall, 1279x
Run:  [59/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.552431ms GPU, 1.566827ms CPU, 0.32s total GPU, 0.34s total wall, 208x 
Pass: Batch: 1.552884ms GPU, 0.52s total GPU, 0.52s total wall, 338x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.155804ms GPU, 1.170211ms CPU, 0.10s total GPU, 0.11s total wall, 86x 
Pass: Batch: 1.151571ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.068380ms GPU, 1.082795ms CPU, 0.33s total GPU, 0.36s total wall, 306x 
Pass: Batch: 1.065281ms GPU, 0.52s total GPU, 0.52s total wall, 491x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.077306ms GPU, 2.091796ms CPU, 0.64s total GPU, 0.67s total wall, 308x 
Pass: Batch: 2.074737ms GPU, 0.64s total GPU, 0.64s total wall, 308x
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.297828ms GPU, 1.312317ms CPU, 0.39s total GPU, 0.43s total wall, 304x 
Pass: Batch: 1.295041ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.163442ms GPU, 1.177998ms CPU, 0.62s total GPU, 0.68s total wall, 536x 
Pass: Batch: 1.160929ms GPU, 0.62s total GPU, 0.62s total wall, 536x
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.417131ms GPU, 2.431623ms CPU, 1.20s total GPU, 1.25s total wall, 496x 
Pass: Batch: 2.414720ms GPU, 1.20s total GPU, 1.20s total wall, 496x
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.301583ms GPU, 0.316081ms CPU, 0.09s total GPU, 0.12s total wall, 308x 
Pass: Batch: 0.297122ms GPU, 0.51s total GPU, 0.51s total wall, 1726x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000829ms GPU, 0.013844ms CPU, 0.00s total GPU, 0.03s total wall, 302x 
Pass: Batch: 0.000023ms GPU, 1.48s total GPU, 1.48s total wall, 63163949x
Skip: N/A
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.611620ms GPU, 1.626057ms CPU, 0.61s total GPU, 0.65s total wall, 376x 
Pass: Batch: 1.610409ms GPU, 0.61s total GPU, 0.61s total wall, 376x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.221789ms GPU, 1.236319ms CPU, 0.37s total GPU, 0.40s total wall, 304x 
Pass: Batch: 1.219560ms GPU, 0.52s total GPU, 0.52s total wall, 430x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.876544ms GPU, 0.891284ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.874216ms GPU, 0.52s total GPU, 0.52s total wall, 599x
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.547843ms GPU, 0.562230ms CPU, 0.22s total GPU, 0.26s total wall, 398x 
Pass: Batch: 0.543326ms GPU, 0.52s total GPU, 0.52s total wall, 949x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.405924ms GPU, 0.420347ms CPU, 0.14s total GPU, 0.17s total wall, 334x 
Pass: Batch: 0.402446ms GPU, 0.52s total GPU, 0.52s total wall, 1286x
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.301056ms GPU, 0.315790ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.296909ms GPU, 0.51s total GPU, 0.51s total wall, 1728x
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.551098ms GPU, 0.565522ms CPU, 0.17s total GPU, 0.20s total wall, 302x 
Pass: Batch: 0.546274ms GPU, 0.52s total GPU, 0.52s total wall, 949x
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.406181ms GPU, 0.420588ms CPU, 0.16s total GPU, 0.20s total wall, 384x 
Pass: Batch: 0.402485ms GPU, 0.52s total GPU, 0.52s total wall, 1282x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.300242ms GPU, 0.314647ms CPU, 0.11s total GPU, 0.15s total wall, 368x 
Pass: Batch: 0.296728ms GPU, 0.52s total GPU, 0.52s total wall, 1740x
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.217088ms GPU, 0.231987ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.212003ms GPU, 0.50s total GPU, 0.50s total wall, 2365x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.415744ms GPU, 0.430329ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.411419ms GPU, 0.52s total GPU, 0.52s total wall, 1256x
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.305148ms GPU, 0.319550ms CPU, 0.04s total GPU, 0.06s total wall, 146x 
Pass: Batch: 0.301357ms GPU, 0.52s total GPU, 0.52s total wall, 1709x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.285923ms GPU, 0.300290ms CPU, 0.09s total GPU, 0.12s total wall, 304x 
Pass: Batch: 0.282337ms GPU, 0.51s total GPU, 0.51s total wall, 1820x
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.105027ms GPU, 0.119446ms CPU, 0.07s total GPU, 0.14s total wall, 666x 
Pass: Batch: 0.100135ms GPU, 1.44s total GPU, 1.44s total wall, 14406x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.229513ms GPU, 0.243954ms CPU, 0.01s total GPU, 0.02s total wall, 60x 
Pass: Batch: 0.225337ms GPU, 0.50s total GPU, 0.50s total wall, 2239x
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.221721ms GPU, 0.236098ms CPU, 0.09s total GPU, 0.13s total wall, 392x 
Pass: Batch: 0.218263ms GPU, 0.51s total GPU, 0.51s total wall, 2329x
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.106496ms GPU, 0.121284ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.100621ms GPU, 1.44s total GPU, 1.44s total wall, 14331x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.897885ms GPU, 2.912352ms CPU, 0.36s total GPU, 0.37s total wall, 124x 
Pass: Batch: 2.895329ms GPU, 0.52s total GPU, 0.52s total wall, 181x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.915970ms GPU, 2.930408ms CPU, 1.60s total GPU, 1.66s total wall, 550x 
Pass: Batch: 2.916177ms GPU, 1.60s total GPU, 1.60s total wall, 550x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.882850ms GPU, 1.897252ms CPU, 0.57s total GPU, 0.60s total wall, 302x 
Pass: Batch: 1.880539ms GPU, 0.57s total GPU, 0.57s total wall, 302x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.381297ms GPU, 1.395691ms CPU, 0.15s total GPU, 0.16s total wall, 108x 
Pass: Batch: 1.378307ms GPU, 0.52s total GPU, 0.52s total wall, 379x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.362193ms GPU, 1.376875ms CPU, 0.04s total GPU, 0.04s total wall, 30x 
Pass: Batch: 1.359393ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.409896ms GPU, 1.425817ms CPU, 0.43s total GPU, 0.46s total wall, 302x 
Pass: Batch: 1.405371ms GPU, 0.52s total GPU, 0.52s total wall, 370x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.446571ms GPU, 1.462446ms CPU, 0.33s total GPU, 0.36s total wall, 230x 
Pass: Batch: 1.442700ms GPU, 0.52s total GPU, 0.52s total wall, 362x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.384596ms GPU, 1.400509ms CPU, 0.15s total GPU, 0.16s total wall, 110x 
Pass: Batch: 1.380952ms GPU, 0.52s total GPU, 0.52s total wall, 379x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.388701ms GPU, 1.404493ms CPU, 0.42s total GPU, 0.45s total wall, 302x 
Pass: Batch: 1.385450ms GPU, 0.52s total GPU, 0.52s total wall, 378x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.401285ms GPU, 1.417241ms CPU, 0.43s total GPU, 0.46s total wall, 306x 
Pass: Batch: 1.397952ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.075552ms GPU, 1.091469ms CPU, 0.25s total GPU, 0.28s total wall, 236x 
Pass: Batch: 1.071658ms GPU, 0.52s total GPU, 0.52s total wall, 486x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.071104ms GPU, 1.087956ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.064192ms GPU, 0.52s total GPU, 0.52s total wall, 489x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.739241ms GPU, 1.755002ms CPU, 0.59s total GPU, 0.63s total wall, 342x 
Pass: Batch: 1.735401ms GPU, 0.59s total GPU, 0.59s total wall, 342x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.848237ms GPU, 2.864132ms CPU, 0.63s total GPU, 0.65s total wall, 220x 
Pass: Batch: 2.844998ms GPU, 0.63s total GPU, 0.63s total wall, 220x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.209612ms GPU, 2.225357ms CPU, 1.12s total GPU, 1.17s total wall, 506x 
Pass: Batch: 2.207475ms GPU, 1.12s total GPU, 1.12s total wall, 506x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.124071ms GPU, 4.140061ms CPU, 1.75s total GPU, 1.79s total wall, 424x 
Pass: Batch: 4.120170ms GPU, 1.75s total GPU, 1.75s total wall, 424x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.910711ms GPU, 0.926632ms CPU, 0.28s total GPU, 0.31s total wall, 302x 
Pass: Batch: 0.906814ms GPU, 0.52s total GPU, 0.52s total wall, 576x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.904853ms GPU, 0.920770ms CPU, 0.37s total GPU, 0.42s total wall, 414x 
Pass: Batch: 0.900802ms GPU, 0.52s total GPU, 0.52s total wall, 580x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.808960ms GPU, 0.825809ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.805090ms GPU, 0.52s total GPU, 0.52s total wall, 647x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.828391ms GPU, 0.844309ms CPU, 0.33s total GPU, 0.38s total wall, 404x 
Pass: Batch: 0.823909ms GPU, 0.52s total GPU, 0.52s total wall, 633x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.422550ms GPU, 1.438422ms CPU, 0.46s total GPU, 0.50s total wall, 326x 
Pass: Batch: 1.418340ms GPU, 0.52s total GPU, 0.52s total wall, 367x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.659339ms GPU, 1.675216ms CPU, 0.15s total GPU, 0.16s total wall, 88x 
Pass: Batch: 1.655853ms GPU, 0.52s total GPU, 0.52s total wall, 316x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.536600ms GPU, 1.552450ms CPU, 0.54s total GPU, 0.57s total wall, 350x 
Pass: Batch: 1.533923ms GPU, 0.54s total GPU, 0.54s total wall, 350x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.538637ms GPU, 1.554667ms CPU, 0.73s total GPU, 0.77s total wall, 474x 
Pass: Batch: 1.535499ms GPU, 0.73s total GPU, 0.73s total wall, 474x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.580282ms GPU, 1.596074ms CPU, 0.59s total GPU, 0.63s total wall, 374x 
Pass: Batch: 1.576935ms GPU, 0.59s total GPU, 0.59s total wall, 374x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.510836ms GPU, 2.526813ms CPU, 1.22s total GPU, 1.27s total wall, 486x 
Pass: Batch: 2.506811ms GPU, 1.22s total GPU, 1.22s total wall, 486x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.480931ms GPU, 1.496831ms CPU, 0.16s total GPU, 0.17s total wall, 108x 
Pass: Batch: 1.477349ms GPU, 0.52s total GPU, 0.52s total wall, 354x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.487897ms GPU, 1.503775ms CPU, 0.53s total GPU, 0.56s total wall, 354x 
Pass: Batch: 1.484236ms GPU, 0.53s total GPU, 0.53s total wall, 354x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.541294ms GPU, 2.557146ms CPU, 0.82s total GPU, 0.85s total wall, 324x 
Pass: Batch: 2.538398ms GPU, 0.82s total GPU, 0.82s total wall, 324x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.271477ms GPU, 3.287413ms CPU, 0.99s total GPU, 1.02s total wall, 302x 
Pass: Batch: 3.268076ms GPU, 0.99s total GPU, 0.99s total wall, 302x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.221738ms GPU, 3.237622ms CPU, 1.30s total GPU, 1.34s total wall, 404x 
Pass: Batch: 3.218447ms GPU, 1.30s total GPU, 1.30s total wall, 404x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.687191ms GPU, 3.703109ms CPU, 1.32s total GPU, 1.35s total wall, 358x 
Pass: Batch: 3.683577ms GPU, 1.32s total GPU, 1.32s total wall, 358x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.654733ms GPU, 2.670734ms CPU, 0.87s total GPU, 0.90s total wall, 326x 
Pass: Batch: 2.653049ms GPU, 0.86s total GPU, 0.86s total wall, 326x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.278684ms GPU, 3.294626ms CPU, 1.57s total GPU, 1.62s total wall, 480x 
Pass: Batch: 3.279565ms GPU, 1.57s total GPU, 1.57s total wall, 480x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.553858ms GPU, 4.569773ms CPU, 1.76s total GPU, 1.80s total wall, 386x 
Pass: Batch: 4.554078ms GPU, 1.76s total GPU, 1.76s total wall, 386x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.955192ms GPU, 0.971056ms CPU, 0.29s total GPU, 0.31s total wall, 300x 
Pass: Batch: 0.951985ms GPU, 0.52s total GPU, 0.52s total wall, 548x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.893457ms GPU, 0.909263ms CPU, 0.29s total GPU, 0.32s total wall, 320x 
Pass: Batch: 0.889221ms GPU, 0.52s total GPU, 0.52s total wall, 585x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.298925ms GPU, 2.314833ms CPU, 1.13s total GPU, 1.17s total wall, 490x 
Pass: Batch: 2.295357ms GPU, 1.12s total GPU, 1.12s total wall, 490x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.231947ms GPU, 2.247849ms CPU, 0.72s total GPU, 0.75s total wall, 322x 
Pass: Batch: 2.228329ms GPU, 0.72s total GPU, 0.72s total wall, 322x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.578580ms GPU, 1.594445ms CPU, 0.53s total GPU, 0.57s total wall, 338x 
Pass: Batch: 1.575733ms GPU, 0.53s total GPU, 0.53s total wall, 338x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 8.246246ms GPU, 8.262203ms CPU, 4.65s total GPU, 4.71s total wall, 564x 
Pass: Batch: 8.245402ms GPU, 4.65s total GPU, 4.65s total wall, 564x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.035198ms GPU, 4.051383ms CPU, 3.87s total GPU, 4.00s total wall, 960x 
Pass: Batch: 4.029972ms GPU, 3.87s total GPU, 3.87s total wall, 960x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.115985ms GPU, 4.132052ms CPU, 1.63s total GPU, 1.68s total wall, 396x 
Pass: Batch: 4.109834ms GPU, 1.63s total GPU, 1.63s total wall, 396x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.405199ms GPU, 4.421194ms CPU, 1.59s total GPU, 1.64s total wall, 362x 
Pass: Batch: 4.399534ms GPU, 1.59s total GPU, 1.59s total wall, 362x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.859293ms GPU, 6.875472ms CPU, 2.43s total GPU, 2.47s total wall, 354x 
Pass: Batch: 6.849275ms GPU, 2.42s total GPU, 2.42s total wall, 354x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.929391ms GPU, 1.945640ms CPU, 0.68s total GPU, 0.72s total wall, 350x 
Pass: Batch: 1.926788ms GPU, 0.67s total GPU, 0.67s total wall, 350x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.081713ms GPU, 2.097883ms CPU, 0.66s total GPU, 0.70s total wall, 318x 
Pass: Batch: 2.077599ms GPU, 0.66s total GPU, 0.66s total wall, 318x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.942688ms GPU, 3.958997ms CPU, 1.65s total GPU, 1.70s total wall, 418x 
Pass: Batch: 3.938022ms GPU, 1.65s total GPU, 1.65s total wall, 418x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.147113ms GPU, 5.163306ms CPU, 2.50s total GPU, 2.57s total wall, 486x 
Pass: Batch: 5.139220ms GPU, 2.50s total GPU, 2.50s total wall, 486x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.699490ms GPU, 4.715800ms CPU, 1.93s total GPU, 1.98s total wall, 410x 
Pass: Batch: 4.692118ms GPU, 1.92s total GPU, 1.92s total wall, 410x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.162304ms GPU, 11.178753ms CPU, 6.16s total GPU, 6.23s total wall, 552x 
Pass: Batch: 11.153560ms GPU, 6.16s total GPU, 6.16s total wall, 552x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.076303ms GPU, 8.092691ms CPU, 4.36s total GPU, 4.43s total wall, 540x 
Pass: Batch: 8.073809ms GPU, 4.36s total GPU, 4.36s total wall, 540x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.776583ms GPU, 9.792703ms CPU, 5.63s total GPU, 5.70s total wall, 576x 
Pass: Batch: 9.770889ms GPU, 5.63s total GPU, 5.63s total wall, 576x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.980192ms GPU, 11.996392ms CPU, 6.71s total GPU, 6.78s total wall, 560x 
Pass: Batch: 11.978165ms GPU, 6.71s total GPU, 6.71s total wall, 560x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.086178ms GPU, 3.102423ms CPU, 1.22s total GPU, 1.28s total wall, 396x 
Pass: Batch: 3.083078ms GPU, 1.22s total GPU, 1.22s total wall, 396x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.562687ms GPU, 3.579015ms CPU, 1.58s total GPU, 1.64s total wall, 444x 
Pass: Batch: 3.560916ms GPU, 1.58s total GPU, 1.58s total wall, 444x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 12.236118ms GPU, 12.252510ms CPU, 5.56s total GPU, 5.61s total wall, 454x 
Pass: Batch: 12.225567ms GPU, 5.55s total GPU, 5.55s total wall, 454x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.049058ms GPU, 5.065235ms CPU, 2.23s total GPU, 2.29s total wall, 442x 
Pass: Batch: 5.043682ms GPU, 2.23s total GPU, 2.23s total wall, 442x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.336154ms GPU, 7.352479ms CPU, 2.76s total GPU, 2.80s total wall, 376x 
Pass: Batch: 7.329996ms GPU, 2.76s total GPU, 2.76s total wall, 376x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.904063ms GPU, 11.920423ms CPU, 5.24s total GPU, 5.29s total wall, 440x 
Pass: Batch: 11.894142ms GPU, 5.23s total GPU, 5.23s total wall, 440x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.017257ms GPU, 5.033432ms CPU, 2.01s total GPU, 2.06s total wall, 400x 
Pass: Batch: 5.010209ms GPU, 2.00s total GPU, 2.00s total wall, 400x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.253537ms GPU, 5.269527ms CPU, 2.61s total GPU, 2.67s total wall, 496x 
Pass: Batch: 5.246687ms GPU, 2.60s total GPU, 2.60s total wall, 496x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.544946ms GPU, 5.561269ms CPU, 2.47s total GPU, 2.53s total wall, 446x 
Pass: Batch: 5.538747ms GPU, 2.47s total GPU, 2.47s total wall, 446x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.028604ms GPU, 10.044969ms CPU, 5.62s total GPU, 5.69s total wall, 560x 
Pass: Batch: 10.018697ms GPU, 5.61s total GPU, 5.61s total wall, 560x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.004504ms GPU, 2.020726ms CPU, 0.67s total GPU, 0.72s total wall, 336x 
Pass: Batch: 1.999400ms GPU, 0.67s total GPU, 0.67s total wall, 336x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.154450ms GPU, 3.168910ms CPU, 1.09s total GPU, 1.14s total wall, 346x 
Pass: Batch: 3.148812ms GPU, 1.09s total GPU, 1.09s total wall, 346x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.590265ms GPU, 8.604951ms CPU, 2.83s total GPU, 2.88s total wall, 330x 
Pass: Batch: 8.576862ms GPU, 2.83s total GPU, 2.83s total wall, 330x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.227016ms GPU, 8.243271ms CPU, 3.37s total GPU, 3.43s total wall, 410x 
Pass: Batch: 8.216351ms GPU, 3.37s total GPU, 3.37s total wall, 410x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.144631ms GPU, 8.160773ms CPU, 4.28s total GPU, 4.36s total wall, 526x 
Pass: Batch: 8.135822ms GPU, 4.28s total GPU, 4.28s total wall, 526x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.377745ms GPU, 16.394098ms CPU, 9.56s total GPU, 9.64s total wall, 584x 
Pass: Batch: 16.368759ms GPU, 9.56s total GPU, 9.56s total wall, 584x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.517689ms GPU, 9.534140ms CPU, 4.89s total GPU, 4.96s total wall, 514x 
Pass: Batch: 9.512607ms GPU, 4.89s total GPU, 4.89s total wall, 514x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 17.693680ms GPU, 17.710098ms CPU, 8.53s total GPU, 8.59s total wall, 482x 
Pass: Batch: 17.686407ms GPU, 8.52s total GPU, 8.52s total wall, 482x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.027676ms GPU, 14.044018ms CPU, 6.06s total GPU, 6.11s total wall, 432x 
Pass: Batch: 14.012001ms GPU, 6.05s total GPU, 6.05s total wall, 432x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.158019ms GPU, 3.174324ms CPU, 1.35s total GPU, 1.40s total wall, 426x 
Pass: Batch: 3.152079ms GPU, 1.34s total GPU, 1.34s total wall, 426x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.525448ms GPU, 3.541741ms CPU, 1.37s total GPU, 1.43s total wall, 390x 
Pass: Batch: 3.520940ms GPU, 1.37s total GPU, 1.37s total wall, 390x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.539906ms GPU, 12.556217ms CPU, 5.19s total GPU, 5.24s total wall, 414x 
Pass: Batch: 12.527185ms GPU, 5.19s total GPU, 5.19s total wall, 414x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.080151ms GPU, 10.096688ms CPU, 3.47s total GPU, 3.51s total wall, 344x 
Pass: Batch: 10.073037ms GPU, 3.47s total GPU, 3.47s total wall, 344x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.768624ms GPU, 11.784894ms CPU, 5.74s total GPU, 5.81s total wall, 488x 
Pass: Batch: 11.756297ms GPU, 5.74s total GPU, 5.74s total wall, 488x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 44.842989ms GPU, 44.859565ms CPU, 14.98s total GPU, 15.02s total wall, 334x 
Pass: Batch: 44.832100ms GPU, 14.97s total GPU, 14.97s total wall, 334x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.064403ms GPU, 4.080540ms CPU, 1.36s total GPU, 1.40s total wall, 334x 
Pass: Batch: 4.059841ms GPU, 1.36s total GPU, 1.36s total wall, 334x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.158547ms GPU, 4.174867ms CPU, 1.43s total GPU, 1.48s total wall, 344x 
Pass: Batch: 4.153296ms GPU, 1.43s total GPU, 1.43s total wall, 344x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.409270ms GPU, 4.425500ms CPU, 1.48s total GPU, 1.53s total wall, 336x 
Pass: Batch: 4.404428ms GPU, 1.48s total GPU, 1.48s total wall, 336x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.832513ms GPU, 6.848541ms CPU, 2.61s total GPU, 2.66s total wall, 382x 
Pass: Batch: 6.823539ms GPU, 2.61s total GPU, 2.61s total wall, 382x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.933702ms GPU, 1.950039ms CPU, 0.65s total GPU, 0.70s total wall, 336x 
Pass: Batch: 1.928707ms GPU, 0.65s total GPU, 0.65s total wall, 336x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.092095ms GPU, 2.108448ms CPU, 0.69s total GPU, 0.73s total wall, 330x 
Pass: Batch: 2.088259ms GPU, 0.69s total GPU, 0.69s total wall, 330x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.966260ms GPU, 3.982497ms CPU, 2.35s total GPU, 2.42s total wall, 592x 
Pass: Batch: 3.961460ms GPU, 2.35s total GPU, 2.35s total wall, 592x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.156861ms GPU, 5.173117ms CPU, 2.62s total GPU, 2.69s total wall, 508x 
Pass: Batch: 5.150853ms GPU, 2.62s total GPU, 2.62s total wall, 508x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.713369ms GPU, 4.729622ms CPU, 2.38s total GPU, 2.44s total wall, 504x 
Pass: Batch: 4.705107ms GPU, 2.37s total GPU, 2.37s total wall, 504x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.349371ms GPU, 11.365626ms CPU, 5.99s total GPU, 6.06s total wall, 528x 
Pass: Batch: 11.340217ms GPU, 5.99s total GPU, 5.99s total wall, 528x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.128814ms GPU, 8.145107ms CPU, 3.74s total GPU, 3.79s total wall, 460x 
Pass: Batch: 8.120585ms GPU, 3.74s total GPU, 3.74s total wall, 460x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.779935ms GPU, 9.796178ms CPU, 4.71s total GPU, 4.77s total wall, 482x 
Pass: Batch: 9.771027ms GPU, 4.71s total GPU, 4.71s total wall, 482x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.937863ms GPU, 11.954041ms CPU, 5.78s total GPU, 5.84s total wall, 484x 
Pass: Batch: 11.933495ms GPU, 5.78s total GPU, 5.78s total wall, 484x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.073944ms GPU, 3.090242ms CPU, 1.12s total GPU, 1.17s total wall, 364x 
Pass: Batch: 3.071204ms GPU, 1.12s total GPU, 1.12s total wall, 364x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.564911ms GPU, 3.581191ms CPU, 1.55s total GPU, 1.60s total wall, 434x 
Pass: Batch: 3.562940ms GPU, 1.55s total GPU, 1.55s total wall, 434x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 12.206589ms GPU, 12.222906ms CPU, 5.44s total GPU, 5.50s total wall, 446x 
Pass: Batch: 12.196777ms GPU, 5.44s total GPU, 5.44s total wall, 446x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.047418ms GPU, 5.063796ms CPU, 2.35s total GPU, 2.41s total wall, 466x 
Pass: Batch: 5.044452ms GPU, 2.35s total GPU, 2.35s total wall, 466x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.301733ms GPU, 7.316377ms CPU, 3.33s total GPU, 3.38s total wall, 456x 
Pass: Batch: 7.299744ms GPU, 3.33s total GPU, 3.33s total wall, 456x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.881708ms GPU, 11.896515ms CPU, 5.11s total GPU, 5.16s total wall, 430x 
Pass: Batch: 11.878591ms GPU, 5.11s total GPU, 5.11s total wall, 430x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.033046ms GPU, 5.047798ms CPU, 1.80s total GPU, 1.85s total wall, 358x 
Pass: Batch: 5.028086ms GPU, 1.80s total GPU, 1.80s total wall, 358x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.270885ms GPU, 5.286758ms CPU, 1.96s total GPU, 2.01s total wall, 372x 
Pass: Batch: 5.264970ms GPU, 1.96s total GPU, 1.96s total wall, 372x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.559784ms GPU, 5.575744ms CPU, 2.56s total GPU, 2.62s total wall, 460x 
Pass: Batch: 5.553341ms GPU, 2.55s total GPU, 2.55s total wall, 460x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.978479ms GPU, 9.994648ms CPU, 4.49s total GPU, 4.55s total wall, 450x 
Pass: Batch: 9.969525ms GPU, 4.49s total GPU, 4.49s total wall, 450x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.005331ms GPU, 2.021656ms CPU, 0.63s total GPU, 0.67s total wall, 314x 
Pass: Batch: 2.000916ms GPU, 0.63s total GPU, 0.63s total wall, 314x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.171052ms GPU, 3.187090ms CPU, 3.24s total GPU, 3.38s total wall, 1022x 
Pass: Batch: 3.164912ms GPU, 3.23s total GPU, 3.23s total wall, 1022x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.608328ms GPU, 8.624505ms CPU, 3.65s total GPU, 3.70s total wall, 424x 
Pass: Batch: 8.595545ms GPU, 3.64s total GPU, 3.64s total wall, 424x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.313540ms GPU, 8.329931ms CPU, 5.32s total GPU, 5.41s total wall, 640x 
Pass: Batch: 8.300835ms GPU, 5.31s total GPU, 5.31s total wall, 640x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.233450ms GPU, 8.249806ms CPU, 3.46s total GPU, 3.52s total wall, 420x 
Pass: Batch: 8.226048ms GPU, 3.45s total GPU, 3.45s total wall, 420x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 16.358501ms GPU, 16.374800ms CPU, 9.62s total GPU, 9.69s total wall, 588x 
Pass: Batch: 16.346818ms GPU, 9.61s total GPU, 9.61s total wall, 588x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.526421ms GPU, 9.542558ms CPU, 4.76s total GPU, 4.82s total wall, 500x 
Pass: Batch: 9.520056ms GPU, 4.76s total GPU, 4.76s total wall, 500x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 17.728815ms GPU, 17.744921ms CPU, 8.26s total GPU, 8.32s total wall, 466x 
Pass: Batch: 17.720571ms GPU, 8.26s total GPU, 8.26s total wall, 466x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 13.962415ms GPU, 13.978537ms CPU, 5.61s total GPU, 5.66s total wall, 402x 
Pass: Batch: 13.947275ms GPU, 5.61s total GPU, 5.61s total wall, 402x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.168549ms GPU, 3.184773ms CPU, 1.13s total GPU, 1.18s total wall, 356x 
Pass: Batch: 3.165302ms GPU, 1.13s total GPU, 1.13s total wall, 356x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.527527ms GPU, 3.543678ms CPU, 1.35s total GPU, 1.40s total wall, 382x 
Pass: Batch: 3.525128ms GPU, 1.35s total GPU, 1.35s total wall, 382x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.553361ms GPU, 12.569525ms CPU, 5.55s total GPU, 5.60s total wall, 442x 
Pass: Batch: 12.539829ms GPU, 5.54s total GPU, 5.54s total wall, 442x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.080961ms GPU, 10.097099ms CPU, 3.31s total GPU, 3.35s total wall, 328x 
Pass: Batch: 10.075024ms GPU, 3.30s total GPU, 3.30s total wall, 328x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.759031ms GPU, 11.775212ms CPU, 5.29s total GPU, 5.35s total wall, 450x 
Pass: Batch: 11.746905ms GPU, 5.29s total GPU, 5.29s total wall, 450x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 44.169297ms GPU, 44.185921ms CPU, 14.97s total GPU, 15.01s total wall, 339x 
Pass: Batch: 44.142831ms GPU, 14.96s total GPU, 14.96s total wall, 339x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.664515ms GPU, 5.680441ms CPU, 2.38s total GPU, 2.42s total wall, 420x 
Pass: Batch: 5.661464ms GPU, 2.38s total GPU, 2.38s total wall, 420x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.055126ms GPU, 6.071062ms CPU, 1.94s total GPU, 1.97s total wall, 320x 
Pass: Batch: 6.052230ms GPU, 1.94s total GPU, 1.94s total wall, 320x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.055247ms GPU, 6.071311ms CPU, 2.14s total GPU, 2.18s total wall, 354x 
Pass: Batch: 6.052242ms GPU, 2.14s total GPU, 2.14s total wall, 354x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.927708ms GPU, 9.943748ms CPU, 3.26s total GPU, 3.29s total wall, 328x 
Pass: Batch: 9.924839ms GPU, 3.26s total GPU, 3.26s total wall, 328x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.090765ms GPU, 3.106719ms CPU, 0.95s total GPU, 0.98s total wall, 308x 
Pass: Batch: 3.087958ms GPU, 0.95s total GPU, 0.95s total wall, 308x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.283978ms GPU, 3.298584ms CPU, 1.01s total GPU, 1.04s total wall, 308x 
Pass: Batch: 3.281548ms GPU, 1.01s total GPU, 1.01s total wall, 308x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.815289ms GPU, 3.829847ms CPU, 1.18s total GPU, 1.21s total wall, 308x 
Pass: Batch: 3.812887ms GPU, 1.17s total GPU, 1.17s total wall, 308x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.760721ms GPU, 3.775259ms CPU, 1.35s total GPU, 1.39s total wall, 360x 
Pass: Batch: 3.758430ms GPU, 1.35s total GPU, 1.35s total wall, 360x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.760859ms GPU, 3.775388ms CPU, 1.26s total GPU, 1.29s total wall, 334x 
Pass: Batch: 3.758911ms GPU, 1.26s total GPU, 1.26s total wall, 334x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.171935ms GPU, 5.186499ms CPU, 1.56s total GPU, 1.59s total wall, 302x 
Pass: Batch: 5.170288ms GPU, 1.56s total GPU, 1.56s total wall, 302x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.808549ms GPU, 4.823066ms CPU, 2.15s total GPU, 2.20s total wall, 448x 
Pass: Batch: 4.806144ms GPU, 2.15s total GPU, 2.15s total wall, 448x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.995869ms GPU, 7.010431ms CPU, 2.46s total GPU, 2.50s total wall, 352x 
Pass: Batch: 6.993085ms GPU, 2.46s total GPU, 2.46s total wall, 352x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.069170ms GPU, 16.083848ms CPU, 6.62s total GPU, 6.66s total wall, 412x 
Pass: Batch: 16.067972ms GPU, 6.62s total GPU, 6.62s total wall, 412x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.585204ms GPU, 2.599782ms CPU, 0.99s total GPU, 1.03s total wall, 382x 
Pass: Batch: 2.582488ms GPU, 0.99s total GPU, 0.99s total wall, 382x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.857490ms GPU, 2.872044ms CPU, 0.87s total GPU, 0.90s total wall, 304x 
Pass: Batch: 2.854949ms GPU, 0.87s total GPU, 0.87s total wall, 304x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.909526ms GPU, 1.924036ms CPU, 0.60s total GPU, 0.63s total wall, 314x 
Pass: Batch: 1.907027ms GPU, 0.60s total GPU, 0.60s total wall, 314x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.000420ms GPU, 4.014930ms CPU, 1.22s total GPU, 1.25s total wall, 304x 
Pass: Batch: 3.997908ms GPU, 1.22s total GPU, 1.22s total wall, 304x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.203995ms GPU, 7.218830ms CPU, 2.22s total GPU, 2.25s total wall, 308x 
Pass: Batch: 7.201968ms GPU, 2.22s total GPU, 2.22s total wall, 308x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.898738ms GPU, 11.913473ms CPU, 3.93s total GPU, 3.96s total wall, 330x 
Pass: Batch: 11.895802ms GPU, 3.93s total GPU, 3.93s total wall, 330x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 5.880312ms GPU, 5.894905ms CPU, 1.98s total GPU, 2.01s total wall, 336x 
Pass: Batch: 5.877544ms GPU, 1.97s total GPU, 1.97s total wall, 336x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.263291ms GPU, 6.277921ms CPU, 2.09s total GPU, 2.12s total wall, 334x 
Pass: Batch: 6.260218ms GPU, 2.09s total GPU, 2.09s total wall, 334x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.262786ms GPU, 6.277313ms CPU, 2.57s total GPU, 2.61s total wall, 410x 
Pass: Batch: 6.260649ms GPU, 2.57s total GPU, 2.57s total wall, 410x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 10.159533ms GPU, 10.174345ms CPU, 4.96s total GPU, 5.00s total wall, 488x 
Pass: Batch: 10.156896ms GPU, 4.96s total GPU, 4.96s total wall, 488x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 3.293028ms GPU, 3.307510ms CPU, 1.46s total GPU, 1.50s total wall, 442x 
Pass: Batch: 3.290629ms GPU, 1.45s total GPU, 1.45s total wall, 442x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.486511ms GPU, 3.501109ms CPU, 1.50s total GPU, 1.54s total wall, 430x 
Pass: Batch: 3.484093ms GPU, 1.50s total GPU, 1.50s total wall, 430x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 4.410312ms GPU, 4.424952ms CPU, 1.53s total GPU, 1.56s total wall, 346x 
Pass: Batch: 4.408160ms GPU, 1.53s total GPU, 1.53s total wall, 346x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 4.007818ms GPU, 4.022325ms CPU, 1.35s total GPU, 1.38s total wall, 336x 
Pass: Batch: 4.005830ms GPU, 1.35s total GPU, 1.35s total wall, 336x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 4.006794ms GPU, 4.021287ms CPU, 1.35s total GPU, 1.39s total wall, 338x 
Pass: Batch: 4.004910ms GPU, 1.35s total GPU, 1.35s total wall, 338x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 6.727956ms GPU, 6.742600ms CPU, 2.14s total GPU, 2.17s total wall, 318x 
Pass: Batch: 6.725272ms GPU, 2.14s total GPU, 2.14s total wall, 318x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.732864ms GPU, 5.747479ms CPU, 1.85s total GPU, 1.88s total wall, 322x 
Pass: Batch: 5.730330ms GPU, 1.85s total GPU, 1.85s total wall, 322x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 7.209466ms GPU, 7.224099ms CPU, 2.83s total GPU, 2.86s total wall, 392x 
Pass: Batch: 7.206468ms GPU, 2.82s total GPU, 2.82s total wall, 392x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 16.277690ms GPU, 16.292333ms CPU, 5.96s total GPU, 5.99s total wall, 366x 
Pass: Batch: 16.276074ms GPU, 5.96s total GPU, 5.96s total wall, 366x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.796638ms GPU, 2.811257ms CPU, 0.92s total GPU, 0.95s total wall, 330x 
Pass: Batch: 2.794015ms GPU, 0.92s total GPU, 0.92s total wall, 330x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 3.063488ms GPU, 3.078036ms CPU, 1.00s total GPU, 1.03s total wall, 326x 
Pass: Batch: 3.061110ms GPU, 1.00s total GPU, 1.00s total wall, 326x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.724467ms GPU, 7.739044ms CPU, 2.72s total GPU, 2.75s total wall, 352x 
Pass: Batch: 7.720733ms GPU, 2.72s total GPU, 2.72s total wall, 352x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 4.205501ms GPU, 4.220150ms CPU, 1.32s total GPU, 1.35s total wall, 314x 
Pass: Batch: 4.202923ms GPU, 1.32s total GPU, 1.32s total wall, 314x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.424243ms GPU, 7.438835ms CPU, 4.28s total GPU, 4.33s total wall, 576x 
Pass: Batch: 7.422532ms GPU, 4.28s total GPU, 4.28s total wall, 576x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 12.108299ms GPU, 12.122940ms CPU, 4.65s total GPU, 4.68s total wall, 384x 
Pass: Batch: 12.104856ms GPU, 4.65s total GPU, 4.65s total wall, 384x
```

# Benchmark Results

## bench_add

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 1182793728 |    130x |   1.453 ms | 0.16% |   1.438 ms | 0.14% | 822.241G |    364x |   1.435 ms | rel 4.54e-15 |
|  CCCL_fp64emu_unp_mid | 1182793728 |    458x |   1.020 ms | 0.08% |   1.005 ms | 0.05% |   1.176T |    521x |   1.002 ms | rel 4.54e-15 |
|     CCCL_fp64emu_high | 1182793728 |    338x |   2.157 ms | 0.05% |   2.142 ms | 0.03% | 552.206G |    338x |   2.139 ms |        0 ULP |
|      CCCL_fp64emu_mid | 1182793728 |    464x |   1.271 ms | 0.10% |   1.256 ms | 0.09% | 941.612G |    464x |   1.253 ms | rel 4.11e-15 |
|             BFP64_58b | 1182793728 |    304x |  61.683 us | 1.23% |  47.101 us | 0.04% |  25.112T |  32676x |  44.232 us |       finite |
|  uFP64_Exact_DualPipe |  887095296 |    312x | 502.743 us | 0.37% | 488.076 us | 0.28% |   1.818T |   1071x | 484.238 us |       finite |
|          Mesa_float64 | 1182793728 |    322x |   2.552 ms | 0.24% |   2.537 ms | 0.24% | 466.226G |    322x |   2.535 ms |        0 ULP |
|             SoftFloat | 1182793728 |    352x |   2.420 ms | 0.13% |   2.406 ms | 0.12% | 491.641G |    352x |   2.404 ms |        0 ULP |
|    uFP64_Exact_Native | 1182793728 |    592x | 960.717 us | 0.07% | 946.268 us | 0.05% |   1.250T |    592x | 943.208 us |        0 ULP |
|           uFP64_Exact | 1182793728 |    300x | 961.047 us | 0.13% | 946.407 us | 0.11% |   1.250T |    554x | 942.026 us |        0 ULP |
|        uFP64_DualPipe | 1182793728 |    370x | 426.951 us | 0.31% | 412.486 us | 0.27% |   2.867T |   1260x | 408.080 us |       finite |
|             uFP64_61b | 1182793728 |    438x | 543.983 us | 0.26% | 529.482 us | 0.23% |   2.234T |    984x | 525.679 us | rel 4.54e-15 |
|              TF72_72b | 1182793728 |    302x |   1.055 ms | 0.44% |   1.041 ms | 0.44% |   1.136T |    503x |   1.042 ms | rel 4.54e-15 |
|      CCCL_fp32mp2_mid | 1182793728 |     80x | 283.007 us | 0.35% | 268.493 us | 0.26% |   4.405T |   1939x | 265.226 us | rel 8.22e-15 |
|              DF64_48b | 1182793728 |    398x | 483.069 us | 0.22% | 468.641 us | 0.19% |   2.524T |   1115x | 467.057 us | rel 2.57e-14 |
|           Native_FP64 | 1182793728 |    168x |   1.567 ms | 0.06% |   1.553 ms | 0.04% | 761.831G |    338x |   1.553 ms |        0 ULP |

## bench_mul

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 1182793728 |    182x |   1.002 ms | 0.16% | 987.742 us | 0.14% |   1.197T |    530x | 983.730 us | rel 1.33e-15 |
|  CCCL_fp64emu_unp_mid | 1182793728 |    320x | 531.512 us | 0.23% | 516.904 us | 0.20% |   2.288T |   1013x | 513.806 us | rel 1.78e-15 |
|     CCCL_fp64emu_high | 1182793728 |    380x |   2.081 ms | 0.07% |   2.067 ms | 0.06% | 572.312G |    380x |   2.063 ms |        0 ULP |
|      CCCL_fp64emu_mid | 1182793728 |     10x | 880.936 us | 0.07% | 866.304 us | 0.00% |   1.365T |    604x | 863.278 us | rel 3.09e-14 |
|        BFP64_DualPipe | 1774190592 |     10x | 455.525 us | 0.22% | 440.320 us | 0.00% |   4.029T |   1192x | 437.185 us |       finite |
|             BFP64_58b | 1182793728 |     10x | 371.130 us | 0.21% | 356.352 us | 0.00% |   3.319T |   1465x | 352.236 us |       finite |
|  uFP64_Exact_DualPipe |  887095296 |    532x | 444.505 us | 0.17% | 430.050 us | 0.12% |   2.063T |   1214x | 425.604 us |       finite |
|          Mesa_float64 | 1182793728 |    316x |   2.292 ms | 0.15% |   2.278 ms | 0.15% | 519.254G |    316x |   2.275 ms |        0 ULP |
|             SoftFloat | 1182793728 |    308x |   2.147 ms | 0.05% |   2.133 ms | 0.04% | 554.641G |    308x |   2.130 ms |        0 ULP |
|    uFP64_Exact_Native | 1182793728 |    300x | 868.554 us | 0.08% | 854.106 us | 0.05% |   1.385T |    613x | 850.480 us |        0 ULP |
|           uFP64_Exact | 1182793728 |    304x | 871.454 us | 0.14% | 856.952 us | 0.12% |   1.380T |    611x | 853.525 us |        0 ULP |
|        uFP64_DualPipe | 1182793728 |    366x | 414.504 us | 0.27% | 400.021 us | 0.24% |   2.957T |   1309x | 397.428 us |       finite |
|             uFP64_61b | 1182793728 |    144x | 418.058 us | 0.17% | 403.582 us | 0.12% |   2.931T |   1291x | 400.539 us | rel 2.22e-15 |
|         TF64_DualPipe |  776208384 |     22x | 319.704 us | 0.24% | 305.153 us | 0.00% |   2.544T |   1705x | 299.837 us |       finite |
|         TF64_Anchored | 1182793728 |    436x | 593.916 us | 0.26% | 579.433 us | 0.23% |   2.041T |    902x | 573.936 us | rel 1.33e-15 |
|              TF72_72b | 1182793728 |    538x |   1.182 ms | 0.14% |   1.168 ms | 0.13% |   1.013T |    538x |   1.169 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid | 1182793728 |    284x | 213.409 us | 0.47% | 198.892 us | 0.33% |   5.947T |   2619x | 195.659 us | rel 1.18e-13 |
|              DF64_48b | 1182793728 |    270x | 195.080 us | 0.56% | 180.638 us | 0.46% |   6.548T |   2880x | 177.415 us | rel 1.16e-13 |
|           Native_FP64 | 1182793728 |    492x |   1.571 ms | 0.16% |   1.556 ms | 0.16% | 759.987G |    492x |   1.555 ms |        0 ULP |

## bench_fma

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high_fma | 1182793728 |    410x |   3.509 ms | 0.05% |   3.495 ms | 0.05% | 338.434G |    410x |   3.492 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma | 1182793728 |    656x |   3.510 ms | 0.04% |   3.496 ms | 0.03% | 338.338G |    656x |   3.492 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_mad | 1182793728 |     64x |   1.469 ms | 0.07% |   1.454 ms | 0.05% | 813.252G |    360x |   1.451 ms | rel 8.68e-16 |
|     CCCL_fp64emu_high_fma | 1182793728 |    346x |   4.639 ms | 0.06% |   4.624 ms | 0.03% | 255.774G |    346x |   4.621 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad | 1182793728 |    314x |   2.623 ms | 0.06% |   2.609 ms | 0.06% | 453.435G |    314x |   2.604 ms | rel 6.51e-16 |
|     TriPipe_TC_BFP_Native | 2956984320 |     10x | 488.183 us | 0.23% | 473.088 us | 0.00% |   6.250T |   1109x | 471.243 us |       finite |
|           Ozaki2_DualPipe | 2430271488 |    310x | 102.259 us | 0.87% |  87.762 us | 0.83% |  27.692T |  17607x |  84.441 us |       finite |
|             Ozaki2_CRT_S8 | 4731174912 |     10x | 183.319 us | 0.60% | 167.936 us | 0.00% |  28.172T |   3106x | 165.636 us |       finite |
|            TC_FP64_MMA_S8 | 1182793728 |     10x | 183.103 us | 0.60% | 167.936 us | 0.00% |   7.043T |   3111x | 165.591 us |       finite |
|            BFP64_DualPipe | 2661285888 |    514x | 568.153 us | 0.22% | 553.646 us | 0.19% |   4.807T |    944x | 550.855 us |       finite |
|        BFP64_SplitAcc_58b | 1182793728 |    260x | 290.964 us | 0.22% | 276.446 us | 0.09% |   4.279T |   1892x | 273.615 us |       finite |
|      uFP64_Exact_DualPipe | 1182793728 |    348x | 805.472 us | 0.20% | 790.943 us | 0.11% |   1.495T |    661x | 787.880 us |       finite |
|                 SoftFloat | 1182793728 |    354x |   3.983 ms | 0.10% |   3.968 ms | 0.10% | 298.062G |    354x |   3.967 ms |        0 ULP |
|        uFP64_Exact_Native | 1182793728 |    242x |   1.369 ms | 0.07% |   1.354 ms | 0.06% | 873.516G |    387x |   1.351 ms |        0 ULP |
|               uFP64_Exact | 1182793728 |    330x |   1.352 ms | 0.13% |   1.337 ms | 0.13% | 884.497G |    391x |   1.333 ms |        0 ULP |
|            uFP64_DualPipe | 1478492160 |    300x | 810.609 us | 0.26% | 796.076 us | 0.21% |   1.857T |    654x | 791.059 us |       finite |
|                 uFP64_61b | 1182793728 |    310x | 946.001 us | 0.17% | 931.513 us | 0.16% |   1.270T |    560x | 927.115 us | rel 1.08e-15 |
|          TF72_Kouya26_72b | 1182793728 |    336x |   1.692 ms | 0.07% |   1.678 ms | 0.06% | 704.969G |    336x |   1.674 ms | rel 8.68e-16 |
|          CCCL_fp32mp2_low | 1182793728 |    352x | 336.134 us | 0.28% | 321.698 us | 0.22% |   3.677T |   1620x | 317.286 us | rel 4.06e-13 |
|          CCCL_fp32mp2_mid | 1182793728 |    376x | 374.988 us | 1.21% | 360.532 us | 1.25% |   3.281T |   1428x | 357.200 us | rel 6.01e-14 |
|             DF64_Lazy_48b | 1182793728 |    302x | 250.685 us | 0.45% | 236.244 us | 0.42% |   5.007T |   2198x | 231.729 us | rel 1.15e-04 |
|              DF64_Opt_48b | 1182793728 |    608x | 393.546 us | 0.91% | 379.084 us | 0.91% |   3.120T |   1367x | 375.651 us | rel 8.89e-14 |
|          DF64_Kouya26_48b | 1182793728 |    300x | 420.850 us | 0.30% | 406.357 us | 0.25% |   2.911T |   1279x | 403.639 us | rel 6.59e-14 |
|               Native_FP64 | 1182793728 |    208x |   1.567 ms | 0.04% |   1.552 ms | 0.02% | 761.898G |    338x |   1.553 ms |        0 ULP |

## bench_div_sqrt

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div | CCCL_fp64emu_unp_mid | 295698432 |     86x |   1.170 ms | 0.20% |   1.156 ms | 0.19% | 255.838G |    454x |   1.152 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 295698432 |    306x |   1.083 ms | 0.11% |   1.068 ms | 0.09% | 276.773G |    491x |   1.065 ms |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 295698432 |    308x |   2.092 ms | 0.05% |   2.077 ms | 0.05% | 142.347G |    308x |   2.075 ms | rel 1.76e-16 |
|   div |    CCCL_fp64emu_high | 295698432 |    304x |   1.312 ms | 0.08% |   1.298 ms | 0.07% | 227.841G |    404x |   1.295 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 295698432 |    536x |   1.178 ms | 0.18% |   1.163 ms | 0.05% | 254.158G |    536x |   1.161 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 295698432 |    496x |   2.432 ms | 0.06% |   2.417 ms | 0.05% | 122.334G |    496x |   2.415 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 175570944 |    308x | 316.081 us | 0.35% | 301.583 us | 0.30% | 582.164G |   1726x | 297.122 us |       finite |
|  sqrt |         Mesa_float64 | 295698432 |    376x |   1.626 ms | 0.17% |   1.612 ms | 0.17% | 183.479G |    376x |   1.610 ms |        0 ULP |
|   div |            SoftFloat | 295698432 |    304x |   1.236 ms | 0.18% |   1.222 ms | 0.17% | 242.021G |    430x |   1.220 ms |        0 ULP |
|  sqrt |            SoftFloat | 295698432 |     10x | 891.284 us | 0.12% | 876.544 us | 0.00% | 337.346G |    599x | 874.216 us |        0 ULP |
|   div |   uFP64_Exact_Native | 295698432 |    398x | 562.230 us | 0.25% | 547.843 us | 0.24% | 539.750G |    949x | 543.326 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 295698432 |    334x | 420.347 us | 0.25% | 405.924 us | 0.21% | 728.458G |   1286x | 402.446 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 295698432 |     10x | 315.790 us | 0.33% | 301.056 us | 0.00% | 982.204G |   1728x | 296.909 us |        0 ULP |
|   div |          uFP64_Exact | 295698432 |    302x | 565.522 us | 0.23% | 551.098 us | 0.20% | 536.563G |    949x | 546.274 us |        0 ULP |
|  sqrt |          uFP64_Exact | 295698432 |    384x | 420.588 us | 0.27% | 406.181 us | 0.25% | 727.997G |   1282x | 402.485 us |        0 ULP |
| rsqrt |          uFP64_Exact | 295698432 |    368x | 314.647 us | 0.40% | 300.242 us | 0.35% | 984.866G |   1740x | 296.728 us |        0 ULP |
|   div |       uFP64_DualPipe | 166330368 |     10x | 231.987 us | 0.39% | 217.088 us | 0.00% | 766.189G |   2365x | 212.003 us |       finite |
|   div |      uFP64_Cubic_60b | 295698432 |     10x | 430.329 us | 0.25% | 415.744 us | 0.00% | 711.251G |   1256x | 411.419 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 295698432 |    146x | 319.550 us | 0.28% | 305.148 us | 0.20% | 969.033G |   1709x | 301.357 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 295698432 |    304x | 300.290 us | 0.38% | 285.923 us | 0.35% |   1.034T |   1820x | 282.337 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 295698432 |    666x | 119.446 us | 0.94% | 105.027 us | 0.88% |   2.815T |  14406x | 100.135 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 295698432 |     60x | 243.954 us | 0.37% | 229.513 us | 0.22% |   1.288T |   2239x | 225.337 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 295698432 |    392x | 236.098 us | 0.47% | 221.721 us | 0.41% |   1.334T |   2329x | 218.263 us | rel 3.70e-15 |
|   div |         DF64_Opt_48b | 295698432 |     10x | 121.284 us | 0.71% | 106.496 us | 0.00% |   2.777T |  14331x | 100.621 us | rel 1.19e-13 |
|   div |          Native_FP64 | 295698432 |    124x |   2.912 ms | 0.03% |   2.898 ms | 0.03% | 102.039G |    181x |   2.895 ms |        0 ULP |
|  sqrt |          Native_FP64 | 295698432 |    550x |   2.930 ms | 0.16% |   2.916 ms | 0.16% | 101.407G |    550x |   2.916 ms |        0 ULP |
| rsqrt |          Native_FP64 | 295698432 |    302x |   1.897 ms | 0.06% |   1.883 ms | 0.05% | 157.048G |    302x |   1.881 ms |        0 ULP |

## bench_math

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Op   | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |     SlowPath     |
|-------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|------------------|
|   log | Narrow |         uFP64_Fast | 147849216 |    108x |   1.396 ms | 0.17% |   1.381 ms | 0.16% | 107.037G |    379x |   1.378 ms | rel 5.82e-16 |                - |
|  log2 | Narrow |         uFP64_Fast | 147849216 |     30x |   1.377 ms | 0.11% |   1.362 ms | 0.07% | 108.538G |    385x |   1.359 ms | rel 4.39e-16 |                - |
| log10 | Narrow |         uFP64_Fast | 147849216 |    302x |   1.426 ms | 0.14% |   1.410 ms | 0.12% | 104.865G |    370x |   1.405 ms | rel 5.03e-16 |                - |
| log1p | Narrow |         uFP64_Fast | 147849216 |    230x |   1.462 ms | 0.12% |   1.447 ms | 0.10% | 102.207G |    362x |   1.443 ms | rel 4.24e-16 |                - |
|   exp | Narrow |         uFP64_Fast | 147849216 |    110x |   1.401 ms | 0.10% |   1.385 ms | 0.07% | 106.781G |    379x |   1.381 ms | rel 4.06e-16 |                - |
|  exp2 | Narrow |         uFP64_Fast | 147849216 |    302x |   1.404 ms | 0.08% |   1.389 ms | 0.05% | 106.466G |    378x |   1.385 ms | rel 4.76e-16 |                - |
| expm1 | Narrow |         uFP64_Fast | 147849216 |    306x |   1.417 ms | 0.11% |   1.401 ms | 0.09% | 105.510G |    373x |   1.398 ms | rel 3.54e-16 |                - |
|   sin | Narrow |         uFP64_Fast | 147849216 |    236x |   1.091 ms | 0.14% |   1.076 ms | 0.11% | 137.464G |    486x |   1.072 ms | rel 4.55e-16 |                - |
|   cos | Narrow |         uFP64_Fast | 147849216 |     10x |   1.088 ms | 0.06% |   1.071 ms | 0.00% | 138.034G |    489x |   1.064 ms | rel 3.85e-16 |                - |
|   tan | Narrow |         uFP64_Fast | 147849216 |    342x |   1.755 ms | 0.09% |   1.739 ms | 0.07% |  85.008G |    342x |   1.735 ms | rel 6.03e-16 |                - |
|  atan | Narrow |         uFP64_Fast | 147849216 |    220x |   2.864 ms | 0.05% |   2.848 ms | 0.03% |  51.909G |    220x |   2.845 ms | rel 4.92e-16 |                - |
| atan2 | Narrow |         uFP64_Fast | 147849216 |    506x |   2.225 ms | 0.05% |   2.210 ms | 0.03% |  66.912G |    506x |   2.207 ms | rel 4.69e-16 |                - |
|   pow | Narrow |         uFP64_Fast | 147849216 |    424x |   4.140 ms | 0.05% |   4.124 ms | 0.04% |  35.850G |    424x |   4.120 ms | rel 3.01e-16 |                - |
|  cbrt | Narrow |         uFP64_Fast | 147849216 |    302x | 926.632 us | 0.18% | 910.711 us | 0.14% | 162.345G |    576x | 906.814 us | rel 4.31e-16 |                - |
| hypot | Narrow |         uFP64_Fast | 147849216 |    414x | 920.770 us | 0.14% | 904.853 us | 0.10% | 163.396G |    580x | 900.802 us | rel 5.15e-16 |                - |
|  sinh | Narrow |         uFP64_Fast | 147849216 |     10x | 825.809 us | 0.11% | 808.960 us | 0.00% | 182.765G |    647x | 805.090 us | rel 4.40e-16 |                - |
|  cosh | Narrow |         uFP64_Fast | 147849216 |    404x | 844.309 us | 0.20% | 828.391 us | 0.17% | 178.478G |    633x | 823.909 us | rel 3.94e-16 |                - |
|  tanh | Narrow |         uFP64_Fast | 147849216 |    326x |   1.438 ms | 0.14% |   1.423 ms | 0.12% | 103.933G |    367x |   1.418 ms | rel 3.70e-16 |                - |
|  erfc | Narrow |         uFP64_Fast | 147849216 |     88x |   1.675 ms | 0.10% |   1.659 ms | 0.07% |  89.101G |    316x |   1.656 ms | rel 3.55e-16 |                - |
|   log |   Wide |         uFP64_Fast | 147849216 |    350x |   1.552 ms | 0.42% |   1.537 ms | 0.42% |  96.218G |    350x |   1.534 ms | rel 2.13e-14 |                - |
|  log2 |   Wide |         uFP64_Fast | 147849216 |    474x |   1.555 ms | 0.50% |   1.539 ms | 0.50% |  96.091G |    474x |   1.535 ms | rel 2.36e-14 |                - |
| log10 |   Wide |         uFP64_Fast | 147849216 |    374x |   1.596 ms | 0.44% |   1.580 ms | 0.43% |  93.559G |    374x |   1.577 ms | rel 2.22e-14 |                - |
| log1p |   Wide |         uFP64_Fast | 147849216 |    486x |   2.527 ms | 0.05% |   2.511 ms | 0.02% |  58.884G |    486x |   2.507 ms | rel 4.58e-15 |                - |
|   exp |   Wide |         uFP64_Fast | 147849216 |    108x |   1.497 ms | 0.08% |   1.481 ms | 0.05% |  99.835G |    354x |   1.477 ms | rel 1.69e-13 |                - |
|  exp2 |   Wide |         uFP64_Fast | 147849216 |    354x |   1.504 ms | 0.10% |   1.488 ms | 0.07% |  99.368G |    354x |   1.484 ms | rel 1.16e-13 |                - |
| expm1 |   Wide |         uFP64_Fast | 147849216 |    324x |   2.557 ms | 0.05% |   2.541 ms | 0.03% |  58.179G |    324x |   2.538 ms | rel 1.69e-13 |                - |
|   sin |   Wide |         uFP64_Fast | 147849216 |    302x |   3.287 ms | 0.05% |   3.271 ms | 0.04% |  45.193G |    302x |   3.268 ms | rel 1.15e-08 |                - |
|   cos |   Wide |         uFP64_Fast | 147849216 |    404x |   3.238 ms | 0.05% |   3.222 ms | 0.03% |  45.891G |    404x |   3.218 ms | rel 2.22e-09 |                - |
|   tan |   Wide |         uFP64_Fast | 147849216 |    358x |   3.703 ms | 0.06% |   3.687 ms | 0.05% |  40.098G |    358x |   3.684 ms | rel 6.86e-07 |                - |
|  atan |   Wide |         uFP64_Fast | 147849216 |    326x |   2.671 ms | 0.20% |   2.655 ms | 0.20% |  55.693G |    326x |   2.653 ms | rel 1.08e-15 |                - |
| atan2 |   Wide |         uFP64_Fast | 147849216 |    480x |   3.295 ms | 0.43% |   3.279 ms | 0.43% |  45.094G |    480x |   3.280 ms | rel 1.44e-15 |                - |
|   pow |   Wide |         uFP64_Fast | 147849216 |    386x |   4.570 ms | 0.51% |   4.554 ms | 0.51% |  32.467G |    386x |   4.554 ms | rel 5.84e-16 |                - |
|  cbrt |   Wide |         uFP64_Fast | 147849216 |    300x | 971.056 us | 0.17% | 955.192 us | 0.12% | 154.785G |    548x | 951.985 us | rel 2.90e-15 |                - |
| hypot |   Wide |         uFP64_Fast | 147849216 |    320x | 909.263 us | 0.17% | 893.457 us | 0.12% | 165.480G |    585x | 889.221 us | rel 4.49e-16 |                - |
|  sinh |   Wide |         uFP64_Fast | 147849216 |    490x |   2.315 ms | 0.52% |   2.299 ms | 0.52% |  64.312G |    490x |   2.295 ms | rel 1.73e-12 |                - |
|  cosh |   Wide |         uFP64_Fast | 147849216 |    322x |   2.248 ms | 0.47% |   2.232 ms | 0.47% |  66.242G |    322x |   2.228 ms | rel 1.08e-13 |                - |
|  tanh |   Wide |         uFP64_Fast | 147849216 |    338x |   1.594 ms | 0.36% |   1.579 ms | 0.36% |  93.660G |    338x |   1.576 ms | rel 1.29e-15 |                - |
|  erfc |   Wide |         uFP64_Fast | 147849216 |    564x |   8.262 ms | 0.16% |   8.246 ms | 0.16% |  17.929G |    564x |   8.245 ms | rel 3.59e-16 |                - |
|   log | Narrow | uFP64_Exact_Native | 147849216 |    960x |   4.051 ms | 0.09% |   4.035 ms | 0.08% |  36.640G |    960x |   4.030 ms | rel 1.54e-16 |   0.0008% (1195) |
|  log2 | Narrow | uFP64_Exact_Native | 147849216 |    396x |   4.132 ms | 0.10% |   4.116 ms | 0.10% |  35.921G |    396x |   4.110 ms | rel 4.11e-16 |   0.0008% (1119) |
| log10 | Narrow | uFP64_Exact_Native | 147849216 |    362x |   4.421 ms | 0.09% |   4.405 ms | 0.08% |  33.562G |    362x |   4.400 ms | rel 3.50e-16 |   0.0007% (1057) |
| log1p | Narrow | uFP64_Exact_Native | 147849216 |    354x |   6.875 ms | 0.13% |   6.859 ms | 0.13% |  21.555G |    354x |   6.849 ms | rel 2.87e-16 |  0.0121% (17839) |
|   exp | Narrow | uFP64_Exact_Native | 147849216 |    350x |   1.946 ms | 0.28% |   1.929 ms | 0.27% |  76.630G |    350x |   1.927 ms | rel 2.70e-16 |   0.0008% (1142) |
|  exp2 | Narrow | uFP64_Exact_Native | 147849216 |    318x |   2.098 ms | 0.31% |   2.082 ms | 0.30% |  71.023G |    318x |   2.078 ms | rel 3.17e-16 |   0.0008% (1148) |
| expm1 | Narrow | uFP64_Exact_Native | 147849216 |    418x |   3.959 ms | 0.40% |   3.943 ms | 0.40% |  37.500G |    418x |   3.938 ms | rel 3.48e-16 |  0.0121% (17903) |
|   sin | Narrow | uFP64_Exact_Native | 147849216 |    486x |   5.163 ms | 0.44% |   5.147 ms | 0.44% |  28.725G |    486x |   5.139 ms | rel 2.38e-16 |  0.0486% (71904) |
|   cos | Narrow | uFP64_Exact_Native | 147849216 |    410x |   4.716 ms | 0.38% |   4.699 ms | 0.38% |  31.461G |    410x |   4.692 ms | rel 2.58e-16 |  0.0490% (72495) |
|   tan | Narrow | uFP64_Exact_Native | 147849216 |    552x |  11.179 ms | 0.33% |  11.162 ms | 0.33% |  13.245G |    552x |  11.154 ms | rel 2.04e-16 | 0.0977% (144412) |
|  atan | Narrow | uFP64_Exact_Native | 147849216 |    540x |   8.093 ms | 0.29% |   8.076 ms | 0.29% |  18.307G |    540x |   8.074 ms | rel 2.47e-16 |  0.0121% (17955) |
| atan2 | Narrow | uFP64_Exact_Native | 147849216 |    576x |   9.793 ms | 0.31% |   9.777 ms | 0.31% |  15.123G |    576x |   9.771 ms | rel 3.14e-16 |  0.0122% (18054) |
|   pow | Narrow | uFP64_Exact_Native | 147849216 |    560x |  11.996 ms | 0.16% |  11.980 ms | 0.16% |  12.341G |    560x |  11.978 ms | rel 2.99e-16 |   0.0061% (9089) |
|  cbrt | Narrow | uFP64_Exact_Native | 147849216 |    396x |   3.102 ms | 0.26% |   3.086 ms | 0.26% |  47.907G |    396x |   3.083 ms |        0 ULP |   0.0008% (1120) |
| hypot | Narrow | uFP64_Exact_Native | 147849216 |    444x |   3.579 ms | 0.21% |   3.563 ms | 0.21% |  41.499G |    444x |   3.561 ms | rel 2.59e-16 |   0.0008% (1192) |
|  sinh | Narrow | uFP64_Exact_Native | 147849216 |    454x |  12.253 ms | 0.12% |  12.236 ms | 0.12% |  12.083G |    454x |  12.226 ms | rel 4.19e-16 |  0.0487% (72051) |
|  cosh | Narrow | uFP64_Exact_Native | 147849216 |    442x |   5.065 ms | 0.23% |   5.049 ms | 0.23% |  29.283G |    442x |   5.044 ms | rel 3.91e-16 |   0.0015% (2209) |
|  tanh | Narrow | uFP64_Exact_Native | 147849216 |    376x |   7.352 ms | 0.29% |   7.336 ms | 0.29% |  20.154G |    376x |   7.330 ms | rel 2.49e-16 |  0.0243% (35937) |
|  erfc | Narrow | uFP64_Exact_Native | 147849216 |    440x |  11.920 ms | 0.13% |  11.904 ms | 0.13% |  12.420G |    440x |  11.894 ms | rel 2.34e-16 |   0.0030% (4465) |
|   log |   Wide | uFP64_Exact_Native | 147849216 |    400x |   5.033 ms | 0.10% |   5.017 ms | 0.10% |  29.468G |    400x |   5.010 ms |        0 ULP |   0.0008% (1176) |
|  log2 |   Wide | uFP64_Exact_Native | 147849216 |    496x |   5.270 ms | 0.16% |   5.254 ms | 0.16% |  28.143G |    496x |   5.247 ms | rel 2.50e-14 |    0.0006% (953) |
| log10 |   Wide | uFP64_Exact_Native | 147849216 |    446x |   5.561 ms | 0.18% |   5.545 ms | 0.18% |  26.664G |    446x |   5.539 ms | rel 2.68e-14 |   0.0010% (1499) |
| log1p |   Wide | uFP64_Exact_Native | 147849216 |    560x |  10.045 ms | 0.10% |  10.029 ms | 0.10% |  14.743G |    560x |  10.019 ms |        0 ULP |  0.0119% (17627) |
|   exp |   Wide | uFP64_Exact_Native | 147849216 |    336x |   2.021 ms | 0.31% |   2.005 ms | 0.30% |  73.759G |    336x |   1.999 ms | rel 1.98e-16 |   0.0007% (1062) |
|  exp2 |   Wide | uFP64_Exact_Native | 147849216 |    346x |   3.169 ms | 0.08% |   3.154 ms | 0.08% |  46.870G |    346x |   3.149 ms | rel 2.03e-16 |   0.0007% (1061) |
| expm1 |   Wide | uFP64_Exact_Native | 147849216 |    330x |   8.605 ms | 0.10% |   8.590 ms | 0.10% |  17.211G |    330x |   8.577 ms | rel 1.98e-16 |   0.0061% (8945) |
|   sin |   Wide | uFP64_Exact_Native | 147849216 |    410x |   8.243 ms | 0.30% |   8.227 ms | 0.30% |  17.971G |    410x |   8.216 ms | rel 1.32e-15 |  0.0483% (71450) |
|   cos |   Wide | uFP64_Exact_Native | 147849216 |    526x |   8.161 ms | 0.30% |   8.145 ms | 0.30% |  18.153G |    526x |   8.136 ms | rel 2.84e-16 |  0.0498% (73580) |
|   tan |   Wide | uFP64_Exact_Native | 147849216 |    584x |  16.394 ms | 0.31% |  16.378 ms | 0.31% |   9.027G |    584x |  16.369 ms | rel 2.93e-16 | 0.0984% (145520) |
|  atan |   Wide | uFP64_Exact_Native | 147849216 |    514x |   9.534 ms | 0.30% |   9.518 ms | 0.30% |  15.534G |    514x |   9.513 ms | rel 8.48e-16 |  0.0123% (18119) |
| atan2 |   Wide | uFP64_Exact_Native | 147849216 |    482x |  17.710 ms | 0.16% |  17.694 ms | 0.16% |   8.356G |    482x |  17.686 ms | rel 6.53e-16 |  0.0120% (17692) |
|   pow |   Wide | uFP64_Exact_Native | 147849216 |    432x |  14.044 ms | 0.09% |  14.028 ms | 0.09% |  10.540G |    432x |  14.012 ms | rel 3.90e-16 |   0.0063% (9324) |
|  cbrt |   Wide | uFP64_Exact_Native | 147849216 |    426x |   3.174 ms | 0.30% |   3.158 ms | 0.30% |  46.817G |    426x |   3.152 ms |        0 ULP |   0.0008% (1169) |
| hypot |   Wide | uFP64_Exact_Native | 147849216 |    390x |   3.542 ms | 0.26% |   3.525 ms | 0.26% |  41.938G |    390x |   3.521 ms | rel 2.24e-16 |   0.0007% (1075) |
|  sinh |   Wide | uFP64_Exact_Native | 147849216 |    414x |  12.556 ms | 0.12% |  12.540 ms | 0.12% |  11.790G |    414x |  12.527 ms | rel 4.23e-16 |  0.0243% (35984) |
|  cosh |   Wide | uFP64_Exact_Native | 147849216 |    344x |  10.097 ms | 0.05% |  10.080 ms | 0.04% |  14.667G |    344x |  10.073 ms | rel 2.10e-16 |   0.0012% (1817) |
|  tanh |   Wide | uFP64_Exact_Native | 147849216 |    488x |  11.785 ms | 0.12% |  11.769 ms | 0.12% |  12.563G |    488x |  11.756 ms | rel 6.44e-16 |  0.0239% (35306) |
|  erfc |   Wide | uFP64_Exact_Native | 147849216 |    334x |  44.860 ms | 0.24% |  44.843 ms | 0.24% |   3.297G |    334x |  44.832 ms | rel 3.59e-16 |   0.0032% (4710) |
|   log | Narrow |        uFP64_Exact | 147849216 |    334x |   4.081 ms | 0.08% |   4.064 ms | 0.08% |  36.377G |    334x |   4.060 ms | rel 1.54e-16 |   0.0008% (1195) |
|  log2 | Narrow |        uFP64_Exact | 147849216 |    344x |   4.175 ms | 0.10% |   4.159 ms | 0.10% |  35.553G |    344x |   4.153 ms | rel 4.11e-16 |   0.0008% (1119) |
| log10 | Narrow |        uFP64_Exact | 147849216 |    336x |   4.425 ms | 0.10% |   4.409 ms | 0.09% |  33.531G |    336x |   4.404 ms | rel 3.50e-16 |   0.0007% (1057) |
| log1p | Narrow |        uFP64_Exact | 147849216 |    382x |   6.849 ms | 0.13% |   6.833 ms | 0.13% |  21.639G |    382x |   6.824 ms | rel 2.87e-16 |  0.0121% (17839) |
|   exp | Narrow |        uFP64_Exact | 147849216 |    336x |   1.950 ms | 0.29% |   1.934 ms | 0.29% |  76.459G |    336x |   1.929 ms | rel 2.70e-16 |   0.0008% (1142) |
|  exp2 | Narrow |        uFP64_Exact | 147849216 |    330x |   2.108 ms | 0.31% |   2.092 ms | 0.31% |  70.670G |    330x |   2.088 ms | rel 3.17e-16 |   0.0008% (1148) |
| expm1 | Narrow |        uFP64_Exact | 147849216 |    592x |   3.982 ms | 0.41% |   3.966 ms | 0.41% |  37.277G |    592x |   3.961 ms | rel 3.48e-16 |  0.0121% (17903) |
|   sin | Narrow |        uFP64_Exact | 147849216 |    508x |   5.173 ms | 0.45% |   5.157 ms | 0.45% |  28.670G |    508x |   5.151 ms | rel 2.38e-16 |  0.0486% (71904) |
|   cos | Narrow |        uFP64_Exact | 147849216 |    504x |   4.730 ms | 0.36% |   4.713 ms | 0.36% |  31.368G |    504x |   4.705 ms | rel 2.58e-16 |  0.0490% (72495) |
|   tan | Narrow |        uFP64_Exact | 147849216 |    528x |  11.366 ms | 0.32% |  11.349 ms | 0.32% |  13.027G |    528x |  11.340 ms | rel 2.04e-16 | 0.0977% (144412) |
|  atan | Narrow |        uFP64_Exact | 147849216 |    460x |   8.145 ms | 0.27% |   8.129 ms | 0.27% |  18.188G |    460x |   8.121 ms | rel 2.47e-16 |  0.0121% (17955) |
| atan2 | Narrow |        uFP64_Exact | 147849216 |    482x |   9.796 ms | 0.30% |   9.780 ms | 0.30% |  15.118G |    482x |   9.771 ms | rel 3.14e-16 |  0.0122% (18054) |
|   pow | Narrow |        uFP64_Exact | 147849216 |    484x |  11.954 ms | 0.16% |  11.938 ms | 0.16% |  12.385G |    484x |  11.933 ms | rel 2.99e-16 |   0.0061% (9089) |
|  cbrt | Narrow |        uFP64_Exact | 147849216 |    364x |   3.090 ms | 0.26% |   3.074 ms | 0.26% |  48.098G |    364x |   3.071 ms |        0 ULP |   0.0008% (1120) |
| hypot | Narrow |        uFP64_Exact | 147849216 |    434x |   3.581 ms | 0.20% |   3.565 ms | 0.21% |  41.473G |    434x |   3.563 ms | rel 2.59e-16 |   0.0008% (1192) |
|  sinh | Narrow |        uFP64_Exact | 147849216 |    446x |  12.223 ms | 0.13% |  12.207 ms | 0.13% |  12.112G |    446x |  12.197 ms | rel 4.19e-16 |  0.0487% (72051) |
|  cosh | Narrow |        uFP64_Exact | 147849216 |    466x |   5.064 ms | 0.25% |   5.047 ms | 0.25% |  29.292G |    466x |   5.044 ms | rel 3.91e-16 |   0.0015% (2209) |
|  tanh | Narrow |        uFP64_Exact | 147849216 |    456x |   7.316 ms | 0.30% |   7.302 ms | 0.30% |  20.249G |    456x |   7.300 ms | rel 2.49e-16 |  0.0243% (35937) |
|  erfc | Narrow |        uFP64_Exact | 147849216 |    430x |  11.897 ms | 0.13% |  11.882 ms | 0.13% |  12.443G |    430x |  11.879 ms | rel 2.34e-16 |   0.0030% (4465) |
|   log |   Wide |        uFP64_Exact | 147849216 |    358x |   5.048 ms | 0.10% |   5.033 ms | 0.10% |  29.376G |    358x |   5.028 ms |        0 ULP |   0.0008% (1176) |
|  log2 |   Wide |        uFP64_Exact | 147849216 |    372x |   5.287 ms | 0.15% |   5.271 ms | 0.15% |  28.050G |    372x |   5.265 ms | rel 2.50e-14 |    0.0006% (953) |
| log10 |   Wide |        uFP64_Exact | 147849216 |    460x |   5.576 ms | 0.18% |   5.560 ms | 0.18% |  26.593G |    460x |   5.553 ms | rel 2.68e-14 |   0.0010% (1499) |
| log1p |   Wide |        uFP64_Exact | 147849216 |    450x |   9.995 ms | 0.11% |   9.978 ms | 0.11% |  14.817G |    450x |   9.970 ms |        0 ULP |  0.0119% (17627) |
|   exp |   Wide |        uFP64_Exact | 147849216 |    314x |   2.022 ms | 0.33% |   2.005 ms | 0.31% |  73.728G |    314x |   2.001 ms | rel 1.98e-16 |   0.0007% (1062) |
|  exp2 |   Wide |        uFP64_Exact | 147849216 |   1022x |   3.187 ms | 0.08% |   3.171 ms | 0.07% |  46.625G |   1022x |   3.165 ms | rel 2.03e-16 |   0.0007% (1061) |
| expm1 |   Wide |        uFP64_Exact | 147849216 |    424x |   8.625 ms | 0.11% |   8.608 ms | 0.11% |  17.175G |    424x |   8.596 ms | rel 1.98e-16 |   0.0061% (8945) |
|   sin |   Wide |        uFP64_Exact | 147849216 |    640x |   8.330 ms | 0.29% |   8.314 ms | 0.29% |  17.784G |    640x |   8.301 ms | rel 1.32e-15 |  0.0483% (71450) |
|   cos |   Wide |        uFP64_Exact | 147849216 |    420x |   8.250 ms | 0.31% |   8.233 ms | 0.31% |  17.957G |    420x |   8.226 ms | rel 2.84e-16 |  0.0498% (73580) |
|   tan |   Wide |        uFP64_Exact | 147849216 |    588x |  16.375 ms | 0.32% |  16.359 ms | 0.32% |   9.038G |    588x |  16.347 ms | rel 2.93e-16 | 0.0984% (145520) |
|  atan |   Wide |        uFP64_Exact | 147849216 |    500x |   9.543 ms | 0.29% |   9.526 ms | 0.28% |  15.520G |    500x |   9.520 ms | rel 8.48e-16 |  0.0123% (18119) |
| atan2 |   Wide |        uFP64_Exact | 147849216 |    466x |  17.745 ms | 0.16% |  17.729 ms | 0.16% |   8.339G |    466x |  17.721 ms | rel 6.53e-16 |  0.0120% (17692) |
|   pow |   Wide |        uFP64_Exact | 147849216 |    402x |  13.979 ms | 0.08% |  13.962 ms | 0.08% |  10.589G |    402x |  13.947 ms | rel 3.90e-16 |   0.0063% (9324) |
|  cbrt |   Wide |        uFP64_Exact | 147849216 |    356x |   3.185 ms | 0.31% |   3.169 ms | 0.32% |  46.661G |    356x |   3.165 ms |        0 ULP |   0.0008% (1169) |
| hypot |   Wide |        uFP64_Exact | 147849216 |    382x |   3.544 ms | 0.28% |   3.528 ms | 0.28% |  41.913G |    382x |   3.525 ms | rel 2.24e-16 |   0.0007% (1075) |
|  sinh |   Wide |        uFP64_Exact | 147849216 |    442x |  12.570 ms | 0.12% |  12.553 ms | 0.12% |  11.778G |    442x |  12.540 ms | rel 4.23e-16 |  0.0243% (35984) |
|  cosh |   Wide |        uFP64_Exact | 147849216 |    328x |  10.097 ms | 0.04% |  10.081 ms | 0.04% |  14.666G |    328x |  10.075 ms | rel 2.10e-16 |   0.0012% (1817) |
|  tanh |   Wide |        uFP64_Exact | 147849216 |    450x |  11.775 ms | 0.12% |  11.759 ms | 0.12% |  12.573G |    450x |  11.747 ms | rel 6.44e-16 |  0.0239% (35306) |
|  erfc |   Wide |        uFP64_Exact | 147849216 |    339x |  44.186 ms | 0.26% |  44.169 ms | 0.26% |   3.347G |    339x |  44.143 ms | rel 3.59e-16 |   0.0032% (4710) |
|   log | Narrow |        Native_FP64 | 147849216 |    420x |   5.680 ms | 0.02% |   5.665 ms | 0.02% |  26.101G |    420x |   5.661 ms |        0 ULP |                - |
|  log2 | Narrow |        Native_FP64 | 147849216 |    320x |   6.071 ms | 0.03% |   6.055 ms | 0.02% |  24.417G |    320x |   6.052 ms |        0 ULP |                - |
| log10 | Narrow |        Native_FP64 | 147849216 |    354x |   6.071 ms | 0.03% |   6.055 ms | 0.02% |  24.417G |    354x |   6.052 ms |        0 ULP |                - |
| log1p | Narrow |        Native_FP64 | 147849216 |    328x |   9.944 ms | 0.02% |   9.928 ms | 0.02% |  14.893G |    328x |   9.925 ms |        0 ULP |                - |
|   exp | Narrow |        Native_FP64 | 147849216 |    308x |   3.107 ms | 0.04% |   3.091 ms | 0.03% |  47.836G |    308x |   3.088 ms |        0 ULP |                - |
|  exp2 | Narrow |        Native_FP64 | 147849216 |    308x |   3.299 ms | 0.03% |   3.284 ms | 0.03% |  45.021G |    308x |   3.282 ms |        0 ULP |                - |
| expm1 | Narrow |        Native_FP64 | 147849216 |    308x |   3.830 ms | 0.03% |   3.815 ms | 0.03% |  38.752G |    308x |   3.813 ms |        0 ULP |                - |
|   sin | Narrow |        Native_FP64 | 147849216 |    360x |   3.775 ms | 0.04% |   3.761 ms | 0.04% |  39.314G |    360x |   3.758 ms |        0 ULP |                - |
|   cos | Narrow |        Native_FP64 | 147849216 |    334x |   3.775 ms | 0.04% |   3.761 ms | 0.04% |  39.313G |    334x |   3.759 ms |        0 ULP |                - |
|   tan | Narrow |        Native_FP64 | 147849216 |    302x |   5.186 ms | 0.02% |   5.172 ms | 0.02% |  28.587G |    302x |   5.170 ms |        0 ULP |                - |
|  atan | Narrow |        Native_FP64 | 147849216 |    448x |   4.823 ms | 0.03% |   4.809 ms | 0.03% |  30.747G |    448x |   4.806 ms |        0 ULP |                - |
| atan2 | Narrow |        Native_FP64 | 147849216 |    352x |   7.010 ms | 0.02% |   6.996 ms | 0.02% |  21.134G |    352x |   6.993 ms |        0 ULP |                - |
|   pow | Narrow |        Native_FP64 | 147849216 |    412x |  16.084 ms | 0.01% |  16.069 ms | 0.01% |   9.201G |    412x |  16.068 ms |        0 ULP |                - |
|  cbrt | Narrow |        Native_FP64 | 147849216 |    382x |   2.600 ms | 0.05% |   2.585 ms | 0.04% |  57.191G |    382x |   2.582 ms |        0 ULP |                - |
| hypot | Narrow |        Native_FP64 | 147849216 |    304x |   2.872 ms | 0.04% |   2.857 ms | 0.04% |  51.741G |    304x |   2.855 ms |        0 ULP |                - |
|  sinh | Narrow |        Native_FP64 | 147849216 |    314x |   1.924 ms | 0.07% |   1.910 ms | 0.05% |  77.427G |    314x |   1.907 ms |        0 ULP |                - |
|  cosh | Narrow |        Native_FP64 | 147849216 |    304x |   4.015 ms | 0.03% |   4.000 ms | 0.03% |  36.958G |    304x |   3.998 ms |        0 ULP |                - |
|  tanh | Narrow |        Native_FP64 | 147849216 |    308x |   7.219 ms | 0.04% |   7.204 ms | 0.02% |  20.523G |    308x |   7.202 ms |        0 ULP |                - |
|  erfc | Narrow |        Native_FP64 | 147849216 |    330x |  11.913 ms | 0.01% |  11.899 ms | 0.01% |  12.426G |    330x |  11.896 ms |        0 ULP |                - |
|   log |   Wide |        Native_FP64 | 147849216 |    336x |   5.895 ms | 0.02% |   5.880 ms | 0.02% |  25.143G |    336x |   5.878 ms |        0 ULP |                - |
|  log2 |   Wide |        Native_FP64 | 147849216 |    334x |   6.278 ms | 0.02% |   6.263 ms | 0.02% |  23.606G |    334x |   6.260 ms |        0 ULP |                - |
| log10 |   Wide |        Native_FP64 | 147849216 |    410x |   6.277 ms | 0.02% |   6.263 ms | 0.02% |  23.608G |    410x |   6.261 ms |        0 ULP |                - |
| log1p |   Wide |        Native_FP64 | 147849216 |    488x |  10.174 ms | 0.02% |  10.160 ms | 0.02% |  14.553G |    488x |  10.157 ms |        0 ULP |                - |
|   exp |   Wide |        Native_FP64 | 147849216 |    442x |   3.308 ms | 0.03% |   3.293 ms | 0.02% |  44.898G |    442x |   3.291 ms |        0 ULP |                - |
|  exp2 |   Wide |        Native_FP64 | 147849216 |    430x |   3.501 ms | 0.03% |   3.487 ms | 0.03% |  42.406G |    430x |   3.484 ms |        0 ULP |                - |
| expm1 |   Wide |        Native_FP64 | 147849216 |    346x |   4.425 ms | 0.03% |   4.410 ms | 0.02% |  33.524G |    346x |   4.408 ms |        0 ULP |                - |
|   sin |   Wide |        Native_FP64 | 147849216 |    336x |   4.022 ms | 0.04% |   4.008 ms | 0.04% |  36.890G |    336x |   4.006 ms |        0 ULP |                - |
|   cos |   Wide |        Native_FP64 | 147849216 |    338x |   4.021 ms | 0.04% |   4.007 ms | 0.04% |  36.900G |    338x |   4.005 ms |        0 ULP |                - |
|   tan |   Wide |        Native_FP64 | 147849216 |    318x |   6.743 ms | 0.09% |   6.728 ms | 0.09% |  21.975G |    318x |   6.725 ms |        0 ULP |                - |
|  atan |   Wide |        Native_FP64 | 147849216 |    322x |   5.747 ms | 0.02% |   5.733 ms | 0.02% |  25.790G |    322x |   5.730 ms |        0 ULP |                - |
| atan2 |   Wide |        Native_FP64 | 147849216 |    392x |   7.224 ms | 0.02% |   7.209 ms | 0.02% |  20.508G |    392x |   7.206 ms |        0 ULP |                - |
|   pow |   Wide |        Native_FP64 | 147849216 |    366x |  16.292 ms | 0.01% |  16.278 ms | 0.01% |   9.083G |    366x |  16.276 ms |        0 ULP |                - |
|  cbrt |   Wide |        Native_FP64 | 147849216 |    330x |   2.811 ms | 0.05% |   2.797 ms | 0.04% |  52.867G |    330x |   2.794 ms |        0 ULP |                - |
| hypot |   Wide |        Native_FP64 | 147849216 |    326x |   3.078 ms | 0.03% |   3.063 ms | 0.03% |  48.262G |    326x |   3.061 ms |        0 ULP |                - |
|  sinh |   Wide |        Native_FP64 | 147849216 |    352x |   7.739 ms | 0.02% |   7.724 ms | 0.01% |  19.140G |    352x |   7.721 ms |        0 ULP |                - |
|  cosh |   Wide |        Native_FP64 | 147849216 |    314x |   4.220 ms | 0.03% |   4.206 ms | 0.02% |  35.156G |    314x |   4.203 ms |        0 ULP |                - |
|  tanh |   Wide |        Native_FP64 | 147849216 |    576x |   7.439 ms | 0.02% |   7.424 ms | 0.02% |  19.914G |    576x |   7.423 ms |        0 ULP |                - |
|  erfc |   Wide |        Native_FP64 | 147849216 |    384x |  12.123 ms | 0.01% |  12.108 ms | 0.01% |  12.211G |    384x |  12.105 ms |        0 ULP |                - |
