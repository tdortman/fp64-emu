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
Run:  [1/171] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.302351ms GPU, 1.316394ms CPU, 0.39s total GPU, 0.42s total wall, 302x 
Pass: Batch: 1.299484ms GPU, 0.52s total GPU, 0.53s total wall, 404x
Run:  [2/171] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.421799ms GPU, 0.435708ms CPU, 0.41s total GPU, 0.49s total wall, 982x 
Pass: Batch: 0.435361ms GPU, 0.53s total GPU, 0.53s total wall, 1213x
Run:  [3/171] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.240258ms GPU, 0.254929ms CPU, 0.11s total GPU, 0.14s total wall, 456x 
Pass: Batch: 0.237668ms GPU, 0.52s total GPU, 0.52s total wall, 2187x
Run:  [4/171] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.967684ms GPU, 0.981953ms CPU, 0.34s total GPU, 0.37s total wall, 352x 
Pass: Batch: 0.972263ms GPU, 0.52s total GPU, 0.52s total wall, 536x
Run:  [5/171] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.483486ms GPU, 0.497598ms CPU, 0.26s total GPU, 0.30s total wall, 532x 
Pass: Batch: 0.493473ms GPU, 0.52s total GPU, 0.52s total wall, 1062x
Run:  [6/171] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.380989ms GPU, 0.395209ms CPU, 0.24s total GPU, 0.29s total wall, 624x 
Pass: Batch: 0.388135ms GPU, 0.53s total GPU, 0.53s total wall, 1353x
Run:  [7/171] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.875674ms GPU, 0.890167ms CPU, 0.32s total GPU, 0.35s total wall, 362x 
Pass: Batch: 0.881814ms GPU, 0.52s total GPU, 0.52s total wall, 592x
Run:  [8/171] bench_add [Device=0 Method=uFP64_Exact_Pure]
Pass: Cold: 0.878375ms GPU, 0.892260ms CPU, 0.30s total GPU, 0.33s total wall, 344x 
Pass: Batch: 0.884206ms GPU, 0.52s total GPU, 0.52s total wall, 589x
Run:  [9/171] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.153586ms GPU, 2.167546ms CPU, 0.73s total GPU, 0.76s total wall, 340x 
Pass: Batch: 2.154622ms GPU, 0.73s total GPU, 0.73s total wall, 340x
Run:  [10/171] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.183230ms GPU, 2.197156ms CPU, 0.90s total GPU, 0.93s total wall, 410x 
Pass: Batch: 2.181510ms GPU, 0.89s total GPU, 0.89s total wall, 410x
Run:  [11/171] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.437509ms GPU, 0.451026ms CPU, 0.37s total GPU, 0.43s total wall, 838x 
Pass: Batch: 0.449823ms GPU, 0.53s total GPU, 0.53s total wall, 1172x
Run:  [12/171] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.040960ms GPU, 0.054256ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.039727ms GPU, 1.49s total GPU, 1.49s total wall, 37494x
Run:  [13/171] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.136954ms GPU, 1.150488ms CPU, 0.40s total GPU, 0.43s total wall, 356x 
Pass: Batch: 1.144021ms GPU, 0.52s total GPU, 0.52s total wall, 456x
Run:  [14/171] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.999734ms GPU, 2.013497ms CPU, 0.92s total GPU, 0.96s total wall, 460x 
Pass: Batch: 2.005214ms GPU, 0.92s total GPU, 0.92s total wall, 460x
Run:  [15/171] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.922109ms GPU, 0.935827ms CPU, 0.30s total GPU, 0.32s total wall, 322x 
Pass: Batch: 0.928859ms GPU, 0.52s total GPU, 0.52s total wall, 563x
Run:  [16/171] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.303370ms GPU, 1.317320ms CPU, 0.46s total GPU, 0.49s total wall, 352x 
Pass: Batch: 1.309460ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [17/171] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.310635ms GPU, 1.324342ms CPU, 0.38s total GPU, 0.40s total wall, 290x 
Pass: Batch: 1.306330ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [18/171] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.157680ms GPU, 0.171479ms CPU, 0.05s total GPU, 0.08s total wall, 338x 
Pass: Batch: 0.160698ms GPU, 0.52s total GPU, 0.52s total wall, 3260x
Run:  [19/171] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.178261ms GPU, 0.192253ms CPU, 0.04s total GPU, 0.06s total wall, 228x 
Pass: Batch: 0.179554ms GPU, 0.52s total GPU, 0.52s total wall, 2895x
Run:  [20/171] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.100945ms GPU, 1.114570ms CPU, 0.62s total GPU, 0.66s total wall, 562x 
Pass: Batch: 1.106689ms GPU, 0.62s total GPU, 0.62s total wall, 562x
Run:  [21/171] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.532420ms GPU, 0.545976ms CPU, 0.27s total GPU, 0.30s total wall, 498x 
Pass: Batch: 0.541835ms GPU, 0.53s total GPU, 0.53s total wall, 978x
Run:  [22/171] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.280071ms GPU, 0.293979ms CPU, 0.13s total GPU, 0.17s total wall, 468x 
Pass: Batch: 0.286761ms GPU, 0.53s total GPU, 0.53s total wall, 1847x
Run:  [23/171] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.361992ms GPU, 0.375536ms CPU, 0.12s total GPU, 0.15s total wall, 332x 
Pass: Batch: 0.366140ms GPU, 0.52s total GPU, 0.52s total wall, 1428x
Run:  [24/171] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.352312ms GPU, 0.366367ms CPU, 0.01s total GPU, 0.02s total wall, 36x 
Pass: Batch: 0.349926ms GPU, 0.52s total GPU, 0.52s total wall, 1472x
Run:  [25/171] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.787977ms GPU, 0.801644ms CPU, 0.26s total GPU, 0.28s total wall, 328x 
Pass: Batch: 0.793480ms GPU, 0.52s total GPU, 0.52s total wall, 657x
Run:  [26/171] bench_mul [Device=0 Method=uFP64_Exact_Pure]
Pass: Cold: 0.790633ms GPU, 0.804397ms CPU, 0.26s total GPU, 0.28s total wall, 324x 
Pass: Batch: 0.796144ms GPU, 0.52s total GPU, 0.52s total wall, 654x
Run:  [27/171] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.966771ms GPU, 1.980363ms CPU, 0.98s total GPU, 1.02s total wall, 498x 
Pass: Batch: 1.971017ms GPU, 0.98s total GPU, 0.98s total wall, 498x
Run:  [28/171] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.038314ms GPU, 2.052086ms CPU, 0.68s total GPU, 0.71s total wall, 336x 
Pass: Batch: 2.038665ms GPU, 0.68s total GPU, 0.69s total wall, 336x
Run:  [29/171] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.393176ms GPU, 0.406973ms CPU, 0.12s total GPU, 0.14s total wall, 300x 
Pass: Batch: 0.400439ms GPU, 0.53s total GPU, 0.53s total wall, 1319x
Run:  [30/171] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.305328ms GPU, 0.319099ms CPU, 0.06s total GPU, 0.08s total wall, 206x 
Pass: Batch: 0.301698ms GPU, 0.51s total GPU, 0.51s total wall, 1704x
Run:  [31/171] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.380272ms GPU, 0.393848ms CPU, 0.42s total GPU, 0.50s total wall, 1096x 
Pass: Batch: 0.376796ms GPU, 0.52s total GPU, 0.52s total wall, 1373x
Run:  [32/171] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.774936ms GPU, 0.788665ms CPU, 0.29s total GPU, 0.32s total wall, 380x 
Pass: Batch: 0.778935ms GPU, 0.52s total GPU, 0.52s total wall, 666x
Run:  [33/171] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.904029ms GPU, 1.917752ms CPU, 1.35s total GPU, 1.41s total wall, 710x 
Pass: Batch: 1.911062ms GPU, 1.36s total GPU, 1.36s total wall, 710x
Run:  [34/171] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.459203ms GPU, 0.473024ms CPU, 0.17s total GPU, 0.20s total wall, 364x 
Pass: Batch: 0.460915ms GPU, 0.52s total GPU, 0.52s total wall, 1127x
Run:  [35/171] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.894878ms GPU, 0.908485ms CPU, 0.27s total GPU, 0.30s total wall, 306x 
Pass: Batch: 0.901351ms GPU, 0.52s total GPU, 0.52s total wall, 580x
Run:  [36/171] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.311003ms GPU, 1.324653ms CPU, 0.40s total GPU, 0.42s total wall, 304x 
Pass: Batch: 1.306660ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [37/171] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.367641ms GPU, 0.381183ms CPU, 0.36s total GPU, 0.43s total wall, 966x 
Pass: Batch: 0.379880ms GPU, 0.53s total GPU, 0.53s total wall, 1389x
Run:  [38/171] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.347806ms GPU, 0.361334ms CPU, 0.19s total GPU, 0.24s total wall, 556x 
Pass: Batch: 0.352456ms GPU, 0.53s total GPU, 0.53s total wall, 1498x
Run:  [39/171] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.214767ms GPU, 0.228401ms CPU, 0.10s total GPU, 0.13s total wall, 452x 
Pass: Batch: 0.218410ms GPU, 0.53s total GPU, 0.53s total wall, 2425x
Run:  [40/171] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.329368ms GPU, 0.343248ms CPU, 0.16s total GPU, 0.20s total wall, 492x 
Pass: Batch: 0.331686ms GPU, 0.54s total GPU, 0.54s total wall, 1638x
Run:  [41/171] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.293402ms GPU, 0.307009ms CPU, 0.11s total GPU, 0.14s total wall, 374x 
Pass: Batch: 0.299604ms GPU, 0.53s total GPU, 0.53s total wall, 1762x
Run:  [42/171] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.612978ms GPU, 1.626735ms CPU, 0.63s total GPU, 0.66s total wall, 388x 
Pass: Batch: 1.623985ms GPU, 0.63s total GPU, 0.63s total wall, 388x
Run:  [43/171] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.860523ms GPU, 0.874157ms CPU, 0.52s total GPU, 0.57s total wall, 608x 
Pass: Batch: 0.872170ms GPU, 0.53s total GPU, 0.53s total wall, 608x
Run:  [44/171] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.738905ms GPU, 0.752684ms CPU, 0.23s total GPU, 0.26s total wall, 318x 
Pass: Batch: 0.745388ms GPU, 0.52s total GPU, 0.52s total wall, 704x
Run:  [45/171] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.274808ms GPU, 1.288483ms CPU, 0.43s total GPU, 0.45s total wall, 334x 
Pass: Batch: 1.281662ms GPU, 0.52s total GPU, 0.52s total wall, 409x
Run:  [46/171] bench_fma [Device=0 Method=uFP64_Exact_Pure]
Pass: Cold: 1.266092ms GPU, 1.279863ms CPU, 0.40s total GPU, 0.42s total wall, 312x 
Pass: Batch: 1.272395ms GPU, 0.52s total GPU, 0.52s total wall, 412x
Run:  [47/171] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.538002ms GPU, 3.551799ms CPU, 1.15s total GPU, 1.17s total wall, 324x 
Pass: Batch: 3.538707ms GPU, 1.15s total GPU, 1.15s total wall, 324x
Run:  [48/171] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.731292ms GPU, 0.745192ms CPU, 0.31s total GPU, 0.35s total wall, 430x 
Pass: Batch: 0.739011ms GPU, 0.52s total GPU, 0.52s total wall, 708x
Run:  [49/171] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.241757ms GPU, 0.255236ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.238363ms GPU, 0.51s total GPU, 0.51s total wall, 2149x
Run:  [50/171] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.488564ms GPU, 0.502303ms CPU, 0.25s total GPU, 0.29s total wall, 512x 
Pass: Batch: 0.489861ms GPU, 0.52s total GPU, 0.52s total wall, 1065x
Run:  [51/171] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.145045ms GPU, 0.158148ms CPU, 0.01s total GPU, 0.02s total wall, 96x 
Pass: Batch: 0.140613ms GPU, 0.51s total GPU, 0.51s total wall, 3622x
Run:  [52/171] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.143360ms GPU, 0.157236ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.142287ms GPU, 0.51s total GPU, 0.51s total wall, 3602x
Run:  [53/171] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.075775ms GPU, 0.088780ms CPU, 0.00s total GPU, 0.01s total wall, 40x 
Pass: Batch: 0.072660ms GPU, 1.50s total GPU, 1.50s total wall, 20583x
Run:  [54/171] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.413696ms GPU, 0.427451ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.409832ms GPU, 0.52s total GPU, 0.52s total wall, 1263x
Run:  [55/171] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.437285ms GPU, 2.451006ms CPU, 0.91s total GPU, 0.94s total wall, 374x 
Pass: Batch: 2.448200ms GPU, 0.92s total GPU, 0.92s total wall, 374x
Run:  [56/171] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.270508ms GPU, 4.284225ms CPU, 1.30s total GPU, 1.32s total wall, 304x 
Pass: Batch: 4.274685ms GPU, 1.30s total GPU, 1.30s total wall, 304x
Run:  [57/171] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.354760ms GPU, 1.368371ms CPU, 0.41s total GPU, 0.43s total wall, 300x 
Pass: Batch: 1.360633ms GPU, 0.53s total GPU, 0.53s total wall, 386x
Run:  [58/171] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.221051ms GPU, 3.234880ms CPU, 1.00s total GPU, 1.03s total wall, 312x 
Pass: Batch: 3.224980ms GPU, 1.01s total GPU, 1.01s total wall, 312x
Run:  [59/171] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.220224ms GPU, 3.233945ms CPU, 1.16s total GPU, 1.19s total wall, 360x 
Pass: Batch: 3.224152ms GPU, 1.16s total GPU, 1.16s total wall, 360x
Run:  [60/171] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.445660ms GPU, 2.459397ms CPU, 0.73s total GPU, 0.76s total wall, 300x 
Pass: Batch: 2.440851ms GPU, 0.73s total GPU, 0.73s total wall, 300x
Run:  [61/171] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.452320ms GPU, 2.465843ms CPU, 0.75s total GPU, 0.77s total wall, 306x 
Pass: Batch: 2.449957ms GPU, 0.75s total GPU, 0.75s total wall, 306x
Run:  [62/171] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.920439ms GPU, 1.934790ms CPU, 0.62s total GPU, 0.64s total wall, 322x 
Pass: Batch: 1.917739ms GPU, 0.62s total GPU, 0.62s total wall, 322x
Run:  [63/171] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.090112ms GPU, 0.103400ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.095837ms GPU, 0.54s total GPU, 0.54s total wall, 5685x
Run:  [64/171] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [65/171] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [66/171] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.094095ms GPU, 0.108190ms CPU, 0.04s total GPU, 0.08s total wall, 476x 
Pass: Batch: 0.097424ms GPU, 0.54s total GPU, 0.54s total wall, 5530x
Run:  [67/171] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.093635ms GPU, 0.107045ms CPU, 0.05s total GPU, 0.09s total wall, 554x 
Pass: Batch: 0.091944ms GPU, 0.52s total GPU, 0.52s total wall, 5693x
Run:  [68/171] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.141766ms GPU, 0.155118ms CPU, 0.05s total GPU, 0.07s total wall, 332x 
Pass: Batch: 0.144776ms GPU, 0.52s total GPU, 0.52s total wall, 3623x
Run:  [69/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.366685ms GPU, 0.380808ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.369013ms GPU, 0.52s total GPU, 0.52s total wall, 1415x
Run:  [70/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.252882ms GPU, 0.266537ms CPU, 0.13s total GPU, 0.17s total wall, 502x 
Pass: Batch: 0.258028ms GPU, 0.52s total GPU, 0.52s total wall, 2030x
Run:  [71/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.246833ms GPU, 0.260259ms CPU, 0.14s total GPU, 0.19s total wall, 572x 
Pass: Batch: 0.251762ms GPU, 0.52s total GPU, 0.52s total wall, 2068x
Run:  [72/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.192260ms GPU, 0.205856ms CPU, 0.10s total GPU, 0.14s total wall, 520x 
Pass: Batch: 0.198519ms GPU, 0.53s total GPU, 0.53s total wall, 2682x
Run:  [73/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [74/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [75/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.495758ms GPU, 0.509425ms CPU, 0.15s total GPU, 0.17s total wall, 300x 
Pass: Batch: 0.501909ms GPU, 0.53s total GPU, 0.53s total wall, 1049x
Run:  [76/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.352327ms GPU, 0.366215ms CPU, 0.11s total GPU, 0.14s total wall, 326x 
Pass: Batch: 0.358261ms GPU, 0.53s total GPU, 0.53s total wall, 1470x
Run:  [77/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.258407ms GPU, 0.271806ms CPU, 0.01s total GPU, 0.01s total wall, 40x 
Pass: Batch: 0.262811ms GPU, 0.52s total GPU, 0.52s total wall, 1996x
Run:  [78/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Pure]
Pass: Cold: 0.497726ms GPU, 0.511413ms CPU, 0.08s total GPU, 0.09s total wall, 162x 
Pass: Batch: 0.504037ms GPU, 0.53s total GPU, 0.53s total wall, 1042x
Run:  [79/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Pure]
Pass: Cold: 0.352339ms GPU, 0.366155ms CPU, 0.05s total GPU, 0.06s total wall, 130x 
Pass: Batch: 0.358292ms GPU, 0.53s total GPU, 0.53s total wall, 1472x
Run:  [80/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Pure]
Pass: Cold: 0.258366ms GPU, 0.272284ms CPU, 0.04s total GPU, 0.05s total wall, 144x 
Pass: Batch: 0.262642ms GPU, 0.52s total GPU, 0.52s total wall, 1977x
Run:  [81/171] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.092017ms GPU, 1.105562ms CPU, 0.41s total GPU, 0.43s total wall, 372x 
Pass: Batch: 1.092632ms GPU, 0.52s total GPU, 0.52s total wall, 477x
Run:  [82/171] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.791630ms GPU, 0.805314ms CPU, 0.33s total GPU, 0.36s total wall, 420x 
Pass: Batch: 0.796763ms GPU, 0.52s total GPU, 0.52s total wall, 651x
Run:  [83/171] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [84/171] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000900ms GPU, 0.012436ms CPU, 0.00s total GPU, 0.02s total wall, 314x 
Pass: Batch: 0.000040ms GPU, 0.52s total GPU, 0.52s total wall, 12866838x
Skip: N/A
Run:  [85/171] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.428446ms GPU, 1.442117ms CPU, 0.61s total GPU, 0.64s total wall, 428x 
Pass: Batch: 1.447795ms GPU, 0.62s total GPU, 0.62s total wall, 428x
Run:  [86/171] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [87/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.272421ms GPU, 0.285947ms CPU, 0.11s total GPU, 0.14s total wall, 390x 
Pass: Batch: 0.279501ms GPU, 0.53s total GPU, 0.53s total wall, 1905x
Run:  [88/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [89/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [90/171] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.185491ms GPU, 1.199184ms CPU, 0.38s total GPU, 0.41s total wall, 322x 
Pass: Batch: 1.189762ms GPU, 0.52s total GPU, 0.52s total wall, 439x
Run:  [91/171] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.048521ms GPU, 1.062164ms CPU, 0.39s total GPU, 0.42s total wall, 370x 
Pass: Batch: 1.052745ms GPU, 0.52s total GPU, 0.52s total wall, 494x
Run:  [92/171] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.218899ms GPU, 2.232551ms CPU, 0.79s total GPU, 0.82s total wall, 358x 
Pass: Batch: 2.222343ms GPU, 0.80s total GPU, 0.80s total wall, 358x
Run:  [93/171] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.046767ms GPU, 1.060459ms CPU, 0.39s total GPU, 0.41s total wall, 368x 
Pass: Batch: 1.051147ms GPU, 0.52s total GPU, 0.52s total wall, 495x
Run:  [94/171] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.949096ms GPU, 0.962885ms CPU, 0.36s total GPU, 0.39s total wall, 378x 
Pass: Batch: 0.949982ms GPU, 0.52s total GPU, 0.52s total wall, 548x
Run:  [95/171] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.878249ms GPU, 1.891805ms CPU, 0.62s total GPU, 0.65s total wall, 332x 
Pass: Batch: 1.881591ms GPU, 0.62s total GPU, 0.62s total wall, 332x
Run:  [96/171] bench_math [Device=0 Op=log Method=Native_FP64]
Pass: Cold: 4.774547ms GPU, 4.788236ms CPU, 1.43s total GPU, 1.46s total wall, 300x 
Pass: Batch: 4.769908ms GPU, 1.43s total GPU, 1.43s total wall, 300x
Run:  [97/171] bench_math [Device=0 Op=log2 Method=Native_FP64]
Pass: Cold: 5.098321ms GPU, 5.111895ms CPU, 1.94s total GPU, 1.97s total wall, 380x 
Pass: Batch: 5.096044ms GPU, 1.94s total GPU, 1.94s total wall, 380x
Run:  [98/171] bench_math [Device=0 Op=log10 Method=Native_FP64]
Pass: Cold: 5.097651ms GPU, 5.111334ms CPU, 1.59s total GPU, 1.61s total wall, 312x 
Pass: Batch: 5.095247ms GPU, 1.59s total GPU, 1.59s total wall, 312x
Run:  [99/171] bench_math [Device=0 Op=log1p Method=Native_FP64]
Pass: Cold: 3.622503ms GPU, 3.635962ms CPU, 1.91s total GPU, 1.95s total wall, 526x 
Pass: Batch: 3.619865ms GPU, 1.90s total GPU, 1.90s total wall, 526x
Run:  [100/171] bench_math [Device=0 Op=exp Method=Native_FP64]
Pass: Cold: 2.594455ms GPU, 2.608016ms CPU, 0.79s total GPU, 0.81s total wall, 304x 
Pass: Batch: 2.591377ms GPU, 0.79s total GPU, 0.79s total wall, 304x
Run:  [101/171] bench_math [Device=0 Op=exp2 Method=Native_FP64]
Pass: Cold: 2.755365ms GPU, 2.768909ms CPU, 0.94s total GPU, 0.97s total wall, 342x 
Pass: Batch: 2.752967ms GPU, 0.94s total GPU, 0.94s total wall, 342x
Run:  [102/171] bench_math [Device=0 Op=expm1 Method=Native_FP64]
Pass: Cold: 3.200353ms GPU, 3.214033ms CPU, 1.40s total GPU, 1.44s total wall, 438x 
Pass: Batch: 3.197758ms GPU, 1.40s total GPU, 1.40s total wall, 438x
Run:  [103/171] bench_math [Device=0 Op=sin Method=Native_FP64]
Pass: Cold: 3.183948ms GPU, 3.197455ms CPU, 1.09s total GPU, 1.11s total wall, 342x 
Pass: Batch: 3.181322ms GPU, 1.09s total GPU, 1.09s total wall, 342x
Run:  [104/171] bench_math [Device=0 Op=cos Method=Native_FP64]
Pass: Cold: 3.183198ms GPU, 3.196716ms CPU, 1.04s total GPU, 1.06s total wall, 326x 
Pass: Batch: 3.180622ms GPU, 1.04s total GPU, 1.04s total wall, 326x
Run:  [105/171] bench_math [Device=0 Op=tan Method=Native_FP64]
Pass: Cold: 4.328186ms GPU, 4.341674ms CPU, 2.13s total GPU, 2.17s total wall, 492x 
Pass: Batch: 4.325253ms GPU, 2.13s total GPU, 2.13s total wall, 492x
Run:  [106/171] bench_math [Device=0 Op=atan Method=Native_FP64]
Pass: Cold: 4.029725ms GPU, 4.043236ms CPU, 1.26s total GPU, 1.28s total wall, 312x 
Pass: Batch: 4.027280ms GPU, 1.26s total GPU, 1.26s total wall, 312x
Run:  [107/171] bench_math [Device=0 Op=atan2 Method=Native_FP64]
Pass: Cold: 5.858384ms GPU, 5.871975ms CPU, 2.47s total GPU, 2.50s total wall, 422x 
Pass: Batch: 5.856237ms GPU, 2.47s total GPU, 2.47s total wall, 422x
Run:  [108/171] bench_math [Device=0 Op=pow Method=Native_FP64]
Pass: Cold: 13.446611ms GPU, 13.460415ms CPU, 4.11s total GPU, 4.14s total wall, 306x 
Pass: Batch: 13.443256ms GPU, 4.11s total GPU, 4.11s total wall, 306x
Run:  [109/171] bench_math [Device=0 Op=cbrt Method=Native_FP64]
Pass: Cold: 2.171409ms GPU, 2.184934ms CPU, 0.66s total GPU, 0.68s total wall, 302x 
Pass: Batch: 2.169063ms GPU, 0.66s total GPU, 0.66s total wall, 302x
Run:  [110/171] bench_math [Device=0 Op=hypot Method=Native_FP64]
Pass: Cold: 2.399216ms GPU, 2.412864ms CPU, 1.21s total GPU, 1.25s total wall, 506x 
Pass: Batch: 2.396676ms GPU, 1.21s total GPU, 1.21s total wall, 506x
Run:  [111/171] bench_math [Device=0 Op=sinh Method=Native_FP64]
Pass: Cold: 1.606942ms GPU, 1.620475ms CPU, 0.69s total GPU, 0.72s total wall, 430x 
Pass: Batch: 1.604496ms GPU, 0.69s total GPU, 0.69s total wall, 430x
Run:  [112/171] bench_math [Device=0 Op=cosh Method=Native_FP64]
Pass: Cold: 3.354350ms GPU, 3.367962ms CPU, 1.33s total GPU, 1.36s total wall, 396x 
Pass: Batch: 3.351736ms GPU, 1.33s total GPU, 1.33s total wall, 396x
Run:  [113/171] bench_math [Device=0 Op=tanh Method=Native_FP64]
Pass: Cold: 2.440173ms GPU, 2.454094ms CPU, 1.27s total GPU, 1.31s total wall, 520x 
Pass: Batch: 2.437565ms GPU, 1.27s total GPU, 1.27s total wall, 520x
Run:  [114/171] bench_math [Device=0 Op=erfc Method=Native_FP64]
Pass: Cold: 9.956022ms GPU, 9.969792ms CPU, 4.46s total GPU, 4.49s total wall, 448x 
Pass: Batch: 9.953545ms GPU, 4.46s total GPU, 4.46s total wall, 448x
Run:  [115/171] bench_math [Device=0 Op=log Method=uFP64_Exact]
Pass: Cold: 1.279413ms GPU, 1.292946ms CPU, 0.68s total GPU, 0.72s total wall, 530x 
Pass: Batch: 1.302348ms GPU, 0.69s total GPU, 0.69s total wall, 530x
Run:  [116/171] bench_math [Device=0 Op=log2 Method=uFP64_Exact]
Pass: Cold: 1.290335ms GPU, 1.304101ms CPU, 0.45s total GPU, 0.48s total wall, 348x 
Pass: Batch: 1.295014ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [117/171] bench_math [Device=0 Op=log10 Method=uFP64_Exact]
Pass: Cold: 1.310780ms GPU, 1.324410ms CPU, 0.45s total GPU, 0.48s total wall, 344x 
Pass: Batch: 1.315876ms GPU, 0.52s total GPU, 0.52s total wall, 397x
Run:  [118/171] bench_math [Device=0 Op=log1p Method=uFP64_Exact]
Pass: Cold: 1.270577ms GPU, 1.284305ms CPU, 0.45s total GPU, 0.48s total wall, 356x 
Pass: Batch: 1.275311ms GPU, 0.52s total GPU, 0.52s total wall, 409x
Run:  [119/171] bench_math [Device=0 Op=exp Method=uFP64_Exact]
Pass: Cold: 1.095447ms GPU, 1.109099ms CPU, 0.38s total GPU, 0.41s total wall, 346x 
Pass: Batch: 1.097527ms GPU, 0.52s total GPU, 0.52s total wall, 474x
Run:  [120/171] bench_math [Device=0 Op=exp2 Method=uFP64_Exact]
Pass: Cold: 1.104146ms GPU, 1.117705ms CPU, 0.39s total GPU, 0.42s total wall, 352x 
Pass: Batch: 1.106238ms GPU, 0.52s total GPU, 0.52s total wall, 470x
Run:  [121/171] bench_math [Device=0 Op=expm1 Method=uFP64_Exact]
Pass: Cold: 1.128641ms GPU, 1.142193ms CPU, 0.42s total GPU, 0.45s total wall, 372x 
Pass: Batch: 1.132040ms GPU, 0.52s total GPU, 0.52s total wall, 459x
Run:  [122/171] bench_math [Device=0 Op=sin Method=uFP64_Exact]
Pass: Cold: 1.121544ms GPU, 1.135164ms CPU, 0.38s total GPU, 0.41s total wall, 342x 
Pass: Batch: 1.124144ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [123/171] bench_math [Device=0 Op=cos Method=uFP64_Exact]
Pass: Cold: 1.117630ms GPU, 1.131185ms CPU, 0.40s total GPU, 0.43s total wall, 362x 
Pass: Batch: 1.120472ms GPU, 0.52s total GPU, 0.52s total wall, 464x
Run:  [124/171] bench_math [Device=0 Op=tan Method=uFP64_Exact]
Pass: Cold: 1.736177ms GPU, 1.749805ms CPU, 0.58s total GPU, 0.61s total wall, 334x 
Pass: Batch: 1.741376ms GPU, 0.58s total GPU, 0.58s total wall, 334x
Run:  [125/171] bench_math [Device=0 Op=atan Method=uFP64_Exact]
Pass: Cold: 1.797126ms GPU, 1.810777ms CPU, 0.59s total GPU, 0.61s total wall, 326x 
Pass: Batch: 1.804539ms GPU, 0.59s total GPU, 0.59s total wall, 326x
Run:  [126/171] bench_math [Device=0 Op=atan2 Method=uFP64_Exact]
Pass: Cold: 1.545055ms GPU, 1.558752ms CPU, 0.51s total GPU, 0.54s total wall, 332x 
Pass: Batch: 1.550476ms GPU, 0.52s total GPU, 0.52s total wall, 336x
Run:  [127/171] bench_math [Device=0 Op=pow Method=uFP64_Exact]
Pass: Cold: 3.270090ms GPU, 3.283999ms CPU, 1.24s total GPU, 1.27s total wall, 378x 
Pass: Batch: 3.276933ms GPU, 1.24s total GPU, 1.24s total wall, 378x
Run:  [128/171] bench_math [Device=0 Op=cbrt Method=uFP64_Exact]
Pass: Cold: 0.936784ms GPU, 0.950469ms CPU, 0.34s total GPU, 0.37s total wall, 362x 
Pass: Batch: 0.939364ms GPU, 0.52s total GPU, 0.52s total wall, 550x
Run:  [129/171] bench_math [Device=0 Op=hypot Method=uFP64_Exact]
Pass: Cold: 0.828089ms GPU, 0.841643ms CPU, 0.28s total GPU, 0.31s total wall, 338x 
Pass: Batch: 0.831017ms GPU, 0.52s total GPU, 0.52s total wall, 622x
Run:  [130/171] bench_math [Device=0 Op=sinh Method=uFP64_Exact]
Pass: Cold: 0.909959ms GPU, 0.923477ms CPU, 0.35s total GPU, 0.37s total wall, 380x 
Pass: Batch: 0.914799ms GPU, 0.52s total GPU, 0.52s total wall, 566x
Run:  [131/171] bench_math [Device=0 Op=cosh Method=uFP64_Exact]
Pass: Cold: 0.914155ms GPU, 0.927744ms CPU, 0.31s total GPU, 0.34s total wall, 340x 
Pass: Batch: 0.915961ms GPU, 0.52s total GPU, 0.52s total wall, 566x
Run:  [132/171] bench_math [Device=0 Op=tanh Method=uFP64_Exact]
Pass: Cold: 1.439669ms GPU, 1.453411ms CPU, 0.48s total GPU, 0.50s total wall, 330x 
Pass: Batch: 1.444583ms GPU, 0.52s total GPU, 0.52s total wall, 361x
Run:  [133/171] bench_math [Device=0 Op=erfc Method=uFP64_Exact]
Pass: Cold: 1.341841ms GPU, 1.355537ms CPU, 0.45s total GPU, 0.48s total wall, 336x 
Pass: Batch: 1.346877ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [134/171] bench_math [Device=0 Op=log Method=uFP64_Exact_Pure]
Pass: Cold: 1.319254ms GPU, 1.333026ms CPU, 0.46s total GPU, 0.49s total wall, 348x 
Pass: Batch: 1.324001ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [135/171] bench_math [Device=0 Op=log2 Method=uFP64_Exact_Pure]
Pass: Cold: 1.301281ms GPU, 1.314996ms CPU, 0.47s total GPU, 0.50s total wall, 364x 
Pass: Batch: 1.305800ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [136/171] bench_math [Device=0 Op=log10 Method=uFP64_Exact_Pure]
Pass: Cold: 1.328080ms GPU, 1.341960ms CPU, 0.45s total GPU, 0.48s total wall, 340x 
Pass: Batch: 1.332859ms GPU, 0.52s total GPU, 0.52s total wall, 392x
Run:  [137/171] bench_math [Device=0 Op=log1p Method=uFP64_Exact_Pure]
Pass: Cold: 1.282200ms GPU, 1.295982ms CPU, 0.43s total GPU, 0.46s total wall, 336x 
Pass: Batch: 1.286318ms GPU, 0.52s total GPU, 0.52s total wall, 405x
Run:  [138/171] bench_math [Device=0 Op=exp Method=uFP64_Exact_Pure]
Pass: Cold: 1.107546ms GPU, 1.121280ms CPU, 0.39s total GPU, 0.41s total wall, 350x 
Pass: Batch: 1.109869ms GPU, 0.52s total GPU, 0.52s total wall, 468x
Run:  [139/171] bench_math [Device=0 Op=exp2 Method=uFP64_Exact_Pure]
Pass: Cold: 1.113679ms GPU, 1.127378ms CPU, 0.42s total GPU, 0.45s total wall, 378x 
Pass: Batch: 1.115660ms GPU, 0.52s total GPU, 0.52s total wall, 465x
Run:  [140/171] bench_math [Device=0 Op=expm1 Method=uFP64_Exact_Pure]
Pass: Cold: 1.141132ms GPU, 1.154854ms CPU, 0.42s total GPU, 0.45s total wall, 372x 
Pass: Batch: 1.145547ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [141/171] bench_math [Device=0 Op=sin Method=uFP64_Exact_Pure]
Pass: Cold: 1.117203ms GPU, 1.130859ms CPU, 0.36s total GPU, 0.38s total wall, 318x 
Pass: Batch: 1.120187ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [142/171] bench_math [Device=0 Op=cos Method=uFP64_Exact_Pure]
Pass: Cold: 1.118632ms GPU, 1.132378ms CPU, 0.37s total GPU, 0.39s total wall, 328x 
Pass: Batch: 1.121953ms GPU, 0.52s total GPU, 0.52s total wall, 464x
Run:  [143/171] bench_math [Device=0 Op=tan Method=uFP64_Exact_Pure]
Pass: Cold: 1.742763ms GPU, 1.756339ms CPU, 0.59s total GPU, 0.61s total wall, 338x 
Pass: Batch: 1.746877ms GPU, 0.59s total GPU, 0.59s total wall, 338x
Run:  [144/171] bench_math [Device=0 Op=atan Method=uFP64_Exact_Pure]
Pass: Cold: 1.793693ms GPU, 1.807534ms CPU, 0.57s total GPU, 0.59s total wall, 318x 
Pass: Batch: 1.798537ms GPU, 0.57s total GPU, 0.57s total wall, 318x
Run:  [145/171] bench_math [Device=0 Op=atan2 Method=uFP64_Exact_Pure]
Pass: Cold: 1.547633ms GPU, 1.561138ms CPU, 0.54s total GPU, 0.57s total wall, 350x 
Pass: Batch: 1.551951ms GPU, 0.54s total GPU, 0.54s total wall, 350x
Run:  [146/171] bench_math [Device=0 Op=pow Method=uFP64_Exact_Pure]
Pass: Cold: 3.291193ms GPU, 3.305008ms CPU, 1.01s total GPU, 1.04s total wall, 308x 
Pass: Batch: 3.296273ms GPU, 1.02s total GPU, 1.02s total wall, 308x
Run:  [147/171] bench_math [Device=0 Op=cbrt Method=uFP64_Exact_Pure]
Pass: Cold: 0.938856ms GPU, 0.952437ms CPU, 0.35s total GPU, 0.38s total wall, 376x 
Pass: Batch: 0.942214ms GPU, 0.52s total GPU, 0.52s total wall, 550x
Run:  [148/171] bench_math [Device=0 Op=hypot Method=uFP64_Exact_Pure]
Pass: Cold: 0.829438ms GPU, 0.842960ms CPU, 0.31s total GPU, 0.34s total wall, 376x 
Pass: Batch: 0.834300ms GPU, 0.52s total GPU, 0.52s total wall, 619x
Run:  [149/171] bench_math [Device=0 Op=sinh Method=uFP64_Exact_Pure]
Pass: Cold: 0.910002ms GPU, 0.923591ms CPU, 0.37s total GPU, 0.40s total wall, 404x 
Pass: Batch: 0.914749ms GPU, 0.52s total GPU, 0.52s total wall, 568x
Run:  [150/171] bench_math [Device=0 Op=cosh Method=uFP64_Exact_Pure]
Pass: Cold: 0.919552ms GPU, 0.933821ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.918953ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [151/171] bench_math [Device=0 Op=tanh Method=uFP64_Exact_Pure]
Pass: Cold: 1.438274ms GPU, 1.451914ms CPU, 0.50s total GPU, 0.52s total wall, 346x 
Pass: Batch: 1.442847ms GPU, 0.52s total GPU, 0.52s total wall, 362x
Run:  [152/171] bench_math [Device=0 Op=erfc Method=uFP64_Exact_Pure]
Pass: Cold: 1.346195ms GPU, 1.359855ms CPU, 0.47s total GPU, 0.50s total wall, 348x 
Pass: Batch: 1.351002ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [153/171] bench_math [Device=0 Op=log Method=uFP64_Fast]
Pass: Cold: 1.175552ms GPU, 1.191042ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.179138ms GPU, 0.52s total GPU, 0.52s total wall, 442x
Run:  [154/171] bench_math [Device=0 Op=log2 Method=uFP64_Fast]
Pass: Cold: 1.165646ms GPU, 1.179229ms CPU, 0.37s total GPU, 0.40s total wall, 320x 
Pass: Batch: 1.170439ms GPU, 0.52s total GPU, 0.52s total wall, 446x
Run:  [155/171] bench_math [Device=0 Op=log10 Method=uFP64_Fast]
Pass: Cold: 1.217286ms GPU, 1.230847ms CPU, 0.39s total GPU, 0.42s total wall, 322x 
Pass: Batch: 1.221982ms GPU, 0.52s total GPU, 0.52s total wall, 427x
Run:  [156/171] bench_math [Device=0 Op=log1p Method=uFP64_Fast]
Pass: Cold: 1.303658ms GPU, 1.317445ms CPU, 0.48s total GPU, 0.51s total wall, 370x 
Pass: Batch: 1.308123ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [157/171] bench_math [Device=0 Op=exp Method=uFP64_Fast]
Pass: Cold: 1.214838ms GPU, 1.229541ms CPU, 0.45s total GPU, 0.48s total wall, 372x 
Pass: Batch: 1.218743ms GPU, 0.52s total GPU, 0.52s total wall, 426x
Run:  [158/171] bench_math [Device=0 Op=exp2 Method=uFP64_Fast]
Pass: Cold: 1.214097ms GPU, 1.227768ms CPU, 0.41s total GPU, 0.44s total wall, 340x 
Pass: Batch: 1.215899ms GPU, 0.52s total GPU, 0.52s total wall, 428x
Run:  [159/171] bench_math [Device=0 Op=expm1 Method=uFP64_Fast]
Pass: Cold: 1.236076ms GPU, 1.249629ms CPU, 0.44s total GPU, 0.47s total wall, 360x 
Pass: Batch: 1.240913ms GPU, 0.52s total GPU, 0.52s total wall, 421x
Run:  [160/171] bench_math [Device=0 Op=sin Method=uFP64_Fast]
Pass: Cold: 0.923900ms GPU, 0.937426ms CPU, 0.35s total GPU, 0.37s total wall, 374x 
Pass: Batch: 0.927763ms GPU, 0.51s total GPU, 0.51s total wall, 552x
Run:  [161/171] bench_math [Device=0 Op=cos Method=uFP64_Fast]
Pass: Cold: 0.921083ms GPU, 0.934624ms CPU, 0.34s total GPU, 0.37s total wall, 372x 
Pass: Batch: 0.925464ms GPU, 0.52s total GPU, 0.52s total wall, 561x
Run:  [162/171] bench_math [Device=0 Op=tan Method=uFP64_Fast]
Pass: Cold: 1.533330ms GPU, 1.547003ms CPU, 0.52s total GPU, 0.54s total wall, 336x 
Pass: Batch: 1.537957ms GPU, 0.52s total GPU, 0.52s total wall, 339x
Run:  [163/171] bench_math [Device=0 Op=atan Method=uFP64_Fast]
Pass: Cold: 1.622342ms GPU, 1.635870ms CPU, 0.53s total GPU, 0.55s total wall, 324x 
Pass: Batch: 1.626943ms GPU, 0.53s total GPU, 0.53s total wall, 324x
Run:  [164/171] bench_math [Device=0 Op=atan2 Method=uFP64_Fast]
Pass: Cold: 1.370293ms GPU, 1.383904ms CPU, 0.46s total GPU, 0.49s total wall, 338x 
Pass: Batch: 1.375032ms GPU, 0.52s total GPU, 0.52s total wall, 379x
Run:  [165/171] bench_math [Device=0 Op=pow Method=uFP64_Fast]
Pass: Cold: 3.716242ms GPU, 3.729839ms CPU, 1.17s total GPU, 1.19s total wall, 314x 
Pass: Batch: 3.722478ms GPU, 1.17s total GPU, 1.17s total wall, 314x
Run:  [166/171] bench_math [Device=0 Op=cbrt Method=uFP64_Fast]
Pass: Cold: 0.796672ms GPU, 0.810078ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.798318ms GPU, 0.52s total GPU, 0.52s total wall, 649x
Run:  [167/171] bench_math [Device=0 Op=hypot Method=uFP64_Fast]
Pass: Cold: 0.783026ms GPU, 0.796691ms CPU, 0.31s total GPU, 0.34s total wall, 392x 
Pass: Batch: 0.784928ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [168/171] bench_math [Device=0 Op=sinh Method=uFP64_Fast]
Pass: Cold: 0.712726ms GPU, 0.726315ms CPU, 0.25s total GPU, 0.27s total wall, 348x 
Pass: Batch: 0.718553ms GPU, 0.52s total GPU, 0.52s total wall, 728x
Run:  [169/171] bench_math [Device=0 Op=cosh Method=uFP64_Fast]
Pass: Cold: 0.722747ms GPU, 0.736396ms CPU, 0.28s total GPU, 0.31s total wall, 394x 
Pass: Batch: 0.727942ms GPU, 0.52s total GPU, 0.52s total wall, 711x
Run:  [170/171] bench_math [Device=0 Op=tanh Method=uFP64_Fast]
Pass: Cold: 1.254472ms GPU, 1.268134ms CPU, 0.39s total GPU, 0.42s total wall, 314x 
Pass: Batch: 1.258526ms GPU, 0.52s total GPU, 0.52s total wall, 415x
Run:  [171/171] bench_math [Device=0 Op=erfc Method=uFP64_Fast]
Pass: Cold: 1.440241ms GPU, 1.453809ms CPU, 0.48s total GPU, 0.51s total wall, 334x 
Pass: Batch: 1.444759ms GPU, 0.52s total GPU, 0.52s total wall, 361x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|
|           Native_FP64 | 1069547520 |    302x |   1.316 ms | 0.10% |   1.302 ms | 0.04% | 821.243G |    404x |   1.299 ms |
|              DF64_48b | 1069547520 |    982x | 435.708 us | 1.06% | 421.799 us | 1.12% |   2.536T |   1213x | 435.361 us |
|      CCCL_fp32mp2_mid | 1069547520 |    456x | 254.929 us | 2.50% | 240.258 us | 2.58% |   4.452T |   2187x | 237.668 us |
|              TF72_72b | 1069547520 |    352x | 981.953 us | 0.70% | 967.684 us | 0.69% |   1.105T |    536x | 972.263 us |
|             uFP64_61b | 1069547520 |    532x | 497.598 us | 1.11% | 483.486 us | 1.10% |   2.212T |   1062x | 493.473 us |
|        uFP64_DualPipe | 1069547520 |    624x | 395.209 us | 0.30% | 380.989 us | 0.10% |   2.807T |   1353x | 388.135 us |
|           uFP64_Exact | 1069547520 |    362x | 890.167 us | 0.81% | 875.674 us | 0.12% |   1.221T |    592x | 881.814 us |
|      uFP64_Exact_Pure | 1069547520 |    344x | 892.260 us | 0.15% | 878.375 us | 0.09% |   1.218T |    589x | 884.206 us |
|             SoftFloat | 1069547520 |    340x |   2.168 ms | 0.24% |   2.154 ms | 0.22% | 496.636G |    340x |   2.155 ms |
|          Mesa_float64 | 1069547520 |    410x |   2.197 ms | 0.30% |   2.183 ms | 0.29% | 489.892G |    410x |   2.182 ms |
|  uFP64_Exact_DualPipe |  802160640 |    838x | 451.026 us | 1.13% | 437.509 us | 1.13% |   1.833T |   1172x | 449.823 us |
|             BFP64_58b | 1069547520 |     10x |  54.256 us | 1.54% |  40.960 us | 0.00% |  26.112T |  37494x |  39.727 us |
|      CCCL_fp64emu_mid | 1069547520 |    356x |   1.150 ms | 0.17% |   1.137 ms | 0.13% | 940.713G |    456x |   1.144 ms |
|     CCCL_fp64emu_high | 1069547520 |    460x |   2.013 ms | 0.07% |   2.000 ms | 0.06% | 534.845G |    460x |   2.005 ms |
|  CCCL_fp64emu_unp_mid | 1069547520 |    322x | 935.827 us | 0.16% | 922.109 us | 0.11% |   1.160T |    563x | 928.859 us |
| CCCL_fp64emu_unp_high | 1069547520 |    352x |   1.317 ms | 0.16% |   1.303 ms | 0.12% | 820.602G |    399x |   1.309 ms |

## bench_mul

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|
|           Native_FP64 | 1069547520 |    290x |   1.324 ms | 0.41% |   1.311 ms | 0.40% | 816.053G |    401x |   1.306 ms |
|              DF64_48b | 1069547520 |    338x | 171.479 us | 0.85% | 157.680 us | 0.21% |   6.783T |   3260x | 160.698 us |
|      CCCL_fp32mp2_mid | 1069547520 |    228x | 192.253 us | 0.64% | 178.261 us | 0.22% |   6.000T |   2895x | 179.554 us |
|              TF72_72b | 1069547520 |    562x |   1.115 ms | 0.29% |   1.101 ms | 0.27% | 971.481G |    562x |   1.107 ms |
|         TF64_Anchored | 1069547520 |    498x | 545.976 us | 0.84% | 532.420 us | 0.87% |   2.009T |    978x | 541.835 us |
|         TF64_DualPipe |  701890560 |    468x | 293.979 us | 1.35% | 280.071 us | 1.44% |   2.506T |   1847x | 286.761 us |
|             uFP64_61b | 1069547520 |    332x | 375.536 us | 1.20% | 361.992 us | 1.23% |   2.955T |   1428x | 366.140 us |
|        uFP64_DualPipe | 1069547520 |     36x | 366.367 us | 0.35% | 352.312 us | 0.10% |   3.036T |   1472x | 349.926 us |
|           uFP64_Exact | 1069547520 |    328x | 801.644 us | 0.17% | 787.977 us | 0.12% |   1.357T |    657x | 793.480 us |
|      uFP64_Exact_Pure | 1069547520 |    324x | 804.397 us | 0.15% | 790.633 us | 0.06% |   1.353T |    654x | 796.144 us |
|             SoftFloat | 1069547520 |    498x |   1.980 ms | 0.10% |   1.967 ms | 0.08% | 543.809G |    498x |   1.971 ms |
|          Mesa_float64 | 1069547520 |    336x |   2.052 ms | 0.22% |   2.038 ms | 0.21% | 524.722G |    336x |   2.039 ms |
|  uFP64_Exact_DualPipe |  802160640 |    300x | 406.973 us | 0.31% | 393.176 us | 0.12% |   2.040T |   1319x | 400.439 us |
|             BFP64_58b | 1069547520 |    206x | 319.099 us | 0.45% | 305.328 us | 0.19% |   3.503T |   1704x | 301.698 us |
|        BFP64_DualPipe | 1604321280 |   1096x | 393.848 us | 0.39% | 380.272 us | 0.25% |   4.219T |   1373x | 376.796 us |
|      CCCL_fp64emu_mid | 1069547520 |    380x | 788.665 us | 0.20% | 774.936 us | 0.13% |   1.380T |    666x | 778.935 us |
|     CCCL_fp64emu_high | 1069547520 |    710x |   1.918 ms | 0.10% |   1.904 ms | 0.08% | 561.729G |    710x |   1.911 ms |
|  CCCL_fp64emu_unp_mid | 1069547520 |    364x | 473.024 us | 0.28% | 459.203 us | 0.19% |   2.329T |   1127x | 460.915 us |
| CCCL_fp64emu_unp_high | 1069547520 |    306x | 908.485 us | 0.19% | 894.878 us | 0.12% |   1.195T |    580x | 901.351 us |

## bench_fma

### [0] NVIDIA GeForce RTX 5090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|
|               Native_FP64 | 1069547520 |    304x |   1.325 ms | 0.35% |   1.311 ms | 0.36% | 815.824G |    401x |   1.307 ms |
|          DF64_Kouya26_48b | 1069547520 |    966x | 381.183 us | 1.07% | 367.641 us | 1.08% |   2.909T |   1389x | 379.880 us |
|              DF64_Opt_48b | 1069547520 |    556x | 361.334 us | 1.87% | 347.806 us | 1.94% |   3.075T |   1498x | 352.456 us |
|             DF64_Lazy_48b | 1069547520 |    452x | 228.401 us | 1.54% | 214.767 us | 1.50% |   4.980T |   2425x | 218.410 us |
|          CCCL_fp32mp2_mid | 1069547520 |    492x | 343.248 us | 2.20% | 329.368 us | 2.31% |   3.247T |   1638x | 331.686 us |
|          CCCL_fp32mp2_low | 1069547520 |    374x | 307.009 us | 0.58% | 293.402 us | 0.53% |   3.645T |   1762x | 299.604 us |
|          TF72_Kouya26_72b | 1069547520 |    388x |   1.627 ms | 0.26% |   1.613 ms | 0.25% | 663.089G |    388x |   1.624 ms |
|                 uFP64_61b | 1069547520 |    608x | 874.157 us | 1.71% | 860.523 us | 1.71% |   1.243T |    608x | 872.170 us |
|            uFP64_DualPipe | 1336934400 |    318x | 752.684 us | 0.15% | 738.905 us | 0.12% |   1.809T |    704x | 745.388 us |
|               uFP64_Exact | 1069547520 |    334x |   1.288 ms | 0.12% |   1.275 ms | 0.09% | 838.987G |    409x |   1.282 ms |
|          uFP64_Exact_Pure | 1069547520 |    312x |   1.280 ms | 0.10% |   1.266 ms | 0.08% | 844.763G |    412x |   1.272 ms |
|                 SoftFloat | 1069547520 |    324x |   3.552 ms | 0.17% |   3.538 ms | 0.17% | 302.303G |    324x |   3.539 ms |
|      uFP64_Exact_DualPipe | 1069547520 |    430x | 745.192 us | 0.32% | 731.292 us | 0.30% |   1.463T |    708x | 739.011 us |
|        BFP64_SplitAcc_58b | 1069547520 |     22x | 255.236 us | 0.46% | 241.757 us | 0.18% |   4.424T |   2149x | 238.363 us |
|            BFP64_DualPipe | 2406481920 |    512x | 502.303 us | 0.33% | 488.564 us | 0.26% |   4.926T |   1065x | 489.861 us |
|            TC_FP64_MMA_S8 | 1069547520 |     96x | 158.148 us | 0.58% | 145.045 us | 0.54% |   7.374T |   3622x | 140.613 us |
|             Ozaki2_CRT_S8 | 4278190080 |     10x | 157.236 us | 0.69% | 143.360 us | 0.00% |  29.842T |   3602x | 142.287 us |
|           Ozaki2_DualPipe | 2197585920 |     40x |  88.780 us | 0.62% |  75.775 us | 0.01% |  29.001T |  20583x |  72.660 us |
|     TriPipe_TC_BFP_Native | 2673868800 |     10x | 427.451 us | 0.15% | 413.696 us | 0.00% |   6.463T |   1263x | 409.832 us |
|      CCCL_fp64emu_mid_mad | 1069547520 |    374x |   2.451 ms | 0.55% |   2.437 ms | 0.55% | 438.827G |    374x |   2.448 ms |
|     CCCL_fp64emu_high_fma | 1069547520 |    304x |   4.284 ms | 0.05% |   4.271 ms | 0.05% | 250.450G |    304x |   4.275 ms |
|  CCCL_fp64emu_unp_mid_mad | 1069547520 |    300x |   1.368 ms | 0.10% |   1.355 ms | 0.08% | 789.474G |    386x |   1.361 ms |
|  CCCL_fp64emu_unp_mid_fma | 1069547520 |    312x |   3.235 ms | 0.07% |   3.221 ms | 0.05% | 332.049G |    312x |   3.225 ms |
| CCCL_fp64emu_unp_high_fma | 1069547520 |    360x |   3.234 ms | 0.08% |   3.220 ms | 0.06% | 332.135G |    360x |   3.224 ms |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 5090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   div |          Native_FP64 | 267386880 |    300x |   2.459 ms | 0.35% |   2.446 ms | 0.35% | 109.331G |    300x |   2.441 ms |
|  sqrt |          Native_FP64 | 267386880 |    306x |   2.466 ms | 0.06% |   2.452 ms | 0.03% | 109.034G |    306x |   2.450 ms |
| rsqrt |          Native_FP64 | 267386880 |    322x |   1.935 ms | 0.67% |   1.920 ms | 0.05% | 139.232G |    322x |   1.918 ms |
|   div |         DF64_Opt_48b | 267386880 |     10x | 103.400 us | 0.47% |  90.112 us | 0.00% |   2.967T |   5685x |  95.837 us |
|   div |     CCCL_fp32mp2_mid | 267386880 |    476x | 108.190 us | 3.59% |  94.095 us | 3.11% |   2.842T |   5530x |  97.424 us |
|  sqrt |     CCCL_fp32mp2_mid | 267386880 |    554x | 107.045 us | 4.56% |  93.635 us | 4.79% |   2.856T |   5693x |  91.944 us |
| rsqrt |     CCCL_fp32mp2_mid | 267386880 |    332x | 155.118 us | 0.75% | 141.766 us | 0.60% |   1.886T |   3623x | 144.776 us |
|   div |      uFP64_Cubic_60b | 267386880 |     22x | 380.808 us | 0.36% | 366.685 us | 0.12% | 729.200G |   1415x | 369.013 us |
|  sqrt |      uFP64_Cubic_60b | 267386880 |    502x | 266.537 us | 0.61% | 252.882 us | 0.41% |   1.057T |   2030x | 258.028 us |
| rsqrt |      uFP64_Cubic_60b | 267386880 |    572x | 260.259 us | 0.54% | 246.833 us | 0.42% |   1.083T |   2068x | 251.762 us |
|   div |       uFP64_DualPipe | 150405120 |    520x | 205.856 us | 0.53% | 192.260 us | 0.37% | 782.299G |   2682x | 198.519 us |
|   div |          uFP64_Exact | 267386880 |    300x | 509.425 us | 0.21% | 495.758 us | 0.11% | 539.349G |   1049x | 501.909 us |
|  sqrt |          uFP64_Exact | 267386880 |    326x | 366.215 us | 0.34% | 352.327 us | 0.11% | 758.917G |   1470x | 358.261 us |
| rsqrt |          uFP64_Exact | 267386880 |     40x | 271.806 us | 0.39% | 258.407 us | 0.31% |   1.035T |   1996x | 262.811 us |
|   div |     uFP64_Exact_Pure | 267386880 |    162x | 511.413 us | 0.23% | 497.726 us | 0.06% | 537.217G |   1042x | 504.037 us |
|  sqrt |     uFP64_Exact_Pure | 267386880 |    130x | 366.155 us | 0.31% | 352.339 us | 0.13% | 758.892G |   1472x | 358.292 us |
| rsqrt |     uFP64_Exact_Pure | 267386880 |    144x | 272.284 us | 0.59% | 258.366 us | 0.30% |   1.035T |   1977x | 262.642 us |
|   div |            SoftFloat | 267386880 |    372x |   1.106 ms | 0.29% |   1.092 ms | 0.28% | 244.856G |    477x |   1.093 ms |
|  sqrt |            SoftFloat | 267386880 |    420x | 805.314 us | 0.27% | 791.630 us | 0.23% | 337.768G |    651x | 796.763 us |
|  sqrt |         Mesa_float64 | 267386880 |    428x |   1.442 ms | 1.19% |   1.428 ms | 1.20% | 187.187G |    428x |   1.448 ms |
|   div | uFP64_Exact_DualPipe | 158760960 |    390x | 285.947 us | 0.37% | 272.421 us | 0.10% | 582.779G |   1905x | 279.501 us |
|   div |    CCCL_fp64emu_high | 267386880 |    322x |   1.199 ms | 0.18% |   1.185 ms | 0.15% | 225.549G |    439x |   1.190 ms |
|  sqrt |    CCCL_fp64emu_high | 267386880 |    370x |   1.062 ms | 0.23% |   1.049 ms | 0.20% | 255.013G |    494x |   1.053 ms |
| rsqrt |    CCCL_fp64emu_high | 267386880 |    358x |   2.233 ms | 0.13% |   2.219 ms | 0.11% | 120.504G |    358x |   2.222 ms |
|   div | CCCL_fp64emu_unp_mid | 267386880 |    368x |   1.060 ms | 0.21% |   1.047 ms | 0.18% | 255.441G |    495x |   1.051 ms |
|  sqrt | CCCL_fp64emu_unp_mid | 267386880 |    378x | 962.885 us | 0.38% | 949.096 us | 0.17% | 281.728G |    548x | 949.982 us |
| rsqrt | CCCL_fp64emu_unp_mid | 267386880 |    332x |   1.892 ms | 0.16% |   1.878 ms | 0.15% | 142.360G |    332x |   1.882 ms |

## bench_math

### [0] NVIDIA GeForce RTX 5090

|  Op   |      Method      |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   log |      Native_FP64 | 133693440 |    300x |   4.788 ms | 0.24% |   4.775 ms | 0.24% |  28.001G |    300x |   4.770 ms |
|  log2 |      Native_FP64 | 133693440 |    380x |   5.112 ms | 0.03% |   5.098 ms | 0.02% |  26.223G |    380x |   5.096 ms |
| log10 |      Native_FP64 | 133693440 |    312x |   5.111 ms | 0.03% |   5.098 ms | 0.02% |  26.226G |    312x |   5.095 ms |
| log1p |      Native_FP64 | 133693440 |    526x |   3.636 ms | 0.03% |   3.623 ms | 0.02% |  36.906G |    526x |   3.620 ms |
|   exp |      Native_FP64 | 133693440 |    304x |   2.608 ms | 0.11% |   2.594 ms | 0.10% |  51.530G |    304x |   2.591 ms |
|  exp2 |      Native_FP64 | 133693440 |    342x |   2.769 ms | 0.05% |   2.755 ms | 0.03% |  48.521G |    342x |   2.753 ms |
| expm1 |      Native_FP64 | 133693440 |    438x |   3.214 ms | 0.04% |   3.200 ms | 0.03% |  41.775G |    438x |   3.198 ms |
|   sin |      Native_FP64 | 133693440 |    342x |   3.197 ms | 0.05% |   3.184 ms | 0.04% |  41.990G |    342x |   3.181 ms |
|   cos |      Native_FP64 | 133693440 |    326x |   3.197 ms | 0.04% |   3.183 ms | 0.03% |  42.000G |    326x |   3.181 ms |
|   tan |      Native_FP64 | 133693440 |    492x |   4.342 ms | 0.03% |   4.328 ms | 0.01% |  30.889G |    492x |   4.325 ms |
|  atan |      Native_FP64 | 133693440 |    312x |   4.043 ms | 0.03% |   4.030 ms | 0.02% |  33.177G |    312x |   4.027 ms |
| atan2 |      Native_FP64 | 133693440 |    422x |   5.872 ms | 0.03% |   5.858 ms | 0.02% |  22.821G |    422x |   5.856 ms |
|   pow |      Native_FP64 | 133693440 |    306x |  13.460 ms | 0.01% |  13.447 ms | 0.01% |   9.943G |    306x |  13.443 ms |
|  cbrt |      Native_FP64 | 133693440 |    302x |   2.185 ms | 0.06% |   2.171 ms | 0.03% |  61.570G |    302x |   2.169 ms |
| hypot |      Native_FP64 | 133693440 |    506x |   2.413 ms | 0.06% |   2.399 ms | 0.04% |  55.724G |    506x |   2.397 ms |
|  sinh |      Native_FP64 | 133693440 |    430x |   1.620 ms | 0.09% |   1.607 ms | 0.06% |  83.197G |    430x |   1.604 ms |
|  cosh |      Native_FP64 | 133693440 |    396x |   3.368 ms | 0.03% |   3.354 ms | 0.02% |  39.857G |    396x |   3.352 ms |
|  tanh |      Native_FP64 | 133693440 |    520x |   2.454 ms | 0.36% |   2.440 ms | 0.03% |  54.789G |    520x |   2.438 ms |
|  erfc |      Native_FP64 | 133693440 |    448x |   9.970 ms | 0.01% |   9.956 ms | 0.01% |  13.428G |    448x |   9.954 ms |
|   log |      uFP64_Exact | 133693440 |    530x |   1.293 ms | 1.47% |   1.279 ms | 1.48% | 104.496G |    530x |   1.302 ms |
|  log2 |      uFP64_Exact | 133693440 |    348x |   1.304 ms | 0.17% |   1.290 ms | 0.13% | 103.611G |    403x |   1.295 ms |
| log10 |      uFP64_Exact | 133693440 |    344x |   1.324 ms | 0.18% |   1.311 ms | 0.14% | 101.995G |    397x |   1.316 ms |
| log1p |      uFP64_Exact | 133693440 |    356x |   1.284 ms | 0.25% |   1.271 ms | 0.20% | 105.223G |    409x |   1.275 ms |
|   exp |      uFP64_Exact | 133693440 |    346x |   1.109 ms | 0.28% |   1.095 ms | 0.23% | 122.045G |    474x |   1.098 ms |
|  exp2 |      uFP64_Exact | 133693440 |    352x |   1.118 ms | 0.25% |   1.104 ms | 0.22% | 121.083G |    470x |   1.106 ms |
| expm1 |      uFP64_Exact | 133693440 |    372x |   1.142 ms | 0.25% |   1.129 ms | 0.22% | 118.455G |    459x |   1.132 ms |
|   sin |      uFP64_Exact | 133693440 |    342x |   1.135 ms | 0.23% |   1.122 ms | 0.20% | 119.205G |    463x |   1.124 ms |
|   cos |      uFP64_Exact | 133693440 |    362x |   1.131 ms | 0.21% |   1.118 ms | 0.19% | 119.622G |    464x |   1.120 ms |
|   tan |      uFP64_Exact | 133693440 |    334x |   1.750 ms | 0.18% |   1.736 ms | 0.16% |  77.005G |    334x |   1.741 ms |
|  atan |      uFP64_Exact | 133693440 |    326x |   1.811 ms | 0.18% |   1.797 ms | 0.16% |  74.393G |    326x |   1.805 ms |
| atan2 |      uFP64_Exact | 133693440 |    332x |   1.559 ms | 0.22% |   1.545 ms | 0.20% |  86.530G |    336x |   1.550 ms |
|   pow |      uFP64_Exact | 133693440 |    378x |   3.284 ms | 0.21% |   3.270 ms | 0.11% |  40.884G |    378x |   3.277 ms |
|  cbrt |      uFP64_Exact | 133693440 |    362x | 950.469 us | 0.23% | 936.784 us | 0.21% | 142.715G |    550x | 939.364 us |
| hypot |      uFP64_Exact | 133693440 |    338x | 841.643 us | 0.22% | 828.089 us | 0.18% | 161.448G |    622x | 831.017 us |
|  sinh |      uFP64_Exact | 133693440 |    380x | 923.477 us | 0.24% | 909.959 us | 0.21% | 146.922G |    566x | 914.799 us |
|  cosh |      uFP64_Exact | 133693440 |    340x | 927.744 us | 0.19% | 914.155 us | 0.15% | 146.248G |    566x | 915.961 us |
|  tanh |      uFP64_Exact | 133693440 |    330x |   1.453 ms | 0.26% |   1.440 ms | 0.24% |  92.864G |    361x |   1.445 ms |
|  erfc |      uFP64_Exact | 133693440 |    336x |   1.356 ms | 0.21% |   1.342 ms | 0.18% |  99.634G |    387x |   1.347 ms |
|   log | uFP64_Exact_Pure | 133693440 |    348x |   1.333 ms | 0.14% |   1.319 ms | 0.11% | 101.340G |    394x |   1.324 ms |
|  log2 | uFP64_Exact_Pure | 133693440 |    364x |   1.315 ms | 0.16% |   1.301 ms | 0.12% | 102.740G |    399x |   1.306 ms |
| log10 | uFP64_Exact_Pure | 133693440 |    340x |   1.342 ms | 0.16% |   1.328 ms | 0.13% | 100.667G |    392x |   1.333 ms |
| log1p | uFP64_Exact_Pure | 133693440 |    336x |   1.296 ms | 0.19% |   1.282 ms | 0.17% | 104.269G |    405x |   1.286 ms |
|   exp | uFP64_Exact_Pure | 133693440 |    350x |   1.121 ms | 0.23% |   1.108 ms | 0.20% | 120.711G |    468x |   1.110 ms |
|  exp2 | uFP64_Exact_Pure | 133693440 |    378x |   1.127 ms | 0.20% |   1.114 ms | 0.16% | 120.047G |    465x |   1.116 ms |
| expm1 | uFP64_Exact_Pure | 133693440 |    372x |   1.155 ms | 0.26% |   1.141 ms | 0.24% | 117.159G |    454x |   1.146 ms |
|   sin | uFP64_Exact_Pure | 133693440 |    318x |   1.131 ms | 0.22% |   1.117 ms | 0.18% | 119.668G |    463x |   1.120 ms |
|   cos | uFP64_Exact_Pure | 133693440 |    328x |   1.132 ms | 0.23% |   1.119 ms | 0.20% | 119.515G |    464x |   1.122 ms |
|   tan | uFP64_Exact_Pure | 133693440 |    338x |   1.756 ms | 0.17% |   1.743 ms | 0.15% |  76.714G |    338x |   1.747 ms |
|  atan | uFP64_Exact_Pure | 133693440 |    318x |   1.808 ms | 0.15% |   1.794 ms | 0.12% |  74.535G |    318x |   1.799 ms |
| atan2 | uFP64_Exact_Pure | 133693440 |    350x |   1.561 ms | 0.19% |   1.548 ms | 0.18% |  86.386G |    350x |   1.552 ms |
|   pow | uFP64_Exact_Pure | 133693440 |    308x |   3.305 ms | 0.10% |   3.291 ms | 0.09% |  40.622G |    308x |   3.296 ms |
|  cbrt | uFP64_Exact_Pure | 133693440 |    376x | 952.437 us | 0.26% | 938.856 us | 0.22% | 142.400G |    550x | 942.214 us |
| hypot | uFP64_Exact_Pure | 133693440 |    376x | 842.960 us | 0.26% | 829.438 us | 0.22% | 161.186G |    619x | 834.300 us |
|  sinh | uFP64_Exact_Pure | 133693440 |    404x | 923.591 us | 0.24% | 910.002 us | 0.21% | 146.916G |    568x | 914.749 us |
|  cosh | uFP64_Exact_Pure | 133693440 |     10x | 933.821 us | 0.11% | 919.552 us | 0.00% | 145.390G |    562x | 918.953 us |
|  tanh | uFP64_Exact_Pure | 133693440 |    346x |   1.452 ms | 0.22% |   1.438 ms | 0.20% |  92.954G |    362x |   1.443 ms |
|  erfc | uFP64_Exact_Pure | 133693440 |    348x |   1.360 ms | 0.20% |   1.346 ms | 0.18% |  99.312G |    385x |   1.351 ms |
|   log |       uFP64_Fast | 133693440 |     10x |   1.191 ms | 0.08% |   1.176 ms | 0.00% | 113.728G |    442x |   1.179 ms |
|  log2 |       uFP64_Fast | 133693440 |    320x |   1.179 ms | 0.11% |   1.166 ms | 0.08% | 114.695G |    446x |   1.170 ms |
| log10 |       uFP64_Fast | 133693440 |    322x |   1.231 ms | 0.14% |   1.217 ms | 0.11% | 109.829G |    427x |   1.222 ms |
| log1p |       uFP64_Fast | 133693440 |    370x |   1.317 ms | 0.18% |   1.304 ms | 0.15% | 102.553G |    399x |   1.308 ms |
|   exp |       uFP64_Fast | 133693440 |    372x |   1.230 ms | 1.48% |   1.215 ms | 0.23% | 110.050G |    426x |   1.219 ms |
|  exp2 |       uFP64_Fast | 133693440 |    340x |   1.228 ms | 0.20% |   1.214 ms | 0.17% | 110.118G |    428x |   1.216 ms |
| expm1 |       uFP64_Fast | 133693440 |    360x |   1.250 ms | 0.21% |   1.236 ms | 0.19% | 108.160G |    421x |   1.241 ms |
|   sin |       uFP64_Fast | 133693440 |    374x | 937.426 us | 0.24% | 923.900 us | 0.21% | 144.706G |    552x | 927.763 us |
|   cos |       uFP64_Fast | 133693440 |    372x | 934.624 us | 0.27% | 921.083 us | 0.23% | 145.148G |    561x | 925.464 us |
|   tan |       uFP64_Fast | 133693440 |    336x |   1.547 ms | 0.13% |   1.533 ms | 0.10% |  87.192G |    339x |   1.538 ms |
|  atan |       uFP64_Fast | 133693440 |    324x |   1.636 ms | 0.12% |   1.622 ms | 0.10% |  82.408G |    324x |   1.627 ms |
| atan2 |       uFP64_Fast | 133693440 |    338x |   1.384 ms | 0.18% |   1.370 ms | 0.15% |  97.566G |    379x |   1.375 ms |
|   pow |       uFP64_Fast | 133693440 |    314x |   3.730 ms | 0.10% |   3.716 ms | 0.09% |  35.975G |    314x |   3.722 ms |
|  cbrt |       uFP64_Fast | 133693440 |     10x | 810.078 us | 0.08% | 796.672 us | 0.00% | 167.815G |    649x | 798.318 us |
| hypot |       uFP64_Fast | 133693440 |    392x | 796.691 us | 0.50% | 783.026 us | 0.16% | 170.739G |    661x | 784.928 us |
|  sinh |       uFP64_Fast | 133693440 |    348x | 726.315 us | 0.21% | 712.726 us | 0.15% | 187.580G |    728x | 718.553 us |
|  cosh |       uFP64_Fast | 133693440 |    394x | 736.396 us | 0.27% | 722.747 us | 0.21% | 184.980G |    711x | 727.942 us |
|  tanh |       uFP64_Fast | 133693440 |    314x |   1.268 ms | 0.15% |   1.254 ms | 0.13% | 106.573G |    415x |   1.259 ms |
|  erfc |       uFP64_Fast | 133693440 |    334x |   1.454 ms | 0.16% |   1.440 ms | 0.14% |  92.827G |    361x |   1.445 ms |
