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
Run:  [1/527] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.406430ms GPU, 2.421248ms CPU, 0.84s total GPU, 0.87s total wall, 348x 
Pass: Batch: 2.404390ms GPU, 0.84s total GPU, 0.84s total wall, 348x
Run:  [2/527] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.488664ms GPU, 0.503388ms CPU, 0.39s total GPU, 0.47s total wall, 794x 
Pass: Batch: 0.484232ms GPU, 0.52s total GPU, 0.52s total wall, 1071x
Run:  [3/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.006666ms GPU, 1.021373ms CPU, 0.66s total GPU, 0.72s total wall, 652x 
Pass: Batch: 1.001646ms GPU, 0.65s total GPU, 0.65s total wall, 652x
Run:  [4/527] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.256856ms GPU, 1.271588ms CPU, 0.55s total GPU, 0.59s total wall, 434x 
Pass: Batch: 1.252803ms GPU, 0.54s total GPU, 0.54s total wall, 434x
Run:  [5/527] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.047103ms GPU, 0.062161ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.044245ms GPU, 1.44s total GPU, 1.44s total wall, 32460x
Run:  [6/527] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.946382ms GPU, 0.961213ms CPU, 0.29s total GPU, 0.32s total wall, 304x 
Pass: Batch: 0.942915ms GPU, 0.52s total GPU, 0.52s total wall, 552x
Run:  [7/527] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268431ms GPU, 0.283103ms CPU, 0.08s total GPU, 0.11s total wall, 304x 
Pass: Batch: 0.265395ms GPU, 0.52s total GPU, 0.52s total wall, 1946x
Run:  [8/527] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.553597ms GPU, 1.568356ms CPU, 0.50s total GPU, 0.53s total wall, 322x 
Pass: Batch: 1.551415ms GPU, 0.52s total GPU, 0.52s total wall, 338x
Run:  [9/527] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.040741ms GPU, 1.058145ms CPU, 0.33s total GPU, 0.36s total wall, 316x 
Pass: Batch: 1.041357ms GPU, 0.52s total GPU, 0.52s total wall, 503x
Run:  [10/527] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.468881ms GPU, 0.483604ms CPU, 0.14s total GPU, 0.18s total wall, 308x 
Pass: Batch: 0.466496ms GPU, 0.52s total GPU, 0.52s total wall, 1112x
Run:  [11/527] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.529901ms GPU, 0.544474ms CPU, 0.18s total GPU, 0.22s total wall, 348x 
Pass: Batch: 0.525601ms GPU, 0.52s total GPU, 0.52s total wall, 989x
Run:  [12/527] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.412740ms GPU, 0.427569ms CPU, 0.12s total GPU, 0.16s total wall, 302x 
Pass: Batch: 0.408061ms GPU, 0.52s total GPU, 0.52s total wall, 1265x
Run:  [13/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.439761ms GPU, 1.454424ms CPU, 0.45s total GPU, 0.49s total wall, 316x 
Pass: Batch: 1.435502ms GPU, 0.52s total GPU, 0.52s total wall, 364x
Run:  [14/527] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.947099ms GPU, 0.961740ms CPU, 0.41s total GPU, 0.45s total wall, 428x 
Pass: Batch: 0.944464ms GPU, 0.52s total GPU, 0.52s total wall, 554x
Run:  [15/527] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.143142ms GPU, 2.157948ms CPU, 0.76s total GPU, 0.80s total wall, 354x 
Pass: Batch: 2.138534ms GPU, 0.76s total GPU, 0.76s total wall, 354x
Run:  [16/527] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.536832ms GPU, 2.551478ms CPU, 0.93s total GPU, 0.97s total wall, 366x 
Pass: Batch: 2.536062ms GPU, 0.93s total GPU, 0.93s total wall, 366x
Run:  [17/527] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.430396ms GPU, 0.445047ms CPU, 0.14s total GPU, 0.18s total wall, 328x 
Pass: Batch: 0.425745ms GPU, 0.52s total GPU, 0.52s total wall, 1214x
Run:  [18/527] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.578921ms GPU, 0.593540ms CPU, 0.18s total GPU, 0.21s total wall, 308x 
Pass: Batch: 0.573663ms GPU, 0.52s total GPU, 0.52s total wall, 901x
Run:  [19/527] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.858601ms GPU, 0.873395ms CPU, 0.44s total GPU, 0.49s total wall, 510x 
Pass: Batch: 0.854664ms GPU, 0.52s total GPU, 0.52s total wall, 610x
Run:  [20/527] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 2.134360ms GPU, 2.149061ms CPU, 0.90s total GPU, 0.95s total wall, 424x 
Pass: Batch: 2.131548ms GPU, 0.90s total GPU, 0.90s total wall, 424x
Run:  [21/527] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.553654ms GPU, 1.568160ms CPU, 0.66s total GPU, 0.70s total wall, 424x 
Pass: Batch: 1.551568ms GPU, 0.66s total GPU, 0.66s total wall, 424x
Run:  [22/527] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.305178ms GPU, 0.319752ms CPU, 0.10s total GPU, 0.13s total wall, 314x 
Pass: Batch: 0.299665ms GPU, 0.51s total GPU, 0.51s total wall, 1705x
Run:  [23/527] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.166359ms GPU, 1.180957ms CPU, 0.38s total GPU, 0.41s total wall, 326x 
Pass: Batch: 1.167990ms GPU, 0.53s total GPU, 0.53s total wall, 450x
Run:  [24/527] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.199177ms GPU, 0.213800ms CPU, 0.06s total GPU, 0.09s total wall, 292x 
Pass: Batch: 0.195912ms GPU, 0.51s total GPU, 0.51s total wall, 2597x
Run:  [25/527] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.356352ms GPU, 0.371528ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.352407ms GPU, 0.52s total GPU, 0.52s total wall, 1464x
Run:  [26/527] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.401111ms GPU, 0.415705ms CPU, 0.13s total GPU, 0.17s total wall, 334x 
Pass: Batch: 0.397827ms GPU, 0.52s total GPU, 0.52s total wall, 1307x
Run:  [27/527] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.068480ms GPU, 2.083745ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 2.063775ms GPU, 0.52s total GPU, 0.52s total wall, 254x
Run:  [28/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.988975ms GPU, 1.003670ms CPU, 0.31s total GPU, 0.34s total wall, 314x 
Pass: Batch: 0.984081ms GPU, 0.52s total GPU, 0.52s total wall, 531x
Run:  [29/527] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.278411ms GPU, 2.293155ms CPU, 0.91s total GPU, 0.95s total wall, 400x 
Pass: Batch: 2.276843ms GPU, 0.91s total GPU, 0.91s total wall, 400x
Run:  [30/527] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.855047ms GPU, 0.869650ms CPU, 0.33s total GPU, 0.37s total wall, 386x 
Pass: Batch: 0.851706ms GPU, 0.52s total GPU, 0.52s total wall, 613x
Run:  [31/527] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.180982ms GPU, 0.195523ms CPU, 0.06s total GPU, 0.10s total wall, 352x 
Pass: Batch: 0.177657ms GPU, 0.51s total GPU, 0.51s total wall, 2863x
Run:  [32/527] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.405026ms GPU, 0.419532ms CPU, 0.13s total GPU, 0.16s total wall, 324x 
Pass: Batch: 0.400710ms GPU, 0.52s total GPU, 0.52s total wall, 1293x
Run:  [33/527] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.440320ms GPU, 0.455334ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.437379ms GPU, 0.52s total GPU, 0.52s total wall, 1184x
Run:  [34/527] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.867915ms GPU, 0.882570ms CPU, 0.38s total GPU, 0.43s total wall, 438x 
Pass: Batch: 0.863559ms GPU, 0.52s total GPU, 0.52s total wall, 602x
Run:  [35/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.518592ms GPU, 0.533216ms CPU, 0.19s total GPU, 0.22s total wall, 358x 
Pass: Batch: 0.514064ms GPU, 0.52s total GPU, 0.52s total wall, 1010x
Run:  [36/527] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.360636ms GPU, 0.375243ms CPU, 0.14s total GPU, 0.18s total wall, 392x 
Pass: Batch: 0.357204ms GPU, 0.51s total GPU, 0.51s total wall, 1436x
Run:  [37/527] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.795420ms GPU, 0.810048ms CPU, 0.33s total GPU, 0.38s total wall, 420x 
Pass: Batch: 0.791111ms GPU, 0.52s total GPU, 0.52s total wall, 659x
Run:  [38/527] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.322419ms GPU, 0.337015ms CPU, 0.11s total GPU, 0.15s total wall, 342x 
Pass: Batch: 0.317418ms GPU, 0.51s total GPU, 0.51s total wall, 1618x
Run:  [39/527] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.236850ms GPU, 0.251436ms CPU, 0.10s total GPU, 0.14s total wall, 418x 
Pass: Batch: 0.231828ms GPU, 0.51s total GPU, 0.51s total wall, 2179x
Run:  [40/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.496107ms GPU, 3.510887ms CPU, 1.18s total GPU, 1.22s total wall, 338x 
Pass: Batch: 3.492491ms GPU, 1.18s total GPU, 1.18s total wall, 338x
Run:  [41/527] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.336688ms GPU, 1.351240ms CPU, 0.41s total GPU, 0.44s total wall, 304x 
Pass: Batch: 1.333331ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [42/527] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.555316ms GPU, 0.569919ms CPU, 0.20s total GPU, 0.23s total wall, 356x 
Pass: Batch: 0.551276ms GPU, 0.52s total GPU, 0.52s total wall, 937x
Run:  [43/527] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.473088ms GPU, 0.487884ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.471330ms GPU, 0.52s total GPU, 0.52s total wall, 1109x
Run:  [44/527] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.355466ms GPU, 1.370000ms CPU, 0.45s total GPU, 0.48s total wall, 332x 
Pass: Batch: 1.351749ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [45/527] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.276528ms GPU, 0.291097ms CPU, 0.09s total GPU, 0.12s total wall, 318x 
Pass: Batch: 0.273748ms GPU, 0.52s total GPU, 0.52s total wall, 1892x
Run:  [46/527] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.087945ms GPU, 0.102580ms CPU, 0.03s total GPU, 0.08s total wall, 392x 
Pass: Batch: 0.084598ms GPU, 0.50s total GPU, 0.50s total wall, 5926x
Run:  [47/527] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.678734ms GPU, 1.693235ms CPU, 0.51s total GPU, 0.54s total wall, 304x 
Pass: Batch: 1.673029ms GPU, 0.52s total GPU, 0.52s total wall, 312x
Run:  [48/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.496149ms GPU, 3.510797ms CPU, 1.39s total GPU, 1.43s total wall, 398x 
Pass: Batch: 3.492650ms GPU, 1.39s total GPU, 1.39s total wall, 398x
Run:  [49/527] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.970453ms GPU, 3.985077ms CPU, 1.57s total GPU, 1.61s total wall, 396x 
Pass: Batch: 3.969466ms GPU, 1.57s total GPU, 1.57s total wall, 396x
Run:  [50/527] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.406318ms GPU, 0.420987ms CPU, 0.13s total GPU, 0.17s total wall, 324x 
Pass: Batch: 0.403827ms GPU, 0.52s total GPU, 0.52s total wall, 1285x
Run:  [51/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.455696ms GPU, 1.470235ms CPU, 0.55s total GPU, 0.59s total wall, 380x 
Pass: Batch: 1.451310ms GPU, 0.55s total GPU, 0.55s total wall, 380x
Run:  [52/527] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.931306ms GPU, 0.945860ms CPU, 0.40s total GPU, 0.45s total wall, 432x 
Pass: Batch: 0.927947ms GPU, 0.52s total GPU, 0.52s total wall, 564x
Run:  [53/527] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.792705ms GPU, 0.807289ms CPU, 0.33s total GPU, 0.37s total wall, 418x 
Pass: Batch: 0.787846ms GPU, 0.52s total GPU, 0.52s total wall, 659x
Run:  [54/527] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.553604ms GPU, 1.568202ms CPU, 0.47s total GPU, 0.50s total wall, 300x 
Pass: Batch: 1.551469ms GPU, 0.52s total GPU, 0.52s total wall, 338x
Run:  [55/527] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.607958ms GPU, 2.622524ms CPU, 0.87s total GPU, 0.91s total wall, 334x 
Pass: Batch: 2.603689ms GPU, 0.87s total GPU, 0.87s total wall, 334x
Run:  [56/527] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.168344ms GPU, 0.182901ms CPU, 0.08s total GPU, 0.13s total wall, 496x 
Pass: Batch: 0.165952ms GPU, 0.51s total GPU, 0.51s total wall, 3086x
Run:  [57/527] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.168134ms GPU, 0.182704ms CPU, 0.06s total GPU, 0.10s total wall, 362x 
Pass: Batch: 0.165790ms GPU, 0.51s total GPU, 0.51s total wall, 3088x
Run:  [58/527] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.624258ms GPU, 4.638896ms CPU, 1.47s total GPU, 1.50s total wall, 318x 
Pass: Batch: 4.620064ms GPU, 1.47s total GPU, 1.47s total wall, 318x
Run:  [59/527] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.379425ms GPU, 0.393943ms CPU, 0.19s total GPU, 0.24s total wall, 498x 
Pass: Batch: 0.375957ms GPU, 0.52s total GPU, 0.52s total wall, 1372x
Run:  [60/527] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.222952ms GPU, 1.237532ms CPU, 0.39s total GPU, 0.42s total wall, 320x 
Pass: Batch: 1.220369ms GPU, 0.52s total GPU, 0.52s total wall, 429x
Run:  [61/527] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.878176ms GPU, 0.892786ms CPU, 0.30s total GPU, 0.33s total wall, 336x 
Pass: Batch: 0.874350ms GPU, 0.52s total GPU, 0.52s total wall, 597x
Run:  [62/527] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [63/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.416301ms GPU, 0.430936ms CPU, 0.17s total GPU, 0.21s total wall, 408x 
Pass: Batch: 0.411329ms GPU, 0.52s total GPU, 0.52s total wall, 1253x
Run:  [64/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.305276ms GPU, 0.319833ms CPU, 0.21s total GPU, 0.28s total wall, 692x 
Pass: Batch: 0.301472ms GPU, 0.52s total GPU, 0.52s total wall, 1710x
Run:  [65/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.286670ms GPU, 0.301256ms CPU, 0.10s total GPU, 0.14s total wall, 360x 
Pass: Batch: 0.282418ms GPU, 0.51s total GPU, 0.51s total wall, 1821x
Run:  [66/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.105976ms GPU, 0.120526ms CPU, 0.04s total GPU, 0.08s total wall, 398x 
Pass: Batch: 0.099918ms GPU, 1.46s total GPU, 1.46s total wall, 14583x
Run:  [67/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.229376ms GPU, 0.244423ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.225352ms GPU, 0.51s total GPU, 0.51s total wall, 2283x
Run:  [68/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.222546ms GPU, 0.237042ms CPU, 0.07s total GPU, 0.10s total wall, 306x 
Pass: Batch: 0.218473ms GPU, 0.51s total GPU, 0.51s total wall, 2330x
Run:  [69/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.298512ms GPU, 1.313125ms CPU, 0.39s total GPU, 0.42s total wall, 300x 
Pass: Batch: 1.296789ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [70/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.166588ms GPU, 1.181218ms CPU, 0.42s total GPU, 0.46s total wall, 362x 
Pass: Batch: 1.162745ms GPU, 0.52s total GPU, 0.52s total wall, 450x
Run:  [71/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.418345ms GPU, 2.432894ms CPU, 0.95s total GPU, 0.99s total wall, 392x 
Pass: Batch: 2.415927ms GPU, 0.95s total GPU, 0.95s total wall, 392x
Run:  [72/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.302000ms GPU, 0.316548ms CPU, 0.21s total GPU, 0.29s total wall, 706x 
Pass: Batch: 0.297748ms GPU, 0.51s total GPU, 0.51s total wall, 1725x
Run:  [73/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [74/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [75/527] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.106496ms GPU, 0.121355ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.100528ms GPU, 1.44s total GPU, 1.44s total wall, 14295x
Run:  [76/527] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [77/527] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [78/527] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000778ms GPU, 0.014055ms CPU, 0.00s total GPU, 0.04s total wall, 428x 
Pass: Batch: 0.000029ms GPU, 0.50s total GPU, 0.50s total wall, 17432666x
Skip: N/A
Run:  [79/527] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.612827ms GPU, 1.627377ms CPU, 0.53s total GPU, 0.56s total wall, 326x 
Pass: Batch: 1.611261ms GPU, 0.53s total GPU, 0.53s total wall, 326x
Run:  [80/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [81/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.217319ms GPU, 0.231840ms CPU, 0.11s total GPU, 0.17s total wall, 526x 
Pass: Batch: 0.212000ms GPU, 0.50s total GPU, 0.50s total wall, 2364x
Run:  [82/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.155072ms GPU, 1.170346ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.153076ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [85/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.069551ms GPU, 1.084132ms CPU, 0.37s total GPU, 0.40s total wall, 342x 
Pass: Batch: 1.066103ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [86/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.079182ms GPU, 2.093842ms CPU, 0.67s total GPU, 0.71s total wall, 324x 
Pass: Batch: 2.076255ms GPU, 0.67s total GPU, 0.67s total wall, 324x
Run:  [87/527] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.899452ms GPU, 2.914008ms CPU, 0.94s total GPU, 0.97s total wall, 324x 
Pass: Batch: 2.897231ms GPU, 0.94s total GPU, 0.94s total wall, 324x
Run:  [88/527] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.910907ms GPU, 2.925467ms CPU, 0.98s total GPU, 1.01s total wall, 336x 
Pass: Batch: 2.908635ms GPU, 0.98s total GPU, 0.98s total wall, 336x
Run:  [89/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.877944ms GPU, 1.892427ms CPU, 0.58s total GPU, 0.61s total wall, 310x 
Pass: Batch: 1.875985ms GPU, 0.58s total GPU, 0.58s total wall, 310x
Run:  [90/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.550479ms GPU, 0.565092ms CPU, 0.17s total GPU, 0.21s total wall, 314x 
Pass: Batch: 0.546289ms GPU, 0.52s total GPU, 0.52s total wall, 952x
Run:  [91/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.406480ms GPU, 0.421141ms CPU, 0.12s total GPU, 0.15s total wall, 302x 
Pass: Batch: 0.402422ms GPU, 0.52s total GPU, 0.52s total wall, 1285x
Run:  [92/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.300857ms GPU, 0.315358ms CPU, 0.11s total GPU, 0.15s total wall, 366x 
Pass: Batch: 0.296875ms GPU, 0.51s total GPU, 0.51s total wall, 1727x
Run:  [93/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.547632ms GPU, 0.562321ms CPU, 0.16s total GPU, 0.20s total wall, 300x 
Pass: Batch: 0.543463ms GPU, 0.52s total GPU, 0.52s total wall, 956x
Run:  [94/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.406483ms GPU, 0.421058ms CPU, 0.12s total GPU, 0.15s total wall, 300x 
Pass: Batch: 0.402426ms GPU, 0.52s total GPU, 0.52s total wall, 1280x
Run:  [95/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.300807ms GPU, 0.315363ms CPU, 0.13s total GPU, 0.17s total wall, 418x 
Pass: Batch: 0.296858ms GPU, 0.51s total GPU, 0.51s total wall, 1724x
Run:  [96/527] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.650766ms GPU, 5.665410ms CPU, 1.99s total GPU, 2.03s total wall, 352x 
Pass: Batch: 5.648070ms GPU, 1.99s total GPU, 1.99s total wall, 352x
Run:  [97/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.041295ms GPU, 6.055908ms CPU, 1.90s total GPU, 1.93s total wall, 314x 
Pass: Batch: 6.038834ms GPU, 1.90s total GPU, 1.90s total wall, 314x
Run:  [98/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.041388ms GPU, 6.057741ms CPU, 2.71s total GPU, 2.75s total wall, 448x 
Pass: Batch: 6.038837ms GPU, 2.71s total GPU, 2.71s total wall, 448x
Run:  [99/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.905580ms GPU, 9.921836ms CPU, 3.29s total GPU, 3.32s total wall, 332x 
Pass: Batch: 9.902167ms GPU, 3.29s total GPU, 3.29s total wall, 332x
Run:  [100/527] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.083634ms GPU, 3.099962ms CPU, 1.29s total GPU, 1.33s total wall, 418x 
Pass: Batch: 3.081020ms GPU, 1.29s total GPU, 1.29s total wall, 418x
Run:  [101/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.276775ms GPU, 3.293044ms CPU, 1.45s total GPU, 1.50s total wall, 442x 
Pass: Batch: 3.274168ms GPU, 1.45s total GPU, 1.45s total wall, 442x
Run:  [102/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.468769ms GPU, 3.485005ms CPU, 1.19s total GPU, 1.22s total wall, 342x 
Pass: Batch: 3.466273ms GPU, 1.19s total GPU, 1.19s total wall, 342x
Run:  [103/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.806922ms GPU, 3.823136ms CPU, 1.15s total GPU, 1.18s total wall, 302x 
Pass: Batch: 3.804248ms GPU, 1.15s total GPU, 1.15s total wall, 302x
Run:  [104/527] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.752988ms GPU, 3.769152ms CPU, 1.20s total GPU, 1.23s total wall, 320x 
Pass: Batch: 3.751162ms GPU, 1.20s total GPU, 1.20s total wall, 320x
Run:  [105/527] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.753447ms GPU, 3.769735ms CPU, 1.31s total GPU, 1.34s total wall, 348x 
Pass: Batch: 3.750597ms GPU, 1.31s total GPU, 1.31s total wall, 348x
Run:  [106/527] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.160800ms GPU, 5.176957ms CPU, 1.80s total GPU, 1.83s total wall, 348x 
Pass: Batch: 5.158150ms GPU, 1.80s total GPU, 1.80s total wall, 348x
Run:  [107/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.962162ms GPU, 4.978346ms CPU, 1.64s total GPU, 1.67s total wall, 330x 
Pass: Batch: 4.959843ms GPU, 1.64s total GPU, 1.64s total wall, 330x
Run:  [108/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.579251ms GPU, 3.595495ms CPU, 1.59s total GPU, 1.64s total wall, 444x 
Pass: Batch: 3.576606ms GPU, 1.59s total GPU, 1.59s total wall, 444x
Run:  [109/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.213698ms GPU, 3.229840ms CPU, 1.39s total GPU, 1.44s total wall, 434x 
Pass: Batch: 3.211283ms GPU, 1.39s total GPU, 1.39s total wall, 434x
Run:  [110/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.157284ms GPU, 5.173576ms CPU, 1.59s total GPU, 1.62s total wall, 308x 
Pass: Batch: 5.154892ms GPU, 1.59s total GPU, 1.59s total wall, 308x
Run:  [111/527] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.798418ms GPU, 4.814626ms CPU, 2.14s total GPU, 2.19s total wall, 446x 
Pass: Batch: 4.795638ms GPU, 2.14s total GPU, 2.14s total wall, 446x
Run:  [112/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.981041ms GPU, 6.997314ms CPU, 2.49s total GPU, 2.52s total wall, 356x 
Pass: Batch: 6.977953ms GPU, 2.48s total GPU, 2.48s total wall, 356x
Run:  [113/527] bench_math [Device=0 Op=asin Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.129405ms GPU, 8.145627ms CPU, 2.59s total GPU, 2.62s total wall, 318x 
Pass: Batch: 8.127672ms GPU, 2.58s total GPU, 2.58s total wall, 318x
Run:  [114/527] bench_math [Device=0 Op=acos Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.886361ms GPU, 8.902636ms CPU, 4.50s total GPU, 4.55s total wall, 506x 
Pass: Batch: 8.883908ms GPU, 4.50s total GPU, 4.50s total wall, 506x
Run:  [115/527] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.034196ms GPU, 16.050462ms CPU, 6.99s total GPU, 7.04s total wall, 436x 
Pass: Batch: 16.031232ms GPU, 6.99s total GPU, 6.99s total wall, 436x
Run:  [116/527] bench_math [Device=0 Op=powi Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.232114ms GPU, 16.248635ms CPU, 7.66s total GPU, 7.71s total wall, 472x 
Pass: Batch: 16.231122ms GPU, 7.66s total GPU, 7.66s total wall, 472x
Run:  [117/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.580058ms GPU, 2.596307ms CPU, 0.81s total GPU, 0.84s total wall, 314x 
Pass: Batch: 2.577157ms GPU, 0.81s total GPU, 0.81s total wall, 314x
Run:  [118/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.148175ms GPU, 3.164433ms CPU, 1.25s total GPU, 1.30s total wall, 398x 
Pass: Batch: 3.146011ms GPU, 1.25s total GPU, 1.25s total wall, 398x
Run:  [119/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.851798ms GPU, 2.867963ms CPU, 1.28s total GPU, 1.33s total wall, 450x 
Pass: Batch: 2.849112ms GPU, 1.28s total GPU, 1.28s total wall, 450x
Run:  [120/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.263601ms GPU, 2.279707ms CPU, 0.81s total GPU, 0.85s total wall, 358x 
Pass: Batch: 2.261227ms GPU, 0.81s total GPU, 0.81s total wall, 358x
Run:  [121/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.195770ms GPU, 4.212120ms CPU, 1.56s total GPU, 1.60s total wall, 372x 
Pass: Batch: 4.193619ms GPU, 1.56s total GPU, 1.56s total wall, 372x
Run:  [122/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.956694ms GPU, 4.972941ms CPU, 2.83s total GPU, 2.89s total wall, 570x 
Pass: Batch: 4.954121ms GPU, 2.82s total GPU, 2.82s total wall, 570x
Run:  [123/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.219003ms GPU, 4.235228ms CPU, 1.82s total GPU, 1.87s total wall, 432x 
Pass: Batch: 4.216394ms GPU, 1.82s total GPU, 1.82s total wall, 432x
Run:  [124/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.980497ms GPU, 4.996735ms CPU, 2.04s total GPU, 2.09s total wall, 410x 
Pass: Batch: 4.977729ms GPU, 2.04s total GPU, 2.04s total wall, 410x
Run:  [125/527] bench_math [Device=0 Op=norm Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.859200ms GPU, 5.875355ms CPU, 1.85s total GPU, 1.88s total wall, 316x 
Pass: Batch: 5.856713ms GPU, 1.85s total GPU, 1.85s total wall, 316x
Run:  [126/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.467675ms GPU, 5.484083ms CPU, 2.02s total GPU, 2.06s total wall, 370x 
Pass: Batch: 5.464983ms GPU, 2.02s total GPU, 2.02s total wall, 370x
Run:  [127/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.906136ms GPU, 1.922302ms CPU, 0.76s total GPU, 0.80s total wall, 400x 
Pass: Batch: 1.903032ms GPU, 0.76s total GPU, 0.76s total wall, 400x
Run:  [128/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.991816ms GPU, 4.008122ms CPU, 1.38s total GPU, 1.42s total wall, 346x 
Pass: Batch: 3.989415ms GPU, 1.38s total GPU, 1.38s total wall, 346x
Run:  [129/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.189311ms GPU, 7.205564ms CPU, 2.80s total GPU, 2.85s total wall, 390x 
Pass: Batch: 7.186107ms GPU, 2.80s total GPU, 2.80s total wall, 390x
Run:  [130/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.316630ms GPU, 12.333005ms CPU, 4.61s total GPU, 4.65s total wall, 374x 
Pass: Batch: 12.314178ms GPU, 4.61s total GPU, 4.61s total wall, 374x
Run:  [131/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.857900ms GPU, 7.874186ms CPU, 2.45s total GPU, 2.48s total wall, 312x 
Pass: Batch: 7.854041ms GPU, 2.45s total GPU, 2.45s total wall, 312x
Run:  [132/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.858696ms GPU, 7.874993ms CPU, 2.56s total GPU, 2.60s total wall, 326x 
Pass: Batch: 7.856203ms GPU, 2.56s total GPU, 2.56s total wall, 326x
Run:  [133/527] bench_math [Device=0 Op=erf Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.741323ms GPU, 8.757606ms CPU, 2.76s total GPU, 2.80s total wall, 316x 
Pass: Batch: 8.738188ms GPU, 2.76s total GPU, 2.76s total wall, 316x
Run:  [134/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.873585ms GPU, 11.889941ms CPU, 3.99s total GPU, 4.03s total wall, 336x 
Pass: Batch: 11.870589ms GPU, 3.99s total GPU, 3.99s total wall, 336x
Run:  [135/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.887279ms GPU, 7.903396ms CPU, 2.60s total GPU, 2.64s total wall, 330x 
Pass: Batch: 7.883761ms GPU, 2.60s total GPU, 2.60s total wall, 330x
Run:  [136/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.493197ms GPU, 9.509533ms CPU, 4.20s total GPU, 4.24s total wall, 442x 
Pass: Batch: 9.490985ms GPU, 4.20s total GPU, 4.20s total wall, 442x
Run:  [137/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.065419ms GPU, 10.081705ms CPU, 5.46s total GPU, 5.51s total wall, 542x 
Pass: Batch: 10.063042ms GPU, 5.45s total GPU, 5.45s total wall, 542x
Run:  [138/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.981139ms GPU, 13.997627ms CPU, 4.28s total GPU, 4.31s total wall, 306x 
Pass: Batch: 13.978915ms GPU, 4.28s total GPU, 4.28s total wall, 306x
Run:  [139/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.837056ms GPU, 10.853371ms CPU, 4.68s total GPU, 4.73s total wall, 432x 
Pass: Batch: 10.834726ms GPU, 4.68s total GPU, 4.68s total wall, 432x
Run:  [140/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.372356ms GPU, 13.388716ms CPU, 4.36s total GPU, 4.39s total wall, 326x 
Pass: Batch: 13.368502ms GPU, 4.36s total GPU, 4.36s total wall, 326x
Run:  [141/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.009600ms GPU, 6.025918ms CPU, 2.69s total GPU, 2.74s total wall, 448x 
Pass: Batch: 6.006183ms GPU, 2.69s total GPU, 2.69s total wall, 448x
Run:  [142/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.853006ms GPU, 3.869210ms CPU, 1.29s total GPU, 1.32s total wall, 334x 
Pass: Batch: 3.850439ms GPU, 1.29s total GPU, 1.29s total wall, 334x
Run:  [143/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.028336ms GPU, 4.044516ms CPU, 1.47s total GPU, 1.51s total wall, 366x 
Pass: Batch: 4.025652ms GPU, 1.47s total GPU, 1.47s total wall, 366x
Run:  [144/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.247963ms GPU, 4.264090ms CPU, 1.55s total GPU, 1.58s total wall, 364x 
Pass: Batch: 4.244666ms GPU, 1.55s total GPU, 1.55s total wall, 364x
Run:  [145/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.246069ms GPU, 4.262394ms CPU, 1.94s total GPU, 1.99s total wall, 458x 
Pass: Batch: 4.242955ms GPU, 1.94s total GPU, 1.94s total wall, 458x
Run:  [146/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.970264ms GPU, 12.986663ms CPU, 4.38s total GPU, 4.42s total wall, 338x 
Pass: Batch: 12.967927ms GPU, 4.38s total GPU, 4.38s total wall, 338x
Run:  [147/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.449955ms GPU, 13.466518ms CPU, 6.86s total GPU, 6.91s total wall, 510x 
Pass: Batch: 13.448617ms GPU, 6.86s total GPU, 6.86s total wall, 510x
Run:  [148/527] bench_math [Device=0 Op=jn Domain=Narrow Method=Native_FP64]
Pass: Cold: 55.234807ms GPU, 55.252108ms CPU, 15.02s total GPU, 15.05s total wall, 272x 
Pass: Batch: 55.228027ms GPU, 15.02s total GPU, 15.02s total wall, 272x
Run:  [149/527] bench_math [Device=0 Op=yn Domain=Narrow Method=Native_FP64]
Pass: Cold: 29.867529ms GPU, 29.884327ms CPU, 12.42s total GPU, 12.47s total wall, 416x 
Pass: Batch: 29.866154ms GPU, 12.42s total GPU, 12.42s total wall, 416x
Run:  [150/527] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 5.869067ms GPU, 5.885435ms CPU, 1.80s total GPU, 1.82s total wall, 306x 
Pass: Batch: 5.865653ms GPU, 1.79s total GPU, 1.79s total wall, 306x
Run:  [151/527] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.249343ms GPU, 6.265679ms CPU, 1.96s total GPU, 1.99s total wall, 314x 
Pass: Batch: 6.247065ms GPU, 1.96s total GPU, 1.96s total wall, 314x
Run:  [152/527] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.249577ms GPU, 6.266017ms CPU, 3.36s total GPU, 3.41s total wall, 538x 
Pass: Batch: 6.247357ms GPU, 3.36s total GPU, 3.36s total wall, 538x
Run:  [153/527] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 10.137685ms GPU, 10.154056ms CPU, 4.64s total GPU, 4.69s total wall, 458x 
Pass: Batch: 10.136552ms GPU, 4.64s total GPU, 4.64s total wall, 458x
Run:  [154/527] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 3.286518ms GPU, 3.302885ms CPU, 1.53s total GPU, 1.58s total wall, 466x 
Pass: Batch: 3.284027ms GPU, 1.53s total GPU, 1.53s total wall, 466x
Run:  [155/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.479918ms GPU, 3.496138ms CPU, 1.99s total GPU, 2.04s total wall, 572x 
Pass: Batch: 3.476552ms GPU, 1.99s total GPU, 1.99s total wall, 572x
Run:  [156/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.668875ms GPU, 3.685242ms CPU, 1.11s total GPU, 1.14s total wall, 302x 
Pass: Batch: 3.666361ms GPU, 1.11s total GPU, 1.11s total wall, 302x
Run:  [157/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 4.401723ms GPU, 4.418019ms CPU, 1.96s total GPU, 2.00s total wall, 446x 
Pass: Batch: 4.398794ms GPU, 1.96s total GPU, 1.96s total wall, 446x
Run:  [158/527] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 4.000406ms GPU, 4.016665ms CPU, 1.27s total GPU, 1.30s total wall, 318x 
Pass: Batch: 3.998044ms GPU, 1.27s total GPU, 1.27s total wall, 318x
Run:  [159/527] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.998821ms GPU, 4.015264ms CPU, 1.25s total GPU, 1.28s total wall, 312x 
Pass: Batch: 3.997112ms GPU, 1.25s total GPU, 1.25s total wall, 312x
Run:  [160/527] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 6.716902ms GPU, 6.731587ms CPU, 2.12s total GPU, 2.15s total wall, 316x 
Pass: Batch: 6.714455ms GPU, 2.12s total GPU, 2.12s total wall, 316x
Run:  [161/527] bench_math [Device=0 Op=sincos Domain=Wide Method=Native_FP64]
Pass: Cold: 5.163782ms GPU, 5.178456ms CPU, 1.68s total GPU, 1.71s total wall, 326x 
Pass: Batch: 5.161887ms GPU, 1.68s total GPU, 1.68s total wall, 326x
Run:  [162/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=Native_FP64]
Pass: Cold: 3.762154ms GPU, 3.778442ms CPU, 2.10s total GPU, 2.15s total wall, 558x 
Pass: Batch: 3.759078ms GPU, 2.10s total GPU, 2.10s total wall, 558x
Run:  [163/527] bench_math [Device=0 Op=cospi Domain=Wide Method=Native_FP64]
Pass: Cold: 3.387092ms GPU, 3.403402ms CPU, 1.12s total GPU, 1.16s total wall, 332x 
Pass: Batch: 3.383928ms GPU, 1.12s total GPU, 1.12s total wall, 332x
Run:  [164/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=Native_FP64]
Pass: Cold: 5.357876ms GPU, 5.374199ms CPU, 2.03s total GPU, 2.06s total wall, 378x 
Pass: Batch: 5.355198ms GPU, 2.02s total GPU, 2.02s total wall, 378x
Run:  [165/527] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.720592ms GPU, 5.736879ms CPU, 2.08s total GPU, 2.12s total wall, 364x 
Pass: Batch: 5.718992ms GPU, 2.08s total GPU, 2.08s total wall, 364x
Run:  [166/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 7.193686ms GPU, 7.210008ms CPU, 2.76s total GPU, 2.80s total wall, 384x 
Pass: Batch: 7.191653ms GPU, 2.76s total GPU, 2.76s total wall, 384x
Run:  [167/527] bench_math [Device=0 Op=asin Domain=Wide Method=Native_FP64]
Pass: Cold: 8.346055ms GPU, 8.362431ms CPU, 2.75s total GPU, 2.79s total wall, 330x 
Pass: Batch: 8.345377ms GPU, 2.75s total GPU, 2.75s total wall, 330x
Run:  [168/527] bench_math [Device=0 Op=acos Domain=Wide Method=Native_FP64]
Pass: Cold: 9.116881ms GPU, 9.133323ms CPU, 2.95s total GPU, 2.98s total wall, 324x 
Pass: Batch: 9.115664ms GPU, 2.95s total GPU, 2.95s total wall, 324x
Run:  [169/527] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 16.243578ms GPU, 16.259998ms CPU, 6.30s total GPU, 6.34s total wall, 388x 
Pass: Batch: 16.243488ms GPU, 6.30s total GPU, 6.30s total wall, 388x
Run:  [170/527] bench_math [Device=0 Op=powi Domain=Wide Method=Native_FP64]
Pass: Cold: 16.437915ms GPU, 16.454471ms CPU, 5.85s total GPU, 5.89s total wall, 356x 
Pass: Batch: 16.435893ms GPU, 5.85s total GPU, 5.85s total wall, 356x
Run:  [171/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.790855ms GPU, 2.807174ms CPU, 1.00s total GPU, 1.03s total wall, 358x 
Pass: Batch: 2.788023ms GPU, 1.00s total GPU, 1.00s total wall, 358x
Run:  [172/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 3.360978ms GPU, 3.377212ms CPU, 1.12s total GPU, 1.15s total wall, 334x 
Pass: Batch: 3.357825ms GPU, 1.12s total GPU, 1.12s total wall, 334x
Run:  [173/527] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 3.057408ms GPU, 3.073553ms CPU, 0.95s total GPU, 0.98s total wall, 312x 
Pass: Batch: 3.055094ms GPU, 0.95s total GPU, 0.95s total wall, 312x
Run:  [174/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.473359ms GPU, 2.489605ms CPU, 1.11s total GPU, 1.15s total wall, 448x 
Pass: Batch: 2.471008ms GPU, 1.11s total GPU, 1.11s total wall, 448x
Run:  [175/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 4.403267ms GPU, 4.419504ms CPU, 1.41s total GPU, 1.44s total wall, 320x 
Pass: Batch: 4.400461ms GPU, 1.41s total GPU, 1.41s total wall, 320x
Run:  [176/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 5.163976ms GPU, 5.180295ms CPU, 2.22s total GPU, 2.26s total wall, 430x 
Pass: Batch: 5.162132ms GPU, 2.22s total GPU, 2.22s total wall, 430x
Run:  [177/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 4.414070ms GPU, 4.430365ms CPU, 1.56s total GPU, 1.60s total wall, 354x 
Pass: Batch: 4.410857ms GPU, 1.56s total GPU, 1.56s total wall, 354x
Run:  [178/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 5.178243ms GPU, 5.194510ms CPU, 2.23s total GPU, 2.27s total wall, 430x 
Pass: Batch: 5.175394ms GPU, 2.23s total GPU, 2.23s total wall, 430x
Run:  [179/527] bench_math [Device=0 Op=norm Domain=Wide Method=Native_FP64]
Pass: Cold: 6.060528ms GPU, 6.077062ms CPU, 2.23s total GPU, 2.26s total wall, 368x 
Pass: Batch: 6.057116ms GPU, 2.23s total GPU, 2.23s total wall, 368x
Run:  [180/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=Native_FP64]
Pass: Cold: 5.671711ms GPU, 5.687966ms CPU, 1.85s total GPU, 1.88s total wall, 326x 
Pass: Batch: 5.669194ms GPU, 1.85s total GPU, 1.85s total wall, 326x
Run:  [181/527] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.707841ms GPU, 7.724122ms CPU, 2.42s total GPU, 2.45s total wall, 314x 
Pass: Batch: 7.705238ms GPU, 2.42s total GPU, 2.42s total wall, 314x
Run:  [182/527] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 4.197276ms GPU, 4.213582ms CPU, 1.74s total GPU, 1.78s total wall, 414x 
Pass: Batch: 4.194890ms GPU, 1.74s total GPU, 1.74s total wall, 414x
Run:  [183/527] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.409362ms GPU, 7.425531ms CPU, 3.85s total GPU, 3.90s total wall, 520x 
Pass: Batch: 7.407880ms GPU, 3.85s total GPU, 3.85s total wall, 520x
Run:  [184/527] bench_math [Device=0 Op=asinh Domain=Wide Method=Native_FP64]
Pass: Cold: 12.534043ms GPU, 12.550456ms CPU, 5.82s total GPU, 5.86s total wall, 464x 
Pass: Batch: 12.531926ms GPU, 5.81s total GPU, 5.81s total wall, 464x
Run:  [185/527] bench_math [Device=0 Op=acosh Domain=Wide Method=Native_FP64]
Pass: Cold: 12.136893ms GPU, 12.153161ms CPU, 5.68s total GPU, 5.72s total wall, 468x 
Pass: Batch: 12.134393ms GPU, 5.68s total GPU, 5.68s total wall, 468x
Run:  [186/527] bench_math [Device=0 Op=atanh Domain=Wide Method=Native_FP64]
Pass: Cold: 8.073353ms GPU, 8.089710ms CPU, 2.62s total GPU, 2.65s total wall, 324x 
Pass: Batch: 8.071367ms GPU, 2.62s total GPU, 2.62s total wall, 324x
Run:  [187/527] bench_math [Device=0 Op=erf Domain=Wide Method=Native_FP64]
Pass: Cold: 8.944961ms GPU, 8.961307ms CPU, 3.04s total GPU, 3.07s total wall, 340x 
Pass: Batch: 8.941836ms GPU, 3.04s total GPU, 3.04s total wall, 340x
Run:  [188/527] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 12.081250ms GPU, 12.097591ms CPU, 3.82s total GPU, 3.85s total wall, 316x 
Pass: Batch: 12.078709ms GPU, 3.82s total GPU, 3.82s total wall, 316x
Run:  [189/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=Native_FP64]
Pass: Cold: 14.504314ms GPU, 14.520681ms CPU, 7.02s total GPU, 7.07s total wall, 484x 
Pass: Batch: 14.502864ms GPU, 7.02s total GPU, 7.02s total wall, 484x
Run:  [190/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 9.700064ms GPU, 9.716306ms CPU, 3.59s total GPU, 3.62s total wall, 370x 
Pass: Batch: 9.697067ms GPU, 3.59s total GPU, 3.59s total wall, 370x
Run:  [191/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=Native_FP64]
Pass: Cold: 10.278148ms GPU, 10.294434ms CPU, 4.21s total GPU, 4.25s total wall, 410x 
Pass: Batch: 10.275490ms GPU, 4.21s total GPU, 4.21s total wall, 410x
Run:  [192/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=Native_FP64]
Pass: Cold: 14.189397ms GPU, 14.204243ms CPU, 4.48s total GPU, 4.51s total wall, 316x 
Pass: Batch: 14.186723ms GPU, 4.48s total GPU, 4.48s total wall, 316x
Run:  [193/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 11.042503ms GPU, 11.057294ms CPU, 4.22s total GPU, 4.25s total wall, 382x 
Pass: Batch: 11.040317ms GPU, 4.22s total GPU, 4.22s total wall, 382x
Run:  [194/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 32.008785ms GPU, 32.025469ms CPU, 10.63s total GPU, 10.66s total wall, 332x 
Pass: Batch: 32.007844ms GPU, 10.63s total GPU, 10.63s total wall, 332x
Run:  [195/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 54.047547ms GPU, 54.064662ms CPU, 15.03s total GPU, 15.05s total wall, 278x 
Pass: Batch: 54.048401ms GPU, 15.03s total GPU, 15.03s total wall, 278x
Run:  [196/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=Native_FP64]
Pass: Cold: 12.467588ms GPU, 12.483884ms CPU, 4.71s total GPU, 4.75s total wall, 378x 
Pass: Batch: 12.465840ms GPU, 4.71s total GPU, 4.71s total wall, 378x
Run:  [197/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=Native_FP64]
Pass: Cold: 12.606843ms GPU, 12.623211ms CPU, 4.19s total GPU, 4.22s total wall, 332x 
Pass: Batch: 12.605174ms GPU, 4.18s total GPU, 4.18s total wall, 332x
Run:  [198/527] bench_math [Device=0 Op=j0 Domain=Wide Method=Native_FP64]
Pass: Cold: 19.668678ms GPU, 19.685221ms CPU, 6.06s total GPU, 6.09s total wall, 308x 
Pass: Batch: 19.666485ms GPU, 6.06s total GPU, 6.06s total wall, 308x
Run:  [199/527] bench_math [Device=0 Op=j1 Domain=Wide Method=Native_FP64]
Pass: Cold: 19.863449ms GPU, 19.880322ms CPU, 6.40s total GPU, 6.43s total wall, 322x 
Pass: Batch: 19.862624ms GPU, 6.40s total GPU, 6.40s total wall, 322x
Run:  [200/527] bench_math [Device=0 Op=y0 Domain=Wide Method=Native_FP64]
Pass: Cold: 27.169131ms GPU, 27.185886ms CPU, 12.99s total GPU, 13.03s total wall, 478x 
Pass: Batch: 27.166506ms GPU, 12.99s total GPU, 12.99s total wall, 478x
Run:  [201/527] bench_math [Device=0 Op=y1 Domain=Wide Method=Native_FP64]
Pass: Cold: 29.666586ms GPU, 29.683288ms CPU, 12.58s total GPU, 12.62s total wall, 424x 
Pass: Batch: 29.663956ms GPU, 12.58s total GPU, 12.58s total wall, 424x
Run:  [202/527] bench_math [Device=0 Op=jn Domain=Wide Method=Native_FP64]
Pass: Cold: 90.537577ms GPU, 90.555416ms CPU, 15.03s total GPU, 15.05s total wall, 166x 
Pass: Batch: 90.535868ms GPU, 15.03s total GPU, 15.03s total wall, 166x
Run:  [203/527] bench_math [Device=0 Op=yn Domain=Wide Method=Native_FP64]
Pass: Cold: 60.697898ms GPU, 60.715231ms CPU, 14.99s total GPU, 15.02s total wall, 247x 
Pass: Batch: 60.700818ms GPU, 14.99s total GPU, 14.99s total wall, 247x
Run:  [204/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.709078ms GPU, 2.725477ms CPU, 1.09s total GPU, 1.14s total wall, 404x 
Pass: Batch: 2.706878ms GPU, 1.09s total GPU, 1.09s total wall, 404x
Run:  [205/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.836401ms GPU, 2.852741ms CPU, 1.17s total GPU, 1.23s total wall, 414x 
Pass: Batch: 2.833198ms GPU, 1.17s total GPU, 1.17s total wall, 414x
Run:  [206/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.913396ms GPU, 2.929726ms CPU, 0.98s total GPU, 1.02s total wall, 336x 
Pass: Batch: 2.910671ms GPU, 0.98s total GPU, 0.98s total wall, 336x
Run:  [207/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.314019ms GPU, 3.330309ms CPU, 1.54s total GPU, 1.59s total wall, 464x 
Pass: Batch: 3.311788ms GPU, 1.54s total GPU, 1.54s total wall, 464x
Run:  [208/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.835336ms GPU, 1.851636ms CPU, 0.59s total GPU, 0.63s total wall, 324x 
Pass: Batch: 1.834126ms GPU, 0.59s total GPU, 0.59s total wall, 324x
Run:  [209/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.949512ms GPU, 1.965597ms CPU, 0.61s total GPU, 0.65s total wall, 314x 
Pass: Batch: 1.949239ms GPU, 0.61s total GPU, 0.61s total wall, 314x
Run:  [210/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.916358ms GPU, 1.932523ms CPU, 0.72s total GPU, 0.76s total wall, 374x 
Pass: Batch: 1.916243ms GPU, 0.72s total GPU, 0.72s total wall, 374x
Run:  [211/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.086151ms GPU, 2.102447ms CPU, 0.69s total GPU, 0.73s total wall, 330x 
Pass: Batch: 2.085087ms GPU, 0.69s total GPU, 0.69s total wall, 330x
Run:  [212/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.914556ms GPU, 1.930729ms CPU, 0.86s total GPU, 0.92s total wall, 450x 
Pass: Batch: 1.913676ms GPU, 0.86s total GPU, 0.86s total wall, 450x
Run:  [213/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.832317ms GPU, 1.848507ms CPU, 0.59s total GPU, 0.63s total wall, 322x 
Pass: Batch: 1.830867ms GPU, 0.59s total GPU, 0.59s total wall, 322x
Run:  [214/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.539576ms GPU, 2.555761ms CPU, 1.07s total GPU, 1.12s total wall, 420x 
Pass: Batch: 2.537101ms GPU, 1.07s total GPU, 1.07s total wall, 420x
Run:  [215/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.694216ms GPU, 2.710586ms CPU, 0.87s total GPU, 0.91s total wall, 324x 
Pass: Batch: 2.690946ms GPU, 0.87s total GPU, 0.87s total wall, 324x
Run:  [216/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.952673ms GPU, 1.968947ms CPU, 0.72s total GPU, 0.77s total wall, 370x 
Pass: Batch: 1.948910ms GPU, 0.72s total GPU, 0.72s total wall, 370x
Run:  [217/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.040399ms GPU, 2.055201ms CPU, 0.63s total GPU, 0.67s total wall, 308x 
Pass: Batch: 2.038658ms GPU, 0.63s total GPU, 0.63s total wall, 308x
Run:  [218/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.874114ms GPU, 2.890448ms CPU, 1.18s total GPU, 1.24s total wall, 412x 
Pass: Batch: 2.870307ms GPU, 1.18s total GPU, 1.18s total wall, 412x
Run:  [219/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.442805ms GPU, 2.459119ms CPU, 0.94s total GPU, 0.99s total wall, 386x 
Pass: Batch: 2.441473ms GPU, 0.94s total GPU, 0.94s total wall, 386x
Run:  [220/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.562152ms GPU, 2.578414ms CPU, 1.50s total GPU, 1.57s total wall, 584x 
Pass: Batch: 2.563337ms GPU, 1.50s total GPU, 1.50s total wall, 584x
Run:  [221/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.937035ms GPU, 4.953216ms CPU, 2.27s total GPU, 2.32s total wall, 460x 
Pass: Batch: 4.935128ms GPU, 2.27s total GPU, 2.27s total wall, 460x
Run:  [222/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.550110ms GPU, 4.566265ms CPU, 1.64s total GPU, 1.68s total wall, 360x 
Pass: Batch: 4.548048ms GPU, 1.64s total GPU, 1.64s total wall, 360x
Run:  [223/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.025009ms GPU, 7.041440ms CPU, 4.62s total GPU, 4.69s total wall, 658x 
Pass: Batch: 7.025835ms GPU, 4.62s total GPU, 4.62s total wall, 658x
Run:  [224/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.466280ms GPU, 1.482483ms CPU, 0.52s total GPU, 0.56s total wall, 352x 
Pass: Batch: 1.462606ms GPU, 0.53s total GPU, 0.53s total wall, 362x
Run:  [225/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.229148ms GPU, 1.245395ms CPU, 0.37s total GPU, 0.40s total wall, 302x 
Pass: Batch: 1.225093ms GPU, 0.52s total GPU, 0.52s total wall, 427x
Run:  [226/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.509912ms GPU, 1.526236ms CPU, 0.64s total GPU, 0.69s total wall, 426x 
Pass: Batch: 1.506193ms GPU, 0.64s total GPU, 0.64s total wall, 426x
Run:  [227/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.196577ms GPU, 1.212754ms CPU, 0.45s total GPU, 0.49s total wall, 378x 
Pass: Batch: 1.192890ms GPU, 0.52s total GPU, 0.52s total wall, 438x
Run:  [228/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.538246ms GPU, 1.554460ms CPU, 0.50s total GPU, 0.53s total wall, 324x 
Pass: Batch: 1.534685ms GPU, 0.52s total GPU, 0.52s total wall, 341x
Run:  [229/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.394058ms GPU, 1.410201ms CPU, 0.80s total GPU, 0.86s total wall, 576x 
Pass: Batch: 1.390181ms GPU, 0.80s total GPU, 0.80s total wall, 576x
Run:  [230/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.571100ms GPU, 1.587371ms CPU, 0.64s total GPU, 0.68s total wall, 406x 
Pass: Batch: 1.567411ms GPU, 0.64s total GPU, 0.64s total wall, 406x
Run:  [231/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.706325ms GPU, 1.722589ms CPU, 0.71s total GPU, 0.76s total wall, 418x 
Pass: Batch: 1.702635ms GPU, 0.71s total GPU, 0.71s total wall, 418x
Run:  [232/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.850771ms GPU, 1.867039ms CPU, 0.62s total GPU, 0.65s total wall, 334x 
Pass: Batch: 1.847431ms GPU, 0.62s total GPU, 0.62s total wall, 334x
Run:  [233/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.458131ms GPU, 1.474521ms CPU, 0.65s total GPU, 0.69s total wall, 444x 
Pass: Batch: 1.454311ms GPU, 0.65s total GPU, 0.65s total wall, 444x
Run:  [234/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.659806ms GPU, 1.676058ms CPU, 0.50s total GPU, 0.54s total wall, 304x 
Pass: Batch: 1.655905ms GPU, 0.52s total GPU, 0.52s total wall, 316x
Run:  [235/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.496232ms GPU, 1.512522ms CPU, 0.48s total GPU, 0.52s total wall, 320x 
Pass: Batch: 1.492904ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [236/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.430244ms GPU, 2.446401ms CPU, 0.92s total GPU, 0.97s total wall, 380x 
Pass: Batch: 2.428885ms GPU, 0.92s total GPU, 0.92s total wall, 380x
Run:  [237/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.803480ms GPU, 2.819601ms CPU, 0.99s total GPU, 1.04s total wall, 354x 
Pass: Batch: 2.802835ms GPU, 0.99s total GPU, 0.99s total wall, 354x
Run:  [238/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.126799ms GPU, 4.143040ms CPU, 1.75s total GPU, 1.81s total wall, 424x 
Pass: Batch: 4.124102ms GPU, 1.75s total GPU, 1.75s total wall, 424x
Run:  [239/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.739500ms GPU, 4.755840ms CPU, 1.63s total GPU, 1.68s total wall, 344x 
Pass: Batch: 4.737998ms GPU, 1.63s total GPU, 1.63s total wall, 344x
Run:  [240/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.384748ms GPU, 4.401137ms CPU, 2.32s total GPU, 2.38s total wall, 530x 
Pass: Batch: 4.385141ms GPU, 2.32s total GPU, 2.32s total wall, 530x
Run:  [241/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.010514ms GPU, 3.026763ms CPU, 1.28s total GPU, 1.33s total wall, 424x 
Pass: Batch: 3.009121ms GPU, 1.28s total GPU, 1.28s total wall, 424x
Run:  [242/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.206544ms GPU, 3.222802ms CPU, 1.43s total GPU, 1.48s total wall, 446x 
Pass: Batch: 3.203848ms GPU, 1.43s total GPU, 1.43s total wall, 446x
Run:  [243/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.627657ms GPU, 2.643781ms CPU, 1.02s total GPU, 1.07s total wall, 388x 
Pass: Batch: 2.626212ms GPU, 1.02s total GPU, 1.02s total wall, 388x
Run:  [244/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.213475ms GPU, 4.229695ms CPU, 2.06s total GPU, 2.12s total wall, 490x 
Pass: Batch: 4.206485ms GPU, 2.06s total GPU, 2.06s total wall, 490x
Run:  [245/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.428107ms GPU, 4.444338ms CPU, 1.73s total GPU, 1.77s total wall, 390x 
Pass: Batch: 4.424006ms GPU, 1.73s total GPU, 1.73s total wall, 390x
Run:  [246/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.423777ms GPU, 3.440165ms CPU, 1.42s total GPU, 1.47s total wall, 414x 
Pass: Batch: 3.416331ms GPU, 1.41s total GPU, 1.41s total wall, 414x
Run:  [247/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.394253ms GPU, 4.410620ms CPU, 1.89s total GPU, 1.94s total wall, 430x 
Pass: Batch: 4.392143ms GPU, 1.89s total GPU, 1.89s total wall, 430x
Run:  [248/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.737379ms GPU, 8.753822ms CPU, 3.86s total GPU, 3.92s total wall, 442x 
Pass: Batch: 8.731738ms GPU, 3.86s total GPU, 3.86s total wall, 442x
Run:  [249/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.729940ms GPU, 4.746181ms CPU, 2.06s total GPU, 2.12s total wall, 436x 
Pass: Batch: 4.728367ms GPU, 2.06s total GPU, 2.06s total wall, 436x
Run:  [250/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.200975ms GPU, 2.217252ms CPU, 0.76s total GPU, 0.80s total wall, 346x 
Pass: Batch: 2.198501ms GPU, 0.76s total GPU, 0.76s total wall, 346x
Run:  [251/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.452586ms GPU, 2.468883ms CPU, 1.08s total GPU, 1.13s total wall, 442x 
Pass: Batch: 2.449756ms GPU, 1.08s total GPU, 1.08s total wall, 442x
Run:  [252/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.757324ms GPU, 2.773527ms CPU, 1.00s total GPU, 1.04s total wall, 364x 
Pass: Batch: 2.755201ms GPU, 1.00s total GPU, 1.00s total wall, 364x
Run:  [253/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.212449ms GPU, 3.228674ms CPU, 1.12s total GPU, 1.16s total wall, 348x 
Pass: Batch: 3.209460ms GPU, 1.12s total GPU, 1.12s total wall, 348x
Run:  [254/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.013093ms GPU, 4.029387ms CPU, 1.79s total GPU, 1.85s total wall, 446x 
Pass: Batch: 4.011642ms GPU, 1.79s total GPU, 1.79s total wall, 446x
Run:  [255/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.099941ms GPU, 4.116469ms CPU, 1.60s total GPU, 1.65s total wall, 390x 
Pass: Batch: 4.097460ms GPU, 1.60s total GPU, 1.60s total wall, 390x
Run:  [256/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 26.157039ms GPU, 26.173796ms CPU, 8.32s total GPU, 8.35s total wall, 318x 
Pass: Batch: 26.155906ms GPU, 8.32s total GPU, 8.32s total wall, 318x
Run:  [257/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 15.624418ms GPU, 15.640844ms CPU, 8.91s total GPU, 8.97s total wall, 570x 
Pass: Batch: 15.622212ms GPU, 8.90s total GPU, 8.90s total wall, 570x
Run:  [258/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.662183ms GPU, 3.678585ms CPU, 1.49s total GPU, 1.55s total wall, 408x 
Pass: Batch: 3.661897ms GPU, 1.49s total GPU, 1.49s total wall, 408x
Run:  [259/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.898388ms GPU, 3.914684ms CPU, 2.17s total GPU, 2.24s total wall, 556x 
Pass: Batch: 3.896075ms GPU, 2.17s total GPU, 2.17s total wall, 556x
Run:  [260/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.974617ms GPU, 3.990971ms CPU, 2.00s total GPU, 2.06s total wall, 504x 
Pass: Batch: 3.971787ms GPU, 2.00s total GPU, 2.00s total wall, 504x
Run:  [261/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.977901ms GPU, 5.994246ms CPU, 2.27s total GPU, 2.32s total wall, 380x 
Pass: Batch: 5.974442ms GPU, 2.27s total GPU, 2.27s total wall, 380x
Run:  [262/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.093296ms GPU, 2.109243ms CPU, 0.67s total GPU, 0.70s total wall, 318x 
Pass: Batch: 2.090663ms GPU, 0.66s total GPU, 0.66s total wall, 318x
Run:  [263/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.230722ms GPU, 2.246868ms CPU, 0.71s total GPU, 0.75s total wall, 320x 
Pass: Batch: 2.227558ms GPU, 0.71s total GPU, 0.71s total wall, 320x
Run:  [264/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.179052ms GPU, 2.195139ms CPU, 0.80s total GPU, 0.84s total wall, 366x 
Pass: Batch: 2.175952ms GPU, 0.80s total GPU, 0.80s total wall, 366x
Run:  [265/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.582806ms GPU, 2.598876ms CPU, 0.88s total GPU, 0.92s total wall, 340x 
Pass: Batch: 2.579004ms GPU, 0.88s total GPU, 0.88s total wall, 340x
Run:  [266/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.265144ms GPU, 2.281237ms CPU, 1.07s total GPU, 1.13s total wall, 472x 
Pass: Batch: 2.260762ms GPU, 1.07s total GPU, 1.07s total wall, 472x
Run:  [267/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.226968ms GPU, 2.243292ms CPU, 1.05s total GPU, 1.11s total wall, 470x 
Pass: Batch: 2.223601ms GPU, 1.05s total GPU, 1.05s total wall, 470x
Run:  [268/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.151094ms GPU, 3.167497ms CPU, 1.32s total GPU, 1.37s total wall, 420x 
Pass: Batch: 3.147669ms GPU, 1.32s total GPU, 1.32s total wall, 420x
Run:  [269/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.359929ms GPU, 3.376240ms CPU, 1.55s total GPU, 1.61s total wall, 460x 
Pass: Batch: 3.357111ms GPU, 1.54s total GPU, 1.54s total wall, 460x
Run:  [270/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.237448ms GPU, 2.253593ms CPU, 0.84s total GPU, 0.88s total wall, 374x 
Pass: Batch: 2.233139ms GPU, 0.84s total GPU, 0.84s total wall, 374x
Run:  [271/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.234877ms GPU, 2.251029ms CPU, 0.84s total GPU, 0.89s total wall, 376x 
Pass: Batch: 2.230596ms GPU, 0.84s total GPU, 0.84s total wall, 376x
Run:  [272/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.290538ms GPU, 3.306970ms CPU, 1.33s total GPU, 1.38s total wall, 404x 
Pass: Batch: 3.284835ms GPU, 1.33s total GPU, 1.33s total wall, 404x
Run:  [273/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.941390ms GPU, 2.957581ms CPU, 1.22s total GPU, 1.27s total wall, 414x 
Pass: Batch: 2.937067ms GPU, 1.22s total GPU, 1.22s total wall, 414x
Run:  [274/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.109285ms GPU, 3.125723ms CPU, 1.08s total GPU, 1.13s total wall, 348x 
Pass: Batch: 3.105397ms GPU, 1.08s total GPU, 1.08s total wall, 348x
Run:  [275/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.439668ms GPU, 5.455882ms CPU, 1.88s total GPU, 1.92s total wall, 346x 
Pass: Batch: 5.436040ms GPU, 1.88s total GPU, 1.88s total wall, 346x
Run:  [276/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.959717ms GPU, 5.975990ms CPU, 2.60s total GPU, 2.65s total wall, 436x 
Pass: Batch: 5.956288ms GPU, 2.60s total GPU, 2.60s total wall, 436x
Run:  [277/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.746697ms GPU, 8.763116ms CPU, 4.44s total GPU, 4.50s total wall, 508x 
Pass: Batch: 8.743859ms GPU, 4.44s total GPU, 4.44s total wall, 508x
Run:  [278/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.640225ms GPU, 1.656368ms CPU, 0.63s total GPU, 0.68s total wall, 386x 
Pass: Batch: 1.638294ms GPU, 0.63s total GPU, 0.63s total wall, 386x
Run:  [279/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.302477ms GPU, 1.318873ms CPU, 0.05s total GPU, 0.06s total wall, 40x 
Pass: Batch: 1.298943ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [280/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.589833ms GPU, 1.606074ms CPU, 0.50s total GPU, 0.53s total wall, 314x 
Pass: Batch: 1.586394ms GPU, 0.52s total GPU, 0.52s total wall, 329x
Run:  [281/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.458778ms GPU, 1.474936ms CPU, 0.46s total GPU, 0.50s total wall, 318x 
Pass: Batch: 1.455771ms GPU, 0.52s total GPU, 0.52s total wall, 359x
Run:  [282/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.740659ms GPU, 1.756908ms CPU, 0.57s total GPU, 0.60s total wall, 326x 
Pass: Batch: 1.737596ms GPU, 0.57s total GPU, 0.57s total wall, 326x
Run:  [283/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.677741ms GPU, 1.693936ms CPU, 0.65s total GPU, 0.69s total wall, 388x 
Pass: Batch: 1.674720ms GPU, 0.65s total GPU, 0.65s total wall, 388x
Run:  [284/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.880693ms GPU, 1.897096ms CPU, 0.56s total GPU, 0.59s total wall, 300x 
Pass: Batch: 1.877507ms GPU, 0.56s total GPU, 0.56s total wall, 300x
Run:  [285/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.984821ms GPU, 2.000951ms CPU, 1.04s total GPU, 1.09s total wall, 522x 
Pass: Batch: 1.981460ms GPU, 1.03s total GPU, 1.03s total wall, 522x
Run:  [286/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.180828ms GPU, 2.196940ms CPU, 0.85s total GPU, 0.88s total wall, 388x 
Pass: Batch: 2.177525ms GPU, 0.84s total GPU, 0.84s total wall, 388x
Run:  [287/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.923251ms GPU, 1.939547ms CPU, 0.08s total GPU, 0.09s total wall, 44x 
Pass: Batch: 1.919676ms GPU, 0.52s total GPU, 0.52s total wall, 272x
Run:  [288/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.131013ms GPU, 2.147293ms CPU, 0.77s total GPU, 0.81s total wall, 362x 
Pass: Batch: 2.127094ms GPU, 0.77s total GPU, 0.77s total wall, 362x
Run:  [289/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.768288ms GPU, 3.784518ms CPU, 1.46s total GPU, 1.51s total wall, 388x 
Pass: Batch: 3.763255ms GPU, 1.46s total GPU, 1.46s total wall, 388x
Run:  [290/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.766779ms GPU, 2.782940ms CPU, 0.91s total GPU, 0.95s total wall, 330x 
Pass: Batch: 2.762795ms GPU, 0.91s total GPU, 0.91s total wall, 330x
Run:  [291/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.514805ms GPU, 3.530921ms CPU, 1.20s total GPU, 1.24s total wall, 342x 
Pass: Batch: 3.511521ms GPU, 1.20s total GPU, 1.20s total wall, 342x
Run:  [292/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.897142ms GPU, 4.913446ms CPU, 2.15s total GPU, 2.21s total wall, 440x 
Pass: Batch: 4.892509ms GPU, 2.15s total GPU, 2.15s total wall, 440x
Run:  [293/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.488942ms GPU, 5.505258ms CPU, 2.70s total GPU, 2.77s total wall, 492x 
Pass: Batch: 5.484442ms GPU, 2.70s total GPU, 2.70s total wall, 492x
Run:  [294/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.461433ms GPU, 4.477787ms CPU, 1.89s total GPU, 1.94s total wall, 424x 
Pass: Batch: 4.458051ms GPU, 1.89s total GPU, 1.89s total wall, 424x
Run:  [295/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.598829ms GPU, 6.615111ms CPU, 2.96s total GPU, 3.02s total wall, 448x 
Pass: Batch: 6.599717ms GPU, 2.96s total GPU, 2.96s total wall, 448x
Run:  [296/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.133108ms GPU, 7.149635ms CPU, 4.37s total GPU, 4.43s total wall, 612x 
Pass: Batch: 7.129608ms GPU, 4.36s total GPU, 4.36s total wall, 612x
Run:  [297/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.532783ms GPU, 9.549211ms CPU, 4.31s total GPU, 4.37s total wall, 452x 
Pass: Batch: 9.529185ms GPU, 4.31s total GPU, 4.31s total wall, 452x
Run:  [298/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.263358ms GPU, 7.279545ms CPU, 2.66s total GPU, 2.70s total wall, 366x 
Pass: Batch: 7.257760ms GPU, 2.66s total GPU, 2.66s total wall, 366x
Run:  [299/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.498974ms GPU, 6.515398ms CPU, 2.22s total GPU, 2.26s total wall, 342x 
Pass: Batch: 6.493202ms GPU, 2.22s total GPU, 2.22s total wall, 342x
Run:  [300/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.200508ms GPU, 8.216869ms CPU, 3.92s total GPU, 3.98s total wall, 478x 
Pass: Batch: 8.197690ms GPU, 3.92s total GPU, 3.92s total wall, 478x
Run:  [301/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.467525ms GPU, 8.483708ms CPU, 3.52s total GPU, 3.57s total wall, 416x 
Pass: Batch: 8.463951ms GPU, 3.52s total GPU, 3.52s total wall, 416x
Run:  [302/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 21.121008ms GPU, 21.137698ms CPU, 11.24s total GPU, 11.31s total wall, 532x 
Pass: Batch: 21.110874ms GPU, 11.23s total GPU, 11.23s total wall, 532x
Run:  [303/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 25.857408ms GPU, 25.874075ms CPU, 14.95s total GPU, 15.02s total wall, 578x 
Pass: Batch: 25.835980ms GPU, 14.93s total GPU, 14.93s total wall, 578x
Run:  [304/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.900114ms GPU, 8.916463ms CPU, 3.36s total GPU, 3.40s total wall, 378x 
Pass: Batch: 8.897766ms GPU, 3.36s total GPU, 3.36s total wall, 378x
Run:  [305/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.995113ms GPU, 9.011327ms CPU, 3.36s total GPU, 3.40s total wall, 374x 
Pass: Batch: 8.991771ms GPU, 3.36s total GPU, 3.36s total wall, 374x
Run:  [306/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.871956ms GPU, 10.888442ms CPU, 5.35s total GPU, 5.42s total wall, 492x 
Pass: Batch: 10.867192ms GPU, 5.35s total GPU, 5.35s total wall, 492x
Run:  [307/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.473698ms GPU, 11.490137ms CPU, 5.83s total GPU, 5.90s total wall, 508x 
Pass: Batch: 11.467714ms GPU, 5.83s total GPU, 5.83s total wall, 508x
Run:  [308/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.798564ms GPU, 14.815032ms CPU, 10.54s total GPU, 10.62s total wall, 712x 
Pass: Batch: 14.787144ms GPU, 10.53s total GPU, 10.53s total wall, 712x
Run:  [309/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.564583ms GPU, 12.581035ms CPU, 8.32s total GPU, 8.41s total wall, 662x 
Pass: Batch: 12.559558ms GPU, 8.31s total GPU, 8.31s total wall, 662x
Run:  [310/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 71.636728ms GPU, 71.654007ms CPU, 15.04s total GPU, 15.07s total wall, 210x 
Pass: Batch: 71.614541ms GPU, 15.04s total GPU, 15.04s total wall, 210x
Run:  [311/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 39.355839ms GPU, 39.372564ms CPU, 14.96s total GPU, 15.01s total wall, 380x 
Pass: Batch: 39.333452ms GPU, 14.95s total GPU, 14.95s total wall, 380x
Run:  [312/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.382712ms GPU, 1.399006ms CPU, 0.14s total GPU, 0.15s total wall, 104x 
Pass: Batch: 1.379158ms GPU, 0.52s total GPU, 0.52s total wall, 379x
Run:  [313/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.364262ms GPU, 1.380502ms CPU, 0.46s total GPU, 0.49s total wall, 336x 
Pass: Batch: 1.360088ms GPU, 0.52s total GPU, 0.52s total wall, 384x
Run:  [314/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.409854ms GPU, 1.426114ms CPU, 0.64s total GPU, 0.69s total wall, 454x 
Pass: Batch: 1.405855ms GPU, 0.64s total GPU, 0.64s total wall, 454x
Run:  [315/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.446716ms GPU, 1.463018ms CPU, 0.60s total GPU, 0.64s total wall, 414x 
Pass: Batch: 1.443212ms GPU, 0.60s total GPU, 0.60s total wall, 414x
Run:  [316/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.385310ms GPU, 1.401492ms CPU, 0.51s total GPU, 0.55s total wall, 368x 
Pass: Batch: 1.382110ms GPU, 0.52s total GPU, 0.52s total wall, 378x
Run:  [317/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.389363ms GPU, 1.405631ms CPU, 0.59s total GPU, 0.63s total wall, 422x 
Pass: Batch: 1.385967ms GPU, 0.58s total GPU, 0.58s total wall, 422x
Run:  [318/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.464377ms GPU, 1.480583ms CPU, 0.96s total GPU, 1.03s total wall, 658x 
Pass: Batch: 1.460982ms GPU, 0.96s total GPU, 0.96s total wall, 658x
Run:  [319/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.401669ms GPU, 1.417887ms CPU, 0.74s total GPU, 0.79s total wall, 526x 
Pass: Batch: 1.398603ms GPU, 0.74s total GPU, 0.74s total wall, 526x
Run:  [320/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.075718ms GPU, 1.091950ms CPU, 0.34s total GPU, 0.37s total wall, 312x 
Pass: Batch: 1.072417ms GPU, 0.52s total GPU, 0.52s total wall, 485x
Run:  [321/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.068195ms GPU, 1.084358ms CPU, 0.33s total GPU, 0.37s total wall, 312x 
Pass: Batch: 1.065035ms GPU, 0.52s total GPU, 0.52s total wall, 491x
Run:  [322/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.739609ms GPU, 1.755736ms CPU, 0.57s total GPU, 0.60s total wall, 326x 
Pass: Batch: 1.735900ms GPU, 0.57s total GPU, 0.57s total wall, 326x
Run:  [323/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.613869ms GPU, 1.630164ms CPU, 0.56s total GPU, 0.60s total wall, 346x 
Pass: Batch: 1.609994ms GPU, 0.56s total GPU, 0.56s total wall, 346x
Run:  [324/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.475717ms GPU, 3.491925ms CPU, 1.16s total GPU, 1.19s total wall, 334x 
Pass: Batch: 3.470790ms GPU, 1.16s total GPU, 1.16s total wall, 334x
Run:  [325/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.548256ms GPU, 3.564526ms CPU, 1.11s total GPU, 1.14s total wall, 312x 
Pass: Batch: 3.543700ms GPU, 1.11s total GPU, 1.11s total wall, 312x
Run:  [326/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.642544ms GPU, 3.658754ms CPU, 1.11s total GPU, 1.14s total wall, 304x 
Pass: Batch: 3.637918ms GPU, 1.11s total GPU, 1.11s total wall, 304x
Run:  [327/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.850037ms GPU, 2.866313ms CPU, 1.24s total GPU, 1.28s total wall, 434x 
Pass: Batch: 2.846585ms GPU, 1.24s total GPU, 1.24s total wall, 434x
Run:  [328/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.211650ms GPU, 2.227951ms CPU, 1.01s total GPU, 1.06s total wall, 456x 
Pass: Batch: 2.207825ms GPU, 1.01s total GPU, 1.01s total wall, 456x
Run:  [329/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.034107ms GPU, 3.050310ms CPU, 0.97s total GPU, 1.00s total wall, 320x 
Pass: Batch: 3.029971ms GPU, 0.97s total GPU, 0.97s total wall, 320x
Run:  [330/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.080676ms GPU, 3.096979ms CPU, 1.24s total GPU, 1.28s total wall, 402x 
Pass: Batch: 3.076605ms GPU, 1.24s total GPU, 1.24s total wall, 402x
Run:  [331/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.125533ms GPU, 4.141713ms CPU, 1.38s total GPU, 1.41s total wall, 334x 
Pass: Batch: 4.121232ms GPU, 1.38s total GPU, 1.38s total wall, 334x
Run:  [332/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.506680ms GPU, 0.523081ms CPU, 0.16s total GPU, 0.19s total wall, 308x 
Pass: Batch: 0.501694ms GPU, 0.52s total GPU, 0.52s total wall, 1032x
Run:  [333/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.911890ms GPU, 0.928103ms CPU, 0.29s total GPU, 0.33s total wall, 322x 
Pass: Batch: 0.908161ms GPU, 0.52s total GPU, 0.52s total wall, 574x
Run:  [334/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.069381ms GPU, 1.085736ms CPU, 0.34s total GPU, 0.38s total wall, 322x 
Pass: Batch: 1.066224ms GPU, 0.52s total GPU, 0.52s total wall, 491x
Run:  [335/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.905216ms GPU, 0.921346ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.901464ms GPU, 0.52s total GPU, 0.52s total wall, 578x
Run:  [336/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.913408ms GPU, 0.929981ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.910248ms GPU, 0.52s total GPU, 0.52s total wall, 573x
Run:  [337/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.846412ms GPU, 0.862677ms CPU, 0.36s total GPU, 0.40s total wall, 424x 
Pass: Batch: 0.842851ms GPU, 0.52s total GPU, 0.52s total wall, 620x
Run:  [338/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.966167ms GPU, 0.982432ms CPU, 0.38s total GPU, 0.42s total wall, 392x 
Pass: Batch: 0.962688ms GPU, 0.52s total GPU, 0.52s total wall, 543x
Run:  [339/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.046527ms GPU, 1.062776ms CPU, 0.47s total GPU, 0.52s total wall, 452x 
Pass: Batch: 1.042861ms GPU, 0.52s total GPU, 0.52s total wall, 501x
Run:  [340/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.174675ms GPU, 1.190930ms CPU, 0.45s total GPU, 0.49s total wall, 380x 
Pass: Batch: 1.171050ms GPU, 0.52s total GPU, 0.52s total wall, 446x
Run:  [341/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.275447ms GPU, 1.291661ms CPU, 0.38s total GPU, 0.41s total wall, 300x 
Pass: Batch: 1.271873ms GPU, 0.52s total GPU, 0.52s total wall, 412x
Run:  [342/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.483097ms GPU, 1.499313ms CPU, 1.03s total GPU, 1.10s total wall, 694x 
Pass: Batch: 1.479162ms GPU, 1.03s total GPU, 1.03s total wall, 694x
Run:  [343/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.809704ms GPU, 0.825946ms CPU, 0.18s total GPU, 0.21s total wall, 226x 
Pass: Batch: 0.805470ms GPU, 0.52s total GPU, 0.52s total wall, 646x
Run:  [344/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.828439ms GPU, 0.844717ms CPU, 0.59s total GPU, 0.67s total wall, 712x 
Pass: Batch: 0.823857ms GPU, 0.59s total GPU, 0.59s total wall, 712x
Run:  [345/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.422528ms GPU, 1.438745ms CPU, 0.44s total GPU, 0.47s total wall, 306x 
Pass: Batch: 1.418922ms GPU, 0.52s total GPU, 0.52s total wall, 368x
Run:  [346/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.348315ms GPU, 2.364550ms CPU, 1.66s total GPU, 1.73s total wall, 706x 
Pass: Batch: 2.344639ms GPU, 1.66s total GPU, 1.66s total wall, 706x
Run:  [347/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.626170ms GPU, 2.642494ms CPU, 0.82s total GPU, 0.86s total wall, 314x 
Pass: Batch: 2.622480ms GPU, 0.82s total GPU, 0.82s total wall, 314x
Run:  [348/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.247640ms GPU, 2.263816ms CPU, 1.04s total GPU, 1.09s total wall, 464x 
Pass: Batch: 2.243855ms GPU, 1.04s total GPU, 1.04s total wall, 464x
Run:  [349/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.489845ms GPU, 1.506086ms CPU, 0.69s total GPU, 0.74s total wall, 462x 
Pass: Batch: 1.486748ms GPU, 0.69s total GPU, 0.69s total wall, 462x
Run:  [350/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.661026ms GPU, 1.677197ms CPU, 0.59s total GPU, 0.63s total wall, 356x 
Pass: Batch: 1.657482ms GPU, 0.59s total GPU, 0.59s total wall, 356x
Run:  [351/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.729190ms GPU, 2.745469ms CPU, 1.10s total GPU, 1.14s total wall, 402x 
Pass: Batch: 2.724879ms GPU, 1.10s total GPU, 1.10s total wall, 402x
Run:  [352/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 10.370734ms GPU, 10.387095ms CPU, 3.82s total GPU, 3.86s total wall, 368x 
Pass: Batch: 10.366302ms GPU, 3.81s total GPU, 3.81s total wall, 368x
Run:  [353/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 12.297385ms GPU, 12.313698ms CPU, 5.63s total GPU, 5.68s total wall, 458x 
Pass: Batch: 12.295101ms GPU, 5.63s total GPU, 5.63s total wall, 458x
Run:  [354/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.053860ms GPU, 3.070171ms CPU, 1.02s total GPU, 1.06s total wall, 334x 
Pass: Batch: 3.050502ms GPU, 1.02s total GPU, 1.02s total wall, 334x
Run:  [355/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.026009ms GPU, 3.042277ms CPU, 1.08s total GPU, 1.12s total wall, 356x 
Pass: Batch: 3.018858ms GPU, 1.07s total GPU, 1.07s total wall, 356x
Run:  [356/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 7.950140ms GPU, 7.966482ms CPU, 2.54s total GPU, 2.58s total wall, 320x 
Pass: Batch: 7.946486ms GPU, 2.54s total GPU, 2.54s total wall, 320x
Run:  [357/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.752579ms GPU, 4.768917ms CPU, 1.45s total GPU, 1.49s total wall, 306x 
Pass: Batch: 4.749178ms GPU, 1.45s total GPU, 1.45s total wall, 306x
Run:  [358/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.116223ms GPU, 2.132439ms CPU, 0.79s total GPU, 0.83s total wall, 372x 
Pass: Batch: 2.111901ms GPU, 0.79s total GPU, 0.79s total wall, 372x
Run:  [359/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.386092ms GPU, 2.402262ms CPU, 0.81s total GPU, 0.85s total wall, 340x 
Pass: Batch: 2.382231ms GPU, 0.81s total GPU, 0.81s total wall, 340x
Run:  [360/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.639799ms GPU, 2.656074ms CPU, 1.16s total GPU, 1.21s total wall, 440x 
Pass: Batch: 2.634477ms GPU, 1.16s total GPU, 1.16s total wall, 440x
Run:  [361/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.823769ms GPU, 2.840039ms CPU, 0.98s total GPU, 1.01s total wall, 346x 
Pass: Batch: 2.818462ms GPU, 0.98s total GPU, 0.98s total wall, 346x
Run:  [362/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.649712ms GPU, 3.665948ms CPU, 1.16s total GPU, 1.19s total wall, 318x 
Pass: Batch: 3.646042ms GPU, 1.16s total GPU, 1.16s total wall, 318x
Run:  [363/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.866067ms GPU, 3.882290ms CPU, 1.65s total GPU, 1.69s total wall, 426x 
Pass: Batch: 3.847709ms GPU, 1.64s total GPU, 1.64s total wall, 426x
Run:  [364/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 25.934057ms GPU, 25.950598ms CPU, 8.92s total GPU, 8.96s total wall, 344x 
Pass: Batch: 25.932389ms GPU, 8.92s total GPU, 8.92s total wall, 344x
Run:  [365/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 14.968964ms GPU, 14.985309ms CPU, 5.36s total GPU, 5.39s total wall, 358x 
Pass: Batch: 14.965180ms GPU, 5.36s total GPU, 5.36s total wall, 358x
Run:  [366/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.538763ms GPU, 1.554922ms CPU, 0.75s total GPU, 0.80s total wall, 490x 
Pass: Batch: 1.534406ms GPU, 0.75s total GPU, 0.75s total wall, 490x
Run:  [367/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.539637ms GPU, 1.555890ms CPU, 0.89s total GPU, 0.94s total wall, 576x 
Pass: Batch: 1.537028ms GPU, 0.89s total GPU, 0.89s total wall, 576x
Run:  [368/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.581924ms GPU, 1.598126ms CPU, 0.64s total GPU, 0.68s total wall, 406x 
Pass: Batch: 1.578685ms GPU, 0.64s total GPU, 0.64s total wall, 406x
Run:  [369/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.512916ms GPU, 2.529113ms CPU, 0.78s total GPU, 0.81s total wall, 310x 
Pass: Batch: 2.508823ms GPU, 0.78s total GPU, 0.78s total wall, 310x
Run:  [370/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.482581ms GPU, 1.498765ms CPU, 0.64s total GPU, 0.68s total wall, 434x 
Pass: Batch: 1.478835ms GPU, 0.64s total GPU, 0.64s total wall, 434x
Run:  [371/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.489473ms GPU, 1.505729ms CPU, 0.46s total GPU, 0.49s total wall, 310x 
Pass: Batch: 1.485381ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [372/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.561034ms GPU, 1.577331ms CPU, 0.55s total GPU, 0.59s total wall, 354x 
Pass: Batch: 1.556940ms GPU, 0.55s total GPU, 0.55s total wall, 354x
Run:  [373/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.541335ms GPU, 2.557530ms CPU, 0.86s total GPU, 0.90s total wall, 340x 
Pass: Batch: 2.538460ms GPU, 0.86s total GPU, 0.86s total wall, 340x
Run:  [374/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.272592ms GPU, 3.288772ms CPU, 1.65s total GPU, 1.70s total wall, 504x 
Pass: Batch: 3.269144ms GPU, 1.65s total GPU, 1.65s total wall, 504x
Run:  [375/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.222642ms GPU, 3.238856ms CPU, 1.06s total GPU, 1.09s total wall, 328x 
Pass: Batch: 3.219262ms GPU, 1.06s total GPU, 1.06s total wall, 328x
Run:  [376/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.688397ms GPU, 3.704672ms CPU, 1.48s total GPU, 1.52s total wall, 402x 
Pass: Batch: 3.684647ms GPU, 1.48s total GPU, 1.48s total wall, 402x
Run:  [377/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.427041ms GPU, 3.443213ms CPU, 1.76s total GPU, 1.81s total wall, 514x 
Pass: Batch: 3.422830ms GPU, 1.76s total GPU, 1.76s total wall, 514x
Run:  [378/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.007408ms GPU, 3.023633ms CPU, 1.13s total GPU, 1.17s total wall, 376x 
Pass: Batch: 3.005829ms GPU, 1.13s total GPU, 1.13s total wall, 376x
Run:  [379/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.001981ms GPU, 3.018192ms CPU, 1.05s total GPU, 1.08s total wall, 350x 
Pass: Batch: 3.000159ms GPU, 1.05s total GPU, 1.05s total wall, 350x
Run:  [380/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.168194ms GPU, 3.184510ms CPU, 1.03s total GPU, 1.06s total wall, 326x 
Pass: Batch: 3.166805ms GPU, 1.03s total GPU, 1.03s total wall, 326x
Run:  [381/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.656319ms GPU, 2.672579ms CPU, 0.85s total GPU, 0.88s total wall, 320x 
Pass: Batch: 2.654288ms GPU, 0.85s total GPU, 0.85s total wall, 320x
Run:  [382/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.286675ms GPU, 3.302977ms CPU, 1.24s total GPU, 1.27s total wall, 376x 
Pass: Batch: 3.282593ms GPU, 1.23s total GPU, 1.23s total wall, 376x
Run:  [383/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.996472ms GPU, 3.012839ms CPU, 1.13s total GPU, 1.17s total wall, 378x 
Pass: Batch: 2.992635ms GPU, 1.13s total GPU, 1.13s total wall, 378x
Run:  [384/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.543379ms GPU, 4.559564ms CPU, 2.11s total GPU, 2.15s total wall, 464x 
Pass: Batch: 4.540211ms GPU, 2.11s total GPU, 2.11s total wall, 464x
Run:  [385/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.556308ms GPU, 4.572552ms CPU, 2.42s total GPU, 2.48s total wall, 532x 
Pass: Batch: 4.554494ms GPU, 2.42s total GPU, 2.42s total wall, 532x
Run:  [386/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.546697ms GPU, 0.562865ms CPU, 0.22s total GPU, 0.26s total wall, 408x 
Pass: Batch: 0.542054ms GPU, 0.52s total GPU, 0.52s total wall, 955x
Run:  [387/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.956672ms GPU, 0.972862ms CPU, 0.30s total GPU, 0.33s total wall, 316x 
Pass: Batch: 0.952748ms GPU, 0.52s total GPU, 0.52s total wall, 545x
Run:  [388/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.118361ms GPU, 1.134610ms CPU, 0.39s total GPU, 0.43s total wall, 352x 
Pass: Batch: 1.115186ms GPU, 0.52s total GPU, 0.52s total wall, 469x
Run:  [389/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.895367ms GPU, 0.911462ms CPU, 0.57s total GPU, 0.63s total wall, 632x 
Pass: Batch: 0.889973ms GPU, 0.56s total GPU, 0.56s total wall, 632x
Run:  [390/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.045421ms GPU, 1.061697ms CPU, 0.46s total GPU, 0.50s total wall, 438x 
Pass: Batch: 1.041408ms GPU, 0.52s total GPU, 0.52s total wall, 501x
Run:  [391/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.063449ms GPU, 1.079703ms CPU, 0.34s total GPU, 0.37s total wall, 320x 
Pass: Batch: 1.059392ms GPU, 0.52s total GPU, 0.52s total wall, 491x
Run:  [392/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.266657ms GPU, 1.282835ms CPU, 0.38s total GPU, 0.41s total wall, 302x 
Pass: Batch: 1.263111ms GPU, 0.52s total GPU, 0.52s total wall, 412x
Run:  [393/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.254424ms GPU, 1.270591ms CPU, 0.38s total GPU, 0.41s total wall, 304x 
Pass: Batch: 1.250864ms GPU, 0.52s total GPU, 0.52s total wall, 417x
Run:  [394/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.467996ms GPU, 1.484220ms CPU, 0.44s total GPU, 0.47s total wall, 300x 
Pass: Batch: 1.464280ms GPU, 0.52s total GPU, 0.52s total wall, 357x
Run:  [395/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.723489ms GPU, 1.739639ms CPU, 0.63s total GPU, 0.67s total wall, 366x 
Pass: Batch: 1.719699ms GPU, 0.63s total GPU, 0.63s total wall, 366x
Run:  [396/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.930233ms GPU, 1.946474ms CPU, 0.75s total GPU, 0.79s total wall, 390x 
Pass: Batch: 1.926674ms GPU, 0.75s total GPU, 0.75s total wall, 390x
Run:  [397/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.297340ms GPU, 2.313569ms CPU, 0.78s total GPU, 0.81s total wall, 340x 
Pass: Batch: 2.293209ms GPU, 0.78s total GPU, 0.78s total wall, 340x
Run:  [398/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.233225ms GPU, 2.249412ms CPU, 0.88s total GPU, 0.92s total wall, 394x 
Pass: Batch: 2.229885ms GPU, 0.88s total GPU, 0.88s total wall, 394x
Run:  [399/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.580850ms GPU, 1.597085ms CPU, 0.51s total GPU, 0.54s total wall, 322x 
Pass: Batch: 1.578046ms GPU, 0.52s total GPU, 0.52s total wall, 332x
Run:  [400/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.626968ms GPU, 3.643246ms CPU, 1.10s total GPU, 1.12s total wall, 302x 
Pass: Batch: 3.622237ms GPU, 1.09s total GPU, 1.09s total wall, 302x
Run:  [401/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.959119ms GPU, 3.975411ms CPU, 2.53s total GPU, 2.59s total wall, 638x 
Pass: Batch: 3.954707ms GPU, 2.52s total GPU, 2.52s total wall, 638x
Run:  [402/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.228390ms GPU, 2.244478ms CPU, 0.67s total GPU, 0.70s total wall, 302x 
Pass: Batch: 2.223745ms GPU, 0.67s total GPU, 0.67s total wall, 302x
Run:  [403/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.925898ms GPU, 6.942214ms CPU, 3.44s total GPU, 3.48s total wall, 496x 
Pass: Batch: 6.924749ms GPU, 3.43s total GPU, 3.43s total wall, 496x
Run:  [404/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 8.249064ms GPU, 8.265431ms CPU, 3.20s total GPU, 3.24s total wall, 388x 
Pass: Batch: 8.247372ms GPU, 3.20s total GPU, 3.20s total wall, 388x
Run:  [405/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.341071ms GPU, 6.357344ms CPU, 2.21s total GPU, 2.24s total wall, 348x 
Pass: Batch: 6.338069ms GPU, 2.21s total GPU, 2.21s total wall, 348x
Run:  [406/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 33.149517ms GPU, 33.166208ms CPU, 14.98s total GPU, 15.03s total wall, 452x 
Pass: Batch: 33.143718ms GPU, 14.98s total GPU, 14.98s total wall, 452x
Run:  [407/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 33.086715ms GPU, 33.101849ms CPU, 11.91s total GPU, 11.95s total wall, 360x 
Pass: Batch: 33.083243ms GPU, 11.91s total GPU, 11.91s total wall, 360x
Run:  [408/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 16.079798ms GPU, 16.094658ms CPU, 7.27s total GPU, 7.31s total wall, 452x 
Pass: Batch: 16.068930ms GPU, 7.26s total GPU, 7.26s total wall, 452x
Run:  [409/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.244290ms GPU, 6.258923ms CPU, 2.39s total GPU, 2.42s total wall, 382x 
Pass: Batch: 6.239398ms GPU, 2.38s total GPU, 2.38s total wall, 382x
Run:  [410/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 16.796035ms GPU, 16.810820ms CPU, 9.24s total GPU, 9.29s total wall, 550x 
Pass: Batch: 16.791598ms GPU, 9.24s total GPU, 9.24s total wall, 550x
Run:  [411/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 22.242948ms GPU, 22.257774ms CPU, 8.23s total GPU, 8.26s total wall, 370x 
Pass: Batch: 22.235188ms GPU, 8.23s total GPU, 8.23s total wall, 370x
Run:  [412/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 8.096858ms GPU, 8.111619ms CPU, 4.47s total GPU, 4.52s total wall, 552x 
Pass: Batch: 8.094260ms GPU, 4.47s total GPU, 4.47s total wall, 552x
Run:  [413/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 8.349530ms GPU, 8.364186ms CPU, 4.38s total GPU, 4.43s total wall, 524x 
Pass: Batch: 8.346937ms GPU, 4.37s total GPU, 4.37s total wall, 524x
Run:  [414/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 10.257445ms GPU, 10.272140ms CPU, 4.27s total GPU, 4.31s total wall, 416x 
Pass: Batch: 10.252778ms GPU, 4.27s total GPU, 4.27s total wall, 416x
Run:  [415/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 10.521081ms GPU, 10.535788ms CPU, 3.51s total GPU, 3.55s total wall, 334x 
Pass: Batch: 10.515974ms GPU, 3.51s total GPU, 3.51s total wall, 334x
Run:  [416/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 11.537379ms GPU, 11.552106ms CPU, 4.04s total GPU, 4.07s total wall, 350x 
Pass: Batch: 11.533165ms GPU, 4.04s total GPU, 4.04s total wall, 350x
Run:  [417/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 11.546695ms GPU, 11.561345ms CPU, 3.65s total GPU, 3.68s total wall, 316x 
Pass: Batch: 11.542644ms GPU, 3.65s total GPU, 3.65s total wall, 316x
Run:  [418/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 52.495356ms GPU, 52.510584ms CPU, 15.01s total GPU, 15.05s total wall, 286x 
Pass: Batch: 52.463107ms GPU, 15.00s total GPU, 15.00s total wall, 286x
Run:  [419/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 27.424183ms GPU, 27.439113ms CPU, 14.95s total GPU, 15.01s total wall, 545x 
Pass: Batch: 27.411901ms GPU, 14.94s total GPU, 14.94s total wall, 545x
Run:  [420/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.707860ms GPU, 2.722628ms CPU, 1.49s total GPU, 1.56s total wall, 550x 
Pass: Batch: 2.706173ms GPU, 1.49s total GPU, 1.49s total wall, 550x
Run:  [421/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.836412ms GPU, 2.852680ms CPU, 1.11s total GPU, 1.16s total wall, 392x 
Pass: Batch: 2.834560ms GPU, 1.11s total GPU, 1.11s total wall, 392x
Run:  [422/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.911388ms GPU, 2.927792ms CPU, 1.12s total GPU, 1.17s total wall, 386x 
Pass: Batch: 2.909553ms GPU, 1.12s total GPU, 1.12s total wall, 386x
Run:  [423/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.314098ms GPU, 3.330337ms CPU, 1.23s total GPU, 1.28s total wall, 372x 
Pass: Batch: 3.313529ms GPU, 1.23s total GPU, 1.23s total wall, 372x
Run:  [424/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.830033ms GPU, 1.846290ms CPU, 0.70s total GPU, 0.74s total wall, 380x 
Pass: Batch: 1.830847ms GPU, 0.70s total GPU, 0.70s total wall, 380x
Run:  [425/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.942628ms GPU, 1.958702ms CPU, 0.80s total GPU, 0.85s total wall, 410x 
Pass: Batch: 1.942855ms GPU, 0.80s total GPU, 0.80s total wall, 410x
Run:  [426/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.916556ms GPU, 1.932669ms CPU, 1.34s total GPU, 1.43s total wall, 700x 
Pass: Batch: 1.916290ms GPU, 1.34s total GPU, 1.34s total wall, 700x
Run:  [427/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.083722ms GPU, 2.099926ms CPU, 0.78s total GPU, 0.83s total wall, 374x 
Pass: Batch: 2.083949ms GPU, 0.78s total GPU, 0.78s total wall, 374x
Run:  [428/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.918016ms GPU, 1.934118ms CPU, 0.79s total GPU, 0.84s total wall, 412x 
Pass: Batch: 1.916458ms GPU, 0.79s total GPU, 0.79s total wall, 412x
Run:  [429/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.832507ms GPU, 1.848686ms CPU, 0.75s total GPU, 0.80s total wall, 412x 
Pass: Batch: 1.831782ms GPU, 0.75s total GPU, 0.75s total wall, 412x
Run:  [430/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.538783ms GPU, 2.554908ms CPU, 1.05s total GPU, 1.10s total wall, 414x 
Pass: Batch: 2.536698ms GPU, 1.05s total GPU, 1.05s total wall, 414x
Run:  [431/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.693494ms GPU, 2.709813ms CPU, 0.90s total GPU, 0.94s total wall, 334x 
Pass: Batch: 2.690508ms GPU, 0.90s total GPU, 0.90s total wall, 334x
Run:  [432/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.952213ms GPU, 1.968409ms CPU, 0.99s total GPU, 1.05s total wall, 506x 
Pass: Batch: 1.950536ms GPU, 0.99s total GPU, 0.99s total wall, 506x
Run:  [433/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.039371ms GPU, 2.055617ms CPU, 0.73s total GPU, 0.78s total wall, 360x 
Pass: Batch: 2.037936ms GPU, 0.73s total GPU, 0.73s total wall, 360x
Run:  [434/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.872494ms GPU, 2.888740ms CPU, 1.08s total GPU, 1.13s total wall, 376x 
Pass: Batch: 2.868597ms GPU, 1.08s total GPU, 1.08s total wall, 376x
Run:  [435/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.423260ms GPU, 2.439512ms CPU, 0.84s total GPU, 0.89s total wall, 348x 
Pass: Batch: 2.423455ms GPU, 0.84s total GPU, 0.84s total wall, 348x
Run:  [436/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.564295ms GPU, 2.579087ms CPU, 1.08s total GPU, 1.14s total wall, 422x 
Pass: Batch: 2.563349ms GPU, 1.08s total GPU, 1.08s total wall, 422x
Run:  [437/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.935747ms GPU, 4.951813ms CPU, 1.65s total GPU, 1.69s total wall, 334x 
Pass: Batch: 4.934141ms GPU, 1.65s total GPU, 1.65s total wall, 334x
Run:  [438/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.548590ms GPU, 4.564765ms CPU, 1.86s total GPU, 1.90s total wall, 408x 
Pass: Batch: 4.546645ms GPU, 1.86s total GPU, 1.86s total wall, 408x
Run:  [439/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.037143ms GPU, 7.051933ms CPU, 4.93s total GPU, 5.00s total wall, 700x 
Pass: Batch: 7.038868ms GPU, 4.93s total GPU, 4.93s total wall, 700x
Run:  [440/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.462829ms GPU, 1.477297ms CPU, 0.54s total GPU, 0.58s total wall, 368x 
Pass: Batch: 1.461387ms GPU, 0.54s total GPU, 0.54s total wall, 368x
Run:  [441/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.228207ms GPU, 1.244512ms CPU, 0.51s total GPU, 0.55s total wall, 412x 
Pass: Batch: 1.224851ms GPU, 0.52s total GPU, 0.52s total wall, 426x
Run:  [442/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.507998ms GPU, 1.524154ms CPU, 0.60s total GPU, 0.65s total wall, 400x 
Pass: Batch: 1.504627ms GPU, 0.60s total GPU, 0.60s total wall, 400x
Run:  [443/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.195605ms GPU, 1.211879ms CPU, 0.44s total GPU, 0.48s total wall, 368x 
Pass: Batch: 1.191920ms GPU, 0.52s total GPU, 0.52s total wall, 438x
Run:  [444/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.537032ms GPU, 1.553317ms CPU, 0.55s total GPU, 0.59s total wall, 358x 
Pass: Batch: 1.533712ms GPU, 0.55s total GPU, 0.55s total wall, 358x
Run:  [445/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.393631ms GPU, 1.409826ms CPU, 0.43s total GPU, 0.46s total wall, 306x 
Pass: Batch: 1.390227ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [446/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.569701ms GPU, 1.585922ms CPU, 0.51s total GPU, 0.55s total wall, 328x 
Pass: Batch: 1.566346ms GPU, 0.52s total GPU, 0.52s total wall, 334x
Run:  [447/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.704123ms GPU, 1.720365ms CPU, 0.65s total GPU, 0.69s total wall, 380x 
Pass: Batch: 1.700993ms GPU, 0.65s total GPU, 0.65s total wall, 380x
Run:  [448/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.851466ms GPU, 1.867703ms CPU, 1.31s total GPU, 1.39s total wall, 710x 
Pass: Batch: 1.848078ms GPU, 1.31s total GPU, 1.31s total wall, 710x
Run:  [449/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.462379ms GPU, 1.478576ms CPU, 0.43s total GPU, 0.46s total wall, 294x 
Pass: Batch: 1.458465ms GPU, 0.52s total GPU, 0.52s total wall, 358x
Run:  [450/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.664779ms GPU, 1.681102ms CPU, 0.60s total GPU, 0.64s total wall, 360x 
Pass: Batch: 1.660851ms GPU, 0.60s total GPU, 0.60s total wall, 360x
Run:  [451/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.495326ms GPU, 1.511494ms CPU, 0.54s total GPU, 0.59s total wall, 364x 
Pass: Batch: 1.493332ms GPU, 0.54s total GPU, 0.54s total wall, 364x
Run:  [452/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.429118ms GPU, 2.445264ms CPU, 1.18s total GPU, 1.24s total wall, 484x 
Pass: Batch: 2.427371ms GPU, 1.17s total GPU, 1.17s total wall, 484x
Run:  [453/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.803915ms GPU, 2.820147ms CPU, 1.65s total GPU, 1.73s total wall, 588x 
Pass: Batch: 2.802535ms GPU, 1.65s total GPU, 1.65s total wall, 588x
Run:  [454/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.124333ms GPU, 4.140576ms CPU, 1.87s total GPU, 1.93s total wall, 454x 
Pass: Batch: 4.122890ms GPU, 1.87s total GPU, 1.87s total wall, 454x
Run:  [455/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.739930ms GPU, 4.756336ms CPU, 1.70s total GPU, 1.75s total wall, 358x 
Pass: Batch: 4.737968ms GPU, 1.70s total GPU, 1.70s total wall, 358x
Run:  [456/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.387299ms GPU, 4.403650ms CPU, 2.36s total GPU, 2.42s total wall, 538x 
Pass: Batch: 4.383002ms GPU, 2.36s total GPU, 2.36s total wall, 538x
Run:  [457/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.008179ms GPU, 3.024396ms CPU, 0.94s total GPU, 0.99s total wall, 314x 
Pass: Batch: 3.007795ms GPU, 0.94s total GPU, 0.94s total wall, 314x
Run:  [458/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.201738ms GPU, 3.218024ms CPU, 1.33s total GPU, 1.37s total wall, 414x 
Pass: Batch: 3.198152ms GPU, 1.32s total GPU, 1.32s total wall, 414x
Run:  [459/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.626246ms GPU, 2.642421ms CPU, 0.95s total GPU, 0.99s total wall, 362x 
Pass: Batch: 2.624238ms GPU, 0.95s total GPU, 0.95s total wall, 362x
Run:  [460/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.208833ms GPU, 4.225111ms CPU, 1.42s total GPU, 1.46s total wall, 338x 
Pass: Batch: 4.200772ms GPU, 1.42s total GPU, 1.42s total wall, 338x
Run:  [461/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.426752ms GPU, 4.443091ms CPU, 1.56s total GPU, 1.60s total wall, 352x 
Pass: Batch: 4.420777ms GPU, 1.56s total GPU, 1.56s total wall, 352x
Run:  [462/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.418642ms GPU, 3.434936ms CPU, 1.32s total GPU, 1.37s total wall, 386x 
Pass: Batch: 3.411597ms GPU, 1.32s total GPU, 1.32s total wall, 386x
Run:  [463/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.381734ms GPU, 4.397865ms CPU, 2.22s total GPU, 2.27s total wall, 506x 
Pass: Batch: 4.379725ms GPU, 2.22s total GPU, 2.22s total wall, 506x
Run:  [464/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.733653ms GPU, 8.748499ms CPU, 4.35s total GPU, 4.41s total wall, 498x 
Pass: Batch: 8.730381ms GPU, 4.35s total GPU, 4.35s total wall, 498x
Run:  [465/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.738639ms GPU, 4.754881ms CPU, 1.65s total GPU, 1.69s total wall, 348x 
Pass: Batch: 4.736756ms GPU, 1.65s total GPU, 1.65s total wall, 348x
Run:  [466/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.201352ms GPU, 2.217507ms CPU, 0.66s total GPU, 0.70s total wall, 302x 
Pass: Batch: 2.199020ms GPU, 0.66s total GPU, 0.66s total wall, 302x
Run:  [467/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.452670ms GPU, 2.468894ms CPU, 0.76s total GPU, 0.79s total wall, 310x 
Pass: Batch: 2.450075ms GPU, 0.76s total GPU, 0.76s total wall, 310x
Run:  [468/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.756070ms GPU, 2.772223ms CPU, 0.89s total GPU, 0.92s total wall, 322x 
Pass: Batch: 2.753685ms GPU, 0.89s total GPU, 0.89s total wall, 322x
Run:  [469/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.209630ms GPU, 3.225855ms CPU, 1.10s total GPU, 1.15s total wall, 344x 
Pass: Batch: 3.207299ms GPU, 1.10s total GPU, 1.10s total wall, 344x
Run:  [470/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.047066ms GPU, 4.063346ms CPU, 1.76s total GPU, 1.82s total wall, 436x 
Pass: Batch: 4.044854ms GPU, 1.76s total GPU, 1.76s total wall, 436x
Run:  [471/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.104079ms GPU, 4.120486ms CPU, 2.09s total GPU, 2.16s total wall, 510x 
Pass: Batch: 4.101765ms GPU, 2.09s total GPU, 2.09s total wall, 510x
Run:  [472/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 26.199064ms GPU, 26.215641ms CPU, 9.64s total GPU, 9.68s total wall, 368x 
Pass: Batch: 26.197387ms GPU, 9.64s total GPU, 9.64s total wall, 368x
Run:  [473/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 15.656536ms GPU, 15.672884ms CPU, 9.46s total GPU, 9.53s total wall, 604x 
Pass: Batch: 15.645239ms GPU, 9.45s total GPU, 9.45s total wall, 604x
Run:  [474/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.666338ms GPU, 3.682611ms CPU, 1.44s total GPU, 1.49s total wall, 392x 
Pass: Batch: 3.661855ms GPU, 1.44s total GPU, 1.44s total wall, 392x
Run:  [475/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.890883ms GPU, 3.907159ms CPU, 1.61s total GPU, 1.66s total wall, 414x 
Pass: Batch: 3.888442ms GPU, 1.61s total GPU, 1.61s total wall, 414x
Run:  [476/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.973815ms GPU, 3.990169ms CPU, 1.71s total GPU, 1.76s total wall, 430x 
Pass: Batch: 3.969439ms GPU, 1.71s total GPU, 1.71s total wall, 430x
Run:  [477/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.973673ms GPU, 5.989948ms CPU, 2.71s total GPU, 2.77s total wall, 454x 
Pass: Batch: 5.970543ms GPU, 2.71s total GPU, 2.71s total wall, 454x
Run:  [478/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.088150ms GPU, 2.104420ms CPU, 0.78s total GPU, 0.82s total wall, 372x 
Pass: Batch: 2.084820ms GPU, 0.78s total GPU, 0.78s total wall, 372x
Run:  [479/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.223892ms GPU, 2.240088ms CPU, 0.74s total GPU, 0.78s total wall, 334x 
Pass: Batch: 2.221439ms GPU, 0.74s total GPU, 0.74s total wall, 334x
Run:  [480/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.170121ms GPU, 2.186366ms CPU, 0.80s total GPU, 0.84s total wall, 370x 
Pass: Batch: 2.166917ms GPU, 0.80s total GPU, 0.80s total wall, 370x
Run:  [481/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.573962ms GPU, 2.590113ms CPU, 1.35s total GPU, 1.42s total wall, 526x 
Pass: Batch: 2.569804ms GPU, 1.35s total GPU, 1.35s total wall, 526x
Run:  [482/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.255721ms GPU, 2.272035ms CPU, 0.96s total GPU, 1.02s total wall, 426x 
Pass: Batch: 2.251855ms GPU, 0.96s total GPU, 0.96s total wall, 426x
Run:  [483/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.227024ms GPU, 2.241871ms CPU, 0.71s total GPU, 0.75s total wall, 320x 
Pass: Batch: 2.224634ms GPU, 0.71s total GPU, 0.71s total wall, 320x
Run:  [484/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.149226ms GPU, 3.165462ms CPU, 1.78s total GPU, 1.84s total wall, 564x 
Pass: Batch: 3.146255ms GPU, 1.77s total GPU, 1.77s total wall, 564x
Run:  [485/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.359851ms GPU, 3.376327ms CPU, 1.85s total GPU, 1.93s total wall, 552x 
Pass: Batch: 3.355501ms GPU, 1.85s total GPU, 1.85s total wall, 552x
Run:  [486/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.227873ms GPU, 2.243971ms CPU, 0.99s total GPU, 1.05s total wall, 446x 
Pass: Batch: 2.221729ms GPU, 0.99s total GPU, 0.99s total wall, 446x
Run:  [487/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.239416ms GPU, 2.255620ms CPU, 0.93s total GPU, 0.98s total wall, 416x 
Pass: Batch: 2.235527ms GPU, 0.93s total GPU, 0.93s total wall, 416x
Run:  [488/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.297047ms GPU, 3.313356ms CPU, 1.25s total GPU, 1.30s total wall, 378x 
Pass: Batch: 3.290426ms GPU, 1.24s total GPU, 1.24s total wall, 378x
Run:  [489/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.936515ms GPU, 2.952713ms CPU, 1.39s total GPU, 1.45s total wall, 472x 
Pass: Batch: 2.932888ms GPU, 1.38s total GPU, 1.38s total wall, 472x
Run:  [490/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.095789ms GPU, 3.111968ms CPU, 1.11s total GPU, 1.16s total wall, 358x 
Pass: Batch: 3.093693ms GPU, 1.11s total GPU, 1.11s total wall, 358x
Run:  [491/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.438801ms GPU, 5.454973ms CPU, 2.27s total GPU, 2.32s total wall, 418x 
Pass: Batch: 5.435691ms GPU, 2.27s total GPU, 2.27s total wall, 418x
Run:  [492/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.960678ms GPU, 5.976903ms CPU, 1.94s total GPU, 1.98s total wall, 326x 
Pass: Batch: 5.957513ms GPU, 1.94s total GPU, 1.94s total wall, 326x
Run:  [493/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.744782ms GPU, 8.761148ms CPU, 4.13s total GPU, 4.18s total wall, 472x 
Pass: Batch: 8.739864ms GPU, 4.13s total GPU, 4.13s total wall, 472x
Run:  [494/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.641278ms GPU, 1.657695ms CPU, 0.89s total GPU, 0.95s total wall, 542x 
Pass: Batch: 1.638283ms GPU, 0.89s total GPU, 0.89s total wall, 542x
Run:  [495/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.302874ms GPU, 1.319264ms CPU, 0.27s total GPU, 0.29s total wall, 206x 
Pass: Batch: 1.299428ms GPU, 0.52s total GPU, 0.52s total wall, 402x
Run:  [496/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.592296ms GPU, 1.608640ms CPU, 0.51s total GPU, 0.54s total wall, 322x 
Pass: Batch: 1.588901ms GPU, 0.52s total GPU, 0.52s total wall, 328x
Run:  [497/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.449136ms GPU, 1.465336ms CPU, 0.46s total GPU, 0.49s total wall, 318x 
Pass: Batch: 1.446206ms GPU, 0.52s total GPU, 0.52s total wall, 361x
Run:  [498/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.729021ms GPU, 1.745229ms CPU, 0.74s total GPU, 0.78s total wall, 428x 
Pass: Batch: 1.726136ms GPU, 0.74s total GPU, 0.74s total wall, 428x
Run:  [499/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.672285ms GPU, 1.686832ms CPU, 0.54s total GPU, 0.57s total wall, 324x 
Pass: Batch: 1.669585ms GPU, 0.54s total GPU, 0.54s total wall, 324x
Run:  [500/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.874376ms GPU, 1.890728ms CPU, 0.67s total GPU, 0.70s total wall, 356x 
Pass: Batch: 1.871389ms GPU, 0.67s total GPU, 0.67s total wall, 356x
Run:  [501/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.979428ms GPU, 1.995591ms CPU, 0.63s total GPU, 0.66s total wall, 316x 
Pass: Batch: 1.976297ms GPU, 0.62s total GPU, 0.62s total wall, 316x
Run:  [502/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.166854ms GPU, 2.183159ms CPU, 0.66s total GPU, 0.69s total wall, 304x 
Pass: Batch: 2.163658ms GPU, 0.66s total GPU, 0.66s total wall, 304x
Run:  [503/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 1.924310ms GPU, 1.940557ms CPU, 0.58s total GPU, 0.61s total wall, 302x 
Pass: Batch: 1.920777ms GPU, 0.58s total GPU, 0.58s total wall, 302x
Run:  [504/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.131649ms GPU, 2.147811ms CPU, 0.93s total GPU, 0.97s total wall, 436x 
Pass: Batch: 2.127879ms GPU, 0.93s total GPU, 0.93s total wall, 436x
Run:  [505/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.764717ms GPU, 3.781004ms CPU, 1.44s total GPU, 1.49s total wall, 382x 
Pass: Batch: 3.760479ms GPU, 1.44s total GPU, 1.44s total wall, 382x
Run:  [506/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.777428ms GPU, 2.793691ms CPU, 1.09s total GPU, 1.14s total wall, 394x 
Pass: Batch: 2.775035ms GPU, 1.09s total GPU, 1.09s total wall, 394x
Run:  [507/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.512783ms GPU, 3.529079ms CPU, 1.11s total GPU, 1.15s total wall, 316x 
Pass: Batch: 3.510049ms GPU, 1.11s total GPU, 1.11s total wall, 316x
Run:  [508/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.887787ms GPU, 4.904177ms CPU, 1.81s total GPU, 1.85s total wall, 370x 
Pass: Batch: 4.887892ms GPU, 1.81s total GPU, 1.81s total wall, 370x
Run:  [509/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.478535ms GPU, 5.494824ms CPU, 1.99s total GPU, 2.04s total wall, 364x 
Pass: Batch: 5.474768ms GPU, 1.99s total GPU, 1.99s total wall, 364x
Run:  [510/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.458296ms GPU, 4.474626ms CPU, 1.97s total GPU, 2.02s total wall, 442x 
Pass: Batch: 4.456080ms GPU, 1.97s total GPU, 1.97s total wall, 442x
Run:  [511/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.605140ms GPU, 6.621524ms CPU, 4.49s total GPU, 4.58s total wall, 680x 
Pass: Batch: 6.597846ms GPU, 4.49s total GPU, 4.49s total wall, 680x
Run:  [512/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.137996ms GPU, 7.154469ms CPU, 3.53s total GPU, 3.58s total wall, 494x 
Pass: Batch: 7.134229ms GPU, 3.52s total GPU, 3.52s total wall, 494x
Run:  [513/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.533771ms GPU, 9.550254ms CPU, 3.95s total GPU, 4.00s total wall, 414x 
Pass: Batch: 9.528602ms GPU, 3.94s total GPU, 3.94s total wall, 414x
Run:  [514/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.267659ms GPU, 7.283944ms CPU, 4.74s total GPU, 4.81s total wall, 652x 
Pass: Batch: 7.262493ms GPU, 4.74s total GPU, 4.74s total wall, 652x
Run:  [515/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.493223ms GPU, 6.509511ms CPU, 3.32s total GPU, 3.38s total wall, 512x 
Pass: Batch: 6.486936ms GPU, 3.32s total GPU, 3.32s total wall, 512x
Run:  [516/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.197250ms GPU, 8.213753ms CPU, 3.08s total GPU, 3.13s total wall, 376x 
Pass: Batch: 8.193612ms GPU, 3.08s total GPU, 3.08s total wall, 376x
Run:  [517/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.454638ms GPU, 8.470832ms CPU, 2.91s total GPU, 2.95s total wall, 344x 
Pass: Batch: 8.448283ms GPU, 2.91s total GPU, 2.91s total wall, 344x
Run:  [518/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 21.045604ms GPU, 21.062269ms CPU, 12.12s total GPU, 12.20s total wall, 576x 
Pass: Batch: 21.039742ms GPU, 12.12s total GPU, 12.12s total wall, 576x
Run:  [519/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 25.888274ms GPU, 25.904994ms CPU, 14.94s total GPU, 15.02s total wall, 577x 
Pass: Batch: 25.875406ms GPU, 14.93s total GPU, 14.93s total wall, 577x
Run:  [520/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.894205ms GPU, 8.910472ms CPU, 3.70s total GPU, 3.74s total wall, 416x 
Pass: Batch: 8.891267ms GPU, 3.70s total GPU, 3.70s total wall, 416x
Run:  [521/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.996833ms GPU, 9.013236ms CPU, 3.31s total GPU, 3.35s total wall, 368x 
Pass: Batch: 8.993553ms GPU, 3.31s total GPU, 3.31s total wall, 368x
Run:  [522/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.863166ms GPU, 10.879669ms CPU, 6.74s total GPU, 6.82s total wall, 620x 
Pass: Batch: 10.857292ms GPU, 6.73s total GPU, 6.73s total wall, 620x
Run:  [523/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.488001ms GPU, 11.504608ms CPU, 6.94s total GPU, 7.02s total wall, 604x 
Pass: Batch: 11.481492ms GPU, 6.93s total GPU, 6.93s total wall, 604x
Run:  [524/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.785240ms GPU, 14.801777ms CPU, 10.41s total GPU, 10.49s total wall, 704x 
Pass: Batch: 14.781303ms GPU, 10.41s total GPU, 10.41s total wall, 704x
Run:  [525/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.523196ms GPU, 12.539825ms CPU, 7.36s total GPU, 7.44s total wall, 588x 
Pass: Batch: 12.520928ms GPU, 7.36s total GPU, 7.36s total wall, 588x
Run:  [526/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 71.628994ms GPU, 71.646674ms CPU, 15.04s total GPU, 15.07s total wall, 210x 
Pass: Batch: 71.613199ms GPU, 15.04s total GPU, 15.04s total wall, 210x
Run:  [527/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 39.393657ms GPU, 39.410727ms CPU, 14.97s total GPU, 15.02s total wall, 380x 
Pass: Batch: 39.368154ms GPU, 14.96s total GPU, 14.96s total wall, 380x
```

# Benchmark Results

## bench_add

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|             SoftFloat | 1182793728 |    348x |   2.421 ms | 0.13% |   2.406 ms | 0.13% | 491.514G |    348x |   2.404 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  887095296 |    794x | 503.388 us | 0.28% | 488.664 us | 0.24% |   1.815T |   1071x | 484.232 us |       finite |
|  CCCL_fp64emu_unp_mid | 1182793728 |    652x |   1.021 ms | 0.13% |   1.007 ms | 0.12% |   1.175T |    652x |   1.002 ms | rel 4.54e-15 |
|      CCCL_fp64emu_mid | 1182793728 |    434x |   1.272 ms | 0.14% |   1.257 ms | 0.13% | 941.073G |    434x |   1.253 ms | rel 4.11e-15 |
|             BFP64_58b | 1182793728 |     22x |  62.161 us | 1.41% |  47.103 us | 0.01% |  25.111T |  32460x |  44.245 us |       finite |
|           uFP64_Exact | 1182793728 |    304x | 961.213 us | 0.13% | 946.382 us | 0.10% |   1.250T |    552x | 942.915 us |        0 ULP |
|      CCCL_fp32mp2_mid | 1182793728 |    304x | 283.103 us | 0.34% | 268.431 us | 0.28% |   4.406T |   1946x | 265.395 us | rel 8.22e-15 |
|           Native_FP64 | 1182793728 |    322x |   1.568 ms | 0.10% |   1.554 ms | 0.09% | 761.326G |    338x |   1.551 ms |        0 ULP |
|              TF72_72b | 1182793728 |    316x |   1.058 ms | 4.78% |   1.041 ms | 0.31% |   1.136T |    503x |   1.041 ms | rel 4.54e-15 |
|              DF64_48b | 1182793728 |    308x | 483.604 us | 0.24% | 468.881 us | 0.18% |   2.523T |   1112x | 466.496 us | rel 2.57e-14 |
|             uFP64_61b | 1182793728 |    348x | 544.474 us | 0.24% | 529.901 us | 0.21% |   2.232T |    989x | 525.601 us | rel 4.54e-15 |
|        uFP64_DualPipe | 1182793728 |    302x | 427.569 us | 0.34% | 412.740 us | 0.27% |   2.866T |   1265x | 408.061 us |       finite |
| CCCL_fp64emu_unp_high | 1182793728 |    316x |   1.454 ms | 0.13% |   1.440 ms | 0.12% | 821.521G |    364x |   1.436 ms | rel 4.54e-15 |
|    uFP64_Exact_Native | 1182793728 |    428x | 961.740 us | 0.17% | 947.099 us | 0.15% |   1.249T |    554x | 944.464 us |        0 ULP |
|     CCCL_fp64emu_high | 1182793728 |    354x |   2.158 ms | 0.09% |   2.143 ms | 0.08% | 551.897G |    354x |   2.139 ms |        0 ULP |
|          Mesa_float64 | 1182793728 |    366x |   2.551 ms | 0.24% |   2.537 ms | 0.24% | 466.248G |    366x |   2.536 ms |        0 ULP |

## bench_mul

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|  uFP64_Exact_DualPipe |  887095296 |    328x | 445.047 us | 0.41% | 430.396 us | 0.18% |   2.061T |   1214x | 425.745 us |       finite |
|         TF64_Anchored | 1182793728 |    308x | 593.540 us | 0.25% | 578.921 us | 0.23% |   2.043T |    901x | 573.663 us | rel 1.33e-15 |
|           uFP64_Exact | 1182793728 |    510x | 873.395 us | 0.34% | 858.601 us | 0.14% |   1.378T |    610x | 854.664 us |        0 ULP |
|             SoftFloat | 1182793728 |    424x |   2.149 ms | 0.09% |   2.134 ms | 0.08% | 554.168G |    424x |   2.132 ms |        0 ULP |
|           Native_FP64 | 1182793728 |    424x |   1.568 ms | 0.09% |   1.554 ms | 0.09% | 761.298G |    424x |   1.552 ms |        0 ULP |
|         TF64_DualPipe |  776208384 |    314x | 319.752 us | 0.34% | 305.178 us | 0.25% |   2.543T |   1705x | 299.665 us |       finite |
|              TF72_72b | 1182793728 |    326x |   1.181 ms | 0.12% |   1.166 ms | 0.11% |   1.014T |    450x |   1.168 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid | 1182793728 |    292x | 213.800 us | 0.65% | 199.177 us | 0.45% |   5.938T |   2597x | 195.912 us | rel 1.18e-13 |
|             BFP64_58b | 1182793728 |     10x | 371.528 us | 0.30% | 356.352 us | 0.00% |   3.319T |   1464x | 352.407 us |       finite |
|        uFP64_DualPipe | 1182793728 |    334x | 415.705 us | 0.31% | 401.111 us | 0.26% |   2.949T |   1307x | 397.827 us |       finite |
|     CCCL_fp64emu_high | 1182793728 |     10x |   2.084 ms | 0.05% |   2.068 ms | 0.00% | 571.818G |    254x |   2.064 ms |        0 ULP |
| CCCL_fp64emu_unp_high | 1182793728 |    314x |   1.004 ms | 0.24% | 988.975 us | 0.20% |   1.196T |    531x | 984.081 us | rel 1.33e-15 |
|          Mesa_float64 | 1182793728 |    400x |   2.293 ms | 0.16% |   2.278 ms | 0.16% | 519.131G |    400x |   2.277 ms |        0 ULP |
|    uFP64_Exact_Native | 1182793728 |    386x | 869.650 us | 0.15% | 855.047 us | 0.13% |   1.383T |    613x | 851.706 us |        0 ULP |
|              DF64_48b | 1182793728 |    352x | 195.523 us | 0.63% | 180.982 us | 0.55% |   6.535T |   2863x | 177.657 us | rel 1.16e-13 |
|             uFP64_61b | 1182793728 |    324x | 419.532 us | 0.33% | 405.026 us | 0.32% |   2.920T |   1293x | 400.710 us | rel 2.22e-15 |
|        BFP64_DualPipe | 1774190592 |     10x | 455.334 us | 0.24% | 440.320 us | 0.00% |   4.029T |   1184x | 437.379 us |       finite |
|      CCCL_fp64emu_mid | 1182793728 |    438x | 882.570 us | 0.22% | 867.915 us | 0.21% |   1.363T |    602x | 863.559 us | rel 3.09e-14 |
|  CCCL_fp64emu_unp_mid | 1182793728 |    358x | 533.216 us | 0.26% | 518.592 us | 0.23% |   2.281T |   1010x | 514.064 us | rel 1.78e-15 |

## bench_fma

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|          CCCL_fp32mp2_mid | 1182793728 |    392x | 375.243 us | 1.22% | 360.636 us | 1.25% |   3.280T |   1436x | 357.204 us | rel 6.01e-14 |
|            uFP64_DualPipe | 1478492160 |    420x | 810.048 us | 0.18% | 795.420 us | 0.16% |   1.859T |    659x | 791.111 us |       finite |
|          CCCL_fp32mp2_low | 1182793728 |    342x | 337.015 us | 0.37% | 322.419 us | 0.33% |   3.668T |   1618x | 317.418 us | rel 4.06e-13 |
|             DF64_Lazy_48b | 1182793728 |    418x | 251.436 us | 0.49% | 236.850 us | 0.41% |   4.994T |   2179x | 231.828 us | rel 1.15e-04 |
|  CCCL_fp64emu_unp_mid_fma | 1182793728 |    338x |   3.511 ms | 0.05% |   3.496 ms | 0.05% | 338.317G |    338x |   3.492 ms | rel 8.68e-16 |
|               uFP64_Exact | 1182793728 |    304x |   1.351 ms | 0.12% |   1.337 ms | 0.11% | 884.869G |    393x |   1.333 ms |        0 ULP |
|            BFP64_DualPipe | 2661285888 |    356x | 569.919 us | 0.27% | 555.316 us | 0.25% |   4.792T |    937x | 551.276 us |       finite |
|     TriPipe_TC_BFP_Native | 2956984320 |     10x | 487.884 us | 0.20% | 473.088 us | 0.00% |   6.250T |   1109x | 471.330 us |       finite |
|        uFP64_Exact_Native | 1182793728 |    332x |   1.370 ms | 0.13% |   1.355 ms | 0.12% | 872.610G |    387x |   1.352 ms |        0 ULP |
|        BFP64_SplitAcc_58b | 1182793728 |    318x | 291.097 us | 0.27% | 276.528 us | 0.13% |   4.277T |   1892x | 273.748 us |       finite |
|           Ozaki2_DualPipe | 2430271488 |    392x | 102.580 us | 0.77% |  87.945 us | 0.54% |  27.634T |   5926x |  84.598 us |       finite |
|          TF72_Kouya26_72b | 1182793728 |    304x |   1.693 ms | 0.12% |   1.679 ms | 0.11% | 704.575G |    312x |   1.673 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma | 1182793728 |    398x |   3.511 ms | 0.05% |   3.496 ms | 0.04% | 338.313G |    398x |   3.493 ms | rel 8.68e-16 |
|                 SoftFloat | 1182793728 |    396x |   3.985 ms | 0.11% |   3.970 ms | 0.11% | 297.899G |    396x |   3.969 ms |        0 ULP |
|          DF64_Kouya26_48b | 1182793728 |    324x | 420.987 us | 0.36% | 406.318 us | 0.25% |   2.911T |   1285x | 403.827 us | rel 6.59e-14 |
|  CCCL_fp64emu_unp_mid_mad | 1182793728 |    380x |   1.470 ms | 0.13% |   1.456 ms | 0.13% | 812.528G |    380x |   1.451 ms | rel 8.68e-16 |
|                 uFP64_61b | 1182793728 |    432x | 945.860 us | 0.18% | 931.306 us | 0.16% |   1.270T |    564x | 927.947 us | rel 1.08e-15 |
|      uFP64_Exact_DualPipe | 1182793728 |    418x | 807.289 us | 0.16% | 792.705 us | 0.14% |   1.492T |    659x | 787.846 us |       finite |
|               Native_FP64 | 1182793728 |    300x |   1.568 ms | 0.09% |   1.554 ms | 0.09% | 761.323G |    338x |   1.551 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad | 1182793728 |    334x |   2.623 ms | 0.07% |   2.608 ms | 0.07% | 453.532G |    334x |   2.604 ms | rel 6.51e-16 |
|             Ozaki2_CRT_S8 | 4731174912 |    496x | 182.901 us | 0.62% | 168.344 us | 0.49% |  28.104T |   3086x | 165.952 us |       finite |
|            TC_FP64_MMA_S8 | 1182793728 |    362x | 182.704 us | 0.50% | 168.134 us | 0.37% |   7.035T |   3088x | 165.790 us |       finite |
|     CCCL_fp64emu_high_fma | 1182793728 |    318x |   4.639 ms | 0.04% |   4.624 ms | 0.04% | 255.780G |    318x |   4.620 ms |        0 ULP |
|              DF64_Opt_48b | 1182793728 |    498x | 393.943 us | 0.93% | 379.425 us | 0.94% |   3.117T |   1372x | 375.957 us | rel 8.89e-14 |

## bench_div_sqrt

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |            SoftFloat | 295698432 |    320x |   1.238 ms | 0.20% |   1.223 ms | 0.19% | 241.791G |    429x |   1.220 ms |        0 ULP |
|  sqrt |            SoftFloat | 295698432 |    336x | 892.786 us | 0.17% | 878.176 us | 0.16% | 336.719G |    597x | 874.350 us |        0 ULP |
|   div |      uFP64_Cubic_60b | 295698432 |    408x | 430.936 us | 0.27% | 416.301 us | 0.24% | 710.300G |   1253x | 411.329 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 295698432 |    692x | 319.833 us | 0.26% | 305.276 us | 0.18% | 968.628G |   1710x | 301.472 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 295698432 |    360x | 301.256 us | 0.26% | 286.670 us | 0.17% |   1.031T |   1821x | 282.418 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 295698432 |    398x | 120.526 us | 0.92% | 105.976 us | 0.84% |   2.790T |  14583x |  99.918 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 295698432 |     10x | 244.423 us | 0.32% | 229.376 us | 0.00% |   1.289T |   2283x | 225.352 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 295698432 |    306x | 237.042 us | 0.48% | 222.546 us | 0.45% |   1.329T |   2330x | 218.473 us | rel 3.70e-15 |
|   div |    CCCL_fp64emu_high | 295698432 |    300x |   1.313 ms | 0.08% |   1.299 ms | 0.07% | 227.721G |    404x |   1.297 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 295698432 |    362x |   1.181 ms | 0.16% |   1.167 ms | 0.15% | 253.473G |    450x |   1.163 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 295698432 |    392x |   2.433 ms | 0.07% |   2.418 ms | 0.06% | 122.273G |    392x |   2.416 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 175570944 |    706x | 316.548 us | 0.42% | 302.000 us | 0.34% | 581.361G |   1725x | 297.748 us |       finite |
|   div |         DF64_Opt_48b | 295698432 |     10x | 121.355 us | 0.49% | 106.496 us | 0.00% |   2.777T |  14295x | 100.528 us | rel 1.19e-13 |
|  sqrt |         Mesa_float64 | 295698432 |    326x |   1.627 ms | 0.18% |   1.613 ms | 0.18% | 183.342G |    326x |   1.611 ms |        0 ULP |
|   div |       uFP64_DualPipe | 166330368 |    526x | 231.840 us | 0.55% | 217.319 us | 0.48% | 765.373G |   2364x | 212.000 us |       finite |
|   div | CCCL_fp64emu_unp_mid | 295698432 |     10x |   1.170 ms | 0.10% |   1.155 ms | 0.00% | 256.000G |    454x |   1.153 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 295698432 |    342x |   1.084 ms | 0.12% |   1.070 ms | 0.11% | 276.470G |    490x |   1.066 ms |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 295698432 |    324x |   2.094 ms | 0.06% |   2.079 ms | 0.05% | 142.219G |    324x |   2.076 ms | rel 1.76e-16 |
|   div |          Native_FP64 | 295698432 |    324x |   2.914 ms | 0.05% |   2.899 ms | 0.05% | 101.984G |    324x |   2.897 ms |        0 ULP |
|  sqrt |          Native_FP64 | 295698432 |    336x |   2.925 ms | 0.05% |   2.911 ms | 0.05% | 101.583G |    336x |   2.909 ms |        0 ULP |
| rsqrt |          Native_FP64 | 295698432 |    310x |   1.892 ms | 0.09% |   1.878 ms | 0.08% | 157.459G |    310x |   1.876 ms |        0 ULP |
|   div |          uFP64_Exact | 295698432 |    314x | 565.092 us | 0.25% | 550.479 us | 0.21% | 537.165G |    952x | 546.289 us |        0 ULP |
|  sqrt |          uFP64_Exact | 295698432 |    302x | 421.141 us | 0.32% | 406.480 us | 0.28% | 727.461G |   1285x | 402.422 us |        0 ULP |
| rsqrt |          uFP64_Exact | 295698432 |    366x | 315.358 us | 0.32% | 300.857 us | 0.26% | 982.852G |   1727x | 296.875 us |        0 ULP |
|   div |   uFP64_Exact_Native | 295698432 |    300x | 562.321 us | 0.27% | 547.632 us | 0.23% | 539.958G |    956x | 543.463 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 295698432 |    300x | 421.058 us | 0.31% | 406.483 us | 0.28% | 727.456G |   1280x | 402.426 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 295698432 |    418x | 315.363 us | 0.40% | 300.807 us | 0.26% | 983.017G |   1724x | 296.858 us |        0 ULP |

## bench_math

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Op       | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |    SlowPath    |
|---------------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|----------------|
|           log | Narrow |        Native_FP64 | 147849216 |    352x |   5.665 ms | 0.03% |   5.651 ms | 0.03% |  26.164G |    352x |   5.648 ms |        0 ULP |              - |
|          log2 | Narrow |        Native_FP64 | 147849216 |    314x |   6.056 ms | 0.03% |   6.041 ms | 0.03% |  24.473G |    314x |   6.039 ms |        0 ULP |              - |
|         log10 | Narrow |        Native_FP64 | 147849216 |    448x |   6.058 ms | 0.03% |   6.041 ms | 0.02% |  24.473G |    448x |   6.039 ms |        0 ULP |              - |
|         log1p | Narrow |        Native_FP64 | 147849216 |    332x |   9.922 ms | 0.03% |   9.906 ms | 0.03% |  14.926G |    332x |   9.902 ms |        0 ULP |              - |
|           exp | Narrow |        Native_FP64 | 147849216 |    418x |   3.100 ms | 0.05% |   3.084 ms | 0.04% |  47.946G |    418x |   3.081 ms |        0 ULP |              - |
|          exp2 | Narrow |        Native_FP64 | 147849216 |    442x |   3.293 ms | 0.05% |   3.277 ms | 0.04% |  45.120G |    442x |   3.274 ms |        0 ULP |              - |
|         exp10 | Narrow |        Native_FP64 | 147849216 |    342x |   3.485 ms | 0.04% |   3.469 ms | 0.03% |  42.623G |    342x |   3.466 ms |        0 ULP |              - |
|         expm1 | Narrow |        Native_FP64 | 147849216 |    302x |   3.823 ms | 0.04% |   3.807 ms | 0.03% |  38.837G |    302x |   3.804 ms |        0 ULP |              - |
|           sin | Narrow |        Native_FP64 | 147849216 |    320x |   3.769 ms | 0.05% |   3.753 ms | 0.04% |  39.395G |    320x |   3.751 ms |        0 ULP |              - |
|           cos | Narrow |        Native_FP64 | 147849216 |    348x |   3.770 ms | 0.05% |   3.753 ms | 0.04% |  39.390G |    348x |   3.751 ms |        0 ULP |              - |
|           tan | Narrow |        Native_FP64 | 147849216 |    348x |   5.177 ms | 0.03% |   5.161 ms | 0.02% |  28.649G |    348x |   5.158 ms |        0 ULP |              - |
|        sincos | Narrow |        Native_FP64 | 147849216 |    330x |   4.978 ms | 0.03% |   4.962 ms | 0.02% |  29.795G |    330x |   4.960 ms |        0 ULP |              - |
|         sinpi | Narrow |        Native_FP64 | 147849216 |    444x |   3.595 ms | 0.04% |   3.579 ms | 0.04% |  41.307G |    444x |   3.577 ms |        0 ULP |              - |
|         cospi | Narrow |        Native_FP64 | 147849216 |    434x |   3.230 ms | 0.05% |   3.214 ms | 0.04% |  46.006G |    434x |   3.211 ms |        0 ULP |              - |
|      sincospi | Narrow |        Native_FP64 | 147849216 |    308x |   5.174 ms | 0.03% |   5.157 ms | 0.03% |  28.668G |    308x |   5.155 ms |        0 ULP |              - |
|          atan | Narrow |        Native_FP64 | 147849216 |    446x |   4.815 ms | 0.03% |   4.798 ms | 0.03% |  30.812G |    446x |   4.796 ms |        0 ULP |              - |
|         atan2 | Narrow |        Native_FP64 | 147849216 |    356x |   6.997 ms | 0.02% |   6.981 ms | 0.02% |  21.179G |    356x |   6.978 ms |        0 ULP |              - |
|          asin | Narrow |        Native_FP64 | 147849216 |    318x |   8.146 ms | 0.03% |   8.129 ms | 0.02% |  18.187G |    318x |   8.128 ms |        0 ULP |              - |
|          acos | Narrow |        Native_FP64 | 147849216 |    506x |   8.903 ms | 0.02% |   8.886 ms | 0.02% |  16.638G |    506x |   8.884 ms |        0 ULP |              - |
|           pow | Narrow |        Native_FP64 | 147849216 |    436x |  16.050 ms | 0.02% |  16.034 ms | 0.01% |   9.221G |    436x |  16.031 ms |        0 ULP |              - |
|          powi | Narrow |        Native_FP64 | 147849216 |    472x |  16.249 ms | 0.02% |  16.232 ms | 0.02% |   9.108G |    472x |  16.231 ms |        0 ULP |              - |
|          cbrt | Narrow |        Native_FP64 | 147849216 |    314x |   2.596 ms | 0.05% |   2.580 ms | 0.04% |  57.305G |    314x |   2.577 ms |        0 ULP |              - |
|         rcbrt | Narrow |        Native_FP64 | 147849216 |    398x |   3.164 ms | 0.05% |   3.148 ms | 0.04% |  46.963G |    398x |   3.146 ms |        0 ULP |              - |
|         hypot | Narrow |        Native_FP64 | 147849216 |    450x |   2.868 ms | 0.06% |   2.852 ms | 0.05% |  51.844G |    450x |   2.849 ms |        0 ULP |              - |
|        rhypot | Narrow |        Native_FP64 | 147849216 |    358x |   2.280 ms | 0.06% |   2.264 ms | 0.04% |  65.316G |    358x |   2.261 ms |        0 ULP |              - |
|        norm3d | Narrow |        Native_FP64 | 147849216 |    372x |   4.212 ms | 0.04% |   4.196 ms | 0.03% |  35.238G |    372x |   4.194 ms |        0 ULP |              - |
|        norm4d | Narrow |        Native_FP64 | 147849216 |    570x |   4.973 ms | 0.03% |   4.957 ms | 0.03% |  29.828G |    570x |   4.954 ms |        0 ULP |              - |
|       rnorm3d | Narrow |        Native_FP64 | 147849216 |    432x |   4.235 ms | 0.03% |   4.219 ms | 0.03% |  35.044G |    432x |   4.216 ms |        0 ULP |              - |
|       rnorm4d | Narrow |        Native_FP64 | 147849216 |    410x |   4.997 ms | 0.03% |   4.980 ms | 0.03% |  29.686G |    410x |   4.978 ms |        0 ULP |              - |
|          norm | Narrow |        Native_FP64 | 147849216 |    316x |   5.875 ms | 0.03% |   5.859 ms | 0.02% |  25.234G |    316x |   5.857 ms |        0 ULP |              - |
|         rnorm | Narrow |        Native_FP64 | 147849216 |    370x |   5.484 ms | 0.03% |   5.468 ms | 0.03% |  27.041G |    370x |   5.465 ms |        0 ULP |              - |
|          sinh | Narrow |        Native_FP64 | 147849216 |    400x |   1.922 ms | 0.07% |   1.906 ms | 0.05% |  77.565G |    400x |   1.903 ms |        0 ULP |              - |
|          cosh | Narrow |        Native_FP64 | 147849216 |    346x |   4.008 ms | 0.04% |   3.992 ms | 0.03% |  37.038G |    346x |   3.989 ms |        0 ULP |              - |
|          tanh | Narrow |        Native_FP64 | 147849216 |    390x |   7.206 ms | 0.03% |   7.189 ms | 0.02% |  20.565G |    390x |   7.186 ms |        0 ULP |              - |
|         asinh | Narrow |        Native_FP64 | 147849216 |    374x |  12.333 ms | 0.02% |  12.317 ms | 0.02% |  12.004G |    374x |  12.314 ms |        0 ULP |              - |
|         acosh | Narrow |        Native_FP64 | 147849216 |    312x |   7.874 ms | 0.02% |   7.858 ms | 0.02% |  18.815G |    312x |   7.854 ms |        0 ULP |              - |
|         atanh | Narrow |        Native_FP64 | 147849216 |    326x |   7.875 ms | 0.03% |   7.859 ms | 0.02% |  18.813G |    326x |   7.856 ms |        0 ULP |              - |
|           erf | Narrow |        Native_FP64 | 147849216 |    316x |   8.758 ms | 0.02% |   8.741 ms | 0.02% |  16.914G |    316x |   8.738 ms |        0 ULP |              - |
|          erfc | Narrow |        Native_FP64 | 147849216 |    336x |  11.890 ms | 0.02% |  11.874 ms | 0.02% |  12.452G |    336x |  11.871 ms |        0 ULP |              - |
|         erfcx | Narrow |        Native_FP64 | 147849216 |    330x |   7.903 ms | 0.02% |   7.887 ms | 0.02% |  18.745G |    330x |   7.884 ms |        0 ULP |              - |
|        erfinv | Narrow |        Native_FP64 | 147849216 |    442x |   9.510 ms | 0.02% |   9.493 ms | 0.02% |  15.574G |    442x |   9.491 ms |        0 ULP |              - |
|       erfcinv | Narrow |        Native_FP64 | 147849216 |    542x |  10.082 ms | 0.02% |  10.065 ms | 0.02% |  14.689G |    542x |  10.063 ms |        0 ULP |              - |
|       normcdf | Narrow |        Native_FP64 | 147849216 |    306x |  13.998 ms | 0.02% |  13.981 ms | 0.01% |  10.575G |    306x |  13.979 ms |        0 ULP |              - |
|    normcdfinv | Narrow |        Native_FP64 | 147849216 |    432x |  10.853 ms | 0.02% |  10.837 ms | 0.02% |  13.643G |    432x |  10.835 ms |        0 ULP |              - |
|        lgamma | Narrow |        Native_FP64 | 147849216 |    326x |  13.389 ms | 0.03% |  13.372 ms | 0.03% |  11.056G |    326x |  13.369 ms |        0 ULP |              - |
|        tgamma | Narrow |        Native_FP64 | 147849216 |    448x |   6.026 ms | 0.03% |   6.010 ms | 0.02% |  24.602G |    448x |   6.006 ms |        0 ULP |              - |
| cyl_bessel_i0 | Narrow |        Native_FP64 | 147849216 |    334x |   3.869 ms | 0.03% |   3.853 ms | 0.03% |  38.372G |    334x |   3.850 ms |        0 ULP |              - |
| cyl_bessel_i1 | Narrow |        Native_FP64 | 147849216 |    366x |   4.045 ms | 0.04% |   4.028 ms | 0.03% |  36.702G |    366x |   4.026 ms |        0 ULP |              - |
|            j0 | Narrow |        Native_FP64 | 147849216 |    364x |   4.264 ms | 0.03% |   4.248 ms | 0.02% |  34.805G |    364x |   4.245 ms |        0 ULP |              - |
|            j1 | Narrow |        Native_FP64 | 147849216 |    458x |   4.262 ms | 0.03% |   4.246 ms | 0.03% |  34.820G |    458x |   4.243 ms |        0 ULP |              - |
|            y0 | Narrow |        Native_FP64 | 147849216 |    338x |  12.987 ms | 0.02% |  12.970 ms | 0.02% |  11.399G |    338x |  12.968 ms |        0 ULP |              - |
|            y1 | Narrow |        Native_FP64 | 147849216 |    510x |  13.467 ms | 0.02% |  13.450 ms | 0.02% |  10.993G |    510x |  13.449 ms |        0 ULP |              - |
|            jn | Narrow |        Native_FP64 | 147849216 |    272x |  55.252 ms | 0.02% |  55.235 ms | 0.02% |   2.677G |    272x |  55.228 ms |        0 ULP |              - |
|            yn | Narrow |        Native_FP64 | 147849216 |    416x |  29.884 ms | 0.02% |  29.868 ms | 0.02% |   4.950G |    416x |  29.866 ms |        0 ULP |              - |
|           log |   Wide |        Native_FP64 | 147849216 |    306x |   5.885 ms | 0.02% |   5.869 ms | 0.02% |  25.191G |    306x |   5.866 ms |        0 ULP |              - |
|          log2 |   Wide |        Native_FP64 | 147849216 |    314x |   6.266 ms | 0.03% |   6.249 ms | 0.02% |  23.658G |    314x |   6.247 ms |        0 ULP |              - |
|         log10 |   Wide |        Native_FP64 | 147849216 |    538x |   6.266 ms | 0.03% |   6.250 ms | 0.02% |  23.657G |    538x |   6.247 ms |        0 ULP |              - |
|         log1p |   Wide |        Native_FP64 | 147849216 |    458x |  10.154 ms | 0.02% |  10.138 ms | 0.02% |  14.584G |    458x |  10.137 ms |        0 ULP |              - |
|           exp |   Wide |        Native_FP64 | 147849216 |    466x |   3.303 ms | 0.04% |   3.287 ms | 0.03% |  44.987G |    466x |   3.284 ms |        0 ULP |              - |
|          exp2 |   Wide |        Native_FP64 | 147849216 |    572x |   3.496 ms | 0.03% |   3.480 ms | 0.02% |  42.486G |    572x |   3.477 ms |        0 ULP |              - |
|         exp10 |   Wide |        Native_FP64 | 147849216 |    302x |   3.685 ms | 0.04% |   3.669 ms | 0.04% |  40.298G |    302x |   3.666 ms |        0 ULP |              - |
|         expm1 |   Wide |        Native_FP64 | 147849216 |    446x |   4.418 ms | 0.04% |   4.402 ms | 0.03% |  33.589G |    446x |   4.399 ms |        0 ULP |              - |
|           sin |   Wide |        Native_FP64 | 147849216 |    318x |   4.017 ms | 0.04% |   4.000 ms | 0.04% |  36.959G |    318x |   3.998 ms |        0 ULP |              - |
|           cos |   Wide |        Native_FP64 | 147849216 |    312x |   4.015 ms | 0.04% |   3.999 ms | 0.04% |  36.973G |    312x |   3.997 ms |        0 ULP |              - |
|           tan |   Wide |        Native_FP64 | 147849216 |    316x |   6.732 ms | 0.04% |   6.717 ms | 0.04% |  22.012G |    316x |   6.714 ms |        0 ULP |              - |
|        sincos |   Wide |        Native_FP64 | 147849216 |    326x |   5.178 ms | 0.03% |   5.164 ms | 0.03% |  28.632G |    326x |   5.162 ms |        0 ULP |              - |
|         sinpi |   Wide |        Native_FP64 | 147849216 |    558x |   3.778 ms | 0.04% |   3.762 ms | 0.03% |  39.299G |    558x |   3.759 ms |        0 ULP |              - |
|         cospi |   Wide |        Native_FP64 | 147849216 |    332x |   3.403 ms | 0.04% |   3.387 ms | 0.03% |  43.651G |    332x |   3.384 ms |        0 ULP |              - |
|      sincospi |   Wide |        Native_FP64 | 147849216 |    378x |   5.374 ms | 0.03% |   5.358 ms | 0.03% |  27.595G |    378x |   5.355 ms |        0 ULP |              - |
|          atan |   Wide |        Native_FP64 | 147849216 |    364x |   5.737 ms | 0.03% |   5.721 ms | 0.03% |  25.845G |    364x |   5.719 ms |        0 ULP |              - |
|         atan2 |   Wide |        Native_FP64 | 147849216 |    384x |   7.210 ms | 0.03% |   7.194 ms | 0.02% |  20.553G |    384x |   7.192 ms |        0 ULP |              - |
|          asin |   Wide |        Native_FP64 | 147849216 |    330x |   8.362 ms | 0.03% |   8.346 ms | 0.03% |  17.715G |    330x |   8.345 ms |        0 ULP |              - |
|          acos |   Wide |        Native_FP64 | 147849216 |    324x |   9.133 ms | 0.02% |   9.117 ms | 0.02% |  16.217G |    324x |   9.116 ms |        0 ULP |              - |
|           pow |   Wide |        Native_FP64 | 147849216 |    388x |  16.260 ms | 0.02% |  16.244 ms | 0.02% |   9.102G |    388x |  16.243 ms |        0 ULP |              - |
|          powi |   Wide |        Native_FP64 | 147849216 |    356x |  16.454 ms | 0.02% |  16.438 ms | 0.02% |   8.994G |    356x |  16.436 ms |        0 ULP |              - |
|          cbrt |   Wide |        Native_FP64 | 147849216 |    358x |   2.807 ms | 0.06% |   2.791 ms | 0.05% |  52.976G |    358x |   2.788 ms |        0 ULP |              - |
|         rcbrt |   Wide |        Native_FP64 | 147849216 |    334x |   3.377 ms | 0.05% |   3.361 ms | 0.04% |  43.990G |    334x |   3.358 ms |        0 ULP |              - |
|         hypot |   Wide |        Native_FP64 | 147849216 |    312x |   3.074 ms | 0.05% |   3.057 ms | 0.04% |  48.358G |    312x |   3.055 ms |        0 ULP |              - |
|        rhypot |   Wide |        Native_FP64 | 147849216 |    448x |   2.490 ms | 0.06% |   2.473 ms | 0.05% |  59.777G |    448x |   2.471 ms |        0 ULP |              - |
|        norm3d |   Wide |        Native_FP64 | 147849216 |    320x |   4.420 ms | 0.03% |   4.403 ms | 0.03% |  33.577G |    320x |   4.400 ms |        0 ULP |              - |
|        norm4d |   Wide |        Native_FP64 | 147849216 |    430x |   5.180 ms | 0.03% |   5.164 ms | 0.03% |  28.631G |    430x |   5.162 ms |        0 ULP |              - |
|       rnorm3d |   Wide |        Native_FP64 | 147849216 |    354x |   4.430 ms | 0.03% |   4.414 ms | 0.03% |  33.495G |    354x |   4.411 ms |        0 ULP |              - |
|       rnorm4d |   Wide |        Native_FP64 | 147849216 |    430x |   5.195 ms | 0.03% |   5.178 ms | 0.03% |  28.552G |    430x |   5.175 ms |        0 ULP |              - |
|          norm |   Wide |        Native_FP64 | 147849216 |    368x |   6.077 ms | 0.04% |   6.061 ms | 0.02% |  24.395G |    368x |   6.057 ms |        0 ULP |              - |
|         rnorm |   Wide |        Native_FP64 | 147849216 |    326x |   5.688 ms | 0.03% |   5.672 ms | 0.02% |  26.068G |    326x |   5.669 ms |        0 ULP |              - |
|          sinh |   Wide |        Native_FP64 | 147849216 |    314x |   7.724 ms | 0.02% |   7.708 ms | 0.02% |  19.182G |    314x |   7.705 ms |        0 ULP |              - |
|          cosh |   Wide |        Native_FP64 | 147849216 |    414x |   4.214 ms | 0.04% |   4.197 ms | 0.03% |  35.225G |    414x |   4.195 ms |        0 ULP |              - |
|          tanh |   Wide |        Native_FP64 | 147849216 |    520x |   7.426 ms | 0.03% |   7.409 ms | 0.03% |  19.954G |    520x |   7.408 ms |        0 ULP |              - |
|         asinh |   Wide |        Native_FP64 | 147849216 |    464x |  12.550 ms | 0.02% |  12.534 ms | 0.02% |  11.796G |    464x |  12.532 ms |        0 ULP |              - |
|         acosh |   Wide |        Native_FP64 | 147849216 |    468x |  12.153 ms | 0.02% |  12.137 ms | 0.02% |  12.182G |    468x |  12.134 ms |        0 ULP |              - |
|         atanh |   Wide |        Native_FP64 | 147849216 |    324x |   8.090 ms | 0.02% |   8.073 ms | 0.02% |  18.313G |    324x |   8.071 ms |        0 ULP |              - |
|           erf |   Wide |        Native_FP64 | 147849216 |    340x |   8.961 ms | 0.03% |   8.945 ms | 0.02% |  16.529G |    340x |   8.942 ms |        0 ULP |              - |
|          erfc |   Wide |        Native_FP64 | 147849216 |    316x |  12.098 ms | 0.02% |  12.081 ms | 0.02% |  12.238G |    316x |  12.079 ms |        0 ULP |              - |
|         erfcx |   Wide |        Native_FP64 | 147849216 |    484x |  14.521 ms | 0.02% |  14.504 ms | 0.01% |  10.193G |    484x |  14.503 ms |        0 ULP |              - |
|        erfinv |   Wide |        Native_FP64 | 147849216 |    370x |   9.716 ms | 0.02% |   9.700 ms | 0.02% |  15.242G |    370x |   9.697 ms |        0 ULP |              - |
|       erfcinv |   Wide |        Native_FP64 | 147849216 |    410x |  10.294 ms | 0.02% |  10.278 ms | 0.02% |  14.385G |    410x |  10.275 ms |        0 ULP |              - |
|       normcdf |   Wide |        Native_FP64 | 147849216 |    316x |  14.204 ms | 0.02% |  14.189 ms | 0.01% |  10.420G |    316x |  14.187 ms |        0 ULP |              - |
|    normcdfinv |   Wide |        Native_FP64 | 147849216 |    382x |  11.057 ms | 0.02% |  11.043 ms | 0.02% |  13.389G |    382x |  11.040 ms |        0 ULP |              - |
|        lgamma |   Wide |        Native_FP64 | 147849216 |    332x |  32.025 ms | 0.01% |  32.009 ms | 0.01% |   4.619G |    332x |  32.008 ms |        0 ULP |              - |
|        tgamma |   Wide |        Native_FP64 | 147849216 |    278x |  54.065 ms | 0.01% |  54.048 ms | 0.01% |   2.736G |    278x |  54.048 ms |        0 ULP |              - |
| cyl_bessel_i0 |   Wide |        Native_FP64 | 147849216 |    378x |  12.484 ms | 0.01% |  12.468 ms | 0.01% |  11.859G |    378x |  12.466 ms |        0 ULP |              - |
| cyl_bessel_i1 |   Wide |        Native_FP64 | 147849216 |    332x |  12.623 ms | 0.02% |  12.607 ms | 0.01% |  11.728G |    332x |  12.605 ms |        0 ULP |              - |
|            j0 |   Wide |        Native_FP64 | 147849216 |    308x |  19.685 ms | 0.02% |  19.669 ms | 0.02% |   7.517G |    308x |  19.666 ms |        0 ULP |              - |
|            j1 |   Wide |        Native_FP64 | 147849216 |    322x |  19.880 ms | 0.02% |  19.863 ms | 0.01% |   7.443G |    322x |  19.863 ms |        0 ULP |              - |
|            y0 |   Wide |        Native_FP64 | 147849216 |    478x |  27.186 ms | 0.01% |  27.169 ms | 0.01% |   5.442G |    478x |  27.167 ms |        0 ULP |              - |
|            y1 |   Wide |        Native_FP64 | 147849216 |    424x |  29.683 ms | 0.02% |  29.667 ms | 0.01% |   4.984G |    424x |  29.664 ms |        0 ULP |              - |
|            jn |   Wide |        Native_FP64 | 147849216 |    166x |  90.555 ms | 0.01% |  90.538 ms | 0.01% |   1.633G |    166x |  90.536 ms |        0 ULP |              - |
|            yn |   Wide |        Native_FP64 | 147849216 |    247x |  60.715 ms | 0.05% |  60.698 ms | 0.05% |   2.436G |    247x |  60.701 ms |        0 ULP |              - |
|           log | Narrow |        uFP64_Exact | 147849216 |    404x |   2.725 ms | 0.48% |   2.709 ms | 0.48% |  54.575G |    404x |   2.707 ms | rel 1.54e-16 | 0.0008% (1195) |
|          log2 | Narrow |        uFP64_Exact | 147849216 |    414x |   2.853 ms | 0.38% |   2.836 ms | 0.39% |  52.126G |    414x |   2.833 ms | rel 4.11e-16 | 0.0008% (1119) |
|         log10 | Narrow |        uFP64_Exact | 147849216 |    336x |   2.930 ms | 0.34% |   2.913 ms | 0.34% |  50.748G |    336x |   2.911 ms | rel 3.50e-16 | 0.0007% (1057) |
|         log1p | Narrow |        uFP64_Exact | 147849216 |    464x |   3.330 ms | 0.36% |   3.314 ms | 0.36% |  44.613G |    464x |   3.312 ms | rel 2.87e-16 | 0.0008% (1159) |
|           exp | Narrow |        uFP64_Exact | 147849216 |    324x |   1.852 ms | 0.47% |   1.835 ms | 0.48% |  80.557G |    324x |   1.834 ms | rel 2.70e-16 |  0.0001% (151) |
|          exp2 | Narrow |        uFP64_Exact | 147849216 |    314x |   1.966 ms | 0.18% |   1.950 ms | 0.18% |  75.839G |    314x |   1.949 ms | rel 3.17e-16 |  0.0001% (142) |
|         exp10 | Narrow |        uFP64_Exact | 147849216 |    374x |   1.933 ms | 0.11% |   1.916 ms | 0.10% |  77.151G |    374x |   1.916 ms | rel 2.72e-16 |   0.0001% (75) |
|         expm1 | Narrow |        uFP64_Exact | 147849216 |    330x |   2.102 ms | 0.88% |   2.086 ms | 0.89% |  70.872G |    330x |   2.085 ms | rel 3.48e-16 |  0.0004% (604) |
|           sin | Narrow |        uFP64_Exact | 147849216 |    450x |   1.931 ms | 0.71% |   1.915 ms | 0.72% |  77.224G |    450x |   1.914 ms | rel 2.38e-16 |  0.0001% (206) |
|           cos | Narrow |        uFP64_Exact | 147849216 |    322x |   1.849 ms | 0.24% |   1.832 ms | 0.23% |  80.690G |    322x |   1.831 ms | rel 2.58e-16 |  0.0001% (155) |
|           tan | Narrow |        uFP64_Exact | 147849216 |    420x |   2.556 ms | 0.39% |   2.540 ms | 0.39% |  58.218G |    420x |   2.537 ms | rel 2.04e-16 |  0.0002% (280) |
|        sincos | Narrow |        uFP64_Exact | 147849216 |    324x |   2.711 ms | 0.25% |   2.694 ms | 0.25% |  54.877G |    324x |   2.691 ms | rel 1.67e-16 |  0.0002% (361) |
|         sinpi | Narrow |        uFP64_Exact | 147849216 |    370x |   1.969 ms | 0.35% |   1.953 ms | 0.35% |  75.716G |    370x |   1.949 ms | rel 2.49e-16 |  0.0002% (253) |
|         cospi | Narrow |        uFP64_Exact | 147849216 |    308x |   2.055 ms | 0.50% |   2.040 ms | 0.49% |  72.461G |    308x |   2.039 ms | rel 7.60e-13 |  0.0002% (274) |
|      sincospi | Narrow |        uFP64_Exact | 147849216 |    412x |   2.890 ms | 0.60% |   2.874 ms | 0.61% |  51.442G |    412x |   2.870 ms | rel 2.65e-16 | 0.0011% (1687) |
|          atan | Narrow |        uFP64_Exact | 147849216 |    386x |   2.459 ms | 0.52% |   2.443 ms | 0.53% |  60.524G |    386x |   2.441 ms | rel 2.47e-16 |  0.0004% (569) |
|         atan2 | Narrow |        uFP64_Exact | 147849216 |    584x |   2.578 ms | 0.75% |   2.562 ms | 0.76% |  57.705G |    584x |   2.563 ms | rel 3.14e-16 |  0.0004% (569) |
|          asin | Narrow |        uFP64_Exact | 147849216 |    460x |   4.953 ms | 0.04% |   4.937 ms | 0.03% |  29.947G |    460x |   4.935 ms | rel 4.11e-16 |   0.0000% (20) |
|          acos | Narrow |        uFP64_Exact | 147849216 |    360x |   4.566 ms | 0.07% |   4.550 ms | 0.07% |  32.494G |    360x |   4.548 ms | rel 2.18e-16 |   0.0000% (36) |
|           pow | Narrow |        uFP64_Exact | 147849216 |    658x |   7.041 ms | 0.82% |   7.025 ms | 0.82% |  21.046G |    658x |   7.026 ms | rel 2.99e-16 | 0.0061% (9088) |
|          powi | Narrow |        uFP64_Exact | 147849216 |    352x |   1.482 ms | 1.01% |   1.466 ms | 1.02% | 100.833G |    362x |   1.463 ms | rel 3.70e-16 |   0.0001% (74) |
|          cbrt | Narrow |        uFP64_Exact | 147849216 |    302x |   1.245 ms | 0.13% |   1.229 ms | 0.11% | 120.286G |    427x |   1.225 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow |        uFP64_Exact | 147849216 |    426x |   1.526 ms | 0.13% |   1.510 ms | 0.11% |  97.919G |    426x |   1.506 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow |        uFP64_Exact | 147849216 |    378x |   1.213 ms | 0.13% |   1.197 ms | 0.12% | 123.560G |    438x |   1.193 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow |        uFP64_Exact | 147849216 |    324x |   1.554 ms | 0.13% |   1.538 ms | 0.11% |  96.115G |    341x |   1.535 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow |        uFP64_Exact | 147849216 |    576x |   1.410 ms | 0.14% |   1.394 ms | 0.13% | 106.057G |    576x |   1.390 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow |        uFP64_Exact | 147849216 |    406x |   1.587 ms | 0.12% |   1.571 ms | 0.11% |  94.106G |    406x |   1.567 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow |        uFP64_Exact | 147849216 |    418x |   1.723 ms | 0.11% |   1.706 ms | 0.10% |  86.648G |    418x |   1.703 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow |        uFP64_Exact | 147849216 |    334x |   1.867 ms | 0.11% |   1.851 ms | 0.10% |  79.885G |    334x |   1.847 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow |        uFP64_Exact | 147849216 |    444x |   1.475 ms | 0.24% |   1.458 ms | 0.11% | 101.396G |    444x |   1.454 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow |        uFP64_Exact | 147849216 |    304x |   1.676 ms | 0.11% |   1.660 ms | 0.10% |  89.076G |    316x |   1.656 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow |        uFP64_Exact | 147849216 |    320x |   1.513 ms | 0.40% |   1.496 ms | 0.40% |  98.814G |    351x |   1.493 ms | rel 4.19e-16 |  0.0002% (281) |
|          cosh | Narrow |        uFP64_Exact | 147849216 |    380x |   2.446 ms | 0.31% |   2.430 ms | 0.31% |  60.837G |    380x |   2.429 ms | rel 3.91e-16 |  0.0001% (129) |
|          tanh | Narrow |        uFP64_Exact | 147849216 |    354x |   2.820 ms | 0.34% |   2.803 ms | 0.34% |  52.738G |    354x |   2.803 ms | rel 2.49e-16 |  0.0002% (278) |
|         asinh | Narrow |        uFP64_Exact | 147849216 |    424x |   4.143 ms | 0.40% |   4.127 ms | 0.40% |  35.827G |    424x |   4.124 ms | rel 2.44e-16 |  0.0002% (292) |
|         acosh | Narrow |        uFP64_Exact | 147849216 |    344x |   4.756 ms | 0.15% |   4.740 ms | 0.15% |  31.195G |    344x |   4.738 ms | rel 3.55e-16 |  0.0002% (266) |
|         atanh | Narrow |        uFP64_Exact | 147849216 |    530x |   4.401 ms | 0.63% |   4.385 ms | 0.63% |  33.719G |    530x |   4.385 ms | rel 3.98e-16 | 0.0007% (1098) |
|           erf | Narrow |        uFP64_Exact | 147849216 |    424x |   3.027 ms | 0.23% |   3.011 ms | 0.23% |  49.111G |    424x |   3.009 ms | rel 2.25e-16 |  0.0002% (279) |
|          erfc | Narrow |        uFP64_Exact | 147849216 |    446x |   3.223 ms | 0.44% |   3.207 ms | 0.44% |  46.109G |    446x |   3.204 ms | rel 2.34e-16 | 0.0015% (2245) |
|         erfcx | Narrow |        uFP64_Exact | 147849216 |    388x |   2.644 ms | 0.25% |   2.628 ms | 0.25% |  56.267G |    388x |   2.626 ms | rel 3.57e-16 |   0.0000% (59) |
|        erfinv | Narrow |        uFP64_Exact | 147849216 |    490x |   4.230 ms | 0.50% |   4.213 ms | 0.50% |  35.090G |    490x |   4.206 ms | rel 4.54e-16 |    0.0000% (6) |
|       erfcinv | Narrow |        uFP64_Exact | 147849216 |    390x |   4.444 ms | 0.36% |   4.428 ms | 0.36% |  33.389G |    390x |   4.424 ms | rel 5.58e-16 |    0.0000% (7) |
|       normcdf | Narrow |        uFP64_Exact | 147849216 |    414x |   3.440 ms | 0.93% |   3.424 ms | 0.93% |  43.183G |    414x |   3.416 ms | rel 3.25e-16 |  0.0002% (265) |
|    normcdfinv | Narrow |        uFP64_Exact | 147849216 |    430x |   4.411 ms | 0.20% |   4.394 ms | 0.20% |  33.646G |    430x |   4.392 ms | rel 1.09e-13 |   0.0000% (13) |
|        lgamma | Narrow |        uFP64_Exact | 147849216 |    442x |   8.754 ms | 0.41% |   8.737 ms | 0.41% |  16.921G |    442x |   8.732 ms | rel 3.87e-16 |  0.0001% (160) |
|        tgamma | Narrow |        uFP64_Exact | 147849216 |    436x |   4.746 ms | 0.21% |   4.730 ms | 0.21% |  31.258G |    436x |   4.728 ms | rel 3.40e-16 |  0.0001% (113) |
| cyl_bessel_i0 | Narrow |        uFP64_Exact | 147849216 |    346x |   2.217 ms | 0.10% |   2.201 ms | 0.09% |  67.174G |    346x |   2.199 ms | rel 2.08e-16 |    0.0000% (9) |
| cyl_bessel_i1 | Narrow |        uFP64_Exact | 147849216 |    442x |   2.469 ms | 0.09% |   2.453 ms | 0.08% |  60.283G |    442x |   2.450 ms | rel 4.30e-16 |    0.0000% (9) |
|            j0 | Narrow |        uFP64_Exact | 147849216 |    364x |   2.774 ms | 0.10% |   2.757 ms | 0.09% |  53.621G |    364x |   2.755 ms | rel 5.91e-16 |   0.0000% (34) |
|            j1 | Narrow |        uFP64_Exact | 147849216 |    348x |   3.229 ms | 0.20% |   3.212 ms | 0.20% |  46.024G |    348x |   3.209 ms | rel 2.29e-16 |  0.0001% (112) |
|            y0 | Narrow |        uFP64_Exact | 147849216 |    446x |   4.029 ms | 0.37% |   4.013 ms | 0.37% |  36.842G |    446x |   4.012 ms | rel 4.94e-16 |  0.0001% (145) |
|            y1 | Narrow |        uFP64_Exact | 147849216 |    390x |   4.116 ms | 0.27% |   4.100 ms | 0.27% |  36.061G |    390x |   4.097 ms | rel 5.40e-16 |  0.0002% (330) |
|            jn | Narrow |        uFP64_Exact | 147849216 |    318x |  26.174 ms | 0.02% |  26.157 ms | 0.02% |   5.652G |    318x |  26.156 ms | rel 4.24e-16 |   0.0000% (18) |
|            yn | Narrow |        uFP64_Exact | 147849216 |    570x |  15.641 ms | 0.64% |  15.624 ms | 0.64% |   9.463G |    570x |  15.622 ms | rel 7.72e-16 |   0.0000% (73) |
|           log |   Wide |        uFP64_Exact | 147849216 |    408x |   3.679 ms | 0.72% |   3.662 ms | 0.72% |  40.372G |    408x |   3.662 ms |        0 ULP | 0.0008% (1176) |
|          log2 |   Wide |        uFP64_Exact | 147849216 |    556x |   3.915 ms | 0.73% |   3.898 ms | 0.73% |  37.926G |    556x |   3.896 ms | rel 2.50e-14 |  0.0006% (953) |
|         log10 |   Wide |        uFP64_Exact | 147849216 |    504x |   3.991 ms | 0.94% |   3.975 ms | 0.95% |  37.198G |    504x |   3.972 ms | rel 2.68e-14 | 0.0010% (1499) |
|         log1p |   Wide |        uFP64_Exact | 147849216 |    380x |   5.994 ms | 0.17% |   5.978 ms | 0.17% |  24.733G |    380x |   5.974 ms |        0 ULP |  0.0006% (863) |
|           exp |   Wide |        uFP64_Exact | 147849216 |    318x |   2.109 ms | 0.29% |   2.093 ms | 0.29% |  70.630G |    318x |   2.091 ms | rel 1.98e-16 |   0.0000% (54) |
|          exp2 |   Wide |        uFP64_Exact | 147849216 |    320x |   2.247 ms | 0.20% |   2.231 ms | 0.19% |  66.279G |    320x |   2.228 ms | rel 2.03e-16 |  0.0001% (124) |
|         exp10 |   Wide |        uFP64_Exact | 147849216 |    366x |   2.195 ms | 0.12% |   2.179 ms | 0.11% |  67.850G |    366x |   2.176 ms | rel 3.90e-16 |   0.0000% (36) |
|         expm1 |   Wide |        uFP64_Exact | 147849216 |    340x |   2.599 ms | 0.36% |   2.583 ms | 0.36% |  57.244G |    340x |   2.579 ms | rel 1.98e-16 |  0.0003% (426) |
|           sin |   Wide |        uFP64_Exact | 147849216 |    472x |   2.281 ms | 0.33% |   2.265 ms | 0.33% |  65.271G |    472x |   2.261 ms | rel 1.32e-15 | 0.0021% (3102) |
|           cos |   Wide |        uFP64_Exact | 147849216 |    470x |   2.243 ms | 0.37% |   2.227 ms | 0.37% |  66.390G |    470x |   2.224 ms | rel 2.84e-16 | 0.0021% (3064) |
|           tan |   Wide |        uFP64_Exact | 147849216 |    420x |   3.167 ms | 0.54% |   3.151 ms | 0.54% |  46.920G |    420x |   3.148 ms | rel 2.93e-16 | 0.0035% (5126) |
|        sincos |   Wide |        uFP64_Exact | 147849216 |    460x |   3.376 ms | 0.38% |   3.360 ms | 0.37% |  44.004G |    460x |   3.357 ms | rel 3.56e-16 | 0.0042% (6166) |
|         sinpi |   Wide |        uFP64_Exact | 147849216 |    374x |   2.254 ms | 0.59% |   2.237 ms | 0.60% |  66.079G |    374x |   2.233 ms | rel 6.21e-16 |  0.0002% (230) |
|         cospi |   Wide |        uFP64_Exact | 147849216 |    376x |   2.251 ms | 0.35% |   2.235 ms | 0.35% |  66.155G |    376x |   2.231 ms | rel 4.34e-16 |  0.0002% (263) |
|      sincospi |   Wide |        uFP64_Exact | 147849216 |    404x |   3.307 ms | 0.40% |   3.291 ms | 0.41% |  44.932G |    404x |   3.285 ms | rel 1.82e-15 | 0.0012% (1795) |
|          atan |   Wide |        uFP64_Exact | 147849216 |    414x |   2.958 ms | 0.31% |   2.941 ms | 0.31% |  50.265G |    414x |   2.937 ms | rel 8.48e-16 |  0.0002% (352) |
|         atan2 |   Wide |        uFP64_Exact | 147849216 |    348x |   3.126 ms | 0.36% |   3.109 ms | 0.37% |  47.551G |    348x |   3.105 ms | rel 6.53e-16 |  0.0003% (493) |
|          asin |   Wide |        uFP64_Exact | 147849216 |    346x |   5.456 ms | 0.09% |   5.440 ms | 0.09% |  27.180G |    346x |   5.436 ms | rel 2.03e-15 |   0.0000% (35) |
|          acos |   Wide |        uFP64_Exact | 147849216 |    436x |   5.976 ms | 0.05% |   5.960 ms | 0.05% |  24.808G |    436x |   5.956 ms | rel 2.86e-16 |   0.0000% (36) |
|           pow |   Wide |        uFP64_Exact | 147849216 |    508x |   8.763 ms | 0.35% |   8.747 ms | 0.35% |  16.903G |    508x |   8.744 ms | rel 3.90e-16 | 0.0063% (9324) |
|          powi |   Wide |        uFP64_Exact | 147849216 |    386x |   1.656 ms | 0.33% |   1.640 ms | 0.33% |  90.140G |    386x |   1.638 ms | rel 6.62e-13 |  0.0001% (105) |
|          cbrt |   Wide |        uFP64_Exact | 147849216 |     40x |   1.319 ms | 0.06% |   1.302 ms | 0.02% | 113.514G |    401x |   1.299 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide |        uFP64_Exact | 147849216 |    314x |   1.606 ms | 0.11% |   1.590 ms | 0.10% |  92.997G |    329x |   1.586 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide |        uFP64_Exact | 147849216 |    318x |   1.475 ms | 0.10% |   1.459 ms | 0.08% | 101.351G |    359x |   1.456 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide |        uFP64_Exact | 147849216 |    326x |   1.757 ms | 0.08% |   1.741 ms | 0.05% |  84.939G |    326x |   1.738 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide |        uFP64_Exact | 147849216 |    388x |   1.694 ms | 0.07% |   1.678 ms | 0.05% |  88.124G |    388x |   1.675 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide |        uFP64_Exact | 147849216 |    300x |   1.897 ms | 0.14% |   1.881 ms | 0.05% |  78.614G |    300x |   1.878 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide |        uFP64_Exact | 147849216 |    522x |   2.001 ms | 0.07% |   1.985 ms | 0.06% |  74.490G |    522x |   1.981 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide |        uFP64_Exact | 147849216 |    388x |   2.197 ms | 0.06% |   2.181 ms | 0.04% |  67.795G |    388x |   2.178 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide |        uFP64_Exact | 147849216 |     44x |   1.940 ms | 0.08% |   1.923 ms | 0.06% |  76.875G |    272x |   1.920 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide |        uFP64_Exact | 147849216 |    362x |   2.147 ms | 0.07% |   2.131 ms | 0.06% |  69.380G |    362x |   2.127 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide |        uFP64_Exact | 147849216 |    388x |   3.785 ms | 0.28% |   3.768 ms | 0.28% |  39.235G |    388x |   3.763 ms | rel 4.23e-16 |  0.0001% (195) |
|          cosh |   Wide |        uFP64_Exact | 147849216 |    330x |   2.783 ms | 0.36% |   2.767 ms | 0.36% |  53.437G |    330x |   2.763 ms | rel 2.10e-16 |  0.0001% (104) |
|          tanh |   Wide |        uFP64_Exact | 147849216 |    342x |   3.531 ms | 0.18% |   3.515 ms | 0.18% |  42.065G |    342x |   3.512 ms | rel 6.44e-16 |  0.0001% (195) |
|         asinh |   Wide |        uFP64_Exact | 147849216 |    440x |   4.913 ms | 0.54% |   4.897 ms | 0.54% |  30.191G |    440x |   4.893 ms | rel 3.42e-15 |  0.0001% (124) |
|         acosh |   Wide |        uFP64_Exact | 147849216 |    492x |   5.505 ms | 0.24% |   5.489 ms | 0.24% |  26.936G |    492x |   5.484 ms | rel 3.73e-16 |  0.0002% (230) |
|         atanh |   Wide |        uFP64_Exact | 147849216 |    424x |   4.478 ms | 0.27% |   4.461 ms | 0.27% |  33.139G |    424x |   4.458 ms | rel 3.15e-15 | 0.0007% (1057) |
|           erf |   Wide |        uFP64_Exact | 147849216 |    448x |   6.615 ms | 0.46% |   6.599 ms | 0.46% |  22.405G |    448x |   6.600 ms | rel 6.02e-16 |  0.0006% (858) |
|          erfc |   Wide |        uFP64_Exact | 147849216 |    612x |   7.150 ms | 0.43% |   7.133 ms | 0.43% |  20.727G |    612x |   7.130 ms | rel 3.59e-16 | 0.0016% (2383) |
|         erfcx |   Wide |        uFP64_Exact | 147849216 |    452x |   9.549 ms | 0.15% |   9.533 ms | 0.15% |  15.510G |    452x |   9.529 ms | rel 3.49e-16 |  0.0001% (194) |
|        erfinv |   Wide |        uFP64_Exact | 147849216 |    366x |   7.280 ms | 0.17% |   7.263 ms | 0.17% |  20.355G |    366x |   7.258 ms | rel 7.62e-15 |   0.0000% (17) |
|       erfcinv |   Wide |        uFP64_Exact | 147849216 |    342x |   6.515 ms | 0.03% |   6.499 ms | 0.02% |  22.750G |    342x |   6.493 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide |        uFP64_Exact | 147849216 |    478x |   8.217 ms | 0.17% |   8.201 ms | 0.17% |  18.029G |    478x |   8.198 ms | rel 2.20e-16 |  0.0005% (719) |
|    normcdfinv |   Wide |        uFP64_Exact | 147849216 |    416x |   8.484 ms | 0.49% |   8.468 ms | 0.49% |  17.461G |    416x |   8.464 ms | rel 1.39e-15 |   0.0000% (18) |
|        lgamma |   Wide |        uFP64_Exact | 147849216 |    532x |  21.138 ms | 0.21% |  21.121 ms | 0.21% |   7.000G |    532x |  21.111 ms | rel 4.29e-16 |  0.0002% (228) |
|        tgamma |   Wide |        uFP64_Exact | 147849216 |    578x |  25.874 ms | 0.21% |  25.857 ms | 0.21% |   5.718G |    578x |  25.836 ms | rel 3.42e-16 |  0.0002% (332) |
| cyl_bessel_i0 |   Wide |        uFP64_Exact | 147849216 |    378x |   8.916 ms | 0.05% |   8.900 ms | 0.05% |  16.612G |    378x |   8.898 ms | rel 3.59e-16 |   0.0000% (18) |
| cyl_bessel_i1 |   Wide |        uFP64_Exact | 147849216 |    374x |   9.011 ms | 0.03% |   8.995 ms | 0.03% |  16.437G |    374x |   8.992 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide |        uFP64_Exact | 147849216 |    492x |  10.888 ms | 0.28% |  10.872 ms | 0.28% |  13.599G |    492x |  10.867 ms | rel 1.15e-14 |  0.0005% (740) |
|            j1 |   Wide |        uFP64_Exact | 147849216 |    508x |  11.490 ms | 0.55% |  11.474 ms | 0.55% |  12.886G |    508x |  11.468 ms | rel 9.83e-13 | 0.0011% (1605) |
|            y0 |   Wide |        uFP64_Exact | 147849216 |    712x |  14.815 ms | 0.61% |  14.799 ms | 0.61% |   9.991G |    712x |  14.787 ms | rel 2.01e-13 | 0.0022% (3269) |
|            y1 |   Wide |        uFP64_Exact | 147849216 |    662x |  12.581 ms | 0.38% |  12.565 ms | 0.38% |  11.767G |    662x |  12.560 ms | rel 1.41e-14 |  0.0006% (838) |
|            jn |   Wide |        uFP64_Exact | 147849216 |    210x |  71.654 ms | 0.07% |  71.637 ms | 0.07% |   2.064G |    210x |  71.615 ms | rel 4.62e-13 |  0.0006% (882) |
|            yn |   Wide |        uFP64_Exact | 147849216 |    380x |  39.373 ms | 0.11% |  39.356 ms | 0.11% |   3.757G |    380x |  39.333 ms | rel 6.55e-16 |  0.0003% (405) |
|           log | Narrow |         uFP64_Fast | 147849216 |    104x |   1.399 ms | 0.09% |   1.383 ms | 0.06% | 106.927G |    379x |   1.379 ms | rel 5.82e-16 |              - |
|          log2 | Narrow |         uFP64_Fast | 147849216 |    336x |   1.381 ms | 0.13% |   1.364 ms | 0.12% | 108.373G |    384x |   1.360 ms | rel 4.39e-16 |              - |
|         log10 | Narrow |         uFP64_Fast | 147849216 |    454x |   1.426 ms | 0.12% |   1.410 ms | 0.11% | 104.868G |    454x |   1.406 ms | rel 5.03e-16 |              - |
|         log1p | Narrow |         uFP64_Fast | 147849216 |    414x |   1.463 ms | 0.13% |   1.447 ms | 0.11% | 102.196G |    414x |   1.443 ms | rel 4.24e-16 |              - |
|           exp | Narrow |         uFP64_Fast | 147849216 |    368x |   1.401 ms | 0.13% |   1.385 ms | 0.12% | 106.726G |    378x |   1.382 ms | rel 4.06e-16 |              - |
|          exp2 | Narrow |         uFP64_Fast | 147849216 |    422x |   1.406 ms | 0.14% |   1.389 ms | 0.12% | 106.415G |    422x |   1.386 ms | rel 4.76e-16 |              - |
|         exp10 | Narrow |         uFP64_Fast | 147849216 |    658x |   1.481 ms | 0.14% |   1.464 ms | 0.12% | 100.964G |    658x |   1.461 ms | rel 5.60e-16 |              - |
|         expm1 | Narrow |         uFP64_Fast | 147849216 |    526x |   1.418 ms | 0.13% |   1.402 ms | 0.11% | 105.481G |    526x |   1.399 ms | rel 3.54e-16 |              - |
|           sin | Narrow |         uFP64_Fast | 147849216 |    312x |   1.092 ms | 0.15% |   1.076 ms | 0.13% | 137.442G |    485x |   1.072 ms | rel 4.55e-16 |              - |
|           cos | Narrow |         uFP64_Fast | 147849216 |    312x |   1.084 ms | 0.19% |   1.068 ms | 0.16% | 138.410G |    491x |   1.065 ms | rel 3.85e-16 |              - |
|           tan | Narrow |         uFP64_Fast | 147849216 |    326x |   1.756 ms | 0.11% |   1.740 ms | 0.09% |  84.990G |    326x |   1.736 ms | rel 6.03e-16 |              - |
|        sincos | Narrow |         uFP64_Fast | 147849216 |    346x |   1.630 ms | 0.12% |   1.614 ms | 0.11% |  91.612G |    346x |   1.610 ms | rel 4.96e-16 |              - |
|         sinpi | Narrow |         uFP64_Fast | 147849216 |    334x |   3.492 ms | 0.05% |   3.476 ms | 0.04% |  42.538G |    334x |   3.471 ms | rel 3.73e-16 |              - |
|         cospi | Narrow |         uFP64_Fast | 147849216 |    312x |   3.565 ms | 0.05% |   3.548 ms | 0.04% |  41.668G |    312x |   3.544 ms | rel 7.35e-14 |              - |
|      sincospi | Narrow |         uFP64_Fast | 147849216 |    304x |   3.659 ms | 0.05% |   3.643 ms | 0.04% |  40.590G |    304x |   3.638 ms | rel 5.10e-16 |              - |
|          atan | Narrow |         uFP64_Fast | 147849216 |    434x |   2.866 ms | 0.05% |   2.850 ms | 0.04% |  51.876G |    434x |   2.847 ms | rel 4.92e-16 |              - |
|         atan2 | Narrow |         uFP64_Fast | 147849216 |    456x |   2.228 ms | 0.05% |   2.212 ms | 0.03% |  66.850G |    456x |   2.208 ms | rel 4.69e-16 |              - |
|          asin | Narrow |         uFP64_Fast | 147849216 |    320x |   3.050 ms | 0.06% |   3.034 ms | 0.05% |  48.729G |    320x |   3.030 ms | rel 4.34e-16 |              - |
|          acos | Narrow |         uFP64_Fast | 147849216 |    402x |   3.097 ms | 0.05% |   3.081 ms | 0.04% |  47.992G |    402x |   3.077 ms | rel 4.31e-16 |              - |
|           pow | Narrow |         uFP64_Fast | 147849216 |    334x |   4.142 ms | 0.05% |   4.126 ms | 0.04% |  35.838G |    334x |   4.121 ms | rel 3.01e-16 |              - |
|          powi | Narrow |         uFP64_Fast | 147849216 |    308x | 523.081 us | 0.27% | 506.680 us | 0.23% | 291.800G |   1032x | 501.694 us | rel 5.52e-16 |              - |
|          cbrt | Narrow |         uFP64_Fast | 147849216 |    322x | 928.103 us | 0.17% | 911.890 us | 0.14% | 162.135G |    574x | 908.161 us | rel 4.31e-16 |              - |
|         rcbrt | Narrow |         uFP64_Fast | 147849216 |    322x |   1.086 ms | 0.13% |   1.069 ms | 0.12% | 138.257G |    491x |   1.066 ms | rel 5.25e-16 |              - |
|         hypot | Narrow |         uFP64_Fast | 147849216 |     10x | 921.346 us | 0.09% | 905.216 us | 0.00% | 163.330G |    578x | 901.464 us | rel 5.15e-16 |              - |
|        rhypot | Narrow |         uFP64_Fast | 147849216 |     10x | 929.981 us | 0.10% | 913.408 us | 0.00% | 161.865G |    573x | 910.248 us | rel 5.75e-16 |              - |
|        norm3d | Narrow |         uFP64_Fast | 147849216 |    424x | 862.677 us | 0.22% | 846.412 us | 0.16% | 174.678G |    620x | 842.851 us | rel 4.27e-16 |              - |
|        norm4d | Narrow |         uFP64_Fast | 147849216 |    392x | 982.432 us | 0.20% | 966.167 us | 0.17% | 153.027G |    543x | 962.688 us | rel 3.70e-16 |              - |
|       rnorm3d | Narrow |         uFP64_Fast | 147849216 |    452x |   1.063 ms | 0.16% |   1.047 ms | 0.14% | 141.276G |    501x |   1.043 ms | rel 5.22e-16 |              - |
|       rnorm4d | Narrow |         uFP64_Fast | 147849216 |    380x |   1.191 ms | 0.17% |   1.175 ms | 0.15% | 125.864G |    446x |   1.171 ms | rel 4.02e-16 |              - |
|          norm | Narrow |         uFP64_Fast | 147849216 |    300x |   1.292 ms | 0.16% |   1.275 ms | 0.14% | 115.919G |    412x |   1.272 ms | rel 4.14e-16 |              - |
|         rnorm | Narrow |         uFP64_Fast | 147849216 |    694x |   1.499 ms | 0.13% |   1.483 ms | 0.11% |  99.690G |    694x |   1.479 ms | rel 4.78e-16 |              - |
|          sinh | Narrow |         uFP64_Fast | 147849216 |    226x | 825.946 us | 0.18% | 809.704 us | 0.16% | 182.597G |    646x | 805.470 us | rel 4.40e-16 |              - |
|          cosh | Narrow |         uFP64_Fast | 147849216 |    712x | 844.717 us | 0.20% | 828.439 us | 0.17% | 178.467G |    712x | 823.857 us | rel 3.94e-16 |              - |
|          tanh | Narrow |         uFP64_Fast | 147849216 |    306x |   1.439 ms | 0.14% |   1.423 ms | 0.12% | 103.934G |    368x |   1.419 ms | rel 3.70e-16 |              - |
|         asinh | Narrow |         uFP64_Fast | 147849216 |    706x |   2.365 ms | 0.07% |   2.348 ms | 0.06% |  62.960G |    706x |   2.345 ms | rel 4.63e-16 |              - |
|         acosh | Narrow |         uFP64_Fast | 147849216 |    314x |   2.642 ms | 0.05% |   2.626 ms | 0.04% |  56.298G |    314x |   2.622 ms | rel 4.69e-16 |              - |
|         atanh | Narrow |         uFP64_Fast | 147849216 |    464x |   2.264 ms | 0.06% |   2.248 ms | 0.05% |  65.780G |    464x |   2.244 ms | rel 5.97e-16 |              - |
|           erf | Narrow |         uFP64_Fast | 147849216 |    462x |   1.506 ms | 0.12% |   1.490 ms | 0.11% |  99.238G |    462x |   1.487 ms | rel 4.33e-16 |              - |
|          erfc | Narrow |         uFP64_Fast | 147849216 |    356x |   1.677 ms | 0.12% |   1.661 ms | 0.10% |  89.011G |    356x |   1.657 ms | rel 3.55e-16 |              - |
|         erfcx | Narrow |         uFP64_Fast | 147849216 |    402x |   2.745 ms | 0.06% |   2.729 ms | 0.05% |  54.173G |    402x |   2.725 ms | rel 5.37e-16 |              - |
|        erfinv | Narrow |         uFP64_Fast | 147849216 |    368x |  10.387 ms | 0.03% |  10.371 ms | 0.02% |  14.256G |    368x |  10.366 ms | rel 4.77e-16 |              - |
|       erfcinv | Narrow |         uFP64_Fast | 147849216 |    458x |  12.314 ms | 0.04% |  12.297 ms | 0.04% |  12.023G |    458x |  12.295 ms | rel 4.54e-16 |              - |
|       normcdf | Narrow |         uFP64_Fast | 147849216 |    334x |   3.070 ms | 0.06% |   3.054 ms | 0.04% |  48.414G |    334x |   3.051 ms | rel 4.85e-16 |              - |
|    normcdfinv | Narrow |         uFP64_Fast | 147849216 |    356x |   3.042 ms | 0.06% |   3.026 ms | 0.05% |  48.859G |    356x |   3.019 ms | rel 6.72e-14 |              - |
|        lgamma | Narrow |         uFP64_Fast | 147849216 |    320x |   7.966 ms | 0.03% |   7.950 ms | 0.02% |  18.597G |    320x |   7.946 ms | rel 4.90e-16 |              - |
|        tgamma | Narrow |         uFP64_Fast | 147849216 |    306x |   4.769 ms | 0.03% |   4.753 ms | 0.03% |  31.109G |    306x |   4.749 ms | rel 4.41e-16 |              - |
| cyl_bessel_i0 | Narrow |         uFP64_Fast | 147849216 |    372x |   2.132 ms | 0.08% |   2.116 ms | 0.07% |  69.865G |    372x |   2.112 ms | rel 4.17e-16 |              - |
| cyl_bessel_i1 | Narrow |         uFP64_Fast | 147849216 |    340x |   2.402 ms | 0.06% |   2.386 ms | 0.04% |  61.963G |    340x |   2.382 ms | rel 4.43e-16 |              - |
|            j0 | Narrow |         uFP64_Fast | 147849216 |    440x |   2.656 ms | 0.05% |   2.640 ms | 0.04% |  56.008G |    440x |   2.634 ms | rel 5.98e-16 |              - |
|            j1 | Narrow |         uFP64_Fast | 147849216 |    346x |   2.840 ms | 0.06% |   2.824 ms | 0.04% |  52.359G |    346x |   2.818 ms | rel 3.56e-16 |              - |
|            y0 | Narrow |         uFP64_Fast | 147849216 |    318x |   3.666 ms | 0.05% |   3.650 ms | 0.04% |  40.510G |    318x |   3.646 ms | rel 4.94e-16 |              - |
|            y1 | Narrow |         uFP64_Fast | 147849216 |    426x |   3.882 ms | 0.05% |   3.866 ms | 0.05% |  38.243G |    426x |   3.848 ms | rel 5.63e-16 |              - |
|            jn | Narrow |         uFP64_Fast | 147849216 |    344x |  25.951 ms | 0.02% |  25.934 ms | 0.02% |   5.701G |    344x |  25.932 ms | rel 5.21e-16 |              - |
|            yn | Narrow |         uFP64_Fast | 147849216 |    358x |  14.985 ms | 0.03% |  14.969 ms | 0.03% |   9.877G |    358x |  14.965 ms | rel 6.36e-16 |              - |
|           log |   Wide |         uFP64_Fast | 147849216 |    490x |   1.555 ms | 0.43% |   1.539 ms | 0.43% |  96.083G |    490x |   1.534 ms | rel 2.13e-14 |              - |
|          log2 |   Wide |         uFP64_Fast | 147849216 |    576x |   1.556 ms | 0.62% |   1.540 ms | 0.62% |  96.029G |    576x |   1.537 ms | rel 2.36e-14 |              - |
|         log10 |   Wide |         uFP64_Fast | 147849216 |    406x |   1.598 ms | 0.48% |   1.582 ms | 0.48% |  93.462G |    406x |   1.579 ms | rel 2.22e-14 |              - |
|         log1p |   Wide |         uFP64_Fast | 147849216 |    310x |   2.529 ms | 0.04% |   2.513 ms | 0.03% |  58.836G |    310x |   2.509 ms | rel 4.58e-15 |              - |
|           exp |   Wide |         uFP64_Fast | 147849216 |    434x |   1.499 ms | 0.11% |   1.483 ms | 0.09% |  99.724G |    434x |   1.479 ms | rel 1.69e-13 |              - |
|          exp2 |   Wide |         uFP64_Fast | 147849216 |    310x |   1.506 ms | 0.13% |   1.489 ms | 0.11% |  99.263G |    351x |   1.485 ms | rel 1.16e-13 |              - |
|         exp10 |   Wide |         uFP64_Fast | 147849216 |    354x |   1.577 ms | 0.12% |   1.561 ms | 0.11% |  94.712G |    354x |   1.557 ms | rel 1.75e-13 |              - |
|         expm1 |   Wide |         uFP64_Fast | 147849216 |    340x |   2.558 ms | 0.05% |   2.541 ms | 0.03% |  58.178G |    340x |   2.538 ms | rel 1.69e-13 |              - |
|           sin |   Wide |         uFP64_Fast | 147849216 |    504x |   3.289 ms | 0.04% |   3.273 ms | 0.03% |  45.178G |    504x |   3.269 ms | rel 1.15e-08 |              - |
|           cos |   Wide |         uFP64_Fast | 147849216 |    328x |   3.239 ms | 0.05% |   3.223 ms | 0.04% |  45.878G |    328x |   3.219 ms | rel 2.22e-09 |              - |
|           tan |   Wide |         uFP64_Fast | 147849216 |    402x |   3.705 ms | 0.05% |   3.688 ms | 0.05% |  40.085G |    402x |   3.685 ms | rel 6.86e-07 |              - |
|        sincos |   Wide |         uFP64_Fast | 147849216 |    514x |   3.443 ms | 0.05% |   3.427 ms | 0.05% |  43.142G |    514x |   3.423 ms | rel 3.57e-09 |              - |
|         sinpi |   Wide |         uFP64_Fast | 147849216 |    376x |   3.024 ms | 0.18% |   3.007 ms | 0.18% |  49.162G |    376x |   3.006 ms | rel 2.72e-08 |              - |
|         cospi |   Wide |         uFP64_Fast | 147849216 |    350x |   3.018 ms | 0.16% |   3.002 ms | 0.16% |  49.251G |    350x |   3.000 ms | rel 2.64e-08 |              - |
|      sincospi |   Wide |         uFP64_Fast | 147849216 |    326x |   3.185 ms | 0.17% |   3.168 ms | 0.16% |  46.667G |    326x |   3.167 ms | rel 8.08e-08 |              - |
|          atan |   Wide |         uFP64_Fast | 147849216 |    320x |   2.673 ms | 0.22% |   2.656 ms | 0.21% |  55.659G |    320x |   2.654 ms | rel 1.08e-15 |              - |
|         atan2 |   Wide |         uFP64_Fast | 147849216 |    376x |   3.303 ms | 0.36% |   3.287 ms | 0.36% |  44.984G |    376x |   3.283 ms | rel 1.44e-15 |              - |
|          asin |   Wide |         uFP64_Fast | 147849216 |    378x |   3.013 ms | 0.05% |   2.996 ms | 0.04% |  49.341G |    378x |   2.993 ms | rel 7.05e-14 |              - |
|          acos |   Wide |         uFP64_Fast | 147849216 |    464x |   4.560 ms | 0.02% |   4.543 ms | 0.02% |  32.542G |    464x |   4.540 ms | rel 1.00e-15 |              - |
|           pow |   Wide |         uFP64_Fast | 147849216 |    532x |   4.573 ms | 0.29% |   4.556 ms | 0.29% |  32.449G |    532x |   4.554 ms | rel 5.84e-16 |              - |
|          powi |   Wide |         uFP64_Fast | 147849216 |    408x | 562.865 us | 0.27% | 546.697 us | 0.23% | 270.441G |    955x | 542.054 us | rel 5.66e-10 |              - |
|          cbrt |   Wide |         uFP64_Fast | 147849216 |    316x | 972.862 us | 0.11% | 956.672 us | 0.07% | 154.545G |    545x | 952.748 us | rel 2.90e-15 |              - |
|         rcbrt |   Wide |         uFP64_Fast | 147849216 |    352x |   1.135 ms | 0.17% |   1.118 ms | 0.15% | 132.202G |    469x |   1.115 ms | rel 1.36e-15 |              - |
|         hypot |   Wide |         uFP64_Fast | 147849216 |    632x | 911.462 us | 0.19% | 895.367 us | 0.15% | 165.127G |    632x | 889.973 us | rel 4.49e-16 |              - |
|        rhypot |   Wide |         uFP64_Fast | 147849216 |    438x |   1.062 ms | 0.15% |   1.045 ms | 0.11% | 141.425G |    501x |   1.041 ms | rel 7.20e-16 |              - |
|        norm3d |   Wide |         uFP64_Fast | 147849216 |    320x |   1.080 ms | 0.19% |   1.063 ms | 0.17% | 139.028G |    491x |   1.059 ms | rel 7.76e-16 |              - |
|        norm4d |   Wide |         uFP64_Fast | 147849216 |    302x |   1.283 ms | 0.16% |   1.267 ms | 0.13% | 116.724G |    412x |   1.263 ms | rel 7.76e-16 |              - |
|       rnorm3d |   Wide |         uFP64_Fast | 147849216 |    304x |   1.271 ms | 0.15% |   1.254 ms | 0.13% | 117.862G |    417x |   1.251 ms | rel 3.41e-16 |              - |
|       rnorm4d |   Wide |         uFP64_Fast | 147849216 |    300x |   1.484 ms | 0.14% |   1.468 ms | 0.12% | 100.715G |    357x |   1.464 ms | rel 5.93e-16 |              - |
|          norm |   Wide |         uFP64_Fast | 147849216 |    366x |   1.740 ms | 0.11% |   1.723 ms | 0.10% |  85.785G |    366x |   1.720 ms | rel 7.76e-16 |              - |
|         rnorm |   Wide |         uFP64_Fast | 147849216 |    390x |   1.946 ms | 0.10% |   1.930 ms | 0.09% |  76.597G |    390x |   1.927 ms | rel 4.73e-16 |              - |
|          sinh |   Wide |         uFP64_Fast | 147849216 |    340x |   2.314 ms | 0.55% |   2.297 ms | 0.55% |  64.357G |    340x |   2.293 ms | rel 1.73e-12 |              - |
|          cosh |   Wide |         uFP64_Fast | 147849216 |    394x |   2.249 ms | 0.45% |   2.233 ms | 0.45% |  66.204G |    394x |   2.230 ms | rel 1.08e-13 |              - |
|          tanh |   Wide |         uFP64_Fast | 147849216 |    322x |   1.597 ms | 0.41% |   1.581 ms | 0.41% |  93.525G |    332x |   1.578 ms | rel 1.29e-15 |              - |
|         asinh |   Wide |         uFP64_Fast | 147849216 |    302x |   3.643 ms | 0.04% |   3.627 ms | 0.03% |  40.764G |    302x |   3.622 ms | rel 9.61e-15 |              - |
|         acosh |   Wide |         uFP64_Fast | 147849216 |    638x |   3.975 ms | 0.03% |   3.959 ms | 0.02% |  37.344G |    638x |   3.955 ms | rel 5.60e-16 |              - |
|         atanh |   Wide |         uFP64_Fast | 147849216 |    302x |   2.244 ms | 0.06% |   2.228 ms | 0.04% |  66.348G |    302x |   2.224 ms | rel 1.08e-12 |              - |
|           erf |   Wide |         uFP64_Fast | 147849216 |    496x |   6.942 ms | 0.15% |   6.926 ms | 0.15% |  21.347G |    496x |   6.925 ms | rel 1.92e-15 |              - |
|          erfc |   Wide |         uFP64_Fast | 147849216 |    388x |   8.265 ms | 0.17% |   8.249 ms | 0.17% |  17.923G |    388x |   8.247 ms | rel 3.59e-16 |              - |
|         erfcx |   Wide |         uFP64_Fast | 147849216 |    348x |   6.357 ms | 0.11% |   6.341 ms | 0.11% |  23.316G |    348x |   6.338 ms | rel 1.32e-13 |              - |
|        erfinv |   Wide |         uFP64_Fast | 147849216 |    452x |  33.166 ms | 0.03% |  33.150 ms | 0.03% |   4.460G |    452x |  33.144 ms | rel 3.47e-13 |              - |
|       erfcinv |   Wide |         uFP64_Fast | 147849216 |    360x |  33.102 ms | 0.06% |  33.087 ms | 0.06% |   4.469G |    360x |  33.083 ms | rel 4.36e-14 |              - |
|       normcdf |   Wide |         uFP64_Fast | 147849216 |    452x |  16.095 ms | 0.13% |  16.080 ms | 0.13% |   9.195G |    452x |  16.069 ms | rel 4.40e-16 |              - |
|    normcdfinv |   Wide |         uFP64_Fast | 147849216 |    382x |   6.259 ms | 0.03% |   6.244 ms | 0.03% |  23.678G |    382x |   6.239 ms | rel 1.59e-13 |              - |
|        lgamma |   Wide |         uFP64_Fast | 147849216 |    550x |  16.811 ms | 0.02% |  16.796 ms | 0.02% |   8.803G |    550x |  16.792 ms | rel 1.07e-15 |              - |
|        tgamma |   Wide |         uFP64_Fast | 147849216 |    370x |  22.258 ms | 0.02% |  22.243 ms | 0.02% |   6.647G |    370x |  22.235 ms | rel 1.87e-13 |              - |
| cyl_bessel_i0 |   Wide |         uFP64_Fast | 147849216 |    552x |   8.112 ms | 0.02% |   8.097 ms | 0.01% |  18.260G |    552x |   8.094 ms | rel 7.15e-14 |              - |
| cyl_bessel_i1 |   Wide |         uFP64_Fast | 147849216 |    524x |   8.364 ms | 0.02% |   8.350 ms | 0.01% |  17.707G |    524x |   8.347 ms | rel 7.15e-14 |              - |
|            j0 |   Wide |         uFP64_Fast | 147849216 |    416x |  10.272 ms | 0.02% |  10.257 ms | 0.02% |  14.414G |    416x |  10.253 ms | rel 1.99e-14 |              - |
|            j1 |   Wide |         uFP64_Fast | 147849216 |    334x |  10.536 ms | 0.04% |  10.521 ms | 0.04% |  14.053G |    334x |  10.516 ms | rel 1.00e-12 |              - |
|            y0 |   Wide |         uFP64_Fast | 147849216 |    350x |  11.552 ms | 0.05% |  11.537 ms | 0.04% |  12.815G |    350x |  11.533 ms | rel 2.07e-13 |              - |
|            y1 |   Wide |         uFP64_Fast | 147849216 |    316x |  11.561 ms | 0.04% |  11.547 ms | 0.04% |  12.804G |    316x |  11.543 ms | rel 1.61e-14 |              - |
|            jn |   Wide |         uFP64_Fast | 147849216 |    286x |  52.511 ms | 0.24% |  52.495 ms | 0.24% |   2.816G |    286x |  52.463 ms | rel 4.81e-13 |              - |
|            yn |   Wide |         uFP64_Fast | 147849216 |    545x |  27.439 ms | 0.18% |  27.424 ms | 0.18% |   5.391G |    545x |  27.412 ms | rel 4.70e-15 |              - |
|           log | Narrow | uFP64_Exact_Native | 147849216 |    550x |   2.723 ms | 0.45% |   2.708 ms | 0.45% |  54.600G |    550x |   2.706 ms | rel 1.54e-16 | 0.0008% (1195) |
|          log2 | Narrow | uFP64_Exact_Native | 147849216 |    392x |   2.853 ms | 0.38% |   2.836 ms | 0.38% |  52.125G |    392x |   2.835 ms | rel 4.11e-16 | 0.0008% (1119) |
|         log10 | Narrow | uFP64_Exact_Native | 147849216 |    386x |   2.928 ms | 0.32% |   2.911 ms | 0.32% |  50.783G |    386x |   2.910 ms | rel 3.50e-16 | 0.0007% (1057) |
|         log1p | Narrow | uFP64_Exact_Native | 147849216 |    372x |   3.330 ms | 0.37% |   3.314 ms | 0.37% |  44.612G |    372x |   3.314 ms | rel 2.87e-16 | 0.0008% (1159) |
|           exp | Narrow | uFP64_Exact_Native | 147849216 |    380x |   1.846 ms | 0.48% |   1.830 ms | 0.48% |  80.790G |    380x |   1.831 ms | rel 2.70e-16 |  0.0001% (151) |
|          exp2 | Narrow | uFP64_Exact_Native | 147849216 |    410x |   1.959 ms | 0.19% |   1.943 ms | 0.19% |  76.108G |    410x |   1.943 ms | rel 3.17e-16 |  0.0001% (142) |
|         exp10 | Narrow | uFP64_Exact_Native | 147849216 |    700x |   1.933 ms | 0.11% |   1.917 ms | 0.09% |  77.143G |    700x |   1.916 ms | rel 2.72e-16 |   0.0001% (75) |
|         expm1 | Narrow | uFP64_Exact_Native | 147849216 |    374x |   2.100 ms | 0.95% |   2.084 ms | 0.95% |  70.954G |    374x |   2.084 ms | rel 3.48e-16 |  0.0004% (604) |
|           sin | Narrow | uFP64_Exact_Native | 147849216 |    412x |   1.934 ms | 0.79% |   1.918 ms | 0.80% |  77.084G |    412x |   1.916 ms | rel 2.38e-16 |  0.0001% (206) |
|           cos | Narrow | uFP64_Exact_Native | 147849216 |    412x |   1.849 ms | 0.23% |   1.833 ms | 0.22% |  80.681G |    412x |   1.832 ms | rel 2.58e-16 |  0.0001% (155) |
|           tan | Narrow | uFP64_Exact_Native | 147849216 |    414x |   2.555 ms | 0.40% |   2.539 ms | 0.40% |  58.236G |    414x |   2.537 ms | rel 2.04e-16 |  0.0002% (280) |
|        sincos | Narrow | uFP64_Exact_Native | 147849216 |    334x |   2.710 ms | 0.24% |   2.693 ms | 0.24% |  54.891G |    334x |   2.691 ms | rel 1.67e-16 |  0.0002% (361) |
|         sinpi | Narrow | uFP64_Exact_Native | 147849216 |    506x |   1.968 ms | 0.41% |   1.952 ms | 0.40% |  75.734G |    506x |   1.951 ms | rel 2.49e-16 |  0.0002% (253) |
|         cospi | Narrow | uFP64_Exact_Native | 147849216 |    360x |   2.056 ms | 0.50% |   2.039 ms | 0.50% |  72.497G |    360x |   2.038 ms | rel 7.60e-13 |  0.0002% (274) |
|      sincospi | Narrow | uFP64_Exact_Native | 147849216 |    376x |   2.889 ms | 0.63% |   2.872 ms | 0.63% |  51.471G |    376x |   2.869 ms | rel 2.65e-16 | 0.0011% (1687) |
|          atan | Narrow | uFP64_Exact_Native | 147849216 |    348x |   2.440 ms | 0.58% |   2.423 ms | 0.58% |  61.013G |    348x |   2.423 ms | rel 2.47e-16 |  0.0004% (569) |
|         atan2 | Narrow | uFP64_Exact_Native | 147849216 |    422x |   2.579 ms | 0.74% |   2.564 ms | 0.74% |  57.657G |    422x |   2.563 ms | rel 3.14e-16 |  0.0004% (569) |
|          asin | Narrow | uFP64_Exact_Native | 147849216 |    334x |   4.952 ms | 0.04% |   4.936 ms | 0.04% |  29.955G |    334x |   4.934 ms | rel 4.11e-16 |   0.0000% (20) |
|          acos | Narrow | uFP64_Exact_Native | 147849216 |    408x |   4.565 ms | 0.06% |   4.549 ms | 0.05% |  32.504G |    408x |   4.547 ms | rel 2.18e-16 |   0.0000% (36) |
|           pow | Narrow | uFP64_Exact_Native | 147849216 |    700x |   7.052 ms | 0.77% |   7.037 ms | 0.77% |  21.010G |    700x |   7.039 ms | rel 2.99e-16 | 0.0061% (9088) |
|          powi | Narrow | uFP64_Exact_Native | 147849216 |    368x |   1.477 ms | 1.06% |   1.463 ms | 1.07% | 101.071G |    368x |   1.461 ms | rel 3.70e-16 |   0.0001% (74) |
|          cbrt | Narrow | uFP64_Exact_Native | 147849216 |    412x |   1.245 ms | 0.14% |   1.228 ms | 0.11% | 120.378G |    426x |   1.225 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow | uFP64_Exact_Native | 147849216 |    400x |   1.524 ms | 0.09% |   1.508 ms | 0.07% |  98.043G |    400x |   1.505 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow | uFP64_Exact_Native | 147849216 |    368x |   1.212 ms | 0.12% |   1.196 ms | 0.09% | 123.661G |    438x |   1.192 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow | uFP64_Exact_Native | 147849216 |    358x |   1.553 ms | 0.09% |   1.537 ms | 0.07% |  96.191G |    358x |   1.534 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow | uFP64_Exact_Native | 147849216 |    306x |   1.410 ms | 0.10% |   1.394 ms | 0.08% | 106.089G |    376x |   1.390 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow | uFP64_Exact_Native | 147849216 |    328x |   1.586 ms | 0.09% |   1.570 ms | 0.07% |  94.189G |    334x |   1.566 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow | uFP64_Exact_Native | 147849216 |    380x |   1.720 ms | 0.06% |   1.704 ms | 0.04% |  86.760G |    380x |   1.701 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow | uFP64_Exact_Native | 147849216 |    710x |   1.868 ms | 0.05% |   1.851 ms | 0.02% |  79.855G |    710x |   1.848 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow | uFP64_Exact_Native | 147849216 |    294x |   1.479 ms | 0.08% |   1.462 ms | 0.04% | 101.102G |    358x |   1.458 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow | uFP64_Exact_Native | 147849216 |    360x |   1.681 ms | 0.07% |   1.665 ms | 0.05% |  88.810G |    360x |   1.661 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow | uFP64_Exact_Native | 147849216 |    364x |   1.511 ms | 0.55% |   1.495 ms | 0.56% |  98.874G |    364x |   1.493 ms | rel 4.19e-16 |  0.0002% (281) |
|          cosh | Narrow | uFP64_Exact_Native | 147849216 |    484x |   2.445 ms | 0.31% |   2.429 ms | 0.31% |  60.865G |    484x |   2.427 ms | rel 3.91e-16 |  0.0001% (129) |
|          tanh | Narrow | uFP64_Exact_Native | 147849216 |    588x |   2.820 ms | 0.33% |   2.804 ms | 0.33% |  52.730G |    588x |   2.803 ms | rel 2.49e-16 |  0.0002% (278) |
|         asinh | Narrow | uFP64_Exact_Native | 147849216 |    454x |   4.141 ms | 0.39% |   4.124 ms | 0.39% |  35.848G |    454x |   4.123 ms | rel 2.44e-16 |  0.0002% (292) |
|         acosh | Narrow | uFP64_Exact_Native | 147849216 |    358x |   4.756 ms | 0.15% |   4.740 ms | 0.15% |  31.192G |    358x |   4.738 ms | rel 3.55e-16 |  0.0002% (266) |
|         atanh | Narrow | uFP64_Exact_Native | 147849216 |    538x |   4.404 ms | 0.57% |   4.387 ms | 0.57% |  33.699G |    538x |   4.383 ms | rel 3.98e-16 | 0.0007% (1098) |
|           erf | Narrow | uFP64_Exact_Native | 147849216 |    314x |   3.024 ms | 0.19% |   3.008 ms | 0.19% |  49.149G |    314x |   3.008 ms | rel 2.25e-16 |  0.0002% (279) |
|          erfc | Narrow | uFP64_Exact_Native | 147849216 |    414x |   3.218 ms | 0.50% |   3.202 ms | 0.50% |  46.178G |    414x |   3.198 ms | rel 2.34e-16 | 0.0015% (2245) |
|         erfcx | Narrow | uFP64_Exact_Native | 147849216 |    362x |   2.642 ms | 0.37% |   2.626 ms | 0.37% |  56.297G |    362x |   2.624 ms | rel 3.57e-16 |   0.0000% (59) |
|        erfinv | Narrow | uFP64_Exact_Native | 147849216 |    338x |   4.225 ms | 0.53% |   4.209 ms | 0.53% |  35.128G |    338x |   4.201 ms | rel 4.54e-16 |    0.0000% (6) |
|       erfcinv | Narrow | uFP64_Exact_Native | 147849216 |    352x |   4.443 ms | 0.37% |   4.427 ms | 0.37% |  33.399G |    352x |   4.421 ms | rel 5.58e-16 |    0.0000% (7) |
|       normcdf | Narrow | uFP64_Exact_Native | 147849216 |    386x |   3.435 ms | 1.01% |   3.419 ms | 1.01% |  43.248G |    386x |   3.412 ms | rel 3.25e-16 |  0.0002% (265) |
|    normcdfinv | Narrow | uFP64_Exact_Native | 147849216 |    506x |   4.398 ms | 0.12% |   4.382 ms | 0.12% |  33.742G |    506x |   4.380 ms | rel 1.09e-13 |   0.0000% (13) |
|        lgamma | Narrow | uFP64_Exact_Native | 147849216 |    498x |   8.748 ms | 0.40% |   8.734 ms | 0.40% |  16.929G |    498x |   8.730 ms | rel 3.87e-16 |  0.0001% (160) |
|        tgamma | Narrow | uFP64_Exact_Native | 147849216 |    348x |   4.755 ms | 0.22% |   4.739 ms | 0.22% |  31.201G |    348x |   4.737 ms | rel 3.40e-16 |  0.0001% (113) |
| cyl_bessel_i0 | Narrow | uFP64_Exact_Native | 147849216 |    302x |   2.218 ms | 0.20% |   2.201 ms | 0.20% |  67.163G |    302x |   2.199 ms | rel 2.08e-16 |    0.0000% (9) |
| cyl_bessel_i1 | Narrow | uFP64_Exact_Native | 147849216 |    310x |   2.469 ms | 0.10% |   2.453 ms | 0.09% |  60.281G |    310x |   2.450 ms | rel 4.30e-16 |    0.0000% (9) |
|            j0 | Narrow | uFP64_Exact_Native | 147849216 |    322x |   2.772 ms | 0.10% |   2.756 ms | 0.10% |  53.645G |    322x |   2.754 ms | rel 5.91e-16 |   0.0000% (34) |
|            j1 | Narrow | uFP64_Exact_Native | 147849216 |    344x |   3.226 ms | 0.20% |   3.210 ms | 0.20% |  46.064G |    344x |   3.207 ms | rel 2.29e-16 |  0.0001% (112) |
|            y0 | Narrow | uFP64_Exact_Native | 147849216 |    436x |   4.063 ms | 0.34% |   4.047 ms | 0.34% |  36.532G |    436x |   4.045 ms | rel 4.94e-16 |  0.0001% (145) |
|            y1 | Narrow | uFP64_Exact_Native | 147849216 |    510x |   4.120 ms | 0.29% |   4.104 ms | 0.29% |  36.025G |    510x |   4.102 ms | rel 5.40e-16 |  0.0002% (330) |
|            jn | Narrow | uFP64_Exact_Native | 147849216 |    368x |  26.216 ms | 0.02% |  26.199 ms | 0.02% |   5.643G |    368x |  26.197 ms | rel 4.24e-16 |   0.0000% (18) |
|            yn | Narrow | uFP64_Exact_Native | 147849216 |    604x |  15.673 ms | 0.60% |  15.657 ms | 0.60% |   9.443G |    604x |  15.645 ms | rel 7.72e-16 |   0.0000% (73) |
|           log |   Wide | uFP64_Exact_Native | 147849216 |    392x |   3.683 ms | 0.78% |   3.666 ms | 0.78% |  40.326G |    392x |   3.662 ms |        0 ULP | 0.0008% (1176) |
|          log2 |   Wide | uFP64_Exact_Native | 147849216 |    414x |   3.907 ms | 0.65% |   3.891 ms | 0.66% |  37.999G |    414x |   3.888 ms | rel 2.50e-14 |  0.0006% (953) |
|         log10 |   Wide | uFP64_Exact_Native | 147849216 |    430x |   3.990 ms | 0.91% |   3.974 ms | 0.91% |  37.206G |    430x |   3.969 ms | rel 2.68e-14 | 0.0010% (1499) |
|         log1p |   Wide | uFP64_Exact_Native | 147849216 |    454x |   5.990 ms | 0.17% |   5.974 ms | 0.17% |  24.750G |    454x |   5.971 ms |        0 ULP |  0.0006% (863) |
|           exp |   Wide | uFP64_Exact_Native | 147849216 |    372x |   2.104 ms | 0.32% |   2.088 ms | 0.32% |  70.804G |    372x |   2.085 ms | rel 1.98e-16 |   0.0000% (54) |
|          exp2 |   Wide | uFP64_Exact_Native | 147849216 |    334x |   2.240 ms | 0.15% |   2.224 ms | 0.14% |  66.482G |    334x |   2.221 ms | rel 2.03e-16 |  0.0001% (124) |
|         exp10 |   Wide | uFP64_Exact_Native | 147849216 |    370x |   2.186 ms | 0.14% |   2.170 ms | 0.13% |  68.129G |    370x |   2.167 ms | rel 3.90e-16 |   0.0000% (36) |
|         expm1 |   Wide | uFP64_Exact_Native | 147849216 |    526x |   2.590 ms | 0.37% |   2.574 ms | 0.37% |  57.440G |    526x |   2.570 ms | rel 1.98e-16 |  0.0003% (426) |
|           sin |   Wide | uFP64_Exact_Native | 147849216 |    426x |   2.272 ms | 0.36% |   2.256 ms | 0.36% |  65.544G |    426x |   2.252 ms | rel 1.32e-15 | 0.0021% (3102) |
|           cos |   Wide | uFP64_Exact_Native | 147849216 |    320x |   2.242 ms | 0.32% |   2.227 ms | 0.33% |  66.389G |    320x |   2.225 ms | rel 2.84e-16 | 0.0021% (3064) |
|           tan |   Wide | uFP64_Exact_Native | 147849216 |    564x |   3.165 ms | 0.51% |   3.149 ms | 0.51% |  46.948G |    564x |   3.146 ms | rel 2.93e-16 | 0.0035% (5126) |
|        sincos |   Wide | uFP64_Exact_Native | 147849216 |    552x |   3.376 ms | 0.35% |   3.360 ms | 0.36% |  44.005G |    552x |   3.356 ms | rel 3.56e-16 | 0.0042% (6166) |
|         sinpi |   Wide | uFP64_Exact_Native | 147849216 |    446x |   2.244 ms | 0.59% |   2.228 ms | 0.60% |  66.363G |    446x |   2.222 ms | rel 6.21e-16 |  0.0002% (230) |
|         cospi |   Wide | uFP64_Exact_Native | 147849216 |    416x |   2.256 ms | 0.28% |   2.239 ms | 0.28% |  66.021G |    416x |   2.236 ms | rel 4.34e-16 |  0.0002% (263) |
|      sincospi |   Wide | uFP64_Exact_Native | 147849216 |    378x |   3.313 ms | 0.40% |   3.297 ms | 0.40% |  44.843G |    378x |   3.290 ms | rel 1.82e-15 | 0.0012% (1795) |
|          atan |   Wide | uFP64_Exact_Native | 147849216 |    472x |   2.953 ms | 0.29% |   2.937 ms | 0.29% |  50.349G |    472x |   2.933 ms | rel 8.48e-16 |  0.0002% (352) |
|         atan2 |   Wide | uFP64_Exact_Native | 147849216 |    358x |   3.112 ms | 0.31% |   3.096 ms | 0.31% |  47.758G |    358x |   3.094 ms | rel 6.53e-16 |  0.0003% (493) |
|          asin |   Wide | uFP64_Exact_Native | 147849216 |    418x |   5.455 ms | 0.08% |   5.439 ms | 0.08% |  27.184G |    418x |   5.436 ms | rel 2.03e-15 |   0.0000% (35) |
|          acos |   Wide | uFP64_Exact_Native | 147849216 |    326x |   5.977 ms | 0.05% |   5.961 ms | 0.05% |  24.804G |    326x |   5.958 ms | rel 2.86e-16 |   0.0000% (36) |
|           pow |   Wide | uFP64_Exact_Native | 147849216 |    472x |   8.761 ms | 0.36% |   8.745 ms | 0.36% |  16.907G |    472x |   8.740 ms | rel 3.90e-16 | 0.0063% (9324) |
|          powi |   Wide | uFP64_Exact_Native | 147849216 |    542x |   1.658 ms | 0.35% |   1.641 ms | 0.32% |  90.082G |    542x |   1.638 ms | rel 6.62e-13 |  0.0001% (105) |
|          cbrt |   Wide | uFP64_Exact_Native | 147849216 |    206x |   1.319 ms | 0.12% |   1.303 ms | 0.09% | 113.479G |    402x |   1.299 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide | uFP64_Exact_Native | 147849216 |    322x |   1.609 ms | 0.11% |   1.592 ms | 0.10% |  92.853G |    328x |   1.589 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide | uFP64_Exact_Native | 147849216 |    318x |   1.465 ms | 0.11% |   1.449 ms | 0.09% | 102.026G |    361x |   1.446 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide | uFP64_Exact_Native | 147849216 |    428x |   1.745 ms | 0.08% |   1.729 ms | 0.06% |  85.510G |    428x |   1.726 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide | uFP64_Exact_Native | 147849216 |    324x |   1.687 ms | 0.07% |   1.672 ms | 0.06% |  88.411G |    324x |   1.670 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide | uFP64_Exact_Native | 147849216 |    356x |   1.891 ms | 0.07% |   1.874 ms | 0.05% |  78.879G |    356x |   1.871 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide | uFP64_Exact_Native | 147849216 |    316x |   1.996 ms | 0.08% |   1.979 ms | 0.06% |  74.693G |    316x |   1.976 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide | uFP64_Exact_Native | 147849216 |    304x |   2.183 ms | 0.07% |   2.167 ms | 0.06% |  68.232G |    304x |   2.164 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide | uFP64_Exact_Native | 147849216 |    302x |   1.941 ms | 0.09% |   1.924 ms | 0.07% |  76.832G |    302x |   1.921 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide | uFP64_Exact_Native | 147849216 |    436x |   2.148 ms | 0.09% |   2.132 ms | 0.08% |  69.359G |    436x |   2.128 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide | uFP64_Exact_Native | 147849216 |    382x |   3.781 ms | 0.29% |   3.765 ms | 0.29% |  39.272G |    382x |   3.760 ms | rel 4.23e-16 |  0.0001% (195) |
|          cosh |   Wide | uFP64_Exact_Native | 147849216 |    394x |   2.794 ms | 0.31% |   2.777 ms | 0.31% |  53.232G |    394x |   2.775 ms | rel 2.10e-16 |  0.0001% (104) |
|          tanh |   Wide | uFP64_Exact_Native | 147849216 |    316x |   3.529 ms | 0.21% |   3.513 ms | 0.20% |  42.089G |    316x |   3.510 ms | rel 6.44e-16 |  0.0001% (195) |
|         asinh |   Wide | uFP64_Exact_Native | 147849216 |    370x |   4.904 ms | 0.41% |   4.888 ms | 0.41% |  30.249G |    370x |   4.888 ms | rel 3.42e-15 |  0.0001% (124) |
|         acosh |   Wide | uFP64_Exact_Native | 147849216 |    364x |   5.495 ms | 0.23% |   5.479 ms | 0.23% |  26.987G |    364x |   5.475 ms | rel 3.73e-16 |  0.0002% (230) |
|         atanh |   Wide | uFP64_Exact_Native | 147849216 |    442x |   4.475 ms | 0.25% |   4.458 ms | 0.25% |  33.163G |    442x |   4.456 ms | rel 3.15e-15 | 0.0007% (1057) |
|           erf |   Wide | uFP64_Exact_Native | 147849216 |    680x |   6.622 ms | 0.47% |   6.605 ms | 0.47% |  22.384G |    680x |   6.598 ms | rel 6.02e-16 |  0.0006% (858) |
|          erfc |   Wide | uFP64_Exact_Native | 147849216 |    494x |   7.154 ms | 0.44% |   7.138 ms | 0.44% |  20.713G |    494x |   7.134 ms | rel 3.59e-16 | 0.0016% (2383) |
|         erfcx |   Wide | uFP64_Exact_Native | 147849216 |    414x |   9.550 ms | 0.15% |   9.534 ms | 0.15% |  15.508G |    414x |   9.529 ms | rel 3.49e-16 |  0.0001% (194) |
|        erfinv |   Wide | uFP64_Exact_Native | 147849216 |    652x |   7.284 ms | 0.16% |   7.268 ms | 0.15% |  20.343G |    652x |   7.262 ms | rel 7.62e-15 |   0.0000% (17) |
|       erfcinv |   Wide | uFP64_Exact_Native | 147849216 |    512x |   6.510 ms | 0.03% |   6.493 ms | 0.02% |  22.770G |    512x |   6.487 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide | uFP64_Exact_Native | 147849216 |    376x |   8.214 ms | 0.20% |   8.197 ms | 0.20% |  18.036G |    376x |   8.194 ms | rel 2.20e-16 |  0.0005% (719) |
|    normcdfinv |   Wide | uFP64_Exact_Native | 147849216 |    344x |   8.471 ms | 0.44% |   8.455 ms | 0.45% |  17.487G |    344x |   8.448 ms | rel 1.39e-15 |   0.0000% (18) |
|        lgamma |   Wide | uFP64_Exact_Native | 147849216 |    576x |  21.062 ms | 0.22% |  21.046 ms | 0.22% |   7.025G |    576x |  21.040 ms | rel 4.29e-16 |  0.0002% (228) |
|        tgamma |   Wide | uFP64_Exact_Native | 147849216 |    577x |  25.905 ms | 0.20% |  25.888 ms | 0.20% |   5.711G |    577x |  25.875 ms | rel 3.42e-16 |  0.0002% (332) |
| cyl_bessel_i0 |   Wide | uFP64_Exact_Native | 147849216 |    416x |   8.910 ms | 0.04% |   8.894 ms | 0.04% |  16.623G |    416x |   8.891 ms | rel 3.59e-16 |   0.0000% (18) |
| cyl_bessel_i1 |   Wide | uFP64_Exact_Native | 147849216 |    368x |   9.013 ms | 0.03% |   8.997 ms | 0.03% |  16.433G |    368x |   8.994 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide | uFP64_Exact_Native | 147849216 |    620x |  10.880 ms | 0.30% |  10.863 ms | 0.30% |  13.610G |    620x |  10.857 ms | rel 1.15e-14 |  0.0005% (740) |
|            j1 |   Wide | uFP64_Exact_Native | 147849216 |    604x |  11.505 ms | 0.56% |  11.488 ms | 0.56% |  12.870G |    604x |  11.481 ms | rel 9.83e-13 | 0.0011% (1605) |
|            y0 |   Wide | uFP64_Exact_Native | 147849216 |    704x |  14.802 ms | 0.56% |  14.785 ms | 0.56% |  10.000G |    704x |  14.781 ms | rel 2.01e-13 | 0.0022% (3269) |
|            y1 |   Wide | uFP64_Exact_Native | 147849216 |    588x |  12.540 ms | 0.39% |  12.523 ms | 0.39% |  11.806G |    588x |  12.521 ms | rel 1.41e-14 |  0.0006% (838) |
|            jn |   Wide | uFP64_Exact_Native | 147849216 |    210x |  71.647 ms | 0.08% |  71.629 ms | 0.08% |   2.064G |    210x |  71.613 ms | rel 4.62e-13 |  0.0006% (882) |
|            yn |   Wide | uFP64_Exact_Native | 147849216 |    380x |  39.411 ms | 0.11% |  39.394 ms | 0.11% |   3.753G |    380x |  39.368 ms | rel 6.55e-16 |  0.0003% (405) |
