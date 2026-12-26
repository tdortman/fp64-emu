# Devices

## [0] `NVIDIA GeForce RTX 5070 Ti`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 70
* SM Default Clock Rate: 2452 MHz
* Global Memory: 15592 MiB Free / 15901 MiB Total
* Global Memory Bus Peak: 896 GB/sec (256-bit DDR @14001MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 49152 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/171] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.581770ms GPU, 1.599782ms CPU, 0.52s total GPU, 0.55s total wall, 330x 
Pass: Batch: 1.579844ms GPU, 0.52s total GPU, 0.52s total wall, 332x
Run:  [2/171] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.473204ms GPU, 0.490448ms CPU, 0.15s total GPU, 0.18s total wall, 318x 
Pass: Batch: 0.470109ms GPU, 0.51s total GPU, 0.51s total wall, 1091x
Run:  [3/171] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.270938ms GPU, 0.287502ms CPU, 0.08s total GPU, 0.11s total wall, 306x 
Pass: Batch: 0.268111ms GPU, 0.52s total GPU, 0.52s total wall, 1924x
Run:  [4/171] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.044729ms GPU, 1.061604ms CPU, 0.53s total GPU, 0.57s total wall, 508x 
Pass: Batch: 1.042896ms GPU, 0.53s total GPU, 0.53s total wall, 508x
Run:  [5/171] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.534943ms GPU, 0.552030ms CPU, 0.16s total GPU, 0.19s total wall, 306x 
Pass: Batch: 0.531775ms GPU, 0.51s total GPU, 0.51s total wall, 964x
Run:  [6/171] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.418224ms GPU, 0.436446ms CPU, 0.18s total GPU, 0.22s total wall, 436x 
Pass: Batch: 0.415150ms GPU, 0.51s total GPU, 0.51s total wall, 1233x
Run:  [7/171] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.889198ms GPU, 0.907069ms CPU, 0.30s total GPU, 0.33s total wall, 340x 
Pass: Batch: 0.886144ms GPU, 0.52s total GPU, 0.52s total wall, 586x
Run:  [8/171] bench_add [Device=0 Method=uFP64_Exact_Pure]
Pass: Cold: 0.896354ms GPU, 0.917605ms CPU, 0.38s total GPU, 0.43s total wall, 428x 
Pass: Batch: 0.893192ms GPU, 0.52s total GPU, 0.52s total wall, 582x
Run:  [9/171] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.469098ms GPU, 2.487682ms CPU, 0.88s total GPU, 0.92s total wall, 358x 
Pass: Batch: 2.467257ms GPU, 0.88s total GPU, 0.88s total wall, 358x
Run:  [10/171] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.572382ms GPU, 2.590287ms CPU, 0.81s total GPU, 0.84s total wall, 316x 
Pass: Batch: 2.569103ms GPU, 0.81s total GPU, 0.81s total wall, 316x
Run:  [11/171] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.462008ms GPU, 0.478054ms CPU, 0.18s total GPU, 0.21s total wall, 380x 
Pass: Batch: 0.458919ms GPU, 0.52s total GPU, 0.52s total wall, 1124x
Run:  [12/171] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.047547ms GPU, 0.064902ms CPU, 0.02s total GPU, 0.05s total wall, 342x 
Pass: Batch: 0.044945ms GPU, 1.37s total GPU, 1.37s total wall, 30438x
Run:  [13/171] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.277000ms GPU, 1.294258ms CPU, 0.40s total GPU, 0.43s total wall, 314x 
Pass: Batch: 1.274031ms GPU, 0.52s total GPU, 0.52s total wall, 409x
Run:  [14/171] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.177992ms GPU, 2.194786ms CPU, 0.82s total GPU, 0.85s total wall, 376x 
Pass: Batch: 2.175167ms GPU, 0.82s total GPU, 0.82s total wall, 376x
Run:  [15/171] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.021598ms GPU, 1.042563ms CPU, 0.32s total GPU, 0.35s total wall, 318x 
Pass: Batch: 1.018965ms GPU, 0.52s total GPU, 0.52s total wall, 509x
Run:  [16/171] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.462565ms GPU, 1.482161ms CPU, 0.55s total GPU, 0.59s total wall, 378x 
Pass: Batch: 1.459642ms GPU, 0.55s total GPU, 0.55s total wall, 378x
Run:  [17/171] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.580020ms GPU, 1.597673ms CPU, 0.63s total GPU, 0.66s total wall, 396x 
Pass: Batch: 1.577562ms GPU, 0.62s total GPU, 0.62s total wall, 396x
Run:  [18/171] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.182899ms GPU, 0.198624ms CPU, 0.06s total GPU, 0.09s total wall, 346x 
Pass: Batch: 0.179930ms GPU, 0.51s total GPU, 0.51s total wall, 2813x
Run:  [19/171] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.201186ms GPU, 0.218041ms CPU, 0.05s total GPU, 0.08s total wall, 268x 
Pass: Batch: 0.198367ms GPU, 0.51s total GPU, 0.51s total wall, 2571x
Run:  [20/171] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.180034ms GPU, 1.204335ms CPU, 0.58s total GPU, 0.62s total wall, 488x 
Pass: Batch: 1.177976ms GPU, 0.57s total GPU, 0.57s total wall, 488x
Run:  [21/171] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.586359ms GPU, 0.603058ms CPU, 0.21s total GPU, 0.24s total wall, 360x 
Pass: Batch: 0.583182ms GPU, 0.52s total GPU, 0.52s total wall, 889x
Run:  [22/171] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.307478ms GPU, 0.323670ms CPU, 0.09s total GPU, 0.12s total wall, 302x 
Pass: Batch: 0.304623ms GPU, 0.51s total GPU, 0.51s total wall, 1670x
Run:  [23/171] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.439135ms GPU, 0.455942ms CPU, 0.20s total GPU, 0.24s total wall, 460x 
Pass: Batch: 0.436215ms GPU, 0.52s total GPU, 0.52s total wall, 1189x
Run:  [24/171] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.407227ms GPU, 0.424385ms CPU, 0.18s total GPU, 0.22s total wall, 454x 
Pass: Batch: 0.404081ms GPU, 0.51s total GPU, 0.51s total wall, 1267x
Run:  [25/171] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.958961ms GPU, 0.977011ms CPU, 0.44s total GPU, 0.48s total wall, 460x 
Pass: Batch: 0.955898ms GPU, 0.52s total GPU, 0.52s total wall, 546x
Run:  [26/171] bench_mul [Device=0 Method=uFP64_Exact_Pure]
Pass: Cold: 0.959107ms GPU, 0.975728ms CPU, 0.34s total GPU, 0.37s total wall, 350x 
Pass: Batch: 0.956110ms GPU, 0.52s total GPU, 0.52s total wall, 545x
Run:  [27/171] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 2.168305ms GPU, 2.185224ms CPU, 0.81s total GPU, 0.84s total wall, 374x 
Pass: Batch: 2.165114ms GPU, 0.81s total GPU, 0.81s total wall, 374x
Run:  [28/171] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.314061ms GPU, 2.332432ms CPU, 0.80s total GPU, 0.83s total wall, 344x 
Pass: Batch: 2.311487ms GPU, 0.80s total GPU, 0.80s total wall, 344x
Run:  [29/171] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.480330ms GPU, 0.497645ms CPU, 0.15s total GPU, 0.17s total wall, 306x 
Pass: Batch: 0.477239ms GPU, 0.52s total GPU, 0.52s total wall, 1085x
Run:  [30/171] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.360161ms GPU, 0.377483ms CPU, 0.14s total GPU, 0.17s total wall, 392x 
Pass: Batch: 0.357322ms GPU, 0.51s total GPU, 0.51s total wall, 1439x
Run:  [31/171] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.447805ms GPU, 0.464357ms CPU, 0.15s total GPU, 0.18s total wall, 330x 
Pass: Batch: 0.444950ms GPU, 0.51s total GPU, 0.51s total wall, 1154x
Run:  [32/171] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.881021ms GPU, 0.899697ms CPU, 0.32s total GPU, 0.35s total wall, 358x 
Pass: Batch: 0.878086ms GPU, 0.52s total GPU, 0.52s total wall, 593x
Run:  [33/171] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.101348ms GPU, 2.120230ms CPU, 0.65s total GPU, 0.67s total wall, 308x 
Pass: Batch: 2.098339ms GPU, 0.65s total GPU, 0.65s total wall, 308x
Run:  [34/171] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.525420ms GPU, 0.542000ms CPU, 0.24s total GPU, 0.28s total wall, 456x 
Pass: Batch: 0.522482ms GPU, 0.52s total GPU, 0.52s total wall, 989x
Run:  [35/171] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.003313ms GPU, 1.022506ms CPU, 0.37s total GPU, 0.40s total wall, 366x 
Pass: Batch: 1.000307ms GPU, 0.52s total GPU, 0.52s total wall, 522x
Run:  [36/171] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.579944ms GPU, 1.602758ms CPU, 0.63s total GPU, 0.67s total wall, 398x 
Pass: Batch: 1.577238ms GPU, 0.63s total GPU, 0.63s total wall, 398x
Run:  [37/171] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.410549ms GPU, 0.455722ms CPU, 0.18s total GPU, 0.23s total wall, 438x 
Pass: Batch: 0.407297ms GPU, 0.51s total GPU, 0.51s total wall, 1248x
Run:  [38/171] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.378286ms GPU, 0.409338ms CPU, 0.14s total GPU, 0.18s total wall, 376x 
Pass: Batch: 0.375225ms GPU, 0.51s total GPU, 0.51s total wall, 1347x
Run:  [39/171] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.238664ms GPU, 0.262665ms CPU, 0.10s total GPU, 0.13s total wall, 402x 
Pass: Batch: 0.235601ms GPU, 1.48s total GPU, 1.48s total wall, 6273x
Run:  [40/171] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.358763ms GPU, 0.375256ms CPU, 0.12s total GPU, 0.14s total wall, 322x 
Pass: Batch: 0.355868ms GPU, 0.51s total GPU, 0.51s total wall, 1423x
Run:  [41/171] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.325598ms GPU, 0.342265ms CPU, 0.02s total GPU, 0.02s total wall, 60x 
Pass: Batch: 0.322631ms GPU, 0.51s total GPU, 0.51s total wall, 1592x
Run:  [42/171] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.703790ms GPU, 1.723410ms CPU, 0.52s total GPU, 0.55s total wall, 308x 
Pass: Batch: 1.700821ms GPU, 0.52s total GPU, 0.52s total wall, 308x
Run:  [43/171] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.012913ms GPU, 1.029503ms CPU, 0.33s total GPU, 0.36s total wall, 324x 
Pass: Batch: 1.009775ms GPU, 0.52s total GPU, 0.52s total wall, 516x
Run:  [44/171] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.810267ms GPU, 0.831063ms CPU, 0.26s total GPU, 0.29s total wall, 318x 
Pass: Batch: 0.807090ms GPU, 0.52s total GPU, 0.52s total wall, 645x
Run:  [45/171] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.520368ms GPU, 1.539913ms CPU, 0.46s total GPU, 0.49s total wall, 304x 
Pass: Batch: 1.517752ms GPU, 0.52s total GPU, 0.52s total wall, 345x
Run:  [46/171] bench_fma [Device=0 Method=uFP64_Exact_Pure]
Pass: Cold: 1.523589ms GPU, 1.542528ms CPU, 0.51s total GPU, 0.54s total wall, 332x 
Pass: Batch: 1.520446ms GPU, 0.52s total GPU, 0.52s total wall, 343x
Run:  [47/171] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 4.064271ms GPU, 4.083300ms CPU, 1.65s total GPU, 1.69s total wall, 406x 
Pass: Batch: 4.061368ms GPU, 1.65s total GPU, 1.65s total wall, 406x
Run:  [48/171] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.806130ms GPU, 0.822084ms CPU, 0.25s total GPU, 0.27s total wall, 304x 
Pass: Batch: 0.802974ms GPU, 0.52s total GPU, 0.52s total wall, 649x
Run:  [49/171] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.280671ms GPU, 0.297403ms CPU, 0.09s total GPU, 0.12s total wall, 322x 
Pass: Batch: 0.277954ms GPU, 0.52s total GPU, 0.52s total wall, 1853x
Run:  [50/171] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.563120ms GPU, 0.579529ms CPU, 0.19s total GPU, 0.22s total wall, 332x 
Pass: Batch: 0.560051ms GPU, 0.52s total GPU, 0.52s total wall, 926x
Run:  [51/171] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.170912ms GPU, 0.187846ms CPU, 0.06s total GPU, 0.09s total wall, 340x 
Pass: Batch: 0.168339ms GPU, 0.51s total GPU, 0.51s total wall, 3020x
Run:  [52/171] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.171142ms GPU, 0.187643ms CPU, 0.05s total GPU, 0.08s total wall, 308x 
Pass: Batch: 0.168422ms GPU, 0.50s total GPU, 0.50s total wall, 2994x
Run:  [53/171] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.088383ms GPU, 0.104614ms CPU, 0.03s total GPU, 0.05s total wall, 302x 
Pass: Batch: 0.085811ms GPU, 1.46s total GPU, 1.46s total wall, 17019x
Run:  [54/171] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.479348ms GPU, 0.494944ms CPU, 0.15s total GPU, 0.18s total wall, 318x 
Pass: Batch: 0.476600ms GPU, 0.52s total GPU, 0.52s total wall, 1088x
Run:  [55/171] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.651476ms GPU, 2.668545ms CPU, 0.83s total GPU, 0.85s total wall, 312x 
Pass: Batch: 2.648002ms GPU, 0.83s total GPU, 0.83s total wall, 312x
Run:  [56/171] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.700688ms GPU, 4.719800ms CPU, 1.47s total GPU, 1.49s total wall, 312x 
Pass: Batch: 4.698624ms GPU, 1.47s total GPU, 1.47s total wall, 312x
Run:  [57/171] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.478673ms GPU, 1.495080ms CPU, 0.51s total GPU, 0.53s total wall, 342x 
Pass: Batch: 1.475564ms GPU, 0.52s total GPU, 0.52s total wall, 354x
Run:  [58/171] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.553678ms GPU, 3.571914ms CPU, 1.31s total GPU, 1.35s total wall, 370x 
Pass: Batch: 3.550355ms GPU, 1.31s total GPU, 1.31s total wall, 370x
Run:  [59/171] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.553093ms GPU, 3.572843ms CPU, 1.97s total GPU, 2.02s total wall, 554x 
Pass: Batch: 3.550511ms GPU, 1.97s total GPU, 1.97s total wall, 554x
Run:  [60/171] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.947349ms GPU, 2.966348ms CPU, 1.26s total GPU, 1.29s total wall, 426x 
Pass: Batch: 2.944798ms GPU, 1.25s total GPU, 1.25s total wall, 426x
Run:  [61/171] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.958789ms GPU, 2.975953ms CPU, 1.18s total GPU, 1.22s total wall, 400x 
Pass: Batch: 2.956337ms GPU, 1.18s total GPU, 1.18s total wall, 400x
Run:  [62/171] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 2.317507ms GPU, 2.334732ms CPU, 0.74s total GPU, 0.77s total wall, 320x 
Pass: Batch: 2.315766ms GPU, 0.74s total GPU, 0.74s total wall, 320x
Run:  [63/171] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.105095ms GPU, 0.120909ms CPU, 0.03s total GPU, 0.06s total wall, 326x 
Pass: Batch: 0.102025ms GPU, 1.45s total GPU, 1.45s total wall, 14235x
Run:  [64/171] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [65/171] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [66/171] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.104447ms GPU, 0.119799ms CPU, 0.01s total GPU, 0.01s total wall, 58x 
Pass: Batch: 0.101368ms GPU, 1.47s total GPU, 1.47s total wall, 14538x
Run:  [67/171] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.104486ms GPU, 0.120002ms CPU, 0.04s total GPU, 0.07s total wall, 372x 
Pass: Batch: 0.101864ms GPU, 1.49s total GPU, 1.49s total wall, 14610x
Run:  [68/171] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.161792ms GPU, 0.177674ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.158674ms GPU, 0.51s total GPU, 0.51s total wall, 3188x
Run:  [69/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.408175ms GPU, 0.426299ms CPU, 0.15s total GPU, 0.18s total wall, 358x 
Pass: Batch: 0.405080ms GPU, 0.52s total GPU, 0.52s total wall, 1278x
Run:  [70/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.285899ms GPU, 0.302510ms CPU, 0.09s total GPU, 0.11s total wall, 304x 
Pass: Batch: 0.282929ms GPU, 0.51s total GPU, 0.51s total wall, 1809x
Run:  [71/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.279449ms GPU, 0.295822ms CPU, 0.09s total GPU, 0.12s total wall, 318x 
Pass: Batch: 0.276496ms GPU, 0.52s total GPU, 0.52s total wall, 1873x
Run:  [72/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.209099ms GPU, 0.224604ms CPU, 0.01s total GPU, 0.02s total wall, 60x 
Pass: Batch: 0.206182ms GPU, 0.50s total GPU, 0.50s total wall, 2449x
Run:  [73/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [74/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [75/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.549187ms GPU, 0.568127ms CPU, 0.17s total GPU, 0.19s total wall, 304x 
Pass: Batch: 0.546098ms GPU, 0.52s total GPU, 0.52s total wall, 951x
Run:  [76/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.393009ms GPU, 0.408857ms CPU, 0.09s total GPU, 0.10s total wall, 218x 
Pass: Batch: 0.390094ms GPU, 0.52s total GPU, 0.52s total wall, 1323x
Run:  [77/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.293585ms GPU, 0.309380ms CPU, 0.09s total GPU, 0.11s total wall, 300x 
Pass: Batch: 0.290613ms GPU, 0.51s total GPU, 0.51s total wall, 1760x
Run:  [78/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Pure]
Pass: Cold: 0.553627ms GPU, 0.571063ms CPU, 0.17s total GPU, 0.20s total wall, 310x 
Pass: Batch: 0.550580ms GPU, 0.52s total GPU, 0.52s total wall, 938x
Run:  [79/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Pure]
Pass: Cold: 0.393235ms GPU, 0.409875ms CPU, 0.12s total GPU, 0.14s total wall, 300x 
Pass: Batch: 0.390121ms GPU, 0.51s total GPU, 0.51s total wall, 1313x
Run:  [80/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Pure]
Pass: Cold: 0.293752ms GPU, 0.311748ms CPU, 0.09s total GPU, 0.12s total wall, 302x 
Pass: Batch: 0.290621ms GPU, 0.51s total GPU, 0.51s total wall, 1761x
Run:  [81/171] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.243955ms GPU, 1.262802ms CPU, 0.45s total GPU, 0.48s total wall, 360x 
Pass: Batch: 1.240876ms GPU, 0.52s total GPU, 0.52s total wall, 421x
Run:  [82/171] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.890202ms GPU, 0.906631ms CPU, 0.50s total GPU, 0.55s total wall, 566x 
Pass: Batch: 0.887684ms GPU, 0.52s total GPU, 0.52s total wall, 587x
Run:  [83/171] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [84/171] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000935ms GPU, 0.014508ms CPU, 0.00s total GPU, 0.03s total wall, 424x 
Pass: Batch: 0.000038ms GPU, 0.51s total GPU, 0.51s total wall, 13199712x
Skip: N/A
Run:  [85/171] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.645568ms GPU, 1.663004ms CPU, 0.63s total GPU, 0.66s total wall, 380x 
Pass: Batch: 1.643205ms GPU, 0.62s total GPU, 0.62s total wall, 380x
Run:  [86/171] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [87/171] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.304232ms GPU, 0.320427ms CPU, 0.14s total GPU, 0.17s total wall, 450x 
Pass: Batch: 0.301064ms GPU, 0.51s total GPU, 0.51s total wall, 1709x
Run:  [88/171] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [89/171] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [90/171] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.317493ms GPU, 1.334413ms CPU, 0.40s total GPU, 0.43s total wall, 304x 
Pass: Batch: 1.314469ms GPU, 0.52s total GPU, 0.52s total wall, 396x
Run:  [91/171] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.183445ms GPU, 1.201429ms CPU, 0.46s total GPU, 0.50s total wall, 390x 
Pass: Batch: 1.180600ms GPU, 0.52s total GPU, 0.52s total wall, 442x
Run:  [92/171] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.450375ms GPU, 2.470122ms CPU, 1.17s total GPU, 1.21s total wall, 478x 
Pass: Batch: 2.447859ms GPU, 1.17s total GPU, 1.17s total wall, 478x
Run:  [93/171] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.173890ms GPU, 1.192471ms CPU, 0.41s total GPU, 0.44s total wall, 350x 
Pass: Batch: 1.171336ms GPU, 0.52s total GPU, 0.52s total wall, 444x
Run:  [94/171] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.086337ms GPU, 1.105987ms CPU, 0.38s total GPU, 0.42s total wall, 354x 
Pass: Batch: 1.083439ms GPU, 0.52s total GPU, 0.52s total wall, 481x
Run:  [95/171] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.112927ms GPU, 2.132580ms CPU, 0.72s total GPU, 0.75s total wall, 340x 
Pass: Batch: 2.109738ms GPU, 0.72s total GPU, 0.72s total wall, 340x
Run:  [96/171] bench_math [Device=0 Op=log Method=Native_FP64]
Pass: Cold: 5.760226ms GPU, 5.783428ms CPU, 2.93s total GPU, 2.98s total wall, 508x 
Pass: Batch: 5.758341ms GPU, 2.93s total GPU, 2.93s total wall, 508x
Run:  [97/171] bench_math [Device=0 Op=log2 Method=Native_FP64]
Pass: Cold: 6.153662ms GPU, 6.177735ms CPU, 2.10s total GPU, 2.14s total wall, 342x 
Pass: Batch: 6.150668ms GPU, 2.10s total GPU, 2.10s total wall, 342x
Run:  [98/171] bench_math [Device=0 Op=log10 Method=Native_FP64]
Pass: Cold: 6.154177ms GPU, 6.181976ms CPU, 2.39s total GPU, 2.43s total wall, 388x 
Pass: Batch: 6.150925ms GPU, 2.39s total GPU, 2.39s total wall, 388x
Run:  [99/171] bench_math [Device=0 Op=log1p Method=Native_FP64]
Pass: Cold: 4.371604ms GPU, 4.394555ms CPU, 1.51s total GPU, 1.55s total wall, 346x 
Pass: Batch: 4.369003ms GPU, 1.51s total GPU, 1.51s total wall, 346x
Run:  [100/171] bench_math [Device=0 Op=exp Method=Native_FP64]
Pass: Cold: 3.146674ms GPU, 3.167749ms CPU, 1.11s total GPU, 1.15s total wall, 354x 
Pass: Batch: 3.144062ms GPU, 1.11s total GPU, 1.11s total wall, 354x
Run:  [101/171] bench_math [Device=0 Op=exp2 Method=Native_FP64]
Pass: Cold: 3.342828ms GPU, 3.370566ms CPU, 1.03s total GPU, 1.06s total wall, 308x 
Pass: Batch: 3.340468ms GPU, 1.03s total GPU, 1.03s total wall, 308x
Run:  [102/171] bench_math [Device=0 Op=expm1 Method=Native_FP64]
Pass: Cold: 3.882136ms GPU, 3.901550ms CPU, 1.49s total GPU, 1.53s total wall, 384x 
Pass: Batch: 3.879800ms GPU, 1.49s total GPU, 1.49s total wall, 384x
Run:  [103/171] bench_math [Device=0 Op=sin Method=Native_FP64]
Pass: Cold: 3.862339ms GPU, 3.903346ms CPU, 1.32s total GPU, 1.36s total wall, 342x 
Pass: Batch: 3.859126ms GPU, 1.32s total GPU, 1.32s total wall, 342x
Run:  [104/171] bench_math [Device=0 Op=cos Method=Native_FP64]
Pass: Cold: 3.860659ms GPU, 3.882829ms CPU, 1.25s total GPU, 1.28s total wall, 324x 
Pass: Batch: 3.857765ms GPU, 1.25s total GPU, 1.25s total wall, 324x
Run:  [105/171] bench_math [Device=0 Op=tan Method=Native_FP64]
Pass: Cold: 5.251327ms GPU, 5.270321ms CPU, 1.71s total GPU, 1.74s total wall, 326x 
Pass: Batch: 5.249354ms GPU, 1.71s total GPU, 1.71s total wall, 326x
Run:  [106/171] bench_math [Device=0 Op=atan Method=Native_FP64]
Pass: Cold: 4.889440ms GPU, 4.909495ms CPU, 1.51s total GPU, 1.53s total wall, 308x 
Pass: Batch: 4.886761ms GPU, 1.51s total GPU, 1.51s total wall, 308x
Run:  [107/171] bench_math [Device=0 Op=atan2 Method=Native_FP64]
Pass: Cold: 7.108278ms GPU, 7.137607ms CPU, 2.87s total GPU, 2.92s total wall, 404x 
Pass: Batch: 7.105873ms GPU, 2.87s total GPU, 2.87s total wall, 404x
Run:  [108/171] bench_math [Device=0 Op=pow Method=Native_FP64]
Pass: Cold: 16.314463ms GPU, 16.358966ms CPU, 8.06s total GPU, 8.13s total wall, 494x 
Pass: Batch: 16.332551ms GPU, 8.07s total GPU, 8.07s total wall, 494x
Run:  [109/171] bench_math [Device=0 Op=cbrt Method=Native_FP64]
Pass: Cold: 2.637168ms GPU, 2.659019ms CPU, 1.68s total GPU, 1.74s total wall, 636x 
Pass: Batch: 2.634808ms GPU, 1.68s total GPU, 1.68s total wall, 636x
Run:  [110/171] bench_math [Device=0 Op=hypot Method=Native_FP64]
Pass: Cold: 2.913723ms GPU, 2.944129ms CPU, 1.17s total GPU, 1.21s total wall, 400x 
Pass: Batch: 2.911319ms GPU, 1.16s total GPU, 1.16s total wall, 400x
Run:  [111/171] bench_math [Device=0 Op=sinh Method=Native_FP64]
Pass: Cold: 1.951399ms GPU, 1.976961ms CPU, 0.68s total GPU, 0.71s total wall, 348x 
Pass: Batch: 1.948701ms GPU, 0.68s total GPU, 0.68s total wall, 348x
Run:  [112/171] bench_math [Device=0 Op=cosh Method=Native_FP64]
Pass: Cold: 4.074613ms GPU, 4.097864ms CPU, 1.48s total GPU, 1.51s total wall, 362x 
Pass: Batch: 4.072861ms GPU, 1.47s total GPU, 1.47s total wall, 362x
Run:  [113/171] bench_math [Device=0 Op=tanh Method=Native_FP64]
Pass: Cold: 2.963909ms GPU, 2.982494ms CPU, 1.18s total GPU, 1.21s total wall, 398x 
Pass: Batch: 2.961357ms GPU, 1.18s total GPU, 1.18s total wall, 398x
Run:  [114/171] bench_math [Device=0 Op=erfc Method=Native_FP64]
Pass: Cold: 12.096205ms GPU, 12.121167ms CPU, 4.09s total GPU, 4.12s total wall, 338x 
Pass: Batch: 12.087269ms GPU, 4.09s total GPU, 4.09s total wall, 338x
Run:  [115/171] bench_math [Device=0 Op=log Method=uFP64_Exact]
Pass: Cold: 1.653282ms GPU, 1.672296ms CPU, 0.65s total GPU, 0.69s total wall, 394x 
Pass: Batch: 1.650327ms GPU, 0.65s total GPU, 0.65s total wall, 394x
Run:  [116/171] bench_math [Device=0 Op=log2 Method=uFP64_Exact]
Pass: Cold: 1.664025ms GPU, 1.682418ms CPU, 0.53s total GPU, 0.55s total wall, 316x 
Pass: Batch: 1.660769ms GPU, 0.52s total GPU, 0.52s total wall, 316x
Run:  [117/171] bench_math [Device=0 Op=log10 Method=uFP64_Exact]
Pass: Cold: 1.560473ms GPU, 1.578949ms CPU, 0.53s total GPU, 0.56s total wall, 342x 
Pass: Batch: 1.557875ms GPU, 0.53s total GPU, 0.53s total wall, 342x
Run:  [118/171] bench_math [Device=0 Op=log1p Method=uFP64_Exact]
Pass: Cold: 1.553928ms GPU, 1.571762ms CPU, 0.64s total GPU, 0.68s total wall, 414x 
Pass: Batch: 1.551162ms GPU, 0.64s total GPU, 0.64s total wall, 414x
Run:  [119/171] bench_math [Device=0 Op=exp Method=uFP64_Exact]
Pass: Cold: 1.379646ms GPU, 1.403444ms CPU, 0.51s total GPU, 0.54s total wall, 368x 
Pass: Batch: 1.376645ms GPU, 0.52s total GPU, 0.52s total wall, 379x
Run:  [120/171] bench_math [Device=0 Op=exp2 Method=uFP64_Exact]
Pass: Cold: 1.311906ms GPU, 1.335219ms CPU, 0.43s total GPU, 0.46s total wall, 328x 
Pass: Batch: 1.308739ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [121/171] bench_math [Device=0 Op=expm1 Method=uFP64_Exact]
Pass: Cold: 1.354605ms GPU, 1.372482ms CPU, 0.53s total GPU, 0.56s total wall, 390x 
Pass: Batch: 1.351701ms GPU, 0.53s total GPU, 0.53s total wall, 390x
Run:  [122/171] bench_math [Device=0 Op=sin Method=uFP64_Exact]
Pass: Cold: 1.383047ms GPU, 1.402397ms CPU, 0.97s total GPU, 1.03s total wall, 700x 
Pass: Batch: 1.380181ms GPU, 0.97s total GPU, 0.97s total wall, 700x
Run:  [123/171] bench_math [Device=0 Op=cos Method=uFP64_Exact]
Pass: Cold: 1.358529ms GPU, 1.378329ms CPU, 0.62s total GPU, 0.66s total wall, 456x 
Pass: Batch: 1.355662ms GPU, 0.62s total GPU, 0.62s total wall, 456x
Run:  [124/171] bench_math [Device=0 Op=tan Method=uFP64_Exact]
Pass: Cold: 2.087338ms GPU, 2.106316ms CPU, 0.69s total GPU, 0.72s total wall, 330x 
Pass: Batch: 2.084625ms GPU, 0.69s total GPU, 0.69s total wall, 330x
Run:  [125/171] bench_math [Device=0 Op=atan Method=uFP64_Exact]
Pass: Cold: 1.901310ms GPU, 1.919496ms CPU, 0.82s total GPU, 0.86s total wall, 430x 
Pass: Batch: 1.898365ms GPU, 0.82s total GPU, 0.82s total wall, 430x
Run:  [126/171] bench_math [Device=0 Op=atan2 Method=uFP64_Exact]
Pass: Cold: 1.535343ms GPU, 1.554267ms CPU, 0.54s total GPU, 0.57s total wall, 350x 
Pass: Batch: 1.532393ms GPU, 0.54s total GPU, 0.54s total wall, 350x
Run:  [127/171] bench_math [Device=0 Op=pow Method=uFP64_Exact]
Pass: Cold: 3.219917ms GPU, 3.240806ms CPU, 1.10s total GPU, 1.13s total wall, 342x 
Pass: Batch: 3.217594ms GPU, 1.10s total GPU, 1.10s total wall, 342x
Run:  [128/171] bench_math [Device=0 Op=cbrt Method=uFP64_Exact]
Pass: Cold: 1.162112ms GPU, 1.183344ms CPU, 0.45s total GPU, 0.48s total wall, 384x 
Pass: Batch: 1.159175ms GPU, 0.52s total GPU, 0.52s total wall, 449x
Run:  [129/171] bench_math [Device=0 Op=hypot Method=uFP64_Exact]
Pass: Cold: 1.061194ms GPU, 1.078774ms CPU, 0.51s total GPU, 0.56s total wall, 484x 
Pass: Batch: 1.058101ms GPU, 0.52s total GPU, 0.52s total wall, 494x
Run:  [130/171] bench_math [Device=0 Op=sinh Method=uFP64_Exact]
Pass: Cold: 1.151599ms GPU, 1.170007ms CPU, 0.69s total GPU, 0.75s total wall, 602x 
Pass: Batch: 1.148806ms GPU, 0.69s total GPU, 0.69s total wall, 602x
Run:  [131/171] bench_math [Device=0 Op=cosh Method=uFP64_Exact]
Pass: Cold: 1.149303ms GPU, 1.167504ms CPU, 0.44s total GPU, 0.47s total wall, 382x 
Pass: Batch: 1.146234ms GPU, 0.52s total GPU, 0.52s total wall, 455x
Run:  [132/171] bench_math [Device=0 Op=tanh Method=uFP64_Exact]
Pass: Cold: 1.647869ms GPU, 1.666810ms CPU, 0.52s total GPU, 0.55s total wall, 316x 
Pass: Batch: 1.644897ms GPU, 0.52s total GPU, 0.52s total wall, 319x
Run:  [133/171] bench_math [Device=0 Op=erfc Method=uFP64_Exact]
Pass: Cold: 1.460922ms GPU, 1.479416ms CPU, 0.44s total GPU, 0.47s total wall, 302x 
Pass: Batch: 1.457950ms GPU, 0.52s total GPU, 0.52s total wall, 358x
Run:  [134/171] bench_math [Device=0 Op=log Method=uFP64_Exact_Pure]
Pass: Cold: 2.101477ms GPU, 2.122879ms CPU, 0.64s total GPU, 0.67s total wall, 304x 
Pass: Batch: 2.097674ms GPU, 0.64s total GPU, 0.64s total wall, 304x
Run:  [135/171] bench_math [Device=0 Op=log2 Method=uFP64_Exact_Pure]
Pass: Cold: 2.153821ms GPU, 2.175597ms CPU, 0.96s total GPU, 1.00s total wall, 446x 
Pass: Batch: 2.150251ms GPU, 0.96s total GPU, 0.96s total wall, 446x
Run:  [136/171] bench_math [Device=0 Op=log10 Method=uFP64_Exact_Pure]
Pass: Cold: 1.785691ms GPU, 1.803616ms CPU, 0.64s total GPU, 0.67s total wall, 360x 
Pass: Batch: 1.782121ms GPU, 0.64s total GPU, 0.64s total wall, 360x
Run:  [137/171] bench_math [Device=0 Op=log1p Method=uFP64_Exact_Pure]
Pass: Cold: 1.958262ms GPU, 1.976702ms CPU, 0.73s total GPU, 0.76s total wall, 372x 
Pass: Batch: 1.955342ms GPU, 0.73s total GPU, 0.73s total wall, 372x
Run:  [138/171] bench_math [Device=0 Op=exp Method=uFP64_Exact_Pure]
Pass: Cold: 1.763440ms GPU, 1.782030ms CPU, 0.71s total GPU, 0.74s total wall, 402x 
Pass: Batch: 1.760394ms GPU, 0.71s total GPU, 0.71s total wall, 402x
Run:  [139/171] bench_math [Device=0 Op=exp2 Method=uFP64_Exact_Pure]
Pass: Cold: 1.563547ms GPU, 1.583204ms CPU, 0.73s total GPU, 0.77s total wall, 468x 
Pass: Batch: 1.560661ms GPU, 0.73s total GPU, 0.73s total wall, 468x
Run:  [140/171] bench_math [Device=0 Op=expm1 Method=uFP64_Exact_Pure]
Pass: Cold: 1.659377ms GPU, 1.676952ms CPU, 0.58s total GPU, 0.61s total wall, 350x 
Pass: Batch: 1.656575ms GPU, 0.58s total GPU, 0.58s total wall, 350x
Run:  [141/171] bench_math [Device=0 Op=sin Method=uFP64_Exact_Pure]
Pass: Cold: 1.557828ms GPU, 1.578165ms CPU, 0.47s total GPU, 0.50s total wall, 304x 
Pass: Batch: 1.554737ms GPU, 0.52s total GPU, 0.52s total wall, 336x
Run:  [142/171] bench_math [Device=0 Op=cos Method=uFP64_Exact_Pure]
Pass: Cold: 1.503576ms GPU, 1.523604ms CPU, 0.50s total GPU, 0.53s total wall, 334x 
Pass: Batch: 1.500464ms GPU, 0.52s total GPU, 0.52s total wall, 347x
Run:  [143/171] bench_math [Device=0 Op=tan Method=uFP64_Exact_Pure]
Pass: Cold: 2.326575ms GPU, 2.344503ms CPU, 0.81s total GPU, 0.84s total wall, 350x 
Pass: Batch: 2.323868ms GPU, 0.81s total GPU, 0.81s total wall, 350x
Run:  [144/171] bench_math [Device=0 Op=atan Method=uFP64_Exact_Pure]
Pass: Cold: 2.070521ms GPU, 2.089822ms CPU, 0.63s total GPU, 0.65s total wall, 302x 
Pass: Batch: 2.068331ms GPU, 0.62s total GPU, 0.62s total wall, 302x
Run:  [145/171] bench_math [Device=0 Op=atan2 Method=uFP64_Exact_Pure]
Pass: Cold: 1.709539ms GPU, 1.730021ms CPU, 0.57s total GPU, 0.60s total wall, 332x 
Pass: Batch: 1.706743ms GPU, 0.57s total GPU, 0.57s total wall, 332x
Run:  [146/171] bench_math [Device=0 Op=pow Method=uFP64_Exact_Pure]
Pass: Cold: 3.499358ms GPU, 3.521163ms CPU, 1.06s total GPU, 1.09s total wall, 302x 
Pass: Batch: 3.495926ms GPU, 1.06s total GPU, 1.06s total wall, 302x
Run:  [147/171] bench_math [Device=0 Op=cbrt Method=uFP64_Exact_Pure]
Pass: Cold: 1.315114ms GPU, 1.334078ms CPU, 0.52s total GPU, 0.56s total wall, 398x 
Pass: Batch: 1.312262ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [148/171] bench_math [Device=0 Op=hypot Method=uFP64_Exact_Pure]
Pass: Cold: 1.382359ms GPU, 1.404305ms CPU, 0.55s total GPU, 0.59s total wall, 400x 
Pass: Batch: 1.379579ms GPU, 0.55s total GPU, 0.55s total wall, 400x
Run:  [149/171] bench_math [Device=0 Op=sinh Method=uFP64_Exact_Pure]
Pass: Cold: 1.385365ms GPU, 1.407194ms CPU, 0.48s total GPU, 0.52s total wall, 350x 
Pass: Batch: 1.382416ms GPU, 0.52s total GPU, 0.52s total wall, 379x
Run:  [150/171] bench_math [Device=0 Op=cosh Method=uFP64_Exact_Pure]
Pass: Cold: 1.337638ms GPU, 1.355506ms CPU, 0.48s total GPU, 0.51s total wall, 356x 
Pass: Batch: 1.334741ms GPU, 0.52s total GPU, 0.52s total wall, 391x
Run:  [151/171] bench_math [Device=0 Op=tanh Method=uFP64_Exact_Pure]
Pass: Cold: 1.840473ms GPU, 1.861546ms CPU, 0.64s total GPU, 0.67s total wall, 346x 
Pass: Batch: 1.837459ms GPU, 0.64s total GPU, 0.64s total wall, 346x
Run:  [152/171] bench_math [Device=0 Op=erfc Method=uFP64_Exact_Pure]
Pass: Cold: 1.636712ms GPU, 1.657463ms CPU, 0.49s total GPU, 0.52s total wall, 302x 
Pass: Batch: 1.633896ms GPU, 0.52s total GPU, 0.52s total wall, 319x
Run:  [153/171] bench_math [Device=0 Op=log Method=uFP64_Fast]
Pass: Cold: 1.295160ms GPU, 1.318385ms CPU, 0.42s total GPU, 0.46s total wall, 328x 
Pass: Batch: 1.291879ms GPU, 0.52s total GPU, 0.52s total wall, 403x
Run:  [154/171] bench_math [Device=0 Op=log2 Method=uFP64_Fast]
Pass: Cold: 1.278384ms GPU, 1.297551ms CPU, 0.41s total GPU, 0.44s total wall, 322x 
Pass: Batch: 1.275085ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [155/171] bench_math [Device=0 Op=log10 Method=uFP64_Fast]
Pass: Cold: 1.333612ms GPU, 1.354809ms CPU, 0.52s total GPU, 0.55s total wall, 388x 
Pass: Batch: 1.330359ms GPU, 0.52s total GPU, 0.52s total wall, 392x
Run:  [156/171] bench_math [Device=0 Op=log1p Method=uFP64_Fast]
Pass: Cold: 1.282079ms GPU, 1.301104ms CPU, 0.42s total GPU, 0.45s total wall, 328x 
Pass: Batch: 1.279528ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [157/171] bench_math [Device=0 Op=exp Method=uFP64_Fast]
Pass: Cold: 1.166397ms GPU, 1.191205ms CPU, 0.58s total GPU, 0.63s total wall, 500x 
Pass: Batch: 1.163489ms GPU, 0.58s total GPU, 0.58s total wall, 500x
Run:  [158/171] bench_math [Device=0 Op=exp2 Method=uFP64_Fast]
Pass: Cold: 1.152088ms GPU, 1.174974ms CPU, 0.38s total GPU, 0.41s total wall, 328x 
Pass: Batch: 1.149185ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [159/171] bench_math [Device=0 Op=expm1 Method=uFP64_Fast]
Pass: Cold: 1.155594ms GPU, 1.175491ms CPU, 0.35s total GPU, 0.38s total wall, 302x 
Pass: Batch: 1.152505ms GPU, 0.52s total GPU, 0.52s total wall, 452x
Run:  [160/171] bench_math [Device=0 Op=sin Method=uFP64_Fast]
Pass: Cold: 1.056672ms GPU, 1.076431ms CPU, 0.43s total GPU, 0.46s total wall, 404x 
Pass: Batch: 1.053682ms GPU, 0.52s total GPU, 0.52s total wall, 494x
Run:  [161/171] bench_math [Device=0 Op=cos Method=uFP64_Fast]
Pass: Cold: 1.032129ms GPU, 1.051192ms CPU, 0.60s total GPU, 0.65s total wall, 580x 
Pass: Batch: 1.029154ms GPU, 0.60s total GPU, 0.60s total wall, 580x
Run:  [162/171] bench_math [Device=0 Op=tan Method=uFP64_Fast]
Pass: Cold: 1.734765ms GPU, 1.756714ms CPU, 1.08s total GPU, 1.13s total wall, 620x 
Pass: Batch: 1.732035ms GPU, 1.07s total GPU, 1.07s total wall, 620x
Run:  [163/171] bench_math [Device=0 Op=atan Method=uFP64_Fast]
Pass: Cold: 1.606302ms GPU, 1.627237ms CPU, 0.50s total GPU, 0.53s total wall, 312x 
Pass: Batch: 1.603210ms GPU, 0.52s total GPU, 0.52s total wall, 326x
Run:  [164/171] bench_math [Device=0 Op=atan2 Method=uFP64_Fast]
Pass: Cold: 1.272083ms GPU, 1.293441ms CPU, 0.42s total GPU, 0.46s total wall, 334x 
Pass: Batch: 1.269097ms GPU, 0.52s total GPU, 0.52s total wall, 411x
Run:  [165/171] bench_math [Device=0 Op=pow Method=uFP64_Fast]
Pass: Cold: 2.984656ms GPU, 3.011409ms CPU, 0.94s total GPU, 0.98s total wall, 316x 
Pass: Batch: 2.980990ms GPU, 0.94s total GPU, 0.94s total wall, 316x
Run:  [166/171] bench_math [Device=0 Op=cbrt Method=uFP64_Fast]
Pass: Cold: 0.907603ms GPU, 0.928871ms CPU, 0.35s total GPU, 0.39s total wall, 390x 
Pass: Batch: 0.904427ms GPU, 0.52s total GPU, 0.52s total wall, 576x
Run:  [167/171] bench_math [Device=0 Op=hypot Method=uFP64_Fast]
Pass: Cold: 0.862137ms GPU, 0.882349ms CPU, 0.30s total GPU, 0.33s total wall, 346x 
Pass: Batch: 0.859192ms GPU, 0.52s total GPU, 0.52s total wall, 605x
Run:  [168/171] bench_math [Device=0 Op=sinh Method=uFP64_Fast]
Pass: Cold: 0.795654ms GPU, 0.815506ms CPU, 0.26s total GPU, 0.29s total wall, 322x 
Pass: Batch: 0.792599ms GPU, 0.52s total GPU, 0.52s total wall, 658x
Run:  [169/171] bench_math [Device=0 Op=cosh Method=uFP64_Fast]
Pass: Cold: 0.834799ms GPU, 0.854452ms CPU, 0.26s total GPU, 0.29s total wall, 308x 
Pass: Batch: 0.831774ms GPU, 0.52s total GPU, 0.52s total wall, 627x
Run:  [170/171] bench_math [Device=0 Op=tanh Method=uFP64_Fast]
Pass: Cold: 1.348103ms GPU, 1.369885ms CPU, 0.52s total GPU, 0.56s total wall, 386x 
Pass: Batch: 1.344952ms GPU, 0.52s total GPU, 0.52s total wall, 389x
Run:  [171/171] bench_math [Device=0 Op=erfc Method=uFP64_Fast]
Pass: Cold: 1.319775ms GPU, 1.340960ms CPU, 0.40s total GPU, 0.43s total wall, 304x 
Pass: Batch: 1.316825ms GPU, 0.52s total GPU, 0.52s total wall, 396x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 5070 Ti

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|           Native_FP64 | 440401920 |    330x |   1.600 ms | 0.20% |   1.582 ms | 0.14% | 278.424G |    332x |   1.580 ms |
|              DF64_48b | 440401920 |    318x | 490.448 us | 1.04% | 473.204 us | 0.80% | 930.681G |   1091x | 470.109 us |
|      CCCL_fp32mp2_mid | 440401920 |    306x | 287.502 us | 1.40% | 270.938 us | 0.81% |   1.625T |   1924x | 268.111 us |
|              TF72_72b | 440401920 |    508x |   1.062 ms | 1.57% |   1.045 ms | 1.59% | 421.547G |    508x |   1.043 ms |
|             uFP64_61b | 440401920 |    306x | 552.030 us | 0.61% | 534.943 us | 0.35% | 823.269G |    964x | 531.775 us |
|        uFP64_DualPipe | 440401920 |    436x | 436.446 us | 1.36% | 418.224 us | 0.39% |   1.053T |   1233x | 415.150 us |
|           uFP64_Exact | 440401920 |    340x | 907.069 us | 0.38% | 889.198 us | 0.23% | 495.280G |    586x | 886.144 us |
|      uFP64_Exact_Pure | 440401920 |    428x | 917.605 us | 0.74% | 896.354 us | 0.21% | 491.326G |    582x | 893.192 us |
|             SoftFloat | 440401920 |    358x |   2.488 ms | 0.28% |   2.469 ms | 0.19% | 178.366G |    358x |   2.467 ms |
|          Mesa_float64 | 440401920 |    316x |   2.590 ms | 0.31% |   2.572 ms | 0.30% | 171.204G |    316x |   2.569 ms |
|  uFP64_Exact_DualPipe | 330301440 |    380x | 478.054 us | 0.42% | 462.008 us | 0.35% | 714.926G |   1124x | 458.919 us |
|             BFP64_58b | 440401920 |    342x |  64.902 us | 7.85% |  47.547 us | 1.78% |   9.262T |  30438x |  44.945 us |
|      CCCL_fp64emu_mid | 440401920 |    314x |   1.294 ms | 0.27% |   1.277 ms | 0.15% | 344.872G |    409x |   1.274 ms |
|     CCCL_fp64emu_high | 440401920 |    376x |   2.195 ms | 0.16% |   2.178 ms | 0.12% | 202.206G |    376x |   2.175 ms |
|  CCCL_fp64emu_unp_mid | 440401920 |    318x |   1.043 ms | 2.00% |   1.022 ms | 0.15% | 431.091G |    509x |   1.019 ms |
| CCCL_fp64emu_unp_high | 440401920 |    378x |   1.482 ms | 0.44% |   1.463 ms | 0.14% | 301.116G |    378x |   1.460 ms |

## bench_mul

### [0] NVIDIA GeForce RTX 5070 Ti

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|           Native_FP64 | 440401920 |    396x |   1.598 ms | 0.21% |   1.580 ms | 0.16% | 278.732G |    396x |   1.578 ms |
|              DF64_48b | 440401920 |    346x | 198.624 us | 0.97% | 182.899 us | 0.55% |   2.408T |   2813x | 179.930 us |
|      CCCL_fp32mp2_mid | 440401920 |    268x | 218.041 us | 1.89% | 201.186 us | 0.45% |   2.189T |   2571x | 198.367 us |
|              TF72_72b | 440401920 |    488x |   1.204 ms | 3.78% |   1.180 ms | 0.56% | 373.211G |    488x |   1.178 ms |
|         TF64_Anchored | 440401920 |    360x | 603.058 us | 0.49% | 586.359 us | 0.31% | 751.078G |    889x | 583.182 us |
|         TF64_DualPipe | 289013760 |    302x | 323.670 us | 0.85% | 307.478 us | 0.33% | 939.949G |   1670x | 304.623 us |
|             uFP64_61b | 440401920 |    460x | 455.942 us | 1.30% | 439.135 us | 0.36% |   1.003T |   1189x | 436.215 us |
|        uFP64_DualPipe | 440401920 |    454x | 424.385 us | 1.96% | 407.227 us | 0.35% |   1.081T |   1267x | 404.081 us |
|           uFP64_Exact | 440401920 |    460x | 977.011 us | 0.52% | 958.961 us | 0.18% | 459.249G |    546x | 955.898 us |
|      uFP64_Exact_Pure | 440401920 |    350x | 975.728 us | 0.23% | 959.107 us | 0.19% | 459.179G |    545x | 956.110 us |
|             SoftFloat | 440401920 |    374x |   2.185 ms | 0.14% |   2.168 ms | 0.12% | 203.109G |    374x |   2.165 ms |
|          Mesa_float64 | 440401920 |    344x |   2.332 ms | 0.98% |   2.314 ms | 0.20% | 190.316G |    344x |   2.311 ms |
|  uFP64_Exact_DualPipe | 330301440 |    306x | 497.645 us | 3.76% | 480.330 us | 0.31% | 687.655G |   1085x | 477.239 us |
|             BFP64_58b | 440401920 |    392x | 377.483 us | 1.59% | 360.161 us | 0.33% |   1.223T |   1439x | 357.322 us |
|        BFP64_DualPipe | 660602880 |    330x | 464.357 us | 0.53% | 447.805 us | 0.38% |   1.475T |   1154x | 444.950 us |
|      CCCL_fp64emu_mid | 440401920 |    358x | 899.697 us | 0.69% | 881.021 us | 0.21% | 499.877G |    593x | 878.086 us |
|     CCCL_fp64emu_high | 440401920 |    308x |   2.120 ms | 0.22% |   2.101 ms | 0.12% | 209.581G |    308x |   2.098 ms |
|  CCCL_fp64emu_unp_mid | 440401920 |    456x | 542.000 us | 0.38% | 525.420 us | 0.28% | 838.190G |    989x | 522.482 us |
| CCCL_fp64emu_unp_high | 440401920 |    366x |   1.023 ms | 1.75% |   1.003 ms | 0.15% | 438.948G |    522x |   1.000 ms |

## bench_fma

### [0] NVIDIA GeForce RTX 5070 Ti

|          Method           |    FMAs    | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------------------|------------|---------|------------|--------|------------|-------|----------|---------|------------|
|               Native_FP64 |  440401920 |    398x |   1.603 ms |  0.70% |   1.580 ms | 0.15% | 278.745G |    398x |   1.577 ms |
|          DF64_Kouya26_48b |  440401920 |    438x | 455.722 us | 24.28% | 410.549 us | 0.58% |   1.073T |   1248x | 407.297 us |
|              DF64_Opt_48b |  440401920 |    376x | 409.338 us |  2.17% | 378.286 us | 1.79% |   1.164T |   1347x | 375.225 us |
|             DF64_Lazy_48b |  440401920 |    402x | 262.665 us |  0.96% | 238.664 us | 0.43% |   1.845T |   6273x | 235.601 us |
|          CCCL_fp32mp2_mid |  440401920 |    322x | 375.256 us |  1.80% | 358.763 us | 1.76% |   1.228T |   1423x | 355.868 us |
|          CCCL_fp32mp2_low |  440401920 |     60x | 342.265 us |  0.70% | 325.598 us | 0.25% |   1.353T |   1592x | 322.631 us |
|          TF72_Kouya26_72b |  440401920 |    308x |   1.723 ms |  0.28% |   1.704 ms | 0.16% | 258.484G |    308x |   1.701 ms |
|                 uFP64_61b |  440401920 |    324x |   1.030 ms |  0.27% |   1.013 ms | 0.22% | 434.788G |    516x |   1.010 ms |
|            uFP64_DualPipe |  550502400 |    318x | 831.063 us |  3.30% | 810.267 us | 0.22% | 679.408G |    645x | 807.090 us |
|               uFP64_Exact |  440401920 |    304x |   1.540 ms |  0.72% |   1.520 ms | 0.18% | 289.668G |    345x |   1.518 ms |
|          uFP64_Exact_Pure |  440401920 |    332x |   1.543 ms |  0.47% |   1.524 ms | 0.16% | 289.056G |    343x |   1.520 ms |
|                 SoftFloat |  440401920 |    406x |   4.083 ms |  0.21% |   4.064 ms | 0.17% | 108.359G |    406x |   4.061 ms |
|      uFP64_Exact_DualPipe |  440401920 |    304x | 822.084 us |  0.27% | 806.130 us | 0.26% | 546.316G |    649x | 802.974 us |
|        BFP64_SplitAcc_58b |  440401920 |    322x | 297.403 us |  3.35% | 280.671 us | 0.35% |   1.569T |   1853x | 277.954 us |
|            BFP64_DualPipe |  990904320 |    332x | 579.529 us |  0.68% | 563.120 us | 0.29% |   1.760T |    926x | 560.051 us |
|            TC_FP64_MMA_S8 |  440401920 |    340x | 187.846 us |  3.73% | 170.912 us | 0.62% |   2.577T |   3020x | 168.339 us |
|             Ozaki2_CRT_S8 | 1761607680 |    308x | 187.643 us |  1.27% | 171.142 us | 0.66% |  10.293T |   2994x | 168.422 us |
|           Ozaki2_DualPipe |  904888320 |    302x | 104.614 us |  5.73% |  88.383 us | 0.84% |  10.238T |  17019x |  85.811 us |
|     TriPipe_TC_BFP_Native | 1101004800 |    318x | 494.944 us |  0.34% | 479.348 us | 0.28% |   2.297T |   1088x | 476.600 us |
|      CCCL_fp64emu_mid_mad |  440401920 |    312x |   2.669 ms |  0.13% |   2.651 ms | 0.11% | 166.097G |    312x |   2.648 ms |
|     CCCL_fp64emu_high_fma |  440401920 |    312x |   4.720 ms |  0.08% |   4.701 ms | 0.05% |  93.689G |    312x |   4.699 ms |
|  CCCL_fp64emu_unp_mid_mad |  440401920 |    342x |   1.495 ms |  0.20% |   1.479 ms | 0.16% | 297.836G |    354x |   1.476 ms |
|  CCCL_fp64emu_unp_mid_fma |  440401920 |    370x |   3.572 ms |  0.09% |   3.554 ms | 0.08% | 123.928G |    370x |   3.550 ms |
| CCCL_fp64emu_unp_high_fma |  440401920 |    554x |   3.573 ms |  0.16% |   3.553 ms | 0.07% | 123.949G |    554x |   3.551 ms |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 5070 Ti

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   div |          Native_FP64 | 110100480 |    426x |   2.966 ms | 0.26% |   2.947 ms | 0.08% |  37.356G |    426x |   2.945 ms |
|  sqrt |          Native_FP64 | 110100480 |    400x |   2.976 ms | 0.12% |   2.959 ms | 0.09% |  37.211G |    400x |   2.956 ms |
| rsqrt |          Native_FP64 | 110100480 |    320x |   2.335 ms | 0.15% |   2.318 ms | 0.12% |  47.508G |    320x |   2.316 ms |
|   div |         DF64_Opt_48b | 110100480 |    326x | 120.909 us | 2.16% | 105.095 us | 0.91% |   1.048T |  14235x | 102.025 us |
|   div |     CCCL_fp32mp2_mid | 110100480 |     58x | 119.799 us | 1.03% | 104.447 us | 0.00% |   1.054T |  14538x | 101.368 us |
|  sqrt |     CCCL_fp32mp2_mid | 110100480 |    372x | 120.002 us | 1.30% | 104.486 us | 0.27% |   1.054T |  14610x | 101.864 us |
| rsqrt |     CCCL_fp32mp2_mid | 110100480 |     10x | 177.674 us | 0.83% | 161.792 us | 0.00% | 680.506G |   3188x | 158.674 us |
|   div |      uFP64_Cubic_60b | 110100480 |    358x | 426.299 us | 0.99% | 408.175 us | 0.41% | 269.738G |   1278x | 405.080 us |
|  sqrt |      uFP64_Cubic_60b | 110100480 |    304x | 302.510 us | 1.05% | 285.899 us | 0.35% | 385.103G |   1809x | 282.929 us |
| rsqrt |      uFP64_Cubic_60b | 110100480 |    318x | 295.822 us | 1.08% | 279.449 us | 0.40% | 393.991G |   1873x | 276.496 us |
|   div |       uFP64_DualPipe |  61931520 |     60x | 224.604 us | 0.46% | 209.099 us | 0.30% | 296.182G |   2449x | 206.182 us |
|   div |          uFP64_Exact | 110100480 |    304x | 568.127 us | 1.75% | 549.187 us | 0.32% | 200.479G |    951x | 546.098 us |
|  sqrt |          uFP64_Exact | 110100480 |    218x | 408.857 us | 0.40% | 393.009 us | 0.26% | 280.147G |   1323x | 390.094 us |
| rsqrt |          uFP64_Exact | 110100480 |    300x | 309.380 us | 0.58% | 293.585 us | 0.35% | 375.021G |   1760x | 290.613 us |
|   div |     uFP64_Exact_Pure | 110100480 |    310x | 571.063 us | 1.53% | 553.627 us | 0.35% | 198.871G |    938x | 550.580 us |
|  sqrt |     uFP64_Exact_Pure | 110100480 |    300x | 409.875 us | 0.81% | 393.235 us | 0.40% | 279.986G |   1313x | 390.121 us |
| rsqrt |     uFP64_Exact_Pure | 110100480 |    302x | 311.748 us | 2.31% | 293.752 us | 0.42% | 374.807G |   1761x | 290.621 us |
|   div |            SoftFloat | 110100480 |    360x |   1.263 ms | 0.52% |   1.244 ms | 0.24% |  88.508G |    421x |   1.241 ms |
|  sqrt |            SoftFloat | 110100480 |    566x | 906.631 us | 0.32% | 890.202 us | 0.20% | 123.680G |    587x | 887.684 us |
|  sqrt |         Mesa_float64 | 110100480 |    380x |   1.663 ms | 0.32% |   1.646 ms | 0.27% |  66.907G |    380x |   1.643 ms |
|   div | uFP64_Exact_DualPipe |  65372160 |    450x | 320.427 us | 0.89% | 304.232 us | 0.47% | 214.876G |   1709x | 301.064 us |
|   div |    CCCL_fp64emu_high | 110100480 |    304x |   1.334 ms | 0.19% |   1.317 ms | 0.16% |  83.568G |    396x |   1.314 ms |
|  sqrt |    CCCL_fp64emu_high | 110100480 |    390x |   1.201 ms | 0.29% |   1.183 ms | 0.15% |  93.034G |    442x |   1.181 ms |
| rsqrt |    CCCL_fp64emu_high | 110100480 |    478x |   2.470 ms | 0.22% |   2.450 ms | 0.12% |  44.932G |    478x |   2.448 ms |
|   div | CCCL_fp64emu_unp_mid | 110100480 |    350x |   1.192 ms | 0.34% |   1.174 ms | 0.15% |  93.791G |    444x |   1.171 ms |
|  sqrt | CCCL_fp64emu_unp_mid | 110100480 |    354x |   1.106 ms | 0.67% |   1.086 ms | 0.17% | 101.350G |    481x |   1.083 ms |
| rsqrt | CCCL_fp64emu_unp_mid | 110100480 |    340x |   2.133 ms | 0.61% |   2.113 ms | 0.13% |  52.108G |    340x |   2.110 ms |

## bench_math

### [0] NVIDIA GeForce RTX 5070 Ti

|  Op   |      Method      |   Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  |
|-------|------------------|----------|---------|------------|-------|------------|-------|---------|---------|------------|
|   log |      Native_FP64 | 55050240 |    508x |   5.783 ms | 0.14% |   5.760 ms | 0.03% |  9.557G |    508x |   5.758 ms |
|  log2 |      Native_FP64 | 55050240 |    342x |   6.178 ms | 0.17% |   6.154 ms | 0.03% |  8.946G |    342x |   6.151 ms |
| log10 |      Native_FP64 | 55050240 |    388x |   6.182 ms | 0.32% |   6.154 ms | 0.18% |  8.945G |    388x |   6.151 ms |
| log1p |      Native_FP64 | 55050240 |    346x |   4.395 ms | 0.16% |   4.372 ms | 0.05% | 12.593G |    346x |   4.369 ms |
|   exp |      Native_FP64 | 55050240 |    354x |   3.168 ms | 0.15% |   3.147 ms | 0.08% | 17.495G |    354x |   3.144 ms |
|  exp2 |      Native_FP64 | 55050240 |    308x |   3.371 ms | 1.37% |   3.343 ms | 0.06% | 16.468G |    308x |   3.340 ms |
| expm1 |      Native_FP64 | 55050240 |    384x |   3.902 ms | 0.12% |   3.882 ms | 0.06% | 14.180G |    384x |   3.880 ms |
|   sin |      Native_FP64 | 55050240 |    342x |   3.903 ms | 2.68% |   3.862 ms | 0.31% | 14.253G |    342x |   3.859 ms |
|   cos |      Native_FP64 | 55050240 |    324x |   3.883 ms | 0.18% |   3.861 ms | 0.07% | 14.259G |    324x |   3.858 ms |
|   tan |      Native_FP64 | 55050240 |    326x |   5.270 ms | 0.07% |   5.251 ms | 0.03% | 10.483G |    326x |   5.249 ms |
|  atan |      Native_FP64 | 55050240 |    308x |   4.909 ms | 0.12% |   4.889 ms | 0.04% | 11.259G |    308x |   4.887 ms |
| atan2 |      Native_FP64 | 55050240 |    404x |   7.138 ms | 0.30% |   7.108 ms | 0.03% |  7.745G |    404x |   7.106 ms |
|   pow |      Native_FP64 | 55050240 |    494x |  16.359 ms | 0.12% |  16.314 ms | 0.06% |  3.374G |    494x |  16.333 ms |
|  cbrt |      Native_FP64 | 55050240 |    636x |   2.659 ms | 0.29% |   2.637 ms | 0.11% | 20.875G |    636x |   2.635 ms |
| hypot |      Native_FP64 | 55050240 |    400x |   2.944 ms | 3.21% |   2.914 ms | 0.10% | 18.893G |    400x |   2.911 ms |
|  sinh |      Native_FP64 | 55050240 |    348x |   1.977 ms | 3.11% |   1.951 ms | 0.13% | 28.211G |    348x |   1.949 ms |
|  cosh |      Native_FP64 | 55050240 |    362x |   4.098 ms | 0.14% |   4.075 ms | 0.06% | 13.511G |    362x |   4.073 ms |
|  tanh |      Native_FP64 | 55050240 |    398x |   2.982 ms | 0.29% |   2.964 ms | 0.09% | 18.574G |    398x |   2.961 ms |
|  erfc |      Native_FP64 | 55050240 |    338x |  12.121 ms | 0.08% |  12.096 ms | 0.02% |  4.551G |    338x |  12.087 ms |
|   log |      uFP64_Exact | 55050240 |    394x |   1.672 ms | 0.33% |   1.653 ms | 0.15% | 33.298G |    394x |   1.650 ms |
|  log2 |      uFP64_Exact | 55050240 |    316x |   1.682 ms | 0.24% |   1.664 ms | 0.14% | 33.083G |    316x |   1.661 ms |
| log10 |      uFP64_Exact | 55050240 |    342x |   1.579 ms | 0.38% |   1.560 ms | 0.15% | 35.278G |    342x |   1.558 ms |
| log1p |      uFP64_Exact | 55050240 |    414x |   1.572 ms | 0.21% |   1.554 ms | 0.13% | 35.427G |    414x |   1.551 ms |
|   exp |      uFP64_Exact | 55050240 |    368x |   1.403 ms | 1.19% |   1.380 ms | 0.16% | 39.902G |    379x |   1.377 ms |
|  exp2 |      uFP64_Exact | 55050240 |    328x |   1.335 ms | 3.03% |   1.312 ms | 0.16% | 41.962G |    399x |   1.309 ms |
| expm1 |      uFP64_Exact | 55050240 |    390x |   1.372 ms | 0.48% |   1.355 ms | 0.15% | 40.639G |    390x |   1.352 ms |
|   sin |      uFP64_Exact | 55050240 |    700x |   1.402 ms | 0.31% |   1.383 ms | 0.14% | 39.804G |    700x |   1.380 ms |
|   cos |      uFP64_Exact | 55050240 |    456x |   1.378 ms | 0.33% |   1.359 ms | 0.14% | 40.522G |    456x |   1.356 ms |
|   tan |      uFP64_Exact | 55050240 |    330x |   2.106 ms | 0.19% |   2.087 ms | 0.11% | 26.373G |    330x |   2.085 ms |
|  atan |      uFP64_Exact | 55050240 |    430x |   1.919 ms | 0.20% |   1.901 ms | 0.13% | 28.954G |    430x |   1.898 ms |
| atan2 |      uFP64_Exact | 55050240 |    350x |   1.554 ms | 0.28% |   1.535 ms | 0.14% | 35.855G |    350x |   1.532 ms |
|   pow |      uFP64_Exact | 55050240 |    342x |   3.241 ms | 0.17% |   3.220 ms | 0.08% | 17.097G |    342x |   3.218 ms |
|  cbrt |      uFP64_Exact | 55050240 |    384x |   1.183 ms | 4.03% |   1.162 ms | 0.16% | 47.371G |    449x |   1.159 ms |
| hypot |      uFP64_Exact | 55050240 |    484x |   1.079 ms | 0.29% |   1.061 ms | 0.16% | 51.876G |    494x |   1.058 ms |
|  sinh |      uFP64_Exact | 55050240 |    602x |   1.170 ms | 0.35% |   1.152 ms | 0.15% | 47.803G |    602x |   1.149 ms |
|  cosh |      uFP64_Exact | 55050240 |    382x |   1.168 ms | 0.85% |   1.149 ms | 0.17% | 47.899G |    455x |   1.146 ms |
|  tanh |      uFP64_Exact | 55050240 |    316x |   1.667 ms | 0.25% |   1.648 ms | 0.13% | 33.407G |    319x |   1.645 ms |
|  erfc |      uFP64_Exact | 55050240 |    302x |   1.479 ms | 0.32% |   1.461 ms | 0.15% | 37.682G |    358x |   1.458 ms |
|   log | uFP64_Exact_Pure | 55050240 |    304x |   2.123 ms | 0.53% |   2.101 ms | 0.42% | 26.196G |    304x |   2.098 ms |
|  log2 | uFP64_Exact_Pure | 55050240 |    446x |   2.176 ms | 0.97% |   2.154 ms | 0.12% | 25.559G |    446x |   2.150 ms |
| log10 | uFP64_Exact_Pure | 55050240 |    360x |   1.804 ms | 0.28% |   1.786 ms | 0.14% | 30.829G |    360x |   1.782 ms |
| log1p | uFP64_Exact_Pure | 55050240 |    372x |   1.977 ms | 0.21% |   1.958 ms | 0.12% | 28.112G |    372x |   1.955 ms |
|   exp | uFP64_Exact_Pure | 55050240 |    402x |   1.782 ms | 0.26% |   1.763 ms | 0.13% | 31.218G |    402x |   1.760 ms |
|  exp2 | uFP64_Exact_Pure | 55050240 |    468x |   1.583 ms | 0.31% |   1.564 ms | 0.14% | 35.209G |    468x |   1.561 ms |
| expm1 | uFP64_Exact_Pure | 55050240 |    350x |   1.677 ms | 0.21% |   1.659 ms | 0.14% | 33.175G |    350x |   1.657 ms |
|   sin | uFP64_Exact_Pure | 55050240 |    304x |   1.578 ms | 0.57% |   1.558 ms | 0.15% | 35.338G |    336x |   1.555 ms |
|   cos | uFP64_Exact_Pure | 55050240 |    334x |   1.524 ms | 1.00% |   1.504 ms | 0.16% | 36.613G |    347x |   1.500 ms |
|   tan | uFP64_Exact_Pure | 55050240 |    350x |   2.345 ms | 0.16% |   2.327 ms | 0.11% | 23.661G |    350x |   2.324 ms |
|  atan | uFP64_Exact_Pure | 55050240 |    302x |   2.090 ms | 0.24% |   2.071 ms | 0.11% | 26.588G |    302x |   2.068 ms |
| atan2 | uFP64_Exact_Pure | 55050240 |    332x |   1.730 ms | 0.46% |   1.710 ms | 0.13% | 32.202G |    332x |   1.707 ms |
|   pow | uFP64_Exact_Pure | 55050240 |    302x |   3.521 ms | 0.16% |   3.499 ms | 0.06% | 15.732G |    302x |   3.496 ms |
|  cbrt | uFP64_Exact_Pure | 55050240 |    398x |   1.334 ms | 0.34% |   1.315 ms | 0.15% | 41.860G |    399x |   1.312 ms |
| hypot | uFP64_Exact_Pure | 55050240 |    400x |   1.404 ms | 1.78% |   1.382 ms | 0.15% | 39.823G |    400x |   1.380 ms |
|  sinh | uFP64_Exact_Pure | 55050240 |    350x |   1.407 ms | 1.96% |   1.385 ms | 0.15% | 39.737G |    379x |   1.382 ms |
|  cosh | uFP64_Exact_Pure | 55050240 |    356x |   1.356 ms | 0.28% |   1.338 ms | 0.17% | 41.155G |    391x |   1.335 ms |
|  tanh | uFP64_Exact_Pure | 55050240 |    346x |   1.862 ms | 0.42% |   1.840 ms | 0.14% | 29.911G |    346x |   1.837 ms |
|  erfc | uFP64_Exact_Pure | 55050240 |    302x |   1.657 ms | 0.31% |   1.637 ms | 0.14% | 33.635G |    319x |   1.634 ms |
|   log |       uFP64_Fast | 55050240 |    328x |   1.318 ms | 1.61% |   1.295 ms | 0.18% | 42.505G |    403x |   1.292 ms |
|  log2 |       uFP64_Fast | 55050240 |    322x |   1.298 ms | 0.39% |   1.278 ms | 0.18% | 43.062G |    410x |   1.275 ms |
| log10 |       uFP64_Fast | 55050240 |    388x |   1.355 ms | 0.42% |   1.334 ms | 0.17% | 41.279G |    392x |   1.330 ms |
| log1p |       uFP64_Fast | 55050240 |    328x |   1.301 ms | 0.32% |   1.282 ms | 0.14% | 42.938G |    408x |   1.280 ms |
|   exp |       uFP64_Fast | 55050240 |    500x |   1.191 ms | 4.38% |   1.166 ms | 0.14% | 47.197G |    500x |   1.163 ms |
|  exp2 |       uFP64_Fast | 55050240 |    328x |   1.175 ms | 1.17% |   1.152 ms | 0.14% | 47.783G |    454x |   1.149 ms |
| expm1 |       uFP64_Fast | 55050240 |    302x |   1.175 ms | 0.62% |   1.156 ms | 0.16% | 47.638G |    452x |   1.153 ms |
|   sin |       uFP64_Fast | 55050240 |    404x |   1.076 ms | 0.43% |   1.057 ms | 0.13% | 52.098G |    494x |   1.054 ms |
|   cos |       uFP64_Fast | 55050240 |    580x |   1.051 ms | 0.39% |   1.032 ms | 0.16% | 53.337G |    580x |   1.029 ms |
|   tan |       uFP64_Fast | 55050240 |    620x |   1.757 ms | 0.88% |   1.735 ms | 0.13% | 31.734G |    620x |   1.732 ms |
|  atan |       uFP64_Fast | 55050240 |    312x |   1.627 ms | 0.32% |   1.606 ms | 0.14% | 34.271G |    326x |   1.603 ms |
| atan2 |       uFP64_Fast | 55050240 |    334x |   1.293 ms | 0.44% |   1.272 ms | 0.15% | 43.276G |    411x |   1.269 ms |
|   pow |       uFP64_Fast | 55050240 |    316x |   3.011 ms | 0.24% |   2.985 ms | 0.09% | 18.444G |    316x |   2.981 ms |
|  cbrt |       uFP64_Fast | 55050240 |    390x | 928.871 us | 0.83% | 907.603 us | 0.19% | 60.655G |    576x | 904.427 us |
| hypot |       uFP64_Fast | 55050240 |    346x | 882.349 us | 0.70% | 862.137 us | 0.18% | 63.853G |    605x | 859.192 us |
|  sinh |       uFP64_Fast | 55050240 |    322x | 815.506 us | 0.97% | 795.654 us | 0.18% | 69.189G |    658x | 792.599 us |
|  cosh |       uFP64_Fast | 55050240 |    308x | 854.452 us | 0.58% | 834.799 us | 0.17% | 65.944G |    627x | 831.774 us |
|  tanh |       uFP64_Fast | 55050240 |    386x |   1.370 ms | 0.51% |   1.348 ms | 0.16% | 40.835G |    389x |   1.345 ms |
|  erfc |       uFP64_Fast | 55050240 |    304x |   1.341 ms | 0.46% |   1.320 ms | 0.15% | 41.712G |    396x |   1.317 ms |
