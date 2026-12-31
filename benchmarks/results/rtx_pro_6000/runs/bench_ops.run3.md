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
Run:  [1/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.408556ms GPU, 2.423158ms CPU, 1.48s total GPU, 1.54s total wall, 614x 
Pass: Batch: 2.407199ms GPU, 1.48s total GPU, 1.48s total wall, 614x
Run:  [2/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.490155ms GPU, 0.504820ms CPU, 0.15s total GPU, 0.18s total wall, 302x 
Pass: Batch: 0.484191ms GPU, 0.52s total GPU, 0.52s total wall, 1066x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.005568ms GPU, 1.020781ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.001685ms GPU, 0.52s total GPU, 0.52s total wall, 520x
Run:  [4/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.256358ms GPU, 1.271018ms CPU, 0.42s total GPU, 0.45s total wall, 332x 
Pass: Batch: 1.254383ms GPU, 0.52s total GPU, 0.52s total wall, 418x
Run:  [5/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.047104ms GPU, 0.061925ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.044381ms GPU, 1.45s total GPU, 1.45s total wall, 32631x
Run:  [6/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.947950ms GPU, 0.962570ms CPU, 0.38s total GPU, 0.43s total wall, 406x 
Pass: Batch: 0.943850ms GPU, 0.52s total GPU, 0.52s total wall, 552x
Run:  [7/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.268724ms GPU, 0.283217ms CPU, 0.10s total GPU, 0.14s total wall, 364x 
Pass: Batch: 0.265653ms GPU, 0.51s total GPU, 0.51s total wall, 1914x
Run:  [8/247] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.557740ms GPU, 1.572399ms CPU, 0.47s total GPU, 0.50s total wall, 302x 
Pass: Batch: 1.555055ms GPU, 0.52s total GPU, 0.52s total wall, 337x
Run:  [9/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.041249ms GPU, 1.055889ms CPU, 0.35s total GPU, 0.38s total wall, 332x 
Pass: Batch: 1.041751ms GPU, 0.53s total GPU, 0.53s total wall, 504x
Run:  [10/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.469545ms GPU, 0.484058ms CPU, 0.17s total GPU, 0.21s total wall, 362x 
Pass: Batch: 0.467118ms GPU, 0.52s total GPU, 0.52s total wall, 1114x
Run:  [11/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.528850ms GPU, 0.543340ms CPU, 0.20s total GPU, 0.24s total wall, 386x 
Pass: Batch: 0.525574ms GPU, 0.52s total GPU, 0.52s total wall, 989x
Run:  [12/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.413271ms GPU, 0.427830ms CPU, 0.15s total GPU, 0.19s total wall, 370x 
Pass: Batch: 0.408111ms GPU, 0.51s total GPU, 0.51s total wall, 1258x
Run:  [13/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.438115ms GPU, 1.452556ms CPU, 0.45s total GPU, 0.48s total wall, 312x 
Pass: Batch: 1.435115ms GPU, 0.52s total GPU, 0.52s total wall, 365x
Run:  [14/247] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.946260ms GPU, 0.960693ms CPU, 0.29s total GPU, 0.32s total wall, 306x 
Pass: Batch: 0.943211ms GPU, 0.52s total GPU, 0.52s total wall, 553x
Run:  [15/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.142789ms GPU, 2.157383ms CPU, 1.02s total GPU, 1.07s total wall, 478x 
Pass: Batch: 2.138789ms GPU, 1.02s total GPU, 1.02s total wall, 478x
Run:  [16/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.536893ms GPU, 2.551377ms CPU, 0.94s total GPU, 0.98s total wall, 370x 
Pass: Batch: 2.534691ms GPU, 0.94s total GPU, 0.94s total wall, 370x
Run:  [17/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.430080ms GPU, 0.444968ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.425554ms GPU, 0.52s total GPU, 0.52s total wall, 1219x
Run:  [18/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.579022ms GPU, 0.593501ms CPU, 0.23s total GPU, 0.27s total wall, 392x 
Pass: Batch: 0.573941ms GPU, 0.52s total GPU, 0.52s total wall, 899x
Run:  [19/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.858265ms GPU, 0.872735ms CPU, 0.30s total GPU, 0.33s total wall, 344x 
Pass: Batch: 0.853949ms GPU, 0.52s total GPU, 0.52s total wall, 610x
Run:  [20/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 2.133706ms GPU, 2.148240ms CPU, 0.98s total GPU, 1.02s total wall, 458x 
Pass: Batch: 2.130597ms GPU, 0.98s total GPU, 0.98s total wall, 458x
Run:  [21/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.552384ms GPU, 1.567351ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.555265ms GPU, 0.53s total GPU, 0.53s total wall, 338x
Run:  [22/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.306023ms GPU, 0.320558ms CPU, 0.10s total GPU, 0.13s total wall, 314x 
Pass: Batch: 0.299738ms GPU, 0.51s total GPU, 0.51s total wall, 1696x
Run:  [23/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.167264ms GPU, 1.181776ms CPU, 0.44s total GPU, 0.48s total wall, 378x 
Pass: Batch: 1.169310ms GPU, 0.53s total GPU, 0.53s total wall, 449x
Run:  [24/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.198894ms GPU, 0.213435ms CPU, 0.03s total GPU, 0.04s total wall, 146x 
Pass: Batch: 0.195653ms GPU, 0.51s total GPU, 0.51s total wall, 2599x
Run:  [25/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.356352ms GPU, 0.371316ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.352246ms GPU, 0.52s total GPU, 0.52s total wall, 1471x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.399982ms GPU, 0.414436ms CPU, 0.18s total GPU, 0.23s total wall, 452x 
Pass: Batch: 0.397427ms GPU, 0.52s total GPU, 0.52s total wall, 1305x
Run:  [27/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.066432ms GPU, 2.081364ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 2.063562ms GPU, 0.52s total GPU, 0.52s total wall, 254x
Run:  [28/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.987440ms GPU, 1.002013ms CPU, 0.22s total GPU, 0.24s total wall, 220x 
Pass: Batch: 0.984168ms GPU, 0.52s total GPU, 0.52s total wall, 531x
Run:  [29/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.278306ms GPU, 2.292807ms CPU, 0.90s total GPU, 0.94s total wall, 396x 
Pass: Batch: 2.276595ms GPU, 0.90s total GPU, 0.90s total wall, 396x
Run:  [30/247] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 0.854016ms GPU, 0.869246ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.850874ms GPU, 0.52s total GPU, 0.52s total wall, 613x
Run:  [31/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.180825ms GPU, 0.195299ms CPU, 0.05s total GPU, 0.09s total wall, 302x 
Pass: Batch: 0.177397ms GPU, 0.51s total GPU, 0.51s total wall, 2883x
Run:  [32/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.403670ms GPU, 0.418100ms CPU, 0.02s total GPU, 0.02s total wall, 48x 
Pass: Batch: 0.400549ms GPU, 0.52s total GPU, 0.52s total wall, 1293x
Run:  [33/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.440320ms GPU, 0.454972ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.437186ms GPU, 0.52s total GPU, 0.52s total wall, 1190x
Run:  [34/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.866304ms GPU, 0.881346ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.863276ms GPU, 0.52s total GPU, 0.52s total wall, 606x
Run:  [35/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.516817ms GPU, 0.531348ms CPU, 0.18s total GPU, 0.21s total wall, 342x 
Pass: Batch: 0.513805ms GPU, 0.52s total GPU, 0.52s total wall, 1013x
Run:  [36/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.360162ms GPU, 0.374674ms CPU, 0.16s total GPU, 0.20s total wall, 440x 
Pass: Batch: 0.357003ms GPU, 0.51s total GPU, 0.51s total wall, 1437x
Run:  [37/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.794735ms GPU, 0.809215ms CPU, 0.30s total GPU, 0.34s total wall, 378x 
Pass: Batch: 0.790962ms GPU, 0.52s total GPU, 0.52s total wall, 659x
Run:  [38/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.321993ms GPU, 0.336412ms CPU, 0.11s total GPU, 0.15s total wall, 352x 
Pass: Batch: 0.317463ms GPU, 0.51s total GPU, 0.51s total wall, 1619x
Run:  [39/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.236219ms GPU, 0.250602ms CPU, 0.08s total GPU, 0.11s total wall, 330x 
Pass: Batch: 0.231731ms GPU, 0.51s total GPU, 0.51s total wall, 2200x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.494618ms GPU, 3.509192ms CPU, 1.10s total GPU, 1.14s total wall, 316x 
Pass: Batch: 3.491574ms GPU, 1.10s total GPU, 1.10s total wall, 316x
Run:  [41/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.335589ms GPU, 1.349985ms CPU, 0.39s total GPU, 0.42s total wall, 294x 
Pass: Batch: 1.332749ms GPU, 0.52s total GPU, 0.52s total wall, 392x
Run:  [42/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.555008ms GPU, 0.569961ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.550887ms GPU, 0.52s total GPU, 0.52s total wall, 946x
Run:  [43/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.473088ms GPU, 0.488079ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.471203ms GPU, 0.52s total GPU, 0.52s total wall, 1108x
Run:  [44/247] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.355202ms GPU, 1.369643ms CPU, 0.79s total GPU, 0.86s total wall, 586x 
Pass: Batch: 1.351346ms GPU, 0.79s total GPU, 0.79s total wall, 586x
Run:  [45/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.276479ms GPU, 0.291162ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.273635ms GPU, 0.52s total GPU, 0.52s total wall, 1893x
Run:  [46/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.087853ms GPU, 0.102360ms CPU, 0.03s total GPU, 0.06s total wall, 330x 
Pass: Batch: 0.084438ms GPU, 1.50s total GPU, 1.50s total wall, 17748x
Run:  [47/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.679348ms GPU, 1.693831ms CPU, 0.62s total GPU, 0.66s total wall, 372x 
Pass: Batch: 1.673681ms GPU, 0.62s total GPU, 0.62s total wall, 372x
Run:  [48/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.495966ms GPU, 3.510557ms CPU, 1.18s total GPU, 1.22s total wall, 338x 
Pass: Batch: 3.492604ms GPU, 1.18s total GPU, 1.18s total wall, 338x
Run:  [49/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.968226ms GPU, 3.982743ms CPU, 1.36s total GPU, 1.39s total wall, 342x 
Pass: Batch: 3.967027ms GPU, 1.36s total GPU, 1.36s total wall, 342x
Run:  [50/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.406435ms GPU, 0.420918ms CPU, 0.13s total GPU, 0.16s total wall, 314x 
Pass: Batch: 0.404156ms GPU, 0.52s total GPU, 0.52s total wall, 1285x
Run:  [51/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.455717ms GPU, 1.470133ms CPU, 0.45s total GPU, 0.49s total wall, 312x 
Pass: Batch: 1.451464ms GPU, 0.52s total GPU, 0.52s total wall, 359x
Run:  [52/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.931525ms GPU, 0.946043ms CPU, 0.29s total GPU, 0.32s total wall, 312x 
Pass: Batch: 0.927069ms GPU, 0.52s total GPU, 0.52s total wall, 561x
Run:  [53/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.792807ms GPU, 0.807253ms CPU, 0.22s total GPU, 0.25s total wall, 280x 
Pass: Batch: 0.787958ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [54/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.556609ms GPU, 1.571192ms CPU, 0.67s total GPU, 0.71s total wall, 430x 
Pass: Batch: 1.555735ms GPU, 0.67s total GPU, 0.67s total wall, 430x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.607401ms GPU, 2.621913ms CPU, 0.78s total GPU, 0.81s total wall, 300x 
Pass: Batch: 2.604155ms GPU, 0.78s total GPU, 0.78s total wall, 300x
Run:  [56/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.167936ms GPU, 0.182732ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.165641ms GPU, 0.51s total GPU, 0.51s total wall, 3098x
Run:  [57/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.167935ms GPU, 0.182423ms CPU, 0.11s total GPU, 0.18s total wall, 672x 
Pass: Batch: 0.165595ms GPU, 0.51s total GPU, 0.51s total wall, 3077x
Run:  [58/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.622854ms GPU, 4.637422ms CPU, 1.50s total GPU, 1.53s total wall, 324x 
Pass: Batch: 4.619394ms GPU, 1.50s total GPU, 1.50s total wall, 324x
Run:  [59/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.379001ms GPU, 0.393533ms CPU, 0.12s total GPU, 0.16s total wall, 326x 
Pass: Batch: 0.376396ms GPU, 0.52s total GPU, 0.52s total wall, 1375x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.221466ms GPU, 1.235963ms CPU, 0.48s total GPU, 0.52s total wall, 392x 
Pass: Batch: 1.219567ms GPU, 0.52s total GPU, 0.52s total wall, 429x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.876558ms GPU, 0.891179ms CPU, 0.12s total GPU, 0.14s total wall, 140x 
Pass: Batch: 0.873658ms GPU, 0.52s total GPU, 0.52s total wall, 599x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.415744ms GPU, 0.430472ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.411170ms GPU, 0.52s total GPU, 0.52s total wall, 1255x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.305152ms GPU, 0.320278ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.301322ms GPU, 0.52s total GPU, 0.52s total wall, 1714x
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.286030ms GPU, 0.300480ms CPU, 0.10s total GPU, 0.13s total wall, 346x 
Pass: Batch: 0.282300ms GPU, 0.51s total GPU, 0.51s total wall, 1824x
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.105096ms GPU, 0.119496ms CPU, 0.04s total GPU, 0.08s total wall, 394x 
Pass: Batch: 0.100050ms GPU, 1.45s total GPU, 1.45s total wall, 14457x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.229469ms GPU, 0.243973ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.225328ms GPU, 0.51s total GPU, 0.51s total wall, 2262x
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.221488ms GPU, 0.235855ms CPU, 0.07s total GPU, 0.10s total wall, 300x 
Pass: Batch: 0.218259ms GPU, 0.51s total GPU, 0.51s total wall, 2346x
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.297789ms GPU, 1.312259ms CPU, 0.39s total GPU, 0.43s total wall, 304x 
Pass: Batch: 1.295061ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.163502ms GPU, 1.177981ms CPU, 0.50s total GPU, 0.54s total wall, 428x 
Pass: Batch: 1.160918ms GPU, 0.52s total GPU, 0.52s total wall, 450x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.416887ms GPU, 2.431439ms CPU, 0.78s total GPU, 0.81s total wall, 322x 
Pass: Batch: 2.414697ms GPU, 0.78s total GPU, 0.78s total wall, 322x
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.301493ms GPU, 0.315975ms CPU, 0.09s total GPU, 0.12s total wall, 300x 
Pass: Batch: 0.297625ms GPU, 0.51s total GPU, 0.51s total wall, 1726x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.106496ms GPU, 0.121519ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.100562ms GPU, 1.45s total GPU, 1.45s total wall, 14409x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000760ms GPU, 0.013843ms CPU, 0.00s total GPU, 0.05s total wall, 464x 
Pass: Batch: 0.000023ms GPU, 1.48s total GPU, 1.48s total wall, 63860072x
Skip: N/A
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.611530ms GPU, 1.626004ms CPU, 0.52s total GPU, 0.55s total wall, 320x 
Pass: Batch: 1.610139ms GPU, 0.52s total GPU, 0.52s total wall, 326x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.217181ms GPU, 0.231649ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.212032ms GPU, 0.50s total GPU, 0.50s total wall, 2381x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.155163ms GPU, 1.169643ms CPU, 0.21s total GPU, 0.23s total wall, 180x 
Pass: Batch: 1.151702ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.068200ms GPU, 1.082676ms CPU, 0.32s total GPU, 0.35s total wall, 300x 
Pass: Batch: 1.065354ms GPU, 0.52s total GPU, 0.52s total wall, 491x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.077308ms GPU, 2.091909ms CPU, 0.64s total GPU, 0.68s total wall, 310x 
Pass: Batch: 2.074773ms GPU, 0.64s total GPU, 0.64s total wall, 310x
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.905913ms GPU, 2.920385ms CPU, 1.24s total GPU, 1.28s total wall, 426x 
Pass: Batch: 2.904622ms GPU, 1.24s total GPU, 1.24s total wall, 426x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.917972ms GPU, 2.932430ms CPU, 1.01s total GPU, 1.05s total wall, 346x 
Pass: Batch: 2.915367ms GPU, 1.01s total GPU, 1.01s total wall, 346x
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.882479ms GPU, 1.896955ms CPU, 0.68s total GPU, 0.72s total wall, 360x 
Pass: Batch: 1.880286ms GPU, 0.68s total GPU, 0.68s total wall, 360x
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.549927ms GPU, 0.564401ms CPU, 0.19s total GPU, 0.23s total wall, 352x 
Pass: Batch: 0.546115ms GPU, 0.52s total GPU, 0.52s total wall, 952x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.405902ms GPU, 0.422004ms CPU, 0.14s total GPU, 0.17s total wall, 342x 
Pass: Batch: 0.402423ms GPU, 0.52s total GPU, 0.52s total wall, 1289x
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.300052ms GPU, 0.314447ms CPU, 0.12s total GPU, 0.16s total wall, 408x 
Pass: Batch: 0.296855ms GPU, 0.51s total GPU, 0.51s total wall, 1730x
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.547439ms GPU, 0.561970ms CPU, 0.24s total GPU, 0.29s total wall, 438x 
Pass: Batch: 0.543302ms GPU, 0.52s total GPU, 0.52s total wall, 956x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.406078ms GPU, 0.420552ms CPU, 0.12s total GPU, 0.15s total wall, 302x 
Pass: Batch: 0.402442ms GPU, 0.52s total GPU, 0.52s total wall, 1287x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.300007ms GPU, 0.314420ms CPU, 0.14s total GPU, 0.19s total wall, 460x 
Pass: Batch: 0.296847ms GPU, 0.52s total GPU, 0.52s total wall, 1737x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.662534ms GPU, 5.676956ms CPU, 1.79s total GPU, 1.82s total wall, 316x 
Pass: Batch: 5.661728ms GPU, 1.79s total GPU, 1.79s total wall, 316x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.055417ms GPU, 6.069963ms CPU, 1.99s total GPU, 2.02s total wall, 328x 
Pass: Batch: 6.053104ms GPU, 1.99s total GPU, 1.99s total wall, 328x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.055736ms GPU, 6.071672ms CPU, 2.52s total GPU, 2.56s total wall, 416x 
Pass: Batch: 6.052406ms GPU, 2.52s total GPU, 2.52s total wall, 416x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.927381ms GPU, 9.943320ms CPU, 3.24s total GPU, 3.27s total wall, 326x 
Pass: Batch: 9.925556ms GPU, 3.24s total GPU, 3.24s total wall, 326x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.090863ms GPU, 3.106868ms CPU, 1.27s total GPU, 1.32s total wall, 412x 
Pass: Batch: 3.088044ms GPU, 1.27s total GPU, 1.27s total wall, 412x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.284450ms GPU, 3.300432ms CPU, 1.31s total GPU, 1.36s total wall, 400x 
Pass: Batch: 3.281603ms GPU, 1.31s total GPU, 1.31s total wall, 400x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.816035ms GPU, 3.832137ms CPU, 1.31s total GPU, 1.34s total wall, 342x 
Pass: Batch: 3.813406ms GPU, 1.30s total GPU, 1.30s total wall, 342x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.761996ms GPU, 3.777830ms CPU, 1.83s total GPU, 1.88s total wall, 486x 
Pass: Batch: 3.758883ms GPU, 1.83s total GPU, 1.83s total wall, 486x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.761891ms GPU, 3.777863ms CPU, 1.25s total GPU, 1.28s total wall, 332x 
Pass: Batch: 3.759015ms GPU, 1.25s total GPU, 1.25s total wall, 332x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.172823ms GPU, 5.188799ms CPU, 1.70s total GPU, 1.73s total wall, 328x 
Pass: Batch: 5.169552ms GPU, 1.70s total GPU, 1.70s total wall, 328x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.808800ms GPU, 4.824780ms CPU, 1.48s total GPU, 1.51s total wall, 308x 
Pass: Batch: 4.806467ms GPU, 1.48s total GPU, 1.48s total wall, 308x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.996758ms GPU, 7.012973ms CPU, 2.67s total GPU, 2.71s total wall, 382x 
Pass: Batch: 6.994218ms GPU, 2.67s total GPU, 2.67s total wall, 382x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.071302ms GPU, 16.087468ms CPU, 7.71s total GPU, 7.77s total wall, 480x 
Pass: Batch: 16.068887ms GPU, 7.71s total GPU, 7.71s total wall, 480x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.585556ms GPU, 2.601516ms CPU, 0.92s total GPU, 0.96s total wall, 356x 
Pass: Batch: 2.582614ms GPU, 0.92s total GPU, 0.92s total wall, 356x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.858042ms GPU, 2.874010ms CPU, 1.10s total GPU, 1.14s total wall, 384x 
Pass: Batch: 2.855400ms GPU, 1.10s total GPU, 1.10s total wall, 384x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.910027ms GPU, 1.925972ms CPU, 0.58s total GPU, 0.61s total wall, 302x 
Pass: Batch: 1.907220ms GPU, 0.58s total GPU, 0.58s total wall, 302x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.000558ms GPU, 4.016506ms CPU, 1.54s total GPU, 1.58s total wall, 384x 
Pass: Batch: 3.997867ms GPU, 1.54s total GPU, 1.54s total wall, 384x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.204913ms GPU, 7.220893ms CPU, 2.31s total GPU, 2.34s total wall, 320x 
Pass: Batch: 7.202490ms GPU, 2.30s total GPU, 2.30s total wall, 320x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.900070ms GPU, 11.916031ms CPU, 5.78s total GPU, 5.83s total wall, 486x 
Pass: Batch: 11.897567ms GPU, 5.78s total GPU, 5.78s total wall, 486x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 5.880633ms GPU, 5.896529ms CPU, 1.83s total GPU, 1.86s total wall, 312x 
Pass: Batch: 5.878314ms GPU, 1.83s total GPU, 1.83s total wall, 312x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.263845ms GPU, 6.279872ms CPU, 2.13s total GPU, 2.16s total wall, 340x 
Pass: Batch: 6.260926ms GPU, 2.13s total GPU, 2.13s total wall, 340x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.263644ms GPU, 6.279610ms CPU, 1.93s total GPU, 1.96s total wall, 308x 
Pass: Batch: 6.260390ms GPU, 1.93s total GPU, 1.93s total wall, 308x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 10.160617ms GPU, 10.176617ms CPU, 3.86s total GPU, 3.90s total wall, 380x 
Pass: Batch: 10.157191ms GPU, 3.86s total GPU, 3.86s total wall, 380x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 3.293167ms GPU, 3.309066ms CPU, 1.30s total GPU, 1.33s total wall, 394x 
Pass: Batch: 3.290122ms GPU, 1.30s total GPU, 1.30s total wall, 394x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.486581ms GPU, 3.502536ms CPU, 1.83s total GPU, 1.88s total wall, 526x 
Pass: Batch: 3.484211ms GPU, 1.83s total GPU, 1.83s total wall, 526x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 4.411162ms GPU, 4.427021ms CPU, 1.91s total GPU, 1.95s total wall, 432x 
Pass: Batch: 4.408292ms GPU, 1.90s total GPU, 1.90s total wall, 432x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 4.008425ms GPU, 4.024438ms CPU, 1.32s total GPU, 1.35s total wall, 330x 
Pass: Batch: 4.006009ms GPU, 1.32s total GPU, 1.32s total wall, 330x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 4.007217ms GPU, 4.023172ms CPU, 1.26s total GPU, 1.29s total wall, 314x 
Pass: Batch: 4.004802ms GPU, 1.26s total GPU, 1.26s total wall, 314x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 6.728062ms GPU, 6.744181ms CPU, 2.31s total GPU, 2.35s total wall, 344x 
Pass: Batch: 6.725575ms GPU, 2.31s total GPU, 2.31s total wall, 344x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.732834ms GPU, 5.748847ms CPU, 2.16s total GPU, 2.19s total wall, 376x 
Pass: Batch: 5.730247ms GPU, 2.15s total GPU, 2.15s total wall, 376x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 7.209744ms GPU, 7.225736ms CPU, 2.86s total GPU, 2.89s total wall, 396x 
Pass: Batch: 7.207411ms GPU, 2.85s total GPU, 2.85s total wall, 396x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 16.279439ms GPU, 16.295544ms CPU, 5.89s total GPU, 5.93s total wall, 362x 
Pass: Batch: 16.274826ms GPU, 5.89s total GPU, 5.89s total wall, 362x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.796497ms GPU, 2.812580ms CPU, 0.92s total GPU, 0.95s total wall, 330x 
Pass: Batch: 2.794099ms GPU, 0.92s total GPU, 0.92s total wall, 330x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 3.064062ms GPU, 3.079972ms CPU, 1.02s total GPU, 1.05s total wall, 332x 
Pass: Batch: 3.061066ms GPU, 1.02s total GPU, 1.02s total wall, 332x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.724130ms GPU, 7.740267ms CPU, 2.80s total GPU, 2.83s total wall, 362x 
Pass: Batch: 7.722448ms GPU, 2.80s total GPU, 2.80s total wall, 362x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 4.206417ms GPU, 4.222351ms CPU, 1.93s total GPU, 1.97s total wall, 458x 
Pass: Batch: 4.203600ms GPU, 1.93s total GPU, 1.93s total wall, 458x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 7.425607ms GPU, 7.441540ms CPU, 2.78s total GPU, 2.81s total wall, 374x 
Pass: Batch: 7.422702ms GPU, 2.78s total GPU, 2.78s total wall, 374x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 12.107909ms GPU, 12.123962ms CPU, 4.79s total GPU, 4.83s total wall, 396x 
Pass: Batch: 12.105847ms GPU, 4.79s total GPU, 4.79s total wall, 396x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.064618ms GPU, 4.080827ms CPU, 1.63s total GPU, 1.69s total wall, 402x 
Pass: Batch: 4.060369ms GPU, 1.63s total GPU, 1.63s total wall, 402x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.157805ms GPU, 4.174058ms CPU, 1.33s total GPU, 1.37s total wall, 320x 
Pass: Batch: 4.153014ms GPU, 1.33s total GPU, 1.33s total wall, 320x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.409991ms GPU, 4.426188ms CPU, 1.74s total GPU, 1.79s total wall, 394x 
Pass: Batch: 4.404762ms GPU, 1.74s total GPU, 1.74s total wall, 394x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.832980ms GPU, 6.849316ms CPU, 2.75s total GPU, 2.80s total wall, 402x 
Pass: Batch: 6.822731ms GPU, 2.74s total GPU, 2.74s total wall, 402x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.933830ms GPU, 1.950033ms CPU, 0.62s total GPU, 0.66s total wall, 320x 
Pass: Batch: 1.930528ms GPU, 0.62s total GPU, 0.62s total wall, 320x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.093709ms GPU, 2.109941ms CPU, 0.73s total GPU, 0.78s total wall, 350x 
Pass: Batch: 2.090633ms GPU, 0.73s total GPU, 0.73s total wall, 350x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.970274ms GPU, 3.986563ms CPU, 1.76s total GPU, 1.82s total wall, 444x 
Pass: Batch: 3.965341ms GPU, 1.76s total GPU, 1.76s total wall, 444x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.163003ms GPU, 5.179293ms CPU, 2.48s total GPU, 2.54s total wall, 480x 
Pass: Batch: 5.154404ms GPU, 2.47s total GPU, 2.47s total wall, 480x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.718486ms GPU, 4.734865ms CPU, 2.10s total GPU, 2.16s total wall, 444x 
Pass: Batch: 4.710209ms GPU, 2.09s total GPU, 2.09s total wall, 444x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.349992ms GPU, 11.366298ms CPU, 4.95s total GPU, 5.00s total wall, 436x 
Pass: Batch: 11.341126ms GPU, 4.94s total GPU, 4.94s total wall, 436x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 8.126530ms GPU, 8.142850ms CPU, 3.62s total GPU, 3.68s total wall, 446x 
Pass: Batch: 8.120644ms GPU, 3.62s total GPU, 3.62s total wall, 446x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 9.778953ms GPU, 9.795162ms CPU, 6.51s total GPU, 6.59s total wall, 666x 
Pass: Batch: 9.774100ms GPU, 6.51s total GPU, 6.51s total wall, 666x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.943111ms GPU, 11.959492ms CPU, 5.90s total GPU, 5.96s total wall, 494x 
Pass: Batch: 11.936302ms GPU, 5.90s total GPU, 5.90s total wall, 494x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.074797ms GPU, 3.091014ms CPU, 1.10s total GPU, 1.15s total wall, 358x 
Pass: Batch: 3.070916ms GPU, 1.10s total GPU, 1.10s total wall, 358x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.564834ms GPU, 3.581011ms CPU, 1.68s total GPU, 1.74s total wall, 472x 
Pass: Batch: 3.562956ms GPU, 1.68s total GPU, 1.68s total wall, 472x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 12.202620ms GPU, 12.218919ms CPU, 5.32s total GPU, 5.37s total wall, 436x 
Pass: Batch: 12.191673ms GPU, 5.32s total GPU, 5.32s total wall, 436x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.046736ms GPU, 5.062988ms CPU, 1.86s total GPU, 1.90s total wall, 368x 
Pass: Batch: 5.043456ms GPU, 1.86s total GPU, 1.86s total wall, 368x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.301345ms GPU, 7.317706ms CPU, 4.21s total GPU, 4.28s total wall, 576x 
Pass: Batch: 7.296510ms GPU, 4.20s total GPU, 4.20s total wall, 576x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 11.881693ms GPU, 11.898024ms CPU, 5.44s total GPU, 5.50s total wall, 458x 
Pass: Batch: 11.871444ms GPU, 5.44s total GPU, 5.44s total wall, 458x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.033730ms GPU, 5.049955ms CPU, 2.02s total GPU, 2.08s total wall, 402x 
Pass: Batch: 5.027743ms GPU, 2.02s total GPU, 2.02s total wall, 402x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.271721ms GPU, 5.287932ms CPU, 2.03s total GPU, 2.09s total wall, 386x 
Pass: Batch: 5.264633ms GPU, 2.03s total GPU, 2.03s total wall, 386x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.558818ms GPU, 5.574964ms CPU, 2.15s total GPU, 2.20s total wall, 386x 
Pass: Batch: 5.552146ms GPU, 2.14s total GPU, 2.14s total wall, 386x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.977985ms GPU, 9.994211ms CPU, 4.27s total GPU, 4.32s total wall, 428x 
Pass: Batch: 9.968341ms GPU, 4.27s total GPU, 4.27s total wall, 428x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.005212ms GPU, 2.021352ms CPU, 0.75s total GPU, 0.80s total wall, 372x 
Pass: Batch: 2.000615ms GPU, 0.74s total GPU, 0.74s total wall, 372x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.170216ms GPU, 3.184687ms CPU, 1.03s total GPU, 1.08s total wall, 326x 
Pass: Batch: 3.164867ms GPU, 1.03s total GPU, 1.03s total wall, 326x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.606486ms GPU, 8.621156ms CPU, 3.05s total GPU, 3.09s total wall, 354x 
Pass: Batch: 8.594802ms GPU, 3.04s total GPU, 3.04s total wall, 354x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.314066ms GPU, 8.330427ms CPU, 4.12s total GPU, 4.19s total wall, 496x 
Pass: Batch: 8.308561ms GPU, 4.12s total GPU, 4.12s total wall, 496x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.233215ms GPU, 8.249530ms CPU, 4.53s total GPU, 4.60s total wall, 550x 
Pass: Batch: 8.224090ms GPU, 4.52s total GPU, 4.52s total wall, 550x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 16.362595ms GPU, 16.379017ms CPU, 10.50s total GPU, 10.59s total wall, 642x 
Pass: Batch: 16.353243ms GPU, 10.50s total GPU, 10.50s total wall, 642x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.523782ms GPU, 9.540104ms CPU, 5.22s total GPU, 5.29s total wall, 548x 
Pass: Batch: 9.519370ms GPU, 5.22s total GPU, 5.22s total wall, 548x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 17.731769ms GPU, 17.748142ms CPU, 7.94s total GPU, 8.00s total wall, 448x 
Pass: Batch: 17.721532ms GPU, 7.94s total GPU, 7.94s total wall, 448x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 13.963210ms GPU, 13.979512ms CPU, 6.42s total GPU, 6.48s total wall, 460x 
Pass: Batch: 13.947372ms GPU, 6.42s total GPU, 6.42s total wall, 460x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.168671ms GPU, 3.184909ms CPU, 1.27s total GPU, 1.32s total wall, 400x 
Pass: Batch: 3.165399ms GPU, 1.27s total GPU, 1.27s total wall, 400x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.527252ms GPU, 3.543479ms CPU, 1.35s total GPU, 1.41s total wall, 384x 
Pass: Batch: 3.524832ms GPU, 1.35s total GPU, 1.35s total wall, 384x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.552406ms GPU, 12.568783ms CPU, 5.27s total GPU, 5.32s total wall, 420x 
Pass: Batch: 12.539928ms GPU, 5.27s total GPU, 5.27s total wall, 420x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.081632ms GPU, 10.097970ms CPU, 3.25s total GPU, 3.29s total wall, 322x 
Pass: Batch: 10.074996ms GPU, 3.24s total GPU, 3.24s total wall, 322x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.757067ms GPU, 11.773404ms CPU, 4.44s total GPU, 4.49s total wall, 378x 
Pass: Batch: 11.746562ms GPU, 4.44s total GPU, 4.44s total wall, 378x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 44.220473ms GPU, 44.237317ms CPU, 14.99s total GPU, 15.03s total wall, 339x 
Pass: Batch: 44.190946ms GPU, 14.98s total GPU, 14.98s total wall, 339x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.385422ms GPU, 1.401504ms CPU, 0.42s total GPU, 0.45s total wall, 300x 
Pass: Batch: 1.378713ms GPU, 0.52s total GPU, 0.52s total wall, 378x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.364464ms GPU, 1.380425ms CPU, 0.50s total GPU, 0.54s total wall, 364x 
Pass: Batch: 1.359254ms GPU, 0.52s total GPU, 0.52s total wall, 383x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.409913ms GPU, 1.425896ms CPU, 0.51s total GPU, 0.55s total wall, 360x 
Pass: Batch: 1.405259ms GPU, 0.52s total GPU, 0.52s total wall, 371x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.446645ms GPU, 1.462675ms CPU, 0.46s total GPU, 0.49s total wall, 318x 
Pass: Batch: 1.442689ms GPU, 0.52s total GPU, 0.52s total wall, 362x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.384938ms GPU, 1.400906ms CPU, 0.15s total GPU, 0.16s total wall, 108x 
Pass: Batch: 1.381588ms GPU, 0.52s total GPU, 0.52s total wall, 377x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.388710ms GPU, 1.404632ms CPU, 0.12s total GPU, 0.13s total wall, 86x 
Pass: Batch: 1.385453ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.401449ms GPU, 1.417440ms CPU, 0.49s total GPU, 0.52s total wall, 348x 
Pass: Batch: 1.397077ms GPU, 0.52s total GPU, 0.52s total wall, 375x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.074601ms GPU, 1.090610ms CPU, 0.35s total GPU, 0.38s total wall, 326x 
Pass: Batch: 1.071375ms GPU, 0.52s total GPU, 0.52s total wall, 487x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.067820ms GPU, 1.083763ms CPU, 0.35s total GPU, 0.38s total wall, 324x 
Pass: Batch: 1.064248ms GPU, 0.52s total GPU, 0.52s total wall, 492x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.738923ms GPU, 1.755055ms CPU, 0.65s total GPU, 0.69s total wall, 376x 
Pass: Batch: 1.735302ms GPU, 0.65s total GPU, 0.65s total wall, 376x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.848394ms GPU, 2.864351ms CPU, 0.88s total GPU, 0.91s total wall, 308x 
Pass: Batch: 2.845008ms GPU, 0.88s total GPU, 0.88s total wall, 308x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.209742ms GPU, 2.225647ms CPU, 0.75s total GPU, 0.79s total wall, 340x 
Pass: Batch: 2.207271ms GPU, 0.75s total GPU, 0.75s total wall, 340x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.124418ms GPU, 4.140401ms CPU, 2.03s total GPU, 2.08s total wall, 492x 
Pass: Batch: 4.121623ms GPU, 2.03s total GPU, 2.03s total wall, 492x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.911596ms GPU, 0.927736ms CPU, 0.07s total GPU, 0.08s total wall, 78x 
Pass: Batch: 0.907636ms GPU, 0.52s total GPU, 0.52s total wall, 575x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.905136ms GPU, 0.921141ms CPU, 0.24s total GPU, 0.27s total wall, 266x 
Pass: Batch: 0.900823ms GPU, 0.52s total GPU, 0.52s total wall, 580x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.809048ms GPU, 0.824868ms CPU, 0.21s total GPU, 0.24s total wall, 262x 
Pass: Batch: 0.804934ms GPU, 0.52s total GPU, 0.52s total wall, 647x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.828175ms GPU, 0.844185ms CPU, 0.25s total GPU, 0.28s total wall, 300x 
Pass: Batch: 0.823579ms GPU, 0.52s total GPU, 0.52s total wall, 633x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.422864ms GPU, 1.438762ms CPU, 0.45s total GPU, 0.48s total wall, 314x 
Pass: Batch: 1.418413ms GPU, 0.52s total GPU, 0.52s total wall, 368x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.660355ms GPU, 1.674905ms CPU, 0.64s total GPU, 0.68s total wall, 384x 
Pass: Batch: 1.657027ms GPU, 0.64s total GPU, 0.64s total wall, 384x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.537974ms GPU, 1.552563ms CPU, 0.61s total GPU, 0.65s total wall, 396x 
Pass: Batch: 1.536551ms GPU, 0.61s total GPU, 0.61s total wall, 396x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.537573ms GPU, 1.552045ms CPU, 0.68s total GPU, 0.72s total wall, 442x 
Pass: Batch: 1.534554ms GPU, 0.68s total GPU, 0.68s total wall, 442x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.580342ms GPU, 1.594830ms CPU, 1.05s total GPU, 1.11s total wall, 662x 
Pass: Batch: 1.578646ms GPU, 1.05s total GPU, 1.05s total wall, 662x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.511388ms GPU, 2.525870ms CPU, 0.94s total GPU, 0.97s total wall, 374x 
Pass: Batch: 2.506716ms GPU, 0.94s total GPU, 0.94s total wall, 374x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.481407ms GPU, 1.495849ms CPU, 0.65s total GPU, 0.70s total wall, 442x 
Pass: Batch: 1.477801ms GPU, 0.65s total GPU, 0.65s total wall, 442x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.489242ms GPU, 1.503696ms CPU, 0.38s total GPU, 0.41s total wall, 258x 
Pass: Batch: 1.484254ms GPU, 0.52s total GPU, 0.52s total wall, 351x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.540787ms GPU, 2.555257ms CPU, 0.78s total GPU, 0.81s total wall, 306x 
Pass: Batch: 2.538191ms GPU, 0.78s total GPU, 0.78s total wall, 306x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.271476ms GPU, 3.286065ms CPU, 1.13s total GPU, 1.16s total wall, 346x 
Pass: Batch: 3.268028ms GPU, 1.13s total GPU, 1.13s total wall, 346x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.221637ms GPU, 3.236186ms CPU, 1.08s total GPU, 1.11s total wall, 336x 
Pass: Batch: 3.218374ms GPU, 1.08s total GPU, 1.08s total wall, 336x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.687029ms GPU, 3.701529ms CPU, 1.12s total GPU, 1.15s total wall, 304x 
Pass: Batch: 3.683527ms GPU, 1.12s total GPU, 1.12s total wall, 304x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.654785ms GPU, 2.669261ms CPU, 0.99s total GPU, 1.02s total wall, 372x 
Pass: Batch: 2.652573ms GPU, 0.99s total GPU, 0.99s total wall, 372x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.278692ms GPU, 3.293250ms CPU, 1.40s total GPU, 1.44s total wall, 428x 
Pass: Batch: 3.278877ms GPU, 1.40s total GPU, 1.40s total wall, 428x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.553427ms GPU, 4.568001ms CPU, 2.15s total GPU, 2.19s total wall, 472x 
Pass: Batch: 4.550780ms GPU, 2.15s total GPU, 2.15s total wall, 472x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.954601ms GPU, 0.969118ms CPU, 0.07s total GPU, 0.08s total wall, 78x 
Pass: Batch: 0.952196ms GPU, 0.52s total GPU, 0.52s total wall, 547x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.893231ms GPU, 0.907888ms CPU, 0.13s total GPU, 0.14s total wall, 144x 
Pass: Batch: 0.889702ms GPU, 0.52s total GPU, 0.52s total wall, 584x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.297468ms GPU, 2.311963ms CPU, 0.78s total GPU, 0.81s total wall, 340x 
Pass: Batch: 2.293953ms GPU, 0.78s total GPU, 0.78s total wall, 340x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.233963ms GPU, 2.248650ms CPU, 0.86s total GPU, 0.90s total wall, 386x 
Pass: Batch: 2.229805ms GPU, 0.86s total GPU, 0.86s total wall, 386x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.578608ms GPU, 1.593063ms CPU, 0.55s total GPU, 0.58s total wall, 346x 
Pass: Batch: 1.576111ms GPU, 0.55s total GPU, 0.55s total wall, 346x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 8.247114ms GPU, 8.261648ms CPU, 3.98s total GPU, 4.02s total wall, 482x 
Pass: Batch: 8.244953ms GPU, 3.97s total GPU, 3.97s total wall, 482x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.034650ms GPU, 4.049338ms CPU, 1.65s total GPU, 1.70s total wall, 408x 
Pass: Batch: 4.029907ms GPU, 1.64s total GPU, 1.64s total wall, 408x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.116043ms GPU, 4.132121ms CPU, 1.66s total GPU, 1.72s total wall, 404x 
Pass: Batch: 4.110569ms GPU, 1.66s total GPU, 1.66s total wall, 404x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.405733ms GPU, 4.421849ms CPU, 1.52s total GPU, 1.57s total wall, 346x 
Pass: Batch: 4.400755ms GPU, 1.52s total GPU, 1.52s total wall, 346x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.859220ms GPU, 6.875435ms CPU, 3.20s total GPU, 3.25s total wall, 466x 
Pass: Batch: 6.850090ms GPU, 3.19s total GPU, 3.19s total wall, 466x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.930714ms GPU, 1.946934ms CPU, 0.75s total GPU, 0.80s total wall, 388x 
Pass: Batch: 1.926701ms GPU, 0.75s total GPU, 0.75s total wall, 388x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.081395ms GPU, 2.095993ms CPU, 0.65s total GPU, 0.70s total wall, 314x 
Pass: Batch: 2.078025ms GPU, 0.65s total GPU, 0.65s total wall, 314x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.942965ms GPU, 3.959226ms CPU, 1.94s total GPU, 2.00s total wall, 492x 
Pass: Batch: 3.938779ms GPU, 1.94s total GPU, 1.94s total wall, 492x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.148100ms GPU, 5.164380ms CPU, 2.67s total GPU, 2.74s total wall, 518x 
Pass: Batch: 5.139745ms GPU, 2.66s total GPU, 2.66s total wall, 518x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.700363ms GPU, 4.716704ms CPU, 2.20s total GPU, 2.26s total wall, 468x 
Pass: Batch: 4.689841ms GPU, 2.19s total GPU, 2.19s total wall, 468x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.160934ms GPU, 11.177139ms CPU, 5.45s total GPU, 5.51s total wall, 488x 
Pass: Batch: 11.154063ms GPU, 5.44s total GPU, 5.44s total wall, 488x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 8.078829ms GPU, 8.095118ms CPU, 3.91s total GPU, 3.97s total wall, 484x 
Pass: Batch: 8.074852ms GPU, 3.91s total GPU, 3.91s total wall, 484x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 9.777393ms GPU, 9.793664ms CPU, 6.34s total GPU, 6.41s total wall, 648x 
Pass: Batch: 9.771297ms GPU, 6.33s total GPU, 6.33s total wall, 648x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.982114ms GPU, 11.998251ms CPU, 5.03s total GPU, 5.08s total wall, 420x 
Pass: Batch: 11.972001ms GPU, 5.03s total GPU, 5.03s total wall, 420x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.085853ms GPU, 3.102039ms CPU, 1.18s total GPU, 1.23s total wall, 382x 
Pass: Batch: 3.082543ms GPU, 1.18s total GPU, 1.18s total wall, 382x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.563522ms GPU, 3.579792ms CPU, 1.45s total GPU, 1.50s total wall, 406x 
Pass: Batch: 3.561303ms GPU, 1.45s total GPU, 1.45s total wall, 406x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 12.234202ms GPU, 12.250588ms CPU, 4.92s total GPU, 4.97s total wall, 402x 
Pass: Batch: 12.230318ms GPU, 4.92s total GPU, 4.92s total wall, 402x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.046514ms GPU, 5.062832ms CPU, 2.26s total GPU, 2.32s total wall, 448x 
Pass: Batch: 5.043682ms GPU, 2.26s total GPU, 2.26s total wall, 448x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.337111ms GPU, 7.353359ms CPU, 3.29s total GPU, 3.34s total wall, 448x 
Pass: Batch: 7.332391ms GPU, 3.28s total GPU, 3.28s total wall, 448x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 11.904760ms GPU, 11.920934ms CPU, 6.10s total GPU, 6.16s total wall, 512x 
Pass: Batch: 11.897260ms GPU, 6.09s total GPU, 6.09s total wall, 512x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.020164ms GPU, 5.036143ms CPU, 2.10s total GPU, 2.15s total wall, 418x 
Pass: Batch: 5.015576ms GPU, 2.10s total GPU, 2.10s total wall, 418x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.257302ms GPU, 5.273511ms CPU, 2.00s total GPU, 2.05s total wall, 380x 
Pass: Batch: 5.250986ms GPU, 2.00s total GPU, 2.00s total wall, 380x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.550550ms GPU, 5.566684ms CPU, 2.49s total GPU, 2.55s total wall, 448x 
Pass: Batch: 5.544501ms GPU, 2.48s total GPU, 2.48s total wall, 448x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.030000ms GPU, 10.046194ms CPU, 5.06s total GPU, 5.12s total wall, 504x 
Pass: Batch: 10.020364ms GPU, 5.05s total GPU, 5.05s total wall, 504x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.003790ms GPU, 2.019962ms CPU, 0.79s total GPU, 0.84s total wall, 392x 
Pass: Batch: 1.999689ms GPU, 0.78s total GPU, 0.78s total wall, 392x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.153912ms GPU, 3.168524ms CPU, 1.15s total GPU, 1.20s total wall, 366x 
Pass: Batch: 3.148761ms GPU, 1.15s total GPU, 1.15s total wall, 366x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.590635ms GPU, 8.606871ms CPU, 3.85s total GPU, 3.91s total wall, 448x 
Pass: Batch: 8.577298ms GPU, 3.84s total GPU, 3.84s total wall, 448x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.224004ms GPU, 8.240128ms CPU, 4.16s total GPU, 4.23s total wall, 506x 
Pass: Batch: 8.211076ms GPU, 4.15s total GPU, 4.15s total wall, 506x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.144521ms GPU, 8.160674ms CPU, 4.94s total GPU, 5.02s total wall, 606x 
Pass: Batch: 8.137981ms GPU, 4.93s total GPU, 4.93s total wall, 606x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.372252ms GPU, 16.388492ms CPU, 10.25s total GPU, 10.33s total wall, 626x 
Pass: Batch: 16.361582ms GPU, 10.24s total GPU, 10.24s total wall, 626x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.517248ms GPU, 9.533512ms CPU, 5.33s total GPU, 5.40s total wall, 560x 
Pass: Batch: 9.514145ms GPU, 5.33s total GPU, 5.33s total wall, 560x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 17.699884ms GPU, 17.716413ms CPU, 8.53s total GPU, 8.60s total wall, 482x 
Pass: Batch: 17.693095ms GPU, 8.53s total GPU, 8.53s total wall, 482x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 14.026654ms GPU, 14.042930ms CPU, 6.54s total GPU, 6.59s total wall, 466x 
Pass: Batch: 14.013847ms GPU, 6.53s total GPU, 6.53s total wall, 466x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.155543ms GPU, 3.171834ms CPU, 1.04s total GPU, 1.08s total wall, 328x 
Pass: Batch: 3.152275ms GPU, 1.03s total GPU, 1.03s total wall, 328x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.525190ms GPU, 3.541438ms CPU, 1.69s total GPU, 1.75s total wall, 480x 
Pass: Batch: 3.522353ms GPU, 1.69s total GPU, 1.69s total wall, 480x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.542849ms GPU, 12.559232ms CPU, 6.17s total GPU, 6.23s total wall, 492x 
Pass: Batch: 12.528692ms GPU, 6.16s total GPU, 6.16s total wall, 492x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.080339ms GPU, 10.096853ms CPU, 3.95s total GPU, 4.00s total wall, 392x 
Pass: Batch: 10.073657ms GPU, 3.95s total GPU, 3.95s total wall, 392x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.771357ms GPU, 11.787705ms CPU, 5.49s total GPU, 5.54s total wall, 466x 
Pass: Batch: 11.758157ms GPU, 5.48s total GPU, 5.48s total wall, 466x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 44.616487ms GPU, 44.633326ms CPU, 14.99s total GPU, 15.03s total wall, 336x 
Pass: Batch: 44.612789ms GPU, 14.99s total GPU, 14.99s total wall, 336x
```

# Benchmark Results

## bench_add

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|             SoftFloat | 1182793728 |    614x |   2.423 ms | 0.13% |   2.409 ms | 0.13% | 491.080G |    614x |   2.407 ms |        0 ULP |
|  uFP64_Exact_DualPipe |  887095296 |    302x | 504.820 us | 0.25% | 490.155 us | 0.21% |   1.810T |   1066x | 484.191 us |       finite |
|  CCCL_fp64emu_unp_mid | 1182793728 |     10x |   1.021 ms | 0.10% |   1.006 ms | 0.00% |   1.176T |    520x |   1.002 ms | rel 4.54e-15 |
|      CCCL_fp64emu_mid | 1182793728 |    332x |   1.271 ms | 0.10% |   1.256 ms | 0.09% | 941.446G |    418x |   1.254 ms | rel 4.11e-15 |
|             BFP64_58b | 1182793728 |     10x |  61.925 us | 1.36% |  47.104 us | 0.00% |  25.110T |  32631x |  44.381 us |       finite |
|           uFP64_Exact | 1182793728 |    406x | 962.570 us | 0.13% | 947.950 us | 0.11% |   1.248T |    552x | 943.850 us |        0 ULP |
|      CCCL_fp32mp2_mid | 1182793728 |    364x | 283.217 us | 0.36% | 268.724 us | 0.31% |   4.402T |   1914x | 265.653 us | rel 8.22e-15 |
|           Native_FP64 | 1182793728 |    302x |   1.572 ms | 0.09% |   1.558 ms | 0.09% | 759.301G |    337x |   1.555 ms |        0 ULP |
|              TF72_72b | 1182793728 |    332x |   1.056 ms | 0.24% |   1.041 ms | 0.22% |   1.136T |    504x |   1.042 ms | rel 4.54e-15 |
|              DF64_48b | 1182793728 |    362x | 484.058 us | 0.35% | 469.545 us | 0.23% |   2.519T |   1114x | 467.118 us | rel 2.57e-14 |
|             uFP64_61b | 1182793728 |    386x | 543.340 us | 0.20% | 528.850 us | 0.17% |   2.237T |    989x | 525.574 us | rel 4.54e-15 |
|        uFP64_DualPipe | 1182793728 |    370x | 427.830 us | 0.30% | 413.271 us | 0.26% |   2.862T |   1258x | 408.111 us |       finite |
| CCCL_fp64emu_unp_high | 1182793728 |    312x |   1.453 ms | 0.08% |   1.438 ms | 0.07% | 822.461G |    365x |   1.435 ms | rel 4.54e-15 |
|    uFP64_Exact_Native | 1182793728 |    306x | 960.693 us | 0.07% | 946.260 us | 0.04% |   1.250T |    553x | 943.211 us |        0 ULP |
|     CCCL_fp64emu_high | 1182793728 |    478x |   2.157 ms | 0.06% |   2.143 ms | 0.06% | 551.988G |    478x |   2.139 ms |        0 ULP |
|          Mesa_float64 | 1182793728 |    370x |   2.551 ms | 0.25% |   2.537 ms | 0.25% | 466.237G |    370x |   2.535 ms |        0 ULP |

## bench_mul

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|  uFP64_Exact_DualPipe |  887095296 |     10x | 444.968 us | 0.29% | 430.080 us | 0.00% |   2.063T |   1219x | 425.554 us |       finite |
|         TF64_Anchored | 1182793728 |    392x | 593.501 us | 0.24% | 579.022 us | 0.23% |   2.043T |    899x | 573.941 us | rel 1.33e-15 |
|           uFP64_Exact | 1182793728 |    344x | 872.735 us | 0.11% | 858.265 us | 0.09% |   1.378T |    610x | 853.949 us |        0 ULP |
|             SoftFloat | 1182793728 |    458x |   2.148 ms | 0.05% |   2.134 ms | 0.04% | 554.338G |    458x |   2.131 ms |        0 ULP |
|           Native_FP64 | 1182793728 |     10x |   1.567 ms | 0.07% |   1.552 ms | 0.00% | 761.921G |    338x |   1.555 ms |        0 ULP |
|         TF64_DualPipe |  776208384 |    314x | 320.558 us | 0.42% | 306.023 us | 0.39% |   2.536T |   1696x | 299.738 us |       finite |
|              TF72_72b | 1182793728 |    378x |   1.182 ms | 0.14% |   1.167 ms | 0.14% |   1.013T |    449x |   1.169 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid | 1182793728 |    146x | 213.435 us | 0.43% | 198.894 us | 0.33% |   5.947T |   2599x | 195.653 us | rel 1.18e-13 |
|             BFP64_58b | 1182793728 |     10x | 371.316 us | 0.31% | 356.352 us | 0.00% |   3.319T |   1471x | 352.246 us |       finite |
|        uFP64_DualPipe | 1182793728 |    452x | 414.436 us | 0.28% | 399.982 us | 0.24% |   2.957T |   1305x | 397.427 us |       finite |
|     CCCL_fp64emu_high | 1182793728 |     10x |   2.081 ms | 0.04% |   2.066 ms | 0.00% | 572.385G |    254x |   2.064 ms |        0 ULP |
| CCCL_fp64emu_unp_high | 1182793728 |    220x |   1.002 ms | 0.12% | 987.440 us | 0.08% |   1.198T |    531x | 984.168 us | rel 1.33e-15 |
|          Mesa_float64 | 1182793728 |    396x |   2.293 ms | 0.16% |   2.278 ms | 0.16% | 519.155G |    396x |   2.277 ms |        0 ULP |
|    uFP64_Exact_Native | 1182793728 |     10x | 869.246 us | 0.12% | 854.016 us | 0.00% |   1.385T |    613x | 850.874 us |        0 ULP |
|              DF64_48b | 1182793728 |    302x | 195.299 us | 0.57% | 180.825 us | 0.52% |   6.541T |   2883x | 177.397 us | rel 1.16e-13 |
|             uFP64_61b | 1182793728 |     48x | 418.100 us | 0.22% | 403.670 us | 0.16% |   2.930T |   1293x | 400.549 us | rel 2.22e-15 |
|        BFP64_DualPipe | 1774190592 |     10x | 454.972 us | 0.25% | 440.320 us | 0.00% |   4.029T |   1190x | 437.186 us |       finite |
|      CCCL_fp64emu_mid | 1182793728 |     10x | 881.346 us | 0.12% | 866.304 us | 0.00% |   1.365T |    606x | 863.276 us | rel 3.09e-14 |
|  CCCL_fp64emu_unp_mid | 1182793728 |    342x | 531.348 us | 0.22% | 516.817 us | 0.20% |   2.289T |   1013x | 513.805 us | rel 1.78e-15 |

## bench_fma

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|          CCCL_fp32mp2_mid | 1182793728 |    440x | 374.674 us | 1.32% | 360.162 us | 1.36% |   3.284T |   1437x | 357.003 us | rel 6.01e-14 |
|            uFP64_DualPipe | 1478492160 |    378x | 809.215 us | 0.12% | 794.735 us | 0.06% |   1.860T |    659x | 790.962 us |       finite |
|          CCCL_fp32mp2_low | 1182793728 |    352x | 336.412 us | 0.30% | 321.993 us | 0.27% |   3.673T |   1619x | 317.463 us | rel 4.06e-13 |
|             DF64_Lazy_48b | 1182793728 |    330x | 250.602 us | 0.46% | 236.219 us | 0.41% |   5.007T |   2200x | 231.731 us | rel 1.15e-04 |
|  CCCL_fp64emu_unp_mid_fma | 1182793728 |    316x |   3.509 ms | 0.04% |   3.495 ms | 0.04% | 338.462G |    316x |   3.492 ms | rel 8.68e-16 |
|               uFP64_Exact | 1182793728 |    294x |   1.350 ms | 0.07% |   1.336 ms | 0.06% | 885.597G |    392x |   1.333 ms |        0 ULP |
|            BFP64_DualPipe | 2661285888 |     10x | 569.961 us | 0.15% | 555.008 us | 0.00% |   4.795T |    946x | 550.887 us |       finite |
|     TriPipe_TC_BFP_Native | 2956984320 |     10x | 488.079 us | 0.26% | 473.088 us | 0.00% |   6.250T |   1108x | 471.203 us |       finite |
|        uFP64_Exact_Native | 1182793728 |    586x |   1.370 ms | 0.13% |   1.355 ms | 0.12% | 872.780G |    586x |   1.351 ms |        0 ULP |
|        BFP64_SplitAcc_58b | 1182793728 |     22x | 291.162 us | 0.25% | 276.479 us | 0.00% |   4.278T |   1893x | 273.635 us |       finite |
|           Ozaki2_DualPipe | 2430271488 |    330x | 102.360 us | 0.81% |  87.853 us | 0.71% |  27.663T |  17748x |  84.438 us |       finite |
|          TF72_Kouya26_72b | 1182793728 |    372x |   1.694 ms | 0.11% |   1.679 ms | 0.10% | 704.317G |    372x |   1.674 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma | 1182793728 |    338x |   3.511 ms | 0.04% |   3.496 ms | 0.03% | 338.331G |    338x |   3.493 ms | rel 8.68e-16 |
|                 SoftFloat | 1182793728 |    342x |   3.983 ms | 0.09% |   3.968 ms | 0.09% | 298.066G |    342x |   3.967 ms |        0 ULP |
|          DF64_Kouya26_48b | 1182793728 |    314x | 420.918 us | 0.30% | 406.435 us | 0.27% |   2.910T |   1285x | 404.156 us | rel 6.59e-14 |
|  CCCL_fp64emu_unp_mid_mad | 1182793728 |    312x |   1.470 ms | 0.11% |   1.456 ms | 0.10% | 812.516G |    359x |   1.451 ms | rel 8.68e-16 |
|                 uFP64_61b | 1182793728 |    312x | 946.043 us | 0.17% | 931.525 us | 0.15% |   1.270T |    561x | 927.069 us | rel 1.08e-15 |
|      uFP64_Exact_DualPipe | 1182793728 |    280x | 807.253 us | 0.14% | 792.807 us | 0.12% |   1.492T |    661x | 787.958 us |       finite |
|               Native_FP64 | 1182793728 |    430x |   1.571 ms | 0.17% |   1.557 ms | 0.16% | 759.853G |    430x |   1.556 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad | 1182793728 |    300x |   2.622 ms | 0.08% |   2.607 ms | 0.07% | 453.629G |    300x |   2.604 ms | rel 6.51e-16 |
|             Ozaki2_CRT_S8 | 4731174912 |     10x | 182.732 us | 0.35% | 167.936 us | 0.00% |  28.172T |   3098x | 165.641 us |       finite |
|            TC_FP64_MMA_S8 | 1182793728 |    672x | 182.423 us | 0.37% | 167.935 us | 0.05% |   7.043T |   3077x | 165.595 us |       finite |
|     CCCL_fp64emu_high_fma | 1182793728 |    324x |   4.637 ms | 0.03% |   4.623 ms | 0.03% | 255.858G |    324x |   4.619 ms |        0 ULP |
|              DF64_Opt_48b | 1182793728 |    326x | 393.533 us | 0.94% | 379.001 us | 0.94% |   3.121T |   1375x | 376.396 us | rel 8.89e-14 |

## bench_div_sqrt

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |            SoftFloat | 295698432 |    392x |   1.236 ms | 0.17% |   1.221 ms | 0.17% | 242.085G |    429x |   1.220 ms |        0 ULP |
|  sqrt |            SoftFloat | 295698432 |    140x | 891.179 us | 0.17% | 876.558 us | 0.02% | 337.340G |    599x | 873.658 us |        0 ULP |
|   div |      uFP64_Cubic_60b | 295698432 |     10x | 430.472 us | 0.16% | 415.744 us | 0.00% | 711.251G |   1255x | 411.170 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 295698432 |     10x | 320.278 us | 0.27% | 305.152 us | 0.00% | 969.020G |   1714x | 301.322 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 295698432 |    346x | 300.480 us | 0.37% | 286.030 us | 0.34% |   1.034T |   1824x | 282.300 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 295698432 |    394x | 119.496 us | 0.98% | 105.096 us | 0.91% |   2.814T |  14457x | 100.050 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 295698432 |     22x | 243.973 us | 0.54% | 229.469 us | 0.19% |   1.289T |   2262x | 225.328 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 295698432 |    300x | 235.855 us | 0.40% | 221.488 us | 0.33% |   1.335T |   2346x | 218.259 us | rel 3.70e-15 |
|   div |    CCCL_fp64emu_high | 295698432 |    304x |   1.312 ms | 0.09% |   1.298 ms | 0.08% | 227.848G |    404x |   1.295 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 295698432 |    428x |   1.178 ms | 0.07% |   1.164 ms | 0.06% | 254.145G |    450x |   1.161 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 295698432 |    322x |   2.431 ms | 0.06% |   2.417 ms | 0.05% | 122.347G |    322x |   2.415 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe | 175570944 |    300x | 315.975 us | 0.32% | 301.493 us | 0.28% | 582.338G |   1726x | 297.625 us |       finite |
|   div |         DF64_Opt_48b | 295698432 |     10x | 121.519 us | 0.71% | 106.496 us | 0.00% |   2.777T |  14409x | 100.562 us | rel 1.19e-13 |
|  sqrt |         Mesa_float64 | 295698432 |    320x |   1.626 ms | 0.18% |   1.612 ms | 0.18% | 183.489G |    326x |   1.610 ms |        0 ULP |
|   div |       uFP64_DualPipe | 166330368 |     22x | 231.649 us | 0.50% | 217.181 us | 0.20% | 765.860G |   2381x | 212.032 us |       finite |
|   div | CCCL_fp64emu_unp_mid | 295698432 |    180x |   1.170 ms | 0.08% |   1.155 ms | 0.06% | 255.980G |    454x |   1.152 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 295698432 |    300x |   1.083 ms | 0.12% |   1.068 ms | 0.09% | 276.819G |    491x |   1.065 ms |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 295698432 |    310x |   2.092 ms | 0.06% |   2.077 ms | 0.05% | 142.347G |    310x |   2.075 ms | rel 1.76e-16 |
|   div |          Native_FP64 | 295698432 |    426x |   2.920 ms | 0.12% |   2.906 ms | 0.12% | 101.757G |    426x |   2.905 ms |        0 ULP |
|  sqrt |          Native_FP64 | 295698432 |    346x |   2.932 ms | 0.04% |   2.918 ms | 0.04% | 101.337G |    346x |   2.915 ms |        0 ULP |
| rsqrt |          Native_FP64 | 295698432 |    360x |   1.897 ms | 0.06% |   1.882 ms | 0.05% | 157.079G |    360x |   1.880 ms |        0 ULP |
|   div |          uFP64_Exact | 295698432 |    352x | 564.401 us | 0.32% | 549.927 us | 0.31% | 537.705G |    952x | 546.115 us |        0 ULP |
|  sqrt |          uFP64_Exact | 295698432 |    342x | 422.004 us | 7.50% | 405.902 us | 0.20% | 728.497G |   1289x | 402.423 us |        0 ULP |
| rsqrt |          uFP64_Exact | 295698432 |    408x | 314.447 us | 0.38% | 300.052 us | 0.34% | 985.491G |   1730x | 296.855 us |        0 ULP |
|   div |   uFP64_Exact_Native | 295698432 |    438x | 561.970 us | 0.23% | 547.439 us | 0.20% | 540.148G |    956x | 543.302 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 295698432 |    302x | 420.552 us | 0.28% | 406.078 us | 0.24% | 728.182G |   1287x | 402.442 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 295698432 |    460x | 314.420 us | 0.37% | 300.007 us | 0.35% | 985.637G |   1737x | 296.847 us |        0 ULP |

## bench_math

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Op   | Domain |       Method       |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |     SlowPath     |
|-------|--------|--------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|------------------|
|   log | Narrow |        Native_FP64 | 147849216 |    316x |   5.677 ms | 0.07% |   5.663 ms | 0.07% |  26.110G |    316x |   5.662 ms |        0 ULP |                - |
|  log2 | Narrow |        Native_FP64 | 147849216 |    328x |   6.070 ms | 0.03% |   6.055 ms | 0.02% |  24.416G |    328x |   6.053 ms |        0 ULP |                - |
| log10 | Narrow |        Native_FP64 | 147849216 |    416x |   6.072 ms | 0.03% |   6.056 ms | 0.02% |  24.415G |    416x |   6.052 ms |        0 ULP |                - |
| log1p | Narrow |        Native_FP64 | 147849216 |    326x |   9.943 ms | 0.02% |   9.927 ms | 0.01% |  14.893G |    326x |   9.926 ms |        0 ULP |                - |
|   exp | Narrow |        Native_FP64 | 147849216 |    412x |   3.107 ms | 0.04% |   3.091 ms | 0.03% |  47.834G |    412x |   3.088 ms |        0 ULP |                - |
|  exp2 | Narrow |        Native_FP64 | 147849216 |    400x |   3.300 ms | 0.04% |   3.284 ms | 0.02% |  45.015G |    400x |   3.282 ms |        0 ULP |                - |
| expm1 | Narrow |        Native_FP64 | 147849216 |    342x |   3.832 ms | 0.04% |   3.816 ms | 0.03% |  38.744G |    342x |   3.813 ms |        0 ULP |                - |
|   sin | Narrow |        Native_FP64 | 147849216 |    486x |   3.778 ms | 0.05% |   3.762 ms | 0.04% |  39.301G |    486x |   3.759 ms |        0 ULP |                - |
|   cos | Narrow |        Native_FP64 | 147849216 |    332x |   3.778 ms | 0.04% |   3.762 ms | 0.04% |  39.302G |    332x |   3.759 ms |        0 ULP |                - |
|   tan | Narrow |        Native_FP64 | 147849216 |    328x |   5.189 ms | 0.03% |   5.173 ms | 0.02% |  28.582G |    328x |   5.170 ms |        0 ULP |                - |
|  atan | Narrow |        Native_FP64 | 147849216 |    308x |   4.825 ms | 0.03% |   4.809 ms | 0.03% |  30.746G |    308x |   4.806 ms |        0 ULP |                - |
| atan2 | Narrow |        Native_FP64 | 147849216 |    382x |   7.013 ms | 0.04% |   6.997 ms | 0.02% |  21.131G |    382x |   6.994 ms |        0 ULP |                - |
|   pow | Narrow |        Native_FP64 | 147849216 |    480x |  16.087 ms | 0.01% |  16.071 ms | 0.01% |   9.200G |    480x |  16.069 ms |        0 ULP |                - |
|  cbrt | Narrow |        Native_FP64 | 147849216 |    356x |   2.602 ms | 0.06% |   2.586 ms | 0.04% |  57.183G |    356x |   2.583 ms |        0 ULP |                - |
| hypot | Narrow |        Native_FP64 | 147849216 |    384x |   2.874 ms | 0.05% |   2.858 ms | 0.04% |  51.731G |    384x |   2.855 ms |        0 ULP |                - |
|  sinh | Narrow |        Native_FP64 | 147849216 |    302x |   1.926 ms | 0.07% |   1.910 ms | 0.05% |  77.407G |    302x |   1.907 ms |        0 ULP |                - |
|  cosh | Narrow |        Native_FP64 | 147849216 |    384x |   4.017 ms | 0.04% |   4.001 ms | 0.03% |  36.957G |    384x |   3.998 ms |        0 ULP |                - |
|  tanh | Narrow |        Native_FP64 | 147849216 |    320x |   7.221 ms | 0.03% |   7.205 ms | 0.02% |  20.521G |    320x |   7.202 ms |        0 ULP |                - |
|  erfc | Narrow |        Native_FP64 | 147849216 |    486x |  11.916 ms | 0.02% |  11.900 ms | 0.01% |  12.424G |    486x |  11.898 ms |        0 ULP |                - |
|   log |   Wide |        Native_FP64 | 147849216 |    312x |   5.897 ms | 0.03% |   5.881 ms | 0.02% |  25.142G |    312x |   5.878 ms |        0 ULP |                - |
|  log2 |   Wide |        Native_FP64 | 147849216 |    340x |   6.280 ms | 0.02% |   6.264 ms | 0.02% |  23.604G |    340x |   6.261 ms |        0 ULP |                - |
| log10 |   Wide |        Native_FP64 | 147849216 |    308x |   6.280 ms | 0.03% |   6.264 ms | 0.02% |  23.604G |    308x |   6.260 ms |        0 ULP |                - |
| log1p |   Wide |        Native_FP64 | 147849216 |    380x |  10.177 ms | 0.02% |  10.161 ms | 0.01% |  14.551G |    380x |  10.157 ms |        0 ULP |                - |
|   exp |   Wide |        Native_FP64 | 147849216 |    394x |   3.309 ms | 0.03% |   3.293 ms | 0.02% |  44.896G |    394x |   3.290 ms |        0 ULP |                - |
|  exp2 |   Wide |        Native_FP64 | 147849216 |    526x |   3.503 ms | 0.04% |   3.487 ms | 0.03% |  42.405G |    526x |   3.484 ms |        0 ULP |                - |
| expm1 |   Wide |        Native_FP64 | 147849216 |    432x |   4.427 ms | 0.03% |   4.411 ms | 0.02% |  33.517G |    432x |   4.408 ms |        0 ULP |                - |
|   sin |   Wide |        Native_FP64 | 147849216 |    330x |   4.024 ms | 0.05% |   4.008 ms | 0.04% |  36.885G |    330x |   4.006 ms |        0 ULP |                - |
|   cos |   Wide |        Native_FP64 | 147849216 |    314x |   4.023 ms | 0.05% |   4.007 ms | 0.04% |  36.896G |    314x |   4.005 ms |        0 ULP |                - |
|   tan |   Wide |        Native_FP64 | 147849216 |    344x |   6.744 ms | 0.09% |   6.728 ms | 0.09% |  21.975G |    344x |   6.726 ms |        0 ULP |                - |
|  atan |   Wide |        Native_FP64 | 147849216 |    376x |   5.749 ms | 0.03% |   5.733 ms | 0.02% |  25.790G |    376x |   5.730 ms |        0 ULP |                - |
| atan2 |   Wide |        Native_FP64 | 147849216 |    396x |   7.226 ms | 0.03% |   7.210 ms | 0.03% |  20.507G |    396x |   7.207 ms |        0 ULP |                - |
|   pow |   Wide |        Native_FP64 | 147849216 |    362x |  16.296 ms | 0.02% |  16.279 ms | 0.01% |   9.082G |    362x |  16.275 ms |        0 ULP |                - |
|  cbrt |   Wide |        Native_FP64 | 147849216 |    330x |   2.813 ms | 0.06% |   2.796 ms | 0.04% |  52.869G |    330x |   2.794 ms |        0 ULP |                - |
| hypot |   Wide |        Native_FP64 | 147849216 |    332x |   3.080 ms | 0.04% |   3.064 ms | 0.03% |  48.253G |    332x |   3.061 ms |        0 ULP |                - |
|  sinh |   Wide |        Native_FP64 | 147849216 |    362x |   7.740 ms | 0.02% |   7.724 ms | 0.02% |  19.141G |    362x |   7.722 ms |        0 ULP |                - |
|  cosh |   Wide |        Native_FP64 | 147849216 |    458x |   4.222 ms | 0.03% |   4.206 ms | 0.02% |  35.148G |    458x |   4.204 ms |        0 ULP |                - |
|  tanh |   Wide |        Native_FP64 | 147849216 |    374x |   7.442 ms | 0.02% |   7.426 ms | 0.02% |  19.911G |    374x |   7.423 ms |        0 ULP |                - |
|  erfc |   Wide |        Native_FP64 | 147849216 |    396x |  12.124 ms | 0.02% |  12.108 ms | 0.01% |  12.211G |    396x |  12.106 ms |        0 ULP |                - |
|   log | Narrow |        uFP64_Exact | 147849216 |    402x |   4.081 ms | 0.09% |   4.065 ms | 0.09% |  36.375G |    402x |   4.060 ms | rel 1.54e-16 |   0.0008% (1195) |
|  log2 | Narrow |        uFP64_Exact | 147849216 |    320x |   4.174 ms | 0.10% |   4.158 ms | 0.10% |  35.559G |    320x |   4.153 ms | rel 4.11e-16 |   0.0008% (1119) |
| log10 | Narrow |        uFP64_Exact | 147849216 |    394x |   4.426 ms | 0.09% |   4.410 ms | 0.09% |  33.526G |    394x |   4.405 ms | rel 3.50e-16 |   0.0007% (1057) |
| log1p | Narrow |        uFP64_Exact | 147849216 |    402x |   6.849 ms | 0.13% |   6.833 ms | 0.13% |  21.638G |    402x |   6.823 ms | rel 2.87e-16 |  0.0121% (17839) |
|   exp | Narrow |        uFP64_Exact | 147849216 |    320x |   1.950 ms | 0.33% |   1.934 ms | 0.32% |  76.454G |    320x |   1.931 ms | rel 2.70e-16 |   0.0008% (1142) |
|  exp2 | Narrow |        uFP64_Exact | 147849216 |    350x |   2.110 ms | 0.28% |   2.094 ms | 0.28% |  70.616G |    350x |   2.091 ms | rel 3.17e-16 |   0.0008% (1148) |
| expm1 | Narrow |        uFP64_Exact | 147849216 |    444x |   3.987 ms | 0.41% |   3.970 ms | 0.41% |  37.239G |    444x |   3.965 ms | rel 3.48e-16 |  0.0121% (17903) |
|   sin | Narrow |        uFP64_Exact | 147849216 |    480x |   5.179 ms | 0.45% |   5.163 ms | 0.45% |  28.636G |    480x |   5.154 ms | rel 2.38e-16 |  0.0486% (71904) |
|   cos | Narrow |        uFP64_Exact | 147849216 |    444x |   4.735 ms | 0.36% |   4.718 ms | 0.36% |  31.334G |    444x |   4.710 ms | rel 2.58e-16 |  0.0490% (72495) |
|   tan | Narrow |        uFP64_Exact | 147849216 |    436x |  11.366 ms | 0.31% |  11.350 ms | 0.31% |  13.026G |    436x |  11.341 ms | rel 2.04e-16 | 0.0977% (144412) |
|  atan | Narrow |        uFP64_Exact | 147849216 |    446x |   8.143 ms | 0.28% |   8.127 ms | 0.28% |  18.193G |    446x |   8.121 ms | rel 2.47e-16 |  0.0121% (17955) |
| atan2 | Narrow |        uFP64_Exact | 147849216 |    666x |   9.795 ms | 0.30% |   9.779 ms | 0.30% |  15.119G |    666x |   9.774 ms | rel 3.14e-16 |  0.0122% (18054) |
|   pow | Narrow |        uFP64_Exact | 147849216 |    494x |  11.959 ms | 0.16% |  11.943 ms | 0.16% |  12.379G |    494x |  11.936 ms | rel 2.99e-16 |   0.0061% (9089) |
|  cbrt | Narrow |        uFP64_Exact | 147849216 |    358x |   3.091 ms | 0.25% |   3.075 ms | 0.25% |  48.084G |    358x |   3.071 ms |        0 ULP |   0.0008% (1120) |
| hypot | Narrow |        uFP64_Exact | 147849216 |    472x |   3.581 ms | 0.21% |   3.565 ms | 0.20% |  41.474G |    472x |   3.563 ms | rel 2.59e-16 |   0.0008% (1192) |
|  sinh | Narrow |        uFP64_Exact | 147849216 |    436x |  12.219 ms | 0.12% |  12.203 ms | 0.12% |  12.116G |    436x |  12.192 ms | rel 4.19e-16 |  0.0487% (72051) |
|  cosh | Narrow |        uFP64_Exact | 147849216 |    368x |   5.063 ms | 0.25% |   5.047 ms | 0.25% |  29.296G |    368x |   5.043 ms | rel 3.91e-16 |   0.0015% (2209) |
|  tanh | Narrow |        uFP64_Exact | 147849216 |    576x |   7.318 ms | 0.30% |   7.301 ms | 0.30% |  20.250G |    576x |   7.297 ms | rel 2.49e-16 |  0.0243% (35937) |
|  erfc | Narrow |        uFP64_Exact | 147849216 |    458x |  11.898 ms | 0.12% |  11.882 ms | 0.12% |  12.443G |    458x |  11.871 ms | rel 2.34e-16 |   0.0030% (4465) |
|   log |   Wide |        uFP64_Exact | 147849216 |    402x |   5.050 ms | 0.11% |   5.034 ms | 0.10% |  29.372G |    402x |   5.028 ms |        0 ULP |   0.0008% (1176) |
|  log2 |   Wide |        uFP64_Exact | 147849216 |    386x |   5.288 ms | 0.14% |   5.272 ms | 0.14% |  28.046G |    386x |   5.265 ms | rel 2.50e-14 |    0.0006% (953) |
| log10 |   Wide |        uFP64_Exact | 147849216 |    386x |   5.575 ms | 0.17% |   5.559 ms | 0.17% |  26.597G |    386x |   5.552 ms | rel 2.68e-14 |   0.0010% (1499) |
| log1p |   Wide |        uFP64_Exact | 147849216 |    428x |   9.994 ms | 0.11% |   9.978 ms | 0.11% |  14.818G |    428x |   9.968 ms |        0 ULP |  0.0119% (17627) |
|   exp |   Wide |        uFP64_Exact | 147849216 |    372x |   2.021 ms | 0.32% |   2.005 ms | 0.31% |  73.732G |    372x |   2.001 ms | rel 1.98e-16 |   0.0007% (1062) |
|  exp2 |   Wide |        uFP64_Exact | 147849216 |    326x |   3.185 ms | 0.08% |   3.170 ms | 0.08% |  46.637G |    326x |   3.165 ms | rel 2.03e-16 |   0.0007% (1061) |
| expm1 |   Wide |        uFP64_Exact | 147849216 |    354x |   8.621 ms | 0.10% |   8.606 ms | 0.10% |  17.179G |    354x |   8.595 ms | rel 1.98e-16 |   0.0061% (8945) |
|   sin |   Wide |        uFP64_Exact | 147849216 |    496x |   8.330 ms | 0.30% |   8.314 ms | 0.30% |  17.783G |    496x |   8.309 ms | rel 1.32e-15 |  0.0483% (71450) |
|   cos |   Wide |        uFP64_Exact | 147849216 |    550x |   8.250 ms | 0.30% |   8.233 ms | 0.30% |  17.958G |    550x |   8.224 ms | rel 2.84e-16 |  0.0498% (73580) |
|   tan |   Wide |        uFP64_Exact | 147849216 |    642x |  16.379 ms | 0.30% |  16.363 ms | 0.30% |   9.036G |    642x |  16.353 ms | rel 2.93e-16 | 0.0984% (145520) |
|  atan |   Wide |        uFP64_Exact | 147849216 |    548x |   9.540 ms | 0.28% |   9.524 ms | 0.28% |  15.524G |    548x |   9.519 ms | rel 8.48e-16 |  0.0123% (18119) |
| atan2 |   Wide |        uFP64_Exact | 147849216 |    448x |  17.748 ms | 0.16% |  17.732 ms | 0.16% |   8.338G |    448x |  17.722 ms | rel 6.53e-16 |  0.0120% (17692) |
|   pow |   Wide |        uFP64_Exact | 147849216 |    460x |  13.980 ms | 0.09% |  13.963 ms | 0.09% |  10.588G |    460x |  13.947 ms | rel 3.90e-16 |   0.0063% (9324) |
|  cbrt |   Wide |        uFP64_Exact | 147849216 |    400x |   3.185 ms | 0.30% |   3.169 ms | 0.30% |  46.660G |    400x |   3.165 ms |        0 ULP |   0.0008% (1169) |
| hypot |   Wide |        uFP64_Exact | 147849216 |    384x |   3.543 ms | 0.27% |   3.527 ms | 0.26% |  41.916G |    384x |   3.525 ms | rel 2.24e-16 |   0.0007% (1075) |
|  sinh |   Wide |        uFP64_Exact | 147849216 |    420x |  12.569 ms | 0.12% |  12.552 ms | 0.12% |  11.779G |    420x |  12.540 ms | rel 4.23e-16 |  0.0243% (35984) |
|  cosh |   Wide |        uFP64_Exact | 147849216 |    322x |  10.098 ms | 0.04% |  10.082 ms | 0.04% |  14.665G |    322x |  10.075 ms | rel 2.10e-16 |   0.0012% (1817) |
|  tanh |   Wide |        uFP64_Exact | 147849216 |    378x |  11.773 ms | 0.12% |  11.757 ms | 0.12% |  12.575G |    378x |  11.747 ms | rel 6.44e-16 |  0.0239% (35306) |
|  erfc |   Wide |        uFP64_Exact | 147849216 |    339x |  44.237 ms | 0.24% |  44.220 ms | 0.24% |   3.343G |    339x |  44.191 ms | rel 3.59e-16 |   0.0032% (4710) |
|   log | Narrow |         uFP64_Fast | 147849216 |    300x |   1.402 ms | 0.14% |   1.385 ms | 0.12% | 106.718G |    378x |   1.379 ms | rel 5.82e-16 |                - |
|  log2 | Narrow |         uFP64_Fast | 147849216 |    364x |   1.380 ms | 0.14% |   1.364 ms | 0.11% | 108.357G |    383x |   1.359 ms | rel 4.39e-16 |                - |
| log10 | Narrow |         uFP64_Fast | 147849216 |    360x |   1.426 ms | 0.14% |   1.410 ms | 0.12% | 104.864G |    371x |   1.405 ms | rel 5.03e-16 |                - |
| log1p | Narrow |         uFP64_Fast | 147849216 |    318x |   1.463 ms | 0.12% |   1.447 ms | 0.10% | 102.201G |    362x |   1.443 ms | rel 4.24e-16 |                - |
|   exp | Narrow |         uFP64_Fast | 147849216 |    108x |   1.401 ms | 0.10% |   1.385 ms | 0.09% | 106.755G |    377x |   1.382 ms | rel 4.06e-16 |                - |
|  exp2 | Narrow |         uFP64_Fast | 147849216 |     86x |   1.405 ms | 0.08% |   1.389 ms | 0.04% | 106.465G |    376x |   1.385 ms | rel 4.76e-16 |                - |
| expm1 | Narrow |         uFP64_Fast | 147849216 |    348x |   1.417 ms | 0.11% |   1.401 ms | 0.09% | 105.497G |    375x |   1.397 ms | rel 3.54e-16 |                - |
|   sin | Narrow |         uFP64_Fast | 147849216 |    326x |   1.091 ms | 0.16% |   1.075 ms | 0.09% | 137.585G |    487x |   1.071 ms | rel 4.55e-16 |                - |
|   cos | Narrow |         uFP64_Fast | 147849216 |    324x |   1.084 ms | 0.17% |   1.068 ms | 0.13% | 138.459G |    492x |   1.064 ms | rel 3.85e-16 |                - |
|   tan | Narrow |         uFP64_Fast | 147849216 |    376x |   1.755 ms | 0.10% |   1.739 ms | 0.07% |  85.023G |    376x |   1.735 ms | rel 6.03e-16 |                - |
|  atan | Narrow |         uFP64_Fast | 147849216 |    308x |   2.864 ms | 0.05% |   2.848 ms | 0.03% |  51.906G |    308x |   2.845 ms | rel 4.92e-16 |                - |
| atan2 | Narrow |         uFP64_Fast | 147849216 |    340x |   2.226 ms | 0.05% |   2.210 ms | 0.03% |  66.908G |    340x |   2.207 ms | rel 4.69e-16 |                - |
|   pow | Narrow |         uFP64_Fast | 147849216 |    492x |   4.140 ms | 0.05% |   4.124 ms | 0.04% |  35.847G |    492x |   4.122 ms | rel 3.01e-16 |                - |
|  cbrt | Narrow |         uFP64_Fast | 147849216 |     78x | 927.736 us | 0.15% | 911.596 us | 0.10% | 162.187G |    575x | 907.636 us | rel 4.31e-16 |                - |
| hypot | Narrow |         uFP64_Fast | 147849216 |    266x | 921.141 us | 0.13% | 905.136 us | 0.07% | 163.345G |    580x | 900.823 us | rel 5.15e-16 |                - |
|  sinh | Narrow |         uFP64_Fast | 147849216 |    262x | 824.868 us | 0.12% | 809.048 us | 0.05% | 182.745G |    647x | 804.934 us | rel 4.40e-16 |                - |
|  cosh | Narrow |         uFP64_Fast | 147849216 |    300x | 844.185 us | 0.17% | 828.175 us | 0.14% | 178.524G |    633x | 823.579 us | rel 3.94e-16 |                - |
|  tanh | Narrow |         uFP64_Fast | 147849216 |    314x |   1.439 ms | 0.14% |   1.423 ms | 0.11% | 103.910G |    368x |   1.418 ms | rel 3.70e-16 |                - |
|  erfc | Narrow |         uFP64_Fast | 147849216 |    384x |   1.675 ms | 0.08% |   1.660 ms | 0.07% |  89.047G |    384x |   1.657 ms | rel 3.55e-16 |                - |
|   log |   Wide |         uFP64_Fast | 147849216 |    396x |   1.553 ms | 0.48% |   1.538 ms | 0.48% |  96.132G |    396x |   1.537 ms | rel 2.13e-14 |                - |
|  log2 |   Wide |         uFP64_Fast | 147849216 |    442x |   1.552 ms | 0.51% |   1.538 ms | 0.52% |  96.158G |    442x |   1.535 ms | rel 2.36e-14 |                - |
| log10 |   Wide |         uFP64_Fast | 147849216 |    662x |   1.595 ms | 0.48% |   1.580 ms | 0.48% |  93.555G |    662x |   1.579 ms | rel 2.22e-14 |                - |
| log1p |   Wide |         uFP64_Fast | 147849216 |    374x |   2.526 ms | 0.05% |   2.511 ms | 0.05% |  58.872G |    374x |   2.507 ms | rel 4.58e-15 |                - |
|   exp |   Wide |         uFP64_Fast | 147849216 |    442x |   1.496 ms | 0.08% |   1.481 ms | 0.07% |  99.803G |    442x |   1.478 ms | rel 1.69e-13 |                - |
|  exp2 |   Wide |         uFP64_Fast | 147849216 |    258x |   1.504 ms | 0.09% |   1.489 ms | 0.07% |  99.278G |    351x |   1.484 ms | rel 1.16e-13 |                - |
| expm1 |   Wide |         uFP64_Fast | 147849216 |    306x |   2.555 ms | 0.05% |   2.541 ms | 0.04% |  58.190G |    306x |   2.538 ms | rel 1.69e-13 |                - |
|   sin |   Wide |         uFP64_Fast | 147849216 |    346x |   3.286 ms | 0.04% |   3.271 ms | 0.04% |  45.193G |    346x |   3.268 ms | rel 1.15e-08 |                - |
|   cos |   Wide |         uFP64_Fast | 147849216 |    336x |   3.236 ms | 0.04% |   3.222 ms | 0.04% |  45.893G |    336x |   3.218 ms | rel 2.22e-09 |                - |
|   tan |   Wide |         uFP64_Fast | 147849216 |    304x |   3.702 ms | 0.05% |   3.687 ms | 0.05% |  40.100G |    304x |   3.684 ms | rel 6.86e-07 |                - |
|  atan |   Wide |         uFP64_Fast | 147849216 |    372x |   2.669 ms | 0.21% |   2.655 ms | 0.21% |  55.692G |    372x |   2.653 ms | rel 1.08e-15 |                - |
| atan2 |   Wide |         uFP64_Fast | 147849216 |    428x |   3.293 ms | 0.45% |   3.279 ms | 0.45% |  45.094G |    428x |   3.279 ms | rel 1.44e-15 |                - |
|   pow |   Wide |         uFP64_Fast | 147849216 |    472x |   4.568 ms | 0.53% |   4.553 ms | 0.53% |  32.470G |    472x |   4.551 ms | rel 5.84e-16 |                - |
|  cbrt |   Wide |         uFP64_Fast | 147849216 |     78x | 969.118 us | 0.11% | 954.601 us | 0.08% | 154.881G |    547x | 952.196 us | rel 2.90e-15 |                - |
| hypot |   Wide |         uFP64_Fast | 147849216 |    144x | 907.888 us | 0.15% | 893.231 us | 0.12% | 165.522G |    584x | 889.702 us | rel 4.49e-16 |                - |
|  sinh |   Wide |         uFP64_Fast | 147849216 |    340x |   2.312 ms | 0.57% |   2.297 ms | 0.57% |  64.353G |    340x |   2.294 ms | rel 1.73e-12 |                - |
|  cosh |   Wide |         uFP64_Fast | 147849216 |    386x |   2.249 ms | 0.46% |   2.234 ms | 0.46% |  66.182G |    386x |   2.230 ms | rel 1.08e-13 |                - |
|  tanh |   Wide |         uFP64_Fast | 147849216 |    346x |   1.593 ms | 0.39% |   1.579 ms | 0.39% |  93.658G |    346x |   1.576 ms | rel 1.29e-15 |                - |
|  erfc |   Wide |         uFP64_Fast | 147849216 |    482x |   8.262 ms | 0.16% |   8.247 ms | 0.16% |  17.927G |    482x |   8.245 ms | rel 3.59e-16 |                - |
|   log | Narrow | uFP64_Exact_Native | 147849216 |    408x |   4.049 ms | 0.08% |   4.035 ms | 0.08% |  36.645G |    408x |   4.030 ms | rel 1.54e-16 |   0.0008% (1195) |
|  log2 | Narrow | uFP64_Exact_Native | 147849216 |    404x |   4.132 ms | 0.10% |   4.116 ms | 0.10% |  35.920G |    404x |   4.111 ms | rel 4.11e-16 |   0.0008% (1119) |
| log10 | Narrow | uFP64_Exact_Native | 147849216 |    346x |   4.422 ms | 0.09% |   4.406 ms | 0.09% |  33.558G |    346x |   4.401 ms | rel 3.50e-16 |   0.0007% (1057) |
| log1p | Narrow | uFP64_Exact_Native | 147849216 |    466x |   6.875 ms | 0.12% |   6.859 ms | 0.12% |  21.555G |    466x |   6.850 ms | rel 2.87e-16 |  0.0121% (17839) |
|   exp | Narrow | uFP64_Exact_Native | 147849216 |    388x |   1.947 ms | 0.30% |   1.931 ms | 0.30% |  76.577G |    388x |   1.927 ms | rel 2.70e-16 |   0.0008% (1142) |
|  exp2 | Narrow | uFP64_Exact_Native | 147849216 |    314x |   2.096 ms | 0.30% |   2.081 ms | 0.30% |  71.034G |    314x |   2.078 ms | rel 3.17e-16 |   0.0008% (1148) |
| expm1 | Narrow | uFP64_Exact_Native | 147849216 |    492x |   3.959 ms | 0.41% |   3.943 ms | 0.41% |  37.497G |    492x |   3.939 ms | rel 3.48e-16 |  0.0121% (17903) |
|   sin | Narrow | uFP64_Exact_Native | 147849216 |    518x |   5.164 ms | 0.43% |   5.148 ms | 0.43% |  28.719G |    518x |   5.140 ms | rel 2.38e-16 |  0.0486% (71904) |
|   cos | Narrow | uFP64_Exact_Native | 147849216 |    468x |   4.717 ms | 0.37% |   4.700 ms | 0.37% |  31.455G |    468x |   4.690 ms | rel 2.58e-16 |  0.0490% (72495) |
|   tan | Narrow | uFP64_Exact_Native | 147849216 |    488x |  11.177 ms | 0.31% |  11.161 ms | 0.31% |  13.247G |    488x |  11.154 ms | rel 2.04e-16 | 0.0977% (144412) |
|  atan | Narrow | uFP64_Exact_Native | 147849216 |    484x |   8.095 ms | 0.30% |   8.079 ms | 0.30% |  18.301G |    484x |   8.075 ms | rel 2.47e-16 |  0.0121% (17955) |
| atan2 | Narrow | uFP64_Exact_Native | 147849216 |    648x |   9.794 ms | 0.30% |   9.777 ms | 0.30% |  15.122G |    648x |   9.771 ms | rel 3.14e-16 |  0.0122% (18054) |
|   pow | Narrow | uFP64_Exact_Native | 147849216 |    420x |  11.998 ms | 0.16% |  11.982 ms | 0.16% |  12.339G |    420x |  11.972 ms | rel 2.99e-16 |   0.0061% (9089) |
|  cbrt | Narrow | uFP64_Exact_Native | 147849216 |    382x |   3.102 ms | 0.26% |   3.086 ms | 0.26% |  47.912G |    382x |   3.083 ms |        0 ULP |   0.0008% (1120) |
| hypot | Narrow | uFP64_Exact_Native | 147849216 |    406x |   3.580 ms | 0.20% |   3.564 ms | 0.20% |  41.490G |    406x |   3.561 ms | rel 2.59e-16 |   0.0008% (1192) |
|  sinh | Narrow | uFP64_Exact_Native | 147849216 |    402x |  12.251 ms | 0.13% |  12.234 ms | 0.13% |  12.085G |    402x |  12.230 ms | rel 4.19e-16 |  0.0487% (72051) |
|  cosh | Narrow | uFP64_Exact_Native | 147849216 |    448x |   5.063 ms | 0.24% |   5.047 ms | 0.24% |  29.297G |    448x |   5.044 ms | rel 3.91e-16 |   0.0015% (2209) |
|  tanh | Narrow | uFP64_Exact_Native | 147849216 |    448x |   7.353 ms | 0.29% |   7.337 ms | 0.29% |  20.151G |    448x |   7.332 ms | rel 2.49e-16 |  0.0243% (35937) |
|  erfc | Narrow | uFP64_Exact_Native | 147849216 |    512x |  11.921 ms | 0.12% |  11.905 ms | 0.12% |  12.419G |    512x |  11.897 ms | rel 2.34e-16 |   0.0030% (4465) |
|   log |   Wide | uFP64_Exact_Native | 147849216 |    418x |   5.036 ms | 0.10% |   5.020 ms | 0.10% |  29.451G |    418x |   5.016 ms |        0 ULP |   0.0008% (1176) |
|  log2 |   Wide | uFP64_Exact_Native | 147849216 |    380x |   5.274 ms | 0.15% |   5.257 ms | 0.15% |  28.123G |    380x |   5.251 ms | rel 2.50e-14 |    0.0006% (953) |
| log10 |   Wide | uFP64_Exact_Native | 147849216 |    448x |   5.567 ms | 0.20% |   5.551 ms | 0.20% |  26.637G |    448x |   5.545 ms | rel 2.68e-14 |   0.0010% (1499) |
| log1p |   Wide | uFP64_Exact_Native | 147849216 |    504x |  10.046 ms | 0.11% |  10.030 ms | 0.11% |  14.741G |    504x |  10.020 ms |        0 ULP |  0.0119% (17627) |
|   exp |   Wide | uFP64_Exact_Native | 147849216 |    392x |   2.020 ms | 0.32% |   2.004 ms | 0.32% |  73.785G |    392x |   2.000 ms | rel 1.98e-16 |   0.0007% (1062) |
|  exp2 |   Wide | uFP64_Exact_Native | 147849216 |    366x |   3.169 ms | 0.08% |   3.154 ms | 0.08% |  46.878G |    366x |   3.149 ms | rel 2.03e-16 |   0.0007% (1061) |
| expm1 |   Wide | uFP64_Exact_Native | 147849216 |    448x |   8.607 ms | 0.11% |   8.591 ms | 0.11% |  17.211G |    448x |   8.577 ms | rel 1.98e-16 |   0.0061% (8945) |
|   sin |   Wide | uFP64_Exact_Native | 147849216 |    506x |   8.240 ms | 0.29% |   8.224 ms | 0.29% |  17.978G |    506x |   8.211 ms | rel 1.32e-15 |  0.0483% (71450) |
|   cos |   Wide | uFP64_Exact_Native | 147849216 |    606x |   8.161 ms | 0.33% |   8.145 ms | 0.33% |  18.153G |    606x |   8.138 ms | rel 2.84e-16 |  0.0498% (73580) |
|   tan |   Wide | uFP64_Exact_Native | 147849216 |    626x |  16.388 ms | 0.31% |  16.372 ms | 0.31% |   9.030G |    626x |  16.362 ms | rel 2.93e-16 | 0.0984% (145520) |
|  atan |   Wide | uFP64_Exact_Native | 147849216 |    560x |   9.534 ms | 0.29% |   9.517 ms | 0.29% |  15.535G |    560x |   9.514 ms | rel 8.48e-16 |  0.0123% (18119) |
| atan2 |   Wide | uFP64_Exact_Native | 147849216 |    482x |  17.716 ms | 0.16% |  17.700 ms | 0.16% |   8.353G |    482x |  17.693 ms | rel 6.53e-16 |  0.0120% (17692) |
|   pow |   Wide | uFP64_Exact_Native | 147849216 |    466x |  14.043 ms | 0.09% |  14.027 ms | 0.09% |  10.541G |    466x |  14.014 ms | rel 3.90e-16 |   0.0063% (9324) |
|  cbrt |   Wide | uFP64_Exact_Native | 147849216 |    328x |   3.172 ms | 0.31% |   3.156 ms | 0.31% |  46.854G |    328x |   3.152 ms |        0 ULP |   0.0008% (1169) |
| hypot |   Wide | uFP64_Exact_Native | 147849216 |    480x |   3.541 ms | 0.28% |   3.525 ms | 0.28% |  41.941G |    480x |   3.522 ms | rel 2.24e-16 |   0.0007% (1075) |
|  sinh |   Wide | uFP64_Exact_Native | 147849216 |    492x |  12.559 ms | 0.12% |  12.543 ms | 0.12% |  11.788G |    492x |  12.529 ms | rel 4.23e-16 |  0.0243% (35984) |
|  cosh |   Wide | uFP64_Exact_Native | 147849216 |    392x |  10.097 ms | 0.04% |  10.080 ms | 0.04% |  14.667G |    392x |  10.074 ms | rel 2.10e-16 |   0.0012% (1817) |
|  tanh |   Wide | uFP64_Exact_Native | 147849216 |    466x |  11.788 ms | 0.13% |  11.771 ms | 0.13% |  12.560G |    466x |  11.758 ms | rel 6.44e-16 |  0.0239% (35306) |
|  erfc |   Wide | uFP64_Exact_Native | 147849216 |    336x |  44.633 ms | 0.25% |  44.616 ms | 0.25% |   3.314G |    336x |  44.613 ms | rel 3.59e-16 |   0.0032% (4710) |
