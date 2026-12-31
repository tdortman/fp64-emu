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
Run:  [1/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.301841ms GPU, 1.315255ms CPU, 0.76s total GPU, 0.80s total wall, 584x 
Pass: Batch: 1.299207ms GPU, 0.76s total GPU, 0.76s total wall, 584x
Run:  [2/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.413518ms GPU, 0.426896ms CPU, 0.19s total GPU, 0.22s total wall, 450x 
Pass: Batch: 0.427361ms GPU, 0.53s total GPU, 0.53s total wall, 1250x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.237586ms GPU, 0.250838ms CPU, 0.11s total GPU, 0.14s total wall, 452x 
Pass: Batch: 0.234432ms GPU, 0.52s total GPU, 0.52s total wall, 2204x
Run:  [4/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.953512ms GPU, 0.967006ms CPU, 0.39s total GPU, 0.43s total wall, 414x 
Pass: Batch: 0.960268ms GPU, 0.52s total GPU, 0.52s total wall, 546x
Run:  [5/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.476467ms GPU, 0.489617ms CPU, 0.26s total GPU, 0.31s total wall, 554x 
Pass: Batch: 0.486038ms GPU, 0.52s total GPU, 0.52s total wall, 1080x
Run:  [6/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.377088ms GPU, 0.390680ms CPU, 0.11s total GPU, 0.14s total wall, 300x 
Pass: Batch: 0.382604ms GPU, 0.53s total GPU, 0.53s total wall, 1376x
Run:  [7/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.867487ms GPU, 0.880374ms CPU, 0.34s total GPU, 0.37s total wall, 396x 
Pass: Batch: 0.872311ms GPU, 0.52s total GPU, 0.52s total wall, 597x
Run:  [8/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.864791ms GPU, 0.878457ms CPU, 0.31s total GPU, 0.34s total wall, 364x 
Pass: Batch: 0.869976ms GPU, 0.52s total GPU, 0.52s total wall, 599x
Run:  [9/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.107891ms GPU, 2.120875ms CPU, 0.71s total GPU, 0.73s total wall, 336x 
Pass: Batch: 2.107572ms GPU, 0.71s total GPU, 0.71s total wall, 336x
Run:  [10/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.180580ms GPU, 2.193705ms CPU, 0.79s total GPU, 0.81s total wall, 360x 
Pass: Batch: 2.179604ms GPU, 0.78s total GPU, 0.78s total wall, 360x
Run:  [11/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.432128ms GPU, 0.445030ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.445331ms GPU, 0.54s total GPU, 0.54s total wall, 1202x
Run:  [12/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.040960ms GPU, 0.054634ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.039305ms GPU, 1.47s total GPU, 1.47s total wall, 37407x
Run:  [13/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.120372ms GPU, 1.133412ms CPU, 0.37s total GPU, 0.40s total wall, 334x 
Pass: Batch: 1.122655ms GPU, 0.52s total GPU, 0.52s total wall, 464x
Run:  [14/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.972923ms GPU, 1.985996ms CPU, 0.65s total GPU, 0.67s total wall, 328x 
Pass: Batch: 1.978281ms GPU, 0.65s total GPU, 0.65s total wall, 328x
Run:  [15/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.907620ms GPU, 0.920830ms CPU, 0.35s total GPU, 0.38s total wall, 382x 
Pass: Batch: 0.914258ms GPU, 0.52s total GPU, 0.52s total wall, 569x
Run:  [16/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.284042ms GPU, 1.297502ms CPU, 0.50s total GPU, 0.53s total wall, 386x 
Pass: Batch: 1.286628ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [17/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.310370ms GPU, 1.323388ms CPU, 0.33s total GPU, 0.35s total wall, 252x 
Pass: Batch: 1.302850ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [18/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.156913ms GPU, 0.169983ms CPU, 0.05s total GPU, 0.07s total wall, 306x 
Pass: Batch: 0.158571ms GPU, 0.52s total GPU, 0.52s total wall, 3286x
Run:  [19/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.176923ms GPU, 0.189937ms CPU, 0.08s total GPU, 0.11s total wall, 428x 
Pass: Batch: 0.176801ms GPU, 0.52s total GPU, 0.52s total wall, 2933x
Run:  [20/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.088521ms GPU, 1.101657ms CPU, 0.52s total GPU, 0.56s total wall, 482x 
Pass: Batch: 1.093670ms GPU, 0.53s total GPU, 0.53s total wall, 482x
Run:  [21/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.525179ms GPU, 0.538175ms CPU, 0.30s total GPU, 0.34s total wall, 562x 
Pass: Batch: 0.535096ms GPU, 0.52s total GPU, 0.52s total wall, 981x
Run:  [22/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.277765ms GPU, 0.291021ms CPU, 0.14s total GPU, 0.19s total wall, 522x 
Pass: Batch: 0.282865ms GPU, 0.53s total GPU, 0.53s total wall, 1874x
Run:  [23/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.372643ms GPU, 0.385718ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.360387ms GPU, 1.50s total GPU, 1.50s total wall, 4152x
Run:  [24/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.350557ms GPU, 0.363598ms CPU, 0.03s total GPU, 0.04s total wall, 88x 
Pass: Batch: 0.346383ms GPU, 0.51s total GPU, 0.51s total wall, 1475x
Run:  [25/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.780653ms GPU, 0.793590ms CPU, 0.28s total GPU, 0.30s total wall, 354x 
Pass: Batch: 0.785994ms GPU, 0.52s total GPU, 0.52s total wall, 664x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.778461ms GPU, 0.791508ms CPU, 0.31s total GPU, 0.33s total wall, 392x 
Pass: Batch: 0.783829ms GPU, 0.52s total GPU, 0.52s total wall, 666x
Run:  [27/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.923495ms GPU, 1.936800ms CPU, 0.62s total GPU, 0.64s total wall, 320x 
Pass: Batch: 1.928909ms GPU, 0.62s total GPU, 0.62s total wall, 320x
Run:  [28/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.004973ms GPU, 2.018088ms CPU, 0.67s total GPU, 0.69s total wall, 332x 
Pass: Batch: 2.005529ms GPU, 0.67s total GPU, 0.67s total wall, 332x
Run:  [29/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.391054ms GPU, 0.404235ms CPU, 0.13s total GPU, 0.16s total wall, 344x 
Pass: Batch: 0.397166ms GPU, 0.53s total GPU, 0.53s total wall, 1326x
Run:  [30/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.315671ms GPU, 0.328966ms CPU, 0.03s total GPU, 0.03s total wall, 88x 
Pass: Batch: 0.316175ms GPU, 0.52s total GPU, 0.52s total wall, 1639x
Run:  [31/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.383069ms GPU, 0.396245ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.375835ms GPU, 0.51s total GPU, 0.51s total wall, 1354x
Run:  [32/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.766731ms GPU, 0.779842ms CPU, 0.30s total GPU, 0.33s total wall, 392x 
Pass: Batch: 0.769268ms GPU, 0.52s total GPU, 0.52s total wall, 677x
Run:  [33/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.875215ms GPU, 1.888217ms CPU, 0.60s total GPU, 0.62s total wall, 318x 
Pass: Batch: 1.880566ms GPU, 0.60s total GPU, 0.60s total wall, 318x
Run:  [34/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.455190ms GPU, 0.468486ms CPU, 0.23s total GPU, 0.27s total wall, 516x 
Pass: Batch: 0.455317ms GPU, 0.52s total GPU, 0.52s total wall, 1140x
Run:  [35/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.881442ms GPU, 0.894316ms CPU, 0.30s total GPU, 0.33s total wall, 340x 
Pass: Batch: 0.884495ms GPU, 0.52s total GPU, 0.52s total wall, 586x
Run:  [36/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.310490ms GPU, 1.323344ms CPU, 0.31s total GPU, 0.33s total wall, 240x 
Pass: Batch: 1.306279ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [37/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.361063ms GPU, 0.374228ms CPU, 0.17s total GPU, 0.21s total wall, 480x 
Pass: Batch: 0.374295ms GPU, 0.53s total GPU, 0.53s total wall, 1423x
Run:  [38/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.343589ms GPU, 0.356586ms CPU, 0.19s total GPU, 0.23s total wall, 548x 
Pass: Batch: 0.347797ms GPU, 0.53s total GPU, 0.53s total wall, 1514x
Run:  [39/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.213157ms GPU, 0.226265ms CPU, 0.10s total GPU, 0.13s total wall, 460x 
Pass: Batch: 0.215916ms GPU, 0.52s total GPU, 0.52s total wall, 2429x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.326826ms GPU, 0.339782ms CPU, 0.14s total GPU, 0.18s total wall, 438x 
Pass: Batch: 0.327784ms GPU, 0.52s total GPU, 0.52s total wall, 1588x
Run:  [41/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.291108ms GPU, 0.304315ms CPU, 0.12s total GPU, 0.15s total wall, 398x 
Pass: Batch: 0.296284ms GPU, 0.53s total GPU, 0.53s total wall, 1779x
Run:  [42/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.596240ms GPU, 1.609293ms CPU, 0.67s total GPU, 0.70s total wall, 418x 
Pass: Batch: 1.619473ms GPU, 0.68s total GPU, 0.68s total wall, 418x
Run:  [43/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.844624ms GPU, 0.857671ms CPU, 0.40s total GPU, 0.44s total wall, 476x 
Pass: Batch: 0.861767ms GPU, 0.52s total GPU, 0.52s total wall, 608x
Run:  [44/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.731137ms GPU, 0.744049ms CPU, 0.22s total GPU, 0.24s total wall, 302x 
Pass: Batch: 0.737424ms GPU, 0.52s total GPU, 0.52s total wall, 710x
Run:  [45/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.245767ms GPU, 1.259098ms CPU, 0.42s total GPU, 0.45s total wall, 338x 
Pass: Batch: 1.252205ms GPU, 0.52s total GPU, 0.52s total wall, 417x
Run:  [46/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.261311ms GPU, 1.274676ms CPU, 0.38s total GPU, 0.41s total wall, 304x 
Pass: Batch: 1.266919ms GPU, 0.52s total GPU, 0.52s total wall, 413x
Run:  [47/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.480660ms GPU, 3.493793ms CPU, 1.11s total GPU, 1.13s total wall, 318x 
Pass: Batch: 3.481748ms GPU, 1.11s total GPU, 1.11s total wall, 318x
Run:  [48/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.724311ms GPU, 0.737319ms CPU, 0.36s total GPU, 0.40s total wall, 502x 
Pass: Batch: 0.732804ms GPU, 0.52s total GPU, 0.52s total wall, 712x
Run:  [49/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.241663ms GPU, 0.255210ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.236074ms GPU, 0.51s total GPU, 0.51s total wall, 2149x
Run:  [50/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.487424ms GPU, 0.500606ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.485576ms GPU, 0.52s total GPU, 0.52s total wall, 1067x
Run:  [51/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.143930ms GPU, 0.157032ms CPU, 0.06s total GPU, 0.10s total wall, 438x 
Pass: Batch: 0.139909ms GPU, 0.51s total GPU, 0.51s total wall, 3671x
Run:  [52/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.143360ms GPU, 0.156646ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.141991ms GPU, 0.52s total GPU, 0.52s total wall, 3637x
Run:  [53/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.075776ms GPU, 0.089050ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.072686ms GPU, 1.49s total GPU, 1.49s total wall, 20550x
Run:  [54/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.411103ms GPU, 0.424028ms CPU, 0.12s total GPU, 0.15s total wall, 304x 
Pass: Batch: 0.406830ms GPU, 0.52s total GPU, 0.52s total wall, 1274x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.399777ms GPU, 2.413014ms CPU, 0.96s total GPU, 0.99s total wall, 398x 
Pass: Batch: 2.419251ms GPU, 0.96s total GPU, 0.96s total wall, 398x
Run:  [56/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.209001ms GPU, 4.222006ms CPU, 1.89s total GPU, 1.92s total wall, 448x 
Pass: Batch: 4.217159ms GPU, 1.89s total GPU, 1.89s total wall, 448x
Run:  [57/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.340249ms GPU, 1.353557ms CPU, 0.46s total GPU, 0.48s total wall, 342x 
Pass: Batch: 1.345874ms GPU, 0.52s total GPU, 0.52s total wall, 388x
Run:  [58/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.174013ms GPU, 3.187042ms CPU, 1.00s total GPU, 1.02s total wall, 314x 
Pass: Batch: 3.178832ms GPU, 1.00s total GPU, 1.00s total wall, 314x
Run:  [59/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.173307ms GPU, 3.186580ms CPU, 0.99s total GPU, 1.01s total wall, 312x 
Pass: Batch: 3.178233ms GPU, 0.99s total GPU, 0.99s total wall, 312x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.445183ms GPU, 2.458079ms CPU, 0.68s total GPU, 0.70s total wall, 278x 
Pass: Batch: 2.440269ms GPU, 0.68s total GPU, 0.68s total wall, 278x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.451941ms GPU, 2.465054ms CPU, 0.74s total GPU, 0.76s total wall, 302x 
Pass: Batch: 2.449540ms GPU, 0.74s total GPU, 0.74s total wall, 302x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.582062ms GPU, 1.595025ms CPU, 0.53s total GPU, 0.55s total wall, 332x 
Pass: Batch: 1.579717ms GPU, 0.52s total GPU, 0.52s total wall, 332x
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.090112ms GPU, 0.103480ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.094754ms GPU, 0.53s total GPU, 0.53s total wall, 5630x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098397ms GPU, 0.113480ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.096435ms GPU, 1.48s total GPU, 1.48s total wall, 15369x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.206159ms GPU, 0.219107ms CPU, 0.07s total GPU, 0.10s total wall, 346x 
Pass: Batch: 0.200289ms GPU, 0.52s total GPU, 0.52s total wall, 2601x
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.196701ms GPU, 0.209711ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.197667ms GPU, 0.52s total GPU, 0.52s total wall, 2609x
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.371393ms GPU, 0.384405ms CPU, 0.13s total GPU, 0.16s total wall, 348x 
Pass: Batch: 0.376961ms GPU, 0.53s total GPU, 0.53s total wall, 1398x
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.271229ms GPU, 0.284458ms CPU, 0.14s total GPU, 0.18s total wall, 526x 
Pass: Batch: 0.275024ms GPU, 0.52s total GPU, 0.52s total wall, 1906x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.254498ms GPU, 0.267406ms CPU, 0.08s total GPU, 0.11s total wall, 328x 
Pass: Batch: 0.257961ms GPU, 0.52s total GPU, 0.52s total wall, 2023x
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.196363ms GPU, 0.209577ms CPU, 0.06s total GPU, 0.09s total wall, 312x 
Pass: Batch: 0.201284ms GPU, 0.53s total GPU, 0.53s total wall, 2627x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.500265ms GPU, 0.513309ms CPU, 0.21s total GPU, 0.24s total wall, 416x 
Pass: Batch: 0.506035ms GPU, 0.52s total GPU, 0.52s total wall, 1036x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.366569ms GPU, 0.379684ms CPU, 0.14s total GPU, 0.17s total wall, 384x 
Pass: Batch: 0.372220ms GPU, 0.53s total GPU, 0.53s total wall, 1416x
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.266602ms GPU, 0.279938ms CPU, 0.03s total GPU, 0.04s total wall, 108x 
Pass: Batch: 0.268664ms GPU, 0.52s total GPU, 0.52s total wall, 1935x
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.498200ms GPU, 0.511472ms CPU, 0.19s total GPU, 0.22s total wall, 376x 
Pass: Batch: 0.504002ms GPU, 0.53s total GPU, 0.53s total wall, 1042x
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.366953ms GPU, 0.379815ms CPU, 0.10s total GPU, 0.12s total wall, 280x 
Pass: Batch: 0.372506ms GPU, 0.53s total GPU, 0.53s total wall, 1412x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.266588ms GPU, 0.279649ms CPU, 0.03s total GPU, 0.04s total wall, 112x 
Pass: Batch: 0.268855ms GPU, 0.52s total GPU, 0.52s total wall, 1937x
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.081361ms GPU, 1.094335ms CPU, 0.41s total GPU, 0.44s total wall, 380x 
Pass: Batch: 1.080897ms GPU, 0.52s total GPU, 0.52s total wall, 483x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.782408ms GPU, 0.795600ms CPU, 0.24s total GPU, 0.27s total wall, 312x 
Pass: Batch: 0.784064ms GPU, 0.52s total GPU, 0.52s total wall, 662x
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000862ms GPU, 0.012429ms CPU, 0.00s total GPU, 0.03s total wall, 406x 
Pass: Batch: 0.000030ms GPU, 1.36s total GPU, 1.36s total wall, 45093013x
Skip: N/A
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.413394ms GPU, 1.426364ms CPU, 0.62s total GPU, 0.66s total wall, 442x 
Pass: Batch: 1.429309ms GPU, 0.63s total GPU, 0.63s total wall, 442x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.274062ms GPU, 0.287059ms CPU, 0.13s total GPU, 0.17s total wall, 480x 
Pass: Batch: 0.279860ms GPU, 0.53s total GPU, 0.53s total wall, 1895x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.165748ms GPU, 1.178954ms CPU, 0.38s total GPU, 0.40s total wall, 324x 
Pass: Batch: 1.170038ms GPU, 0.52s total GPU, 0.52s total wall, 445x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.036295ms GPU, 1.049237ms CPU, 0.33s total GPU, 0.35s total wall, 316x 
Pass: Batch: 1.037636ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.181338ms GPU, 2.194420ms CPU, 0.70s total GPU, 0.72s total wall, 320x 
Pass: Batch: 2.187715ms GPU, 0.70s total GPU, 0.70s total wall, 320x
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.031773ms GPU, 1.044677ms CPU, 0.35s total GPU, 0.38s total wall, 342x 
Pass: Batch: 1.033542ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.939926ms GPU, 0.953019ms CPU, 0.36s total GPU, 0.39s total wall, 386x 
Pass: Batch: 0.939761ms GPU, 0.52s total GPU, 0.52s total wall, 555x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.853722ms GPU, 1.866763ms CPU, 0.58s total GPU, 0.60s total wall, 312x 
Pass: Batch: 1.855324ms GPU, 0.58s total GPU, 0.58s total wall, 312x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.761388ms GPU, 4.774471ms CPU, 1.43s total GPU, 1.45s total wall, 300x 
Pass: Batch: 4.757146ms GPU, 1.43s total GPU, 1.43s total wall, 300x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.088456ms GPU, 5.101625ms CPU, 1.67s total GPU, 1.69s total wall, 328x 
Pass: Batch: 5.086027ms GPU, 1.67s total GPU, 1.67s total wall, 328x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.088715ms GPU, 5.103134ms CPU, 1.58s total GPU, 1.60s total wall, 310x 
Pass: Batch: 5.064169ms GPU, 1.57s total GPU, 1.57s total wall, 310x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.298700ms GPU, 8.313008ms CPU, 2.56s total GPU, 2.58s total wall, 308x 
Pass: Batch: 8.296205ms GPU, 2.56s total GPU, 2.56s total wall, 308x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.584959ms GPU, 2.599272ms CPU, 0.81s total GPU, 0.83s total wall, 312x 
Pass: Batch: 2.582177ms GPU, 0.81s total GPU, 0.81s total wall, 312x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.746785ms GPU, 2.761152ms CPU, 0.86s total GPU, 0.88s total wall, 312x 
Pass: Batch: 2.743936ms GPU, 0.86s total GPU, 0.86s total wall, 312x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.191091ms GPU, 3.205601ms CPU, 1.58s total GPU, 1.62s total wall, 496x 
Pass: Batch: 3.188395ms GPU, 1.58s total GPU, 1.58s total wall, 496x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.146177ms GPU, 3.160690ms CPU, 1.03s total GPU, 1.05s total wall, 326x 
Pass: Batch: 3.143259ms GPU, 1.02s total GPU, 1.02s total wall, 326x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.146269ms GPU, 3.160533ms CPU, 0.98s total GPU, 1.01s total wall, 312x 
Pass: Batch: 3.143509ms GPU, 0.98s total GPU, 0.98s total wall, 312x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.324857ms GPU, 4.339247ms CPU, 1.32s total GPU, 1.35s total wall, 306x 
Pass: Batch: 4.322180ms GPU, 1.32s total GPU, 1.32s total wall, 306x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.021370ms GPU, 4.035821ms CPU, 1.55s total GPU, 1.58s total wall, 386x 
Pass: Batch: 4.018404ms GPU, 1.55s total GPU, 1.55s total wall, 386x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.849271ms GPU, 5.863636ms CPU, 1.77s total GPU, 1.79s total wall, 302x 
Pass: Batch: 5.846701ms GPU, 1.77s total GPU, 1.77s total wall, 302x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.435707ms GPU, 13.450089ms CPU, 5.35s total GPU, 5.38s total wall, 398x 
Pass: Batch: 13.432703ms GPU, 5.35s total GPU, 5.35s total wall, 398x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.162963ms GPU, 2.177479ms CPU, 0.70s total GPU, 0.73s total wall, 324x 
Pass: Batch: 2.160065ms GPU, 0.70s total GPU, 0.70s total wall, 324x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.390693ms GPU, 2.404865ms CPU, 1.11s total GPU, 1.15s total wall, 464x 
Pass: Batch: 2.387877ms GPU, 1.11s total GPU, 1.11s total wall, 464x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.598304ms GPU, 1.612823ms CPU, 0.70s total GPU, 0.73s total wall, 438x 
Pass: Batch: 1.595605ms GPU, 0.70s total GPU, 0.70s total wall, 438x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.346070ms GPU, 3.360209ms CPU, 1.05s total GPU, 1.07s total wall, 314x 
Pass: Batch: 3.343331ms GPU, 1.05s total GPU, 1.05s total wall, 314x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.023930ms GPU, 6.038305ms CPU, 1.88s total GPU, 1.90s total wall, 312x 
Pass: Batch: 6.021100ms GPU, 1.88s total GPU, 1.88s total wall, 312x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.949740ms GPU, 9.964149ms CPU, 3.38s total GPU, 3.41s total wall, 340x 
Pass: Batch: 9.946558ms GPU, 3.38s total GPU, 3.38s total wall, 340x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 4.916926ms GPU, 4.931385ms CPU, 1.69s total GPU, 1.72s total wall, 344x 
Pass: Batch: 4.914268ms GPU, 1.69s total GPU, 1.69s total wall, 344x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.237019ms GPU, 5.251288ms CPU, 1.59s total GPU, 1.61s total wall, 304x 
Pass: Batch: 5.234567ms GPU, 1.59s total GPU, 1.59s total wall, 304x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.237559ms GPU, 5.251939ms CPU, 2.62s total GPU, 2.65s total wall, 500x 
Pass: Batch: 5.234917ms GPU, 2.62s total GPU, 2.62s total wall, 500x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 8.494584ms GPU, 8.508916ms CPU, 3.67s total GPU, 3.70s total wall, 432x 
Pass: Batch: 8.491757ms GPU, 3.67s total GPU, 3.67s total wall, 432x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 2.754123ms GPU, 2.768640ms CPU, 1.25s total GPU, 1.28s total wall, 454x 
Pass: Batch: 2.751556ms GPU, 1.25s total GPU, 1.25s total wall, 454x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 2.915825ms GPU, 2.929978ms CPU, 1.04s total GPU, 1.07s total wall, 358x 
Pass: Batch: 2.913060ms GPU, 1.04s total GPU, 1.04s total wall, 358x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.688182ms GPU, 3.702478ms CPU, 1.69s total GPU, 1.72s total wall, 458x 
Pass: Batch: 3.685506ms GPU, 1.69s total GPU, 1.69s total wall, 458x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.352912ms GPU, 3.367289ms CPU, 1.24s total GPU, 1.27s total wall, 370x 
Pass: Batch: 3.349872ms GPU, 1.24s total GPU, 1.24s total wall, 370x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.351887ms GPU, 3.366253ms CPU, 1.94s total GPU, 1.98s total wall, 580x 
Pass: Batch: 3.349278ms GPU, 1.94s total GPU, 1.94s total wall, 580x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.627623ms GPU, 5.641892ms CPU, 2.21s total GPU, 2.23s total wall, 392x 
Pass: Batch: 5.625161ms GPU, 2.21s total GPU, 2.21s total wall, 392x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 4.793442ms GPU, 4.807785ms CPU, 1.50s total GPU, 1.52s total wall, 312x 
Pass: Batch: 4.790603ms GPU, 1.49s total GPU, 1.49s total wall, 312x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.027592ms GPU, 6.041969ms CPU, 2.29s total GPU, 2.32s total wall, 380x 
Pass: Batch: 6.024755ms GPU, 2.29s total GPU, 2.29s total wall, 380x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 13.610284ms GPU, 13.624859ms CPU, 4.87s total GPU, 4.90s total wall, 358x 
Pass: Batch: 13.608422ms GPU, 4.87s total GPU, 4.87s total wall, 358x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.339203ms GPU, 2.353638ms CPU, 1.20s total GPU, 1.24s total wall, 514x 
Pass: Batch: 2.336465ms GPU, 1.20s total GPU, 1.20s total wall, 514x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.562428ms GPU, 2.576761ms CPU, 1.09s total GPU, 1.12s total wall, 424x 
Pass: Batch: 2.559952ms GPU, 1.09s total GPU, 1.09s total wall, 424x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.459358ms GPU, 6.473706ms CPU, 2.61s total GPU, 2.64s total wall, 404x 
Pass: Batch: 6.456191ms GPU, 2.61s total GPU, 2.61s total wall, 404x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 3.517354ms GPU, 3.531722ms CPU, 1.34s total GPU, 1.37s total wall, 382x 
Pass: Batch: 3.514513ms GPU, 1.34s total GPU, 1.34s total wall, 382x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.208139ms GPU, 6.222447ms CPU, 2.41s total GPU, 2.44s total wall, 388x 
Pass: Batch: 6.205250ms GPU, 2.41s total GPU, 2.41s total wall, 388x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 10.123613ms GPU, 10.138007ms CPU, 3.77s total GPU, 3.79s total wall, 372x 
Pass: Batch: 10.119821ms GPU, 3.76s total GPU, 3.76s total wall, 372x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.465132ms GPU, 3.479541ms CPU, 1.39s total GPU, 1.43s total wall, 402x 
Pass: Batch: 3.474404ms GPU, 1.40s total GPU, 1.40s total wall, 402x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.554944ms GPU, 3.569305ms CPU, 1.11s total GPU, 1.14s total wall, 312x 
Pass: Batch: 3.555564ms GPU, 1.11s total GPU, 1.11s total wall, 312x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.765739ms GPU, 3.780382ms CPU, 1.54s total GPU, 1.58s total wall, 410x 
Pass: Batch: 3.765852ms GPU, 1.54s total GPU, 1.54s total wall, 410x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.753040ms GPU, 5.767614ms CPU, 2.15s total GPU, 2.19s total wall, 374x 
Pass: Batch: 5.748325ms GPU, 2.15s total GPU, 2.15s total wall, 374x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.666506ms GPU, 1.680881ms CPU, 0.81s total GPU, 0.86s total wall, 486x 
Pass: Batch: 1.678007ms GPU, 0.82s total GPU, 0.82s total wall, 486x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.835829ms GPU, 1.850266ms CPU, 0.69s total GPU, 0.72s total wall, 374x 
Pass: Batch: 1.840249ms GPU, 0.69s total GPU, 0.69s total wall, 374x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.412958ms GPU, 3.427857ms CPU, 1.62s total GPU, 1.66s total wall, 474x 
Pass: Batch: 3.412333ms GPU, 1.62s total GPU, 1.62s total wall, 474x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.433730ms GPU, 4.448232ms CPU, 1.98s total GPU, 2.02s total wall, 446x 
Pass: Batch: 4.428458ms GPU, 1.98s total GPU, 1.98s total wall, 446x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.049421ms GPU, 4.064029ms CPU, 2.10s total GPU, 2.15s total wall, 518x 
Pass: Batch: 4.016318ms GPU, 2.08s total GPU, 2.08s total wall, 518x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.873611ms GPU, 9.888125ms CPU, 5.04s total GPU, 5.08s total wall, 510x 
Pass: Batch: 9.892513ms GPU, 5.05s total GPU, 5.05s total wall, 510x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.977547ms GPU, 6.991968ms CPU, 3.29s total GPU, 3.33s total wall, 472x 
Pass: Batch: 6.974188ms GPU, 3.29s total GPU, 3.29s total wall, 472x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.467018ms GPU, 8.481950ms CPU, 4.49s total GPU, 4.53s total wall, 530x 
Pass: Batch: 8.474315ms GPU, 4.49s total GPU, 4.49s total wall, 530x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.950950ms GPU, 9.965537ms CPU, 3.80s total GPU, 3.83s total wall, 382x 
Pass: Batch: 9.944616ms GPU, 3.80s total GPU, 3.80s total wall, 382x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.692234ms GPU, 2.706719ms CPU, 1.19s total GPU, 1.23s total wall, 442x 
Pass: Batch: 2.706694ms GPU, 1.20s total GPU, 1.20s total wall, 442x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.141215ms GPU, 3.155812ms CPU, 1.11s total GPU, 1.15s total wall, 354x 
Pass: Batch: 3.144881ms GPU, 1.11s total GPU, 1.11s total wall, 354x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.313495ms GPU, 10.328023ms CPU, 4.35s total GPU, 4.39s total wall, 422x 
Pass: Batch: 10.302115ms GPU, 4.35s total GPU, 4.35s total wall, 422x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.396655ms GPU, 4.411179ms CPU, 1.79s total GPU, 1.82s total wall, 406x 
Pass: Batch: 4.413850ms GPU, 1.79s total GPU, 1.79s total wall, 406x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.409126ms GPU, 6.423683ms CPU, 3.09s total GPU, 3.13s total wall, 482x 
Pass: Batch: 6.417871ms GPU, 3.09s total GPU, 3.09s total wall, 482x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.073953ms GPU, 10.088431ms CPU, 4.29s total GPU, 4.33s total wall, 426x 
Pass: Batch: 10.062237ms GPU, 4.29s total GPU, 4.29s total wall, 426x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.232841ms GPU, 4.247430ms CPU, 2.02s total GPU, 2.07s total wall, 478x 
Pass: Batch: 4.290999ms GPU, 2.05s total GPU, 2.05s total wall, 478x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.451394ms GPU, 4.466066ms CPU, 1.51s total GPU, 1.55s total wall, 340x 
Pass: Batch: 4.448359ms GPU, 1.51s total GPU, 1.51s total wall, 340x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.719319ms GPU, 4.733984ms CPU, 1.60s total GPU, 1.63s total wall, 338x 
Pass: Batch: 4.716023ms GPU, 1.59s total GPU, 1.59s total wall, 338x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.446603ms GPU, 8.460930ms CPU, 2.92s total GPU, 2.95s total wall, 346x 
Pass: Batch: 8.439926ms GPU, 2.92s total GPU, 2.92s total wall, 346x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.739068ms GPU, 1.754062ms CPU, 0.75s total GPU, 0.80s total wall, 434x 
Pass: Batch: 1.751354ms GPU, 0.76s total GPU, 0.76s total wall, 434x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.719272ms GPU, 2.733718ms CPU, 1.41s total GPU, 1.46s total wall, 518x 
Pass: Batch: 2.711113ms GPU, 1.40s total GPU, 1.40s total wall, 518x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.286255ms GPU, 7.300799ms CPU, 2.67s total GPU, 2.70s total wall, 366x 
Pass: Batch: 7.275523ms GPU, 2.66s total GPU, 2.66s total wall, 366x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.132360ms GPU, 7.145629ms CPU, 3.05s total GPU, 3.09s total wall, 428x 
Pass: Batch: 7.133894ms GPU, 3.05s total GPU, 3.05s total wall, 428x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.081518ms GPU, 7.094905ms CPU, 3.33s total GPU, 3.37s total wall, 470x 
Pass: Batch: 7.076457ms GPU, 3.33s total GPU, 3.33s total wall, 470x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.033654ms GPU, 14.048119ms CPU, 9.85s total GPU, 9.92s total wall, 702x 
Pass: Batch: 14.047604ms GPU, 9.86s total GPU, 9.86s total wall, 702x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.261531ms GPU, 8.275978ms CPU, 4.02s total GPU, 4.06s total wall, 486x 
Pass: Batch: 8.263242ms GPU, 4.02s total GPU, 4.02s total wall, 486x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 15.095181ms GPU, 15.109677ms CPU, 9.33s total GPU, 9.39s total wall, 618x 
Pass: Batch: 15.060915ms GPU, 9.31s total GPU, 9.31s total wall, 618x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.999870ms GPU, 12.014525ms CPU, 6.05s total GPU, 6.09s total wall, 504x 
Pass: Batch: 11.994837ms GPU, 6.05s total GPU, 6.05s total wall, 504x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.760560ms GPU, 2.775057ms CPU, 1.10s total GPU, 1.14s total wall, 398x 
Pass: Batch: 2.777281ms GPU, 1.11s total GPU, 1.11s total wall, 398x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.102165ms GPU, 3.116643ms CPU, 1.11s total GPU, 1.15s total wall, 358x 
Pass: Batch: 3.106970ms GPU, 1.11s total GPU, 1.11s total wall, 358x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.641062ms GPU, 10.655493ms CPU, 4.19s total GPU, 4.23s total wall, 394x 
Pass: Batch: 10.631033ms GPU, 4.19s total GPU, 4.19s total wall, 394x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.457716ms GPU, 8.472330ms CPU, 3.32s total GPU, 3.35s total wall, 392x 
Pass: Batch: 8.451529ms GPU, 3.31s total GPU, 3.31s total wall, 392x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.903178ms GPU, 9.917534ms CPU, 3.82s total GPU, 3.86s total wall, 386x 
Pass: Batch: 9.897287ms GPU, 3.82s total GPU, 3.82s total wall, 386x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 37.454932ms GPU, 37.469711ms CPU, 14.98s total GPU, 15.02s total wall, 400x 
Pass: Batch: 37.422383ms GPU, 14.97s total GPU, 14.97s total wall, 400x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.446102ms GPU, 3.460638ms CPU, 1.25s total GPU, 1.29s total wall, 364x 
Pass: Batch: 3.450512ms GPU, 1.26s total GPU, 1.26s total wall, 364x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.525209ms GPU, 3.539927ms CPU, 1.18s total GPU, 1.21s total wall, 334x 
Pass: Batch: 3.524025ms GPU, 1.18s total GPU, 1.18s total wall, 334x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.765619ms GPU, 3.780137ms CPU, 1.39s total GPU, 1.42s total wall, 368x 
Pass: Batch: 3.765206ms GPU, 1.39s total GPU, 1.39s total wall, 368x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.780249ms GPU, 5.794770ms CPU, 2.46s total GPU, 2.50s total wall, 426x 
Pass: Batch: 5.775901ms GPU, 2.46s total GPU, 2.46s total wall, 426x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.673801ms GPU, 1.688187ms CPU, 0.60s total GPU, 0.63s total wall, 358x 
Pass: Batch: 1.687961ms GPU, 0.60s total GPU, 0.60s total wall, 358x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.842170ms GPU, 1.856611ms CPU, 0.75s total GPU, 0.79s total wall, 406x 
Pass: Batch: 1.845538ms GPU, 0.75s total GPU, 0.75s total wall, 406x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.407216ms GPU, 3.421961ms CPU, 1.42s total GPU, 1.45s total wall, 416x 
Pass: Batch: 3.404519ms GPU, 1.42s total GPU, 1.42s total wall, 416x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.442721ms GPU, 4.457187ms CPU, 1.87s total GPU, 1.92s total wall, 422x 
Pass: Batch: 4.435243ms GPU, 1.87s total GPU, 1.87s total wall, 422x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.052373ms GPU, 4.066982ms CPU, 1.94s total GPU, 1.98s total wall, 478x 
Pass: Batch: 4.044907ms GPU, 1.93s total GPU, 1.93s total wall, 478x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.796962ms GPU, 9.811759ms CPU, 5.92s total GPU, 5.97s total wall, 604x 
Pass: Batch: 9.808461ms GPU, 5.92s total GPU, 5.92s total wall, 604x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.969092ms GPU, 6.983702ms CPU, 3.15s total GPU, 3.19s total wall, 452x 
Pass: Batch: 6.963390ms GPU, 3.15s total GPU, 3.15s total wall, 452x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.487915ms GPU, 8.502674ms CPU, 4.60s total GPU, 4.65s total wall, 542x 
Pass: Batch: 8.487583ms GPU, 4.60s total GPU, 4.60s total wall, 542x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.031968ms GPU, 10.046491ms CPU, 4.19s total GPU, 4.23s total wall, 418x 
Pass: Batch: 10.021173ms GPU, 4.19s total GPU, 4.19s total wall, 418x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.703471ms GPU, 2.718057ms CPU, 1.04s total GPU, 1.08s total wall, 384x 
Pass: Batch: 2.718757ms GPU, 1.04s total GPU, 1.04s total wall, 384x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.146225ms GPU, 3.160744ms CPU, 1.09s total GPU, 1.12s total wall, 346x 
Pass: Batch: 3.150348ms GPU, 1.09s total GPU, 1.09s total wall, 346x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.348807ms GPU, 10.363362ms CPU, 3.79s total GPU, 3.82s total wall, 366x 
Pass: Batch: 10.338595ms GPU, 3.78s total GPU, 3.78s total wall, 366x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.402239ms GPU, 4.416624ms CPU, 1.64s total GPU, 1.67s total wall, 372x 
Pass: Batch: 4.416182ms GPU, 1.64s total GPU, 1.64s total wall, 372x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.450716ms GPU, 6.465147ms CPU, 3.34s total GPU, 3.38s total wall, 518x 
Pass: Batch: 6.457613ms GPU, 3.35s total GPU, 3.35s total wall, 518x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.130784ms GPU, 10.145317ms CPU, 4.21s total GPU, 4.25s total wall, 416x 
Pass: Batch: 10.125467ms GPU, 4.21s total GPU, 4.21s total wall, 416x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.277885ms GPU, 4.291141ms CPU, 1.51s total GPU, 1.55s total wall, 354x 
Pass: Batch: 4.281353ms GPU, 1.52s total GPU, 1.52s total wall, 354x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.440169ms GPU, 4.453445ms CPU, 1.48s total GPU, 1.51s total wall, 334x 
Pass: Batch: 4.438041ms GPU, 1.48s total GPU, 1.48s total wall, 334x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.711454ms GPU, 4.724830ms CPU, 1.64s total GPU, 1.67s total wall, 348x 
Pass: Batch: 4.707511ms GPU, 1.64s total GPU, 1.64s total wall, 348x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.492494ms GPU, 8.506907ms CPU, 3.13s total GPU, 3.16s total wall, 368x 
Pass: Batch: 8.485126ms GPU, 3.12s total GPU, 3.12s total wall, 368x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.740223ms GPU, 1.754798ms CPU, 0.77s total GPU, 0.81s total wall, 440x 
Pass: Batch: 1.752637ms GPU, 0.77s total GPU, 0.77s total wall, 440x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.714200ms GPU, 2.728742ms CPU, 1.18s total GPU, 1.23s total wall, 436x 
Pass: Batch: 2.709163ms GPU, 1.18s total GPU, 1.18s total wall, 436x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.272734ms GPU, 7.287415ms CPU, 2.47s total GPU, 2.50s total wall, 340x 
Pass: Batch: 7.259826ms GPU, 2.47s total GPU, 2.47s total wall, 340x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.058353ms GPU, 7.072902ms CPU, 3.11s total GPU, 3.15s total wall, 440x 
Pass: Batch: 7.056917ms GPU, 3.11s total GPU, 3.11s total wall, 440x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.009819ms GPU, 7.024383ms CPU, 3.65s total GPU, 3.70s total wall, 520x 
Pass: Batch: 7.002622ms GPU, 3.64s total GPU, 3.64s total wall, 520x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.048678ms GPU, 14.063264ms CPU, 8.15s total GPU, 8.20s total wall, 580x 
Pass: Batch: 14.056801ms GPU, 8.15s total GPU, 8.15s total wall, 580x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.259857ms GPU, 8.274690ms CPU, 4.58s total GPU, 4.62s total wall, 554x 
Pass: Batch: 8.261229ms GPU, 4.58s total GPU, 4.58s total wall, 554x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 15.064762ms GPU, 15.079423ms CPU, 12.50s total GPU, 12.58s total wall, 830x 
Pass: Batch: 15.020107ms GPU, 12.47s total GPU, 12.47s total wall, 830x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.052948ms GPU, 12.067610ms CPU, 4.48s total GPU, 4.52s total wall, 372x 
Pass: Batch: 12.046366ms GPU, 4.48s total GPU, 4.48s total wall, 372x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.755794ms GPU, 2.770291ms CPU, 1.20s total GPU, 1.24s total wall, 434x 
Pass: Batch: 2.771281ms GPU, 1.20s total GPU, 1.20s total wall, 434x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.097411ms GPU, 3.111925ms CPU, 1.06s total GPU, 1.09s total wall, 342x 
Pass: Batch: 3.101118ms GPU, 1.06s total GPU, 1.06s total wall, 342x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.631850ms GPU, 10.646507ms CPU, 3.76s total GPU, 3.80s total wall, 354x 
Pass: Batch: 10.620127ms GPU, 3.76s total GPU, 3.76s total wall, 354x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.459639ms GPU, 8.474107ms CPU, 3.87s total GPU, 3.92s total wall, 458x 
Pass: Batch: 8.452948ms GPU, 3.87s total GPU, 3.87s total wall, 458x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.917667ms GPU, 9.932154ms CPU, 3.93s total GPU, 3.96s total wall, 396x 
Pass: Batch: 9.908635ms GPU, 3.92s total GPU, 3.92s total wall, 396x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 37.770751ms GPU, 37.785545ms CPU, 14.99s total GPU, 15.03s total wall, 397x 
Pass: Batch: 37.758513ms GPU, 14.99s total GPU, 14.99s total wall, 397x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.240089ms GPU, 1.254599ms CPU, 0.61s total GPU, 0.64s total wall, 488x 
Pass: Batch: 1.265970ms GPU, 0.62s total GPU, 0.62s total wall, 488x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.245923ms GPU, 1.259908ms CPU, 0.56s total GPU, 0.60s total wall, 452x 
Pass: Batch: 1.250535ms GPU, 0.57s total GPU, 0.57s total wall, 452x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.290100ms GPU, 1.304474ms CPU, 0.46s total GPU, 0.48s total wall, 354x 
Pass: Batch: 1.294584ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.321745ms GPU, 1.335756ms CPU, 0.47s total GPU, 0.50s total wall, 354x 
Pass: Batch: 1.326431ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.241661ms GPU, 1.256059ms CPU, 0.42s total GPU, 0.44s total wall, 336x 
Pass: Batch: 1.245118ms GPU, 0.52s total GPU, 0.52s total wall, 417x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.242358ms GPU, 1.256167ms CPU, 0.39s total GPU, 0.42s total wall, 316x 
Pass: Batch: 1.244760ms GPU, 0.52s total GPU, 0.52s total wall, 418x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.265190ms GPU, 1.279676ms CPU, 0.43s total GPU, 0.46s total wall, 342x 
Pass: Batch: 1.269670ms GPU, 0.52s total GPU, 0.52s total wall, 411x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.970707ms GPU, 0.983584ms CPU, 0.35s total GPU, 0.38s total wall, 362x 
Pass: Batch: 0.975889ms GPU, 0.52s total GPU, 0.52s total wall, 533x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.964959ms GPU, 0.977986ms CPU, 0.36s total GPU, 0.39s total wall, 374x 
Pass: Batch: 0.970383ms GPU, 0.52s total GPU, 0.52s total wall, 536x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.594677ms GPU, 1.607614ms CPU, 0.54s total GPU, 0.56s total wall, 336x 
Pass: Batch: 1.599689ms GPU, 0.54s total GPU, 0.54s total wall, 336x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.488504ms GPU, 2.501509ms CPU, 0.78s total GPU, 0.80s total wall, 312x 
Pass: Batch: 2.489580ms GPU, 0.78s total GPU, 0.78s total wall, 312x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.985104ms GPU, 1.998032ms CPU, 0.73s total GPU, 0.76s total wall, 370x 
Pass: Batch: 1.992588ms GPU, 0.74s total GPU, 0.74s total wall, 370x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.767996ms GPU, 3.780985ms CPU, 1.21s total GPU, 1.24s total wall, 322x 
Pass: Batch: 3.772378ms GPU, 1.21s total GPU, 1.21s total wall, 322x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.820781ms GPU, 0.833675ms CPU, 0.34s total GPU, 0.38s total wall, 420x 
Pass: Batch: 0.826448ms GPU, 0.52s total GPU, 0.52s total wall, 630x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.806333ms GPU, 0.819511ms CPU, 0.30s total GPU, 0.32s total wall, 368x 
Pass: Batch: 0.808193ms GPU, 0.52s total GPU, 0.52s total wall, 642x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.736064ms GPU, 0.749055ms CPU, 0.22s total GPU, 0.24s total wall, 300x 
Pass: Batch: 0.741991ms GPU, 0.52s total GPU, 0.52s total wall, 704x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.745903ms GPU, 0.758919ms CPU, 0.26s total GPU, 0.29s total wall, 352x 
Pass: Batch: 0.751937ms GPU, 0.52s total GPU, 0.52s total wall, 693x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.310720ms GPU, 1.324196ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.312135ms GPU, 0.52s total GPU, 0.52s total wall, 398x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.496570ms GPU, 1.509826ms CPU, 0.49s total GPU, 0.52s total wall, 328x 
Pass: Batch: 1.502364ms GPU, 0.52s total GPU, 0.52s total wall, 347x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.375750ms GPU, 1.388838ms CPU, 0.50s total GPU, 0.52s total wall, 360x 
Pass: Batch: 1.374606ms GPU, 0.52s total GPU, 0.52s total wall, 378x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.363876ms GPU, 1.377017ms CPU, 0.58s total GPU, 0.61s total wall, 424x 
Pass: Batch: 1.365161ms GPU, 0.58s total GPU, 0.58s total wall, 424x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.412292ms GPU, 1.425215ms CPU, 0.50s total GPU, 0.53s total wall, 356x 
Pass: Batch: 1.412110ms GPU, 0.51s total GPU, 0.51s total wall, 363x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.208214ms GPU, 2.221398ms CPU, 0.71s total GPU, 0.73s total wall, 320x 
Pass: Batch: 2.208797ms GPU, 0.71s total GPU, 0.71s total wall, 320x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.328438ms GPU, 1.341242ms CPU, 0.44s total GPU, 0.46s total wall, 330x 
Pass: Batch: 1.329854ms GPU, 0.52s total GPU, 0.52s total wall, 391x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.331913ms GPU, 1.344996ms CPU, 0.42s total GPU, 0.44s total wall, 316x 
Pass: Batch: 1.332577ms GPU, 0.52s total GPU, 0.52s total wall, 389x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.207155ms GPU, 2.220081ms CPU, 0.78s total GPU, 0.80s total wall, 352x 
Pass: Batch: 2.204748ms GPU, 0.78s total GPU, 0.78s total wall, 352x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.858221ms GPU, 2.871264ms CPU, 0.90s total GPU, 0.92s total wall, 316x 
Pass: Batch: 2.860272ms GPU, 0.90s total GPU, 0.90s total wall, 316x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.818356ms GPU, 2.831284ms CPU, 0.87s total GPU, 0.89s total wall, 310x 
Pass: Batch: 2.818250ms GPU, 0.87s total GPU, 0.87s total wall, 310x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.278562ms GPU, 3.291619ms CPU, 1.03s total GPU, 1.05s total wall, 314x 
Pass: Batch: 3.278789ms GPU, 1.03s total GPU, 1.03s total wall, 314x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.325399ms GPU, 2.338363ms CPU, 0.75s total GPU, 0.77s total wall, 322x 
Pass: Batch: 2.323892ms GPU, 0.75s total GPU, 0.75s total wall, 322x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.868510ms GPU, 2.881606ms CPU, 1.01s total GPU, 1.03s total wall, 352x 
Pass: Batch: 2.868308ms GPU, 1.01s total GPU, 1.01s total wall, 352x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.063668ms GPU, 4.076670ms CPU, 1.31s total GPU, 1.33s total wall, 322x 
Pass: Batch: 4.067945ms GPU, 1.31s total GPU, 1.31s total wall, 322x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.861819ms GPU, 0.874986ms CPU, 0.36s total GPU, 0.39s total wall, 416x 
Pass: Batch: 0.868717ms GPU, 0.52s total GPU, 0.52s total wall, 597x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.799195ms GPU, 0.812135ms CPU, 0.24s total GPU, 0.26s total wall, 302x 
Pass: Batch: 0.800394ms GPU, 0.51s total GPU, 0.51s total wall, 643x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.053092ms GPU, 2.066157ms CPU, 0.81s total GPU, 0.84s total wall, 394x 
Pass: Batch: 2.047150ms GPU, 0.81s total GPU, 0.81s total wall, 394x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.978858ms GPU, 1.991678ms CPU, 0.62s total GPU, 0.64s total wall, 314x 
Pass: Batch: 1.984430ms GPU, 0.62s total GPU, 0.62s total wall, 314x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.412548ms GPU, 1.425574ms CPU, 0.54s total GPU, 0.56s total wall, 380x 
Pass: Batch: 1.421016ms GPU, 0.54s total GPU, 0.54s total wall, 380x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.223958ms GPU, 7.236939ms CPU, 3.12s total GPU, 3.15s total wall, 432x 
Pass: Batch: 7.224149ms GPU, 3.12s total GPU, 3.12s total wall, 432x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 1069547520 |    584x |   1.315 ms | 0.09% |   1.302 ms | 0.07% | 821.566G |    584x |   1.299 ms |        0 ULP |
|              DF64_48b | 1069547520 |    450x | 426.896 us | 0.63% | 413.518 us | 0.62% |   2.586T |   1250x | 427.361 us | rel 2.57e-14 |
|      CCCL_fp32mp2_mid | 1069547520 |    452x | 250.838 us | 2.08% | 237.586 us | 2.12% |   4.502T |   2204x | 234.432 us | rel 8.22e-15 |
|              TF72_72b | 1069547520 |    414x | 967.006 us | 0.79% | 953.512 us | 0.79% |   1.122T |    546x | 960.268 us | rel 4.54e-15 |
|             uFP64_61b | 1069547520 |    554x | 489.617 us | 1.24% | 476.467 us | 1.26% |   2.245T |   1080x | 486.038 us | rel 4.54e-15 |
|        uFP64_DualPipe | 1069547520 |    300x | 390.680 us | 0.30% | 377.088 us | 0.18% |   2.836T |   1376x | 382.604 us |       finite |
|           uFP64_Exact | 1069547520 |    396x | 880.374 us | 0.14% | 867.487 us | 0.14% |   1.233T |    597x | 872.311 us |        0 ULP |
|    uFP64_Exact_Native | 1069547520 |    364x | 878.457 us | 0.20% | 864.791 us | 0.16% |   1.237T |    599x | 869.976 us |        0 ULP |
|             SoftFloat | 1069547520 |    336x |   2.121 ms | 0.24% |   2.108 ms | 0.24% | 507.402G |    336x |   2.108 ms |        0 ULP |
|          Mesa_float64 | 1069547520 |    360x |   2.194 ms | 0.27% |   2.181 ms | 0.27% | 490.488G |    360x |   2.180 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  802160640 |     10x | 445.030 us | 0.10% | 432.128 us | 0.00% |   1.856T |   1202x | 445.331 us |       finite |
|             BFP64_58b | 1069547520 |     10x |  54.634 us | 1.90% |  40.960 us | 0.00% |  26.112T |  37407x |  39.305 us |       finite |
|      CCCL_fp64emu_mid | 1069547520 |    334x |   1.133 ms | 0.13% |   1.120 ms | 0.11% | 954.636G |    464x |   1.123 ms | rel 4.11e-15 |
|     CCCL_fp64emu_high | 1069547520 |    328x |   1.986 ms | 0.08% |   1.973 ms | 0.07% | 542.113G |    328x |   1.978 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 1069547520 |    382x | 920.830 us | 0.23% | 907.620 us | 0.20% |   1.178T |    569x | 914.258 us | rel 4.54e-15 |
| CCCL_fp64emu_unp_high | 1069547520 |    386x |   1.298 ms | 0.13% |   1.284 ms | 0.10% | 832.954G |    404x |   1.287 ms | rel 4.54e-15 |

## bench_mul

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|           Native_FP64 | 1069547520 |    252x |   1.323 ms | 0.40% |   1.310 ms | 0.40% | 816.218G |    401x |   1.303 ms |        0 ULP |
|              DF64_48b | 1069547520 |    306x | 169.983 us | 0.66% | 156.913 us | 0.64% |   6.816T |   3286x | 158.571 us | rel 1.16e-13 |
|      CCCL_fp32mp2_mid | 1069547520 |    428x | 189.937 us | 0.73% | 176.923 us | 0.56% |   6.045T |   2933x | 176.801 us | rel 1.18e-13 |
|              TF72_72b | 1069547520 |    482x |   1.102 ms | 0.38% |   1.089 ms | 0.38% | 982.570G |    482x |   1.094 ms | rel 1.33e-15 |
|         TF64_Anchored | 1069547520 |    562x | 538.175 us | 1.03% | 525.179 us | 1.02% |   2.037T |    981x | 535.096 us | rel 1.33e-15 |
|         TF64_DualPipe |  701890560 |    522x | 291.021 us | 1.19% | 277.765 us | 1.21% |   2.527T |   1874x | 282.865 us |       finite |
|             uFP64_61b | 1069547520 |     22x | 385.718 us | 0.19% | 372.643 us | 0.12% |   2.870T |   4152x | 360.387 us | rel 2.22e-15 |
|        uFP64_DualPipe | 1069547520 |     88x | 363.598 us | 0.32% | 350.557 us | 0.22% |   3.051T |   1475x | 346.383 us |       finite |
|           uFP64_Exact | 1069547520 |    354x | 793.590 us | 0.21% | 780.653 us | 0.18% |   1.370T |    664x | 785.994 us |        0 ULP |
|    uFP64_Exact_Native | 1069547520 |    392x | 791.508 us | 0.19% | 778.461 us | 0.17% |   1.374T |    666x | 783.829 us |        0 ULP |
|             SoftFloat | 1069547520 |    320x |   1.937 ms | 0.21% |   1.923 ms | 0.20% | 556.044G |    320x |   1.929 ms |        0 ULP |
|          Mesa_float64 | 1069547520 |    332x |   2.018 ms | 0.24% |   2.005 ms | 0.24% | 533.447G |    332x |   2.006 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  802160640 |    344x | 404.235 us | 0.22% | 391.054 us | 0.13% |   2.051T |   1326x | 397.166 us |       finite |
|             BFP64_58b | 1069547520 |     88x | 328.966 us | 0.30% | 315.671 us | 0.22% |   3.388T |   1639x | 316.175 us |       finite |
|        BFP64_DualPipe | 1604321280 |     22x | 396.245 us | 0.29% | 383.069 us | 0.11% |   4.188T |   1354x | 375.835 us |       finite |
|      CCCL_fp64emu_mid | 1069547520 |    392x | 779.842 us | 0.16% | 766.731 us | 0.13% |   1.395T |    677x | 769.268 us | rel 3.09e-14 |
|     CCCL_fp64emu_high | 1069547520 |    318x |   1.888 ms | 0.12% |   1.875 ms | 0.11% | 570.360G |    318x |   1.881 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid | 1069547520 |    516x | 468.486 us | 0.38% | 455.190 us | 0.35% |   2.350T |   1140x | 455.317 us | rel 1.78e-15 |
| CCCL_fp64emu_unp_high | 1069547520 |    340x | 894.316 us | 0.16% | 881.442 us | 0.15% |   1.213T |    586x | 884.495 us | rel 1.33e-15 |

## bench_fma

### [0] NVIDIA GeForce RTX 5090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|               Native_FP64 | 1069547520 |    240x |   1.323 ms | 0.41% |   1.310 ms | 0.40% | 816.143G |    401x |   1.306 ms |        0 ULP |
|          DF64_Kouya26_48b | 1069547520 |    480x | 374.228 us | 0.67% | 361.063 us | 0.67% |   2.962T |   1423x | 374.295 us | rel 6.59e-14 |
|              DF64_Opt_48b | 1069547520 |    548x | 356.586 us | 1.95% | 343.589 us | 2.00% |   3.113T |   1514x | 347.797 us | rel 8.89e-14 |
|             DF64_Lazy_48b | 1069547520 |    460x | 226.265 us | 1.66% | 213.157 us | 1.71% |   5.018T |   2429x | 215.916 us | rel 1.15e-04 |
|          CCCL_fp32mp2_mid | 1069547520 |    438x | 339.782 us | 2.52% | 326.826 us | 2.61% |   3.273T |   1588x | 327.784 us | rel 6.01e-14 |
|          CCCL_fp32mp2_low | 1069547520 |    398x | 304.315 us | 0.47% | 291.108 us | 0.39% |   3.674T |   1779x | 296.284 us | rel 4.06e-13 |
|          TF72_Kouya26_72b | 1069547520 |    418x |   1.609 ms | 0.29% |   1.596 ms | 0.28% | 670.042G |    418x |   1.619 ms | rel 8.68e-16 |
|                 uFP64_61b | 1069547520 |    476x | 857.671 us | 1.68% | 844.624 us | 1.69% |   1.266T |    608x | 861.767 us | rel 1.08e-15 |
|            uFP64_DualPipe | 1336934400 |    302x | 744.049 us | 0.10% | 731.137 us | 0.07% |   1.829T |    710x | 737.424 us |       finite |
|               uFP64_Exact | 1069547520 |    338x |   1.259 ms | 0.11% |   1.246 ms | 0.08% | 858.546G |    417x |   1.252 ms |        0 ULP |
|        uFP64_Exact_Native | 1069547520 |    304x |   1.275 ms | 0.50% |   1.261 ms | 0.09% | 847.965G |    413x |   1.267 ms |        0 ULP |
|                 SoftFloat | 1069547520 |    318x |   3.494 ms | 0.16% |   3.481 ms | 0.16% | 307.283G |    318x |   3.482 ms |        0 ULP |
|      uFP64_Exact_DualPipe | 1069547520 |    502x | 737.319 us | 0.31% | 724.311 us | 0.30% |   1.477T |    712x | 732.804 us |       finite |
|        BFP64_SplitAcc_58b | 1069547520 |     22x | 255.210 us | 0.29% | 241.663 us | 0.00% |   4.426T |   2149x | 236.074 us |       finite |
|            BFP64_DualPipe | 2406481920 |     10x | 500.606 us | 0.21% | 487.424 us | 0.00% |   4.937T |   1067x | 485.576 us |       finite |
|            TC_FP64_MMA_S8 | 1069547520 |    438x | 157.032 us | 0.74% | 143.930 us | 0.68% |   7.431T |   3671x | 139.909 us |       finite |
|             Ozaki2_CRT_S8 | 4278190080 |     10x | 156.646 us | 0.59% | 143.360 us | 0.00% |  29.842T |   3637x | 141.991 us |       finite |
|           Ozaki2_DualPipe | 2197585920 |     10x |  89.050 us | 0.78% |  75.776 us | 0.00% |  29.001T |  20550x |  72.686 us |       finite |
|     TriPipe_TC_BFP_Native | 2673868800 |    304x | 424.028 us | 0.27% | 411.103 us | 0.22% |   6.504T |   1274x | 406.830 us |       finite |
|      CCCL_fp64emu_mid_mad | 1069547520 |    398x |   2.413 ms | 1.24% |   2.400 ms | 1.25% | 445.686G |    398x |   2.419 ms | rel 6.51e-16 |
|     CCCL_fp64emu_high_fma | 1069547520 |    448x |   4.222 ms | 0.07% |   4.209 ms | 0.07% | 254.110G |    448x |   4.217 ms |        0 ULP |
|  CCCL_fp64emu_unp_mid_mad | 1069547520 |    342x |   1.354 ms | 0.11% |   1.340 ms | 0.09% | 798.021G |    388x |   1.346 ms | rel 8.68e-16 |
|  CCCL_fp64emu_unp_mid_fma | 1069547520 |    314x |   3.187 ms | 0.10% |   3.174 ms | 0.10% | 336.970G |    314x |   3.179 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma | 1069547520 |    312x |   3.187 ms | 0.09% |   3.173 ms | 0.08% | 337.045G |    312x |   3.178 ms | rel 8.68e-16 |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 5090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |          Native_FP64 | 267386880 |    278x |   2.458 ms | 0.36% |   2.445 ms | 0.36% | 109.352G |    278x |   2.440 ms |        0 ULP |
|  sqrt |          Native_FP64 | 267386880 |    302x |   2.465 ms | 0.04% |   2.452 ms | 0.03% | 109.051G |    302x |   2.450 ms |        0 ULP |
| rsqrt |          Native_FP64 | 267386880 |    332x |   1.595 ms | 0.07% |   1.582 ms | 0.06% | 169.012G |    332x |   1.580 ms |        0 ULP |
|   div |         DF64_Opt_48b | 267386880 |     10x | 103.480 us | 1.02% |  90.112 us | 0.00% |   2.967T |   5630x |  94.754 us | rel 1.19e-13 |
|   div |     CCCL_fp32mp2_mid | 267386880 |     22x | 113.480 us | 1.16% |  98.397 us | 0.44% |   2.717T |  15369x |  96.435 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 267386880 |    346x | 219.107 us | 3.34% | 206.159 us | 3.52% |   1.297T |   2601x | 200.289 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 267386880 |     22x | 209.711 us | 0.34% | 196.701 us | 0.22% |   1.359T |   2609x | 197.667 us | rel 3.70e-15 |
|   div |      uFP64_Cubic_60b | 267386880 |    348x | 384.405 us | 0.31% | 371.393 us | 0.29% | 719.958G |   1398x | 376.961 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 267386880 |    526x | 284.458 us | 0.48% | 271.229 us | 0.40% | 985.835G |   1906x | 275.024 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 267386880 |    328x | 267.406 us | 0.43% | 254.498 us | 0.40% |   1.051T |   2023x | 257.961 us |        0 ULP |
|   div |       uFP64_DualPipe | 150405120 |    312x | 209.577 us | 0.58% | 196.363 us | 0.36% | 765.953G |   2627x | 201.284 us |       finite |
|   div |          uFP64_Exact | 267386880 |    416x | 513.309 us | 0.28% | 500.265 us | 0.20% | 534.490G |   1036x | 506.035 us |        0 ULP |
|  sqrt |          uFP64_Exact | 267386880 |    384x | 379.684 us | 0.37% | 366.569 us | 0.32% | 729.432G |   1416x | 372.220 us |        0 ULP |
| rsqrt |          uFP64_Exact | 267386880 |    108x | 279.938 us | 1.00% | 266.602 us | 0.31% |   1.003T |   1935x | 268.664 us |        0 ULP |
|   div |   uFP64_Exact_Native | 267386880 |    376x | 511.472 us | 0.25% | 498.200 us | 0.19% | 536.706G |   1042x | 504.002 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 267386880 |    280x | 379.815 us | 0.31% | 366.953 us | 0.25% | 728.667G |   1412x | 372.506 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 267386880 |    112x | 279.649 us | 0.48% | 266.588 us | 0.31% |   1.003T |   1937x | 268.855 us |        0 ULP |
|   div |            SoftFloat | 267386880 |    380x |   1.094 ms | 0.31% |   1.081 ms | 0.31% | 247.269G |    483x |   1.081 ms |        0 ULP |
|  sqrt |            SoftFloat | 267386880 |    312x | 795.600 us | 0.27% | 782.408 us | 0.26% | 341.749G |    662x | 784.064 us |        0 ULP |
|  sqrt |         Mesa_float64 | 267386880 |    442x |   1.426 ms | 1.04% |   1.413 ms | 1.05% | 189.181G |    442x |   1.429 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 158760960 |    480x | 287.059 us | 0.37% | 274.062 us | 0.30% | 579.289G |   1895x | 279.860 us |       finite |
|   div |    CCCL_fp64emu_high | 267386880 |    324x |   1.179 ms | 0.27% |   1.166 ms | 0.26% | 229.369G |    445x |   1.170 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 267386880 |    316x |   1.049 ms | 0.18% |   1.036 ms | 0.16% | 258.022G |    502x |   1.038 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 267386880 |    320x |   2.194 ms | 0.18% |   2.181 ms | 0.17% | 122.579G |    320x |   2.188 ms |        0 ULP |
|   div | CCCL_fp64emu_unp_mid | 267386880 |    342x |   1.045 ms | 0.18% |   1.032 ms | 0.17% | 259.153G |    502x |   1.034 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 267386880 |    386x | 953.019 us | 0.26% | 939.926 us | 0.24% | 284.477G |    555x | 939.761 us |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 267386880 |    312x |   1.867 ms | 0.12% |   1.854 ms | 0.11% | 144.243G |    312x |   1.855 ms | rel 1.76e-16 |

## bench_math

### [0] NVIDIA GeForce RTX 5090

|  Op   | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |     SlowPath     |
|-------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|------------------|
|   log | Narrow |        Native_FP64 | 133693440 |    300x |   4.774 ms | 0.20% |   4.761 ms | 0.20% |  28.079G |    300x |   4.757 ms |        0 ULP |                - |
|  log2 | Narrow |        Native_FP64 | 133693440 |    328x |   5.102 ms | 0.02% |   5.088 ms | 0.02% |  26.274G |    328x |   5.086 ms |        0 ULP |                - |
| log10 | Narrow |        Native_FP64 | 133693440 |    310x |   5.103 ms | 0.03% |   5.089 ms | 0.02% |  26.273G |    310x |   5.064 ms |        0 ULP |                - |
| log1p | Narrow |        Native_FP64 | 133693440 |    308x |   8.313 ms | 0.02% |   8.299 ms | 0.02% |  16.110G |    308x |   8.296 ms |        0 ULP |                - |
|   exp | Narrow |        Native_FP64 | 133693440 |    312x |   2.599 ms | 0.05% |   2.585 ms | 0.03% |  51.720G |    312x |   2.582 ms |        0 ULP |                - |
|  exp2 | Narrow |        Native_FP64 | 133693440 |    312x |   2.761 ms | 0.05% |   2.747 ms | 0.03% |  48.673G |    312x |   2.744 ms |        0 ULP |                - |
| expm1 | Narrow |        Native_FP64 | 133693440 |    496x |   3.206 ms | 0.04% |   3.191 ms | 0.02% |  41.896G |    496x |   3.188 ms |        0 ULP |                - |
|   sin | Narrow |        Native_FP64 | 133693440 |    326x |   3.161 ms | 0.14% |   3.146 ms | 0.03% |  42.494G |    326x |   3.143 ms |        0 ULP |                - |
|   cos | Narrow |        Native_FP64 | 133693440 |    312x |   3.161 ms | 0.05% |   3.146 ms | 0.03% |  42.493G |    312x |   3.144 ms |        0 ULP |                - |
|   tan | Narrow |        Native_FP64 | 133693440 |    306x |   4.339 ms | 0.03% |   4.325 ms | 0.02% |  30.913G |    306x |   4.322 ms |        0 ULP |                - |
|  atan | Narrow |        Native_FP64 | 133693440 |    386x |   4.036 ms | 0.09% |   4.021 ms | 0.02% |  33.246G |    386x |   4.018 ms |        0 ULP |                - |
| atan2 | Narrow |        Native_FP64 | 133693440 |    302x |   5.864 ms | 0.02% |   5.849 ms | 0.02% |  22.856G |    302x |   5.847 ms |        0 ULP |                - |
|   pow | Narrow |        Native_FP64 | 133693440 |    398x |  13.450 ms | 0.01% |  13.436 ms | 0.01% |   9.951G |    398x |  13.433 ms |        0 ULP |                - |
|  cbrt | Narrow |        Native_FP64 | 133693440 |    324x |   2.177 ms | 0.05% |   2.163 ms | 0.03% |  61.810G |    324x |   2.160 ms |        0 ULP |                - |
| hypot | Narrow |        Native_FP64 | 133693440 |    464x |   2.405 ms | 0.05% |   2.391 ms | 0.03% |  55.922G |    464x |   2.388 ms |        0 ULP |                - |
|  sinh | Narrow |        Native_FP64 | 133693440 |    438x |   1.613 ms | 0.09% |   1.598 ms | 0.06% |  83.647G |    438x |   1.596 ms |        0 ULP |                - |
|  cosh | Narrow |        Native_FP64 | 133693440 |    314x |   3.360 ms | 0.04% |   3.346 ms | 0.02% |  39.955G |    314x |   3.343 ms |        0 ULP |                - |
|  tanh | Narrow |        Native_FP64 | 133693440 |    312x |   6.038 ms | 0.02% |   6.024 ms | 0.02% |  22.194G |    312x |   6.021 ms |        0 ULP |                - |
|  erfc | Narrow |        Native_FP64 | 133693440 |    340x |   9.964 ms | 0.02% |   9.950 ms | 0.01% |  13.437G |    340x |   9.947 ms |        0 ULP |                - |
|   log |   Wide |        Native_FP64 | 133693440 |    344x |   4.931 ms | 0.03% |   4.917 ms | 0.02% |  27.190G |    344x |   4.914 ms |        0 ULP |                - |
|  log2 |   Wide |        Native_FP64 | 133693440 |    304x |   5.251 ms | 0.02% |   5.237 ms | 0.02% |  25.529G |    304x |   5.235 ms |        0 ULP |                - |
| log10 |   Wide |        Native_FP64 | 133693440 |    500x |   5.252 ms | 0.03% |   5.238 ms | 0.02% |  25.526G |    500x |   5.235 ms |        0 ULP |                - |
| log1p |   Wide |        Native_FP64 | 133693440 |    432x |   8.509 ms | 0.02% |   8.495 ms | 0.01% |  15.739G |    432x |   8.492 ms |        0 ULP |                - |
|   exp |   Wide |        Native_FP64 | 133693440 |    454x |   2.769 ms | 0.09% |   2.754 ms | 0.03% |  48.543G |    454x |   2.752 ms |        0 ULP |                - |
|  exp2 |   Wide |        Native_FP64 | 133693440 |    358x |   2.930 ms | 0.05% |   2.916 ms | 0.03% |  45.851G |    358x |   2.913 ms |        0 ULP |                - |
| expm1 |   Wide |        Native_FP64 | 133693440 |    458x |   3.702 ms | 0.04% |   3.688 ms | 0.02% |  36.249G |    458x |   3.686 ms |        0 ULP |                - |
|   sin |   Wide |        Native_FP64 | 133693440 |    370x |   3.367 ms | 0.04% |   3.353 ms | 0.03% |  39.874G |    370x |   3.350 ms |        0 ULP |                - |
|   cos |   Wide |        Native_FP64 | 133693440 |    580x |   3.366 ms | 0.04% |   3.352 ms | 0.03% |  39.886G |    580x |   3.349 ms |        0 ULP |                - |
|   tan |   Wide |        Native_FP64 | 133693440 |    392x |   5.642 ms | 0.07% |   5.628 ms | 0.06% |  23.757G |    392x |   5.625 ms |        0 ULP |                - |
|  atan |   Wide |        Native_FP64 | 133693440 |    312x |   4.808 ms | 0.03% |   4.793 ms | 0.02% |  27.891G |    312x |   4.791 ms |        0 ULP |                - |
| atan2 |   Wide |        Native_FP64 | 133693440 |    380x |   6.042 ms | 0.03% |   6.028 ms | 0.02% |  22.180G |    380x |   6.025 ms |        0 ULP |                - |
|   pow |   Wide |        Native_FP64 | 133693440 |    358x |  13.625 ms | 0.01% |  13.610 ms | 0.01% |   9.823G |    358x |  13.608 ms |        0 ULP |                - |
|  cbrt |   Wide |        Native_FP64 | 133693440 |    514x |   2.354 ms | 0.22% |   2.339 ms | 0.03% |  57.153G |    514x |   2.336 ms |        0 ULP |                - |
| hypot |   Wide |        Native_FP64 | 133693440 |    424x |   2.577 ms | 0.05% |   2.562 ms | 0.03% |  52.175G |    424x |   2.560 ms |        0 ULP |                - |
|  sinh |   Wide |        Native_FP64 | 133693440 |    404x |   6.474 ms | 0.02% |   6.459 ms | 0.01% |  20.698G |    404x |   6.456 ms |        0 ULP |                - |
|  cosh |   Wide |        Native_FP64 | 133693440 |    382x |   3.532 ms | 0.04% |   3.517 ms | 0.03% |  38.010G |    382x |   3.515 ms |        0 ULP |                - |
|  tanh |   Wide |        Native_FP64 | 133693440 |    388x |   6.222 ms | 0.02% |   6.208 ms | 0.02% |  21.535G |    388x |   6.205 ms |        0 ULP |                - |
|  erfc |   Wide |        Native_FP64 | 133693440 |    372x |  10.138 ms | 0.01% |  10.124 ms | 0.01% |  13.206G |    372x |  10.120 ms |        0 ULP |                - |
|   log | Narrow |        uFP64_Exact | 133693440 |    402x |   3.480 ms | 0.53% |   3.465 ms | 0.53% |  38.582G |    402x |   3.474 ms | rel 1.54e-16 |   0.0008% (1075) |
|  log2 | Narrow |        uFP64_Exact | 133693440 |    312x |   3.569 ms | 0.31% |   3.555 ms | 0.31% |  37.608G |    312x |   3.556 ms | rel 4.11e-16 |   0.0008% (1016) |
| log10 | Narrow |        uFP64_Exact | 133693440 |    410x |   3.780 ms | 0.09% |   3.766 ms | 0.09% |  35.503G |    410x |   3.766 ms | rel 3.50e-16 |    0.0007% (955) |
| log1p | Narrow |        uFP64_Exact | 133693440 |    374x |   5.768 ms | 0.19% |   5.753 ms | 0.19% |  23.239G |    374x |   5.748 ms | rel 2.87e-16 |  0.0121% (16155) |
|   exp | Narrow |        uFP64_Exact | 133693440 |    486x |   1.681 ms | 0.57% |   1.667 ms | 0.58% |  80.224G |    486x |   1.678 ms | rel 2.70e-16 |   0.0008% (1029) |
|  exp2 | Narrow |        uFP64_Exact | 133693440 |    374x |   1.850 ms | 0.46% |   1.836 ms | 0.45% |  72.825G |    374x |   1.840 ms | rel 3.17e-16 |   0.0008% (1042) |
| expm1 | Narrow |        uFP64_Exact | 133693440 |    474x |   3.428 ms | 0.44% |   3.413 ms | 0.35% |  39.172G |    474x |   3.412 ms | rel 3.48e-16 |  0.0122% (16273) |
|   sin | Narrow |        uFP64_Exact | 133693440 |    446x |   4.448 ms | 0.37% |   4.434 ms | 0.37% |  30.154G |    446x |   4.428 ms | rel 2.38e-16 |  0.0486% (65003) |
|   cos | Narrow |        uFP64_Exact | 133693440 |    518x |   4.064 ms | 0.44% |   4.049 ms | 0.44% |  33.015G |    518x |   4.016 ms | rel 2.58e-16 |  0.0491% (65640) |
|   tan | Narrow |        uFP64_Exact | 133693440 |    510x |   9.888 ms | 0.49% |   9.874 ms | 0.49% |  13.540G |    510x |   9.893 ms | rel 2.04e-16 | 0.0977% (130561) |
|  atan | Narrow |        uFP64_Exact | 133693440 |    472x |   6.992 ms | 0.26% |   6.978 ms | 0.27% |  19.161G |    472x |   6.974 ms | rel 2.47e-16 |  0.0122% (16298) |
| atan2 | Narrow |        uFP64_Exact | 133693440 |    530x |   8.482 ms | 0.35% |   8.467 ms | 0.34% |  15.790G |    530x |   8.474 ms | rel 3.14e-16 |  0.0122% (16304) |
|   pow | Narrow |        uFP64_Exact | 133693440 |    382x |   9.966 ms | 0.24% |   9.951 ms | 0.23% |  13.435G |    382x |   9.945 ms | rel 2.99e-16 |   0.0062% (8241) |
|  cbrt | Narrow |        uFP64_Exact | 133693440 |    442x |   2.707 ms | 0.64% |   2.692 ms | 0.65% |  49.659G |    442x |   2.707 ms |        0 ULP |   0.0008% (1025) |
| hypot | Narrow |        uFP64_Exact | 133693440 |    354x |   3.156 ms | 0.19% |   3.141 ms | 0.19% |  42.561G |    354x |   3.145 ms | rel 2.59e-16 |   0.0008% (1094) |
|  sinh | Narrow |        uFP64_Exact | 133693440 |    422x |  10.328 ms | 0.22% |  10.313 ms | 0.22% |  12.963G |    422x |  10.302 ms | rel 4.19e-16 |  0.0487% (65152) |
|  cosh | Narrow |        uFP64_Exact | 133693440 |    406x |   4.411 ms | 0.66% |   4.397 ms | 0.66% |  30.408G |    406x |   4.414 ms | rel 3.91e-16 |   0.0015% (1999) |
|  tanh | Narrow |        uFP64_Exact | 133693440 |    482x |   6.424 ms | 0.32% |   6.409 ms | 0.32% |  20.860G |    482x |   6.418 ms | rel 2.49e-16 |  0.0244% (32557) |
|  erfc | Narrow |        uFP64_Exact | 133693440 |    426x |  10.088 ms | 0.24% |  10.074 ms | 0.24% |  13.271G |    426x |  10.062 ms | rel 2.34e-16 |   0.0030% (4041) |
|   log |   Wide |        uFP64_Exact | 133693440 |    478x |   4.247 ms | 0.09% |   4.233 ms | 0.09% |  31.585G |    478x |   4.291 ms |        0 ULP |   0.0008% (1065) |
|  log2 |   Wide |        uFP64_Exact | 133693440 |    340x |   4.466 ms | 0.11% |   4.451 ms | 0.08% |  30.034G |    340x |   4.448 ms | rel 2.50e-14 |    0.0006% (860) |
| log10 |   Wide |        uFP64_Exact | 133693440 |    338x |   4.734 ms | 0.11% |   4.719 ms | 0.09% |  28.329G |    338x |   4.716 ms | rel 2.68e-14 |   0.0010% (1354) |
| log1p |   Wide |        uFP64_Exact | 133693440 |    346x |   8.461 ms | 0.19% |   8.447 ms | 0.19% |  15.828G |    346x |   8.440 ms |        0 ULP |  0.0119% (15936) |
|   exp |   Wide |        uFP64_Exact | 133693440 |    434x |   1.754 ms | 0.95% |   1.739 ms | 0.67% |  76.876G |    434x |   1.751 ms | rel 1.98e-16 |    0.0007% (957) |
|  exp2 |   Wide |        uFP64_Exact | 133693440 |    518x |   2.734 ms | 0.24% |   2.719 ms | 0.23% |  49.165G |    518x |   2.711 ms | rel 2.03e-16 |    0.0007% (959) |
| expm1 |   Wide |        uFP64_Exact | 133693440 |    366x |   7.301 ms | 0.13% |   7.286 ms | 0.13% |  18.349G |    366x |   7.276 ms | rel 1.98e-16 |   0.0060% (8076) |
|   sin |   Wide |        uFP64_Exact | 133693440 |    428x |   7.146 ms | 0.39% |   7.132 ms | 0.39% |  18.745G |    428x |   7.134 ms | rel 1.32e-15 |  0.0484% (64666) |
|   cos |   Wide |        uFP64_Exact | 133693440 |    470x |   7.095 ms | 0.31% |   7.082 ms | 0.32% |  18.879G |    470x |   7.076 ms | rel 2.84e-16 |  0.0498% (66536) |
|   tan |   Wide |        uFP64_Exact | 133693440 |    702x |  14.048 ms | 0.29% |  14.034 ms | 0.29% |   9.527G |    702x |  14.048 ms | rel 2.93e-16 | 0.0985% (131647) |
|  atan |   Wide |        uFP64_Exact | 133693440 |    486x |   8.276 ms | 0.29% |   8.262 ms | 0.30% |  16.183G |    486x |   8.263 ms | rel 8.48e-16 |  0.0123% (16380) |
| atan2 |   Wide |        uFP64_Exact | 133693440 |    618x |  15.110 ms | 0.26% |  15.095 ms | 0.26% |   8.857G |    618x |  15.061 ms | rel 6.53e-16 |  0.0120% (15996) |
|   pow |   Wide |        uFP64_Exact | 133693440 |    504x |  12.015 ms | 0.10% |  12.000 ms | 0.10% |  11.141G |    504x |  11.995 ms | rel 3.90e-16 |   0.0063% (8429) |
|  cbrt |   Wide |        uFP64_Exact | 133693440 |    398x |   2.775 ms | 0.67% |   2.761 ms | 0.65% |  48.430G |    398x |   2.777 ms |        0 ULP |   0.0008% (1054) |
| hypot |   Wide |        uFP64_Exact | 133693440 |    358x |   3.117 ms | 0.19% |   3.102 ms | 0.18% |  43.097G |    358x |   3.107 ms | rel 2.24e-16 |    0.0007% (971) |
|  sinh |   Wide |        uFP64_Exact | 133693440 |    394x |  10.655 ms | 0.19% |  10.641 ms | 0.19% |  12.564G |    394x |  10.631 ms | rel 4.23e-16 |  0.0244% (32593) |
|  cosh |   Wide |        uFP64_Exact | 133693440 |    392x |   8.472 ms | 0.04% |   8.458 ms | 0.04% |  15.807G |    392x |   8.452 ms | rel 2.10e-16 |   0.0012% (1643) |
|  tanh |   Wide |        uFP64_Exact | 133693440 |    386x |   9.918 ms | 0.13% |   9.903 ms | 0.13% |  13.500G |    386x |   9.897 ms | rel 6.44e-16 |  0.0239% (31925) |
|  erfc |   Wide |        uFP64_Exact | 133693440 |    400x |  37.470 ms | 0.23% |  37.455 ms | 0.23% |   3.569G |    400x |  37.422 ms | rel 3.59e-16 |   0.0032% (4253) |
|   log | Narrow | uFP64_Exact_Native | 133693440 |    364x |   3.461 ms | 0.40% |   3.446 ms | 0.40% |  38.796G |    364x |   3.451 ms | rel 1.54e-16 |   0.0008% (1075) |
|  log2 | Narrow | uFP64_Exact_Native | 133693440 |    334x |   3.540 ms | 0.15% |   3.525 ms | 0.12% |  37.925G |    334x |   3.524 ms | rel 4.11e-16 |   0.0008% (1016) |
| log10 | Narrow | uFP64_Exact_Native | 133693440 |    368x |   3.780 ms | 0.10% |   3.766 ms | 0.10% |  35.504G |    368x |   3.765 ms | rel 3.50e-16 |    0.0007% (955) |
| log1p | Narrow | uFP64_Exact_Native | 133693440 |    426x |   5.795 ms | 0.20% |   5.780 ms | 0.20% |  23.129G |    426x |   5.776 ms | rel 2.87e-16 |  0.0121% (16155) |
|   exp | Narrow | uFP64_Exact_Native | 133693440 |    358x |   1.688 ms | 0.72% |   1.674 ms | 0.74% |  79.874G |    358x |   1.688 ms | rel 2.70e-16 |   0.0008% (1029) |
|  exp2 | Narrow | uFP64_Exact_Native | 133693440 |    406x |   1.857 ms | 0.46% |   1.842 ms | 0.45% |  72.574G |    406x |   1.846 ms | rel 3.17e-16 |   0.0008% (1042) |
| expm1 | Narrow | uFP64_Exact_Native | 133693440 |    416x |   3.422 ms | 0.36% |   3.407 ms | 0.35% |  39.238G |    416x |   3.405 ms | rel 3.48e-16 |  0.0122% (16273) |
|   sin | Narrow | uFP64_Exact_Native | 133693440 |    422x |   4.457 ms | 0.38% |   4.443 ms | 0.38% |  30.093G |    422x |   4.435 ms | rel 2.38e-16 |  0.0486% (65003) |
|   cos | Narrow | uFP64_Exact_Native | 133693440 |    478x |   4.067 ms | 0.44% |   4.052 ms | 0.44% |  32.991G |    478x |   4.045 ms | rel 2.58e-16 |  0.0491% (65640) |
|   tan | Narrow | uFP64_Exact_Native | 133693440 |    604x |   9.812 ms | 0.51% |   9.797 ms | 0.51% |  13.646G |    604x |   9.808 ms | rel 2.04e-16 | 0.0977% (130561) |
|  atan | Narrow | uFP64_Exact_Native | 133693440 |    452x |   6.984 ms | 0.27% |   6.969 ms | 0.27% |  19.184G |    452x |   6.963 ms | rel 2.47e-16 |  0.0122% (16298) |
| atan2 | Narrow | uFP64_Exact_Native | 133693440 |    542x |   8.503 ms | 0.33% |   8.488 ms | 0.33% |  15.751G |    542x |   8.488 ms | rel 3.14e-16 |  0.0122% (16304) |
|   pow | Narrow | uFP64_Exact_Native | 133693440 |    418x |  10.046 ms | 0.23% |  10.032 ms | 0.23% |  13.327G |    418x |  10.021 ms | rel 2.99e-16 |   0.0062% (8241) |
|  cbrt | Narrow | uFP64_Exact_Native | 133693440 |    384x |   2.718 ms | 0.71% |   2.703 ms | 0.71% |  49.453G |    384x |   2.719 ms |        0 ULP |   0.0008% (1025) |
| hypot | Narrow | uFP64_Exact_Native | 133693440 |    346x |   3.161 ms | 0.18% |   3.146 ms | 0.18% |  42.493G |    346x |   3.150 ms | rel 2.59e-16 |   0.0008% (1094) |
|  sinh | Narrow | uFP64_Exact_Native | 133693440 |    366x |  10.363 ms | 0.24% |  10.349 ms | 0.24% |  12.919G |    366x |  10.339 ms | rel 4.19e-16 |  0.0487% (65152) |
|  cosh | Narrow | uFP64_Exact_Native | 133693440 |    372x |   4.417 ms | 0.67% |   4.402 ms | 0.67% |  30.369G |    372x |   4.416 ms | rel 3.91e-16 |   0.0015% (1999) |
|  tanh | Narrow | uFP64_Exact_Native | 133693440 |    518x |   6.465 ms | 0.30% |   6.451 ms | 0.30% |  20.725G |    518x |   6.458 ms | rel 2.49e-16 |  0.0244% (32557) |
|  erfc | Narrow | uFP64_Exact_Native | 133693440 |    416x |  10.145 ms | 0.21% |  10.131 ms | 0.21% |  13.197G |    416x |  10.125 ms | rel 2.34e-16 |   0.0030% (4041) |
|   log |   Wide | uFP64_Exact_Native | 133693440 |    354x |   4.291 ms | 0.35% |   4.278 ms | 0.35% |  31.252G |    354x |   4.281 ms |        0 ULP |   0.0008% (1065) |
|  log2 |   Wide | uFP64_Exact_Native | 133693440 |    334x |   4.453 ms | 0.08% |   4.440 ms | 0.08% |  30.110G |    334x |   4.438 ms | rel 2.50e-14 |    0.0006% (860) |
| log10 |   Wide | uFP64_Exact_Native | 133693440 |    348x |   4.725 ms | 0.09% |   4.711 ms | 0.08% |  28.376G |    348x |   4.708 ms | rel 2.68e-14 |   0.0010% (1354) |
| log1p |   Wide | uFP64_Exact_Native | 133693440 |    368x |   8.507 ms | 0.18% |   8.492 ms | 0.18% |  15.743G |    368x |   8.485 ms |        0 ULP |  0.0119% (15936) |
|   exp |   Wide | uFP64_Exact_Native | 133693440 |    440x |   1.755 ms | 0.68% |   1.740 ms | 0.68% |  76.825G |    440x |   1.753 ms | rel 1.98e-16 |    0.0007% (957) |
|  exp2 |   Wide | uFP64_Exact_Native | 133693440 |    436x |   2.729 ms | 0.08% |   2.714 ms | 0.08% |  49.257G |    436x |   2.709 ms | rel 2.03e-16 |    0.0007% (959) |
| expm1 |   Wide | uFP64_Exact_Native | 133693440 |    340x |   7.287 ms | 0.17% |   7.273 ms | 0.17% |  18.383G |    340x |   7.260 ms | rel 1.98e-16 |   0.0060% (8076) |
|   sin |   Wide | uFP64_Exact_Native | 133693440 |    440x |   7.073 ms | 0.41% |   7.058 ms | 0.42% |  18.941G |    440x |   7.057 ms | rel 1.32e-15 |  0.0484% (64666) |
|   cos |   Wide | uFP64_Exact_Native | 133693440 |    520x |   7.024 ms | 0.31% |   7.010 ms | 0.31% |  19.072G |    520x |   7.003 ms | rel 2.84e-16 |  0.0498% (66536) |
|   tan |   Wide | uFP64_Exact_Native | 133693440 |    580x |  14.063 ms | 0.29% |  14.049 ms | 0.29% |   9.516G |    580x |  14.057 ms | rel 2.93e-16 | 0.0985% (131647) |
|  atan |   Wide | uFP64_Exact_Native | 133693440 |    554x |   8.275 ms | 0.30% |   8.260 ms | 0.29% |  16.186G |    554x |   8.261 ms | rel 8.48e-16 |  0.0123% (16380) |
| atan2 |   Wide | uFP64_Exact_Native | 133693440 |    830x |  15.079 ms | 0.27% |  15.065 ms | 0.27% |   8.875G |    830x |  15.020 ms | rel 6.53e-16 |  0.0120% (15996) |
|   pow |   Wide | uFP64_Exact_Native | 133693440 |    372x |  12.068 ms | 0.09% |  12.053 ms | 0.09% |  11.092G |    372x |  12.046 ms | rel 3.90e-16 |   0.0063% (8429) |
|  cbrt |   Wide | uFP64_Exact_Native | 133693440 |    434x |   2.770 ms | 0.70% |   2.756 ms | 0.71% |  48.514G |    434x |   2.771 ms |        0 ULP |   0.0008% (1054) |
| hypot |   Wide | uFP64_Exact_Native | 133693440 |    342x |   3.112 ms | 0.19% |   3.097 ms | 0.19% |  43.163G |    342x |   3.101 ms | rel 2.24e-16 |    0.0007% (971) |
|  sinh |   Wide | uFP64_Exact_Native | 133693440 |    354x |  10.647 ms | 0.23% |  10.632 ms | 0.23% |  12.575G |    354x |  10.620 ms | rel 4.23e-16 |  0.0244% (32593) |
|  cosh |   Wide | uFP64_Exact_Native | 133693440 |    458x |   8.474 ms | 0.04% |   8.460 ms | 0.04% |  15.804G |    458x |   8.453 ms | rel 2.10e-16 |   0.0012% (1643) |
|  tanh |   Wide | uFP64_Exact_Native | 133693440 |    396x |   9.932 ms | 0.12% |   9.918 ms | 0.12% |  13.480G |    396x |   9.909 ms | rel 6.44e-16 |  0.0239% (31925) |
|  erfc |   Wide | uFP64_Exact_Native | 133693440 |    397x |  37.786 ms | 0.22% |  37.771 ms | 0.22% |   3.540G |    397x |  37.759 ms | rel 3.59e-16 |   0.0032% (4253) |
|   log | Narrow |         uFP64_Fast | 133693440 |    488x |   1.255 ms | 1.34% |   1.240 ms | 1.36% | 107.810G |    488x |   1.266 ms | rel 5.82e-16 |                - |
|  log2 | Narrow |         uFP64_Fast | 133693440 |    452x |   1.260 ms | 0.17% |   1.246 ms | 0.14% | 107.305G |    452x |   1.251 ms | rel 4.39e-16 |                - |
| log10 | Narrow |         uFP64_Fast | 133693440 |    354x |   1.304 ms | 0.16% |   1.290 ms | 0.13% | 103.630G |    404x |   1.295 ms | rel 5.03e-16 |                - |
| log1p | Narrow |         uFP64_Fast | 133693440 |    354x |   1.336 ms | 0.18% |   1.322 ms | 0.15% | 101.149G |    394x |   1.326 ms | rel 4.24e-16 |                - |
|   exp | Narrow |         uFP64_Fast | 133693440 |    336x |   1.256 ms | 0.25% |   1.242 ms | 0.24% | 107.673G |    417x |   1.245 ms | rel 4.06e-16 |                - |
|  exp2 | Narrow |         uFP64_Fast | 133693440 |    316x |   1.256 ms | 0.23% |   1.242 ms | 0.21% | 107.613G |    418x |   1.245 ms | rel 4.76e-16 |                - |
| expm1 | Narrow |         uFP64_Fast | 133693440 |    342x |   1.280 ms | 0.28% |   1.265 ms | 0.26% | 105.671G |    411x |   1.270 ms | rel 3.54e-16 |                - |
|   sin | Narrow |         uFP64_Fast | 133693440 |    362x | 983.584 us | 0.27% | 970.707 us | 0.26% | 137.728G |    533x | 975.889 us | rel 4.55e-16 |                - |
|   cos | Narrow |         uFP64_Fast | 133693440 |    374x | 977.986 us | 0.24% | 964.959 us | 0.23% | 138.548G |    536x | 970.383 us | rel 3.85e-16 |                - |
|   tan | Narrow |         uFP64_Fast | 133693440 |    336x |   1.608 ms | 0.10% |   1.595 ms | 0.09% |  83.837G |    336x |   1.600 ms | rel 6.03e-16 |                - |
|  atan | Narrow |         uFP64_Fast | 133693440 |    312x |   2.502 ms | 0.13% |   2.489 ms | 0.13% |  53.724G |    312x |   2.490 ms | rel 4.92e-16 |                - |
| atan2 | Narrow |         uFP64_Fast | 133693440 |    370x |   1.998 ms | 0.09% |   1.985 ms | 0.08% |  67.348G |    370x |   1.993 ms | rel 4.69e-16 |                - |
|   pow | Narrow |         uFP64_Fast | 133693440 |    322x |   3.781 ms | 0.09% |   3.768 ms | 0.09% |  35.481G |    322x |   3.772 ms | rel 3.01e-16 |                - |
|  cbrt | Narrow |         uFP64_Fast | 133693440 |    420x | 833.675 us | 0.26% | 820.781 us | 0.25% | 162.886G |    630x | 826.448 us | rel 4.31e-16 |                - |
| hypot | Narrow |         uFP64_Fast | 133693440 |    368x | 819.511 us | 0.21% | 806.333 us | 0.19% | 165.804G |    642x | 808.193 us | rel 5.15e-16 |                - |
|  sinh | Narrow |         uFP64_Fast | 133693440 |    300x | 749.055 us | 0.20% | 736.064 us | 0.17% | 181.633G |    704x | 741.991 us | rel 4.40e-16 |                - |
|  cosh | Narrow |         uFP64_Fast | 133693440 |    352x | 758.919 us | 0.23% | 745.903 us | 0.21% | 179.237G |    693x | 751.937 us | rel 3.94e-16 |                - |
|  tanh | Narrow |         uFP64_Fast | 133693440 |     10x |   1.324 ms | 0.08% |   1.311 ms | 0.00% | 102.000G |    398x |   1.312 ms | rel 3.70e-16 |                - |
|  erfc | Narrow |         uFP64_Fast | 133693440 |    328x |   1.510 ms | 0.19% |   1.497 ms | 0.19% |  89.333G |    347x |   1.502 ms | rel 3.55e-16 |                - |
|   log |   Wide |         uFP64_Fast | 133693440 |    360x |   1.389 ms | 0.63% |   1.376 ms | 0.62% |  97.179G |    378x |   1.375 ms | rel 2.13e-14 |                - |
|  log2 |   Wide |         uFP64_Fast | 133693440 |    424x |   1.377 ms | 0.44% |   1.364 ms | 0.43% |  98.025G |    424x |   1.365 ms | rel 2.36e-14 |                - |
| log10 |   Wide |         uFP64_Fast | 133693440 |    356x |   1.425 ms | 0.66% |   1.412 ms | 0.66% |  94.664G |    363x |   1.412 ms | rel 2.22e-14 |                - |
| log1p |   Wide |         uFP64_Fast | 133693440 |    320x |   2.221 ms | 0.07% |   2.208 ms | 0.06% |  60.544G |    320x |   2.209 ms | rel 4.58e-15 |                - |
|   exp |   Wide |         uFP64_Fast | 133693440 |    330x |   1.341 ms | 0.14% |   1.328 ms | 0.13% | 100.640G |    391x |   1.330 ms | rel 1.69e-13 |                - |
|  exp2 |   Wide |         uFP64_Fast | 133693440 |    316x |   1.345 ms | 0.15% |   1.332 ms | 0.14% | 100.377G |    389x |   1.333 ms | rel 1.16e-13 |                - |
| expm1 |   Wide |         uFP64_Fast | 133693440 |    352x |   2.220 ms | 0.49% |   2.207 ms | 0.49% |  60.573G |    352x |   2.205 ms | rel 1.69e-13 |                - |
|   sin |   Wide |         uFP64_Fast | 133693440 |    316x |   2.871 ms | 0.17% |   2.858 ms | 0.18% |  46.775G |    316x |   2.860 ms | rel 1.15e-08 |                - |
|   cos |   Wide |         uFP64_Fast | 133693440 |    310x |   2.831 ms | 0.10% |   2.818 ms | 0.08% |  47.437G |    310x |   2.818 ms | rel 2.22e-09 |                - |
|   tan |   Wide |         uFP64_Fast | 133693440 |    314x |   3.292 ms | 0.07% |   3.279 ms | 0.07% |  40.778G |    314x |   3.279 ms | rel 6.86e-07 |                - |
|  atan |   Wide |         uFP64_Fast | 133693440 |    322x |   2.338 ms | 0.19% |   2.325 ms | 0.18% |  57.493G |    322x |   2.324 ms | rel 1.08e-15 |                - |
| atan2 |   Wide |         uFP64_Fast | 133693440 |    352x |   2.882 ms | 0.29% |   2.869 ms | 0.29% |  46.607G |    352x |   2.868 ms | rel 1.44e-15 |                - |
|   pow |   Wide |         uFP64_Fast | 133693440 |    322x |   4.077 ms | 0.08% |   4.064 ms | 0.07% |  32.900G |    322x |   4.068 ms | rel 5.84e-16 |                - |
|  cbrt |   Wide |         uFP64_Fast | 133693440 |    416x | 874.986 us | 0.37% | 861.819 us | 0.37% | 155.129G |    597x | 868.717 us | rel 2.90e-15 |                - |
| hypot |   Wide |         uFP64_Fast | 133693440 |    302x | 812.135 us | 0.19% | 799.195 us | 0.17% | 167.285G |    643x | 800.394 us | rel 4.49e-16 |                - |
|  sinh |   Wide |         uFP64_Fast | 133693440 |    394x |   2.066 ms | 0.76% |   2.053 ms | 0.76% |  65.118G |    394x |   2.047 ms | rel 1.73e-12 |                - |
|  cosh |   Wide |         uFP64_Fast | 133693440 |    314x |   1.992 ms | 0.78% |   1.979 ms | 0.79% |  67.561G |    314x |   1.984 ms | rel 1.08e-13 |                - |
|  tanh |   Wide |         uFP64_Fast | 133693440 |    380x |   1.426 ms | 0.76% |   1.413 ms | 0.77% |  94.647G |    380x |   1.421 ms | rel 1.29e-15 |                - |
|  erfc |   Wide |         uFP64_Fast | 133693440 |    432x |   7.237 ms | 0.14% |   7.224 ms | 0.14% |  18.507G |    432x |   7.224 ms | rel 3.59e-16 |                - |
