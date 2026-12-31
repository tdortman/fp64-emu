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
Run:  [1/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.273094ms GPU, 1.286365ms CPU, 0.61s total GPU, 0.64s total wall, 476x 
Pass: Batch: 1.290046ms GPU, 0.61s total GPU, 0.61s total wall, 476x
Run:  [2/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.911655ms GPU, 0.925333ms CPU, 0.34s total GPU, 0.37s total wall, 372x 
Pass: Batch: 0.919058ms GPU, 0.52s total GPU, 0.52s total wall, 568x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.979700ms GPU, 1.993012ms CPU, 0.67s total GPU, 0.69s total wall, 338x 
Pass: Batch: 1.985394ms GPU, 0.67s total GPU, 0.67s total wall, 338x
Run:  [4/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.123601ms GPU, 1.137047ms CPU, 0.40s total GPU, 0.42s total wall, 352x 
Pass: Batch: 1.127477ms GPU, 0.52s total GPU, 0.52s total wall, 461x
Run:  [5/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.040960ms GPU, 0.054668ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.039436ms GPU, 1.47s total GPU, 1.47s total wall, 37209x
Run:  [6/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.446197ms GPU, 0.460171ms CPU, 0.18s total GPU, 0.21s total wall, 408x 
Pass: Batch: 0.451949ms GPU, 0.52s total GPU, 0.52s total wall, 1157x
Run:  [7/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.181511ms GPU, 2.194349ms CPU, 0.79s total GPU, 0.82s total wall, 364x 
Pass: Batch: 2.180259ms GPU, 0.79s total GPU, 0.79s total wall, 364x
Run:  [8/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.106028ms GPU, 2.119587ms CPU, 0.93s total GPU, 0.96s total wall, 440x 
Pass: Batch: 2.116529ms GPU, 0.93s total GPU, 0.93s total wall, 440x
Run:  [9/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.869204ms GPU, 0.882296ms CPU, 0.40s total GPU, 0.43s total wall, 458x 
Pass: Batch: 0.875880ms GPU, 0.52s total GPU, 0.52s total wall, 594x
Run:  [10/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.872512ms GPU, 0.885728ms CPU, 0.26s total GPU, 0.28s total wall, 300x 
Pass: Batch: 0.878019ms GPU, 0.52s total GPU, 0.52s total wall, 595x
Run:  [11/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.378963ms GPU, 0.391853ms CPU, 0.06s total GPU, 0.07s total wall, 146x 
Pass: Batch: 0.385455ms GPU, 0.53s total GPU, 0.53s total wall, 1371x
Run:  [12/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.484798ms GPU, 0.497989ms CPU, 0.20s total GPU, 0.23s total wall, 418x 
Pass: Batch: 0.490306ms GPU, 0.52s total GPU, 0.52s total wall, 1068x
Run:  [13/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.963866ms GPU, 0.977071ms CPU, 0.33s total GPU, 0.36s total wall, 342x 
Pass: Batch: 0.969809ms GPU, 0.53s total GPU, 0.53s total wall, 542x
Run:  [14/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.239823ms GPU, 0.252889ms CPU, 0.10s total GPU, 0.13s total wall, 406x 
Pass: Batch: 0.235839ms GPU, 0.52s total GPU, 0.52s total wall, 2201x
Run:  [15/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.428700ms GPU, 0.441670ms CPU, 0.13s total GPU, 0.15s total wall, 306x 
Pass: Batch: 0.434620ms GPU, 0.53s total GPU, 0.53s total wall, 1213x
Run:  [16/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.316763ms GPU, 1.329888ms CPU, 0.37s total GPU, 0.40s total wall, 284x 
Pass: Batch: 1.305973ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [17/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.870906ms GPU, 0.883850ms CPU, 0.46s total GPU, 0.50s total wall, 530x 
Pass: Batch: 0.885814ms GPU, 0.52s total GPU, 0.52s total wall, 587x
Run:  [18/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.455597ms GPU, 0.468615ms CPU, 0.23s total GPU, 0.26s total wall, 496x 
Pass: Batch: 0.456327ms GPU, 0.52s total GPU, 0.52s total wall, 1142x
Run:  [19/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.881488ms GPU, 1.894536ms CPU, 0.58s total GPU, 0.61s total wall, 310x 
Pass: Batch: 1.886928ms GPU, 0.58s total GPU, 0.58s total wall, 310x
Run:  [20/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.769275ms GPU, 0.782488ms CPU, 0.30s total GPU, 0.33s total wall, 388x 
Pass: Batch: 0.770555ms GPU, 0.52s total GPU, 0.52s total wall, 676x
Run:  [21/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.383069ms GPU, 0.396076ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.376408ms GPU, 0.51s total GPU, 0.51s total wall, 1363x
Run:  [22/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.315719ms GPU, 0.328937ms CPU, 0.06s total GPU, 0.07s total wall, 188x 
Pass: Batch: 0.316882ms GPU, 0.52s total GPU, 0.52s total wall, 1643x
Run:  [23/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.392505ms GPU, 0.405469ms CPU, 0.15s total GPU, 0.18s total wall, 392x 
Pass: Batch: 0.398537ms GPU, 0.53s total GPU, 0.53s total wall, 1326x
Run:  [24/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.010866ms GPU, 2.024078ms CPU, 0.66s total GPU, 0.68s total wall, 326x 
Pass: Batch: 2.010505ms GPU, 0.66s total GPU, 0.66s total wall, 326x
Run:  [25/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.932271ms GPU, 1.945125ms CPU, 0.68s total GPU, 0.71s total wall, 354x 
Pass: Batch: 1.939766ms GPU, 0.69s total GPU, 0.69s total wall, 354x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.781217ms GPU, 0.794227ms CPU, 0.31s total GPU, 0.34s total wall, 398x 
Pass: Batch: 0.786711ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [27/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.783904ms GPU, 0.796811ms CPU, 0.39s total GPU, 0.43s total wall, 498x 
Pass: Batch: 0.789530ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [28/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.349115ms GPU, 0.362594ms CPU, 0.19s total GPU, 0.23s total wall, 534x 
Pass: Batch: 0.346198ms GPU, 0.52s total GPU, 0.52s total wall, 1494x
Run:  [29/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.359014ms GPU, 0.372019ms CPU, 0.15s total GPU, 0.18s total wall, 406x 
Pass: Batch: 0.361512ms GPU, 0.50s total GPU, 0.50s total wall, 1394x
Run:  [30/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.277311ms GPU, 0.290447ms CPU, 0.08s total GPU, 0.11s total wall, 306x 
Pass: Batch: 0.284765ms GPU, 0.53s total GPU, 0.53s total wall, 1867x
Run:  [31/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.530838ms GPU, 0.543739ms CPU, 0.21s total GPU, 0.24s total wall, 398x 
Pass: Batch: 0.538091ms GPU, 0.53s total GPU, 0.53s total wall, 980x
Run:  [32/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.096765ms GPU, 1.109920ms CPU, 0.38s total GPU, 0.40s total wall, 344x 
Pass: Batch: 1.099077ms GPU, 0.52s total GPU, 0.52s total wall, 476x
Run:  [33/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.179090ms GPU, 0.192185ms CPU, 0.07s total GPU, 0.11s total wall, 412x 
Pass: Batch: 0.177379ms GPU, 0.52s total GPU, 0.52s total wall, 2942x
Run:  [34/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.160728ms GPU, 0.173800ms CPU, 0.07s total GPU, 0.11s total wall, 450x 
Pass: Batch: 0.160959ms GPU, 0.52s total GPU, 0.52s total wall, 3226x
Run:  [35/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.310622ms GPU, 1.323409ms CPU, 0.33s total GPU, 0.35s total wall, 252x 
Pass: Batch: 1.306139ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [36/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.151247ms GPU, 3.164064ms CPU, 1.23s total GPU, 1.26s total wall, 390x 
Pass: Batch: 3.180457ms GPU, 1.24s total GPU, 1.24s total wall, 390x
Run:  [37/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.178267ms GPU, 3.191424ms CPU, 1.00s total GPU, 1.02s total wall, 314x 
Pass: Batch: 3.184894ms GPU, 1.00s total GPU, 1.00s total wall, 314x
Run:  [38/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.342135ms GPU, 1.355097ms CPU, 0.44s total GPU, 0.47s total wall, 328x 
Pass: Batch: 1.347034ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [39/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.219205ms GPU, 4.232329ms CPU, 1.72s total GPU, 1.75s total wall, 408x 
Pass: Batch: 4.224253ms GPU, 1.72s total GPU, 1.72s total wall, 408x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.418931ms GPU, 2.431900ms CPU, 0.82s total GPU, 0.85s total wall, 340x 
Pass: Batch: 2.424531ms GPU, 0.82s total GPU, 0.82s total wall, 340x
Run:  [41/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.415936ms GPU, 0.429078ms CPU, 0.03s total GPU, 0.03s total wall, 64x 
Pass: Batch: 0.408455ms GPU, 0.51s total GPU, 0.51s total wall, 1255x
Run:  [42/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.075776ms GPU, 0.089209ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.072694ms GPU, 1.48s total GPU, 1.48s total wall, 20364x
Run:  [43/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.145408ms GPU, 0.158914ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.142404ms GPU, 0.51s total GPU, 0.51s total wall, 3591x
Run:  [44/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.145408ms GPU, 0.158621ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.140553ms GPU, 0.50s total GPU, 0.50s total wall, 3584x
Run:  [45/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.473088ms GPU, 0.486751ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.481256ms GPU, 0.53s total GPU, 0.53s total wall, 1105x
Run:  [46/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.241664ms GPU, 0.254804ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.236639ms GPU, 0.51s total GPU, 0.51s total wall, 2154x
Run:  [47/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.727177ms GPU, 0.740441ms CPU, 0.23s total GPU, 0.25s total wall, 314x 
Pass: Batch: 0.733600ms GPU, 0.52s total GPU, 0.52s total wall, 712x
Run:  [48/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.485280ms GPU, 3.498171ms CPU, 1.12s total GPU, 1.15s total wall, 322x 
Pass: Batch: 3.485836ms GPU, 1.12s total GPU, 1.12s total wall, 322x
Run:  [49/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.260947ms GPU, 1.274113ms CPU, 0.47s total GPU, 0.49s total wall, 370x 
Pass: Batch: 1.269014ms GPU, 0.52s total GPU, 0.52s total wall, 412x
Run:  [50/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.248215ms GPU, 1.261156ms CPU, 0.61s total GPU, 0.65s total wall, 488x 
Pass: Batch: 1.254387ms GPU, 0.61s total GPU, 0.61s total wall, 488x
Run:  [51/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.732165ms GPU, 0.745285ms CPU, 0.31s total GPU, 0.35s total wall, 430x 
Pass: Batch: 0.738636ms GPU, 0.52s total GPU, 0.52s total wall, 710x
Run:  [52/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.858141ms GPU, 0.871134ms CPU, 0.31s total GPU, 0.33s total wall, 358x 
Pass: Batch: 0.864283ms GPU, 0.52s total GPU, 0.52s total wall, 605x
Run:  [53/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.601322ms GPU, 1.614655ms CPU, 0.55s total GPU, 0.57s total wall, 342x 
Pass: Batch: 1.621507ms GPU, 0.55s total GPU, 0.55s total wall, 342x
Run:  [54/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.292171ms GPU, 0.305080ms CPU, 0.12s total GPU, 0.15s total wall, 420x 
Pass: Batch: 0.294891ms GPU, 0.53s total GPU, 0.53s total wall, 1808x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.326993ms GPU, 0.340165ms CPU, 0.14s total GPU, 0.18s total wall, 438x 
Pass: Batch: 0.329099ms GPU, 0.52s total GPU, 0.52s total wall, 1590x
Run:  [56/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.212695ms GPU, 0.225670ms CPU, 0.07s total GPU, 0.10s total wall, 350x 
Pass: Batch: 0.216862ms GPU, 0.53s total GPU, 0.53s total wall, 2434x
Run:  [57/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.346933ms GPU, 0.360078ms CPU, 0.15s total GPU, 0.19s total wall, 444x 
Pass: Batch: 0.349260ms GPU, 0.53s total GPU, 0.53s total wall, 1504x
Run:  [58/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.373419ms GPU, 0.386370ms CPU, 0.15s total GPU, 0.18s total wall, 390x 
Pass: Batch: 0.377678ms GPU, 0.53s total GPU, 0.53s total wall, 1400x
Run:  [59/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.314713ms GPU, 1.327831ms CPU, 0.40s total GPU, 0.42s total wall, 302x 
Pass: Batch: 1.306317ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.018548ms GPU, 1.031291ms CPU, 0.46s total GPU, 0.50s total wall, 456x 
Pass: Batch: 1.033576ms GPU, 0.52s total GPU, 0.52s total wall, 503x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.939651ms GPU, 0.952632ms CPU, 0.34s total GPU, 0.37s total wall, 360x 
Pass: Batch: 0.940250ms GPU, 0.52s total GPU, 0.52s total wall, 554x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.854125ms GPU, 1.867061ms CPU, 0.56s total GPU, 0.58s total wall, 302x 
Pass: Batch: 1.857180ms GPU, 0.56s total GPU, 0.56s total wall, 302x
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.167217ms GPU, 1.180051ms CPU, 0.37s total GPU, 0.39s total wall, 314x 
Pass: Batch: 1.172575ms GPU, 0.52s total GPU, 0.52s total wall, 444x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.037604ms GPU, 1.050684ms CPU, 0.35s total GPU, 0.37s total wall, 336x 
Pass: Batch: 1.039066ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.188604ms GPU, 2.201474ms CPU, 0.72s total GPU, 0.74s total wall, 328x 
Pass: Batch: 2.193124ms GPU, 0.72s total GPU, 0.72s total wall, 328x
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.274485ms GPU, 0.287613ms CPU, 0.08s total GPU, 0.11s total wall, 300x 
Pass: Batch: 0.280789ms GPU, 0.53s total GPU, 0.53s total wall, 1878x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000987ms GPU, 0.012341ms CPU, 0.00s total GPU, 0.03s total wall, 342x 
Pass: Batch: 0.000030ms GPU, 1.39s total GPU, 1.39s total wall, 45936604x
Skip: N/A
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.414709ms GPU, 1.428222ms CPU, 0.61s total GPU, 0.64s total wall, 428x 
Pass: Batch: 1.430633ms GPU, 0.61s total GPU, 0.61s total wall, 428x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.080390ms GPU, 1.093277ms CPU, 0.35s total GPU, 0.37s total wall, 322x 
Pass: Batch: 1.080940ms GPU, 0.52s total GPU, 0.52s total wall, 482x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.782397ms GPU, 0.795465ms CPU, 0.31s total GPU, 0.34s total wall, 402x 
Pass: Batch: 0.784505ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.498663ms GPU, 0.511664ms CPU, 0.20s total GPU, 0.23s total wall, 398x 
Pass: Batch: 0.504667ms GPU, 0.52s total GPU, 0.52s total wall, 1037x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.367246ms GPU, 0.380342ms CPU, 0.13s total GPU, 0.16s total wall, 352x 
Pass: Batch: 0.372990ms GPU, 0.53s total GPU, 0.53s total wall, 1415x
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.266497ms GPU, 0.279641ms CPU, 0.05s total GPU, 0.06s total wall, 184x 
Pass: Batch: 0.269301ms GPU, 0.52s total GPU, 0.52s total wall, 1929x
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.500972ms GPU, 0.514116ms CPU, 0.30s total GPU, 0.34s total wall, 592x 
Pass: Batch: 0.507030ms GPU, 0.53s total GPU, 0.53s total wall, 1036x
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.367057ms GPU, 0.379925ms CPU, 0.13s total GPU, 0.16s total wall, 362x 
Pass: Batch: 0.372966ms GPU, 0.53s total GPU, 0.53s total wall, 1415x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.266576ms GPU, 0.279623ms CPU, 0.03s total GPU, 0.04s total wall, 116x 
Pass: Batch: 0.269466ms GPU, 0.52s total GPU, 0.52s total wall, 1920x
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.196548ms GPU, 0.209655ms CPU, 0.06s total GPU, 0.08s total wall, 306x 
Pass: Batch: 0.201804ms GPU, 0.53s total GPU, 0.53s total wall, 2635x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.371871ms GPU, 0.384805ms CPU, 0.14s total GPU, 0.17s total wall, 386x 
Pass: Batch: 0.378136ms GPU, 0.53s total GPU, 0.53s total wall, 1390x
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.272534ms GPU, 0.285496ms CPU, 0.01s total GPU, 0.01s total wall, 42x 
Pass: Batch: 0.276619ms GPU, 0.52s total GPU, 0.52s total wall, 1896x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.254560ms GPU, 0.267697ms CPU, 0.09s total GPU, 0.11s total wall, 344x 
Pass: Batch: 0.258716ms GPU, 0.52s total GPU, 0.52s total wall, 2020x
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.092187ms GPU, 0.105876ms CPU, 0.03s total GPU, 0.05s total wall, 300x 
Pass: Batch: 0.096684ms GPU, 0.54s total GPU, 0.54s total wall, 5598x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.205436ms GPU, 0.218581ms CPU, 0.08s total GPU, 0.11s total wall, 392x 
Pass: Batch: 0.200727ms GPU, 0.52s total GPU, 0.52s total wall, 2581x
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.196745ms GPU, 0.209804ms CPU, 0.01s total GPU, 0.02s total wall, 60x 
Pass: Batch: 0.198287ms GPU, 0.52s total GPU, 0.52s total wall, 2629x
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.092207ms GPU, 0.105516ms CPU, 0.01s total GPU, 0.02s total wall, 120x 
Pass: Batch: 0.096786ms GPU, 0.53s total GPU, 0.53s total wall, 5504x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.449856ms GPU, 2.462774ms CPU, 0.62s total GPU, 0.64s total wall, 252x 
Pass: Batch: 2.440200ms GPU, 0.61s total GPU, 0.61s total wall, 252x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.452073ms GPU, 2.465110ms CPU, 1.03s total GPU, 1.06s total wall, 420x 
Pass: Batch: 2.449459ms GPU, 1.03s total GPU, 1.03s total wall, 420x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.582207ms GPU, 1.595039ms CPU, 0.58s total GPU, 0.61s total wall, 368x 
Pass: Batch: 1.579729ms GPU, 0.58s total GPU, 0.58s total wall, 368x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.249513ms GPU, 1.262636ms CPU, 0.64s total GPU, 0.68s total wall, 510x 
Pass: Batch: 1.272804ms GPU, 0.65s total GPU, 0.65s total wall, 510x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.249127ms GPU, 1.262217ms CPU, 0.45s total GPU, 0.48s total wall, 360x 
Pass: Batch: 1.256994ms GPU, 0.52s total GPU, 0.52s total wall, 416x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.293517ms GPU, 1.307536ms CPU, 0.46s total GPU, 0.48s total wall, 352x 
Pass: Batch: 1.301097ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.325391ms GPU, 1.339246ms CPU, 0.46s total GPU, 0.49s total wall, 348x 
Pass: Batch: 1.332817ms GPU, 0.52s total GPU, 0.52s total wall, 392x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.243868ms GPU, 1.257753ms CPU, 0.46s total GPU, 0.49s total wall, 372x 
Pass: Batch: 1.253570ms GPU, 0.52s total GPU, 0.52s total wall, 416x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.246131ms GPU, 1.260226ms CPU, 0.38s total GPU, 0.40s total wall, 306x 
Pass: Batch: 1.251926ms GPU, 0.52s total GPU, 0.52s total wall, 416x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.270572ms GPU, 1.284541ms CPU, 0.42s total GPU, 0.44s total wall, 330x 
Pass: Batch: 1.277294ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.974296ms GPU, 0.988262ms CPU, 0.32s total GPU, 0.35s total wall, 330x 
Pass: Batch: 0.981556ms GPU, 0.52s total GPU, 0.52s total wall, 532x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.968960ms GPU, 0.982877ms CPU, 0.34s total GPU, 0.36s total wall, 346x 
Pass: Batch: 0.976414ms GPU, 0.52s total GPU, 0.52s total wall, 535x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.600148ms GPU, 1.614051ms CPU, 0.58s total GPU, 0.60s total wall, 360x 
Pass: Batch: 1.607034ms GPU, 0.58s total GPU, 0.58s total wall, 360x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.496062ms GPU, 2.509997ms CPU, 0.78s total GPU, 0.80s total wall, 312x 
Pass: Batch: 2.498918ms GPU, 0.78s total GPU, 0.78s total wall, 312x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.995635ms GPU, 2.009346ms CPU, 0.70s total GPU, 0.73s total wall, 350x 
Pass: Batch: 2.005475ms GPU, 0.70s total GPU, 0.70s total wall, 350x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.783689ms GPU, 3.797531ms CPU, 1.16s total GPU, 1.18s total wall, 306x 
Pass: Batch: 3.791852ms GPU, 1.16s total GPU, 1.16s total wall, 306x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.820003ms GPU, 0.833962ms CPU, 0.37s total GPU, 0.41s total wall, 454x 
Pass: Batch: 0.831334ms GPU, 0.52s total GPU, 0.52s total wall, 625x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.808433ms GPU, 0.822264ms CPU, 0.30s total GPU, 0.33s total wall, 372x 
Pass: Batch: 0.812547ms GPU, 0.52s total GPU, 0.52s total wall, 638x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.738011ms GPU, 0.752204ms CPU, 0.28s total GPU, 0.31s total wall, 378x 
Pass: Batch: 0.745187ms GPU, 0.52s total GPU, 0.52s total wall, 700x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.748971ms GPU, 0.762917ms CPU, 0.26s total GPU, 0.29s total wall, 350x 
Pass: Batch: 0.756284ms GPU, 0.52s total GPU, 0.52s total wall, 689x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.311737ms GPU, 1.325614ms CPU, 0.44s total GPU, 0.47s total wall, 336x 
Pass: Batch: 1.318102ms GPU, 0.52s total GPU, 0.52s total wall, 397x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.502906ms GPU, 1.516712ms CPU, 0.53s total GPU, 0.56s total wall, 352x 
Pass: Batch: 1.511907ms GPU, 0.53s total GPU, 0.53s total wall, 352x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.378163ms GPU, 1.392131ms CPU, 0.56s total GPU, 0.59s total wall, 406x 
Pass: Batch: 1.384057ms GPU, 0.56s total GPU, 0.56s total wall, 406x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.368839ms GPU, 1.382806ms CPU, 0.52s total GPU, 0.55s total wall, 380x 
Pass: Batch: 1.372718ms GPU, 0.52s total GPU, 0.52s total wall, 380x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.415723ms GPU, 1.429566ms CPU, 0.54s total GPU, 0.57s total wall, 384x 
Pass: Batch: 1.420701ms GPU, 0.55s total GPU, 0.55s total wall, 384x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.212535ms GPU, 2.226623ms CPU, 0.69s total GPU, 0.71s total wall, 312x 
Pass: Batch: 2.215102ms GPU, 0.69s total GPU, 0.69s total wall, 312x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.331616ms GPU, 1.345586ms CPU, 0.51s total GPU, 0.54s total wall, 384x 
Pass: Batch: 1.338052ms GPU, 0.52s total GPU, 0.52s total wall, 389x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.336503ms GPU, 1.350320ms CPU, 0.42s total GPU, 0.44s total wall, 312x 
Pass: Batch: 1.339861ms GPU, 0.52s total GPU, 0.52s total wall, 389x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.215629ms GPU, 2.229653ms CPU, 0.99s total GPU, 1.02s total wall, 448x 
Pass: Batch: 2.214233ms GPU, 0.99s total GPU, 0.99s total wall, 448x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.864453ms GPU, 2.878417ms CPU, 0.93s total GPU, 0.95s total wall, 324x 
Pass: Batch: 2.867725ms GPU, 0.93s total GPU, 0.93s total wall, 324x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.825358ms GPU, 2.839168ms CPU, 0.88s total GPU, 0.90s total wall, 310x 
Pass: Batch: 2.825705ms GPU, 0.88s total GPU, 0.88s total wall, 310x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.286376ms GPU, 3.300605ms CPU, 1.04s total GPU, 1.06s total wall, 316x 
Pass: Batch: 3.287092ms GPU, 1.04s total GPU, 1.04s total wall, 316x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.327749ms GPU, 2.341812ms CPU, 0.73s total GPU, 0.75s total wall, 312x 
Pass: Batch: 2.328848ms GPU, 0.73s total GPU, 0.73s total wall, 312x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.873424ms GPU, 2.887384ms CPU, 1.10s total GPU, 1.12s total wall, 382x 
Pass: Batch: 2.877381ms GPU, 1.10s total GPU, 1.10s total wall, 382x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.074618ms GPU, 4.088782ms CPU, 1.39s total GPU, 1.41s total wall, 340x 
Pass: Batch: 4.079706ms GPU, 1.39s total GPU, 1.39s total wall, 340x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.859677ms GPU, 0.873672ms CPU, 0.39s total GPU, 0.42s total wall, 454x 
Pass: Batch: 0.871744ms GPU, 0.52s total GPU, 0.52s total wall, 595x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.800721ms GPU, 0.814683ms CPU, 0.31s total GPU, 0.34s total wall, 392x 
Pass: Batch: 0.803576ms GPU, 0.52s total GPU, 0.52s total wall, 644x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.056670ms GPU, 2.070779ms CPU, 0.67s total GPU, 0.70s total wall, 328x 
Pass: Batch: 2.051153ms GPU, 0.67s total GPU, 0.67s total wall, 328x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.977369ms GPU, 1.991362ms CPU, 0.90s total GPU, 0.93s total wall, 454x 
Pass: Batch: 1.986822ms GPU, 0.90s total GPU, 0.90s total wall, 454x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.415940ms GPU, 1.429840ms CPU, 0.53s total GPU, 0.56s total wall, 374x 
Pass: Batch: 1.426103ms GPU, 0.53s total GPU, 0.53s total wall, 374x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.231607ms GPU, 7.245762ms CPU, 2.57s total GPU, 2.60s total wall, 356x 
Pass: Batch: 7.234103ms GPU, 2.58s total GPU, 2.58s total wall, 356x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.465197ms GPU, 3.479212ms CPU, 1.10s total GPU, 1.13s total wall, 318x 
Pass: Batch: 3.463052ms GPU, 1.10s total GPU, 1.10s total wall, 318x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.537633ms GPU, 3.551778ms CPU, 1.54s total GPU, 1.58s total wall, 436x 
Pass: Batch: 3.536027ms GPU, 1.54s total GPU, 1.54s total wall, 436x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.780699ms GPU, 3.794793ms CPU, 1.19s total GPU, 1.22s total wall, 314x 
Pass: Batch: 3.778547ms GPU, 1.19s total GPU, 1.19s total wall, 314x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.865108ms GPU, 5.879321ms CPU, 2.06s total GPU, 2.10s total wall, 352x 
Pass: Batch: 5.860556ms GPU, 2.06s total GPU, 2.06s total wall, 352x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.684222ms GPU, 1.698150ms CPU, 0.68s total GPU, 0.72s total wall, 406x 
Pass: Batch: 1.696950ms GPU, 0.69s total GPU, 0.69s total wall, 406x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.852317ms GPU, 1.866590ms CPU, 0.62s total GPU, 0.66s total wall, 336x 
Pass: Batch: 1.856494ms GPU, 0.62s total GPU, 0.62s total wall, 336x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.419358ms GPU, 3.433397ms CPU, 1.28s total GPU, 1.31s total wall, 374x 
Pass: Batch: 3.416086ms GPU, 1.28s total GPU, 1.28s total wall, 374x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.441638ms GPU, 4.455609ms CPU, 1.87s total GPU, 1.92s total wall, 422x 
Pass: Batch: 4.434864ms GPU, 1.87s total GPU, 1.87s total wall, 422x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.049685ms GPU, 4.063992ms CPU, 1.80s total GPU, 1.84s total wall, 444x 
Pass: Batch: 4.045990ms GPU, 1.80s total GPU, 1.80s total wall, 444x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.835770ms GPU, 9.849927ms CPU, 5.19s total GPU, 5.24s total wall, 528x 
Pass: Batch: 9.847151ms GPU, 5.20s total GPU, 5.20s total wall, 528x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.988621ms GPU, 7.002867ms CPU, 3.01s total GPU, 3.04s total wall, 430x 
Pass: Batch: 6.985404ms GPU, 3.00s total GPU, 3.00s total wall, 430x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.502176ms GPU, 8.516397ms CPU, 4.18s total GPU, 4.23s total wall, 492x 
Pass: Batch: 8.501693ms GPU, 4.18s total GPU, 4.18s total wall, 492x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.032438ms GPU, 10.046718ms CPU, 4.37s total GPU, 4.41s total wall, 436x 
Pass: Batch: 10.022935ms GPU, 4.37s total GPU, 4.37s total wall, 436x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.709525ms GPU, 2.723634ms CPU, 1.14s total GPU, 1.18s total wall, 422x 
Pass: Batch: 2.723277ms GPU, 1.15s total GPU, 1.15s total wall, 422x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.151040ms GPU, 3.165025ms CPU, 2.83s total GPU, 2.91s total wall, 898x 
Pass: Batch: 3.154222ms GPU, 2.83s total GPU, 2.83s total wall, 898x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.392879ms GPU, 10.406931ms CPU, 4.64s total GPU, 4.68s total wall, 446x 
Pass: Batch: 10.384077ms GPU, 4.63s total GPU, 4.63s total wall, 446x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.407602ms GPU, 4.421621ms CPU, 1.79s total GPU, 1.83s total wall, 406x 
Pass: Batch: 4.423156ms GPU, 1.80s total GPU, 1.80s total wall, 406x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.459755ms GPU, 6.473833ms CPU, 2.84s total GPU, 2.88s total wall, 440x 
Pass: Batch: 6.465646ms GPU, 2.84s total GPU, 2.84s total wall, 440x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.152306ms GPU, 10.166417ms CPU, 5.69s total GPU, 5.73s total wall, 560x 
Pass: Batch: 10.123641ms GPU, 5.67s total GPU, 5.67s total wall, 560x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.278903ms GPU, 4.292964ms CPU, 1.47s total GPU, 1.50s total wall, 344x 
Pass: Batch: 4.280853ms GPU, 1.47s total GPU, 1.47s total wall, 344x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.440648ms GPU, 4.454856ms CPU, 1.50s total GPU, 1.53s total wall, 338x 
Pass: Batch: 4.437771ms GPU, 1.50s total GPU, 1.50s total wall, 338x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.711408ms GPU, 4.725544ms CPU, 1.48s total GPU, 1.51s total wall, 314x 
Pass: Batch: 4.707980ms GPU, 1.48s total GPU, 1.48s total wall, 314x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.492994ms GPU, 8.507008ms CPU, 3.70s total GPU, 3.74s total wall, 436x 
Pass: Batch: 8.484456ms GPU, 3.70s total GPU, 3.70s total wall, 436x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.740384ms GPU, 1.754435ms CPU, 0.80s total GPU, 0.84s total wall, 458x 
Pass: Batch: 1.753180ms GPU, 0.80s total GPU, 0.80s total wall, 458x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.713731ms GPU, 2.727795ms CPU, 0.99s total GPU, 1.03s total wall, 366x 
Pass: Batch: 2.709196ms GPU, 0.99s total GPU, 0.99s total wall, 366x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.272606ms GPU, 7.286522ms CPU, 2.36s total GPU, 2.39s total wall, 324x 
Pass: Batch: 7.260331ms GPU, 2.35s total GPU, 2.35s total wall, 324x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.060519ms GPU, 7.073625ms CPU, 3.13s total GPU, 3.18s total wall, 444x 
Pass: Batch: 7.056516ms GPU, 3.13s total GPU, 3.13s total wall, 444x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.008381ms GPU, 7.021366ms CPU, 3.52s total GPU, 3.57s total wall, 502x 
Pass: Batch: 7.000054ms GPU, 3.51s total GPU, 3.51s total wall, 502x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.056088ms GPU, 14.070382ms CPU, 8.55s total GPU, 8.60s total wall, 608x 
Pass: Batch: 14.067287ms GPU, 8.55s total GPU, 8.55s total wall, 608x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.258419ms GPU, 8.272761ms CPU, 3.62s total GPU, 3.66s total wall, 438x 
Pass: Batch: 8.255345ms GPU, 3.62s total GPU, 3.62s total wall, 438x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 15.054714ms GPU, 15.068937ms CPU, 8.73s total GPU, 8.79s total wall, 580x 
Pass: Batch: 15.025975ms GPU, 8.72s total GPU, 8.72s total wall, 580x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.053397ms GPU, 12.067396ms CPU, 5.57s total GPU, 5.61s total wall, 462x 
Pass: Batch: 12.048039ms GPU, 5.57s total GPU, 5.57s total wall, 462x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.755384ms GPU, 2.769459ms CPU, 1.23s total GPU, 1.28s total wall, 448x 
Pass: Batch: 2.771735ms GPU, 1.24s total GPU, 1.24s total wall, 448x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.097743ms GPU, 3.112004ms CPU, 1.02s total GPU, 1.05s total wall, 328x 
Pass: Batch: 3.102314ms GPU, 1.02s total GPU, 1.02s total wall, 328x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.633483ms GPU, 10.647588ms CPU, 4.36s total GPU, 4.40s total wall, 410x 
Pass: Batch: 10.623557ms GPU, 4.36s total GPU, 4.36s total wall, 410x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.461042ms GPU, 8.475156ms CPU, 3.01s total GPU, 3.05s total wall, 356x 
Pass: Batch: 8.454958ms GPU, 3.01s total GPU, 3.01s total wall, 356x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.918061ms GPU, 9.932156ms CPU, 3.73s total GPU, 3.76s total wall, 376x 
Pass: Batch: 9.907818ms GPU, 3.73s total GPU, 3.73s total wall, 376x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 38.181457ms GPU, 38.195773ms CPU, 15.01s total GPU, 15.04s total wall, 393x 
Pass: Batch: 38.156548ms GPU, 15.00s total GPU, 15.00s total wall, 393x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.471987ms GPU, 3.486136ms CPU, 1.22s total GPU, 1.26s total wall, 352x 
Pass: Batch: 3.473536ms GPU, 1.22s total GPU, 1.22s total wall, 352x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.557742ms GPU, 3.571762ms CPU, 1.43s total GPU, 1.47s total wall, 402x 
Pass: Batch: 3.556607ms GPU, 1.43s total GPU, 1.43s total wall, 402x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.767178ms GPU, 3.781183ms CPU, 1.73s total GPU, 1.78s total wall, 460x 
Pass: Batch: 3.766822ms GPU, 1.73s total GPU, 1.73s total wall, 460x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.759448ms GPU, 5.773570ms CPU, 2.17s total GPU, 2.20s total wall, 376x 
Pass: Batch: 5.749638ms GPU, 2.16s total GPU, 2.16s total wall, 376x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.675666ms GPU, 1.689611ms CPU, 0.66s total GPU, 0.69s total wall, 392x 
Pass: Batch: 1.689642ms GPU, 0.66s total GPU, 0.66s total wall, 392x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.848184ms GPU, 1.862174ms CPU, 0.67s total GPU, 0.70s total wall, 360x 
Pass: Batch: 1.852295ms GPU, 0.67s total GPU, 0.67s total wall, 360x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.427909ms GPU, 3.441954ms CPU, 1.51s total GPU, 1.55s total wall, 440x 
Pass: Batch: 3.424086ms GPU, 1.51s total GPU, 1.51s total wall, 440x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.449104ms GPU, 4.463471ms CPU, 2.13s total GPU, 2.17s total wall, 478x 
Pass: Batch: 4.442573ms GPU, 2.12s total GPU, 2.12s total wall, 478x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.030627ms GPU, 4.044553ms CPU, 2.46s total GPU, 2.52s total wall, 610x 
Pass: Batch: 4.011978ms GPU, 2.45s total GPU, 2.45s total wall, 610x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.933695ms GPU, 9.947796ms CPU, 6.10s total GPU, 6.16s total wall, 614x 
Pass: Batch: 9.948397ms GPU, 6.11s total GPU, 6.11s total wall, 614x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.997237ms GPU, 7.011349ms CPU, 3.15s total GPU, 3.19s total wall, 450x 
Pass: Batch: 6.992741ms GPU, 3.15s total GPU, 3.15s total wall, 450x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.490746ms GPU, 8.504868ms CPU, 4.94s total GPU, 4.99s total wall, 582x 
Pass: Batch: 8.489685ms GPU, 4.94s total GPU, 4.94s total wall, 582x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.997049ms GPU, 10.011211ms CPU, 3.86s total GPU, 3.89s total wall, 386x 
Pass: Batch: 9.987109ms GPU, 3.86s total GPU, 3.86s total wall, 386x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.696119ms GPU, 2.710080ms CPU, 1.14s total GPU, 1.18s total wall, 422x 
Pass: Batch: 2.711237ms GPU, 1.14s total GPU, 1.14s total wall, 422x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.145552ms GPU, 3.159531ms CPU, 1.08s total GPU, 1.11s total wall, 344x 
Pass: Batch: 3.150047ms GPU, 1.08s total GPU, 1.08s total wall, 344x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.319997ms GPU, 10.334033ms CPU, 3.72s total GPU, 3.75s total wall, 360x 
Pass: Batch: 10.306768ms GPU, 3.71s total GPU, 3.71s total wall, 360x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.403083ms GPU, 4.417060ms CPU, 1.82s total GPU, 1.86s total wall, 414x 
Pass: Batch: 4.418006ms GPU, 1.83s total GPU, 1.83s total wall, 414x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.418560ms GPU, 6.432518ms CPU, 3.03s total GPU, 3.07s total wall, 472x 
Pass: Batch: 6.423415ms GPU, 3.03s total GPU, 3.03s total wall, 472x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.118326ms GPU, 10.132406ms CPU, 3.74s total GPU, 3.77s total wall, 370x 
Pass: Batch: 10.106634ms GPU, 3.74s total GPU, 3.74s total wall, 370x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.293523ms GPU, 4.306690ms CPU, 1.67s total GPU, 1.70s total wall, 388x 
Pass: Batch: 4.292711ms GPU, 1.67s total GPU, 1.67s total wall, 388x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.451708ms GPU, 4.464739ms CPU, 1.55s total GPU, 1.58s total wall, 348x 
Pass: Batch: 4.449183ms GPU, 1.55s total GPU, 1.55s total wall, 348x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.720216ms GPU, 4.733417ms CPU, 1.71s total GPU, 1.74s total wall, 362x 
Pass: Batch: 4.716964ms GPU, 1.71s total GPU, 1.71s total wall, 362x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.453174ms GPU, 8.467231ms CPU, 3.13s total GPU, 3.16s total wall, 370x 
Pass: Batch: 8.442479ms GPU, 3.12s total GPU, 3.12s total wall, 370x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.739837ms GPU, 1.754108ms CPU, 0.76s total GPU, 0.80s total wall, 434x 
Pass: Batch: 1.752951ms GPU, 0.76s total GPU, 0.76s total wall, 434x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.727753ms GPU, 2.741701ms CPU, 0.90s total GPU, 0.93s total wall, 330x 
Pass: Batch: 2.722853ms GPU, 0.90s total GPU, 0.90s total wall, 330x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.288024ms GPU, 7.301930ms CPU, 2.55s total GPU, 2.58s total wall, 350x 
Pass: Batch: 7.276749ms GPU, 2.55s total GPU, 2.55s total wall, 350x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.136106ms GPU, 7.150226ms CPU, 3.40s total GPU, 3.44s total wall, 476x 
Pass: Batch: 7.131999ms GPU, 3.39s total GPU, 3.39s total wall, 476x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.083414ms GPU, 7.097551ms CPU, 3.63s total GPU, 3.68s total wall, 512x 
Pass: Batch: 7.075134ms GPU, 3.62s total GPU, 3.62s total wall, 512x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.031225ms GPU, 14.045399ms CPU, 9.26s total GPU, 9.32s total wall, 660x 
Pass: Batch: 14.039834ms GPU, 9.27s total GPU, 9.27s total wall, 660x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.263084ms GPU, 8.277185ms CPU, 3.72s total GPU, 3.76s total wall, 450x 
Pass: Batch: 8.265166ms GPU, 3.72s total GPU, 3.72s total wall, 450x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 15.098172ms GPU, 15.112497ms CPU, 10.78s total GPU, 10.85s total wall, 714x 
Pass: Batch: 15.062698ms GPU, 10.75s total GPU, 10.75s total wall, 714x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.998610ms GPU, 12.012653ms CPU, 4.92s total GPU, 4.96s total wall, 410x 
Pass: Batch: 11.989746ms GPU, 4.92s total GPU, 4.92s total wall, 410x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.762087ms GPU, 2.775924ms CPU, 1.15s total GPU, 1.19s total wall, 416x 
Pass: Batch: 2.776623ms GPU, 1.16s total GPU, 1.16s total wall, 416x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.102785ms GPU, 3.116941ms CPU, 1.46s total GPU, 1.51s total wall, 472x 
Pass: Batch: 3.106697ms GPU, 1.47s total GPU, 1.47s total wall, 472x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.639763ms GPU, 10.653789ms CPU, 3.89s total GPU, 3.93s total wall, 366x 
Pass: Batch: 10.630161ms GPU, 3.89s total GPU, 3.89s total wall, 366x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.459452ms GPU, 8.473399ms CPU, 3.40s total GPU, 3.44s total wall, 402x 
Pass: Batch: 8.453869ms GPU, 3.40s total GPU, 3.40s total wall, 402x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.906730ms GPU, 9.920744ms CPU, 3.90s total GPU, 3.94s total wall, 394x 
Pass: Batch: 9.897633ms GPU, 3.90s total GPU, 3.90s total wall, 394x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 37.467212ms GPU, 37.481582ms CPU, 14.99s total GPU, 15.02s total wall, 400x 
Pass: Batch: 37.452389ms GPU, 14.98s total GPU, 14.98s total wall, 400x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.735822ms GPU, 4.749731ms CPU, 1.58s total GPU, 1.61s total wall, 334x 
Pass: Batch: 4.732465ms GPU, 1.58s total GPU, 1.58s total wall, 334x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.062161ms GPU, 5.076351ms CPU, 3.39s total GPU, 3.44s total wall, 670x 
Pass: Batch: 5.059384ms GPU, 3.39s total GPU, 3.39s total wall, 670x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.062156ms GPU, 5.076131ms CPU, 1.74s total GPU, 1.77s total wall, 344x 
Pass: Batch: 5.059655ms GPU, 1.74s total GPU, 1.74s total wall, 344x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.298601ms GPU, 8.313173ms CPU, 3.27s total GPU, 3.30s total wall, 394x 
Pass: Batch: 8.296089ms GPU, 3.27s total GPU, 3.27s total wall, 394x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.584915ms GPU, 2.598738ms CPU, 0.83s total GPU, 0.85s total wall, 320x 
Pass: Batch: 2.582080ms GPU, 0.83s total GPU, 0.83s total wall, 320x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.746662ms GPU, 2.760651ms CPU, 1.03s total GPU, 1.06s total wall, 374x 
Pass: Batch: 2.743783ms GPU, 1.03s total GPU, 1.03s total wall, 374x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.191000ms GPU, 3.204771ms CPU, 0.98s total GPU, 1.01s total wall, 308x 
Pass: Batch: 3.187978ms GPU, 0.98s total GPU, 0.98s total wall, 308x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.145444ms GPU, 3.158562ms CPU, 1.50s total GPU, 1.53s total wall, 476x 
Pass: Batch: 3.143293ms GPU, 1.50s total GPU, 1.50s total wall, 476x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.145696ms GPU, 3.158516ms CPU, 1.11s total GPU, 1.13s total wall, 352x 
Pass: Batch: 3.143427ms GPU, 1.11s total GPU, 1.11s total wall, 352x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.324277ms GPU, 4.337437ms CPU, 1.47s total GPU, 1.50s total wall, 340x 
Pass: Batch: 4.322039ms GPU, 1.47s total GPU, 1.47s total wall, 340x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.020837ms GPU, 4.033931ms CPU, 2.34s total GPU, 2.38s total wall, 582x 
Pass: Batch: 4.018229ms GPU, 2.34s total GPU, 2.34s total wall, 582x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.848462ms GPU, 5.861659ms CPU, 1.89s total GPU, 1.92s total wall, 324x 
Pass: Batch: 5.846601ms GPU, 1.89s total GPU, 1.89s total wall, 324x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.434379ms GPU, 13.447394ms CPU, 4.84s total GPU, 4.86s total wall, 360x 
Pass: Batch: 13.432169ms GPU, 4.84s total GPU, 4.84s total wall, 360x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.162688ms GPU, 2.176386ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 2.159776ms GPU, 0.52s total GPU, 0.52s total wall, 243x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.389826ms GPU, 2.402784ms CPU, 0.91s total GPU, 0.94s total wall, 380x 
Pass: Batch: 2.387615ms GPU, 0.91s total GPU, 0.91s total wall, 380x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.597871ms GPU, 1.611038ms CPU, 0.58s total GPU, 0.61s total wall, 366x 
Pass: Batch: 1.595400ms GPU, 0.58s total GPU, 0.58s total wall, 366x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.345355ms GPU, 3.358148ms CPU, 1.04s total GPU, 1.06s total wall, 310x 
Pass: Batch: 3.342914ms GPU, 1.04s total GPU, 1.04s total wall, 310x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.023601ms GPU, 6.036635ms CPU, 1.83s total GPU, 1.85s total wall, 304x 
Pass: Batch: 6.020884ms GPU, 1.83s total GPU, 1.83s total wall, 304x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.948263ms GPU, 9.961226ms CPU, 3.46s total GPU, 3.49s total wall, 348x 
Pass: Batch: 9.946315ms GPU, 3.46s total GPU, 3.46s total wall, 348x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 4.916463ms GPU, 4.929697ms CPU, 1.62s total GPU, 1.64s total wall, 330x 
Pass: Batch: 4.914384ms GPU, 1.62s total GPU, 1.62s total wall, 330x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.236400ms GPU, 5.249353ms CPU, 1.58s total GPU, 1.60s total wall, 302x 
Pass: Batch: 5.234275ms GPU, 1.58s total GPU, 1.58s total wall, 302x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.236634ms GPU, 5.249674ms CPU, 1.89s total GPU, 1.91s total wall, 360x 
Pass: Batch: 5.234273ms GPU, 1.88s total GPU, 1.88s total wall, 360x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 8.493524ms GPU, 8.506376ms CPU, 2.60s total GPU, 2.62s total wall, 306x 
Pass: Batch: 8.490958ms GPU, 2.60s total GPU, 2.60s total wall, 306x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 2.753311ms GPU, 2.766618ms CPU, 0.95s total GPU, 0.98s total wall, 346x 
Pass: Batch: 2.750982ms GPU, 0.95s total GPU, 0.95s total wall, 346x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 2.914818ms GPU, 2.928024ms CPU, 1.22s total GPU, 1.25s total wall, 418x 
Pass: Batch: 2.912937ms GPU, 1.22s total GPU, 1.22s total wall, 418x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.687582ms GPU, 3.700685ms CPU, 1.28s total GPU, 1.30s total wall, 346x 
Pass: Batch: 3.685335ms GPU, 1.28s total GPU, 1.28s total wall, 346x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.352159ms GPU, 3.365072ms CPU, 1.42s total GPU, 1.45s total wall, 424x 
Pass: Batch: 3.350030ms GPU, 1.42s total GPU, 1.42s total wall, 424x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.351543ms GPU, 3.364581ms CPU, 1.31s total GPU, 1.34s total wall, 392x 
Pass: Batch: 3.349287ms GPU, 1.31s total GPU, 1.31s total wall, 392x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.626889ms GPU, 5.639754ms CPU, 1.89s total GPU, 1.91s total wall, 336x 
Pass: Batch: 5.625158ms GPU, 1.89s total GPU, 1.89s total wall, 336x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 4.793377ms GPU, 4.806441ms CPU, 2.05s total GPU, 2.08s total wall, 428x 
Pass: Batch: 4.790679ms GPU, 2.05s total GPU, 2.05s total wall, 428x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.027250ms GPU, 6.040167ms CPU, 2.19s total GPU, 2.22s total wall, 364x 
Pass: Batch: 6.024822ms GPU, 2.19s total GPU, 2.19s total wall, 364x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 13.610344ms GPU, 13.623606ms CPU, 4.33s total GPU, 4.35s total wall, 318x 
Pass: Batch: 13.608187ms GPU, 4.33s total GPU, 4.33s total wall, 318x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.338970ms GPU, 2.351924ms CPU, 0.71s total GPU, 0.73s total wall, 302x 
Pass: Batch: 2.336517ms GPU, 0.71s total GPU, 0.71s total wall, 302x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.561902ms GPU, 2.574832ms CPU, 1.19s total GPU, 1.23s total wall, 466x 
Pass: Batch: 2.559560ms GPU, 1.19s total GPU, 1.19s total wall, 466x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.458443ms GPU, 6.471364ms CPU, 1.98s total GPU, 2.00s total wall, 306x 
Pass: Batch: 6.455801ms GPU, 1.98s total GPU, 1.98s total wall, 306x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 3.516792ms GPU, 3.529829ms CPU, 1.27s total GPU, 1.30s total wall, 362x 
Pass: Batch: 3.514473ms GPU, 1.27s total GPU, 1.27s total wall, 362x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.207646ms GPU, 6.220596ms CPU, 1.97s total GPU, 2.00s total wall, 318x 
Pass: Batch: 6.205511ms GPU, 1.97s total GPU, 1.97s total wall, 318x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 10.124026ms GPU, 10.137231ms CPU, 4.03s total GPU, 4.06s total wall, 398x 
Pass: Batch: 10.120503ms GPU, 4.03s total GPU, 4.03s total wall, 398x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 1069547520 |    476x |   1.286 ms | 1.27% |   1.273 ms | 1.28% | 840.116G |    476x |   1.290 ms | rel 4.54e-15 |
|  CCCL_fp64emu_unp_mid | 1069547520 |    372x | 925.333 us | 0.19% | 911.655 us | 0.14% |   1.173T |    568x | 919.058 us | rel 4.54e-15 |
|     CCCL_fp64emu_high | 1069547520 |    338x |   1.993 ms | 0.11% |   1.980 ms | 0.10% | 540.257G |    338x |   1.985 ms |        0 ULP |
|      CCCL_fp64emu_mid | 1069547520 |    352x |   1.137 ms | 0.14% |   1.124 ms | 0.11% | 951.892G |    461x |   1.127 ms | rel 4.11e-15 |
|             BFP64_58b | 1069547520 |     10x |  54.668 us | 1.99% |  40.960 us | 0.00% |  26.112T |  37209x |  39.436 us |       finite |
|  uFP64_Exact_DualPipe |  802160640 |    408x | 460.171 us | 1.02% | 446.197 us | 0.17% |   1.798T |   1157x | 451.949 us |       finite |
|          Mesa_float64 | 1069547520 |    364x |   2.194 ms | 0.28% |   2.182 ms | 0.28% | 490.278G |    364x |   2.180 ms |        0 ULP |
|             SoftFloat | 1069547520 |    440x |   2.120 ms | 0.60% |   2.106 ms | 0.60% | 507.850G |    440x |   2.117 ms |        0 ULP |
|    uFP64_Exact_Native | 1069547520 |    458x | 882.296 us | 0.20% | 869.204 us | 0.19% |   1.230T |    594x | 875.880 us |        0 ULP |
|           uFP64_Exact | 1069547520 |    300x | 885.728 us | 0.13% | 872.512 us | 0.10% |   1.226T |    595x | 878.019 us |        0 ULP |
|        uFP64_DualPipe | 1069547520 |    146x | 391.853 us | 0.20% | 378.963 us | 0.12% |   2.822T |   1371x | 385.455 us |       finite |
|             uFP64_61b | 1069547520 |    418x | 497.989 us | 0.26% | 484.798 us | 0.20% |   2.206T |   1068x | 490.306 us | rel 4.54e-15 |
|              TF72_72b | 1069547520 |    342x | 977.071 us | 1.03% | 963.866 us | 0.75% |   1.110T |    542x | 969.809 us | rel 4.54e-15 |
|      CCCL_fp32mp2_mid | 1069547520 |    406x | 252.889 us | 2.83% | 239.823 us | 2.94% |   4.460T |   2201x | 235.839 us | rel 8.22e-15 |
|              DF64_48b | 1069547520 |    306x | 441.670 us | 0.35% | 428.700 us | 0.34% |   2.495T |   1213x | 434.620 us | rel 2.57e-14 |
|           Native_FP64 | 1069547520 |    284x |   1.330 ms | 2.07% |   1.317 ms | 2.08% | 812.255G |    401x |   1.306 ms |        0 ULP |

## bench_mul

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 1069547520 |    530x | 883.850 us | 1.13% | 870.906 us | 1.14% |   1.228T |    587x | 885.814 us | rel 1.33e-15 |
|  CCCL_fp64emu_unp_mid | 1069547520 |    496x | 468.615 us | 0.32% | 455.597 us | 0.29% |   2.348T |   1142x | 456.327 us | rel 1.78e-15 |
|     CCCL_fp64emu_high | 1069547520 |    310x |   1.895 ms | 0.11% |   1.881 ms | 0.10% | 568.458G |    310x |   1.887 ms |        0 ULP |
|      CCCL_fp64emu_mid | 1069547520 |    388x | 782.488 us | 0.22% | 769.275 us | 0.20% |   1.390T |    676x | 770.555 us | rel 3.09e-14 |
|        BFP64_DualPipe | 1604321280 |     22x | 396.076 us | 0.22% | 383.069 us | 0.11% |   4.188T |   1363x | 376.408 us |       finite |
|             BFP64_58b | 1069547520 |    188x | 328.937 us | 0.43% | 315.719 us | 0.25% |   3.388T |   1643x | 316.882 us |       finite |
|  uFP64_Exact_DualPipe |  802160640 |    392x | 405.469 us | 0.31% | 392.505 us | 0.25% |   2.044T |   1326x | 398.537 us |       finite |
|          Mesa_float64 | 1069547520 |    326x |   2.024 ms | 0.25% |   2.011 ms | 0.24% | 531.884G |    326x |   2.011 ms |        0 ULP |
|             SoftFloat | 1069547520 |    354x |   1.945 ms | 0.15% |   1.932 ms | 0.15% | 553.518G |    354x |   1.940 ms |        0 ULP |
|    uFP64_Exact_Native | 1069547520 |    398x | 794.227 us | 0.17% | 781.217 us | 0.14% |   1.369T |    661x | 786.711 us |        0 ULP |
|           uFP64_Exact | 1069547520 |    498x | 796.811 us | 0.15% | 783.904 us | 0.13% |   1.364T |    661x | 789.530 us |        0 ULP |
|        uFP64_DualPipe | 1069547520 |    534x | 362.594 us | 0.46% | 349.115 us | 0.37% |   3.064T |   1494x | 346.198 us |       finite |
|             uFP64_61b | 1069547520 |    406x | 372.019 us | 0.32% | 359.014 us | 0.27% |   2.979T |   1394x | 361.512 us | rel 2.22e-15 |
|         TF64_DualPipe |  701890560 |    306x | 290.447 us | 0.44% | 277.311 us | 0.37% |   2.531T |   1867x | 284.765 us |       finite |
|         TF64_Anchored | 1069547520 |    398x | 543.739 us | 0.76% | 530.838 us | 0.75% |   2.015T |    980x | 538.091 us | rel 1.33e-15 |
|              TF72_72b | 1069547520 |    344x |   1.110 ms | 0.61% |   1.097 ms | 0.60% | 975.184G |    476x |   1.099 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid | 1069547520 |    412x | 192.185 us | 2.58% | 179.090 us | 2.77% |   5.972T |   2942x | 177.379 us | rel 1.18e-13 |
|              DF64_48b | 1069547520 |    450x | 173.800 us | 0.76% | 160.728 us | 0.64% |   6.654T |   3226x | 160.959 us | rel 1.16e-13 |
|           Native_FP64 | 1069547520 |    252x |   1.323 ms | 0.42% |   1.311 ms | 0.42% | 816.061G |    401x |   1.306 ms |        0 ULP |

## bench_fma

### [0] NVIDIA GeForce RTX 5090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high_fma | 1069547520 |    390x |   3.164 ms | 1.30% |   3.151 ms | 1.31% | 339.404G |    390x |   3.180 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma | 1069547520 |    314x |   3.191 ms | 0.08% |   3.178 ms | 0.08% | 336.519G |    314x |   3.185 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_mad | 1069547520 |    328x |   1.355 ms | 0.10% |   1.342 ms | 0.10% | 796.900G |    385x |   1.347 ms | rel 8.68e-16 |
|     CCCL_fp64emu_high_fma | 1069547520 |    408x |   4.232 ms | 0.06% |   4.219 ms | 0.06% | 253.495G |    408x |   4.224 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad | 1069547520 |    340x |   2.432 ms | 0.07% |   2.419 ms | 0.07% | 442.157G |    340x |   2.425 ms | rel 6.51e-16 |
|     TriPipe_TC_BFP_Native | 2673868800 |     64x | 429.078 us | 0.25% | 415.936 us | 0.14% |   6.429T |   1255x | 408.455 us |       finite |
|           Ozaki2_DualPipe | 2197585920 |     10x |  89.209 us | 1.13% |  75.776 us | 0.00% |  29.001T |  20364x |  72.694 us |       finite |
|             Ozaki2_CRT_S8 | 4278190080 |     10x | 158.914 us | 0.64% | 145.408 us | 0.00% |  29.422T |   3591x | 142.404 us |       finite |
|            TC_FP64_MMA_S8 | 1069547520 |     10x | 158.621 us | 0.66% | 145.408 us | 0.00% |   7.355T |   3584x | 140.553 us |       finite |
|            BFP64_DualPipe | 2406481920 |     10x | 486.751 us | 0.22% | 473.088 us | 0.00% |   5.087T |   1105x | 481.256 us |       finite |
|        BFP64_SplitAcc_58b | 1069547520 |     10x | 254.804 us | 0.31% | 241.664 us | 0.00% |   4.426T |   2154x | 236.639 us |       finite |
|      uFP64_Exact_DualPipe | 1069547520 |    314x | 740.441 us | 0.15% | 727.177 us | 0.09% |   1.471T |    712x | 733.600 us |       finite |
|                 SoftFloat | 1069547520 |    322x |   3.498 ms | 0.16% |   3.485 ms | 0.16% | 306.876G |    322x |   3.486 ms |        0 ULP |
|        uFP64_Exact_Native | 1069547520 |    370x |   1.274 ms | 0.28% |   1.261 ms | 0.28% | 848.210G |    412x |   1.269 ms |        0 ULP |
|               uFP64_Exact | 1069547520 |    488x |   1.261 ms | 0.10% |   1.248 ms | 0.09% | 856.861G |    488x |   1.254 ms |        0 ULP |
|            uFP64_DualPipe | 1336934400 |    430x | 745.285 us | 0.15% | 732.165 us | 0.14% |   1.826T |    710x | 738.636 us |       finite |
|                 uFP64_61b | 1069547520 |    358x | 871.134 us | 0.13% | 858.141 us | 0.10% |   1.246T |    605x | 864.283 us | rel 1.08e-15 |
|          TF72_Kouya26_72b | 1069547520 |    342x |   1.615 ms | 0.31% |   1.601 ms | 0.30% | 667.915G |    342x |   1.622 ms | rel 8.68e-16 |
|          CCCL_fp32mp2_low | 1069547520 |    420x | 305.080 us | 3.60% | 292.171 us | 3.70% |   3.661T |   1808x | 294.891 us | rel 4.06e-13 |
|          CCCL_fp32mp2_mid | 1069547520 |    438x | 340.165 us | 2.37% | 326.993 us | 2.43% |   3.271T |   1590x | 329.099 us | rel 6.01e-14 |
|             DF64_Lazy_48b | 1069547520 |    350x | 225.670 us | 0.57% | 212.695 us | 0.52% |   5.029T |   2434x | 216.862 us | rel 1.15e-04 |
|              DF64_Opt_48b | 1069547520 |    444x | 360.078 us | 2.19% | 346.933 us | 2.23% |   3.083T |   1504x | 349.260 us | rel 8.89e-14 |
|          DF64_Kouya26_48b | 1069547520 |    390x | 386.370 us | 1.25% | 373.419 us | 1.30% |   2.864T |   1400x | 377.678 us | rel 6.59e-14 |
|               Native_FP64 | 1069547520 |    302x |   1.328 ms | 1.79% |   1.315 ms | 1.80% | 813.522G |    401x |   1.306 ms |        0 ULP |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 5090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|--------|------------|-------|----------|---------|------------|--------------|
|   div | CCCL_fp64emu_unp_mid | 267386880 |    456x |   1.031 ms |  1.05% |   1.019 ms | 1.06% | 262.518G |    503x |   1.034 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 267386880 |    360x | 952.632 us |  0.18% | 939.651 us | 0.16% | 284.560G |    554x | 940.250 us |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 267386880 |    302x |   1.867 ms |  0.11% |   1.854 ms | 0.10% | 144.212G |    302x |   1.857 ms | rel 1.76e-16 |
|   div |    CCCL_fp64emu_high | 267386880 |    314x |   1.180 ms |  0.21% |   1.167 ms | 0.20% | 229.081G |    444x |   1.173 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 267386880 |    336x |   1.051 ms |  0.19% |   1.038 ms | 0.17% | 257.696G |    502x |   1.039 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 267386880 |    328x |   2.201 ms |  0.16% |   2.189 ms | 0.16% | 122.172G |    328x |   2.193 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 158760960 |    300x | 287.613 us |  0.23% | 274.485 us | 0.12% | 578.395G |   1878x | 280.789 us |       finite |
|  sqrt |         Mesa_float64 | 267386880 |    428x |   1.428 ms |  1.18% |   1.415 ms | 1.05% | 189.005G |    428x |   1.431 ms |        0 ULP |
|   div |            SoftFloat | 267386880 |    322x |   1.093 ms |  0.25% |   1.080 ms | 0.24% | 247.491G |    482x |   1.081 ms |        0 ULP |
|  sqrt |            SoftFloat | 267386880 |    402x | 795.465 us |  0.26% | 782.397 us | 0.24% | 341.753G |    661x | 784.505 us |        0 ULP |
|   div |   uFP64_Exact_Native | 267386880 |    398x | 511.664 us |  0.27% | 498.663 us | 0.21% | 536.208G |   1037x | 504.667 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 267386880 |    352x | 380.342 us |  0.35% | 367.246 us | 0.28% | 728.087G |   1415x | 372.990 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 267386880 |    184x | 279.641 us |  1.28% | 266.497 us | 0.30% |   1.003T |   1929x | 269.301 us |        0 ULP |
|   div |          uFP64_Exact | 267386880 |    592x | 514.116 us |  0.24% | 500.972 us | 0.20% | 533.736G |   1036x | 507.030 us |        0 ULP |
|  sqrt |          uFP64_Exact | 267386880 |    362x | 379.925 us |  0.33% | 367.057 us | 0.27% | 728.461G |   1415x | 372.966 us |        0 ULP |
| rsqrt |          uFP64_Exact | 267386880 |    116x | 279.623 us |  0.38% | 266.576 us | 0.30% |   1.003T |   1920x | 269.466 us |        0 ULP |
|   div |       uFP64_DualPipe | 150405120 |    306x | 209.655 us |  0.38% | 196.548 us | 0.23% | 765.234G |   2635x | 201.804 us |       finite |
|   div |      uFP64_Cubic_60b | 267386880 |    386x | 384.805 us |  0.38% | 371.871 us | 0.35% | 719.031G |   1390x | 378.136 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 267386880 |     42x | 285.496 us |  0.46% | 272.534 us | 0.26% | 981.114G |   1896x | 276.619 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 267386880 |    344x | 267.697 us |  0.48% | 254.560 us | 0.38% |   1.050T |   2020x | 258.716 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 267386880 |    300x | 105.876 us | 11.79% |  92.187 us | 0.18% |   2.900T |   5598x |  96.684 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 267386880 |    392x | 218.581 us |  3.68% | 205.436 us | 3.83% |   1.302T |   2581x | 200.727 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 267386880 |     60x | 209.804 us |  0.45% | 196.745 us | 0.26% |   1.359T |   2629x | 198.287 us | rel 3.70e-15 |
|   div |         DF64_Opt_48b | 267386880 |    120x | 105.516 us |  0.87% |  92.207 us | 0.29% |   2.900T |   5504x |  96.786 us | rel 1.19e-13 |
|   div |          Native_FP64 | 267386880 |    252x |   2.463 ms |  1.38% |   2.450 ms | 1.38% | 109.144G |    252x |   2.440 ms |        0 ULP |
|  sqrt |          Native_FP64 | 267386880 |    420x |   2.465 ms |  0.04% |   2.452 ms | 0.03% | 109.045G |    420x |   2.449 ms |        0 ULP |
| rsqrt |          Native_FP64 | 267386880 |    368x |   1.595 ms |  0.08% |   1.582 ms | 0.06% | 168.996G |    368x |   1.580 ms |        0 ULP |

## bench_math

### [0] NVIDIA GeForce RTX 5090

|  Op   | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |     SlowPath     |
|-------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|------------------|
|   log | Narrow |         uFP64_Fast | 133693440 |    510x |   1.263 ms | 1.55% |   1.250 ms | 1.57% | 106.996G |    510x |   1.273 ms | rel 5.82e-16 |                - |
|  log2 | Narrow |         uFP64_Fast | 133693440 |    360x |   1.262 ms | 0.31% |   1.249 ms | 0.30% | 107.030G |    416x |   1.257 ms | rel 4.39e-16 |                - |
| log10 | Narrow |         uFP64_Fast | 133693440 |    352x |   1.308 ms | 0.35% |   1.294 ms | 0.34% | 103.357G |    403x |   1.301 ms | rel 5.03e-16 |                - |
| log1p | Narrow |         uFP64_Fast | 133693440 |    348x |   1.339 ms | 0.33% |   1.325 ms | 0.31% | 100.871G |    392x |   1.333 ms | rel 4.24e-16 |                - |
|   exp | Narrow |         uFP64_Fast | 133693440 |    372x |   1.258 ms | 0.49% |   1.244 ms | 0.48% | 107.482G |    416x |   1.254 ms | rel 4.06e-16 |                - |
|  exp2 | Narrow |         uFP64_Fast | 133693440 |    306x |   1.260 ms | 0.24% |   1.246 ms | 0.21% | 107.287G |    416x |   1.252 ms | rel 4.76e-16 |                - |
| expm1 | Narrow |         uFP64_Fast | 133693440 |    330x |   1.285 ms | 0.23% |   1.271 ms | 0.21% | 105.223G |    408x |   1.277 ms | rel 3.54e-16 |                - |
|   sin | Narrow |         uFP64_Fast | 133693440 |    330x | 988.262 us | 0.28% | 974.296 us | 0.24% | 137.221G |    532x | 981.556 us | rel 4.55e-16 |                - |
|   cos | Narrow |         uFP64_Fast | 133693440 |    346x | 982.877 us | 0.28% | 968.960 us | 0.25% | 137.976G |    535x | 976.414 us | rel 3.85e-16 |                - |
|   tan | Narrow |         uFP64_Fast | 133693440 |    360x |   1.614 ms | 0.20% |   1.600 ms | 0.18% |  83.551G |    360x |   1.607 ms | rel 6.03e-16 |                - |
|  atan | Narrow |         uFP64_Fast | 133693440 |    312x |   2.510 ms | 0.14% |   2.496 ms | 0.13% |  53.562G |    312x |   2.499 ms | rel 4.92e-16 |                - |
| atan2 | Narrow |         uFP64_Fast | 133693440 |    350x |   2.009 ms | 0.31% |   1.996 ms | 0.31% |  66.993G |    350x |   2.005 ms | rel 4.69e-16 |                - |
|   pow | Narrow |         uFP64_Fast | 133693440 |    306x |   3.798 ms | 0.33% |   3.784 ms | 0.33% |  35.334G |    306x |   3.792 ms | rel 3.01e-16 |                - |
|  cbrt | Narrow |         uFP64_Fast | 133693440 |    454x | 833.962 us | 0.61% | 820.003 us | 0.62% | 163.040G |    625x | 831.334 us | rel 4.31e-16 |                - |
| hypot | Narrow |         uFP64_Fast | 133693440 |    372x | 822.264 us | 0.21% | 808.433 us | 0.15% | 165.374G |    638x | 812.547 us | rel 5.15e-16 |                - |
|  sinh | Narrow |         uFP64_Fast | 133693440 |    378x | 752.204 us | 0.29% | 738.011 us | 0.23% | 181.154G |    700x | 745.187 us | rel 4.40e-16 |                - |
|  cosh | Narrow |         uFP64_Fast | 133693440 |    350x | 762.917 us | 0.27% | 748.971 us | 0.22% | 178.503G |    689x | 756.284 us | rel 3.94e-16 |                - |
|  tanh | Narrow |         uFP64_Fast | 133693440 |    336x |   1.326 ms | 0.19% |   1.312 ms | 0.17% | 101.921G |    397x |   1.318 ms | rel 3.70e-16 |                - |
|  erfc | Narrow |         uFP64_Fast | 133693440 |    352x |   1.517 ms | 0.44% |   1.503 ms | 0.43% |  88.957G |    352x |   1.512 ms | rel 3.55e-16 |                - |
|   log |   Wide |         uFP64_Fast | 133693440 |    406x |   1.392 ms | 0.70% |   1.378 ms | 0.70% |  97.008G |    406x |   1.384 ms | rel 2.13e-14 |                - |
|  log2 |   Wide |         uFP64_Fast | 133693440 |    380x |   1.383 ms | 0.49% |   1.369 ms | 0.49% |  97.669G |    380x |   1.373 ms | rel 2.36e-14 |                - |
| log10 |   Wide |         uFP64_Fast | 133693440 |    384x |   1.430 ms | 0.64% |   1.416 ms | 0.64% |  94.435G |    384x |   1.421 ms | rel 2.22e-14 |                - |
| log1p |   Wide |         uFP64_Fast | 133693440 |    312x |   2.227 ms | 0.22% |   2.213 ms | 0.22% |  60.425G |    312x |   2.215 ms | rel 4.58e-15 |                - |
|   exp |   Wide |         uFP64_Fast | 133693440 |    384x |   1.346 ms | 0.45% |   1.332 ms | 0.44% | 100.399G |    389x |   1.338 ms | rel 1.69e-13 |                - |
|  exp2 |   Wide |         uFP64_Fast | 133693440 |    312x |   1.350 ms | 0.24% |   1.337 ms | 0.21% | 100.032G |    389x |   1.340 ms | rel 1.16e-13 |                - |
| expm1 |   Wide |         uFP64_Fast | 133693440 |    448x |   2.230 ms | 0.46% |   2.216 ms | 0.46% |  60.341G |    448x |   2.214 ms | rel 1.69e-13 |                - |
|   sin |   Wide |         uFP64_Fast | 133693440 |    324x |   2.878 ms | 0.28% |   2.864 ms | 0.29% |  46.673G |    324x |   2.868 ms | rel 1.15e-08 |                - |
|   cos |   Wide |         uFP64_Fast | 133693440 |    310x |   2.839 ms | 0.12% |   2.825 ms | 0.12% |  47.319G |    310x |   2.826 ms | rel 2.22e-09 |                - |
|   tan |   Wide |         uFP64_Fast | 133693440 |    316x |   3.301 ms | 0.14% |   3.286 ms | 0.14% |  40.681G |    316x |   3.287 ms | rel 6.86e-07 |                - |
|  atan |   Wide |         uFP64_Fast | 133693440 |    312x |   2.342 ms | 0.18% |   2.328 ms | 0.18% |  57.435G |    312x |   2.329 ms | rel 1.08e-15 |                - |
| atan2 |   Wide |         uFP64_Fast | 133693440 |    382x |   2.887 ms | 0.35% |   2.873 ms | 0.35% |  46.528G |    382x |   2.877 ms | rel 1.44e-15 |                - |
|   pow |   Wide |         uFP64_Fast | 133693440 |    340x |   4.089 ms | 0.21% |   4.075 ms | 0.21% |  32.811G |    340x |   4.080 ms | rel 5.84e-16 |                - |
|  cbrt |   Wide |         uFP64_Fast | 133693440 |    454x | 873.672 us | 0.87% | 859.677 us | 0.86% | 155.516G |    595x | 871.744 us | rel 2.90e-15 |                - |
| hypot |   Wide |         uFP64_Fast | 133693440 |    392x | 814.683 us | 0.25% | 800.721 us | 0.20% | 166.966G |    644x | 803.576 us | rel 4.49e-16 |                - |
|  sinh |   Wide |         uFP64_Fast | 133693440 |    328x |   2.071 ms | 0.78% |   2.057 ms | 0.78% |  65.005G |    328x |   2.051 ms | rel 1.73e-12 |                - |
|  cosh |   Wide |         uFP64_Fast | 133693440 |    454x |   1.991 ms | 0.79% |   1.977 ms | 0.80% |  67.612G |    454x |   1.987 ms | rel 1.08e-13 |                - |
|  tanh |   Wide |         uFP64_Fast | 133693440 |    374x |   1.430 ms | 0.80% |   1.416 ms | 0.81% |  94.420G |    374x |   1.426 ms | rel 1.29e-15 |                - |
|  erfc |   Wide |         uFP64_Fast | 133693440 |    356x |   7.246 ms | 0.16% |   7.232 ms | 0.16% |  18.487G |    356x |   7.234 ms | rel 3.59e-16 |                - |
|   log | Narrow | uFP64_Exact_Native | 133693440 |    318x |   3.479 ms | 0.15% |   3.465 ms | 0.15% |  38.582G |    318x |   3.463 ms | rel 1.54e-16 |   0.0008% (1075) |
|  log2 | Narrow | uFP64_Exact_Native | 133693440 |    436x |   3.552 ms | 0.18% |   3.538 ms | 0.18% |  37.792G |    436x |   3.536 ms | rel 4.11e-16 |   0.0008% (1016) |
| log10 | Narrow | uFP64_Exact_Native | 133693440 |    314x |   3.795 ms | 0.09% |   3.781 ms | 0.09% |  35.362G |    314x |   3.779 ms | rel 3.50e-16 |    0.0007% (955) |
| log1p | Narrow | uFP64_Exact_Native | 133693440 |    352x |   5.879 ms | 0.15% |   5.865 ms | 0.14% |  22.795G |    352x |   5.861 ms | rel 2.87e-16 |  0.0121% (16155) |
|   exp | Narrow | uFP64_Exact_Native | 133693440 |    406x |   1.698 ms | 0.66% |   1.684 ms | 0.67% |  79.380G |    406x |   1.697 ms | rel 2.70e-16 |   0.0008% (1029) |
|  exp2 | Narrow | uFP64_Exact_Native | 133693440 |    336x |   1.867 ms | 0.46% |   1.852 ms | 0.45% |  72.176G |    336x |   1.856 ms | rel 3.17e-16 |   0.0008% (1042) |
| expm1 | Narrow | uFP64_Exact_Native | 133693440 |    374x |   3.433 ms | 0.35% |   3.419 ms | 0.35% |  39.099G |    374x |   3.416 ms | rel 3.48e-16 |  0.0122% (16273) |
|   sin | Narrow | uFP64_Exact_Native | 133693440 |    422x |   4.456 ms | 0.36% |   4.442 ms | 0.36% |  30.100G |    422x |   4.435 ms | rel 2.38e-16 |  0.0486% (65003) |
|   cos | Narrow | uFP64_Exact_Native | 133693440 |    444x |   4.064 ms | 0.43% |   4.050 ms | 0.43% |  33.013G |    444x |   4.046 ms | rel 2.58e-16 |  0.0491% (65640) |
|   tan | Narrow | uFP64_Exact_Native | 133693440 |    528x |   9.850 ms | 0.52% |   9.836 ms | 0.52% |  13.593G |    528x |   9.847 ms | rel 2.04e-16 | 0.0977% (130561) |
|  atan | Narrow | uFP64_Exact_Native | 133693440 |    430x |   7.003 ms | 0.26% |   6.989 ms | 0.26% |  19.130G |    430x |   6.985 ms | rel 2.47e-16 |  0.0122% (16298) |
| atan2 | Narrow | uFP64_Exact_Native | 133693440 |    492x |   8.516 ms | 0.33% |   8.502 ms | 0.33% |  15.725G |    492x |   8.502 ms | rel 3.14e-16 |  0.0122% (16304) |
|   pow | Narrow | uFP64_Exact_Native | 133693440 |    436x |  10.047 ms | 0.25% |  10.032 ms | 0.25% |  13.326G |    436x |  10.023 ms | rel 2.99e-16 |   0.0062% (8241) |
|  cbrt | Narrow | uFP64_Exact_Native | 133693440 |    422x |   2.724 ms | 0.67% |   2.710 ms | 0.67% |  49.342G |    422x |   2.723 ms |        0 ULP |   0.0008% (1025) |
| hypot | Narrow | uFP64_Exact_Native | 133693440 |    898x |   3.165 ms | 0.17% |   3.151 ms | 0.16% |  42.428G |    898x |   3.154 ms | rel 2.59e-16 |   0.0008% (1094) |
|  sinh | Narrow | uFP64_Exact_Native | 133693440 |    446x |  10.407 ms | 0.16% |  10.393 ms | 0.16% |  12.864G |    446x |  10.384 ms | rel 4.19e-16 |  0.0487% (65152) |
|  cosh | Narrow | uFP64_Exact_Native | 133693440 |    406x |   4.422 ms | 0.68% |   4.408 ms | 0.68% |  30.332G |    406x |   4.423 ms | rel 3.91e-16 |   0.0015% (1999) |
|  tanh | Narrow | uFP64_Exact_Native | 133693440 |    440x |   6.474 ms | 0.31% |   6.460 ms | 0.31% |  20.696G |    440x |   6.466 ms | rel 2.49e-16 |  0.0244% (32557) |
|  erfc | Narrow | uFP64_Exact_Native | 133693440 |    560x |  10.166 ms | 0.43% |  10.152 ms | 0.43% |  13.169G |    560x |  10.124 ms | rel 2.34e-16 |   0.0030% (4041) |
|   log |   Wide | uFP64_Exact_Native | 133693440 |    344x |   4.293 ms | 0.34% |   4.279 ms | 0.35% |  31.245G |    344x |   4.281 ms |        0 ULP |   0.0008% (1065) |
|  log2 |   Wide | uFP64_Exact_Native | 133693440 |    338x |   4.455 ms | 0.08% |   4.441 ms | 0.08% |  30.107G |    338x |   4.438 ms | rel 2.50e-14 |    0.0006% (860) |
| log10 |   Wide | uFP64_Exact_Native | 133693440 |    314x |   4.726 ms | 0.09% |   4.711 ms | 0.09% |  28.377G |    314x |   4.708 ms | rel 2.68e-14 |   0.0010% (1354) |
| log1p |   Wide | uFP64_Exact_Native | 133693440 |    436x |   8.507 ms | 0.19% |   8.493 ms | 0.19% |  15.742G |    436x |   8.484 ms |        0 ULP |  0.0119% (15936) |
|   exp |   Wide | uFP64_Exact_Native | 133693440 |    458x |   1.754 ms | 0.66% |   1.740 ms | 0.66% |  76.818G |    458x |   1.753 ms | rel 1.98e-16 |    0.0007% (957) |
|  exp2 |   Wide | uFP64_Exact_Native | 133693440 |    366x |   2.728 ms | 0.08% |   2.714 ms | 0.07% |  49.266G |    366x |   2.709 ms | rel 2.03e-16 |    0.0007% (959) |
| expm1 |   Wide | uFP64_Exact_Native | 133693440 |    324x |   7.287 ms | 0.15% |   7.273 ms | 0.14% |  18.383G |    324x |   7.260 ms | rel 1.98e-16 |   0.0060% (8076) |
|   sin |   Wide | uFP64_Exact_Native | 133693440 |    444x |   7.074 ms | 0.35% |   7.061 ms | 0.35% |  18.935G |    444x |   7.057 ms | rel 1.32e-15 |  0.0484% (64666) |
|   cos |   Wide | uFP64_Exact_Native | 133693440 |    502x |   7.021 ms | 0.32% |   7.008 ms | 0.32% |  19.076G |    502x |   7.000 ms | rel 2.84e-16 |  0.0498% (66536) |
|   tan |   Wide | uFP64_Exact_Native | 133693440 |    608x |  14.070 ms | 0.31% |  14.056 ms | 0.31% |   9.511G |    608x |  14.067 ms | rel 2.93e-16 | 0.0985% (131647) |
|  atan |   Wide | uFP64_Exact_Native | 133693440 |    438x |   8.273 ms | 0.31% |   8.258 ms | 0.31% |  16.189G |    438x |   8.255 ms | rel 8.48e-16 |  0.0123% (16380) |
| atan2 |   Wide | uFP64_Exact_Native | 133693440 |    580x |  15.069 ms | 0.27% |  15.055 ms | 0.27% |   8.881G |    580x |  15.026 ms | rel 6.53e-16 |  0.0120% (15996) |
|   pow |   Wide | uFP64_Exact_Native | 133693440 |    462x |  12.067 ms | 0.09% |  12.053 ms | 0.09% |  11.092G |    462x |  12.048 ms | rel 3.90e-16 |   0.0063% (8429) |
|  cbrt |   Wide | uFP64_Exact_Native | 133693440 |    448x |   2.769 ms | 0.65% |   2.755 ms | 0.66% |  48.521G |    448x |   2.772 ms |        0 ULP |   0.0008% (1054) |
| hypot |   Wide | uFP64_Exact_Native | 133693440 |    328x |   3.112 ms | 0.17% |   3.098 ms | 0.17% |  43.158G |    328x |   3.102 ms | rel 2.24e-16 |    0.0007% (971) |
|  sinh |   Wide | uFP64_Exact_Native | 133693440 |    410x |  10.648 ms | 0.18% |  10.633 ms | 0.18% |  12.573G |    410x |  10.624 ms | rel 4.23e-16 |  0.0244% (32593) |
|  cosh |   Wide | uFP64_Exact_Native | 133693440 |    356x |   8.475 ms | 0.04% |   8.461 ms | 0.04% |  15.801G |    356x |   8.455 ms | rel 2.10e-16 |   0.0012% (1643) |
|  tanh |   Wide | uFP64_Exact_Native | 133693440 |    376x |   9.932 ms | 0.13% |   9.918 ms | 0.13% |  13.480G |    376x |   9.908 ms | rel 6.44e-16 |  0.0239% (31925) |
|  erfc |   Wide | uFP64_Exact_Native | 133693440 |    393x |  38.196 ms | 0.23% |  38.181 ms | 0.23% |   3.502G |    393x |  38.157 ms | rel 3.59e-16 |   0.0032% (4253) |
|   log | Narrow |        uFP64_Exact | 133693440 |    352x |   3.486 ms | 0.31% |   3.472 ms | 0.31% |  38.506G |    352x |   3.474 ms | rel 1.54e-16 |   0.0008% (1075) |
|  log2 | Narrow |        uFP64_Exact | 133693440 |    402x |   3.572 ms | 0.12% |   3.558 ms | 0.11% |  37.578G |    402x |   3.557 ms | rel 4.11e-16 |   0.0008% (1016) |
| log10 | Narrow |        uFP64_Exact | 133693440 |    460x |   3.781 ms | 0.10% |   3.767 ms | 0.10% |  35.489G |    460x |   3.767 ms | rel 3.50e-16 |    0.0007% (955) |
| log1p | Narrow |        uFP64_Exact | 133693440 |    376x |   5.774 ms | 0.37% |   5.759 ms | 0.37% |  23.213G |    376x |   5.750 ms | rel 2.87e-16 |  0.0121% (16155) |
|   exp | Narrow |        uFP64_Exact | 133693440 |    392x |   1.690 ms | 0.66% |   1.676 ms | 0.67% |  79.785G |    392x |   1.690 ms | rel 2.70e-16 |   0.0008% (1029) |
|  exp2 | Narrow |        uFP64_Exact | 133693440 |    360x |   1.862 ms | 0.43% |   1.848 ms | 0.43% |  72.338G |    360x |   1.852 ms | rel 3.17e-16 |   0.0008% (1042) |
| expm1 | Narrow |        uFP64_Exact | 133693440 |    440x |   3.442 ms | 0.37% |   3.428 ms | 0.37% |  39.001G |    440x |   3.424 ms | rel 3.48e-16 |  0.0122% (16273) |
|   sin | Narrow |        uFP64_Exact | 133693440 |    478x |   4.463 ms | 0.39% |   4.449 ms | 0.36% |  30.050G |    478x |   4.443 ms | rel 2.38e-16 |  0.0486% (65003) |
|   cos | Narrow |        uFP64_Exact | 133693440 |    610x |   4.045 ms | 0.81% |   4.031 ms | 0.81% |  33.169G |    610x |   4.012 ms | rel 2.58e-16 |  0.0491% (65640) |
|   tan | Narrow |        uFP64_Exact | 133693440 |    614x |   9.948 ms | 0.48% |   9.934 ms | 0.48% |  13.459G |    614x |   9.948 ms | rel 2.04e-16 | 0.0977% (130561) |
|  atan | Narrow |        uFP64_Exact | 133693440 |    450x |   7.011 ms | 0.27% |   6.997 ms | 0.27% |  19.107G |    450x |   6.993 ms | rel 2.47e-16 |  0.0122% (16298) |
| atan2 | Narrow |        uFP64_Exact | 133693440 |    582x |   8.505 ms | 0.32% |   8.491 ms | 0.32% |  15.746G |    582x |   8.490 ms | rel 3.14e-16 |  0.0122% (16304) |
|   pow | Narrow |        uFP64_Exact | 133693440 |    386x |  10.011 ms | 0.21% |   9.997 ms | 0.21% |  13.373G |    386x |   9.987 ms | rel 2.99e-16 |   0.0062% (8241) |
|  cbrt | Narrow |        uFP64_Exact | 133693440 |    422x |   2.710 ms | 0.64% |   2.696 ms | 0.65% |  49.587G |    422x |   2.711 ms |        0 ULP |   0.0008% (1025) |
| hypot | Narrow |        uFP64_Exact | 133693440 |    344x |   3.160 ms | 0.21% |   3.146 ms | 0.21% |  42.502G |    344x |   3.150 ms | rel 2.59e-16 |   0.0008% (1094) |
|  sinh | Narrow |        uFP64_Exact | 133693440 |    360x |  10.334 ms | 0.24% |  10.320 ms | 0.24% |  12.955G |    360x |  10.307 ms | rel 4.19e-16 |  0.0487% (65152) |
|  cosh | Narrow |        uFP64_Exact | 133693440 |    414x |   4.417 ms | 0.66% |   4.403 ms | 0.66% |  30.364G |    414x |   4.418 ms | rel 3.91e-16 |   0.0015% (1999) |
|  tanh | Narrow |        uFP64_Exact | 133693440 |    472x |   6.433 ms | 0.31% |   6.419 ms | 0.31% |  20.829G |    472x |   6.423 ms | rel 2.49e-16 |  0.0244% (32557) |
|  erfc | Narrow |        uFP64_Exact | 133693440 |    370x |  10.132 ms | 0.28% |  10.118 ms | 0.28% |  13.213G |    370x |  10.107 ms | rel 2.34e-16 |   0.0030% (4041) |
|   log |   Wide |        uFP64_Exact | 133693440 |    388x |   4.307 ms | 0.22% |   4.294 ms | 0.22% |  31.138G |    388x |   4.293 ms |        0 ULP |   0.0008% (1065) |
|  log2 |   Wide |        uFP64_Exact | 133693440 |    348x |   4.465 ms | 0.09% |   4.452 ms | 0.09% |  30.032G |    348x |   4.449 ms | rel 2.50e-14 |    0.0006% (860) |
| log10 |   Wide |        uFP64_Exact | 133693440 |    362x |   4.733 ms | 0.11% |   4.720 ms | 0.09% |  28.324G |    362x |   4.717 ms | rel 2.68e-14 |   0.0010% (1354) |
| log1p |   Wide |        uFP64_Exact | 133693440 |    370x |   8.467 ms | 0.23% |   8.453 ms | 0.23% |  15.816G |    370x |   8.442 ms |        0 ULP |  0.0119% (15936) |
|   exp |   Wide |        uFP64_Exact | 133693440 |    434x |   1.754 ms | 0.61% |   1.740 ms | 0.62% |  76.843G |    434x |   1.753 ms | rel 1.98e-16 |    0.0007% (957) |
|  exp2 |   Wide |        uFP64_Exact | 133693440 |    330x |   2.742 ms | 0.08% |   2.728 ms | 0.07% |  49.012G |    330x |   2.723 ms | rel 2.03e-16 |    0.0007% (959) |
| expm1 |   Wide |        uFP64_Exact | 133693440 |    350x |   7.302 ms | 0.10% |   7.288 ms | 0.10% |  18.344G |    350x |   7.277 ms | rel 1.98e-16 |   0.0060% (8076) |
|   sin |   Wide |        uFP64_Exact | 133693440 |    476x |   7.150 ms | 0.33% |   7.136 ms | 0.33% |  18.735G |    476x |   7.132 ms | rel 1.32e-15 |  0.0484% (64666) |
|   cos |   Wide |        uFP64_Exact | 133693440 |    512x |   7.098 ms | 0.31% |   7.083 ms | 0.31% |  18.874G |    512x |   7.075 ms | rel 2.84e-16 |  0.0498% (66536) |
|   tan |   Wide |        uFP64_Exact | 133693440 |    660x |  14.045 ms | 0.30% |  14.031 ms | 0.30% |   9.528G |    660x |  14.040 ms | rel 2.93e-16 | 0.0985% (131647) |
|  atan |   Wide |        uFP64_Exact | 133693440 |    450x |   8.277 ms | 0.30% |   8.263 ms | 0.30% |  16.180G |    450x |   8.265 ms | rel 8.48e-16 |  0.0123% (16380) |
| atan2 |   Wide |        uFP64_Exact | 133693440 |    714x |  15.112 ms | 0.27% |  15.098 ms | 0.27% |   8.855G |    714x |  15.063 ms | rel 6.53e-16 |  0.0120% (15996) |
|   pow |   Wide |        uFP64_Exact | 133693440 |    410x |  12.013 ms | 0.09% |  11.999 ms | 0.09% |  11.142G |    410x |  11.990 ms | rel 3.90e-16 |   0.0063% (8429) |
|  cbrt |   Wide |        uFP64_Exact | 133693440 |    416x |   2.776 ms | 0.61% |   2.762 ms | 0.62% |  48.403G |    416x |   2.777 ms |        0 ULP |   0.0008% (1054) |
| hypot |   Wide |        uFP64_Exact | 133693440 |    472x |   3.117 ms | 0.19% |   3.103 ms | 0.19% |  43.088G |    472x |   3.107 ms | rel 2.24e-16 |    0.0007% (971) |
|  sinh |   Wide |        uFP64_Exact | 133693440 |    366x |  10.654 ms | 0.19% |  10.640 ms | 0.19% |  12.565G |    366x |  10.630 ms | rel 4.23e-16 |  0.0244% (32593) |
|  cosh |   Wide |        uFP64_Exact | 133693440 |    402x |   8.473 ms | 0.04% |   8.459 ms | 0.04% |  15.804G |    402x |   8.454 ms | rel 2.10e-16 |   0.0012% (1643) |
|  tanh |   Wide |        uFP64_Exact | 133693440 |    394x |   9.921 ms | 0.12% |   9.907 ms | 0.12% |  13.495G |    394x |   9.898 ms | rel 6.44e-16 |  0.0239% (31925) |
|  erfc |   Wide |        uFP64_Exact | 133693440 |    400x |  37.482 ms | 0.22% |  37.467 ms | 0.22% |   3.568G |    400x |  37.452 ms | rel 3.59e-16 |   0.0032% (4253) |
|   log | Narrow |        Native_FP64 | 133693440 |    334x |   4.750 ms | 0.08% |   4.736 ms | 0.08% |  28.230G |    334x |   4.732 ms |        0 ULP |                - |
|  log2 | Narrow |        Native_FP64 | 133693440 |    670x |   5.076 ms | 0.03% |   5.062 ms | 0.02% |  26.410G |    670x |   5.059 ms |        0 ULP |                - |
| log10 | Narrow |        Native_FP64 | 133693440 |    344x |   5.076 ms | 0.03% |   5.062 ms | 0.02% |  26.410G |    344x |   5.060 ms |        0 ULP |                - |
| log1p | Narrow |        Native_FP64 | 133693440 |    394x |   8.313 ms | 0.02% |   8.299 ms | 0.02% |  16.110G |    394x |   8.296 ms |        0 ULP |                - |
|   exp | Narrow |        Native_FP64 | 133693440 |    320x |   2.599 ms | 0.05% |   2.585 ms | 0.03% |  51.721G |    320x |   2.582 ms |        0 ULP |                - |
|  exp2 | Narrow |        Native_FP64 | 133693440 |    374x |   2.761 ms | 0.05% |   2.747 ms | 0.03% |  48.675G |    374x |   2.744 ms |        0 ULP |                - |
| expm1 | Narrow |        Native_FP64 | 133693440 |    308x |   3.205 ms | 0.04% |   3.191 ms | 0.02% |  41.897G |    308x |   3.188 ms |        0 ULP |                - |
|   sin | Narrow |        Native_FP64 | 133693440 |    476x |   3.159 ms | 0.04% |   3.145 ms | 0.03% |  42.504G |    476x |   3.143 ms |        0 ULP |                - |
|   cos | Narrow |        Native_FP64 | 133693440 |    352x |   3.159 ms | 0.04% |   3.146 ms | 0.03% |  42.500G |    352x |   3.143 ms |        0 ULP |                - |
|   tan | Narrow |        Native_FP64 | 133693440 |    340x |   4.337 ms | 0.03% |   4.324 ms | 0.02% |  30.917G |    340x |   4.322 ms |        0 ULP |                - |
|  atan | Narrow |        Native_FP64 | 133693440 |    582x |   4.034 ms | 0.11% |   4.021 ms | 0.02% |  33.250G |    582x |   4.018 ms |        0 ULP |                - |
| atan2 | Narrow |        Native_FP64 | 133693440 |    324x |   5.862 ms | 0.02% |   5.848 ms | 0.02% |  22.860G |    324x |   5.847 ms |        0 ULP |                - |
|   pow | Narrow |        Native_FP64 | 133693440 |    360x |  13.447 ms | 0.01% |  13.434 ms | 0.01% |   9.952G |    360x |  13.432 ms |        0 ULP |                - |
|  cbrt | Narrow |        Native_FP64 | 133693440 |     10x |   2.176 ms | 0.04% |   2.163 ms | 0.00% |  61.818G |    243x |   2.160 ms |        0 ULP |                - |
| hypot | Narrow |        Native_FP64 | 133693440 |    380x |   2.403 ms | 0.05% |   2.390 ms | 0.03% |  55.943G |    380x |   2.388 ms |        0 ULP |                - |
|  sinh | Narrow |        Native_FP64 | 133693440 |    366x |   1.611 ms | 0.07% |   1.598 ms | 0.05% |  83.670G |    366x |   1.595 ms |        0 ULP |                - |
|  cosh | Narrow |        Native_FP64 | 133693440 |    310x |   3.358 ms | 0.03% |   3.345 ms | 0.02% |  39.964G |    310x |   3.343 ms |        0 ULP |                - |
|  tanh | Narrow |        Native_FP64 | 133693440 |    304x |   6.037 ms | 0.02% |   6.024 ms | 0.02% |  22.195G |    304x |   6.021 ms |        0 ULP |                - |
|  erfc | Narrow |        Native_FP64 | 133693440 |    348x |   9.961 ms | 0.01% |   9.948 ms | 0.01% |  13.439G |    348x |   9.946 ms |        0 ULP |                - |
|   log |   Wide |        Native_FP64 | 133693440 |    330x |   4.930 ms | 0.02% |   4.916 ms | 0.02% |  27.193G |    330x |   4.914 ms |        0 ULP |                - |
|  log2 |   Wide |        Native_FP64 | 133693440 |    302x |   5.249 ms | 0.02% |   5.236 ms | 0.02% |  25.532G |    302x |   5.234 ms |        0 ULP |                - |
| log10 |   Wide |        Native_FP64 | 133693440 |    360x |   5.250 ms | 0.02% |   5.237 ms | 0.02% |  25.530G |    360x |   5.234 ms |        0 ULP |                - |
| log1p |   Wide |        Native_FP64 | 133693440 |    306x |   8.506 ms | 0.01% |   8.494 ms | 0.01% |  15.741G |    306x |   8.491 ms |        0 ULP |                - |
|   exp |   Wide |        Native_FP64 | 133693440 |    346x |   2.767 ms | 0.04% |   2.753 ms | 0.03% |  48.557G |    346x |   2.751 ms |        0 ULP |                - |
|  exp2 |   Wide |        Native_FP64 | 133693440 |    418x |   2.928 ms | 0.16% |   2.915 ms | 0.03% |  45.867G |    418x |   2.913 ms |        0 ULP |                - |
| expm1 |   Wide |        Native_FP64 | 133693440 |    346x |   3.701 ms | 0.03% |   3.688 ms | 0.02% |  36.255G |    346x |   3.685 ms |        0 ULP |                - |
|   sin |   Wide |        Native_FP64 | 133693440 |    424x |   3.365 ms | 0.04% |   3.352 ms | 0.03% |  39.883G |    424x |   3.350 ms |        0 ULP |                - |
|   cos |   Wide |        Native_FP64 | 133693440 |    392x |   3.365 ms | 0.04% |   3.352 ms | 0.04% |  39.890G |    392x |   3.349 ms |        0 ULP |                - |
|   tan |   Wide |        Native_FP64 | 133693440 |    336x |   5.640 ms | 0.06% |   5.627 ms | 0.06% |  23.760G |    336x |   5.625 ms |        0 ULP |                - |
|  atan |   Wide |        Native_FP64 | 133693440 |    428x |   4.806 ms | 0.02% |   4.793 ms | 0.02% |  27.891G |    428x |   4.791 ms |        0 ULP |                - |
| atan2 |   Wide |        Native_FP64 | 133693440 |    364x |   6.040 ms | 0.02% |   6.027 ms | 0.02% |  22.181G |    364x |   6.025 ms |        0 ULP |                - |
|   pow |   Wide |        Native_FP64 | 133693440 |    318x |  13.624 ms | 0.01% |  13.610 ms | 0.01% |   9.823G |    318x |  13.608 ms |        0 ULP |                - |
|  cbrt |   Wide |        Native_FP64 | 133693440 |    302x |   2.352 ms | 0.05% |   2.339 ms | 0.03% |  57.159G |    302x |   2.337 ms |        0 ULP |                - |
| hypot |   Wide |        Native_FP64 | 133693440 |    466x |   2.575 ms | 0.04% |   2.562 ms | 0.03% |  52.185G |    466x |   2.560 ms |        0 ULP |                - |
|  sinh |   Wide |        Native_FP64 | 133693440 |    306x |   6.471 ms | 0.02% |   6.458 ms | 0.01% |  20.701G |    306x |   6.456 ms |        0 ULP |                - |
|  cosh |   Wide |        Native_FP64 | 133693440 |    362x |   3.530 ms | 0.03% |   3.517 ms | 0.02% |  38.016G |    362x |   3.514 ms |        0 ULP |                - |
|  tanh |   Wide |        Native_FP64 | 133693440 |    318x |   6.221 ms | 0.02% |   6.208 ms | 0.02% |  21.537G |    318x |   6.206 ms |        0 ULP |                - |
|  erfc |   Wide |        Native_FP64 | 133693440 |    398x |  10.137 ms | 0.01% |  10.124 ms | 0.01% |  13.206G |    398x |  10.121 ms |        0 ULP |                - |
