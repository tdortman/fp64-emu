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
Run:  [1/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.439468ms GPU, 1.454501ms CPU, 0.26s total GPU, 0.27s total wall, 178x 
Pass: Batch: 1.435628ms GPU, 0.52s total GPU, 0.52s total wall, 365x
Run:  [2/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.006830ms GPU, 1.023229ms CPU, 0.61s total GPU, 0.68s total wall, 608x 
Pass: Batch: 1.001844ms GPU, 0.61s total GPU, 0.61s total wall, 608x
Run:  [3/527] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.143757ms GPU, 2.158762ms CPU, 0.75s total GPU, 0.79s total wall, 352x 
Pass: Batch: 2.138764ms GPU, 0.75s total GPU, 0.75s total wall, 352x
Run:  [4/527] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.257801ms GPU, 1.272831ms CPU, 0.51s total GPU, 0.55s total wall, 406x 
Pass: Batch: 1.253100ms GPU, 0.52s total GPU, 0.52s total wall, 415x
Run:  [5/527] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.047099ms GPU, 0.061935ms CPU, 0.02s total GPU, 0.07s total wall, 494x 
Pass: Batch: 0.044287ms GPU, 1.46s total GPU, 1.46s total wall, 32892x
Run:  [6/527] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.489565ms GPU, 0.504603ms CPU, 0.19s total GPU, 0.23s total wall, 384x 
Pass: Batch: 0.484490ms GPU, 0.52s total GPU, 0.52s total wall, 1063x
Run:  [7/527] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.537213ms GPU, 2.552251ms CPU, 0.83s total GPU, 0.87s total wall, 328x 
Pass: Batch: 2.535880ms GPU, 0.83s total GPU, 0.83s total wall, 328x
Run:  [8/527] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.406801ms GPU, 2.421858ms CPU, 0.90s total GPU, 0.94s total wall, 374x 
Pass: Batch: 2.404867ms GPU, 0.90s total GPU, 0.90s total wall, 374x
Run:  [9/527] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.947603ms GPU, 0.962432ms CPU, 0.42s total GPU, 0.46s total wall, 442x 
Pass: Batch: 0.944393ms GPU, 0.52s total GPU, 0.52s total wall, 553x
Run:  [10/527] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.946492ms GPU, 0.961301ms CPU, 0.29s total GPU, 0.32s total wall, 308x 
Pass: Batch: 0.943211ms GPU, 0.52s total GPU, 0.52s total wall, 553x
Run:  [11/527] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.413080ms GPU, 0.427868ms CPU, 0.21s total GPU, 0.26s total wall, 500x 
Pass: Batch: 0.408296ms GPU, 0.51s total GPU, 0.51s total wall, 1261x
Run:  [12/527] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.530524ms GPU, 0.545407ms CPU, 0.26s total GPU, 0.31s total wall, 488x 
Pass: Batch: 0.526085ms GPU, 0.52s total GPU, 0.52s total wall, 985x
Run:  [13/527] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.039965ms GPU, 1.054748ms CPU, 0.34s total GPU, 0.37s total wall, 324x 
Pass: Batch: 1.041504ms GPU, 0.52s total GPU, 0.52s total wall, 503x
Run:  [14/527] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268373ms GPU, 0.283098ms CPU, 0.12s total GPU, 0.17s total wall, 452x 
Pass: Batch: 0.265420ms GPU, 0.52s total GPU, 0.52s total wall, 1941x
Run:  [15/527] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.468865ms GPU, 0.483646ms CPU, 0.14s total GPU, 0.17s total wall, 302x 
Pass: Batch: 0.466465ms GPU, 0.52s total GPU, 0.52s total wall, 1118x
Run:  [16/527] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.553606ms GPU, 1.568541ms CPU, 0.56s total GPU, 0.59s total wall, 358x 
Pass: Batch: 1.551389ms GPU, 0.56s total GPU, 0.56s total wall, 358x
Run:  [17/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.989180ms GPU, 1.004057ms CPU, 0.41s total GPU, 0.45s total wall, 412x 
Pass: Batch: 0.984278ms GPU, 0.52s total GPU, 0.52s total wall, 530x
Run:  [18/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.518838ms GPU, 0.533707ms CPU, 0.27s total GPU, 0.33s total wall, 530x 
Pass: Batch: 0.514228ms GPU, 0.52s total GPU, 0.52s total wall, 1005x
Run:  [19/527] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.068265ms GPU, 2.083228ms CPU, 0.73s total GPU, 0.77s total wall, 354x 
Pass: Batch: 2.063664ms GPU, 0.73s total GPU, 0.73s total wall, 354x
Run:  [20/527] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.868368ms GPU, 0.883277ms CPU, 0.27s total GPU, 0.30s total wall, 312x 
Pass: Batch: 0.863548ms GPU, 0.52s total GPU, 0.52s total wall, 603x
Run:  [21/527] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.440320ms GPU, 0.455636ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.437535ms GPU, 0.52s total GPU, 0.52s total wall, 1180x
Run:  [22/527] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.356894ms GPU, 0.371776ms CPU, 0.14s total GPU, 0.18s total wall, 388x 
Pass: Batch: 0.352464ms GPU, 0.51s total GPU, 0.51s total wall, 1453x
Run:  [23/527] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.430400ms GPU, 0.445308ms CPU, 0.06s total GPU, 0.08s total wall, 148x 
Pass: Batch: 0.425828ms GPU, 0.52s total GPU, 0.52s total wall, 1213x
Run:  [24/527] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.278340ms GPU, 2.293264ms CPU, 0.88s total GPU, 0.92s total wall, 386x 
Pass: Batch: 2.277201ms GPU, 0.88s total GPU, 0.88s total wall, 386x
Run:  [25/527] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 2.134150ms GPU, 2.149000ms CPU, 1.22s total GPU, 1.28s total wall, 572x 
Pass: Batch: 2.131438ms GPU, 1.22s total GPU, 1.22s total wall, 572x
Run:  [26/527] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.855385ms GPU, 0.870052ms CPU, 0.28s total GPU, 0.31s total wall, 328x 
Pass: Batch: 0.851762ms GPU, 0.52s total GPU, 0.52s total wall, 612x
Run:  [27/527] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.858631ms GPU, 0.873446ms CPU, 0.33s total GPU, 0.37s total wall, 388x 
Pass: Batch: 0.854577ms GPU, 0.52s total GPU, 0.52s total wall, 611x
Run:  [28/527] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.401353ms GPU, 0.416080ms CPU, 0.15s total GPU, 0.18s total wall, 362x 
Pass: Batch: 0.397850ms GPU, 0.52s total GPU, 0.52s total wall, 1299x
Run:  [29/527] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.405534ms GPU, 0.420458ms CPU, 0.18s total GPU, 0.23s total wall, 454x 
Pass: Batch: 0.400753ms GPU, 0.51s total GPU, 0.51s total wall, 1281x
Run:  [30/527] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.305475ms GPU, 0.320263ms CPU, 0.03s total GPU, 0.05s total wall, 114x 
Pass: Batch: 0.299644ms GPU, 0.51s total GPU, 0.51s total wall, 1698x
Run:  [31/527] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.578983ms GPU, 0.593774ms CPU, 0.23s total GPU, 0.27s total wall, 396x 
Pass: Batch: 0.573584ms GPU, 0.52s total GPU, 0.52s total wall, 901x
Run:  [32/527] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.166024ms GPU, 1.180904ms CPU, 0.45s total GPU, 0.50s total wall, 390x 
Pass: Batch: 1.167080ms GPU, 0.53s total GPU, 0.53s total wall, 450x
Run:  [33/527] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.198831ms GPU, 0.213611ms CPU, 0.01s total GPU, 0.01s total wall, 46x 
Pass: Batch: 0.195959ms GPU, 0.51s total GPU, 0.51s total wall, 2616x
Run:  [34/527] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.180891ms GPU, 0.195737ms CPU, 0.11s total GPU, 0.17s total wall, 592x 
Pass: Batch: 0.177424ms GPU, 0.51s total GPU, 0.51s total wall, 2854x
Run:  [35/527] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.553600ms GPU, 1.568232ms CPU, 0.48s total GPU, 0.51s total wall, 306x 
Pass: Batch: 1.551472ms GPU, 0.52s total GPU, 0.52s total wall, 337x
Run:  [36/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.496304ms GPU, 3.511238ms CPU, 1.64s total GPU, 1.69s total wall, 468x 
Pass: Batch: 3.492510ms GPU, 1.63s total GPU, 1.63s total wall, 468x
Run:  [37/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.496002ms GPU, 3.510898ms CPU, 2.38s total GPU, 2.46s total wall, 682x 
Pass: Batch: 3.492395ms GPU, 2.38s total GPU, 2.38s total wall, 682x
Run:  [38/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.455985ms GPU, 1.470752ms CPU, 0.44s total GPU, 0.47s total wall, 302x 
Pass: Batch: 1.451310ms GPU, 0.52s total GPU, 0.52s total wall, 360x
Run:  [39/527] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.624021ms GPU, 4.638937ms CPU, 2.11s total GPU, 2.16s total wall, 456x 
Pass: Batch: 4.620030ms GPU, 2.11s total GPU, 2.11s total wall, 456x
Run:  [40/527] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.608302ms GPU, 2.623255ms CPU, 1.01s total GPU, 1.05s total wall, 388x 
Pass: Batch: 2.603607ms GPU, 1.01s total GPU, 1.01s total wall, 388x
Run:  [41/527] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.473088ms GPU, 0.488189ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.471402ms GPU, 0.52s total GPU, 0.52s total wall, 1110x
Run:  [42/527] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.087949ms GPU, 0.102858ms CPU, 0.04s total GPU, 0.08s total wall, 440x 
Pass: Batch: 0.084591ms GPU, 1.50s total GPU, 1.50s total wall, 17685x
Run:  [43/527] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.168298ms GPU, 0.183096ms CPU, 0.07s total GPU, 0.11s total wall, 402x 
Pass: Batch: 0.165937ms GPU, 0.52s total GPU, 0.52s total wall, 3119x
Run:  [44/527] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.167936ms GPU, 0.183105ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.165785ms GPU, 0.52s total GPU, 0.52s total wall, 3108x
Run:  [45/527] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.555453ms GPU, 0.570286ms CPU, 0.17s total GPU, 0.20s total wall, 310x 
Pass: Batch: 0.551183ms GPU, 0.52s total GPU, 0.52s total wall, 944x
Run:  [46/527] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.276573ms GPU, 0.291562ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.273736ms GPU, 0.52s total GPU, 0.52s total wall, 1894x
Run:  [47/527] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.792576ms GPU, 0.808064ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.787891ms GPU, 0.52s total GPU, 0.52s total wall, 662x
Run:  [48/527] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.970802ms GPU, 3.985705ms CPU, 1.79s total GPU, 1.84s total wall, 452x 
Pass: Batch: 3.969194ms GPU, 1.79s total GPU, 1.79s total wall, 452x
Run:  [49/527] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.355393ms GPU, 1.370221ms CPU, 0.48s total GPU, 0.52s total wall, 356x 
Pass: Batch: 1.351675ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [50/527] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.337066ms GPU, 1.352007ms CPU, 0.48s total GPU, 0.52s total wall, 362x 
Pass: Batch: 1.333295ms GPU, 0.52s total GPU, 0.52s total wall, 392x
Run:  [51/527] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.795594ms GPU, 0.810418ms CPU, 0.24s total GPU, 0.27s total wall, 300x 
Pass: Batch: 0.791130ms GPU, 0.52s total GPU, 0.52s total wall, 657x
Run:  [52/527] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.931414ms GPU, 0.946259ms CPU, 0.32s total GPU, 0.36s total wall, 346x 
Pass: Batch: 0.927946ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [53/527] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.678896ms GPU, 1.693668ms CPU, 0.54s total GPU, 0.57s total wall, 320x 
Pass: Batch: 1.672278ms GPU, 0.54s total GPU, 0.54s total wall, 320x
Run:  [54/527] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.322151ms GPU, 0.337024ms CPU, 0.12s total GPU, 0.16s total wall, 386x 
Pass: Batch: 0.317419ms GPU, 0.51s total GPU, 0.51s total wall, 1614x
Run:  [55/527] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.360422ms GPU, 0.375304ms CPU, 0.13s total GPU, 0.16s total wall, 350x 
Pass: Batch: 0.357168ms GPU, 0.51s total GPU, 0.51s total wall, 1439x
Run:  [56/527] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.236921ms GPU, 0.251677ms CPU, 0.09s total GPU, 0.14s total wall, 398x 
Pass: Batch: 0.231887ms GPU, 0.51s total GPU, 0.51s total wall, 2190x
Run:  [57/527] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.379728ms GPU, 0.394485ms CPU, 0.17s total GPU, 0.21s total wall, 436x 
Pass: Batch: 0.375538ms GPU, 0.52s total GPU, 0.52s total wall, 1372x
Run:  [58/527] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.406720ms GPU, 0.421615ms CPU, 0.13s total GPU, 0.16s total wall, 310x 
Pass: Batch: 0.403481ms GPU, 0.52s total GPU, 0.52s total wall, 1280x
Run:  [59/527] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.553596ms GPU, 1.568375ms CPU, 0.57s total GPU, 0.61s total wall, 368x 
Pass: Batch: 1.551541ms GPU, 0.57s total GPU, 0.57s total wall, 368x
Run:  [60/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.155487ms GPU, 1.170323ms CPU, 0.16s total GPU, 0.17s total wall, 136x 
Pass: Batch: 1.152528ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [61/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.070036ms GPU, 1.084901ms CPU, 0.33s total GPU, 0.36s total wall, 310x 
Pass: Batch: 1.065855ms GPU, 0.52s total GPU, 0.52s total wall, 491x
Run:  [62/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.079275ms GPU, 2.094197ms CPU, 0.72s total GPU, 0.76s total wall, 346x 
Pass: Batch: 2.076213ms GPU, 0.72s total GPU, 0.72s total wall, 346x
Run:  [63/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.298914ms GPU, 1.313817ms CPU, 0.39s total GPU, 0.43s total wall, 304x 
Pass: Batch: 1.296587ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [64/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.165700ms GPU, 1.180622ms CPU, 0.37s total GPU, 0.40s total wall, 314x 
Pass: Batch: 1.162794ms GPU, 0.52s total GPU, 0.52s total wall, 449x
Run:  [65/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.418207ms GPU, 2.433056ms CPU, 0.90s total GPU, 0.94s total wall, 374x 
Pass: Batch: 2.415542ms GPU, 0.90s total GPU, 0.90s total wall, 374x
Run:  [66/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.302434ms GPU, 0.317369ms CPU, 0.11s total GPU, 0.15s total wall, 360x 
Pass: Batch: 0.297650ms GPU, 0.51s total GPU, 0.51s total wall, 1713x
Run:  [67/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [68/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [69/527] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000813ms GPU, 0.014344ms CPU, 0.00s total GPU, 0.04s total wall, 346x 
Pass: Batch: 0.000029ms GPU, 1.48s total GPU, 1.48s total wall, 51220700x
Skip: N/A
Run:  [70/527] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.612896ms GPU, 1.627588ms CPU, 0.73s total GPU, 0.78s total wall, 452x 
Pass: Batch: 1.611491ms GPU, 0.73s total GPU, 0.73s total wall, 452x
Run:  [71/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [72/527] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.223131ms GPU, 1.237931ms CPU, 0.42s total GPU, 0.46s total wall, 344x 
Pass: Batch: 1.220477ms GPU, 0.52s total GPU, 0.52s total wall, 430x
Run:  [73/527] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.878493ms GPU, 0.893297ms CPU, 0.27s total GPU, 0.30s total wall, 306x 
Pass: Batch: 0.874842ms GPU, 0.52s total GPU, 0.52s total wall, 598x
Run:  [74/527] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [75/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.547888ms GPU, 0.562655ms CPU, 0.21s total GPU, 0.25s total wall, 380x 
Pass: Batch: 0.543677ms GPU, 0.52s total GPU, 0.52s total wall, 953x
Run:  [76/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.406645ms GPU, 0.421406ms CPU, 0.13s total GPU, 0.16s total wall, 322x 
Pass: Batch: 0.402426ms GPU, 0.51s total GPU, 0.51s total wall, 1279x
Run:  [77/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.301179ms GPU, 0.316250ms CPU, 0.02s total GPU, 0.03s total wall, 64x 
Pass: Batch: 0.296888ms GPU, 0.51s total GPU, 0.51s total wall, 1730x
Run:  [78/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.551169ms GPU, 0.565999ms CPU, 0.17s total GPU, 0.20s total wall, 308x 
Pass: Batch: 0.546611ms GPU, 0.52s total GPU, 0.52s total wall, 950x
Run:  [79/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.406901ms GPU, 0.421761ms CPU, 0.13s total GPU, 0.16s total wall, 314x 
Pass: Batch: 0.402421ms GPU, 0.52s total GPU, 0.52s total wall, 1282x
Run:  [80/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.301056ms GPU, 0.316408ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.296857ms GPU, 0.51s total GPU, 0.51s total wall, 1725x
Run:  [81/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.217181ms GPU, 0.231874ms CPU, 0.07s total GPU, 0.11s total wall, 338x 
Pass: Batch: 0.212000ms GPU, 0.50s total GPU, 0.50s total wall, 2370x
Run:  [82/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.415744ms GPU, 0.430488ms CPU, 0.13s total GPU, 0.16s total wall, 310x 
Pass: Batch: 0.411362ms GPU, 0.52s total GPU, 0.52s total wall, 1255x
Run:  [85/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.305257ms GPU, 0.320026ms CPU, 0.09s total GPU, 0.12s total wall, 304x 
Pass: Batch: 0.301504ms GPU, 0.51s total GPU, 0.51s total wall, 1705x
Run:  [86/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.286779ms GPU, 0.301552ms CPU, 0.06s total GPU, 0.09s total wall, 218x 
Pass: Batch: 0.282452ms GPU, 0.51s total GPU, 0.51s total wall, 1813x
Run:  [87/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.106068ms GPU, 0.120875ms CPU, 0.06s total GPU, 0.12s total wall, 572x 
Pass: Batch: 0.099878ms GPU, 1.46s total GPU, 1.46s total wall, 14649x
Run:  [88/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.228832ms GPU, 0.243584ms CPU, 0.11s total GPU, 0.16s total wall, 494x 
Pass: Batch: 0.225468ms GPU, 0.51s total GPU, 0.51s total wall, 2266x
Run:  [89/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.222832ms GPU, 0.237651ms CPU, 0.13s total GPU, 0.19s total wall, 572x 
Pass: Batch: 0.218424ms GPU, 0.51s total GPU, 0.51s total wall, 2343x
Run:  [90/527] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.106363ms GPU, 0.121097ms CPU, 0.04s total GPU, 0.08s total wall, 378x 
Pass: Batch: 0.100540ms GPU, 1.43s total GPU, 1.43s total wall, 14235x
Run:  [91/527] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [92/527] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [93/527] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.899454ms GPU, 2.914208ms CPU, 1.03s total GPU, 1.06s total wall, 354x 
Pass: Batch: 2.897321ms GPU, 1.03s total GPU, 1.03s total wall, 354x
Run:  [94/527] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.910911ms GPU, 2.925730ms CPU, 1.15s total GPU, 1.19s total wall, 396x 
Pass: Batch: 2.908602ms GPU, 1.15s total GPU, 1.15s total wall, 396x
Run:  [95/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.878145ms GPU, 1.892825ms CPU, 0.59s total GPU, 0.62s total wall, 312x 
Pass: Batch: 1.875991ms GPU, 0.59s total GPU, 0.59s total wall, 312x
Run:  [96/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.382603ms GPU, 1.397507ms CPU, 0.41s total GPU, 0.45s total wall, 300x 
Pass: Batch: 1.379314ms GPU, 0.52s total GPU, 0.52s total wall, 379x
Run:  [97/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.363612ms GPU, 1.378605ms CPU, 0.53s total GPU, 0.57s total wall, 390x 
Pass: Batch: 1.360221ms GPU, 0.53s total GPU, 0.53s total wall, 390x
Run:  [98/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.410119ms GPU, 1.426528ms CPU, 0.43s total GPU, 0.46s total wall, 306x 
Pass: Batch: 1.405952ms GPU, 0.52s total GPU, 0.52s total wall, 371x
Run:  [99/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.447009ms GPU, 1.463383ms CPU, 0.43s total GPU, 0.47s total wall, 300x 
Pass: Batch: 1.443209ms GPU, 0.52s total GPU, 0.52s total wall, 362x
Run:  [100/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.385604ms GPU, 1.402139ms CPU, 0.42s total GPU, 0.45s total wall, 302x 
Pass: Batch: 1.382173ms GPU, 0.52s total GPU, 0.52s total wall, 379x
Run:  [101/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.389447ms GPU, 1.406007ms CPU, 0.70s total GPU, 0.75s total wall, 502x 
Pass: Batch: 1.386200ms GPU, 0.70s total GPU, 0.70s total wall, 502x
Run:  [102/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.464724ms GPU, 1.481231ms CPU, 0.44s total GPU, 0.47s total wall, 300x 
Pass: Batch: 1.461325ms GPU, 0.52s total GPU, 0.52s total wall, 357x
Run:  [103/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.401933ms GPU, 1.418364ms CPU, 0.43s total GPU, 0.46s total wall, 306x 
Pass: Batch: 1.398543ms GPU, 0.52s total GPU, 0.52s total wall, 374x
Run:  [104/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.075735ms GPU, 1.092220ms CPU, 0.35s total GPU, 0.39s total wall, 326x 
Pass: Batch: 1.072508ms GPU, 0.52s total GPU, 0.52s total wall, 488x
Run:  [105/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.068429ms GPU, 1.084813ms CPU, 0.34s total GPU, 0.38s total wall, 320x 
Pass: Batch: 1.065089ms GPU, 0.52s total GPU, 0.52s total wall, 491x
Run:  [106/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.739659ms GPU, 1.755998ms CPU, 0.93s total GPU, 0.99s total wall, 536x 
Pass: Batch: 1.735869ms GPU, 0.93s total GPU, 0.93s total wall, 536x
Run:  [107/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.613932ms GPU, 1.630306ms CPU, 0.61s total GPU, 0.65s total wall, 380x 
Pass: Batch: 1.609957ms GPU, 0.61s total GPU, 0.61s total wall, 380x
Run:  [108/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.475621ms GPU, 3.492105ms CPU, 1.38s total GPU, 1.42s total wall, 398x 
Pass: Batch: 3.470874ms GPU, 1.38s total GPU, 1.38s total wall, 398x
Run:  [109/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.548392ms GPU, 3.564847ms CPU, 1.11s total GPU, 1.14s total wall, 312x 
Pass: Batch: 3.543802ms GPU, 1.11s total GPU, 1.11s total wall, 312x
Run:  [110/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.642555ms GPU, 3.659056ms CPU, 1.30s total GPU, 1.34s total wall, 358x 
Pass: Batch: 3.637837ms GPU, 1.30s total GPU, 1.30s total wall, 358x
Run:  [111/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.849767ms GPU, 2.866099ms CPU, 1.04s total GPU, 1.08s total wall, 364x 
Pass: Batch: 2.845918ms GPU, 1.04s total GPU, 1.04s total wall, 364x
Run:  [112/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.211638ms GPU, 2.228044ms CPU, 0.27s total GPU, 0.28s total wall, 122x 
Pass: Batch: 2.208263ms GPU, 0.52s total GPU, 0.52s total wall, 237x
Run:  [113/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.035052ms GPU, 3.051429ms CPU, 0.92s total GPU, 0.96s total wall, 304x 
Pass: Batch: 3.030962ms GPU, 0.92s total GPU, 0.92s total wall, 304x
Run:  [114/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.081663ms GPU, 3.098153ms CPU, 1.99s total GPU, 2.06s total wall, 646x 
Pass: Batch: 3.077543ms GPU, 1.99s total GPU, 1.99s total wall, 646x
Run:  [115/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.125966ms GPU, 4.142284ms CPU, 1.89s total GPU, 1.94s total wall, 458x 
Pass: Batch: 4.121175ms GPU, 1.89s total GPU, 1.89s total wall, 458x
Run:  [116/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.506766ms GPU, 0.523138ms CPU, 0.17s total GPU, 0.20s total wall, 328x 
Pass: Batch: 0.501660ms GPU, 0.52s total GPU, 0.52s total wall, 1032x
Run:  [117/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.911656ms GPU, 0.928119ms CPU, 0.13s total GPU, 0.14s total wall, 138x 
Pass: Batch: 0.908252ms GPU, 0.52s total GPU, 0.52s total wall, 576x
Run:  [118/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.069546ms GPU, 1.085993ms CPU, 0.33s total GPU, 0.36s total wall, 304x 
Pass: Batch: 1.066028ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [119/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.905943ms GPU, 0.922308ms CPU, 0.27s total GPU, 0.31s total wall, 302x 
Pass: Batch: 0.902052ms GPU, 0.52s total GPU, 0.52s total wall, 579x
Run:  [120/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.913865ms GPU, 0.930283ms CPU, 0.22s total GPU, 0.24s total wall, 236x 
Pass: Batch: 0.909954ms GPU, 0.52s total GPU, 0.52s total wall, 573x
Run:  [121/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.845824ms GPU, 0.862887ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.841908ms GPU, 0.52s total GPU, 0.52s total wall, 619x
Run:  [122/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.964810ms GPU, 0.981188ms CPU, 0.38s total GPU, 0.42s total wall, 394x 
Pass: Batch: 0.961730ms GPU, 0.52s total GPU, 0.52s total wall, 543x
Run:  [123/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.046846ms GPU, 1.063250ms CPU, 0.35s total GPU, 0.39s total wall, 338x 
Pass: Batch: 1.043033ms GPU, 0.52s total GPU, 0.52s total wall, 501x
Run:  [124/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.174745ms GPU, 1.191205ms CPU, 0.39s total GPU, 0.43s total wall, 336x 
Pass: Batch: 1.171380ms GPU, 0.52s total GPU, 0.52s total wall, 446x
Run:  [125/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.275700ms GPU, 1.292129ms CPU, 0.85s total GPU, 0.92s total wall, 664x 
Pass: Batch: 1.272096ms GPU, 0.84s total GPU, 0.84s total wall, 664x
Run:  [126/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.483184ms GPU, 1.499789ms CPU, 0.44s total GPU, 0.48s total wall, 300x 
Pass: Batch: 1.479370ms GPU, 0.52s total GPU, 0.52s total wall, 353x
Run:  [127/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.809881ms GPU, 0.826278ms CPU, 0.31s total GPU, 0.35s total wall, 384x 
Pass: Batch: 0.804951ms GPU, 0.52s total GPU, 0.52s total wall, 647x
Run:  [128/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.827392ms GPU, 0.844117ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.823520ms GPU, 0.52s total GPU, 0.52s total wall, 632x
Run:  [129/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.422822ms GPU, 1.439147ms CPU, 0.66s total GPU, 0.71s total wall, 462x 
Pass: Batch: 1.417903ms GPU, 0.66s total GPU, 0.66s total wall, 462x
Run:  [130/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.347452ms GPU, 2.364008ms CPU, 0.70s total GPU, 0.74s total wall, 300x 
Pass: Batch: 2.343475ms GPU, 0.70s total GPU, 0.70s total wall, 300x
Run:  [131/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.626695ms GPU, 2.643130ms CPU, 0.88s total GPU, 0.91s total wall, 334x 
Pass: Batch: 2.622495ms GPU, 0.88s total GPU, 0.88s total wall, 334x
Run:  [132/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.249014ms GPU, 2.265506ms CPU, 0.91s total GPU, 0.96s total wall, 406x 
Pass: Batch: 2.244525ms GPU, 0.91s total GPU, 0.91s total wall, 406x
Run:  [133/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.490249ms GPU, 1.506699ms CPU, 0.47s total GPU, 0.50s total wall, 316x 
Pass: Batch: 1.486508ms GPU, 0.52s total GPU, 0.52s total wall, 352x
Run:  [134/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.661133ms GPU, 1.677586ms CPU, 0.54s total GPU, 0.58s total wall, 328x 
Pass: Batch: 1.657638ms GPU, 0.54s total GPU, 0.54s total wall, 328x
Run:  [135/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.728569ms GPU, 2.744961ms CPU, 0.85s total GPU, 0.88s total wall, 310x 
Pass: Batch: 2.723774ms GPU, 0.84s total GPU, 0.84s total wall, 310x
Run:  [136/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 10.368520ms GPU, 10.385045ms CPU, 3.69s total GPU, 3.73s total wall, 356x 
Pass: Batch: 10.365011ms GPU, 3.69s total GPU, 3.69s total wall, 356x
Run:  [137/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 12.299847ms GPU, 12.316454ms CPU, 8.19s total GPU, 8.26s total wall, 666x 
Pass: Batch: 12.296995ms GPU, 8.19s total GPU, 8.19s total wall, 666x
Run:  [138/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.054134ms GPU, 3.070607ms CPU, 1.01s total GPU, 1.04s total wall, 330x 
Pass: Batch: 3.050601ms GPU, 1.01s total GPU, 1.01s total wall, 330x
Run:  [139/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.026515ms GPU, 3.042871ms CPU, 1.34s total GPU, 1.38s total wall, 442x 
Pass: Batch: 3.019083ms GPU, 1.33s total GPU, 1.33s total wall, 442x
Run:  [140/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 7.951416ms GPU, 7.967892ms CPU, 4.09s total GPU, 4.14s total wall, 514x 
Pass: Batch: 7.946415ms GPU, 4.08s total GPU, 4.08s total wall, 514x
Run:  [141/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.753007ms GPU, 4.769363ms CPU, 1.93s total GPU, 1.97s total wall, 406x 
Pass: Batch: 4.748858ms GPU, 1.93s total GPU, 1.93s total wall, 406x
Run:  [142/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.116445ms GPU, 2.132670ms CPU, 0.71s total GPU, 0.75s total wall, 336x 
Pass: Batch: 2.112372ms GPU, 0.71s total GPU, 0.71s total wall, 336x
Run:  [143/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.387345ms GPU, 2.403641ms CPU, 1.20s total GPU, 1.25s total wall, 502x 
Pass: Batch: 2.383358ms GPU, 1.20s total GPU, 1.20s total wall, 502x
Run:  [144/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.640180ms GPU, 2.656565ms CPU, 0.86s total GPU, 0.89s total wall, 324x 
Pass: Batch: 2.634537ms GPU, 0.85s total GPU, 0.85s total wall, 324x
Run:  [145/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.823837ms GPU, 2.840307ms CPU, 0.90s total GPU, 0.94s total wall, 320x 
Pass: Batch: 2.818541ms GPU, 0.90s total GPU, 0.90s total wall, 320x
Run:  [146/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.649876ms GPU, 3.666410ms CPU, 1.22s total GPU, 1.25s total wall, 334x 
Pass: Batch: 3.645820ms GPU, 1.22s total GPU, 1.22s total wall, 334x
Run:  [147/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.867827ms GPU, 3.884340ms CPU, 1.27s total GPU, 1.30s total wall, 328x 
Pass: Batch: 3.848389ms GPU, 1.26s total GPU, 1.26s total wall, 328x
Run:  [148/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 25.933643ms GPU, 25.950870ms CPU, 8.82s total GPU, 8.85s total wall, 340x 
Pass: Batch: 25.931488ms GPU, 8.82s total GPU, 8.82s total wall, 340x
Run:  [149/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 14.969161ms GPU, 14.985869ms CPU, 6.11s total GPU, 6.15s total wall, 408x 
Pass: Batch: 14.963702ms GPU, 6.11s total GPU, 6.11s total wall, 408x
Run:  [150/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.538408ms GPU, 1.554717ms CPU, 0.66s total GPU, 0.71s total wall, 432x 
Pass: Batch: 1.534839ms GPU, 0.66s total GPU, 0.66s total wall, 432x
Run:  [151/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.540060ms GPU, 1.556438ms CPU, 0.77s total GPU, 0.81s total wall, 498x 
Pass: Batch: 1.537038ms GPU, 0.77s total GPU, 0.77s total wall, 498x
Run:  [152/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.581711ms GPU, 1.598155ms CPU, 0.59s total GPU, 0.63s total wall, 374x 
Pass: Batch: 1.578805ms GPU, 0.59s total GPU, 0.59s total wall, 374x
Run:  [153/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.513077ms GPU, 2.529448ms CPU, 0.76s total GPU, 0.79s total wall, 302x 
Pass: Batch: 2.508617ms GPU, 0.76s total GPU, 0.76s total wall, 302x
Run:  [154/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.483006ms GPU, 1.499301ms CPU, 0.53s total GPU, 0.57s total wall, 360x 
Pass: Batch: 1.478832ms GPU, 0.53s total GPU, 0.53s total wall, 360x
Run:  [155/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.490116ms GPU, 1.506443ms CPU, 0.49s total GPU, 0.52s total wall, 326x 
Pass: Batch: 1.485737ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [156/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.560847ms GPU, 1.577250ms CPU, 0.47s total GPU, 0.50s total wall, 300x 
Pass: Batch: 1.557327ms GPU, 0.52s total GPU, 0.52s total wall, 335x
Run:  [157/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.541552ms GPU, 2.557931ms CPU, 1.35s total GPU, 1.40s total wall, 530x 
Pass: Batch: 2.538419ms GPU, 1.35s total GPU, 1.35s total wall, 530x
Run:  [158/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.272722ms GPU, 3.289035ms CPU, 1.08s total GPU, 1.11s total wall, 330x 
Pass: Batch: 3.269117ms GPU, 1.08s total GPU, 1.08s total wall, 330x
Run:  [159/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.222980ms GPU, 3.239325ms CPU, 1.06s total GPU, 1.09s total wall, 328x 
Pass: Batch: 3.219319ms GPU, 1.06s total GPU, 1.06s total wall, 328x
Run:  [160/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.687928ms GPU, 3.702596ms CPU, 1.14s total GPU, 1.16s total wall, 308x 
Pass: Batch: 3.684721ms GPU, 1.13s total GPU, 1.13s total wall, 308x
Run:  [161/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.426426ms GPU, 3.441108ms CPU, 1.05s total GPU, 1.08s total wall, 306x 
Pass: Batch: 3.422864ms GPU, 1.05s total GPU, 1.05s total wall, 306x
Run:  [162/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.007629ms GPU, 3.023879ms CPU, 1.12s total GPU, 1.16s total wall, 374x 
Pass: Batch: 3.005018ms GPU, 1.12s total GPU, 1.12s total wall, 374x
Run:  [163/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.002204ms GPU, 3.018654ms CPU, 0.94s total GPU, 0.97s total wall, 312x 
Pass: Batch: 3.000261ms GPU, 0.94s total GPU, 0.94s total wall, 312x
Run:  [164/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.168447ms GPU, 3.184886ms CPU, 1.18s total GPU, 1.21s total wall, 372x 
Pass: Batch: 3.166258ms GPU, 1.18s total GPU, 1.18s total wall, 372x
Run:  [165/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.656834ms GPU, 2.673131ms CPU, 1.04s total GPU, 1.08s total wall, 392x 
Pass: Batch: 2.653926ms GPU, 1.04s total GPU, 1.04s total wall, 392x
Run:  [166/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.284335ms GPU, 3.300722ms CPU, 1.64s total GPU, 1.68s total wall, 498x 
Pass: Batch: 3.283267ms GPU, 1.64s total GPU, 1.64s total wall, 498x
Run:  [167/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.996588ms GPU, 3.012906ms CPU, 1.49s total GPU, 1.54s total wall, 498x 
Pass: Batch: 2.992584ms GPU, 1.49s total GPU, 1.49s total wall, 498x
Run:  [168/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.543431ms GPU, 4.559822ms CPU, 1.37s total GPU, 1.40s total wall, 302x 
Pass: Batch: 4.540182ms GPU, 1.37s total GPU, 1.37s total wall, 302x
Run:  [169/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.555566ms GPU, 4.571909ms CPU, 1.72s total GPU, 1.76s total wall, 378x 
Pass: Batch: 4.553045ms GPU, 1.72s total GPU, 1.72s total wall, 378x
Run:  [170/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.546734ms GPU, 0.563125ms CPU, 0.18s total GPU, 0.22s total wall, 334x 
Pass: Batch: 0.542169ms GPU, 0.52s total GPU, 0.52s total wall, 953x
Run:  [171/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.956690ms GPU, 0.973020ms CPU, 0.17s total GPU, 0.19s total wall, 178x 
Pass: Batch: 0.954130ms GPU, 0.52s total GPU, 0.52s total wall, 547x
Run:  [172/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.117465ms GPU, 1.133768ms CPU, 0.34s total GPU, 0.37s total wall, 302x 
Pass: Batch: 1.114145ms GPU, 0.52s total GPU, 0.52s total wall, 468x
Run:  [173/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.895302ms GPU, 0.911563ms CPU, 0.33s total GPU, 0.37s total wall, 374x 
Pass: Batch: 0.890504ms GPU, 0.52s total GPU, 0.52s total wall, 585x
Run:  [174/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.045115ms GPU, 1.061364ms CPU, 0.32s total GPU, 0.35s total wall, 304x 
Pass: Batch: 1.041246ms GPU, 0.52s total GPU, 0.52s total wall, 499x
Run:  [175/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.063194ms GPU, 1.079490ms CPU, 0.33s total GPU, 0.36s total wall, 308x 
Pass: Batch: 1.059472ms GPU, 0.52s total GPU, 0.52s total wall, 492x
Run:  [176/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.266644ms GPU, 1.283021ms CPU, 0.43s total GPU, 0.46s total wall, 340x 
Pass: Batch: 1.263048ms GPU, 0.52s total GPU, 0.52s total wall, 413x
Run:  [177/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.254469ms GPU, 1.270779ms CPU, 0.45s total GPU, 0.49s total wall, 362x 
Pass: Batch: 1.250732ms GPU, 0.52s total GPU, 0.52s total wall, 416x
Run:  [178/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.468127ms GPU, 1.484517ms CPU, 0.58s total GPU, 0.62s total wall, 394x 
Pass: Batch: 1.464245ms GPU, 0.58s total GPU, 0.58s total wall, 394x
Run:  [179/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.723686ms GPU, 1.740115ms CPU, 0.70s total GPU, 0.74s total wall, 406x 
Pass: Batch: 1.719833ms GPU, 0.70s total GPU, 0.70s total wall, 406x
Run:  [180/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.930388ms GPU, 1.946900ms CPU, 0.66s total GPU, 0.69s total wall, 340x 
Pass: Batch: 1.926424ms GPU, 0.65s total GPU, 0.66s total wall, 340x
Run:  [181/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.296389ms GPU, 2.312730ms CPU, 1.10s total GPU, 1.14s total wall, 478x 
Pass: Batch: 2.293496ms GPU, 1.10s total GPU, 1.10s total wall, 478x
Run:  [182/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.232568ms GPU, 2.248970ms CPU, 1.14s total GPU, 1.19s total wall, 510x 
Pass: Batch: 2.229756ms GPU, 1.14s total GPU, 1.14s total wall, 510x
Run:  [183/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.580877ms GPU, 1.597257ms CPU, 0.77s total GPU, 0.81s total wall, 486x 
Pass: Batch: 1.576998ms GPU, 0.77s total GPU, 0.77s total wall, 486x
Run:  [184/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.626697ms GPU, 3.643132ms CPU, 1.35s total GPU, 1.38s total wall, 372x 
Pass: Batch: 3.620870ms GPU, 1.35s total GPU, 1.35s total wall, 372x
Run:  [185/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.959684ms GPU, 3.976060ms CPU, 1.35s total GPU, 1.38s total wall, 340x 
Pass: Batch: 3.954745ms GPU, 1.34s total GPU, 1.34s total wall, 340x
Run:  [186/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.228753ms GPU, 2.245147ms CPU, 0.73s total GPU, 0.76s total wall, 326x 
Pass: Batch: 2.223732ms GPU, 0.72s total GPU, 0.72s total wall, 326x
Run:  [187/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.925473ms GPU, 6.942006ms CPU, 3.10s total GPU, 3.15s total wall, 448x 
Pass: Batch: 6.924352ms GPU, 3.10s total GPU, 3.10s total wall, 448x
Run:  [188/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 8.248907ms GPU, 8.265246ms CPU, 4.17s total GPU, 4.22s total wall, 506x 
Pass: Batch: 8.247411ms GPU, 4.17s total GPU, 4.17s total wall, 506x
Run:  [189/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.340609ms GPU, 6.357097ms CPU, 2.09s total GPU, 2.13s total wall, 330x 
Pass: Batch: 6.338386ms GPU, 2.09s total GPU, 2.09s total wall, 330x
Run:  [190/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 33.147685ms GPU, 33.164462ms CPU, 11.54s total GPU, 11.57s total wall, 348x 
Pass: Batch: 33.140866ms GPU, 11.53s total GPU, 11.53s total wall, 348x
Run:  [191/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 33.079819ms GPU, 33.094936ms CPU, 12.44s total GPU, 12.47s total wall, 376x 
Pass: Batch: 33.072042ms GPU, 12.44s total GPU, 12.44s total wall, 376x
Run:  [192/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 16.080696ms GPU, 16.095629ms CPU, 7.88s total GPU, 7.93s total wall, 490x 
Pass: Batch: 16.065793ms GPU, 7.87s total GPU, 7.87s total wall, 490x
Run:  [193/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.244687ms GPU, 6.259389ms CPU, 2.65s total GPU, 2.69s total wall, 424x 
Pass: Batch: 6.239073ms GPU, 2.65s total GPU, 2.65s total wall, 424x
Run:  [194/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 16.797223ms GPU, 16.813837ms CPU, 6.32s total GPU, 6.35s total wall, 376x 
Pass: Batch: 16.791720ms GPU, 6.31s total GPU, 6.31s total wall, 376x
Run:  [195/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 22.245583ms GPU, 22.262359ms CPU, 8.14s total GPU, 8.18s total wall, 366x 
Pass: Batch: 22.235595ms GPU, 8.14s total GPU, 8.14s total wall, 366x
Run:  [196/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 8.096591ms GPU, 8.113051ms CPU, 4.05s total GPU, 4.10s total wall, 500x 
Pass: Batch: 8.091984ms GPU, 4.05s total GPU, 4.05s total wall, 500x
Run:  [197/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 8.350262ms GPU, 8.366868ms CPU, 2.69s total GPU, 2.72s total wall, 322x 
Pass: Batch: 8.346761ms GPU, 2.69s total GPU, 2.69s total wall, 322x
Run:  [198/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 10.257874ms GPU, 10.274276ms CPU, 4.94s total GPU, 4.99s total wall, 482x 
Pass: Batch: 10.253078ms GPU, 4.94s total GPU, 4.94s total wall, 482x
Run:  [199/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 10.521650ms GPU, 10.538185ms CPU, 3.30s total GPU, 3.33s total wall, 314x 
Pass: Batch: 10.516336ms GPU, 3.30s total GPU, 3.30s total wall, 314x
Run:  [200/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 11.538150ms GPU, 11.554903ms CPU, 3.99s total GPU, 4.03s total wall, 346x 
Pass: Batch: 11.533345ms GPU, 3.99s total GPU, 3.99s total wall, 346x
Run:  [201/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 11.547525ms GPU, 11.564145ms CPU, 5.22s total GPU, 5.26s total wall, 452x 
Pass: Batch: 11.542324ms GPU, 5.22s total GPU, 5.22s total wall, 452x
Run:  [202/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 52.509750ms GPU, 52.527281ms CPU, 14.97s total GPU, 15.00s total wall, 285x 
Pass: Batch: 52.493533ms GPU, 14.96s total GPU, 14.96s total wall, 285x
Run:  [203/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 27.424412ms GPU, 27.441237ms CPU, 14.95s total GPU, 15.01s total wall, 545x 
Pass: Batch: 27.398048ms GPU, 14.93s total GPU, 14.93s total wall, 545x
Run:  [204/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.707649ms GPU, 2.724281ms CPU, 1.57s total GPU, 1.64s total wall, 578x 
Pass: Batch: 2.707118ms GPU, 1.56s total GPU, 1.56s total wall, 578x
Run:  [205/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.835848ms GPU, 2.852566ms CPU, 1.09s total GPU, 1.14s total wall, 384x 
Pass: Batch: 2.834285ms GPU, 1.09s total GPU, 1.09s total wall, 384x
Run:  [206/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.911387ms GPU, 2.928021ms CPU, 1.25s total GPU, 1.31s total wall, 430x 
Pass: Batch: 2.909315ms GPU, 1.25s total GPU, 1.25s total wall, 430x
Run:  [207/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.313946ms GPU, 3.330495ms CPU, 1.31s total GPU, 1.36s total wall, 396x 
Pass: Batch: 3.311037ms GPU, 1.31s total GPU, 1.31s total wall, 396x
Run:  [208/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.830468ms GPU, 1.846960ms CPU, 0.79s total GPU, 0.85s total wall, 434x 
Pass: Batch: 1.829265ms GPU, 0.79s total GPU, 0.79s total wall, 434x
Run:  [209/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.942776ms GPU, 1.959476ms CPU, 0.63s total GPU, 0.66s total wall, 322x 
Pass: Batch: 1.942296ms GPU, 0.63s total GPU, 0.63s total wall, 322x
Run:  [210/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.916723ms GPU, 1.933340ms CPU, 0.67s total GPU, 0.71s total wall, 350x 
Pass: Batch: 1.916404ms GPU, 0.67s total GPU, 0.67s total wall, 350x
Run:  [211/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.084385ms GPU, 2.101036ms CPU, 0.70s total GPU, 0.74s total wall, 334x 
Pass: Batch: 2.084251ms GPU, 0.70s total GPU, 0.70s total wall, 334x
Run:  [212/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.919083ms GPU, 1.935434ms CPU, 0.76s total GPU, 0.81s total wall, 398x 
Pass: Batch: 1.915945ms GPU, 0.76s total GPU, 0.76s total wall, 398x
Run:  [213/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.833367ms GPU, 1.849744ms CPU, 0.61s total GPU, 0.65s total wall, 332x 
Pass: Batch: 1.831736ms GPU, 0.61s total GPU, 0.61s total wall, 332x
Run:  [214/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.538956ms GPU, 2.555497ms CPU, 0.92s total GPU, 0.96s total wall, 362x 
Pass: Batch: 2.537486ms GPU, 0.92s total GPU, 0.92s total wall, 362x
Run:  [215/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.694001ms GPU, 2.710440ms CPU, 1.10s total GPU, 1.15s total wall, 408x 
Pass: Batch: 2.691192ms GPU, 1.10s total GPU, 1.10s total wall, 408x
Run:  [216/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.952337ms GPU, 1.968888ms CPU, 0.67s total GPU, 0.71s total wall, 342x 
Pass: Batch: 1.951358ms GPU, 0.67s total GPU, 0.67s total wall, 342x
Run:  [217/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.039252ms GPU, 2.053943ms CPU, 1.00s total GPU, 1.06s total wall, 490x 
Pass: Batch: 2.037405ms GPU, 1.00s total GPU, 1.00s total wall, 490x
Run:  [218/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.870803ms GPU, 2.887577ms CPU, 1.25s total GPU, 1.30s total wall, 434x 
Pass: Batch: 2.870522ms GPU, 1.25s total GPU, 1.25s total wall, 434x
Run:  [219/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.423997ms GPU, 2.440739ms CPU, 0.95s total GPU, 1.00s total wall, 390x 
Pass: Batch: 2.422366ms GPU, 0.94s total GPU, 0.94s total wall, 390x
Run:  [220/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.565488ms GPU, 2.582063ms CPU, 1.10s total GPU, 1.16s total wall, 428x 
Pass: Batch: 2.565010ms GPU, 1.10s total GPU, 1.10s total wall, 428x
Run:  [221/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.936022ms GPU, 4.952581ms CPU, 2.08s total GPU, 2.13s total wall, 422x 
Pass: Batch: 4.934066ms GPU, 2.08s total GPU, 2.08s total wall, 422x
Run:  [222/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.549251ms GPU, 4.565882ms CPU, 1.38s total GPU, 1.42s total wall, 304x 
Pass: Batch: 4.547628ms GPU, 1.38s total GPU, 1.38s total wall, 304x
Run:  [223/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.034637ms GPU, 7.051192ms CPU, 4.15s total GPU, 4.22s total wall, 590x 
Pass: Batch: 7.034449ms GPU, 4.15s total GPU, 4.15s total wall, 590x
Run:  [224/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.464357ms GPU, 1.480883ms CPU, 0.49s total GPU, 0.52s total wall, 332x 
Pass: Batch: 1.462439ms GPU, 0.52s total GPU, 0.52s total wall, 355x
Run:  [225/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.229352ms GPU, 1.245660ms CPU, 0.39s total GPU, 0.42s total wall, 314x 
Pass: Batch: 1.224704ms GPU, 0.52s total GPU, 0.52s total wall, 427x
Run:  [226/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.507972ms GPU, 1.524381ms CPU, 0.52s total GPU, 0.56s total wall, 346x 
Pass: Batch: 1.504592ms GPU, 0.52s total GPU, 0.52s total wall, 347x
Run:  [227/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.195506ms GPU, 1.211821ms CPU, 0.42s total GPU, 0.45s total wall, 348x 
Pass: Batch: 1.191470ms GPU, 0.52s total GPU, 0.52s total wall, 439x
Run:  [228/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.537256ms GPU, 1.553642ms CPU, 0.69s total GPU, 0.74s total wall, 452x 
Pass: Batch: 1.534702ms GPU, 0.69s total GPU, 0.69s total wall, 452x
Run:  [229/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.395098ms GPU, 1.411571ms CPU, 0.20s total GPU, 0.22s total wall, 144x 
Pass: Batch: 1.391080ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [230/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.571426ms GPU, 1.587871ms CPU, 0.16s total GPU, 0.17s total wall, 100x 
Pass: Batch: 1.567051ms GPU, 0.52s total GPU, 0.52s total wall, 334x
Run:  [231/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.705810ms GPU, 1.722314ms CPU, 0.51s total GPU, 0.54s total wall, 300x 
Pass: Batch: 1.701645ms GPU, 0.52s total GPU, 0.52s total wall, 308x
Run:  [232/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.852925ms GPU, 1.869390ms CPU, 0.73s total GPU, 0.77s total wall, 392x 
Pass: Batch: 1.848908ms GPU, 0.72s total GPU, 0.72s total wall, 392x
Run:  [233/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.463411ms GPU, 1.479880ms CPU, 0.54s total GPU, 0.58s total wall, 368x 
Pass: Batch: 1.459322ms GPU, 0.54s total GPU, 0.54s total wall, 368x
Run:  [234/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.665846ms GPU, 1.682234ms CPU, 0.51s total GPU, 0.54s total wall, 306x 
Pass: Batch: 1.661955ms GPU, 0.52s total GPU, 0.52s total wall, 315x
Run:  [235/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.495480ms GPU, 1.512354ms CPU, 0.81s total GPU, 0.88s total wall, 540x 
Pass: Batch: 1.493567ms GPU, 0.81s total GPU, 0.81s total wall, 540x
Run:  [236/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.430196ms GPU, 2.446765ms CPU, 1.00s total GPU, 1.05s total wall, 410x 
Pass: Batch: 2.427200ms GPU, 1.00s total GPU, 1.00s total wall, 410x
Run:  [237/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.803526ms GPU, 2.820039ms CPU, 1.30s total GPU, 1.35s total wall, 462x 
Pass: Batch: 2.803083ms GPU, 1.30s total GPU, 1.30s total wall, 462x
Run:  [238/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.125095ms GPU, 4.141741ms CPU, 1.82s total GPU, 1.87s total wall, 440x 
Pass: Batch: 4.122424ms GPU, 1.81s total GPU, 1.81s total wall, 440x
Run:  [239/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.740529ms GPU, 4.757110ms CPU, 1.79s total GPU, 1.84s total wall, 378x 
Pass: Batch: 4.737587ms GPU, 1.79s total GPU, 1.79s total wall, 378x
Run:  [240/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.385441ms GPU, 4.401824ms CPU, 1.83s total GPU, 1.88s total wall, 418x 
Pass: Batch: 4.382671ms GPU, 1.83s total GPU, 1.83s total wall, 418x
Run:  [241/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.008835ms GPU, 3.025341ms CPU, 1.50s total GPU, 1.57s total wall, 500x 
Pass: Batch: 3.007138ms GPU, 1.50s total GPU, 1.50s total wall, 500x
Run:  [242/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.201794ms GPU, 3.218527ms CPU, 1.63s total GPU, 1.68s total wall, 508x 
Pass: Batch: 3.198569ms GPU, 1.62s total GPU, 1.62s total wall, 508x
Run:  [243/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.626414ms GPU, 2.642991ms CPU, 0.88s total GPU, 0.92s total wall, 336x 
Pass: Batch: 2.623714ms GPU, 0.88s total GPU, 0.88s total wall, 336x
Run:  [244/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.208357ms GPU, 4.224817ms CPU, 1.95s total GPU, 2.00s total wall, 464x 
Pass: Batch: 4.198636ms GPU, 1.95s total GPU, 1.95s total wall, 464x
Run:  [245/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.426431ms GPU, 4.442847ms CPU, 1.47s total GPU, 1.51s total wall, 332x 
Pass: Batch: 4.422906ms GPU, 1.47s total GPU, 1.47s total wall, 332x
Run:  [246/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.418031ms GPU, 3.434710ms CPU, 1.59s total GPU, 1.65s total wall, 466x 
Pass: Batch: 3.418943ms GPU, 1.59s total GPU, 1.59s total wall, 466x
Run:  [247/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.382662ms GPU, 4.398991ms CPU, 1.67s total GPU, 1.71s total wall, 380x 
Pass: Batch: 4.379130ms GPU, 1.66s total GPU, 1.66s total wall, 380x
Run:  [248/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.732352ms GPU, 8.749030ms CPU, 5.06s total GPU, 5.14s total wall, 580x 
Pass: Batch: 8.729026ms GPU, 5.06s total GPU, 5.06s total wall, 580x
Run:  [249/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.737812ms GPU, 4.754430ms CPU, 1.77s total GPU, 1.82s total wall, 374x 
Pass: Batch: 4.735417ms GPU, 1.77s total GPU, 1.77s total wall, 374x
Run:  [250/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.201068ms GPU, 2.217373ms CPU, 1.03s total GPU, 1.08s total wall, 468x 
Pass: Batch: 2.198598ms GPU, 1.03s total GPU, 1.03s total wall, 468x
Run:  [251/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.452768ms GPU, 2.469040ms CPU, 0.79s total GPU, 0.82s total wall, 322x 
Pass: Batch: 2.449825ms GPU, 0.79s total GPU, 0.79s total wall, 322x
Run:  [252/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.756362ms GPU, 2.772823ms CPU, 1.21s total GPU, 1.26s total wall, 438x 
Pass: Batch: 2.753842ms GPU, 1.21s total GPU, 1.21s total wall, 438x
Run:  [253/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.210198ms GPU, 3.226711ms CPU, 1.26s total GPU, 1.31s total wall, 394x 
Pass: Batch: 3.207625ms GPU, 1.26s total GPU, 1.26s total wall, 394x
Run:  [254/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.048290ms GPU, 4.064652ms CPU, 1.68s total GPU, 1.73s total wall, 414x 
Pass: Batch: 4.043590ms GPU, 1.67s total GPU, 1.67s total wall, 414x
Run:  [255/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.103066ms GPU, 4.119607ms CPU, 1.82s total GPU, 1.88s total wall, 444x 
Pass: Batch: 4.101770ms GPU, 1.82s total GPU, 1.82s total wall, 444x
Run:  [256/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 26.199923ms GPU, 26.216561ms CPU, 13.15s total GPU, 13.21s total wall, 502x 
Pass: Batch: 26.198263ms GPU, 13.15s total GPU, 13.15s total wall, 502x
Run:  [257/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 15.660313ms GPU, 15.676930ms CPU, 8.68s total GPU, 8.74s total wall, 554x 
Pass: Batch: 15.639366ms GPU, 8.66s total GPU, 8.66s total wall, 554x
Run:  [258/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.665159ms GPU, 3.681551ms CPU, 1.60s total GPU, 1.65s total wall, 436x 
Pass: Batch: 3.662806ms GPU, 1.60s total GPU, 1.60s total wall, 436x
Run:  [259/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.892367ms GPU, 3.908796ms CPU, 2.20s total GPU, 2.27s total wall, 564x 
Pass: Batch: 3.888353ms GPU, 2.19s total GPU, 2.19s total wall, 564x
Run:  [260/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.975152ms GPU, 3.991553ms CPU, 1.88s total GPU, 1.94s total wall, 474x 
Pass: Batch: 3.969311ms GPU, 1.88s total GPU, 1.88s total wall, 474x
Run:  [261/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.973694ms GPU, 5.990063ms CPU, 2.47s total GPU, 2.53s total wall, 414x 
Pass: Batch: 5.970764ms GPU, 2.47s total GPU, 2.47s total wall, 414x
Run:  [262/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.087721ms GPU, 2.104209ms CPU, 0.77s total GPU, 0.81s total wall, 370x 
Pass: Batch: 2.085240ms GPU, 0.77s total GPU, 0.77s total wall, 370x
Run:  [263/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.224359ms GPU, 2.240888ms CPU, 0.75s total GPU, 0.79s total wall, 336x 
Pass: Batch: 2.221547ms GPU, 0.75s total GPU, 0.75s total wall, 336x
Run:  [264/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.170396ms GPU, 2.186987ms CPU, 0.72s total GPU, 0.75s total wall, 330x 
Pass: Batch: 2.166948ms GPU, 0.72s total GPU, 0.72s total wall, 330x
Run:  [265/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.574487ms GPU, 2.590992ms CPU, 1.06s total GPU, 1.11s total wall, 412x 
Pass: Batch: 2.570158ms GPU, 1.06s total GPU, 1.06s total wall, 412x
Run:  [266/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.255144ms GPU, 2.271688ms CPU, 0.78s total GPU, 0.83s total wall, 346x 
Pass: Batch: 2.251066ms GPU, 0.78s total GPU, 0.78s total wall, 346x
Run:  [267/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.227949ms GPU, 2.244409ms CPU, 1.05s total GPU, 1.11s total wall, 470x 
Pass: Batch: 2.223675ms GPU, 1.05s total GPU, 1.05s total wall, 470x
Run:  [268/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.149971ms GPU, 3.166401ms CPU, 1.49s total GPU, 1.54s total wall, 472x 
Pass: Batch: 3.146153ms GPU, 1.48s total GPU, 1.49s total wall, 472x
Run:  [269/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.359293ms GPU, 3.375651ms CPU, 1.41s total GPU, 1.47s total wall, 420x 
Pass: Batch: 3.354490ms GPU, 1.41s total GPU, 1.41s total wall, 420x
Run:  [270/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.227659ms GPU, 2.244178ms CPU, 0.78s total GPU, 0.83s total wall, 352x 
Pass: Batch: 2.222525ms GPU, 0.78s total GPU, 0.78s total wall, 352x
Run:  [271/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.239660ms GPU, 2.255956ms CPU, 1.16s total GPU, 1.22s total wall, 518x 
Pass: Batch: 2.234975ms GPU, 1.16s total GPU, 1.16s total wall, 518x
Run:  [272/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.296530ms GPU, 3.313024ms CPU, 1.33s total GPU, 1.39s total wall, 404x 
Pass: Batch: 3.290781ms GPU, 1.33s total GPU, 1.33s total wall, 404x
Run:  [273/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.936466ms GPU, 2.952995ms CPU, 1.22s total GPU, 1.27s total wall, 414x 
Pass: Batch: 2.933100ms GPU, 1.21s total GPU, 1.21s total wall, 414x
Run:  [274/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.095896ms GPU, 3.112290ms CPU, 1.06s total GPU, 1.11s total wall, 344x 
Pass: Batch: 3.094168ms GPU, 1.06s total GPU, 1.06s total wall, 344x
Run:  [275/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.438610ms GPU, 5.455120ms CPU, 1.75s total GPU, 1.79s total wall, 322x 
Pass: Batch: 5.435739ms GPU, 1.75s total GPU, 1.75s total wall, 322x
Run:  [276/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.960591ms GPU, 5.977100ms CPU, 1.96s total GPU, 1.99s total wall, 328x 
Pass: Batch: 5.957145ms GPU, 1.95s total GPU, 1.95s total wall, 328x
Run:  [277/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.745258ms GPU, 8.761766ms CPU, 4.62s total GPU, 4.68s total wall, 528x 
Pass: Batch: 8.742859ms GPU, 4.62s total GPU, 4.62s total wall, 528x
Run:  [278/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.641017ms GPU, 1.657482ms CPU, 0.60s total GPU, 0.64s total wall, 366x 
Pass: Batch: 1.638565ms GPU, 0.60s total GPU, 0.60s total wall, 366x
Run:  [279/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.303472ms GPU, 1.319814ms CPU, 0.65s total GPU, 0.70s total wall, 498x 
Pass: Batch: 1.299606ms GPU, 0.65s total GPU, 0.65s total wall, 498x
Run:  [280/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.592534ms GPU, 1.608808ms CPU, 0.63s total GPU, 0.67s total wall, 398x 
Pass: Batch: 1.589078ms GPU, 0.63s total GPU, 0.63s total wall, 398x
Run:  [281/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.449385ms GPU, 1.465760ms CPU, 0.44s total GPU, 0.47s total wall, 306x 
Pass: Batch: 1.446509ms GPU, 0.52s total GPU, 0.52s total wall, 361x
Run:  [282/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.729129ms GPU, 1.745389ms CPU, 0.90s total GPU, 0.95s total wall, 518x 
Pass: Batch: 1.726104ms GPU, 0.89s total GPU, 0.89s total wall, 518x
Run:  [283/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.673017ms GPU, 1.689295ms CPU, 0.52s total GPU, 0.55s total wall, 312x 
Pass: Batch: 1.669702ms GPU, 0.52s total GPU, 0.52s total wall, 313x
Run:  [284/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.874735ms GPU, 1.890959ms CPU, 0.56s total GPU, 0.59s total wall, 300x 
Pass: Batch: 1.871438ms GPU, 0.56s total GPU, 0.56s total wall, 300x
Run:  [285/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.980047ms GPU, 1.996339ms CPU, 0.73s total GPU, 0.77s total wall, 370x 
Pass: Batch: 1.976494ms GPU, 0.73s total GPU, 0.73s total wall, 370x
Run:  [286/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.167276ms GPU, 2.183513ms CPU, 0.71s total GPU, 0.74s total wall, 328x 
Pass: Batch: 2.163687ms GPU, 0.71s total GPU, 0.71s total wall, 328x
Run:  [287/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.924611ms GPU, 1.940897ms CPU, 0.61s total GPU, 0.64s total wall, 316x 
Pass: Batch: 1.920619ms GPU, 0.61s total GPU, 0.61s total wall, 316x
Run:  [288/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.131700ms GPU, 2.147997ms CPU, 0.66s total GPU, 0.69s total wall, 310x 
Pass: Batch: 2.128064ms GPU, 0.66s total GPU, 0.66s total wall, 310x
Run:  [289/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.763825ms GPU, 3.780317ms CPU, 1.54s total GPU, 1.59s total wall, 408x 
Pass: Batch: 3.761481ms GPU, 1.53s total GPU, 1.53s total wall, 408x
Run:  [290/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.778449ms GPU, 2.795032ms CPU, 1.13s total GPU, 1.18s total wall, 406x 
Pass: Batch: 2.775101ms GPU, 1.13s total GPU, 1.13s total wall, 406x
Run:  [291/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.513409ms GPU, 3.529931ms CPU, 1.32s total GPU, 1.37s total wall, 376x 
Pass: Batch: 3.508829ms GPU, 1.32s total GPU, 1.32s total wall, 376x
Run:  [292/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.888143ms GPU, 4.904788ms CPU, 2.33s total GPU, 2.39s total wall, 476x 
Pass: Batch: 4.883536ms GPU, 2.32s total GPU, 2.32s total wall, 476x
Run:  [293/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.476569ms GPU, 5.493172ms CPU, 2.09s total GPU, 2.14s total wall, 382x 
Pass: Batch: 5.473658ms GPU, 2.09s total GPU, 2.09s total wall, 382x
Run:  [294/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.459591ms GPU, 4.476243ms CPU, 1.66s total GPU, 1.70s total wall, 372x 
Pass: Batch: 4.457290ms GPU, 1.66s total GPU, 1.66s total wall, 372x
Run:  [295/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.600957ms GPU, 6.617568ms CPU, 4.00s total GPU, 4.08s total wall, 606x 
Pass: Batch: 6.597042ms GPU, 4.00s total GPU, 4.00s total wall, 606x
Run:  [296/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.138865ms GPU, 7.155474ms CPU, 4.13s total GPU, 4.19s total wall, 578x 
Pass: Batch: 7.134219ms GPU, 4.12s total GPU, 4.12s total wall, 578x
Run:  [297/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.532952ms GPU, 9.549648ms CPU, 5.15s total GPU, 5.22s total wall, 540x 
Pass: Batch: 9.528739ms GPU, 5.15s total GPU, 5.15s total wall, 540x
Run:  [298/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.267876ms GPU, 7.284561ms CPU, 2.62s total GPU, 2.66s total wall, 360x 
Pass: Batch: 7.261946ms GPU, 2.61s total GPU, 2.61s total wall, 360x
Run:  [299/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.493705ms GPU, 6.510278ms CPU, 2.30s total GPU, 2.33s total wall, 354x 
Pass: Batch: 6.486866ms GPU, 2.30s total GPU, 2.30s total wall, 354x
Run:  [300/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.197164ms GPU, 8.213804ms CPU, 3.59s total GPU, 3.65s total wall, 438x 
Pass: Batch: 8.194247ms GPU, 3.59s total GPU, 3.59s total wall, 438x
Run:  [301/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.453275ms GPU, 8.469862ms CPU, 2.89s total GPU, 2.93s total wall, 342x 
Pass: Batch: 8.449090ms GPU, 2.89s total GPU, 2.89s total wall, 342x
Run:  [302/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 21.050854ms GPU, 21.067813ms CPU, 11.33s total GPU, 11.40s total wall, 538x 
Pass: Batch: 21.036566ms GPU, 11.32s total GPU, 11.32s total wall, 538x
Run:  [303/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 25.885346ms GPU, 25.902409ms CPU, 14.94s total GPU, 15.01s total wall, 577x 
Pass: Batch: 25.871627ms GPU, 14.93s total GPU, 14.93s total wall, 577x
Run:  [304/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.894442ms GPU, 8.911044ms CPU, 3.34s total GPU, 3.38s total wall, 376x 
Pass: Batch: 8.891615ms GPU, 3.34s total GPU, 3.34s total wall, 376x
Run:  [305/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.996861ms GPU, 9.013402ms CPU, 3.27s total GPU, 3.31s total wall, 364x 
Pass: Batch: 8.993539ms GPU, 3.27s total GPU, 3.27s total wall, 364x
Run:  [306/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.864067ms GPU, 10.880700ms CPU, 4.80s total GPU, 4.86s total wall, 442x 
Pass: Batch: 10.859729ms GPU, 4.80s total GPU, 4.80s total wall, 442x
Run:  [307/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.488686ms GPU, 11.505383ms CPU, 5.91s total GPU, 5.97s total wall, 514x 
Pass: Batch: 11.484817ms GPU, 5.90s total GPU, 5.90s total wall, 514x
Run:  [308/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.785624ms GPU, 14.802252ms CPU, 12.80s total GPU, 12.91s total wall, 866x 
Pass: Batch: 14.785637ms GPU, 12.80s total GPU, 12.80s total wall, 866x
Run:  [309/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.529387ms GPU, 12.545957ms CPU, 7.22s total GPU, 7.29s total wall, 576x 
Pass: Batch: 12.521131ms GPU, 7.21s total GPU, 7.21s total wall, 576x
Run:  [310/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 71.629400ms GPU, 71.647244ms CPU, 15.04s total GPU, 15.07s total wall, 210x 
Pass: Batch: 71.612777ms GPU, 15.04s total GPU, 15.04s total wall, 210x
Run:  [311/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 39.396104ms GPU, 39.413459ms CPU, 14.97s total GPU, 15.02s total wall, 380x 
Pass: Batch: 39.370733ms GPU, 14.96s total GPU, 14.96s total wall, 380x
Run:  [312/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.710729ms GPU, 2.727228ms CPU, 1.05s total GPU, 1.09s total wall, 386x 
Pass: Batch: 2.707101ms GPU, 1.04s total GPU, 1.04s total wall, 386x
Run:  [313/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.836749ms GPU, 2.853252ms CPU, 1.13s total GPU, 1.18s total wall, 400x 
Pass: Batch: 2.834155ms GPU, 1.13s total GPU, 1.13s total wall, 400x
Run:  [314/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.912883ms GPU, 2.929296ms CPU, 1.00s total GPU, 1.05s total wall, 344x 
Pass: Batch: 2.911533ms GPU, 1.00s total GPU, 1.00s total wall, 344x
Run:  [315/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.313386ms GPU, 3.329852ms CPU, 1.29s total GPU, 1.33s total wall, 388x 
Pass: Batch: 3.312020ms GPU, 1.29s total GPU, 1.29s total wall, 388x
Run:  [316/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.835727ms GPU, 1.852152ms CPU, 0.58s total GPU, 0.62s total wall, 318x 
Pass: Batch: 1.834628ms GPU, 0.58s total GPU, 0.58s total wall, 318x
Run:  [317/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.949325ms GPU, 1.965742ms CPU, 0.87s total GPU, 0.93s total wall, 448x 
Pass: Batch: 1.949456ms GPU, 0.87s total GPU, 0.87s total wall, 448x
Run:  [318/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.916543ms GPU, 1.932939ms CPU, 0.60s total GPU, 0.64s total wall, 314x 
Pass: Batch: 1.916488ms GPU, 0.60s total GPU, 0.60s total wall, 314x
Run:  [319/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.084625ms GPU, 2.101012ms CPU, 0.69s total GPU, 0.73s total wall, 330x 
Pass: Batch: 2.084135ms GPU, 0.69s total GPU, 0.69s total wall, 330x
Run:  [320/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.915397ms GPU, 1.931942ms CPU, 0.67s total GPU, 0.71s total wall, 350x 
Pass: Batch: 1.914204ms GPU, 0.67s total GPU, 0.67s total wall, 350x
Run:  [321/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.832286ms GPU, 1.848507ms CPU, 0.62s total GPU, 0.66s total wall, 338x 
Pass: Batch: 1.831151ms GPU, 0.62s total GPU, 0.62s total wall, 338x
Run:  [322/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.539700ms GPU, 2.556050ms CPU, 1.22s total GPU, 1.28s total wall, 482x 
Pass: Batch: 2.536888ms GPU, 1.22s total GPU, 1.22s total wall, 482x
Run:  [323/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.693682ms GPU, 2.710029ms CPU, 1.15s total GPU, 1.21s total wall, 428x 
Pass: Batch: 2.691287ms GPU, 1.15s total GPU, 1.15s total wall, 428x
Run:  [324/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.952669ms GPU, 1.968999ms CPU, 0.65s total GPU, 0.69s total wall, 332x 
Pass: Batch: 1.950667ms GPU, 0.65s total GPU, 0.65s total wall, 332x
Run:  [325/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.040468ms GPU, 2.056777ms CPU, 0.72s total GPU, 0.77s total wall, 354x 
Pass: Batch: 2.039614ms GPU, 0.72s total GPU, 0.72s total wall, 354x
Run:  [326/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.872649ms GPU, 2.889141ms CPU, 1.53s total GPU, 1.60s total wall, 532x 
Pass: Batch: 2.870561ms GPU, 1.53s total GPU, 1.53s total wall, 532x
Run:  [327/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.443930ms GPU, 2.460443ms CPU, 1.51s total GPU, 1.59s total wall, 618x 
Pass: Batch: 2.440903ms GPU, 1.51s total GPU, 1.51s total wall, 618x
Run:  [328/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.564159ms GPU, 2.580532ms CPU, 1.25s total GPU, 1.32s total wall, 488x 
Pass: Batch: 2.563108ms GPU, 1.25s total GPU, 1.25s total wall, 488x
Run:  [329/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.937153ms GPU, 4.953453ms CPU, 1.76s total GPU, 1.80s total wall, 356x 
Pass: Batch: 4.935185ms GPU, 1.76s total GPU, 1.76s total wall, 356x
Run:  [330/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.550376ms GPU, 4.566773ms CPU, 3.70s total GPU, 3.80s total wall, 814x 
Pass: Batch: 4.548225ms GPU, 3.70s total GPU, 3.70s total wall, 814x
Run:  [331/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.026374ms GPU, 7.042717ms CPU, 4.72s total GPU, 4.80s total wall, 672x 
Pass: Batch: 7.020486ms GPU, 4.72s total GPU, 4.72s total wall, 672x
Run:  [332/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.465502ms GPU, 1.481697ms CPU, 0.55s total GPU, 0.59s total wall, 374x 
Pass: Batch: 1.463485ms GPU, 0.55s total GPU, 0.55s total wall, 374x
Run:  [333/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.229234ms GPU, 1.245569ms CPU, 0.58s total GPU, 0.63s total wall, 468x 
Pass: Batch: 1.225356ms GPU, 0.57s total GPU, 0.57s total wall, 468x
Run:  [334/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.509925ms GPU, 1.526175ms CPU, 0.54s total GPU, 0.58s total wall, 356x 
Pass: Batch: 1.506062ms GPU, 0.54s total GPU, 0.54s total wall, 356x
Run:  [335/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.196032ms GPU, 1.212607ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.193096ms GPU, 0.52s total GPU, 0.52s total wall, 438x
Run:  [336/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.538150ms GPU, 1.554375ms CPU, 0.47s total GPU, 0.51s total wall, 308x 
Pass: Batch: 1.534643ms GPU, 0.52s total GPU, 0.52s total wall, 341x
Run:  [337/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.393466ms GPU, 1.409742ms CPU, 0.50s total GPU, 0.54s total wall, 358x 
Pass: Batch: 1.389940ms GPU, 0.52s total GPU, 0.52s total wall, 377x
Run:  [338/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.571087ms GPU, 1.587249ms CPU, 0.48s total GPU, 0.52s total wall, 308x 
Pass: Batch: 1.567318ms GPU, 0.52s total GPU, 0.52s total wall, 334x
Run:  [339/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.706321ms GPU, 1.722593ms CPU, 0.62s total GPU, 0.66s total wall, 366x 
Pass: Batch: 1.702744ms GPU, 0.62s total GPU, 0.62s total wall, 366x
Run:  [340/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.850814ms GPU, 1.867089ms CPU, 0.73s total GPU, 0.78s total wall, 396x 
Pass: Batch: 1.847428ms GPU, 0.73s total GPU, 0.73s total wall, 396x
Run:  [341/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.458037ms GPU, 1.474388ms CPU, 0.48s total GPU, 0.52s total wall, 332x 
Pass: Batch: 1.454211ms GPU, 0.52s total GPU, 0.52s total wall, 360x
Run:  [342/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.659544ms GPU, 1.675989ms CPU, 0.56s total GPU, 0.60s total wall, 340x 
Pass: Batch: 1.656043ms GPU, 0.56s total GPU, 0.56s total wall, 340x
Run:  [343/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.495747ms GPU, 1.512091ms CPU, 0.67s total GPU, 0.72s total wall, 446x 
Pass: Batch: 1.493610ms GPU, 0.67s total GPU, 0.67s total wall, 446x
Run:  [344/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.430534ms GPU, 2.446796ms CPU, 1.03s total GPU, 1.08s total wall, 422x 
Pass: Batch: 2.429076ms GPU, 1.03s total GPU, 1.03s total wall, 422x
Run:  [345/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.802919ms GPU, 2.819369ms CPU, 0.99s total GPU, 1.04s total wall, 354x 
Pass: Batch: 2.802248ms GPU, 0.99s total GPU, 0.99s total wall, 354x
Run:  [346/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.126326ms GPU, 4.143053ms CPU, 1.76s total GPU, 1.81s total wall, 426x 
Pass: Batch: 4.122013ms GPU, 1.76s total GPU, 1.76s total wall, 426x
Run:  [347/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.739582ms GPU, 4.756005ms CPU, 1.57s total GPU, 1.62s total wall, 332x 
Pass: Batch: 4.738751ms GPU, 1.57s total GPU, 1.57s total wall, 332x
Run:  [348/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.387707ms GPU, 4.404023ms CPU, 1.76s total GPU, 1.81s total wall, 402x 
Pass: Batch: 4.387193ms GPU, 1.76s total GPU, 1.76s total wall, 402x
Run:  [349/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.010913ms GPU, 3.027357ms CPU, 1.26s total GPU, 1.32s total wall, 420x 
Pass: Batch: 3.009431ms GPU, 1.26s total GPU, 1.26s total wall, 420x
Run:  [350/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.206060ms GPU, 3.222557ms CPU, 1.57s total GPU, 1.62s total wall, 490x 
Pass: Batch: 3.203659ms GPU, 1.57s total GPU, 1.57s total wall, 490x
Run:  [351/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.628287ms GPU, 2.644580ms CPU, 0.86s total GPU, 0.90s total wall, 326x 
Pass: Batch: 2.627157ms GPU, 0.86s total GPU, 0.86s total wall, 326x
Run:  [352/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.213414ms GPU, 4.229729ms CPU, 2.02s total GPU, 2.07s total wall, 480x 
Pass: Batch: 4.206259ms GPU, 2.02s total GPU, 2.02s total wall, 480x
Run:  [353/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.427887ms GPU, 4.444294ms CPU, 1.72s total GPU, 1.76s total wall, 388x 
Pass: Batch: 4.422796ms GPU, 1.72s total GPU, 1.72s total wall, 388x
Run:  [354/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.420589ms GPU, 3.437008ms CPU, 1.33s total GPU, 1.39s total wall, 390x 
Pass: Batch: 3.416019ms GPU, 1.33s total GPU, 1.33s total wall, 390x
Run:  [355/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.394856ms GPU, 4.411142ms CPU, 1.63s total GPU, 1.68s total wall, 372x 
Pass: Batch: 4.391102ms GPU, 1.63s total GPU, 1.63s total wall, 372x
Run:  [356/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.735816ms GPU, 8.752384ms CPU, 4.23s total GPU, 4.29s total wall, 484x 
Pass: Batch: 8.733831ms GPU, 4.23s total GPU, 4.23s total wall, 484x
Run:  [357/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.729842ms GPU, 4.746256ms CPU, 2.44s total GPU, 2.51s total wall, 516x 
Pass: Batch: 4.727935ms GPU, 2.44s total GPU, 2.44s total wall, 516x
Run:  [358/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.201295ms GPU, 2.217698ms CPU, 0.67s total GPU, 0.71s total wall, 306x 
Pass: Batch: 2.198755ms GPU, 0.67s total GPU, 0.67s total wall, 306x
Run:  [359/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.452757ms GPU, 2.469029ms CPU, 1.25s total GPU, 1.31s total wall, 510x 
Pass: Batch: 2.449368ms GPU, 1.25s total GPU, 1.25s total wall, 510x
Run:  [360/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.756984ms GPU, 2.773303ms CPU, 0.95s total GPU, 0.99s total wall, 346x 
Pass: Batch: 2.755075ms GPU, 0.95s total GPU, 0.95s total wall, 346x
Run:  [361/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.212489ms GPU, 3.228797ms CPU, 1.08s total GPU, 1.12s total wall, 336x 
Pass: Batch: 3.208936ms GPU, 1.08s total GPU, 1.08s total wall, 336x
Run:  [362/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.013826ms GPU, 4.030321ms CPU, 1.96s total GPU, 2.02s total wall, 488x 
Pass: Batch: 4.012013ms GPU, 1.96s total GPU, 1.96s total wall, 488x
Run:  [363/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.099531ms GPU, 4.115955ms CPU, 1.52s total GPU, 1.57s total wall, 370x 
Pass: Batch: 4.097005ms GPU, 1.52s total GPU, 1.52s total wall, 370x
Run:  [364/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 26.157709ms GPU, 26.174317ms CPU, 12.45s total GPU, 12.50s total wall, 476x 
Pass: Batch: 26.155437ms GPU, 12.45s total GPU, 12.45s total wall, 476x
Run:  [365/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 15.627202ms GPU, 15.643787ms CPU, 9.16s total GPU, 9.23s total wall, 586x 
Pass: Batch: 15.624788ms GPU, 9.16s total GPU, 9.16s total wall, 586x
Run:  [366/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.662037ms GPU, 3.678700ms CPU, 1.45s total GPU, 1.50s total wall, 396x 
Pass: Batch: 3.660518ms GPU, 1.45s total GPU, 1.45s total wall, 396x
Run:  [367/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.895414ms GPU, 3.911928ms CPU, 1.78s total GPU, 1.84s total wall, 458x 
Pass: Batch: 3.896508ms GPU, 1.78s total GPU, 1.78s total wall, 458x
Run:  [368/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.976419ms GPU, 3.992938ms CPU, 2.23s total GPU, 2.29s total wall, 560x 
Pass: Batch: 3.975506ms GPU, 2.23s total GPU, 2.23s total wall, 560x
Run:  [369/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.978794ms GPU, 5.995297ms CPU, 2.04s total GPU, 2.09s total wall, 342x 
Pass: Batch: 5.974812ms GPU, 2.04s total GPU, 2.04s total wall, 342x
Run:  [370/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.093836ms GPU, 2.110221ms CPU, 0.78s total GPU, 0.82s total wall, 372x 
Pass: Batch: 2.090724ms GPU, 0.78s total GPU, 0.78s total wall, 372x
Run:  [371/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.230539ms GPU, 2.246708ms CPU, 0.79s total GPU, 0.84s total wall, 356x 
Pass: Batch: 2.227804ms GPU, 0.79s total GPU, 0.79s total wall, 356x
Run:  [372/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.179079ms GPU, 2.195425ms CPU, 0.71s total GPU, 0.74s total wall, 324x 
Pass: Batch: 2.176281ms GPU, 0.71s total GPU, 0.71s total wall, 324x
Run:  [373/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.582977ms GPU, 2.599541ms CPU, 0.97s total GPU, 1.01s total wall, 374x 
Pass: Batch: 2.579067ms GPU, 0.96s total GPU, 0.96s total wall, 374x
Run:  [374/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.265770ms GPU, 2.282298ms CPU, 1.14s total GPU, 1.21s total wall, 504x 
Pass: Batch: 2.261575ms GPU, 1.14s total GPU, 1.14s total wall, 504x
Run:  [375/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.227203ms GPU, 2.243576ms CPU, 0.74s total GPU, 0.79s total wall, 334x 
Pass: Batch: 2.223466ms GPU, 0.74s total GPU, 0.74s total wall, 334x
Run:  [376/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.149663ms GPU, 3.166032ms CPU, 1.20s total GPU, 1.25s total wall, 382x 
Pass: Batch: 3.147615ms GPU, 1.20s total GPU, 1.20s total wall, 382x
Run:  [377/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.360570ms GPU, 3.377026ms CPU, 1.58s total GPU, 1.64s total wall, 470x 
Pass: Batch: 3.356245ms GPU, 1.58s total GPU, 1.58s total wall, 470x
Run:  [378/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.238444ms GPU, 2.254836ms CPU, 0.95s total GPU, 1.00s total wall, 424x 
Pass: Batch: 2.233173ms GPU, 0.95s total GPU, 0.95s total wall, 424x
Run:  [379/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.234753ms GPU, 2.250968ms CPU, 1.12s total GPU, 1.18s total wall, 500x 
Pass: Batch: 2.230348ms GPU, 1.12s total GPU, 1.12s total wall, 500x
Run:  [380/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.291035ms GPU, 3.307578ms CPU, 1.69s total GPU, 1.76s total wall, 514x 
Pass: Batch: 3.283845ms GPU, 1.69s total GPU, 1.69s total wall, 514x
Run:  [381/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.939800ms GPU, 2.956346ms CPU, 1.22s total GPU, 1.27s total wall, 414x 
Pass: Batch: 2.937154ms GPU, 1.22s total GPU, 1.22s total wall, 414x
Run:  [382/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.108060ms GPU, 3.124615ms CPU, 1.75s total GPU, 1.82s total wall, 562x 
Pass: Batch: 3.104968ms GPU, 1.74s total GPU, 1.75s total wall, 562x
Run:  [383/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.439457ms GPU, 5.455800ms CPU, 2.90s total GPU, 2.96s total wall, 534x 
Pass: Batch: 5.435726ms GPU, 2.90s total GPU, 2.90s total wall, 534x
Run:  [384/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.959761ms GPU, 5.976015ms CPU, 1.87s total GPU, 1.91s total wall, 314x 
Pass: Batch: 5.956494ms GPU, 1.87s total GPU, 1.87s total wall, 314x
Run:  [385/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.745485ms GPU, 8.762009ms CPU, 5.28s total GPU, 5.35s total wall, 604x 
Pass: Batch: 8.743343ms GPU, 5.28s total GPU, 5.28s total wall, 604x
Run:  [386/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.640736ms GPU, 1.657012ms CPU, 0.55s total GPU, 0.58s total wall, 334x 
Pass: Batch: 1.638360ms GPU, 0.55s total GPU, 0.55s total wall, 334x
Run:  [387/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.302976ms GPU, 1.319205ms CPU, 0.39s total GPU, 0.42s total wall, 300x 
Pass: Batch: 1.299540ms GPU, 0.52s total GPU, 0.52s total wall, 402x
Run:  [388/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.590067ms GPU, 1.606406ms CPU, 0.68s total GPU, 0.73s total wall, 430x 
Pass: Batch: 1.586431ms GPU, 0.68s total GPU, 0.68s total wall, 430x
Run:  [389/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.459065ms GPU, 1.475306ms CPU, 0.46s total GPU, 0.50s total wall, 318x 
Pass: Batch: 1.455894ms GPU, 0.52s total GPU, 0.52s total wall, 359x
Run:  [390/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.740773ms GPU, 1.757163ms CPU, 0.54s total GPU, 0.57s total wall, 310x 
Pass: Batch: 1.737655ms GPU, 0.54s total GPU, 0.54s total wall, 310x
Run:  [391/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.677959ms GPU, 1.694177ms CPU, 0.52s total GPU, 0.55s total wall, 310x 
Pass: Batch: 1.674693ms GPU, 0.52s total GPU, 0.52s total wall, 312x
Run:  [392/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.880551ms GPU, 1.896851ms CPU, 0.58s total GPU, 0.61s total wall, 306x 
Pass: Batch: 1.877407ms GPU, 0.57s total GPU, 0.57s total wall, 306x
Run:  [393/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.985036ms GPU, 2.001366ms CPU, 0.66s total GPU, 0.70s total wall, 334x 
Pass: Batch: 1.981461ms GPU, 0.66s total GPU, 0.66s total wall, 334x
Run:  [394/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.180989ms GPU, 2.197289ms CPU, 0.88s total GPU, 0.92s total wall, 404x 
Pass: Batch: 2.177511ms GPU, 0.88s total GPU, 0.88s total wall, 404x
Run:  [395/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.923399ms GPU, 1.939609ms CPU, 0.61s total GPU, 0.64s total wall, 318x 
Pass: Batch: 1.919813ms GPU, 0.61s total GPU, 0.61s total wall, 318x
Run:  [396/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.130920ms GPU, 2.147146ms CPU, 1.06s total GPU, 1.11s total wall, 498x 
Pass: Batch: 2.127113ms GPU, 1.06s total GPU, 1.06s total wall, 498x
Run:  [397/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.767346ms GPU, 3.783815ms CPU, 1.39s total GPU, 1.43s total wall, 368x 
Pass: Batch: 3.763509ms GPU, 1.38s total GPU, 1.39s total wall, 368x
Run:  [398/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.767224ms GPU, 2.783857ms CPU, 1.02s total GPU, 1.06s total wall, 368x 
Pass: Batch: 2.763409ms GPU, 1.02s total GPU, 1.02s total wall, 368x
Run:  [399/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.515207ms GPU, 3.531766ms CPU, 1.86s total GPU, 1.92s total wall, 528x 
Pass: Batch: 3.511501ms GPU, 1.85s total GPU, 1.85s total wall, 528x
Run:  [400/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.898732ms GPU, 4.915320ms CPU, 2.33s total GPU, 2.39s total wall, 476x 
Pass: Batch: 4.892065ms GPU, 2.33s total GPU, 2.33s total wall, 476x
Run:  [401/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.489276ms GPU, 5.505684ms CPU, 1.91s total GPU, 1.96s total wall, 348x 
Pass: Batch: 5.482346ms GPU, 1.91s total GPU, 1.91s total wall, 348x
Run:  [402/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.461341ms GPU, 4.477759ms CPU, 1.62s total GPU, 1.66s total wall, 362x 
Pass: Batch: 4.457673ms GPU, 1.61s total GPU, 1.61s total wall, 362x
Run:  [403/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.601569ms GPU, 6.618083ms CPU, 4.05s total GPU, 4.13s total wall, 614x 
Pass: Batch: 6.597067ms GPU, 4.05s total GPU, 4.05s total wall, 614x
Run:  [404/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.134330ms GPU, 7.151088ms CPU, 3.47s total GPU, 3.52s total wall, 486x 
Pass: Batch: 7.129927ms GPU, 3.47s total GPU, 3.47s total wall, 486x
Run:  [405/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.532408ms GPU, 9.548863ms CPU, 4.84s total GPU, 4.91s total wall, 508x 
Pass: Batch: 9.530038ms GPU, 4.84s total GPU, 4.84s total wall, 508x
Run:  [406/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.263439ms GPU, 7.279986ms CPU, 2.88s total GPU, 2.92s total wall, 396x 
Pass: Batch: 7.259418ms GPU, 2.87s total GPU, 2.87s total wall, 396x
Run:  [407/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.498251ms GPU, 6.513014ms CPU, 2.46s total GPU, 2.49s total wall, 378x 
Pass: Batch: 6.493100ms GPU, 2.45s total GPU, 2.45s total wall, 378x
Run:  [408/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.200912ms GPU, 8.215816ms CPU, 3.31s total GPU, 3.36s total wall, 404x 
Pass: Batch: 8.197832ms GPU, 3.31s total GPU, 3.31s total wall, 404x
Run:  [409/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.464589ms GPU, 8.481025ms CPU, 3.08s total GPU, 3.12s total wall, 364x 
Pass: Batch: 8.459661ms GPU, 3.08s total GPU, 3.08s total wall, 364x
Run:  [410/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 21.116546ms GPU, 21.133518ms CPU, 12.59s total GPU, 12.66s total wall, 596x 
Pass: Batch: 21.109021ms GPU, 12.58s total GPU, 12.58s total wall, 596x
Run:  [411/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 25.854414ms GPU, 25.871424ms CPU, 14.94s total GPU, 15.02s total wall, 578x 
Pass: Batch: 25.833352ms GPU, 14.93s total GPU, 14.93s total wall, 578x
Run:  [412/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.900344ms GPU, 8.916734ms CPU, 3.01s total GPU, 3.04s total wall, 338x 
Pass: Batch: 8.897436ms GPU, 3.01s total GPU, 3.01s total wall, 338x
Run:  [413/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.995246ms GPU, 9.011715ms CPU, 3.20s total GPU, 3.24s total wall, 356x 
Pass: Batch: 8.991767ms GPU, 3.20s total GPU, 3.20s total wall, 356x
Run:  [414/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.874131ms GPU, 10.890711ms CPU, 4.28s total GPU, 4.34s total wall, 394x 
Pass: Batch: 10.865498ms GPU, 4.28s total GPU, 4.28s total wall, 394x
Run:  [415/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.470970ms GPU, 11.487474ms CPU, 6.91s total GPU, 6.99s total wall, 602x 
Pass: Batch: 11.469383ms GPU, 6.90s total GPU, 6.90s total wall, 602x
Run:  [416/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.795338ms GPU, 14.811955ms CPU, 9.74s total GPU, 9.82s total wall, 658x 
Pass: Batch: 14.786843ms GPU, 9.73s total GPU, 9.73s total wall, 658x
Run:  [417/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.563494ms GPU, 12.580250ms CPU, 7.39s total GPU, 7.47s total wall, 588x 
Pass: Batch: 12.559447ms GPU, 7.38s total GPU, 7.39s total wall, 588x
Run:  [418/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 71.630326ms GPU, 71.648435ms CPU, 15.04s total GPU, 15.07s total wall, 210x 
Pass: Batch: 71.614903ms GPU, 15.04s total GPU, 15.04s total wall, 210x
Run:  [419/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 39.364469ms GPU, 39.381508ms CPU, 14.96s total GPU, 15.01s total wall, 380x 
Pass: Batch: 39.337671ms GPU, 14.95s total GPU, 14.95s total wall, 380x
Run:  [420/527] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.651062ms GPU, 5.667461ms CPU, 2.81s total GPU, 2.87s total wall, 498x 
Pass: Batch: 5.648551ms GPU, 2.81s total GPU, 2.81s total wall, 498x
Run:  [421/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.041971ms GPU, 6.058269ms CPU, 1.98s total GPU, 2.02s total wall, 328x 
Pass: Batch: 6.038709ms GPU, 1.98s total GPU, 1.98s total wall, 328x
Run:  [422/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.041321ms GPU, 6.057731ms CPU, 1.91s total GPU, 1.94s total wall, 316x 
Pass: Batch: 6.039257ms GPU, 1.91s total GPU, 1.91s total wall, 316x
Run:  [423/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.904368ms GPU, 9.920654ms CPU, 3.03s total GPU, 3.06s total wall, 306x 
Pass: Batch: 9.901882ms GPU, 3.03s total GPU, 3.03s total wall, 306x
Run:  [424/527] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.083705ms GPU, 3.100047ms CPU, 1.05s total GPU, 1.08s total wall, 340x 
Pass: Batch: 3.080942ms GPU, 1.05s total GPU, 1.05s total wall, 340x
Run:  [425/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.276992ms GPU, 3.293316ms CPU, 1.85s total GPU, 1.91s total wall, 566x 
Pass: Batch: 3.274113ms GPU, 1.85s total GPU, 1.85s total wall, 566x
Run:  [426/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.468787ms GPU, 3.485163ms CPU, 1.09s total GPU, 1.12s total wall, 314x 
Pass: Batch: 3.466061ms GPU, 1.09s total GPU, 1.09s total wall, 314x
Run:  [427/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.807035ms GPU, 3.823263ms CPU, 1.36s total GPU, 1.39s total wall, 356x 
Pass: Batch: 3.804462ms GPU, 1.35s total GPU, 1.35s total wall, 356x
Run:  [428/527] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.752797ms GPU, 3.769106ms CPU, 2.14s total GPU, 2.20s total wall, 570x 
Pass: Batch: 3.750246ms GPU, 2.14s total GPU, 2.14s total wall, 570x
Run:  [429/527] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.753039ms GPU, 3.769318ms CPU, 1.21s total GPU, 1.24s total wall, 322x 
Pass: Batch: 3.750591ms GPU, 1.21s total GPU, 1.21s total wall, 322x
Run:  [430/527] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.160968ms GPU, 5.177226ms CPU, 1.60s total GPU, 1.63s total wall, 310x 
Pass: Batch: 5.158119ms GPU, 1.60s total GPU, 1.60s total wall, 310x
Run:  [431/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.962296ms GPU, 4.978647ms CPU, 1.52s total GPU, 1.55s total wall, 306x 
Pass: Batch: 4.959737ms GPU, 1.52s total GPU, 1.52s total wall, 306x
Run:  [432/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.579005ms GPU, 3.595427ms CPU, 1.75s total GPU, 1.80s total wall, 488x 
Pass: Batch: 3.576394ms GPU, 1.75s total GPU, 1.75s total wall, 488x
Run:  [433/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.213604ms GPU, 3.229960ms CPU, 1.03s total GPU, 1.06s total wall, 320x 
Pass: Batch: 3.210826ms GPU, 1.03s total GPU, 1.03s total wall, 320x
Run:  [434/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.156901ms GPU, 5.173236ms CPU, 1.56s total GPU, 1.59s total wall, 302x 
Pass: Batch: 5.154325ms GPU, 1.56s total GPU, 1.56s total wall, 302x
Run:  [435/527] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.797900ms GPU, 4.814164ms CPU, 1.60s total GPU, 1.64s total wall, 334x 
Pass: Batch: 4.795377ms GPU, 1.60s total GPU, 1.60s total wall, 334x
Run:  [436/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.980362ms GPU, 6.996879ms CPU, 2.67s total GPU, 2.71s total wall, 382x 
Pass: Batch: 6.977684ms GPU, 2.67s total GPU, 2.67s total wall, 382x
Run:  [437/527] bench_math [Device=0 Op=asin Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.129068ms GPU, 8.145480ms CPU, 2.98s total GPU, 3.01s total wall, 366x 
Pass: Batch: 8.127021ms GPU, 2.97s total GPU, 2.97s total wall, 366x
Run:  [438/527] bench_math [Device=0 Op=acos Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.886111ms GPU, 8.900982ms CPU, 3.09s total GPU, 3.13s total wall, 348x 
Pass: Batch: 8.884156ms GPU, 3.09s total GPU, 3.09s total wall, 348x
Run:  [439/527] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.035079ms GPU, 16.049956ms CPU, 5.10s total GPU, 5.13s total wall, 318x 
Pass: Batch: 16.031638ms GPU, 5.10s total GPU, 5.10s total wall, 318x
Run:  [440/527] bench_math [Device=0 Op=powi Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.231728ms GPU, 16.246551ms CPU, 5.16s total GPU, 5.19s total wall, 318x 
Pass: Batch: 16.229225ms GPU, 5.16s total GPU, 5.16s total wall, 318x
Run:  [441/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.579552ms GPU, 2.594300ms CPU, 1.22s total GPU, 1.27s total wall, 474x 
Pass: Batch: 2.577144ms GPU, 1.22s total GPU, 1.22s total wall, 474x
Run:  [442/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.148031ms GPU, 3.162757ms CPU, 1.12s total GPU, 1.16s total wall, 356x 
Pass: Batch: 3.145863ms GPU, 1.12s total GPU, 1.12s total wall, 356x
Run:  [443/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.851918ms GPU, 2.866546ms CPU, 0.86s total GPU, 0.89s total wall, 300x 
Pass: Batch: 2.849604ms GPU, 0.85s total GPU, 0.85s total wall, 300x
Run:  [444/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.262933ms GPU, 2.277611ms CPU, 1.30s total GPU, 1.36s total wall, 576x 
Pass: Batch: 2.261147ms GPU, 1.30s total GPU, 1.30s total wall, 576x
Run:  [445/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.195645ms GPU, 4.210307ms CPU, 1.49s total GPU, 1.53s total wall, 356x 
Pass: Batch: 4.193648ms GPU, 1.49s total GPU, 1.49s total wall, 356x
Run:  [446/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.956025ms GPU, 4.970756ms CPU, 2.34s total GPU, 2.39s total wall, 472x 
Pass: Batch: 4.953993ms GPU, 2.34s total GPU, 2.34s total wall, 472x
Run:  [447/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.218855ms GPU, 4.233545ms CPU, 1.88s total GPU, 1.93s total wall, 446x 
Pass: Batch: 4.215273ms GPU, 1.88s total GPU, 1.88s total wall, 446x
Run:  [448/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.981451ms GPU, 4.996175ms CPU, 1.81s total GPU, 1.85s total wall, 364x 
Pass: Batch: 4.978516ms GPU, 1.81s total GPU, 1.81s total wall, 364x
Run:  [449/527] bench_math [Device=0 Op=norm Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.859406ms GPU, 5.874144ms CPU, 2.36s total GPU, 2.40s total wall, 402x 
Pass: Batch: 5.857517ms GPU, 2.35s total GPU, 2.35s total wall, 402x
Run:  [450/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.468321ms GPU, 5.483056ms CPU, 1.84s total GPU, 1.87s total wall, 336x 
Pass: Batch: 5.466264ms GPU, 1.84s total GPU, 1.84s total wall, 336x
Run:  [451/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.905919ms GPU, 1.920586ms CPU, 0.74s total GPU, 0.78s total wall, 390x 
Pass: Batch: 1.903033ms GPU, 0.74s total GPU, 0.74s total wall, 390x
Run:  [452/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.991885ms GPU, 4.006590ms CPU, 1.29s total GPU, 1.32s total wall, 322x 
Pass: Batch: 3.989628ms GPU, 1.28s total GPU, 1.28s total wall, 322x
Run:  [453/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.190418ms GPU, 7.205193ms CPU, 2.85s total GPU, 2.89s total wall, 396x 
Pass: Batch: 7.188591ms GPU, 2.85s total GPU, 2.85s total wall, 396x
Run:  [454/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.317506ms GPU, 12.332405ms CPU, 4.58s total GPU, 4.62s total wall, 372x 
Pass: Batch: 12.315348ms GPU, 4.58s total GPU, 4.58s total wall, 372x
Run:  [455/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.857112ms GPU, 7.871899ms CPU, 3.27s total GPU, 3.31s total wall, 416x 
Pass: Batch: 7.855803ms GPU, 3.27s total GPU, 3.27s total wall, 416x
Run:  [456/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.859225ms GPU, 7.874011ms CPU, 3.57s total GPU, 3.62s total wall, 454x 
Pass: Batch: 7.856503ms GPU, 3.57s total GPU, 3.57s total wall, 454x
Run:  [457/527] bench_math [Device=0 Op=erf Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.741782ms GPU, 8.756619ms CPU, 2.95s total GPU, 2.99s total wall, 338x 
Pass: Batch: 8.739737ms GPU, 2.95s total GPU, 2.95s total wall, 338x
Run:  [458/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.873954ms GPU, 11.888792ms CPU, 5.49s total GPU, 5.53s total wall, 462x 
Pass: Batch: 11.871467ms GPU, 5.48s total GPU, 5.48s total wall, 462x
Run:  [459/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.886368ms GPU, 7.901171ms CPU, 3.20s total GPU, 3.24s total wall, 406x 
Pass: Batch: 7.884308ms GPU, 3.20s total GPU, 3.20s total wall, 406x
Run:  [460/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.494107ms GPU, 9.508907ms CPU, 3.08s total GPU, 3.11s total wall, 324x 
Pass: Batch: 9.491851ms GPU, 3.08s total GPU, 3.08s total wall, 324x
Run:  [461/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.065074ms GPU, 10.079855ms CPU, 4.03s total GPU, 4.07s total wall, 400x 
Pass: Batch: 10.063245ms GPU, 4.03s total GPU, 4.03s total wall, 400x
Run:  [462/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.983044ms GPU, 13.997930ms CPU, 11.41s total GPU, 11.50s total wall, 816x 
Pass: Batch: 13.979766ms GPU, 11.41s total GPU, 11.41s total wall, 816x
Run:  [463/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.838403ms GPU, 10.853198ms CPU, 3.97s total GPU, 4.00s total wall, 366x 
Pass: Batch: 10.835266ms GPU, 3.97s total GPU, 3.97s total wall, 366x
Run:  [464/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.371864ms GPU, 13.386702ms CPU, 5.05s total GPU, 5.09s total wall, 378x 
Pass: Batch: 13.369455ms GPU, 5.05s total GPU, 5.05s total wall, 378x
Run:  [465/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.009245ms GPU, 6.023941ms CPU, 3.56s total GPU, 3.62s total wall, 592x 
Pass: Batch: 6.006587ms GPU, 3.56s total GPU, 3.56s total wall, 592x
Run:  [466/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.852269ms GPU, 3.867028ms CPU, 1.56s total GPU, 1.61s total wall, 406x 
Pass: Batch: 3.849957ms GPU, 1.56s total GPU, 1.56s total wall, 406x
Run:  [467/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.028518ms GPU, 4.043969ms CPU, 1.23s total GPU, 1.26s total wall, 306x 
Pass: Batch: 4.026003ms GPU, 1.23s total GPU, 1.23s total wall, 306x
Run:  [468/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.246342ms GPU, 4.261106ms CPU, 1.42s total GPU, 1.45s total wall, 334x 
Pass: Batch: 4.244747ms GPU, 1.42s total GPU, 1.42s total wall, 334x
Run:  [469/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.245393ms GPU, 4.260154ms CPU, 1.86s total GPU, 1.91s total wall, 438x 
Pass: Batch: 4.243227ms GPU, 1.86s total GPU, 1.86s total wall, 438x
Run:  [470/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.969217ms GPU, 12.984107ms CPU, 5.58s total GPU, 5.62s total wall, 430x 
Pass: Batch: 12.965664ms GPU, 5.58s total GPU, 5.58s total wall, 430x
Run:  [471/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.448379ms GPU, 13.463303ms CPU, 6.89s total GPU, 6.94s total wall, 512x 
Pass: Batch: 13.445832ms GPU, 6.88s total GPU, 6.88s total wall, 512x
Run:  [472/527] bench_math [Device=0 Op=jn Domain=Narrow Method=Native_FP64]
Pass: Cold: 55.228352ms GPU, 55.243970ms CPU, 15.02s total GPU, 15.05s total wall, 272x 
Pass: Batch: 55.228796ms GPU, 15.02s total GPU, 15.02s total wall, 272x
Run:  [473/527] bench_math [Device=0 Op=yn Domain=Narrow Method=Native_FP64]
Pass: Cold: 29.867203ms GPU, 29.882490ms CPU, 9.20s total GPU, 9.23s total wall, 308x 
Pass: Batch: 29.866255ms GPU, 9.20s total GPU, 9.20s total wall, 308x
Run:  [474/527] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 5.868380ms GPU, 5.883118ms CPU, 1.91s total GPU, 1.94s total wall, 326x 
Pass: Batch: 5.865155ms GPU, 1.91s total GPU, 1.91s total wall, 326x
Run:  [475/527] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.249967ms GPU, 6.264700ms CPU, 2.44s total GPU, 2.47s total wall, 390x 
Pass: Batch: 6.247398ms GPU, 2.44s total GPU, 2.44s total wall, 390x
Run:  [476/527] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.250007ms GPU, 6.264692ms CPU, 2.46s total GPU, 2.50s total wall, 394x 
Pass: Batch: 6.247266ms GPU, 2.46s total GPU, 2.46s total wall, 394x
Run:  [477/527] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 10.137582ms GPU, 10.152407ms CPU, 5.66s total GPU, 5.71s total wall, 558x 
Pass: Batch: 10.136783ms GPU, 5.66s total GPU, 5.66s total wall, 558x
Run:  [478/527] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 3.286724ms GPU, 3.301407ms CPU, 0.99s total GPU, 1.01s total wall, 300x 
Pass: Batch: 3.283975ms GPU, 0.99s total GPU, 0.99s total wall, 300x
Run:  [479/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.479489ms GPU, 3.494118ms CPU, 1.37s total GPU, 1.41s total wall, 394x 
Pass: Batch: 3.476298ms GPU, 1.37s total GPU, 1.37s total wall, 394x
Run:  [480/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.668253ms GPU, 3.682957ms CPU, 1.72s total GPU, 1.77s total wall, 470x 
Pass: Batch: 3.665944ms GPU, 1.72s total GPU, 1.72s total wall, 470x
Run:  [481/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 4.401172ms GPU, 4.415951ms CPU, 2.08s total GPU, 2.12s total wall, 472x 
Pass: Batch: 4.399334ms GPU, 2.08s total GPU, 2.08s total wall, 472x
Run:  [482/527] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 4.000178ms GPU, 4.014929ms CPU, 1.86s total GPU, 1.90s total wall, 464x 
Pass: Batch: 3.997914ms GPU, 1.86s total GPU, 1.86s total wall, 464x
Run:  [483/527] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.999182ms GPU, 4.013820ms CPU, 1.50s total GPU, 1.54s total wall, 376x 
Pass: Batch: 3.997004ms GPU, 1.50s total GPU, 1.50s total wall, 376x
Run:  [484/527] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 6.716969ms GPU, 6.731756ms CPU, 2.82s total GPU, 2.86s total wall, 420x 
Pass: Batch: 6.714110ms GPU, 2.82s total GPU, 2.82s total wall, 420x
Run:  [485/527] bench_math [Device=0 Op=sincos Domain=Wide Method=Native_FP64]
Pass: Cold: 5.164963ms GPU, 5.179661ms CPU, 2.00s total GPU, 2.04s total wall, 388x 
Pass: Batch: 5.162306ms GPU, 2.00s total GPU, 2.00s total wall, 388x
Run:  [486/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=Native_FP64]
Pass: Cold: 3.761759ms GPU, 3.776501ms CPU, 1.14s total GPU, 1.16s total wall, 302x 
Pass: Batch: 3.759674ms GPU, 1.14s total GPU, 1.14s total wall, 302x
Run:  [487/527] bench_math [Device=0 Op=cospi Domain=Wide Method=Native_FP64]
Pass: Cold: 3.386634ms GPU, 3.401337ms CPU, 1.06s total GPU, 1.09s total wall, 312x 
Pass: Batch: 3.384691ms GPU, 1.06s total GPU, 1.06s total wall, 312x
Run:  [488/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=Native_FP64]
Pass: Cold: 5.358351ms GPU, 5.373066ms CPU, 2.36s total GPU, 2.40s total wall, 440x 
Pass: Batch: 5.356379ms GPU, 2.36s total GPU, 2.36s total wall, 440x
Run:  [489/527] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.721215ms GPU, 5.735928ms CPU, 2.31s total GPU, 2.35s total wall, 404x 
Pass: Batch: 5.718974ms GPU, 2.31s total GPU, 2.31s total wall, 404x
Run:  [490/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 7.193765ms GPU, 7.208505ms CPU, 2.33s total GPU, 2.36s total wall, 324x 
Pass: Batch: 7.191979ms GPU, 2.33s total GPU, 2.33s total wall, 324x
Run:  [491/527] bench_math [Device=0 Op=asin Domain=Wide Method=Native_FP64]
Pass: Cold: 8.345319ms GPU, 8.360112ms CPU, 3.39s total GPU, 3.43s total wall, 406x 
Pass: Batch: 8.344651ms GPU, 3.39s total GPU, 3.39s total wall, 406x
Run:  [492/527] bench_math [Device=0 Op=acos Domain=Wide Method=Native_FP64]
Pass: Cold: 9.116562ms GPU, 9.131416ms CPU, 3.19s total GPU, 3.22s total wall, 350x 
Pass: Batch: 9.114963ms GPU, 3.19s total GPU, 3.19s total wall, 350x
Run:  [493/527] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 16.242955ms GPU, 16.257847ms CPU, 9.00s total GPU, 9.05s total wall, 554x 
Pass: Batch: 16.244151ms GPU, 9.00s total GPU, 9.00s total wall, 554x
Run:  [494/527] bench_math [Device=0 Op=powi Domain=Wide Method=Native_FP64]
Pass: Cold: 16.437910ms GPU, 16.452857ms CPU, 5.23s total GPU, 5.26s total wall, 318x 
Pass: Batch: 16.438553ms GPU, 5.23s total GPU, 5.23s total wall, 318x
Run:  [495/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.790665ms GPU, 2.805356ms CPU, 1.12s total GPU, 1.16s total wall, 402x 
Pass: Batch: 2.788716ms GPU, 1.12s total GPU, 1.12s total wall, 402x
Run:  [496/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 3.360725ms GPU, 3.375396ms CPU, 1.40s total GPU, 1.44s total wall, 416x 
Pass: Batch: 3.358767ms GPU, 1.40s total GPU, 1.40s total wall, 416x
Run:  [497/527] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 3.057417ms GPU, 3.072268ms CPU, 0.93s total GPU, 0.96s total wall, 304x 
Pass: Batch: 3.055343ms GPU, 0.93s total GPU, 0.93s total wall, 304x
Run:  [498/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.473620ms GPU, 2.488264ms CPU, 1.58s total GPU, 1.64s total wall, 640x 
Pass: Batch: 2.470402ms GPU, 1.58s total GPU, 1.58s total wall, 640x
Run:  [499/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 4.402298ms GPU, 4.417047ms CPU, 1.99s total GPU, 2.03s total wall, 452x 
Pass: Batch: 4.400409ms GPU, 1.99s total GPU, 1.99s total wall, 452x
Run:  [500/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 5.163281ms GPU, 5.178024ms CPU, 2.29s total GPU, 2.33s total wall, 444x 
Pass: Batch: 5.161590ms GPU, 2.29s total GPU, 2.29s total wall, 444x
Run:  [501/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 4.413442ms GPU, 4.428145ms CPU, 3.30s total GPU, 3.37s total wall, 748x 
Pass: Batch: 4.411248ms GPU, 3.30s total GPU, 3.30s total wall, 748x
Run:  [502/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 5.178324ms GPU, 5.193004ms CPU, 1.71s total GPU, 1.74s total wall, 330x 
Pass: Batch: 5.174197ms GPU, 1.71s total GPU, 1.71s total wall, 330x
Run:  [503/527] bench_math [Device=0 Op=norm Domain=Wide Method=Native_FP64]
Pass: Cold: 6.060317ms GPU, 6.075010ms CPU, 2.62s total GPU, 2.66s total wall, 432x 
Pass: Batch: 6.057773ms GPU, 2.62s total GPU, 2.62s total wall, 432x
Run:  [504/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=Native_FP64]
Pass: Cold: 5.671096ms GPU, 5.685786ms CPU, 2.00s total GPU, 2.03s total wall, 352x 
Pass: Batch: 5.669015ms GPU, 2.00s total GPU, 2.00s total wall, 352x
Run:  [505/527] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.707928ms GPU, 7.722699ms CPU, 3.33s total GPU, 3.37s total wall, 432x 
Pass: Batch: 7.705410ms GPU, 3.33s total GPU, 3.33s total wall, 432x
Run:  [506/527] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 4.197384ms GPU, 4.212126ms CPU, 1.46s total GPU, 1.49s total wall, 348x 
Pass: Batch: 4.194036ms GPU, 1.46s total GPU, 1.46s total wall, 348x
Run:  [507/527] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.409507ms GPU, 7.424381ms CPU, 3.29s total GPU, 3.33s total wall, 444x 
Pass: Batch: 7.406717ms GPU, 3.29s total GPU, 3.29s total wall, 444x
Run:  [508/527] bench_math [Device=0 Op=asinh Domain=Wide Method=Native_FP64]
Pass: Cold: 12.532664ms GPU, 12.547613ms CPU, 3.83s total GPU, 3.86s total wall, 306x 
Pass: Batch: 12.531438ms GPU, 3.83s total GPU, 3.83s total wall, 306x
Run:  [509/527] bench_math [Device=0 Op=acosh Domain=Wide Method=Native_FP64]
Pass: Cold: 12.135723ms GPU, 12.150603ms CPU, 6.60s total GPU, 6.65s total wall, 544x 
Pass: Batch: 12.135106ms GPU, 6.60s total GPU, 6.60s total wall, 544x
Run:  [510/527] bench_math [Device=0 Op=atanh Domain=Wide Method=Native_FP64]
Pass: Cold: 8.073692ms GPU, 8.088453ms CPU, 3.46s total GPU, 3.50s total wall, 428x 
Pass: Batch: 8.072405ms GPU, 3.45s total GPU, 3.46s total wall, 428x
Run:  [511/527] bench_math [Device=0 Op=erf Domain=Wide Method=Native_FP64]
Pass: Cold: 8.944129ms GPU, 8.958850ms CPU, 4.26s total GPU, 4.30s total wall, 476x 
Pass: Batch: 8.942368ms GPU, 4.26s total GPU, 4.26s total wall, 476x
Run:  [512/527] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 12.079868ms GPU, 12.094633ms CPU, 4.06s total GPU, 4.09s total wall, 336x 
Pass: Batch: 12.079235ms GPU, 4.06s total GPU, 4.06s total wall, 336x
Run:  [513/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=Native_FP64]
Pass: Cold: 14.503904ms GPU, 14.518749ms CPU, 4.90s total GPU, 4.93s total wall, 338x 
Pass: Batch: 14.502975ms GPU, 4.90s total GPU, 4.90s total wall, 338x
Run:  [514/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 9.699216ms GPU, 9.713973ms CPU, 4.56s total GPU, 4.60s total wall, 470x 
Pass: Batch: 9.698903ms GPU, 4.56s total GPU, 4.56s total wall, 470x
Run:  [515/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=Native_FP64]
Pass: Cold: 10.277434ms GPU, 10.292180ms CPU, 4.09s total GPU, 4.13s total wall, 398x 
Pass: Batch: 10.275693ms GPU, 4.09s total GPU, 4.09s total wall, 398x
Run:  [516/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=Native_FP64]
Pass: Cold: 14.188327ms GPU, 14.203131ms CPU, 4.82s total GPU, 4.86s total wall, 340x 
Pass: Batch: 14.188035ms GPU, 4.82s total GPU, 4.82s total wall, 340x
Run:  [517/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 11.042897ms GPU, 11.057613ms CPU, 5.52s total GPU, 5.57s total wall, 500x 
Pass: Batch: 11.041983ms GPU, 5.52s total GPU, 5.52s total wall, 500x
Run:  [518/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 32.007472ms GPU, 32.022393ms CPU, 10.50s total GPU, 10.53s total wall, 328x 
Pass: Batch: 32.013722ms GPU, 10.50s total GPU, 10.50s total wall, 328x
Run:  [519/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 54.044297ms GPU, 54.059497ms CPU, 15.02s total GPU, 15.05s total wall, 278x 
Pass: Batch: 54.045092ms GPU, 15.02s total GPU, 15.02s total wall, 278x
Run:  [520/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=Native_FP64]
Pass: Cold: 12.467181ms GPU, 12.481928ms CPU, 5.39s total GPU, 5.43s total wall, 432x 
Pass: Batch: 12.466387ms GPU, 5.39s total GPU, 5.39s total wall, 432x
Run:  [521/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=Native_FP64]
Pass: Cold: 12.606410ms GPU, 12.621136ms CPU, 4.03s total GPU, 4.06s total wall, 320x 
Pass: Batch: 12.605898ms GPU, 4.03s total GPU, 4.03s total wall, 320x
Run:  [522/527] bench_math [Device=0 Op=j0 Domain=Wide Method=Native_FP64]
Pass: Cold: 19.667623ms GPU, 19.682452ms CPU, 7.28s total GPU, 7.31s total wall, 370x 
Pass: Batch: 19.667209ms GPU, 7.28s total GPU, 7.28s total wall, 370x
Run:  [523/527] bench_math [Device=0 Op=j1 Domain=Wide Method=Native_FP64]
Pass: Cold: 19.861394ms GPU, 19.876456ms CPU, 6.16s total GPU, 6.19s total wall, 310x 
Pass: Batch: 19.863764ms GPU, 6.16s total GPU, 6.16s total wall, 310x
Run:  [524/527] bench_math [Device=0 Op=y0 Domain=Wide Method=Native_FP64]
Pass: Cold: 27.168774ms GPU, 27.183882ms CPU, 10.43s total GPU, 10.47s total wall, 384x 
Pass: Batch: 27.167132ms GPU, 10.43s total GPU, 10.43s total wall, 384x
Run:  [525/527] bench_math [Device=0 Op=y1 Domain=Wide Method=Native_FP64]
Pass: Cold: 29.666171ms GPU, 29.681337ms CPU, 9.49s total GPU, 9.52s total wall, 320x 
Pass: Batch: 29.663397ms GPU, 9.49s total GPU, 9.49s total wall, 320x
Run:  [526/527] bench_math [Device=0 Op=jn Domain=Wide Method=Native_FP64]
Pass: Cold: 90.540279ms GPU, 90.556245ms CPU, 15.03s total GPU, 15.05s total wall, 166x 
Pass: Batch: 90.554184ms GPU, 15.03s total GPU, 15.03s total wall, 166x
Run:  [527/527] bench_math [Device=0 Op=yn Domain=Wide Method=Native_FP64]
Pass: Cold: 60.700528ms GPU, 60.716256ms CPU, 14.99s total GPU, 15.02s total wall, 247x 
Pass: Batch: 60.707086ms GPU, 14.99s total GPU, 14.99s total wall, 247x
```

# Benchmark Results

## bench_add

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 1182793728 |    178x |   1.455 ms | 0.09% |   1.439 ms | 0.06% | 821.688G |    365x |   1.436 ms | rel 4.54e-15 |
|  CCCL_fp64emu_unp_mid | 1182793728 |    608x |   1.023 ms | 3.50% |   1.007 ms | 0.16% |   1.175T |    608x |   1.002 ms | rel 4.54e-15 |
|     CCCL_fp64emu_high | 1182793728 |    352x |   2.159 ms | 0.10% |   2.144 ms | 0.09% | 551.739G |    352x |   2.139 ms |        0 ULP |
|      CCCL_fp64emu_mid | 1182793728 |    406x |   1.273 ms | 0.17% |   1.258 ms | 0.16% | 940.366G |    415x |   1.253 ms | rel 4.11e-15 |
|             BFP64_58b | 1182793728 |    494x |  61.935 us | 1.38% |  47.099 us | 0.07% |  25.113T |  32892x |  44.287 us |       finite |
|  uFP64_Exact_DualPipe |  887095296 |    384x | 504.603 us | 0.26% | 489.565 us | 0.21% |   1.812T |   1063x | 484.490 us |       finite |
|          Mesa_float64 | 1182793728 |    328x |   2.552 ms | 0.22% |   2.537 ms | 0.22% | 466.178G |    328x |   2.536 ms |        0 ULP |
|             SoftFloat | 1182793728 |    374x |   2.422 ms | 0.13% |   2.407 ms | 0.13% | 491.438G |    374x |   2.405 ms |        0 ULP |
|    uFP64_Exact_Native | 1182793728 |    442x | 962.432 us | 0.19% | 947.603 us | 0.17% |   1.248T |    553x | 944.393 us |        0 ULP |
|           uFP64_Exact | 1182793728 |    308x | 961.301 us | 0.14% | 946.492 us | 0.12% |   1.250T |    553x | 943.211 us |        0 ULP |
|        uFP64_DualPipe | 1182793728 |    500x | 427.868 us | 0.36% | 413.080 us | 0.26% |   2.863T |   1261x | 408.296 us |       finite |
|             uFP64_61b | 1182793728 |    488x | 545.407 us | 0.23% | 530.524 us | 0.20% |   2.229T |    985x | 526.085 us | rel 4.54e-15 |
|              TF72_72b | 1182793728 |    324x |   1.055 ms | 0.70% |   1.040 ms | 0.70% |   1.137T |    503x |   1.042 ms | rel 4.54e-15 |
|      CCCL_fp32mp2_mid | 1182793728 |    452x | 283.098 us | 0.30% | 268.373 us | 0.17% |   4.407T |   1941x | 265.420 us | rel 8.22e-15 |
|              DF64_48b | 1182793728 |    302x | 483.646 us | 0.23% | 468.865 us | 0.18% |   2.523T |   1118x | 466.465 us | rel 2.57e-14 |
|           Native_FP64 | 1182793728 |    358x |   1.569 ms | 0.17% |   1.554 ms | 0.09% | 761.321G |    358x |   1.551 ms |        0 ULP |

## bench_mul

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high | 1182793728 |    412x |   1.004 ms | 0.18% | 989.180 us | 0.16% |   1.196T |    530x | 984.278 us | rel 1.33e-15 |
|  CCCL_fp64emu_unp_mid | 1182793728 |    530x | 533.707 us | 0.24% | 518.838 us | 0.20% |   2.280T |   1005x | 514.228 us | rel 1.78e-15 |
|     CCCL_fp64emu_high | 1182793728 |    354x |   2.083 ms | 0.10% |   2.068 ms | 0.09% | 571.877G |    354x |   2.064 ms |        0 ULP |
|      CCCL_fp64emu_mid | 1182793728 |    312x | 883.277 us | 0.21% | 868.368 us | 0.20% |   1.362T |    603x | 863.548 us | rel 3.09e-14 |
|        BFP64_DualPipe | 1774190592 |     10x | 455.636 us | 0.24% | 440.320 us | 0.00% |   4.029T |   1180x | 437.535 us |       finite |
|             BFP64_58b | 1182793728 |    388x | 371.776 us | 0.34% | 356.894 us | 0.27% |   3.314T |   1453x | 352.464 us |       finite |
|  uFP64_Exact_DualPipe |  887095296 |    148x | 445.308 us | 0.25% | 430.400 us | 0.19% |   2.061T |   1213x | 425.828 us |       finite |
|          Mesa_float64 | 1182793728 |    386x |   2.293 ms | 0.16% |   2.278 ms | 0.16% | 519.147G |    386x |   2.277 ms |        0 ULP |
|             SoftFloat | 1182793728 |    572x |   2.149 ms | 0.09% |   2.134 ms | 0.09% | 554.222G |    572x |   2.131 ms |        0 ULP |
|    uFP64_Exact_Native | 1182793728 |    328x | 870.052 us | 0.19% | 855.385 us | 0.18% |   1.383T |    612x | 851.762 us |        0 ULP |
|           uFP64_Exact | 1182793728 |    388x | 873.446 us | 0.17% | 858.631 us | 0.15% |   1.378T |    611x | 854.577 us |        0 ULP |
|        uFP64_DualPipe | 1182793728 |    362x | 416.080 us | 0.36% | 401.353 us | 0.32% |   2.947T |   1299x | 397.850 us |       finite |
|             uFP64_61b | 1182793728 |    454x | 420.458 us | 0.36% | 405.534 us | 0.31% |   2.917T |   1281x | 400.753 us | rel 2.22e-15 |
|         TF64_DualPipe |  776208384 |    114x | 320.263 us | 0.34% | 305.475 us | 0.25% |   2.541T |   1698x | 299.644 us |       finite |
|         TF64_Anchored | 1182793728 |    396x | 593.774 us | 0.26% | 578.983 us | 0.24% |   2.043T |    901x | 573.584 us | rel 1.33e-15 |
|              TF72_72b | 1182793728 |    390x |   1.181 ms | 0.13% |   1.166 ms | 0.09% |   1.014T |    450x |   1.167 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid | 1182793728 |     46x | 213.611 us | 0.47% | 198.831 us | 0.29% |   5.949T |   2616x | 195.959 us | rel 1.18e-13 |
|              DF64_48b | 1182793728 |    592x | 195.737 us | 0.65% | 180.891 us | 0.54% |   6.539T |   2854x | 177.424 us | rel 1.16e-13 |
|           Native_FP64 | 1182793728 |    306x |   1.568 ms | 0.10% |   1.554 ms | 0.09% | 761.325G |    337x |   1.551 ms |        0 ULP |

## bench_fma

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
| CCCL_fp64emu_unp_high_fma | 1182793728 |    468x |   3.511 ms | 0.06% |   3.496 ms | 0.05% | 338.298G |    468x |   3.493 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma | 1182793728 |    682x |   3.511 ms | 0.05% |   3.496 ms | 0.04% | 338.328G |    682x |   3.492 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_mad | 1182793728 |    302x |   1.471 ms | 0.14% |   1.456 ms | 0.13% | 812.367G |    360x |   1.451 ms | rel 8.68e-16 |
|     CCCL_fp64emu_high_fma | 1182793728 |    456x |   4.639 ms | 0.04% |   4.624 ms | 0.03% | 255.793G |    456x |   4.620 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad | 1182793728 |    388x |   2.623 ms | 0.06% |   2.608 ms | 0.05% | 453.473G |    388x |   2.604 ms | rel 6.51e-16 |
|     TriPipe_TC_BFP_Native | 2956984320 |     10x | 488.189 us | 0.24% | 473.088 us | 0.00% |   6.250T |   1110x | 471.402 us |       finite |
|           Ozaki2_DualPipe | 2430271488 |    440x | 102.858 us | 0.92% |  87.949 us | 0.53% |  27.633T |  17685x |  84.591 us |       finite |
|             Ozaki2_CRT_S8 | 4731174912 |    402x | 183.096 us | 0.65% | 168.298 us | 0.47% |  28.112T |   3119x | 165.937 us |       finite |
|            TC_FP64_MMA_S8 | 1182793728 |     10x | 183.105 us | 0.52% | 167.936 us | 0.00% |   7.043T |   3108x | 165.785 us |       finite |
|            BFP64_DualPipe | 2661285888 |    310x | 570.286 us | 0.29% | 555.453 us | 0.26% |   4.791T |    944x | 551.183 us |       finite |
|        BFP64_SplitAcc_58b | 1182793728 |     22x | 291.562 us | 0.45% | 276.573 us | 0.16% |   4.277T |   1894x | 273.736 us |       finite |
|      uFP64_Exact_DualPipe | 1182793728 |     10x | 808.064 us | 0.13% | 792.576 us | 0.00% |   1.492T |    662x | 787.891 us |       finite |
|                 SoftFloat | 1182793728 |    452x |   3.986 ms | 0.10% |   3.971 ms | 0.10% | 297.873G |    452x |   3.969 ms |        0 ULP |
|        uFP64_Exact_Native | 1182793728 |    356x |   1.370 ms | 0.14% |   1.355 ms | 0.13% | 872.658G |    387x |   1.352 ms |        0 ULP |
|               uFP64_Exact | 1182793728 |    362x |   1.352 ms | 0.14% |   1.337 ms | 0.13% | 884.619G |    392x |   1.333 ms |        0 ULP |
|            uFP64_DualPipe | 1478492160 |    300x | 810.418 us | 0.20% | 795.594 us | 0.17% |   1.858T |    657x | 791.130 us |       finite |
|                 uFP64_61b | 1182793728 |    346x | 946.259 us | 0.17% | 931.414 us | 0.15% |   1.270T |    562x | 927.946 us | rel 1.08e-15 |
|          TF72_Kouya26_72b | 1182793728 |    320x |   1.694 ms | 0.12% |   1.679 ms | 0.11% | 704.507G |    320x |   1.672 ms | rel 8.68e-16 |
|          CCCL_fp32mp2_low | 1182793728 |    386x | 337.024 us | 0.38% | 322.151 us | 0.30% |   3.672T |   1614x | 317.419 us | rel 4.06e-13 |
|          CCCL_fp32mp2_mid | 1182793728 |    350x | 375.304 us | 1.27% | 360.422 us | 1.30% |   3.282T |   1439x | 357.168 us | rel 6.01e-14 |
|             DF64_Lazy_48b | 1182793728 |    398x | 251.677 us | 0.49% | 236.921 us | 0.40% |   4.992T |   2190x | 231.887 us | rel 1.15e-04 |
|              DF64_Opt_48b | 1182793728 |    436x | 394.485 us | 0.85% | 379.728 us | 0.85% |   3.115T |   1372x | 375.538 us | rel 8.89e-14 |
|          DF64_Kouya26_48b | 1182793728 |    310x | 421.615 us | 0.31% | 406.720 us | 0.25% |   2.908T |   1280x | 403.481 us | rel 6.59e-14 |
|               Native_FP64 | 1182793728 |    368x |   1.568 ms | 0.10% |   1.554 ms | 0.08% | 761.327G |    368x |   1.552 ms |        0 ULP |

## bench_div_sqrt

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div | CCCL_fp64emu_unp_mid | 295698432 |    136x |   1.170 ms | 0.12% |   1.155 ms | 0.09% | 255.908G |    454x |   1.153 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 295698432 |    310x |   1.085 ms | 0.17% |   1.070 ms | 0.15% | 276.344G |    491x |   1.066 ms |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 295698432 |    346x |   2.094 ms | 0.08% |   2.079 ms | 0.07% | 142.212G |    346x |   2.076 ms | rel 1.76e-16 |
|   div |    CCCL_fp64emu_high | 295698432 |    304x |   1.314 ms | 0.12% |   1.299 ms | 0.11% | 227.651G |    404x |   1.297 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 295698432 |    314x |   1.181 ms | 0.19% |   1.166 ms | 0.18% | 253.666G |    449x |   1.163 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 295698432 |    374x |   2.433 ms | 0.08% |   2.418 ms | 0.07% | 122.280G |    374x |   2.416 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 175570944 |    360x | 317.369 us | 0.60% | 302.434 us | 0.32% | 580.526G |   1713x | 297.650 us |       finite |
|  sqrt |         Mesa_float64 | 295698432 |    452x |   1.628 ms | 0.19% |   1.613 ms | 0.19% | 183.334G |    452x |   1.611 ms |        0 ULP |
|   div |            SoftFloat | 295698432 |    344x |   1.238 ms | 0.19% |   1.223 ms | 0.19% | 241.755G |    430x |   1.220 ms |        0 ULP |
|  sqrt |            SoftFloat | 295698432 |    306x | 893.297 us | 0.17% | 878.493 us | 0.16% | 336.597G |    598x | 874.842 us |        0 ULP |
|   div |   uFP64_Exact_Native | 295698432 |    380x | 562.655 us | 0.26% | 547.888 us | 0.23% | 539.706G |    953x | 543.677 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 295698432 |    322x | 421.406 us | 0.31% | 406.645 us | 0.26% | 727.166G |   1279x | 402.426 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 295698432 |     64x | 316.250 us | 0.29% | 301.179 us | 0.21% | 981.801G |   1730x | 296.888 us |        0 ULP |
|   div |          uFP64_Exact | 295698432 |    308x | 565.999 us | 0.23% | 551.169 us | 0.19% | 536.493G |    950x | 546.611 us |        0 ULP |
|  sqrt |          uFP64_Exact | 295698432 |    314x | 421.761 us | 0.50% | 406.901 us | 0.37% | 726.708G |   1282x | 402.421 us |        0 ULP |
| rsqrt |          uFP64_Exact | 295698432 |     10x | 316.408 us | 0.33% | 301.056 us | 0.00% | 982.204G |   1725x | 296.857 us |        0 ULP |
|   div |       uFP64_DualPipe | 166330368 |    338x | 231.874 us | 0.42% | 217.181 us | 0.29% | 765.859G |   2370x | 212.000 us |       finite |
|   div |      uFP64_Cubic_60b | 295698432 |    310x | 430.488 us | 0.26% | 415.744 us | 0.18% | 711.251G |   1255x | 411.362 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 295698432 |    304x | 320.026 us | 0.29% | 305.257 us | 0.18% | 968.686G |   1705x | 301.504 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 295698432 |    218x | 301.552 us | 0.31% | 286.779 us | 0.16% |   1.031T |   1813x | 282.452 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 295698432 |    572x | 120.875 us | 0.95% | 106.068 us | 0.79% |   2.788T |  14649x |  99.878 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 295698432 |    494x | 243.584 us | 0.53% | 228.832 us | 0.39% |   1.292T |   2266x | 225.468 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 295698432 |    572x | 237.651 us | 0.46% | 222.832 us | 0.37% |   1.327T |   2343x | 218.424 us | rel 3.70e-15 |
|   div |         DF64_Opt_48b | 295698432 |    378x | 121.097 us | 0.74% | 106.363 us | 0.46% |   2.780T |  14235x | 100.540 us | rel 1.19e-13 |
|   div |          Native_FP64 | 295698432 |    354x |   2.914 ms | 0.06% |   2.899 ms | 0.05% | 101.984G |    354x |   2.897 ms |        0 ULP |
|  sqrt |          Native_FP64 | 295698432 |    396x |   2.926 ms | 0.06% |   2.911 ms | 0.06% | 101.583G |    396x |   2.909 ms |        0 ULP |
| rsqrt |          Native_FP64 | 295698432 |    312x |   1.893 ms | 0.09% |   1.878 ms | 0.08% | 157.442G |    312x |   1.876 ms |        0 ULP |

## bench_math

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Op       | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |    SlowPath    |
|---------------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|----------------|
|           log | Narrow |         uFP64_Fast | 147849216 |    300x |   1.398 ms | 0.12% |   1.383 ms | 0.11% | 106.935G |    379x |   1.379 ms | rel 5.82e-16 |              - |
|          log2 | Narrow |         uFP64_Fast | 147849216 |    390x |   1.379 ms | 0.19% |   1.364 ms | 0.13% | 108.425G |    390x |   1.360 ms | rel 4.39e-16 |              - |
|         log10 | Narrow |         uFP64_Fast | 147849216 |    306x |   1.427 ms | 0.14% |   1.410 ms | 0.13% | 104.849G |    371x |   1.406 ms | rel 5.03e-16 |              - |
|         log1p | Narrow |         uFP64_Fast | 147849216 |    300x |   1.463 ms | 0.13% |   1.447 ms | 0.12% | 102.176G |    362x |   1.443 ms | rel 4.24e-16 |              - |
|           exp | Narrow |         uFP64_Fast | 147849216 |    302x |   1.402 ms | 0.17% |   1.386 ms | 0.13% | 106.704G |    379x |   1.382 ms | rel 4.06e-16 |              - |
|          exp2 | Narrow |         uFP64_Fast | 147849216 |    502x |   1.406 ms | 0.13% |   1.389 ms | 0.12% | 106.409G |    502x |   1.386 ms | rel 4.76e-16 |              - |
|         exp10 | Narrow |         uFP64_Fast | 147849216 |    300x |   1.481 ms | 0.13% |   1.465 ms | 0.11% | 100.940G |    357x |   1.461 ms | rel 5.60e-16 |              - |
|         expm1 | Narrow |         uFP64_Fast | 147849216 |    306x |   1.418 ms | 0.16% |   1.402 ms | 0.15% | 105.461G |    374x |   1.399 ms | rel 3.54e-16 |              - |
|           sin | Narrow |         uFP64_Fast | 147849216 |    326x |   1.092 ms | 0.15% |   1.076 ms | 0.13% | 137.440G |    488x |   1.073 ms | rel 4.55e-16 |              - |
|           cos | Narrow |         uFP64_Fast | 147849216 |    320x |   1.085 ms | 0.19% |   1.068 ms | 0.17% | 138.380G |    491x |   1.065 ms | rel 3.85e-16 |              - |
|           tan | Narrow |         uFP64_Fast | 147849216 |    536x |   1.756 ms | 0.12% |   1.740 ms | 0.10% |  84.987G |    536x |   1.736 ms | rel 6.03e-16 |              - |
|        sincos | Narrow |         uFP64_Fast | 147849216 |    380x |   1.630 ms | 0.11% |   1.614 ms | 0.10% |  91.608G |    380x |   1.610 ms | rel 4.96e-16 |              - |
|         sinpi | Narrow |         uFP64_Fast | 147849216 |    398x |   3.492 ms | 0.05% |   3.476 ms | 0.04% |  42.539G |    398x |   3.471 ms | rel 3.73e-16 |              - |
|         cospi | Narrow |         uFP64_Fast | 147849216 |    312x |   3.565 ms | 0.04% |   3.548 ms | 0.04% |  41.667G |    312x |   3.544 ms | rel 7.35e-14 |              - |
|      sincospi | Narrow |         uFP64_Fast | 147849216 |    358x |   3.659 ms | 0.04% |   3.643 ms | 0.04% |  40.589G |    358x |   3.638 ms | rel 5.10e-16 |              - |
|          atan | Narrow |         uFP64_Fast | 147849216 |    364x |   2.866 ms | 0.07% |   2.850 ms | 0.06% |  51.881G |    364x |   2.846 ms | rel 4.92e-16 |              - |
|         atan2 | Narrow |         uFP64_Fast | 147849216 |    122x |   2.228 ms | 0.06% |   2.212 ms | 0.05% |  66.851G |    237x |   2.208 ms | rel 4.69e-16 |              - |
|          asin | Narrow |         uFP64_Fast | 147849216 |    304x |   3.051 ms | 0.05% |   3.035 ms | 0.04% |  48.714G |    304x |   3.031 ms | rel 4.34e-16 |              - |
|          acos | Narrow |         uFP64_Fast | 147849216 |    646x |   3.098 ms | 0.05% |   3.082 ms | 0.04% |  47.977G |    646x |   3.078 ms | rel 4.31e-16 |              - |
|           pow | Narrow |         uFP64_Fast | 147849216 |    458x |   4.142 ms | 0.05% |   4.126 ms | 0.04% |  35.834G |    458x |   4.121 ms | rel 3.01e-16 |              - |
|          powi | Narrow |         uFP64_Fast | 147849216 |    328x | 523.138 us | 0.29% | 506.766 us | 0.23% | 291.751G |   1032x | 501.660 us | rel 5.52e-16 |              - |
|          cbrt | Narrow |         uFP64_Fast | 147849216 |    138x | 928.119 us | 0.13% | 911.656 us | 0.10% | 162.176G |    576x | 908.252 us | rel 4.31e-16 |              - |
|         rcbrt | Narrow |         uFP64_Fast | 147849216 |    304x |   1.086 ms | 0.18% |   1.070 ms | 0.16% | 138.235G |    490x |   1.066 ms | rel 5.25e-16 |              - |
|         hypot | Narrow |         uFP64_Fast | 147849216 |    302x | 922.308 us | 0.18% | 905.943 us | 0.16% | 163.199G |    579x | 902.052 us | rel 5.15e-16 |              - |
|        rhypot | Narrow |         uFP64_Fast | 147849216 |    236x | 930.283 us | 0.15% | 913.865 us | 0.12% | 161.784G |    573x | 909.954 us | rel 5.75e-16 |              - |
|        norm3d | Narrow |         uFP64_Fast | 147849216 |     10x | 862.887 us | 0.07% | 845.824 us | 0.00% | 174.799G |    619x | 841.908 us | rel 4.27e-16 |              - |
|        norm4d | Narrow |         uFP64_Fast | 147849216 |    394x | 981.188 us | 0.11% | 964.810 us | 0.06% | 153.242G |    543x | 961.730 us | rel 3.70e-16 |              - |
|       rnorm3d | Narrow |         uFP64_Fast | 147849216 |    338x |   1.063 ms | 0.17% |   1.047 ms | 0.15% | 141.233G |    501x |   1.043 ms | rel 5.22e-16 |              - |
|       rnorm4d | Narrow |         uFP64_Fast | 147849216 |    336x |   1.191 ms | 0.17% |   1.175 ms | 0.15% | 125.856G |    446x |   1.171 ms | rel 4.02e-16 |              - |
|          norm | Narrow |         uFP64_Fast | 147849216 |    664x |   1.292 ms | 0.17% |   1.276 ms | 0.15% | 115.897G |    664x |   1.272 ms | rel 4.14e-16 |              - |
|         rnorm | Narrow |         uFP64_Fast | 147849216 |    300x |   1.500 ms | 0.14% |   1.483 ms | 0.11% |  99.684G |    353x |   1.479 ms | rel 4.78e-16 |              - |
|          sinh | Narrow |         uFP64_Fast | 147849216 |    384x | 826.278 us | 0.20% | 809.881 us | 0.17% | 182.557G |    647x | 804.951 us | rel 4.40e-16 |              - |
|          cosh | Narrow |         uFP64_Fast | 147849216 |     10x | 844.117 us | 0.11% | 827.392 us | 0.00% | 178.693G |    632x | 823.520 us | rel 3.94e-16 |              - |
|          tanh | Narrow |         uFP64_Fast | 147849216 |    462x |   1.439 ms | 0.15% |   1.423 ms | 0.14% | 103.913G |    462x |   1.418 ms | rel 3.70e-16 |              - |
|         asinh | Narrow |         uFP64_Fast | 147849216 |    300x |   2.364 ms | 0.06% |   2.347 ms | 0.04% |  62.983G |    300x |   2.343 ms | rel 4.63e-16 |              - |
|         acosh | Narrow |         uFP64_Fast | 147849216 |    334x |   2.643 ms | 0.07% |   2.627 ms | 0.06% |  56.287G |    334x |   2.622 ms | rel 4.69e-16 |              - |
|         atanh | Narrow |         uFP64_Fast | 147849216 |    406x |   2.266 ms | 0.09% |   2.249 ms | 0.07% |  65.740G |    406x |   2.245 ms | rel 5.97e-16 |              - |
|           erf | Narrow |         uFP64_Fast | 147849216 |    316x |   1.507 ms | 0.15% |   1.490 ms | 0.12% |  99.211G |    352x |   1.487 ms | rel 4.33e-16 |              - |
|          erfc | Narrow |         uFP64_Fast | 147849216 |    328x |   1.678 ms | 0.09% |   1.661 ms | 0.07% |  89.005G |    328x |   1.658 ms | rel 3.55e-16 |              - |
|         erfcx | Narrow |         uFP64_Fast | 147849216 |    310x |   2.745 ms | 0.07% |   2.729 ms | 0.06% |  54.186G |    310x |   2.724 ms | rel 5.37e-16 |              - |
|        erfinv | Narrow |         uFP64_Fast | 147849216 |    356x |  10.385 ms | 0.02% |  10.369 ms | 0.02% |  14.259G |    356x |  10.365 ms | rel 4.77e-16 |              - |
|       erfcinv | Narrow |         uFP64_Fast | 147849216 |    666x |  12.316 ms | 0.04% |  12.300 ms | 0.04% |  12.020G |    666x |  12.297 ms | rel 4.54e-16 |              - |
|       normcdf | Narrow |         uFP64_Fast | 147849216 |    330x |   3.071 ms | 0.06% |   3.054 ms | 0.05% |  48.410G |    330x |   3.051 ms | rel 4.85e-16 |              - |
|    normcdfinv | Narrow |         uFP64_Fast | 147849216 |    442x |   3.043 ms | 0.06% |   3.027 ms | 0.05% |  48.851G |    442x |   3.019 ms | rel 6.72e-14 |              - |
|        lgamma | Narrow |         uFP64_Fast | 147849216 |    514x |   7.968 ms | 0.03% |   7.951 ms | 0.03% |  18.594G |    514x |   7.946 ms | rel 4.90e-16 |              - |
|        tgamma | Narrow |         uFP64_Fast | 147849216 |    406x |   4.769 ms | 0.04% |   4.753 ms | 0.03% |  31.106G |    406x |   4.749 ms | rel 4.41e-16 |              - |
| cyl_bessel_i0 | Narrow |         uFP64_Fast | 147849216 |    336x |   2.133 ms | 0.10% |   2.116 ms | 0.08% |  69.857G |    336x |   2.112 ms | rel 4.17e-16 |              - |
| cyl_bessel_i1 | Narrow |         uFP64_Fast | 147849216 |    502x |   2.404 ms | 0.07% |   2.387 ms | 0.06% |  61.930G |    502x |   2.383 ms | rel 4.43e-16 |              - |
|            j0 | Narrow |         uFP64_Fast | 147849216 |    324x |   2.657 ms | 0.07% |   2.640 ms | 0.06% |  56.000G |    324x |   2.635 ms | rel 5.98e-16 |              - |
|            j1 | Narrow |         uFP64_Fast | 147849216 |    320x |   2.840 ms | 0.05% |   2.824 ms | 0.04% |  52.358G |    320x |   2.819 ms | rel 3.56e-16 |              - |
|            y0 | Narrow |         uFP64_Fast | 147849216 |    334x |   3.666 ms | 0.05% |   3.650 ms | 0.04% |  40.508G |    334x |   3.646 ms | rel 4.94e-16 |              - |
|            y1 | Narrow |         uFP64_Fast | 147849216 |    328x |   3.884 ms | 0.05% |   3.868 ms | 0.04% |  38.225G |    328x |   3.848 ms | rel 5.63e-16 |              - |
|            jn | Narrow |         uFP64_Fast | 147849216 |    340x |  25.951 ms | 0.02% |  25.934 ms | 0.02% |   5.701G |    340x |  25.931 ms | rel 5.21e-16 |              - |
|            yn | Narrow |         uFP64_Fast | 147849216 |    408x |  14.986 ms | 0.03% |  14.969 ms | 0.03% |   9.877G |    408x |  14.964 ms | rel 6.36e-16 |              - |
|           log |   Wide |         uFP64_Fast | 147849216 |    432x |   1.555 ms | 0.43% |   1.538 ms | 0.43% |  96.105G |    432x |   1.535 ms | rel 2.13e-14 |              - |
|          log2 |   Wide |         uFP64_Fast | 147849216 |    498x |   1.556 ms | 0.63% |   1.540 ms | 0.63% |  96.002G |    498x |   1.537 ms | rel 2.36e-14 |              - |
|         log10 |   Wide |         uFP64_Fast | 147849216 |    374x |   1.598 ms | 0.48% |   1.582 ms | 0.48% |  93.474G |    374x |   1.579 ms | rel 2.22e-14 |              - |
|         log1p |   Wide |         uFP64_Fast | 147849216 |    302x |   2.529 ms | 0.05% |   2.513 ms | 0.03% |  58.832G |    302x |   2.509 ms | rel 4.58e-15 |              - |
|           exp |   Wide |         uFP64_Fast | 147849216 |    360x |   1.499 ms | 0.11% |   1.483 ms | 0.09% |  99.696G |    360x |   1.479 ms | rel 1.69e-13 |              - |
|          exp2 |   Wide |         uFP64_Fast | 147849216 |    326x |   1.506 ms | 0.12% |   1.490 ms | 0.10% |  99.220G |    351x |   1.486 ms | rel 1.16e-13 |              - |
|         exp10 |   Wide |         uFP64_Fast | 147849216 |    300x |   1.577 ms | 0.11% |   1.561 ms | 0.09% |  94.724G |    335x |   1.557 ms | rel 1.75e-13 |              - |
|         expm1 |   Wide |         uFP64_Fast | 147849216 |    530x |   2.558 ms | 0.05% |   2.542 ms | 0.03% |  58.173G |    530x |   2.538 ms | rel 1.69e-13 |              - |
|           sin |   Wide |         uFP64_Fast | 147849216 |    330x |   3.289 ms | 0.04% |   3.273 ms | 0.03% |  45.176G |    330x |   3.269 ms | rel 1.15e-08 |              - |
|           cos |   Wide |         uFP64_Fast | 147849216 |    328x |   3.239 ms | 0.05% |   3.223 ms | 0.04% |  45.873G |    328x |   3.219 ms | rel 2.22e-09 |              - |
|           tan |   Wide |         uFP64_Fast | 147849216 |    308x |   3.703 ms | 0.05% |   3.688 ms | 0.05% |  40.090G |    308x |   3.685 ms | rel 6.86e-07 |              - |
|        sincos |   Wide |         uFP64_Fast | 147849216 |    306x |   3.441 ms | 0.05% |   3.426 ms | 0.04% |  43.150G |    306x |   3.423 ms | rel 3.57e-09 |              - |
|         sinpi |   Wide |         uFP64_Fast | 147849216 |    374x |   3.024 ms | 0.15% |   3.008 ms | 0.15% |  49.158G |    374x |   3.005 ms | rel 2.72e-08 |              - |
|         cospi |   Wide |         uFP64_Fast | 147849216 |    312x |   3.019 ms | 0.17% |   3.002 ms | 0.16% |  49.247G |    312x |   3.000 ms | rel 2.64e-08 |              - |
|      sincospi |   Wide |         uFP64_Fast | 147849216 |    372x |   3.185 ms | 0.16% |   3.168 ms | 0.16% |  46.663G |    372x |   3.166 ms | rel 8.08e-08 |              - |
|          atan |   Wide |         uFP64_Fast | 147849216 |    392x |   2.673 ms | 0.21% |   2.657 ms | 0.21% |  55.649G |    392x |   2.654 ms | rel 1.08e-15 |              - |
|         atan2 |   Wide |         uFP64_Fast | 147849216 |    498x |   3.301 ms | 0.37% |   3.284 ms | 0.37% |  45.016G |    498x |   3.283 ms | rel 1.44e-15 |              - |
|          asin |   Wide |         uFP64_Fast | 147849216 |    498x |   3.013 ms | 0.05% |   2.997 ms | 0.04% |  49.339G |    498x |   2.993 ms | rel 7.05e-14 |              - |
|          acos |   Wide |         uFP64_Fast | 147849216 |    302x |   4.560 ms | 0.03% |   4.543 ms | 0.02% |  32.541G |    302x |   4.540 ms | rel 1.00e-15 |              - |
|           pow |   Wide |         uFP64_Fast | 147849216 |    378x |   4.572 ms | 0.26% |   4.556 ms | 0.26% |  32.455G |    378x |   4.553 ms | rel 5.84e-16 |              - |
|          powi |   Wide |         uFP64_Fast | 147849216 |    334x | 563.125 us | 0.25% | 546.734 us | 0.21% | 270.422G |    953x | 542.169 us | rel 5.66e-10 |              - |
|          cbrt |   Wide |         uFP64_Fast | 147849216 |    178x | 973.020 us | 0.11% | 956.690 us | 0.07% | 154.542G |    547x | 954.130 us | rel 2.90e-15 |              - |
|         rcbrt |   Wide |         uFP64_Fast | 147849216 |    302x |   1.134 ms | 0.17% |   1.117 ms | 0.16% | 132.308G |    468x |   1.114 ms | rel 1.36e-15 |              - |
|         hypot |   Wide |         uFP64_Fast | 147849216 |    374x | 911.563 us | 0.19% | 895.302 us | 0.16% | 165.139G |    585x | 890.504 us | rel 4.49e-16 |              - |
|        rhypot |   Wide |         uFP64_Fast | 147849216 |    304x |   1.061 ms | 0.17% |   1.045 ms | 0.14% | 141.467G |    499x |   1.041 ms | rel 7.20e-16 |              - |
|        norm3d |   Wide |         uFP64_Fast | 147849216 |    308x |   1.079 ms | 0.15% |   1.063 ms | 0.13% | 139.061G |    492x |   1.059 ms | rel 7.76e-16 |              - |
|        norm4d |   Wide |         uFP64_Fast | 147849216 |    340x |   1.283 ms | 0.14% |   1.267 ms | 0.13% | 116.725G |    413x |   1.263 ms | rel 7.76e-16 |              - |
|       rnorm3d |   Wide |         uFP64_Fast | 147849216 |    362x |   1.271 ms | 0.15% |   1.254 ms | 0.14% | 117.858G |    416x |   1.251 ms | rel 3.41e-16 |              - |
|       rnorm4d |   Wide |         uFP64_Fast | 147849216 |    394x |   1.485 ms | 0.13% |   1.468 ms | 0.12% | 100.706G |    394x |   1.464 ms | rel 5.93e-16 |              - |
|          norm |   Wide |         uFP64_Fast | 147849216 |    406x |   1.740 ms | 0.11% |   1.724 ms | 0.10% |  85.775G |    406x |   1.720 ms | rel 7.76e-16 |              - |
|         rnorm |   Wide |         uFP64_Fast | 147849216 |    340x |   1.947 ms | 0.10% |   1.930 ms | 0.09% |  76.590G |    340x |   1.926 ms | rel 4.73e-16 |              - |
|          sinh |   Wide |         uFP64_Fast | 147849216 |    478x |   2.313 ms | 0.54% |   2.296 ms | 0.54% |  64.383G |    478x |   2.293 ms | rel 1.73e-12 |              - |
|          cosh |   Wide |         uFP64_Fast | 147849216 |    510x |   2.249 ms | 0.43% |   2.233 ms | 0.43% |  66.224G |    510x |   2.230 ms | rel 1.08e-13 |              - |
|          tanh |   Wide |         uFP64_Fast | 147849216 |    486x |   1.597 ms | 0.42% |   1.581 ms | 0.42% |  93.524G |    486x |   1.577 ms | rel 1.29e-15 |              - |
|         asinh |   Wide |         uFP64_Fast | 147849216 |    372x |   3.643 ms | 0.05% |   3.627 ms | 0.04% |  40.767G |    372x |   3.621 ms | rel 9.61e-15 |              - |
|         acosh |   Wide |         uFP64_Fast | 147849216 |    340x |   3.976 ms | 0.04% |   3.960 ms | 0.03% |  37.339G |    340x |   3.955 ms | rel 5.60e-16 |              - |
|         atanh |   Wide |         uFP64_Fast | 147849216 |    326x |   2.245 ms | 0.06% |   2.229 ms | 0.05% |  66.337G |    326x |   2.224 ms | rel 1.08e-12 |              - |
|           erf |   Wide |         uFP64_Fast | 147849216 |    448x |   6.942 ms | 0.14% |   6.925 ms | 0.14% |  21.349G |    448x |   6.924 ms | rel 1.92e-15 |              - |
|          erfc |   Wide |         uFP64_Fast | 147849216 |    506x |   8.265 ms | 0.16% |   8.249 ms | 0.16% |  17.923G |    506x |   8.247 ms | rel 3.59e-16 |              - |
|         erfcx |   Wide |         uFP64_Fast | 147849216 |    330x |   6.357 ms | 0.12% |   6.341 ms | 0.12% |  23.318G |    330x |   6.338 ms | rel 1.32e-13 |              - |
|        erfinv |   Wide |         uFP64_Fast | 147849216 |    348x |  33.164 ms | 0.03% |  33.148 ms | 0.03% |   4.460G |    348x |  33.141 ms | rel 3.47e-13 |              - |
|       erfcinv |   Wide |         uFP64_Fast | 147849216 |    376x |  33.095 ms | 0.07% |  33.080 ms | 0.07% |   4.469G |    376x |  33.072 ms | rel 4.36e-14 |              - |
|       normcdf |   Wide |         uFP64_Fast | 147849216 |    490x |  16.096 ms | 0.13% |  16.081 ms | 0.14% |   9.194G |    490x |  16.066 ms | rel 4.40e-16 |              - |
|    normcdfinv |   Wide |         uFP64_Fast | 147849216 |    424x |   6.259 ms | 0.03% |   6.245 ms | 0.03% |  23.676G |    424x |   6.239 ms | rel 1.59e-13 |              - |
|        lgamma |   Wide |         uFP64_Fast | 147849216 |    376x |  16.814 ms | 0.02% |  16.797 ms | 0.02% |   8.802G |    376x |  16.792 ms | rel 1.07e-15 |              - |
|        tgamma |   Wide |         uFP64_Fast | 147849216 |    366x |  22.262 ms | 0.02% |  22.246 ms | 0.02% |   6.646G |    366x |  22.236 ms | rel 1.87e-13 |              - |
| cyl_bessel_i0 |   Wide |         uFP64_Fast | 147849216 |    500x |   8.113 ms | 0.03% |   8.097 ms | 0.03% |  18.261G |    500x |   8.092 ms | rel 7.15e-14 |              - |
| cyl_bessel_i1 |   Wide |         uFP64_Fast | 147849216 |    322x |   8.367 ms | 0.02% |   8.350 ms | 0.02% |  17.706G |    322x |   8.347 ms | rel 7.15e-14 |              - |
|            j0 |   Wide |         uFP64_Fast | 147849216 |    482x |  10.274 ms | 0.02% |  10.258 ms | 0.02% |  14.413G |    482x |  10.253 ms | rel 1.99e-14 |              - |
|            j1 |   Wide |         uFP64_Fast | 147849216 |    314x |  10.538 ms | 0.04% |  10.522 ms | 0.04% |  14.052G |    314x |  10.516 ms | rel 1.00e-12 |              - |
|            y0 |   Wide |         uFP64_Fast | 147849216 |    346x |  11.555 ms | 0.05% |  11.538 ms | 0.04% |  12.814G |    346x |  11.533 ms | rel 2.07e-13 |              - |
|            y1 |   Wide |         uFP64_Fast | 147849216 |    452x |  11.564 ms | 0.04% |  11.548 ms | 0.04% |  12.804G |    452x |  11.542 ms | rel 1.61e-14 |              - |
|            jn |   Wide |         uFP64_Fast | 147849216 |    285x |  52.527 ms | 0.24% |  52.510 ms | 0.24% |   2.816G |    285x |  52.494 ms | rel 4.81e-13 |              - |
|            yn |   Wide |         uFP64_Fast | 147849216 |    545x |  27.441 ms | 0.19% |  27.424 ms | 0.19% |   5.391G |    545x |  27.398 ms | rel 4.70e-15 |              - |
|           log | Narrow | uFP64_Exact_Native | 147849216 |    578x |   2.724 ms | 0.48% |   2.708 ms | 0.48% |  54.604G |    578x |   2.707 ms | rel 1.54e-16 | 0.0008% (1195) |
|          log2 | Narrow | uFP64_Exact_Native | 147849216 |    384x |   2.853 ms | 0.36% |   2.836 ms | 0.36% |  52.136G |    384x |   2.834 ms | rel 4.11e-16 | 0.0008% (1119) |
|         log10 | Narrow | uFP64_Exact_Native | 147849216 |    430x |   2.928 ms | 0.34% |   2.911 ms | 0.34% |  50.783G |    430x |   2.909 ms | rel 3.50e-16 | 0.0007% (1057) |
|         log1p | Narrow | uFP64_Exact_Native | 147849216 |    396x |   3.330 ms | 0.36% |   3.314 ms | 0.36% |  44.614G |    396x |   3.311 ms | rel 2.87e-16 | 0.0008% (1159) |
|           exp | Narrow | uFP64_Exact_Native | 147849216 |    434x |   1.847 ms | 0.52% |   1.830 ms | 0.52% |  80.771G |    434x |   1.829 ms | rel 2.70e-16 |  0.0001% (151) |
|          exp2 | Narrow | uFP64_Exact_Native | 147849216 |    322x |   1.959 ms | 0.20% |   1.943 ms | 0.19% |  76.102G |    322x |   1.942 ms | rel 3.17e-16 |  0.0001% (142) |
|         exp10 | Narrow | uFP64_Exact_Native | 147849216 |    350x |   1.933 ms | 0.12% |   1.917 ms | 0.10% |  77.136G |    350x |   1.916 ms | rel 2.72e-16 |   0.0001% (75) |
|         expm1 | Narrow | uFP64_Exact_Native | 147849216 |    334x |   2.101 ms | 0.89% |   2.084 ms | 0.90% |  70.932G |    334x |   2.084 ms | rel 3.48e-16 |  0.0004% (604) |
|           sin | Narrow | uFP64_Exact_Native | 147849216 |    398x |   1.935 ms | 0.85% |   1.919 ms | 0.86% |  77.042G |    398x |   1.916 ms | rel 2.38e-16 |  0.0001% (206) |
|           cos | Narrow | uFP64_Exact_Native | 147849216 |    332x |   1.850 ms | 0.21% |   1.833 ms | 0.21% |  80.644G |    332x |   1.832 ms | rel 2.58e-16 |  0.0001% (155) |
|           tan | Narrow | uFP64_Exact_Native | 147849216 |    362x |   2.555 ms | 0.42% |   2.539 ms | 0.42% |  58.232G |    362x |   2.537 ms | rel 2.04e-16 |  0.0002% (280) |
|        sincos | Narrow | uFP64_Exact_Native | 147849216 |    408x |   2.710 ms | 0.25% |   2.694 ms | 0.25% |  54.881G |    408x |   2.691 ms | rel 1.67e-16 |  0.0002% (361) |
|         sinpi | Narrow | uFP64_Exact_Native | 147849216 |    342x |   1.969 ms | 0.45% |   1.952 ms | 0.45% |  75.729G |    342x |   1.951 ms | rel 2.49e-16 |  0.0002% (253) |
|         cospi | Narrow | uFP64_Exact_Native | 147849216 |    490x |   2.054 ms | 0.50% |   2.039 ms | 0.50% |  72.502G |    490x |   2.037 ms | rel 7.60e-13 |  0.0002% (274) |
|      sincospi | Narrow | uFP64_Exact_Native | 147849216 |    434x |   2.888 ms | 0.67% |   2.871 ms | 0.67% |  51.501G |    434x |   2.871 ms | rel 2.65e-16 | 0.0011% (1687) |
|          atan | Narrow | uFP64_Exact_Native | 147849216 |    390x |   2.441 ms | 0.56% |   2.424 ms | 0.56% |  60.994G |    390x |   2.422 ms | rel 2.47e-16 |  0.0004% (569) |
|         atan2 | Narrow | uFP64_Exact_Native | 147849216 |    428x |   2.582 ms | 0.70% |   2.565 ms | 0.70% |  57.630G |    428x |   2.565 ms | rel 3.14e-16 |  0.0004% (569) |
|          asin | Narrow | uFP64_Exact_Native | 147849216 |    422x |   4.953 ms | 0.04% |   4.936 ms | 0.04% |  29.953G |    422x |   4.934 ms | rel 4.11e-16 |   0.0000% (20) |
|          acos | Narrow | uFP64_Exact_Native | 147849216 |    304x |   4.566 ms | 0.05% |   4.549 ms | 0.05% |  32.500G |    304x |   4.548 ms | rel 2.18e-16 |   0.0000% (36) |
|           pow | Narrow | uFP64_Exact_Native | 147849216 |    590x |   7.051 ms | 0.79% |   7.035 ms | 0.79% |  21.017G |    590x |   7.034 ms | rel 2.99e-16 | 0.0061% (9088) |
|          powi | Narrow | uFP64_Exact_Native | 147849216 |    332x |   1.481 ms | 1.02% |   1.464 ms | 1.03% | 100.965G |    355x |   1.462 ms | rel 3.70e-16 |   0.0001% (74) |
|          cbrt | Narrow | uFP64_Exact_Native | 147849216 |    314x |   1.246 ms | 0.23% |   1.229 ms | 0.13% | 120.266G |    427x |   1.225 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow | uFP64_Exact_Native | 147849216 |    346x |   1.524 ms | 0.09% |   1.508 ms | 0.07% |  98.045G |    347x |   1.505 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow | uFP64_Exact_Native | 147849216 |    348x |   1.212 ms | 0.15% |   1.196 ms | 0.09% | 123.671G |    439x |   1.191 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow | uFP64_Exact_Native | 147849216 |    452x |   1.554 ms | 0.10% |   1.537 ms | 0.08% |  96.177G |    452x |   1.535 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow | uFP64_Exact_Native | 147849216 |    144x |   1.412 ms | 0.12% |   1.395 ms | 0.09% | 105.978G |    376x |   1.391 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow | uFP64_Exact_Native | 147849216 |    100x |   1.588 ms | 0.10% |   1.571 ms | 0.09% |  94.086G |    334x |   1.567 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow | uFP64_Exact_Native | 147849216 |    300x |   1.722 ms | 0.08% |   1.706 ms | 0.07% |  86.674G |    308x |   1.702 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow | uFP64_Exact_Native | 147849216 |    392x |   1.869 ms | 0.08% |   1.853 ms | 0.06% |  79.792G |    392x |   1.849 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow | uFP64_Exact_Native | 147849216 |    368x |   1.480 ms | 0.10% |   1.463 ms | 0.09% | 101.031G |    368x |   1.459 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow | uFP64_Exact_Native | 147849216 |    306x |   1.682 ms | 0.12% |   1.666 ms | 0.10% |  88.753G |    315x |   1.662 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow | uFP64_Exact_Native | 147849216 |    540x |   1.512 ms | 0.56% |   1.495 ms | 0.56% |  98.864G |    540x |   1.494 ms | rel 4.19e-16 |  0.0002% (281) |
|          cosh | Narrow | uFP64_Exact_Native | 147849216 |    410x |   2.447 ms | 0.29% |   2.430 ms | 0.29% |  60.838G |    410x |   2.427 ms | rel 3.91e-16 |  0.0001% (129) |
|          tanh | Narrow | uFP64_Exact_Native | 147849216 |    462x |   2.820 ms | 0.33% |   2.804 ms | 0.33% |  52.737G |    462x |   2.803 ms | rel 2.49e-16 |  0.0002% (278) |
|         asinh | Narrow | uFP64_Exact_Native | 147849216 |    440x |   4.142 ms | 0.42% |   4.125 ms | 0.42% |  35.841G |    440x |   4.122 ms | rel 2.44e-16 |  0.0002% (292) |
|         acosh | Narrow | uFP64_Exact_Native | 147849216 |    378x |   4.757 ms | 0.16% |   4.741 ms | 0.16% |  31.188G |    378x |   4.738 ms | rel 3.55e-16 |  0.0002% (266) |
|         atanh | Narrow | uFP64_Exact_Native | 147849216 |    418x |   4.402 ms | 0.62% |   4.385 ms | 0.62% |  33.714G |    418x |   4.383 ms | rel 3.98e-16 | 0.0007% (1098) |
|           erf | Narrow | uFP64_Exact_Native | 147849216 |    500x |   3.025 ms | 0.23% |   3.009 ms | 0.23% |  49.138G |    500x |   3.007 ms | rel 2.25e-16 |  0.0002% (279) |
|          erfc | Narrow | uFP64_Exact_Native | 147849216 |    508x |   3.219 ms | 0.48% |   3.202 ms | 0.48% |  46.177G |    508x |   3.199 ms | rel 2.34e-16 | 0.0015% (2245) |
|         erfcx | Narrow | uFP64_Exact_Native | 147849216 |    336x |   2.643 ms | 0.35% |   2.626 ms | 0.35% |  56.293G |    336x |   2.624 ms | rel 3.57e-16 |   0.0000% (59) |
|        erfinv | Narrow | uFP64_Exact_Native | 147849216 |    464x |   4.225 ms | 0.52% |   4.208 ms | 0.52% |  35.132G |    464x |   4.199 ms | rel 4.54e-16 |    0.0000% (6) |
|       erfcinv | Narrow | uFP64_Exact_Native | 147849216 |    332x |   4.443 ms | 0.31% |   4.426 ms | 0.31% |  33.401G |    332x |   4.423 ms | rel 5.58e-16 |    0.0000% (7) |
|       normcdf | Narrow | uFP64_Exact_Native | 147849216 |    466x |   3.435 ms | 1.02% |   3.418 ms | 1.02% |  43.256G |    466x |   3.419 ms | rel 3.25e-16 |  0.0002% (265) |
|    normcdfinv | Narrow | uFP64_Exact_Native | 147849216 |    380x |   4.399 ms | 0.13% |   4.383 ms | 0.13% |  33.735G |    380x |   4.379 ms | rel 1.09e-13 |   0.0000% (13) |
|        lgamma | Narrow | uFP64_Exact_Native | 147849216 |    580x |   8.749 ms | 0.40% |   8.732 ms | 0.40% |  16.931G |    580x |   8.729 ms | rel 3.87e-16 |  0.0001% (160) |
|        tgamma | Narrow | uFP64_Exact_Native | 147849216 |    374x |   4.754 ms | 0.20% |   4.738 ms | 0.20% |  31.206G |    374x |   4.735 ms | rel 3.40e-16 |  0.0001% (113) |
| cyl_bessel_i0 | Narrow | uFP64_Exact_Native | 147849216 |    468x |   2.217 ms | 0.08% |   2.201 ms | 0.08% |  67.172G |    468x |   2.199 ms | rel 2.08e-16 |    0.0000% (9) |
| cyl_bessel_i1 | Narrow | uFP64_Exact_Native | 147849216 |    322x |   2.469 ms | 0.10% |   2.453 ms | 0.10% |  60.279G |    322x |   2.450 ms | rel 4.30e-16 |    0.0000% (9) |
|            j0 | Narrow | uFP64_Exact_Native | 147849216 |    438x |   2.773 ms | 0.09% |   2.756 ms | 0.09% |  53.639G |    438x |   2.754 ms | rel 5.91e-16 |   0.0000% (34) |
|            j1 | Narrow | uFP64_Exact_Native | 147849216 |    394x |   3.227 ms | 0.19% |   3.210 ms | 0.19% |  46.056G |    394x |   3.208 ms | rel 2.29e-16 |  0.0001% (112) |
|            y0 | Narrow | uFP64_Exact_Native | 147849216 |    414x |   4.065 ms | 0.33% |   4.048 ms | 0.33% |  36.521G |    414x |   4.044 ms | rel 4.94e-16 |  0.0001% (145) |
|            y1 | Narrow | uFP64_Exact_Native | 147849216 |    444x |   4.120 ms | 0.27% |   4.103 ms | 0.27% |  36.034G |    444x |   4.102 ms | rel 5.40e-16 |  0.0002% (330) |
|            jn | Narrow | uFP64_Exact_Native | 147849216 |    502x |  26.217 ms | 0.02% |  26.200 ms | 0.02% |   5.643G |    502x |  26.198 ms | rel 4.24e-16 |   0.0000% (18) |
|            yn | Narrow | uFP64_Exact_Native | 147849216 |    554x |  15.677 ms | 0.57% |  15.660 ms | 0.57% |   9.441G |    554x |  15.639 ms | rel 7.72e-16 |   0.0000% (73) |
|           log |   Wide | uFP64_Exact_Native | 147849216 |    436x |   3.682 ms | 0.75% |   3.665 ms | 0.75% |  40.339G |    436x |   3.663 ms |        0 ULP | 0.0008% (1176) |
|          log2 |   Wide | uFP64_Exact_Native | 147849216 |    564x |   3.909 ms | 0.66% |   3.892 ms | 0.66% |  37.984G |    564x |   3.888 ms | rel 2.50e-14 |  0.0006% (953) |
|         log10 |   Wide | uFP64_Exact_Native | 147849216 |    474x |   3.992 ms | 0.98% |   3.975 ms | 0.99% |  37.193G |    474x |   3.969 ms | rel 2.68e-14 | 0.0010% (1499) |
|         log1p |   Wide | uFP64_Exact_Native | 147849216 |    414x |   5.990 ms | 0.18% |   5.974 ms | 0.18% |  24.750G |    414x |   5.971 ms |        0 ULP |  0.0006% (863) |
|           exp |   Wide | uFP64_Exact_Native | 147849216 |    370x |   2.104 ms | 0.28% |   2.088 ms | 0.28% |  70.818G |    370x |   2.085 ms | rel 1.98e-16 |   0.0000% (54) |
|          exp2 |   Wide | uFP64_Exact_Native | 147849216 |    336x |   2.241 ms | 0.19% |   2.224 ms | 0.18% |  66.468G |    336x |   2.222 ms | rel 2.03e-16 |  0.0001% (124) |
|         exp10 |   Wide | uFP64_Exact_Native | 147849216 |    330x |   2.187 ms | 0.15% |   2.170 ms | 0.14% |  68.121G |    330x |   2.167 ms | rel 3.90e-16 |   0.0000% (36) |
|         expm1 |   Wide | uFP64_Exact_Native | 147849216 |    412x |   2.591 ms | 0.39% |   2.574 ms | 0.38% |  57.429G |    412x |   2.570 ms | rel 1.98e-16 |  0.0003% (426) |
|           sin |   Wide | uFP64_Exact_Native | 147849216 |    346x |   2.272 ms | 0.34% |   2.255 ms | 0.34% |  65.561G |    346x |   2.251 ms | rel 1.32e-15 | 0.0021% (3102) |
|           cos |   Wide | uFP64_Exact_Native | 147849216 |    470x |   2.244 ms | 0.35% |   2.228 ms | 0.35% |  66.361G |    470x |   2.224 ms | rel 2.84e-16 | 0.0021% (3064) |
|           tan |   Wide | uFP64_Exact_Native | 147849216 |    472x |   3.166 ms | 0.51% |   3.150 ms | 0.52% |  46.937G |    472x |   3.146 ms | rel 2.93e-16 | 0.0035% (5126) |
|        sincos |   Wide | uFP64_Exact_Native | 147849216 |    420x |   3.376 ms | 0.36% |   3.359 ms | 0.36% |  44.012G |    420x |   3.354 ms | rel 3.56e-16 | 0.0042% (6166) |
|         sinpi |   Wide | uFP64_Exact_Native | 147849216 |    352x |   2.244 ms | 0.56% |   2.228 ms | 0.57% |  66.370G |    352x |   2.223 ms | rel 6.21e-16 |  0.0002% (230) |
|         cospi |   Wide | uFP64_Exact_Native | 147849216 |    518x |   2.256 ms | 0.29% |   2.240 ms | 0.29% |  66.014G |    518x |   2.235 ms | rel 4.34e-16 |  0.0002% (263) |
|      sincospi |   Wide | uFP64_Exact_Native | 147849216 |    404x |   3.313 ms | 0.39% |   3.297 ms | 0.40% |  44.850G |    404x |   3.291 ms | rel 1.82e-15 | 0.0012% (1795) |
|          atan |   Wide | uFP64_Exact_Native | 147849216 |    414x |   2.953 ms | 0.30% |   2.936 ms | 0.30% |  50.349G |    414x |   2.933 ms | rel 8.48e-16 |  0.0002% (352) |
|         atan2 |   Wide | uFP64_Exact_Native | 147849216 |    344x |   3.112 ms | 0.35% |   3.096 ms | 0.35% |  47.757G |    344x |   3.094 ms | rel 6.53e-16 |  0.0003% (493) |
|          asin |   Wide | uFP64_Exact_Native | 147849216 |    322x |   5.455 ms | 0.07% |   5.439 ms | 0.07% |  27.185G |    322x |   5.436 ms | rel 2.03e-15 |   0.0000% (35) |
|          acos |   Wide | uFP64_Exact_Native | 147849216 |    328x |   5.977 ms | 0.05% |   5.961 ms | 0.05% |  24.804G |    328x |   5.957 ms | rel 2.86e-16 |   0.0000% (36) |
|           pow |   Wide | uFP64_Exact_Native | 147849216 |    528x |   8.762 ms | 0.36% |   8.745 ms | 0.36% |  16.906G |    528x |   8.743 ms | rel 3.90e-16 | 0.0063% (9324) |
|          powi |   Wide | uFP64_Exact_Native | 147849216 |    366x |   1.657 ms | 0.36% |   1.641 ms | 0.35% |  90.096G |    366x |   1.639 ms | rel 6.62e-13 |  0.0001% (105) |
|          cbrt |   Wide | uFP64_Exact_Native | 147849216 |    498x |   1.320 ms | 0.16% |   1.303 ms | 0.14% | 113.427G |    498x |   1.300 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide | uFP64_Exact_Native | 147849216 |    398x |   1.609 ms | 0.13% |   1.593 ms | 0.11% |  92.839G |    398x |   1.589 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide | uFP64_Exact_Native | 147849216 |    306x |   1.466 ms | 0.11% |   1.449 ms | 0.10% | 102.008G |    361x |   1.447 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide | uFP64_Exact_Native | 147849216 |    518x |   1.745 ms | 0.07% |   1.729 ms | 0.06% |  85.505G |    518x |   1.726 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide | uFP64_Exact_Native | 147849216 |    312x |   1.689 ms | 0.08% |   1.673 ms | 0.06% |  88.373G |    313x |   1.670 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide | uFP64_Exact_Native | 147849216 |    300x |   1.891 ms | 0.08% |   1.875 ms | 0.06% |  78.864G |    300x |   1.871 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide | uFP64_Exact_Native | 147849216 |    370x |   1.996 ms | 0.10% |   1.980 ms | 0.08% |  74.670G |    370x |   1.976 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide | uFP64_Exact_Native | 147849216 |    328x |   2.184 ms | 0.08% |   2.167 ms | 0.07% |  68.219G |    328x |   2.164 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide | uFP64_Exact_Native | 147849216 |    316x |   1.941 ms | 0.09% |   1.925 ms | 0.07% |  76.820G |    316x |   1.921 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide | uFP64_Exact_Native | 147849216 |    310x |   2.148 ms | 0.08% |   2.132 ms | 0.08% |  69.357G |    310x |   2.128 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide | uFP64_Exact_Native | 147849216 |    408x |   3.780 ms | 0.29% |   3.764 ms | 0.29% |  39.282G |    408x |   3.761 ms | rel 4.23e-16 |  0.0001% (195) |
|          cosh |   Wide | uFP64_Exact_Native | 147849216 |    406x |   2.795 ms | 0.33% |   2.778 ms | 0.33% |  53.213G |    406x |   2.775 ms | rel 2.10e-16 |  0.0001% (104) |
|          tanh |   Wide | uFP64_Exact_Native | 147849216 |    376x |   3.530 ms | 0.20% |   3.513 ms | 0.20% |  42.081G |    376x |   3.509 ms | rel 6.44e-16 |  0.0001% (195) |
|         asinh |   Wide | uFP64_Exact_Native | 147849216 |    476x |   4.905 ms | 0.51% |   4.888 ms | 0.52% |  30.246G |    476x |   4.884 ms | rel 3.42e-15 |  0.0001% (124) |
|         acosh |   Wide | uFP64_Exact_Native | 147849216 |    382x |   5.493 ms | 0.20% |   5.477 ms | 0.20% |  26.997G |    382x |   5.474 ms | rel 3.73e-16 |  0.0002% (230) |
|         atanh |   Wide | uFP64_Exact_Native | 147849216 |    372x |   4.476 ms | 0.26% |   4.460 ms | 0.26% |  33.153G |    372x |   4.457 ms | rel 3.15e-15 | 0.0007% (1057) |
|           erf |   Wide | uFP64_Exact_Native | 147849216 |    606x |   6.618 ms | 0.45% |   6.601 ms | 0.45% |  22.398G |    606x |   6.597 ms | rel 6.02e-16 |  0.0006% (858) |
|          erfc |   Wide | uFP64_Exact_Native | 147849216 |    578x |   7.155 ms | 0.44% |   7.139 ms | 0.44% |  20.710G |    578x |   7.134 ms | rel 3.59e-16 | 0.0016% (2383) |
|         erfcx |   Wide | uFP64_Exact_Native | 147849216 |    540x |   9.550 ms | 0.14% |   9.533 ms | 0.14% |  15.509G |    540x |   9.529 ms | rel 3.49e-16 |  0.0001% (194) |
|        erfinv |   Wide | uFP64_Exact_Native | 147849216 |    360x |   7.285 ms | 0.16% |   7.268 ms | 0.16% |  20.343G |    360x |   7.262 ms | rel 7.62e-15 |   0.0000% (17) |
|       erfcinv |   Wide | uFP64_Exact_Native | 147849216 |    354x |   6.510 ms | 0.03% |   6.494 ms | 0.02% |  22.768G |    354x |   6.487 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide | uFP64_Exact_Native | 147849216 |    438x |   8.214 ms | 0.19% |   8.197 ms | 0.19% |  18.037G |    438x |   8.194 ms | rel 2.20e-16 |  0.0005% (719) |
|    normcdfinv |   Wide | uFP64_Exact_Native | 147849216 |    342x |   8.470 ms | 0.41% |   8.453 ms | 0.42% |  17.490G |    342x |   8.449 ms | rel 1.39e-15 |   0.0000% (18) |
|        lgamma |   Wide | uFP64_Exact_Native | 147849216 |    538x |  21.068 ms | 0.22% |  21.051 ms | 0.22% |   7.023G |    538x |  21.037 ms | rel 4.29e-16 |  0.0002% (228) |
|        tgamma |   Wide | uFP64_Exact_Native | 147849216 |    577x |  25.902 ms | 0.21% |  25.885 ms | 0.21% |   5.712G |    577x |  25.872 ms | rel 3.42e-16 |  0.0002% (332) |
| cyl_bessel_i0 |   Wide | uFP64_Exact_Native | 147849216 |    376x |   8.911 ms | 0.04% |   8.894 ms | 0.04% |  16.623G |    376x |   8.892 ms | rel 3.59e-16 |   0.0000% (18) |
| cyl_bessel_i1 |   Wide | uFP64_Exact_Native | 147849216 |    364x |   9.013 ms | 0.03% |   8.997 ms | 0.03% |  16.433G |    364x |   8.994 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide | uFP64_Exact_Native | 147849216 |    442x |  10.881 ms | 0.28% |  10.864 ms | 0.28% |  13.609G |    442x |  10.860 ms | rel 1.15e-14 |  0.0005% (740) |
|            j1 |   Wide | uFP64_Exact_Native | 147849216 |    514x |  11.505 ms | 0.56% |  11.489 ms | 0.56% |  12.869G |    514x |  11.485 ms | rel 9.83e-13 | 0.0011% (1605) |
|            y0 |   Wide | uFP64_Exact_Native | 147849216 |    866x |  14.802 ms | 0.56% |  14.786 ms | 0.56% |  10.000G |    866x |  14.786 ms | rel 2.01e-13 | 0.0022% (3269) |
|            y1 |   Wide | uFP64_Exact_Native | 147849216 |    576x |  12.546 ms | 0.38% |  12.529 ms | 0.38% |  11.800G |    576x |  12.521 ms | rel 1.41e-14 |  0.0006% (838) |
|            jn |   Wide | uFP64_Exact_Native | 147849216 |    210x |  71.647 ms | 0.08% |  71.629 ms | 0.08% |   2.064G |    210x |  71.613 ms | rel 4.62e-13 |  0.0006% (882) |
|            yn |   Wide | uFP64_Exact_Native | 147849216 |    380x |  39.413 ms | 0.11% |  39.396 ms | 0.11% |   3.753G |    380x |  39.371 ms | rel 6.55e-16 |  0.0003% (405) |
|           log | Narrow |        uFP64_Exact | 147849216 |    386x |   2.727 ms | 0.47% |   2.711 ms | 0.47% |  54.542G |    386x |   2.707 ms | rel 1.54e-16 | 0.0008% (1195) |
|          log2 | Narrow |        uFP64_Exact | 147849216 |    400x |   2.853 ms | 0.36% |   2.837 ms | 0.36% |  52.119G |    400x |   2.834 ms | rel 4.11e-16 | 0.0008% (1119) |
|         log10 | Narrow |        uFP64_Exact | 147849216 |    344x |   2.929 ms | 0.35% |   2.913 ms | 0.35% |  50.757G |    344x |   2.912 ms | rel 3.50e-16 | 0.0007% (1057) |
|         log1p | Narrow |        uFP64_Exact | 147849216 |    388x |   3.330 ms | 0.37% |   3.313 ms | 0.37% |  44.622G |    388x |   3.312 ms | rel 2.87e-16 | 0.0008% (1159) |
|           exp | Narrow |        uFP64_Exact | 147849216 |    318x |   1.852 ms | 0.51% |   1.836 ms | 0.51% |  80.540G |    318x |   1.835 ms | rel 2.70e-16 |  0.0001% (151) |
|          exp2 | Narrow |        uFP64_Exact | 147849216 |    448x |   1.966 ms | 0.20% |   1.949 ms | 0.19% |  75.846G |    448x |   1.949 ms | rel 3.17e-16 |  0.0001% (142) |
|         exp10 | Narrow |        uFP64_Exact | 147849216 |    314x |   1.933 ms | 0.11% |   1.917 ms | 0.09% |  77.144G |    314x |   1.916 ms | rel 2.72e-16 |   0.0001% (75) |
|         expm1 | Narrow |        uFP64_Exact | 147849216 |    330x |   2.101 ms | 0.92% |   2.085 ms | 0.93% |  70.924G |    330x |   2.084 ms | rel 3.48e-16 |  0.0004% (604) |
|           sin | Narrow |        uFP64_Exact | 147849216 |    350x |   1.932 ms | 0.80% |   1.915 ms | 0.81% |  77.190G |    350x |   1.914 ms | rel 2.38e-16 |  0.0001% (206) |
|           cos | Narrow |        uFP64_Exact | 147849216 |    338x |   1.849 ms | 0.24% |   1.832 ms | 0.24% |  80.691G |    338x |   1.831 ms | rel 2.58e-16 |  0.0001% (155) |
|           tan | Narrow |        uFP64_Exact | 147849216 |    482x |   2.556 ms | 0.42% |   2.540 ms | 0.42% |  58.215G |    482x |   2.537 ms | rel 2.04e-16 |  0.0002% (280) |
|        sincos | Narrow |        uFP64_Exact | 147849216 |    428x |   2.710 ms | 0.24% |   2.694 ms | 0.24% |  54.887G |    428x |   2.691 ms | rel 1.67e-16 |  0.0002% (361) |
|         sinpi | Narrow |        uFP64_Exact | 147849216 |    332x |   1.969 ms | 0.36% |   1.953 ms | 0.36% |  75.716G |    332x |   1.951 ms | rel 2.49e-16 |  0.0002% (253) |
|         cospi | Narrow |        uFP64_Exact | 147849216 |    354x |   2.057 ms | 0.49% |   2.040 ms | 0.49% |  72.458G |    354x |   2.040 ms | rel 7.60e-13 |  0.0002% (274) |
|      sincospi | Narrow |        uFP64_Exact | 147849216 |    532x |   2.889 ms | 0.65% |   2.873 ms | 0.65% |  51.468G |    532x |   2.871 ms | rel 2.65e-16 | 0.0011% (1687) |
|          atan | Narrow |        uFP64_Exact | 147849216 |    618x |   2.460 ms | 0.51% |   2.444 ms | 0.51% |  60.497G |    618x |   2.441 ms | rel 2.47e-16 |  0.0004% (569) |
|         atan2 | Narrow |        uFP64_Exact | 147849216 |    488x |   2.581 ms | 0.74% |   2.564 ms | 0.75% |  57.660G |    488x |   2.563 ms | rel 3.14e-16 |  0.0004% (569) |
|          asin | Narrow |        uFP64_Exact | 147849216 |    356x |   4.953 ms | 0.04% |   4.937 ms | 0.04% |  29.946G |    356x |   4.935 ms | rel 4.11e-16 |   0.0000% (20) |
|          acos | Narrow |        uFP64_Exact | 147849216 |    814x |   4.567 ms | 0.07% |   4.550 ms | 0.07% |  32.492G |    814x |   4.548 ms | rel 2.18e-16 |   0.0000% (36) |
|           pow | Narrow |        uFP64_Exact | 147849216 |    672x |   7.043 ms | 0.85% |   7.026 ms | 0.86% |  21.042G |    672x |   7.020 ms | rel 2.99e-16 | 0.0061% (9088) |
|          powi | Narrow |        uFP64_Exact | 147849216 |    374x |   1.482 ms | 1.05% |   1.466 ms | 1.06% | 100.886G |    374x |   1.463 ms | rel 3.70e-16 |   0.0001% (74) |
|          cbrt | Narrow |        uFP64_Exact | 147849216 |    468x |   1.246 ms | 0.15% |   1.229 ms | 0.11% | 120.277G |    468x |   1.225 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow |        uFP64_Exact | 147849216 |    356x |   1.526 ms | 0.12% |   1.510 ms | 0.10% |  97.918G |    356x |   1.506 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow |        uFP64_Exact | 147849216 |     10x |   1.213 ms | 0.07% |   1.196 ms | 0.00% | 123.616G |    438x |   1.193 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow |        uFP64_Exact | 147849216 |    308x |   1.554 ms | 0.12% |   1.538 ms | 0.11% |  96.121G |    341x |   1.535 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow |        uFP64_Exact | 147849216 |    358x |   1.410 ms | 0.13% |   1.393 ms | 0.11% | 106.102G |    377x |   1.390 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow |        uFP64_Exact | 147849216 |    308x |   1.587 ms | 0.12% |   1.571 ms | 0.11% |  94.106G |    334x |   1.567 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow |        uFP64_Exact | 147849216 |    366x |   1.723 ms | 0.11% |   1.706 ms | 0.10% |  86.648G |    366x |   1.703 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow |        uFP64_Exact | 147849216 |    396x |   1.867 ms | 0.11% |   1.851 ms | 0.10% |  79.883G |    396x |   1.847 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow |        uFP64_Exact | 147849216 |    332x |   1.474 ms | 0.12% |   1.458 ms | 0.11% | 101.403G |    360x |   1.454 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow |        uFP64_Exact | 147849216 |    340x |   1.676 ms | 0.10% |   1.660 ms | 0.09% |  89.090G |    340x |   1.656 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow |        uFP64_Exact | 147849216 |    446x |   1.512 ms | 0.54% |   1.496 ms | 0.54% |  98.846G |    446x |   1.494 ms | rel 4.19e-16 |  0.0002% (281) |
|          cosh | Narrow |        uFP64_Exact | 147849216 |    422x |   2.447 ms | 0.32% |   2.431 ms | 0.32% |  60.830G |    422x |   2.429 ms | rel 3.91e-16 |  0.0001% (129) |
|          tanh | Narrow |        uFP64_Exact | 147849216 |    354x |   2.819 ms | 0.33% |   2.803 ms | 0.34% |  52.748G |    354x |   2.802 ms | rel 2.49e-16 |  0.0002% (278) |
|         asinh | Narrow |        uFP64_Exact | 147849216 |    426x |   4.143 ms | 0.38% |   4.126 ms | 0.38% |  35.831G |    426x |   4.122 ms | rel 2.44e-16 |  0.0002% (292) |
|         acosh | Narrow |        uFP64_Exact | 147849216 |    332x |   4.756 ms | 0.14% |   4.740 ms | 0.14% |  31.195G |    332x |   4.739 ms | rel 3.55e-16 |  0.0002% (266) |
|         atanh | Narrow |        uFP64_Exact | 147849216 |    402x |   4.404 ms | 0.61% |   4.388 ms | 0.61% |  33.696G |    402x |   4.387 ms | rel 3.98e-16 | 0.0007% (1098) |
|           erf | Narrow |        uFP64_Exact | 147849216 |    420x |   3.027 ms | 0.24% |   3.011 ms | 0.23% |  49.104G |    420x |   3.009 ms | rel 2.25e-16 |  0.0002% (279) |
|          erfc | Narrow |        uFP64_Exact | 147849216 |    490x |   3.223 ms | 0.48% |   3.206 ms | 0.48% |  46.116G |    490x |   3.204 ms | rel 2.34e-16 | 0.0015% (2245) |
|         erfcx | Narrow |        uFP64_Exact | 147849216 |    326x |   2.645 ms | 0.32% |   2.628 ms | 0.32% |  56.253G |    326x |   2.627 ms | rel 3.57e-16 |   0.0000% (59) |
|        erfinv | Narrow |        uFP64_Exact | 147849216 |    480x |   4.230 ms | 0.52% |   4.213 ms | 0.52% |  35.090G |    480x |   4.206 ms | rel 4.54e-16 |    0.0000% (6) |
|       erfcinv | Narrow |        uFP64_Exact | 147849216 |    388x |   4.444 ms | 0.35% |   4.428 ms | 0.35% |  33.390G |    388x |   4.423 ms | rel 5.58e-16 |    0.0000% (7) |
|       normcdf | Narrow |        uFP64_Exact | 147849216 |    390x |   3.437 ms | 0.99% |   3.421 ms | 1.00% |  43.223G |    390x |   3.416 ms | rel 3.25e-16 |  0.0002% (265) |
|    normcdfinv | Narrow |        uFP64_Exact | 147849216 |    372x |   4.411 ms | 0.20% |   4.395 ms | 0.19% |  33.641G |    372x |   4.391 ms | rel 1.09e-13 |   0.0000% (13) |
|        lgamma | Narrow |        uFP64_Exact | 147849216 |    484x |   8.752 ms | 0.39% |   8.736 ms | 0.39% |  16.924G |    484x |   8.734 ms | rel 3.87e-16 |  0.0001% (160) |
|        tgamma | Narrow |        uFP64_Exact | 147849216 |    516x |   4.746 ms | 0.20% |   4.730 ms | 0.20% |  31.259G |    516x |   4.728 ms | rel 3.40e-16 |  0.0001% (113) |
| cyl_bessel_i0 | Narrow |        uFP64_Exact | 147849216 |    306x |   2.218 ms | 0.19% |   2.201 ms | 0.19% |  67.165G |    306x |   2.199 ms | rel 2.08e-16 |    0.0000% (9) |
| cyl_bessel_i1 | Narrow |        uFP64_Exact | 147849216 |    510x |   2.469 ms | 0.10% |   2.453 ms | 0.10% |  60.279G |    510x |   2.449 ms | rel 4.30e-16 |    0.0000% (9) |
|            j0 | Narrow |        uFP64_Exact | 147849216 |    346x |   2.773 ms | 0.10% |   2.757 ms | 0.09% |  53.627G |    346x |   2.755 ms | rel 5.91e-16 |   0.0000% (34) |
|            j1 | Narrow |        uFP64_Exact | 147849216 |    336x |   3.229 ms | 0.20% |   3.212 ms | 0.20% |  46.023G |    336x |   3.209 ms | rel 2.29e-16 |  0.0001% (112) |
|            y0 | Narrow |        uFP64_Exact | 147849216 |    488x |   4.030 ms | 0.36% |   4.014 ms | 0.36% |  36.835G |    488x |   4.012 ms | rel 4.94e-16 |  0.0001% (145) |
|            y1 | Narrow |        uFP64_Exact | 147849216 |    370x |   4.116 ms | 0.27% |   4.100 ms | 0.27% |  36.065G |    370x |   4.097 ms | rel 5.40e-16 |  0.0002% (330) |
|            jn | Narrow |        uFP64_Exact | 147849216 |    476x |  26.174 ms | 0.02% |  26.158 ms | 0.02% |   5.652G |    476x |  26.155 ms | rel 4.24e-16 |   0.0000% (18) |
|            yn | Narrow |        uFP64_Exact | 147849216 |    586x |  15.644 ms | 0.64% |  15.627 ms | 0.64% |   9.461G |    586x |  15.625 ms | rel 7.72e-16 |   0.0000% (73) |
|           log |   Wide |        uFP64_Exact | 147849216 |    396x |   3.679 ms | 0.72% |   3.662 ms | 0.72% |  40.373G |    396x |   3.661 ms |        0 ULP | 0.0008% (1176) |
|          log2 |   Wide |        uFP64_Exact | 147849216 |    458x |   3.912 ms | 0.64% |   3.895 ms | 0.64% |  37.955G |    458x |   3.897 ms | rel 2.50e-14 |  0.0006% (953) |
|         log10 |   Wide |        uFP64_Exact | 147849216 |    560x |   3.993 ms | 0.94% |   3.976 ms | 0.94% |  37.182G |    560x |   3.976 ms | rel 2.68e-14 | 0.0010% (1499) |
|         log1p |   Wide |        uFP64_Exact | 147849216 |    342x |   5.995 ms | 0.18% |   5.979 ms | 0.18% |  24.729G |    342x |   5.975 ms |        0 ULP |  0.0006% (863) |
|           exp |   Wide |        uFP64_Exact | 147849216 |    372x |   2.110 ms | 0.29% |   2.094 ms | 0.29% |  70.612G |    372x |   2.091 ms | rel 1.98e-16 |   0.0000% (54) |
|          exp2 |   Wide |        uFP64_Exact | 147849216 |    356x |   2.247 ms | 0.16% |   2.231 ms | 0.16% |  66.284G |    356x |   2.228 ms | rel 2.03e-16 |  0.0001% (124) |
|         exp10 |   Wide |        uFP64_Exact | 147849216 |    324x |   2.195 ms | 0.12% |   2.179 ms | 0.11% |  67.849G |    324x |   2.176 ms | rel 3.90e-16 |   0.0000% (36) |
|         expm1 |   Wide |        uFP64_Exact | 147849216 |    374x |   2.600 ms | 0.36% |   2.583 ms | 0.37% |  57.240G |    374x |   2.579 ms | rel 1.98e-16 |  0.0003% (426) |
|           sin |   Wide |        uFP64_Exact | 147849216 |    504x |   2.282 ms | 0.37% |   2.266 ms | 0.37% |  65.253G |    504x |   2.262 ms | rel 1.32e-15 | 0.0021% (3102) |
|           cos |   Wide |        uFP64_Exact | 147849216 |    334x |   2.244 ms | 0.35% |   2.227 ms | 0.34% |  66.383G |    334x |   2.223 ms | rel 2.84e-16 | 0.0021% (3064) |
|           tan |   Wide |        uFP64_Exact | 147849216 |    382x |   3.166 ms | 0.48% |   3.150 ms | 0.48% |  46.941G |    382x |   3.148 ms | rel 2.93e-16 | 0.0035% (5126) |
|        sincos |   Wide |        uFP64_Exact | 147849216 |    470x |   3.377 ms | 0.36% |   3.361 ms | 0.35% |  43.995G |    470x |   3.356 ms | rel 3.56e-16 | 0.0042% (6166) |
|         sinpi |   Wide |        uFP64_Exact | 147849216 |    424x |   2.255 ms | 0.55% |   2.238 ms | 0.56% |  66.050G |    424x |   2.233 ms | rel 6.21e-16 |  0.0002% (230) |
|         cospi |   Wide |        uFP64_Exact | 147849216 |    500x |   2.251 ms | 0.31% |   2.235 ms | 0.31% |  66.159G |    500x |   2.230 ms | rel 4.34e-16 |  0.0002% (263) |
|      sincospi |   Wide |        uFP64_Exact | 147849216 |    514x |   3.308 ms | 0.40% |   3.291 ms | 0.40% |  44.925G |    514x |   3.284 ms | rel 1.82e-15 | 0.0012% (1795) |
|          atan |   Wide |        uFP64_Exact | 147849216 |    414x |   2.956 ms | 0.30% |   2.940 ms | 0.31% |  50.292G |    414x |   2.937 ms | rel 8.48e-16 |  0.0002% (352) |
|         atan2 |   Wide |        uFP64_Exact | 147849216 |    562x |   3.125 ms | 0.31% |   3.108 ms | 0.31% |  47.570G |    562x |   3.105 ms | rel 6.53e-16 |  0.0003% (493) |
|          asin |   Wide |        uFP64_Exact | 147849216 |    534x |   5.456 ms | 0.08% |   5.439 ms | 0.08% |  27.181G |    534x |   5.436 ms | rel 2.03e-15 |   0.0000% (35) |
|          acos |   Wide |        uFP64_Exact | 147849216 |    314x |   5.976 ms | 0.05% |   5.960 ms | 0.05% |  24.808G |    314x |   5.956 ms | rel 2.86e-16 |   0.0000% (36) |
|           pow |   Wide |        uFP64_Exact | 147849216 |    604x |   8.762 ms | 0.36% |   8.745 ms | 0.36% |  16.906G |    604x |   8.743 ms | rel 3.90e-16 | 0.0063% (9324) |
|          powi |   Wide |        uFP64_Exact | 147849216 |    334x |   1.657 ms | 0.34% |   1.641 ms | 0.33% |  90.112G |    334x |   1.638 ms | rel 6.62e-13 |  0.0001% (105) |
|          cbrt |   Wide |        uFP64_Exact | 147849216 |    300x |   1.319 ms | 0.15% |   1.303 ms | 0.14% | 113.470G |    402x |   1.300 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide |        uFP64_Exact | 147849216 |    430x |   1.606 ms | 0.12% |   1.590 ms | 0.11% |  92.983G |    430x |   1.586 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide |        uFP64_Exact | 147849216 |    318x |   1.475 ms | 0.11% |   1.459 ms | 0.10% | 101.331G |    359x |   1.456 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide |        uFP64_Exact | 147849216 |    310x |   1.757 ms | 0.08% |   1.741 ms | 0.05% |  84.933G |    310x |   1.738 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide |        uFP64_Exact | 147849216 |    310x |   1.694 ms | 0.09% |   1.678 ms | 0.06% |  88.113G |    312x |   1.675 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide |        uFP64_Exact | 147849216 |    306x |   1.897 ms | 0.07% |   1.881 ms | 0.05% |  78.620G |    306x |   1.877 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide |        uFP64_Exact | 147849216 |    334x |   2.001 ms | 0.11% |   1.985 ms | 0.08% |  74.482G |    334x |   1.981 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide |        uFP64_Exact | 147849216 |    404x |   2.197 ms | 0.08% |   2.181 ms | 0.07% |  67.790G |    404x |   2.178 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide |        uFP64_Exact | 147849216 |    318x |   1.940 ms | 0.07% |   1.923 ms | 0.06% |  76.869G |    318x |   1.920 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide |        uFP64_Exact | 147849216 |    498x |   2.147 ms | 0.09% |   2.131 ms | 0.08% |  69.383G |    498x |   2.127 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide |        uFP64_Exact | 147849216 |    368x |   3.784 ms | 0.28% |   3.767 ms | 0.28% |  39.245G |    368x |   3.764 ms | rel 4.23e-16 |  0.0001% (195) |
|          cosh |   Wide |        uFP64_Exact | 147849216 |    368x |   2.784 ms | 0.38% |   2.767 ms | 0.38% |  53.429G |    368x |   2.763 ms | rel 2.10e-16 |  0.0001% (104) |
|          tanh |   Wide |        uFP64_Exact | 147849216 |    528x |   3.532 ms | 0.19% |   3.515 ms | 0.19% |  42.060G |    528x |   3.512 ms | rel 6.44e-16 |  0.0001% (195) |
|         asinh |   Wide |        uFP64_Exact | 147849216 |    476x |   4.915 ms | 0.55% |   4.899 ms | 0.55% |  30.181G |    476x |   4.892 ms | rel 3.42e-15 |  0.0001% (124) |
|         acosh |   Wide |        uFP64_Exact | 147849216 |    348x |   5.506 ms | 0.26% |   5.489 ms | 0.26% |  26.934G |    348x |   5.482 ms | rel 3.73e-16 |  0.0002% (230) |
|         atanh |   Wide |        uFP64_Exact | 147849216 |    362x |   4.478 ms | 0.26% |   4.461 ms | 0.26% |  33.140G |    362x |   4.458 ms | rel 3.15e-15 | 0.0007% (1057) |
|           erf |   Wide |        uFP64_Exact | 147849216 |    614x |   6.618 ms | 0.44% |   6.602 ms | 0.45% |  22.396G |    614x |   6.597 ms | rel 6.02e-16 |  0.0006% (858) |
|          erfc |   Wide |        uFP64_Exact | 147849216 |    486x |   7.151 ms | 0.44% |   7.134 ms | 0.44% |  20.724G |    486x |   7.130 ms | rel 3.59e-16 | 0.0016% (2383) |
|         erfcx |   Wide |        uFP64_Exact | 147849216 |    508x |   9.549 ms | 0.14% |   9.532 ms | 0.14% |  15.510G |    508x |   9.530 ms | rel 3.49e-16 |  0.0001% (194) |
|        erfinv |   Wide |        uFP64_Exact | 147849216 |    396x |   7.280 ms | 0.18% |   7.263 ms | 0.18% |  20.355G |    396x |   7.259 ms | rel 7.62e-15 |   0.0000% (17) |
|       erfcinv |   Wide |        uFP64_Exact | 147849216 |    378x |   6.513 ms | 0.03% |   6.498 ms | 0.02% |  22.752G |    378x |   6.493 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide |        uFP64_Exact | 147849216 |    404x |   8.216 ms | 0.18% |   8.201 ms | 0.18% |  18.028G |    404x |   8.198 ms | rel 2.20e-16 |  0.0005% (719) |
|    normcdfinv |   Wide |        uFP64_Exact | 147849216 |    364x |   8.481 ms | 0.44% |   8.465 ms | 0.44% |  17.467G |    364x |   8.460 ms | rel 1.39e-15 |   0.0000% (18) |
|        lgamma |   Wide |        uFP64_Exact | 147849216 |    596x |  21.134 ms | 0.20% |  21.117 ms | 0.20% |   7.002G |    596x |  21.109 ms | rel 4.29e-16 |  0.0002% (228) |
|        tgamma |   Wide |        uFP64_Exact | 147849216 |    578x |  25.871 ms | 0.20% |  25.854 ms | 0.20% |   5.719G |    578x |  25.833 ms | rel 3.42e-16 |  0.0002% (332) |
| cyl_bessel_i0 |   Wide |        uFP64_Exact | 147849216 |    338x |   8.917 ms | 0.04% |   8.900 ms | 0.04% |  16.612G |    338x |   8.897 ms | rel 3.59e-16 |   0.0000% (18) |
| cyl_bessel_i1 |   Wide |        uFP64_Exact | 147849216 |    356x |   9.012 ms | 0.03% |   8.995 ms | 0.03% |  16.436G |    356x |   8.992 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide |        uFP64_Exact | 147849216 |    394x |  10.891 ms | 0.30% |  10.874 ms | 0.30% |  13.596G |    394x |  10.865 ms | rel 1.15e-14 |  0.0005% (740) |
|            j1 |   Wide |        uFP64_Exact | 147849216 |    602x |  11.487 ms | 0.57% |  11.471 ms | 0.57% |  12.889G |    602x |  11.469 ms | rel 9.83e-13 | 0.0011% (1605) |
|            y0 |   Wide |        uFP64_Exact | 147849216 |    658x |  14.812 ms | 0.61% |  14.795 ms | 0.61% |   9.993G |    658x |  14.787 ms | rel 2.01e-13 | 0.0022% (3269) |
|            y1 |   Wide |        uFP64_Exact | 147849216 |    588x |  12.580 ms | 0.38% |  12.563 ms | 0.38% |  11.768G |    588x |  12.559 ms | rel 1.41e-14 |  0.0006% (838) |
|            jn |   Wide |        uFP64_Exact | 147849216 |    210x |  71.648 ms | 0.08% |  71.630 ms | 0.08% |   2.064G |    210x |  71.615 ms | rel 4.62e-13 |  0.0006% (882) |
|            yn |   Wide |        uFP64_Exact | 147849216 |    380x |  39.382 ms | 0.12% |  39.364 ms | 0.12% |   3.756G |    380x |  39.338 ms | rel 6.55e-16 |  0.0003% (405) |
|           log | Narrow |        Native_FP64 | 147849216 |    498x |   5.667 ms | 0.03% |   5.651 ms | 0.02% |  26.163G |    498x |   5.649 ms |        0 ULP |              - |
|          log2 | Narrow |        Native_FP64 | 147849216 |    328x |   6.058 ms | 0.03% |   6.042 ms | 0.03% |  24.470G |    328x |   6.039 ms |        0 ULP |              - |
|         log10 | Narrow |        Native_FP64 | 147849216 |    316x |   6.058 ms | 0.03% |   6.041 ms | 0.02% |  24.473G |    316x |   6.039 ms |        0 ULP |              - |
|         log1p | Narrow |        Native_FP64 | 147849216 |    306x |   9.921 ms | 0.02% |   9.904 ms | 0.02% |  14.928G |    306x |   9.902 ms |        0 ULP |              - |
|           exp | Narrow |        Native_FP64 | 147849216 |    340x |   3.100 ms | 0.06% |   3.084 ms | 0.04% |  47.945G |    340x |   3.081 ms |        0 ULP |              - |
|          exp2 | Narrow |        Native_FP64 | 147849216 |    566x |   3.293 ms | 0.05% |   3.277 ms | 0.04% |  45.117G |    566x |   3.274 ms |        0 ULP |              - |
|         exp10 | Narrow |        Native_FP64 | 147849216 |    314x |   3.485 ms | 0.04% |   3.469 ms | 0.04% |  42.623G |    314x |   3.466 ms |        0 ULP |              - |
|         expm1 | Narrow |        Native_FP64 | 147849216 |    356x |   3.823 ms | 0.04% |   3.807 ms | 0.03% |  38.836G |    356x |   3.804 ms |        0 ULP |              - |
|           sin | Narrow |        Native_FP64 | 147849216 |    570x |   3.769 ms | 0.04% |   3.753 ms | 0.04% |  39.397G |    570x |   3.750 ms |        0 ULP |              - |
|           cos | Narrow |        Native_FP64 | 147849216 |    322x |   3.769 ms | 0.05% |   3.753 ms | 0.04% |  39.395G |    322x |   3.751 ms |        0 ULP |              - |
|           tan | Narrow |        Native_FP64 | 147849216 |    310x |   5.177 ms | 0.03% |   5.161 ms | 0.02% |  28.648G |    310x |   5.158 ms |        0 ULP |              - |
|        sincos | Narrow |        Native_FP64 | 147849216 |    306x |   4.979 ms | 0.03% |   4.962 ms | 0.02% |  29.795G |    306x |   4.960 ms |        0 ULP |              - |
|         sinpi | Narrow |        Native_FP64 | 147849216 |    488x |   3.595 ms | 0.05% |   3.579 ms | 0.04% |  41.310G |    488x |   3.576 ms |        0 ULP |              - |
|         cospi | Narrow |        Native_FP64 | 147849216 |    320x |   3.230 ms | 0.05% |   3.214 ms | 0.04% |  46.007G |    320x |   3.211 ms |        0 ULP |              - |
|      sincospi | Narrow |        Native_FP64 | 147849216 |    302x |   5.173 ms | 0.03% |   5.157 ms | 0.02% |  28.670G |    302x |   5.154 ms |        0 ULP |              - |
|          atan | Narrow |        Native_FP64 | 147849216 |    334x |   4.814 ms | 0.03% |   4.798 ms | 0.03% |  30.815G |    334x |   4.795 ms |        0 ULP |              - |
|         atan2 | Narrow |        Native_FP64 | 147849216 |    382x |   6.997 ms | 0.02% |   6.980 ms | 0.02% |  21.181G |    382x |   6.978 ms |        0 ULP |              - |
|          asin | Narrow |        Native_FP64 | 147849216 |    366x |   8.145 ms | 0.02% |   8.129 ms | 0.02% |  18.188G |    366x |   8.127 ms |        0 ULP |              - |
|          acos | Narrow |        Native_FP64 | 147849216 |    348x |   8.901 ms | 0.02% |   8.886 ms | 0.02% |  16.638G |    348x |   8.884 ms |        0 ULP |              - |
|           pow | Narrow |        Native_FP64 | 147849216 |    318x |  16.050 ms | 0.02% |  16.035 ms | 0.02% |   9.220G |    318x |  16.032 ms |        0 ULP |              - |
|          powi | Narrow |        Native_FP64 | 147849216 |    318x |  16.247 ms | 0.02% |  16.232 ms | 0.01% |   9.109G |    318x |  16.229 ms |        0 ULP |              - |
|          cbrt | Narrow |        Native_FP64 | 147849216 |    474x |   2.594 ms | 0.06% |   2.580 ms | 0.04% |  57.316G |    474x |   2.577 ms |        0 ULP |              - |
|         rcbrt | Narrow |        Native_FP64 | 147849216 |    356x |   3.163 ms | 0.05% |   3.148 ms | 0.04% |  46.966G |    356x |   3.146 ms |        0 ULP |              - |
|         hypot | Narrow |        Native_FP64 | 147849216 |    300x |   2.867 ms | 0.04% |   2.852 ms | 0.04% |  51.842G |    300x |   2.850 ms |        0 ULP |              - |
|        rhypot | Narrow |        Native_FP64 | 147849216 |    576x |   2.278 ms | 0.06% |   2.263 ms | 0.05% |  65.335G |    576x |   2.261 ms |        0 ULP |              - |
|        norm3d | Narrow |        Native_FP64 | 147849216 |    356x |   4.210 ms | 0.03% |   4.196 ms | 0.03% |  35.239G |    356x |   4.194 ms |        0 ULP |              - |
|        norm4d | Narrow |        Native_FP64 | 147849216 |    472x |   4.971 ms | 0.03% |   4.956 ms | 0.03% |  29.832G |    472x |   4.954 ms |        0 ULP |              - |
|       rnorm3d | Narrow |        Native_FP64 | 147849216 |    446x |   4.234 ms | 0.03% |   4.219 ms | 0.02% |  35.045G |    446x |   4.215 ms |        0 ULP |              - |
|       rnorm4d | Narrow |        Native_FP64 | 147849216 |    364x |   4.996 ms | 0.02% |   4.981 ms | 0.02% |  29.680G |    364x |   4.979 ms |        0 ULP |              - |
|          norm | Narrow |        Native_FP64 | 147849216 |    402x |   5.874 ms | 0.03% |   5.859 ms | 0.02% |  25.233G |    402x |   5.858 ms |        0 ULP |              - |
|         rnorm | Narrow |        Native_FP64 | 147849216 |    336x |   5.483 ms | 0.02% |   5.468 ms | 0.02% |  27.037G |    336x |   5.466 ms |        0 ULP |              - |
|          sinh | Narrow |        Native_FP64 | 147849216 |    390x |   1.921 ms | 0.07% |   1.906 ms | 0.05% |  77.574G |    390x |   1.903 ms |        0 ULP |              - |
|          cosh | Narrow |        Native_FP64 | 147849216 |    322x |   4.007 ms | 0.04% |   3.992 ms | 0.03% |  37.037G |    322x |   3.990 ms |        0 ULP |              - |
|          tanh | Narrow |        Native_FP64 | 147849216 |    396x |   7.205 ms | 0.03% |   7.190 ms | 0.02% |  20.562G |    396x |   7.189 ms |        0 ULP |              - |
|         asinh | Narrow |        Native_FP64 | 147849216 |    372x |  12.332 ms | 0.02% |  12.318 ms | 0.02% |  12.003G |    372x |  12.315 ms |        0 ULP |              - |
|         acosh | Narrow |        Native_FP64 | 147849216 |    416x |   7.872 ms | 0.02% |   7.857 ms | 0.02% |  18.817G |    416x |   7.856 ms |        0 ULP |              - |
|         atanh | Narrow |        Native_FP64 | 147849216 |    454x |   7.874 ms | 0.02% |   7.859 ms | 0.02% |  18.812G |    454x |   7.857 ms |        0 ULP |              - |
|           erf | Narrow |        Native_FP64 | 147849216 |    338x |   8.757 ms | 0.02% |   8.742 ms | 0.02% |  16.913G |    338x |   8.740 ms |        0 ULP |              - |
|          erfc | Narrow |        Native_FP64 | 147849216 |    462x |  11.889 ms | 0.02% |  11.874 ms | 0.02% |  12.452G |    462x |  11.871 ms |        0 ULP |              - |
|         erfcx | Narrow |        Native_FP64 | 147849216 |    406x |   7.901 ms | 0.02% |   7.886 ms | 0.02% |  18.747G |    406x |   7.884 ms |        0 ULP |              - |
|        erfinv | Narrow |        Native_FP64 | 147849216 |    324x |   9.509 ms | 0.02% |   9.494 ms | 0.02% |  15.573G |    324x |   9.492 ms |        0 ULP |              - |
|       erfcinv | Narrow |        Native_FP64 | 147849216 |    400x |  10.080 ms | 0.02% |  10.065 ms | 0.02% |  14.689G |    400x |  10.063 ms |        0 ULP |              - |
|       normcdf | Narrow |        Native_FP64 | 147849216 |    816x |  13.998 ms | 0.02% |  13.983 ms | 0.02% |  10.573G |    816x |  13.980 ms |        0 ULP |              - |
|    normcdfinv | Narrow |        Native_FP64 | 147849216 |    366x |  10.853 ms | 0.02% |  10.838 ms | 0.02% |  13.641G |    366x |  10.835 ms |        0 ULP |              - |
|        lgamma | Narrow |        Native_FP64 | 147849216 |    378x |  13.387 ms | 0.03% |  13.372 ms | 0.03% |  11.057G |    378x |  13.369 ms |        0 ULP |              - |
|        tgamma | Narrow |        Native_FP64 | 147849216 |    592x |   6.024 ms | 0.03% |   6.009 ms | 0.02% |  24.604G |    592x |   6.007 ms |        0 ULP |              - |
| cyl_bessel_i0 | Narrow |        Native_FP64 | 147849216 |    406x |   3.867 ms | 0.04% |   3.852 ms | 0.03% |  38.380G |    406x |   3.850 ms |        0 ULP |              - |
| cyl_bessel_i1 | Narrow |        Native_FP64 | 147849216 |    306x |   4.044 ms | 0.31% |   4.029 ms | 0.02% |  36.701G |    306x |   4.026 ms |        0 ULP |              - |
|            j0 | Narrow |        Native_FP64 | 147849216 |    334x |   4.261 ms | 0.03% |   4.246 ms | 0.03% |  34.818G |    334x |   4.245 ms |        0 ULP |              - |
|            j1 | Narrow |        Native_FP64 | 147849216 |    438x |   4.260 ms | 0.03% |   4.245 ms | 0.03% |  34.826G |    438x |   4.243 ms |        0 ULP |              - |
|            y0 | Narrow |        Native_FP64 | 147849216 |    430x |  12.984 ms | 0.02% |  12.969 ms | 0.02% |  11.400G |    430x |  12.966 ms |        0 ULP |              - |
|            y1 | Narrow |        Native_FP64 | 147849216 |    512x |  13.463 ms | 0.02% |  13.448 ms | 0.02% |  10.994G |    512x |  13.446 ms |        0 ULP |              - |
|            jn | Narrow |        Native_FP64 | 147849216 |    272x |  55.244 ms | 0.01% |  55.228 ms | 0.01% |   2.677G |    272x |  55.229 ms |        0 ULP |              - |
|            yn | Narrow |        Native_FP64 | 147849216 |    308x |  29.882 ms | 0.02% |  29.867 ms | 0.02% |   4.950G |    308x |  29.866 ms |        0 ULP |              - |
|           log |   Wide |        Native_FP64 | 147849216 |    326x |   5.883 ms | 0.03% |   5.868 ms | 0.02% |  25.194G |    326x |   5.865 ms |        0 ULP |              - |
|          log2 |   Wide |        Native_FP64 | 147849216 |    390x |   6.265 ms | 0.03% |   6.250 ms | 0.03% |  23.656G |    390x |   6.247 ms |        0 ULP |              - |
|         log10 |   Wide |        Native_FP64 | 147849216 |    394x |   6.265 ms | 0.03% |   6.250 ms | 0.02% |  23.656G |    394x |   6.247 ms |        0 ULP |              - |
|         log1p |   Wide |        Native_FP64 | 147849216 |    558x |  10.152 ms | 0.02% |  10.138 ms | 0.02% |  14.584G |    558x |  10.137 ms |        0 ULP |              - |
|           exp |   Wide |        Native_FP64 | 147849216 |    300x |   3.301 ms | 0.02% |   3.287 ms | 0.02% |  44.984G |    300x |   3.284 ms |        0 ULP |              - |
|          exp2 |   Wide |        Native_FP64 | 147849216 |    394x |   3.494 ms | 0.03% |   3.479 ms | 0.03% |  42.492G |    394x |   3.476 ms |        0 ULP |              - |
|         exp10 |   Wide |        Native_FP64 | 147849216 |    470x |   3.683 ms | 0.04% |   3.668 ms | 0.04% |  40.305G |    470x |   3.666 ms |        0 ULP |              - |
|         expm1 |   Wide |        Native_FP64 | 147849216 |    472x |   4.416 ms | 0.04% |   4.401 ms | 0.03% |  33.593G |    472x |   4.399 ms |        0 ULP |              - |
|           sin |   Wide |        Native_FP64 | 147849216 |    464x |   4.015 ms | 0.04% |   4.000 ms | 0.04% |  36.961G |    464x |   3.998 ms |        0 ULP |              - |
|           cos |   Wide |        Native_FP64 | 147849216 |    376x |   4.014 ms | 0.04% |   3.999 ms | 0.04% |  36.970G |    376x |   3.997 ms |        0 ULP |              - |
|           tan |   Wide |        Native_FP64 | 147849216 |    420x |   6.732 ms | 0.04% |   6.717 ms | 0.03% |  22.011G |    420x |   6.714 ms |        0 ULP |              - |
|        sincos |   Wide |        Native_FP64 | 147849216 |    388x |   5.180 ms | 0.03% |   5.165 ms | 0.03% |  28.625G |    388x |   5.162 ms |        0 ULP |              - |
|         sinpi |   Wide |        Native_FP64 | 147849216 |    302x |   3.777 ms | 0.03% |   3.762 ms | 0.03% |  39.303G |    302x |   3.760 ms |        0 ULP |              - |
|         cospi |   Wide |        Native_FP64 | 147849216 |    312x |   3.401 ms | 0.04% |   3.387 ms | 0.04% |  43.657G |    312x |   3.385 ms |        0 ULP |              - |
|      sincospi |   Wide |        Native_FP64 | 147849216 |    440x |   5.373 ms | 0.02% |   5.358 ms | 0.02% |  27.592G |    440x |   5.356 ms |        0 ULP |              - |
|          atan |   Wide |        Native_FP64 | 147849216 |    404x |   5.736 ms | 0.03% |   5.721 ms | 0.02% |  25.842G |    404x |   5.719 ms |        0 ULP |              - |
|         atan2 |   Wide |        Native_FP64 | 147849216 |    324x |   7.209 ms | 0.03% |   7.194 ms | 0.03% |  20.552G |    324x |   7.192 ms |        0 ULP |              - |
|          asin |   Wide |        Native_FP64 | 147849216 |    406x |   8.360 ms | 0.02% |   8.345 ms | 0.02% |  17.716G |    406x |   8.345 ms |        0 ULP |              - |
|          acos |   Wide |        Native_FP64 | 147849216 |    350x |   9.131 ms | 0.02% |   9.117 ms | 0.02% |  16.218G |    350x |   9.115 ms |        0 ULP |              - |
|           pow |   Wide |        Native_FP64 | 147849216 |    554x |  16.258 ms | 0.02% |  16.243 ms | 0.02% |   9.102G |    554x |  16.244 ms |        0 ULP |              - |
|          powi |   Wide |        Native_FP64 | 147849216 |    318x |  16.453 ms | 0.02% |  16.438 ms | 0.02% |   8.994G |    318x |  16.439 ms |        0 ULP |              - |
|          cbrt |   Wide |        Native_FP64 | 147849216 |    402x |   2.805 ms | 0.05% |   2.791 ms | 0.04% |  52.980G |    402x |   2.789 ms |        0 ULP |              - |
|         rcbrt |   Wide |        Native_FP64 | 147849216 |    416x |   3.375 ms | 0.04% |   3.361 ms | 0.03% |  43.993G |    416x |   3.359 ms |        0 ULP |              - |
|         hypot |   Wide |        Native_FP64 | 147849216 |    304x |   3.072 ms | 0.05% |   3.057 ms | 0.03% |  48.358G |    304x |   3.055 ms |        0 ULP |              - |
|        rhypot |   Wide |        Native_FP64 | 147849216 |    640x |   2.488 ms | 0.04% |   2.474 ms | 0.03% |  59.770G |    640x |   2.470 ms |        0 ULP |              - |
|        norm3d |   Wide |        Native_FP64 | 147849216 |    452x |   4.417 ms | 0.04% |   4.402 ms | 0.03% |  33.585G |    452x |   4.400 ms |        0 ULP |              - |
|        norm4d |   Wide |        Native_FP64 | 147849216 |    444x |   5.178 ms | 0.03% |   5.163 ms | 0.03% |  28.635G |    444x |   5.162 ms |        0 ULP |              - |
|       rnorm3d |   Wide |        Native_FP64 | 147849216 |    748x |   4.428 ms | 0.03% |   4.413 ms | 0.03% |  33.500G |    748x |   4.411 ms |        0 ULP |              - |
|       rnorm4d |   Wide |        Native_FP64 | 147849216 |    330x |   5.193 ms | 0.03% |   5.178 ms | 0.03% |  28.552G |    330x |   5.174 ms |        0 ULP |              - |
|          norm |   Wide |        Native_FP64 | 147849216 |    432x |   6.075 ms | 0.03% |   6.060 ms | 0.02% |  24.396G |    432x |   6.058 ms |        0 ULP |              - |
|         rnorm |   Wide |        Native_FP64 | 147849216 |    352x |   5.686 ms | 0.03% |   5.671 ms | 0.03% |  26.071G |    352x |   5.669 ms |        0 ULP |              - |
|          sinh |   Wide |        Native_FP64 | 147849216 |    432x |   7.723 ms | 0.03% |   7.708 ms | 0.03% |  19.181G |    432x |   7.705 ms |        0 ULP |              - |
|          cosh |   Wide |        Native_FP64 | 147849216 |    348x |   4.212 ms | 0.03% |   4.197 ms | 0.03% |  35.224G |    348x |   4.194 ms |        0 ULP |              - |
|          tanh |   Wide |        Native_FP64 | 147849216 |    444x |   7.424 ms | 0.03% |   7.410 ms | 0.02% |  19.954G |    444x |   7.407 ms |        0 ULP |              - |
|         asinh |   Wide |        Native_FP64 | 147849216 |    306x |  12.548 ms | 0.02% |  12.533 ms | 0.02% |  11.797G |    306x |  12.531 ms |        0 ULP |              - |
|         acosh |   Wide |        Native_FP64 | 147849216 |    544x |  12.151 ms | 0.02% |  12.136 ms | 0.02% |  12.183G |    544x |  12.135 ms |        0 ULP |              - |
|         atanh |   Wide |        Native_FP64 | 147849216 |    428x |   8.088 ms | 0.03% |   8.074 ms | 0.03% |  18.312G |    428x |   8.072 ms |        0 ULP |              - |
|           erf |   Wide |        Native_FP64 | 147849216 |    476x |   8.959 ms | 0.02% |   8.944 ms | 0.02% |  16.530G |    476x |   8.942 ms |        0 ULP |              - |
|          erfc |   Wide |        Native_FP64 | 147849216 |    336x |  12.095 ms | 0.02% |  12.080 ms | 0.02% |  12.239G |    336x |  12.079 ms |        0 ULP |              - |
|         erfcx |   Wide |        Native_FP64 | 147849216 |    338x |  14.519 ms | 0.02% |  14.504 ms | 0.02% |  10.194G |    338x |  14.503 ms |        0 ULP |              - |
|        erfinv |   Wide |        Native_FP64 | 147849216 |    470x |   9.714 ms | 0.02% |   9.699 ms | 0.02% |  15.243G |    470x |   9.699 ms |        0 ULP |              - |
|       erfcinv |   Wide |        Native_FP64 | 147849216 |    398x |  10.292 ms | 0.02% |  10.277 ms | 0.02% |  14.386G |    398x |  10.276 ms |        0 ULP |              - |
|       normcdf |   Wide |        Native_FP64 | 147849216 |    340x |  14.203 ms | 0.02% |  14.188 ms | 0.02% |  10.420G |    340x |  14.188 ms |        0 ULP |              - |
|    normcdfinv |   Wide |        Native_FP64 | 147849216 |    500x |  11.058 ms | 0.02% |  11.043 ms | 0.02% |  13.389G |    500x |  11.042 ms |        0 ULP |              - |
|        lgamma |   Wide |        Native_FP64 | 147849216 |    328x |  32.022 ms | 0.02% |  32.007 ms | 0.02% |   4.619G |    328x |  32.014 ms |        0 ULP |              - |
|        tgamma |   Wide |        Native_FP64 | 147849216 |    278x |  54.059 ms | 0.02% |  54.044 ms | 0.02% |   2.736G |    278x |  54.045 ms |        0 ULP |              - |
| cyl_bessel_i0 |   Wide |        Native_FP64 | 147849216 |    432x |  12.482 ms | 0.02% |  12.467 ms | 0.02% |  11.859G |    432x |  12.466 ms |        0 ULP |              - |
| cyl_bessel_i1 |   Wide |        Native_FP64 | 147849216 |    320x |  12.621 ms | 0.02% |  12.606 ms | 0.02% |  11.728G |    320x |  12.606 ms |        0 ULP |              - |
|            j0 |   Wide |        Native_FP64 | 147849216 |    370x |  19.682 ms | 0.02% |  19.668 ms | 0.02% |   7.517G |    370x |  19.667 ms |        0 ULP |              - |
|            j1 |   Wide |        Native_FP64 | 147849216 |    310x |  19.876 ms | 0.02% |  19.861 ms | 0.01% |   7.444G |    310x |  19.864 ms |        0 ULP |              - |
|            y0 |   Wide |        Native_FP64 | 147849216 |    384x |  27.184 ms | 0.01% |  27.169 ms | 0.01% |   5.442G |    384x |  27.167 ms |        0 ULP |              - |
|            y1 |   Wide |        Native_FP64 | 147849216 |    320x |  29.681 ms | 0.01% |  29.666 ms | 0.01% |   4.984G |    320x |  29.663 ms |        0 ULP |              - |
|            jn |   Wide |        Native_FP64 | 147849216 |    166x |  90.556 ms | 0.02% |  90.540 ms | 0.02% |   1.633G |    166x |  90.554 ms |        0 ULP |              - |
|            yn |   Wide |        Native_FP64 | 147849216 |    247x |  60.716 ms | 0.06% |  60.701 ms | 0.06% |   2.436G |    247x |  60.707 ms |        0 ULP |              - |
