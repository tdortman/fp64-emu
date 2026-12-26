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
Pass: Cold: 1.308829ms GPU, 1.322677ms CPU, 0.03s total GPU, 0.04s total wall, 26x 
Pass: Batch: 1.306310ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [2/247] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.423591ms GPU, 0.437541ms CPU, 0.36s total GPU, 0.42s total wall, 846x 
Pass: Batch: 0.438223ms GPU, 0.53s total GPU, 0.53s total wall, 1204x
Run:  [3/247] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.240804ms GPU, 0.255116ms CPU, 0.09s total GPU, 0.12s total wall, 368x 
Pass: Batch: 0.239815ms GPU, 0.52s total GPU, 0.52s total wall, 2183x
Run:  [4/247] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.971176ms GPU, 0.988380ms CPU, 0.40s total GPU, 0.44s total wall, 414x 
Pass: Batch: 0.977272ms GPU, 0.52s total GPU, 0.52s total wall, 531x
Run:  [5/247] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.486585ms GPU, 0.500295ms CPU, 0.32s total GPU, 0.37s total wall, 654x 
Pass: Batch: 0.496521ms GPU, 0.53s total GPU, 0.53s total wall, 1060x
Run:  [6/247] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.383011ms GPU, 0.397229ms CPU, 0.13s total GPU, 0.15s total wall, 330x 
Pass: Batch: 0.390238ms GPU, 0.53s total GPU, 0.53s total wall, 1363x
Run:  [7/247] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.880407ms GPU, 0.894743ms CPU, 0.27s total GPU, 0.29s total wall, 306x 
Pass: Batch: 0.886680ms GPU, 0.52s total GPU, 0.52s total wall, 589x
Run:  [8/247] bench_add [Device=0 Method=uFP64_Exact_Pure]
Pass: Cold: 0.882852ms GPU, 0.896487ms CPU, 0.31s total GPU, 0.34s total wall, 352x 
Pass: Batch: 0.889194ms GPU, 0.52s total GPU, 0.52s total wall, 588x
Run:  [9/247] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 2.163369ms GPU, 2.177360ms CPU, 0.73s total GPU, 0.76s total wall, 338x 
Pass: Batch: 2.163703ms GPU, 0.73s total GPU, 0.73s total wall, 338x
Run:  [10/247] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 2.186249ms GPU, 2.200173ms CPU, 0.97s total GPU, 1.00s total wall, 442x 
Pass: Batch: 2.184778ms GPU, 0.97s total GPU, 0.97s total wall, 442x
Run:  [11/247] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.442733ms GPU, 0.456234ms CPU, 0.23s total GPU, 0.27s total wall, 528x 
Pass: Batch: 0.452327ms GPU, 0.53s total GPU, 0.53s total wall, 1169x
Run:  [12/247] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.040960ms GPU, 0.054102ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.039923ms GPU, 0.50s total GPU, 0.50s total wall, 12584x
Run:  [13/247] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.143642ms GPU, 1.157124ms CPU, 0.43s total GPU, 0.45s total wall, 372x 
Pass: Batch: 1.150872ms GPU, 0.52s total GPU, 0.52s total wall, 453x
Run:  [14/247] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 2.007564ms GPU, 2.021283ms CPU, 0.88s total GPU, 0.91s total wall, 436x 
Pass: Batch: 2.013534ms GPU, 0.88s total GPU, 0.88s total wall, 436x
Run:  [15/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.926021ms GPU, 0.939700ms CPU, 0.33s total GPU, 0.36s total wall, 356x 
Pass: Batch: 0.932283ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [16/247] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.310370ms GPU, 1.324105ms CPU, 0.43s total GPU, 0.46s total wall, 328x 
Pass: Batch: 1.317348ms GPU, 0.52s total GPU, 0.52s total wall, 396x
Run:  [17/247] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.311521ms GPU, 1.324823ms CPU, 0.41s total GPU, 0.43s total wall, 312x 
Pass: Batch: 1.306409ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [18/247] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.157783ms GPU, 0.171213ms CPU, 0.07s total GPU, 0.11s total wall, 474x 
Pass: Batch: 0.161356ms GPU, 0.52s total GPU, 0.52s total wall, 3241x
Run:  [19/247] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.178303ms GPU, 0.191404ms CPU, 0.03s total GPU, 0.04s total wall, 176x 
Pass: Batch: 0.180383ms GPU, 0.52s total GPU, 0.52s total wall, 2893x
Run:  [20/247] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.105694ms GPU, 1.119285ms CPU, 0.46s total GPU, 0.50s total wall, 420x 
Pass: Batch: 1.110657ms GPU, 0.53s total GPU, 0.53s total wall, 473x
Run:  [21/247] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.546816ms GPU, 0.560817ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.542729ms GPU, 0.51s total GPU, 0.51s total wall, 940x
Run:  [22/247] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.281001ms GPU, 0.294612ms CPU, 0.11s total GPU, 0.14s total wall, 386x 
Pass: Batch: 0.287677ms GPU, 0.54s total GPU, 0.54s total wall, 1863x
Run:  [23/247] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.362681ms GPU, 0.376619ms CPU, 0.13s total GPU, 0.15s total wall, 352x 
Pass: Batch: 0.368001ms GPU, 0.53s total GPU, 0.53s total wall, 1431x
Run:  [24/247] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.352349ms GPU, 0.365670ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.351039ms GPU, 0.52s total GPU, 0.52s total wall, 1477x
Run:  [25/247] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.790527ms GPU, 0.804057ms CPU, 0.26s total GPU, 0.28s total wall, 328x 
Pass: Batch: 0.796280ms GPU, 0.52s total GPU, 0.52s total wall, 658x
Run:  [26/247] bench_mul [Device=0 Method=uFP64_Exact_Pure]
Pass: Cold: 0.793219ms GPU, 0.806737ms CPU, 0.37s total GPU, 0.41s total wall, 472x 
Pass: Batch: 0.799040ms GPU, 0.52s total GPU, 0.52s total wall, 654x
Run:  [27/247] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 1.973147ms GPU, 1.986672ms CPU, 0.72s total GPU, 0.75s total wall, 364x 
Pass: Batch: 1.977147ms GPU, 0.72s total GPU, 0.72s total wall, 364x
Run:  [28/247] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 2.044097ms GPU, 2.057743ms CPU, 0.67s total GPU, 0.69s total wall, 326x 
Pass: Batch: 2.045371ms GPU, 0.67s total GPU, 0.67s total wall, 326x
Run:  [29/247] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.394521ms GPU, 0.408052ms CPU, 0.16s total GPU, 0.19s total wall, 394x 
Pass: Batch: 0.401823ms GPU, 0.53s total GPU, 0.53s total wall, 1316x
Run:  [30/247] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.317970ms GPU, 0.331746ms CPU, 0.06s total GPU, 0.07s total wall, 176x 
Pass: Batch: 0.322768ms GPU, 0.52s total GPU, 0.52s total wall, 1615x
Run:  [31/247] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.385116ms GPU, 0.398709ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.380766ms GPU, 0.51s total GPU, 0.51s total wall, 1348x
Run:  [32/247] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.777707ms GPU, 0.791306ms CPU, 0.26s total GPU, 0.29s total wall, 338x 
Pass: Batch: 0.782654ms GPU, 0.52s total GPU, 0.52s total wall, 664x
Run:  [33/247] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.910101ms GPU, 1.923538ms CPU, 0.58s total GPU, 0.61s total wall, 306x 
Pass: Batch: 1.915486ms GPU, 0.59s total GPU, 0.59s total wall, 306x
Run:  [34/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.460836ms GPU, 0.475300ms CPU, 0.03s total GPU, 0.03s total wall, 58x 
Pass: Batch: 0.462353ms GPU, 0.52s total GPU, 0.52s total wall, 1124x
Run:  [35/247] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.897133ms GPU, 0.910624ms CPU, 0.44s total GPU, 0.48s total wall, 496x 
Pass: Batch: 0.904444ms GPU, 0.52s total GPU, 0.52s total wall, 577x
Run:  [36/247] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.312199ms GPU, 1.325723ms CPU, 0.43s total GPU, 0.45s total wall, 324x 
Pass: Batch: 1.306803ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [37/247] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.367957ms GPU, 0.381450ms CPU, 0.34s total GPU, 0.41s total wall, 916x 
Pass: Batch: 0.380710ms GPU, 0.53s total GPU, 0.53s total wall, 1382x
Run:  [38/247] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.348772ms GPU, 0.362241ms CPU, 0.16s total GPU, 0.19s total wall, 458x 
Pass: Batch: 0.353487ms GPU, 0.53s total GPU, 0.53s total wall, 1486x
Run:  [39/247] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.214821ms GPU, 0.228233ms CPU, 0.10s total GPU, 0.13s total wall, 458x 
Pass: Batch: 0.219009ms GPU, 0.53s total GPU, 0.53s total wall, 2430x
Run:  [40/247] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.329354ms GPU, 0.343006ms CPU, 0.16s total GPU, 0.20s total wall, 498x 
Pass: Batch: 0.332730ms GPU, 0.52s total GPU, 0.52s total wall, 1576x
Run:  [41/247] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.293582ms GPU, 0.307224ms CPU, 0.11s total GPU, 0.14s total wall, 370x 
Pass: Batch: 0.300383ms GPU, 0.53s total GPU, 0.53s total wall, 1766x
Run:  [42/247] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.617303ms GPU, 1.630874ms CPU, 0.61s total GPU, 0.64s total wall, 380x 
Pass: Batch: 1.630782ms GPU, 0.62s total GPU, 0.62s total wall, 380x
Run:  [43/247] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.863134ms GPU, 0.876573ms CPU, 0.51s total GPU, 0.56s total wall, 592x 
Pass: Batch: 0.874392ms GPU, 0.52s total GPU, 0.52s total wall, 599x
Run:  [44/247] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.740669ms GPU, 0.754251ms CPU, 0.27s total GPU, 0.29s total wall, 360x 
Pass: Batch: 0.747170ms GPU, 0.52s total GPU, 0.52s total wall, 702x
Run:  [45/247] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.278016ms GPU, 1.291487ms CPU, 0.43s total GPU, 0.46s total wall, 340x 
Pass: Batch: 1.284779ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [46/247] bench_fma [Device=0 Method=uFP64_Exact_Pure]
Pass: Cold: 1.268424ms GPU, 1.282108ms CPU, 0.42s total GPU, 0.45s total wall, 334x 
Pass: Batch: 1.275114ms GPU, 0.53s total GPU, 0.53s total wall, 412x
Run:  [47/247] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 3.543876ms GPU, 3.557365ms CPU, 1.18s total GPU, 1.20s total wall, 332x 
Pass: Batch: 3.545137ms GPU, 1.18s total GPU, 1.18s total wall, 332x
Run:  [48/247] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.732398ms GPU, 0.746020ms CPU, 0.31s total GPU, 0.34s total wall, 420x 
Pass: Batch: 0.740513ms GPU, 0.52s total GPU, 0.52s total wall, 706x
Run:  [49/247] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.241762ms GPU, 0.254876ms CPU, 0.01s total GPU, 0.01s total wall, 42x 
Pass: Batch: 0.238691ms GPU, 0.51s total GPU, 0.51s total wall, 2146x
Run:  [50/247] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.491520ms GPU, 0.504809ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.491272ms GPU, 0.52s total GPU, 0.52s total wall, 1059x
Run:  [51/247] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.145163ms GPU, 0.159655ms CPU, 0.01s total GPU, 0.02s total wall, 100x 
Pass: Batch: 0.140937ms GPU, 0.51s total GPU, 0.51s total wall, 3638x
Run:  [52/247] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.143360ms GPU, 0.157308ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.142220ms GPU, 0.51s total GPU, 0.51s total wall, 3621x
Run:  [53/247] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.075776ms GPU, 0.089114ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.072657ms GPU, 1.49s total GPU, 1.49s total wall, 20532x
Run:  [54/247] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.415942ms GPU, 0.429835ms CPU, 0.02s total GPU, 0.03s total wall, 52x 
Pass: Batch: 0.410938ms GPU, 0.51s total GPU, 0.51s total wall, 1250x
Run:  [55/247] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 2.440611ms GPU, 2.454279ms CPU, 0.83s total GPU, 0.86s total wall, 342x 
Pass: Batch: 2.451827ms GPU, 0.84s total GPU, 0.84s total wall, 342x
Run:  [56/247] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 4.275994ms GPU, 4.289571ms CPU, 1.60s total GPU, 1.63s total wall, 374x 
Pass: Batch: 4.281695ms GPU, 1.60s total GPU, 1.60s total wall, 374x
Run:  [57/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 1.356216ms GPU, 1.369694ms CPU, 0.50s total GPU, 0.53s total wall, 372x 
Pass: Batch: 1.362548ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [58/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 3.226959ms GPU, 3.240691ms CPU, 1.06s total GPU, 1.09s total wall, 330x 
Pass: Batch: 3.230971ms GPU, 1.07s total GPU, 1.07s total wall, 330x
Run:  [59/247] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 3.224865ms GPU, 3.238374ms CPU, 1.75s total GPU, 1.79s total wall, 542x 
Pass: Batch: 3.229482ms GPU, 1.75s total GPU, 1.75s total wall, 542x
Run:  [60/247] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 2.446723ms GPU, 2.460281ms CPU, 0.74s total GPU, 0.76s total wall, 302x 
Pass: Batch: 2.440982ms GPU, 0.74s total GPU, 0.74s total wall, 302x
Run:  [61/247] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 2.453012ms GPU, 2.466390ms CPU, 0.92s total GPU, 0.95s total wall, 374x 
Pass: Batch: 2.450479ms GPU, 0.92s total GPU, 0.92s total wall, 374x
Run:  [62/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.583104ms GPU, 1.597053ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 1.580282ms GPU, 0.52s total GPU, 0.52s total wall, 332x
Run:  [63/247] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.090127ms GPU, 0.103683ms CPU, 0.03s total GPU, 0.05s total wall, 320x 
Pass: Batch: 0.096288ms GPU, 0.55s total GPU, 0.55s total wall, 5665x
Run:  [64/247] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [65/247] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [66/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098462ms GPU, 0.112307ms CPU, 0.00s total GPU, 0.00s total wall, 26x 
Pass: Batch: 0.098142ms GPU, 1.48s total GPU, 1.48s total wall, 15105x
Run:  [67/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.094332ms GPU, 0.107847ms CPU, 0.04s total GPU, 0.07s total wall, 410x 
Pass: Batch: 0.092195ms GPU, 0.53s total GPU, 0.53s total wall, 5738x
Run:  [68/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.086016ms GPU, 0.099886ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.087827ms GPU, 0.52s total GPU, 0.52s total wall, 5867x
Run:  [69/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.363263ms GPU, 0.376786ms CPU, 0.12s total GPU, 0.15s total wall, 344x 
Pass: Batch: 0.369450ms GPU, 0.53s total GPU, 0.53s total wall, 1424x
Run:  [70/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.253071ms GPU, 0.266572ms CPU, 0.14s total GPU, 0.19s total wall, 566x 
Pass: Batch: 0.258345ms GPU, 0.53s total GPU, 0.53s total wall, 2038x
Run:  [71/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.246979ms GPU, 0.260536ms CPU, 0.16s total GPU, 0.21s total wall, 646x 
Pass: Batch: 0.252078ms GPU, 0.53s total GPU, 0.53s total wall, 2090x
Run:  [72/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.192494ms GPU, 0.206269ms CPU, 0.06s total GPU, 0.09s total wall, 316x 
Pass: Batch: 0.198761ms GPU, 0.53s total GPU, 0.53s total wall, 2689x
Run:  [73/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [74/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [75/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.496144ms GPU, 0.509739ms CPU, 0.15s total GPU, 0.17s total wall, 302x 
Pass: Batch: 0.502386ms GPU, 0.53s total GPU, 0.53s total wall, 1046x
Run:  [76/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.352389ms GPU, 0.365991ms CPU, 0.10s total GPU, 0.12s total wall, 274x 
Pass: Batch: 0.358550ms GPU, 0.52s total GPU, 0.52s total wall, 1445x
Run:  [77/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.258314ms GPU, 0.271739ms CPU, 0.04s total GPU, 0.05s total wall, 156x 
Pass: Batch: 0.263007ms GPU, 0.52s total GPU, 0.52s total wall, 1995x
Run:  [78/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Pure]
Pass: Cold: 0.497983ms GPU, 0.511830ms CPU, 0.07s total GPU, 0.08s total wall, 132x 
Pass: Batch: 0.504378ms GPU, 0.53s total GPU, 0.53s total wall, 1045x
Run:  [79/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Pure]
Pass: Cold: 0.352536ms GPU, 0.366454ms CPU, 0.06s total GPU, 0.07s total wall, 160x 
Pass: Batch: 0.358543ms GPU, 0.53s total GPU, 0.53s total wall, 1471x
Run:  [80/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Pure]
Pass: Cold: 0.258369ms GPU, 0.272356ms CPU, 0.05s total GPU, 0.06s total wall, 186x 
Pass: Batch: 0.262916ms GPU, 0.52s total GPU, 0.52s total wall, 1995x
Run:  [81/247] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.093097ms GPU, 1.106627ms CPU, 0.43s total GPU, 0.46s total wall, 394x 
Pass: Batch: 1.094226ms GPU, 0.52s total GPU, 0.52s total wall, 474x
Run:  [82/247] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 0.793333ms GPU, 0.806945ms CPU, 0.30s total GPU, 0.33s total wall, 384x 
Pass: Batch: 0.798358ms GPU, 0.52s total GPU, 0.52s total wall, 651x
Run:  [83/247] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [84/247] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.000916ms GPU, 0.012773ms CPU, 0.00s total GPU, 0.03s total wall, 434x 
Pass: Batch: 0.000039ms GPU, 1.19s total GPU, 1.19s total wall, 30865519x
Skip: N/A
Run:  [85/247] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 1.427030ms GPU, 1.440603ms CPU, 0.54s total GPU, 0.57s total wall, 380x 
Pass: Batch: 1.447254ms GPU, 0.55s total GPU, 0.55s total wall, 380x
Run:  [86/247] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [87/247] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.272391ms GPU, 0.285946ms CPU, 0.08s total GPU, 0.10s total wall, 300x 
Pass: Batch: 0.279533ms GPU, 0.53s total GPU, 0.53s total wall, 1894x
Run:  [88/247] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [89/247] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [90/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.185722ms GPU, 1.199399ms CPU, 0.41s total GPU, 0.44s total wall, 348x 
Pass: Batch: 1.190499ms GPU, 0.52s total GPU, 0.52s total wall, 439x
Run:  [91/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.049295ms GPU, 1.062796ms CPU, 0.36s total GPU, 0.39s total wall, 344x 
Pass: Batch: 1.053408ms GPU, 0.52s total GPU, 0.52s total wall, 494x
Run:  [92/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 2.220320ms GPU, 2.233879ms CPU, 0.77s total GPU, 0.80s total wall, 348x 
Pass: Batch: 2.224040ms GPU, 0.77s total GPU, 0.77s total wall, 348x
Run:  [93/247] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.047637ms GPU, 1.061164ms CPU, 0.56s total GPU, 0.60s total wall, 532x 
Pass: Batch: 1.052535ms GPU, 0.56s total GPU, 0.56s total wall, 532x
Run:  [94/247] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.949534ms GPU, 0.963091ms CPU, 0.38s total GPU, 0.41s total wall, 402x 
Pass: Batch: 0.950752ms GPU, 0.52s total GPU, 0.52s total wall, 548x
Run:  [95/247] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.881449ms GPU, 1.895021ms CPU, 0.65s total GPU, 0.68s total wall, 346x 
Pass: Batch: 1.885154ms GPU, 0.65s total GPU, 0.65s total wall, 346x
Run:  [96/247] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.775201ms GPU, 4.788762ms CPU, 1.43s total GPU, 1.46s total wall, 300x 
Pass: Batch: 4.770618ms GPU, 1.43s total GPU, 1.43s total wall, 300x
Run:  [97/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.098731ms GPU, 5.112194ms CPU, 1.97s total GPU, 2.00s total wall, 386x 
Pass: Batch: 5.096360ms GPU, 1.97s total GPU, 1.97s total wall, 386x
Run:  [98/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.098260ms GPU, 5.111835ms CPU, 2.19s total GPU, 2.23s total wall, 430x 
Pass: Batch: 5.095653ms GPU, 2.19s total GPU, 2.19s total wall, 430x
Run:  [99/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.622455ms GPU, 3.635934ms CPU, 1.21s total GPU, 1.24s total wall, 334x 
Pass: Batch: 3.619929ms GPU, 1.21s total GPU, 1.21s total wall, 334x
Run:  [100/247] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.607633ms GPU, 2.621068ms CPU, 0.79s total GPU, 0.82s total wall, 304x 
Pass: Batch: 2.604945ms GPU, 0.79s total GPU, 0.79s total wall, 304x
Run:  [101/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.769966ms GPU, 2.783342ms CPU, 1.14s total GPU, 1.17s total wall, 412x 
Pass: Batch: 2.753283ms GPU, 1.13s total GPU, 1.13s total wall, 412x
Run:  [102/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.200551ms GPU, 3.214032ms CPU, 1.09s total GPU, 1.11s total wall, 340x 
Pass: Batch: 3.197777ms GPU, 1.09s total GPU, 1.09s total wall, 340x
Run:  [103/247] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.184189ms GPU, 3.197720ms CPU, 1.01s total GPU, 1.03s total wall, 316x 
Pass: Batch: 3.181529ms GPU, 1.01s total GPU, 1.01s total wall, 316x
Run:  [104/247] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.183336ms GPU, 3.196842ms CPU, 1.03s total GPU, 1.06s total wall, 324x 
Pass: Batch: 3.180835ms GPU, 1.03s total GPU, 1.03s total wall, 324x
Run:  [105/247] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.328498ms GPU, 4.341912ms CPU, 1.71s total GPU, 1.74s total wall, 394x 
Pass: Batch: 4.325878ms GPU, 1.70s total GPU, 1.70s total wall, 394x
Run:  [106/247] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.029824ms GPU, 4.043355ms CPU, 1.31s total GPU, 1.34s total wall, 326x 
Pass: Batch: 4.027295ms GPU, 1.31s total GPU, 1.31s total wall, 326x
Run:  [107/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.858729ms GPU, 5.872300ms CPU, 1.93s total GPU, 1.96s total wall, 330x 
Pass: Batch: 5.856216ms GPU, 1.93s total GPU, 1.93s total wall, 330x
Run:  [108/247] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.446205ms GPU, 13.459930ms CPU, 5.94s total GPU, 5.98s total wall, 442x 
Pass: Batch: 13.443496ms GPU, 5.94s total GPU, 5.94s total wall, 442x
Run:  [109/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.171311ms GPU, 2.184655ms CPU, 0.83s total GPU, 0.85s total wall, 380x 
Pass: Batch: 2.169083ms GPU, 0.82s total GPU, 0.82s total wall, 380x
Run:  [110/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.399222ms GPU, 2.412717ms CPU, 1.22s total GPU, 1.26s total wall, 508x 
Pass: Batch: 2.396666ms GPU, 1.22s total GPU, 1.22s total wall, 508x
Run:  [111/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 1.606985ms GPU, 1.620424ms CPU, 0.53s total GPU, 0.56s total wall, 330x 
Pass: Batch: 1.604434ms GPU, 0.53s total GPU, 0.53s total wall, 330x
Run:  [112/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.354409ms GPU, 3.367807ms CPU, 1.39s total GPU, 1.42s total wall, 414x 
Pass: Batch: 3.351846ms GPU, 1.39s total GPU, 1.39s total wall, 414x
Run:  [113/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.440212ms GPU, 2.453645ms CPU, 1.53s total GPU, 1.58s total wall, 626x 
Pass: Batch: 2.437565ms GPU, 1.53s total GPU, 1.53s total wall, 626x
Run:  [114/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.956031ms GPU, 9.969680ms CPU, 3.44s total GPU, 3.47s total wall, 346x 
Pass: Batch: 9.954085ms GPU, 3.44s total GPU, 3.44s total wall, 346x
Run:  [115/247] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 4.916266ms GPU, 4.929753ms CPU, 1.65s total GPU, 1.67s total wall, 336x 
Pass: Batch: 4.914014ms GPU, 1.65s total GPU, 1.65s total wall, 336x
Run:  [116/247] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.236576ms GPU, 5.250502ms CPU, 1.91s total GPU, 1.93s total wall, 364x 
Pass: Batch: 5.233900ms GPU, 1.91s total GPU, 1.91s total wall, 364x
Run:  [117/247] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.236575ms GPU, 5.250055ms CPU, 1.59s total GPU, 1.61s total wall, 304x 
Pass: Batch: 5.233896ms GPU, 1.59s total GPU, 1.59s total wall, 304x
Run:  [118/247] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 8.657465ms GPU, 8.671011ms CPU, 2.65s total GPU, 2.67s total wall, 306x 
Pass: Batch: 8.655190ms GPU, 2.65s total GPU, 2.65s total wall, 306x
Run:  [119/247] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 2.751062ms GPU, 2.764536ms CPU, 0.89s total GPU, 0.91s total wall, 322x 
Pass: Batch: 2.748390ms GPU, 0.88s total GPU, 0.89s total wall, 322x
Run:  [120/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 2.914438ms GPU, 2.927928ms CPU, 0.91s total GPU, 0.93s total wall, 312x 
Pass: Batch: 2.912033ms GPU, 0.91s total GPU, 0.91s total wall, 312x
Run:  [121/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 3.686708ms GPU, 3.700138ms CPU, 1.52s total GPU, 1.55s total wall, 412x 
Pass: Batch: 3.683914ms GPU, 1.52s total GPU, 1.52s total wall, 412x
Run:  [122/247] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 3.352104ms GPU, 3.365697ms CPU, 1.54s total GPU, 1.57s total wall, 460x 
Pass: Batch: 3.349455ms GPU, 1.54s total GPU, 1.54s total wall, 460x
Run:  [123/247] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 3.351529ms GPU, 3.365042ms CPU, 1.03s total GPU, 1.05s total wall, 308x 
Pass: Batch: 3.348852ms GPU, 1.03s total GPU, 1.03s total wall, 308x
Run:  [124/247] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 5.446739ms GPU, 5.460230ms CPU, 1.85s total GPU, 1.88s total wall, 340x 
Pass: Batch: 5.443849ms GPU, 1.85s total GPU, 1.85s total wall, 340x
Run:  [125/247] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 4.792779ms GPU, 4.806204ms CPU, 1.58s total GPU, 1.60s total wall, 330x 
Pass: Batch: 4.789990ms GPU, 1.58s total GPU, 1.58s total wall, 330x
Run:  [126/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.024611ms GPU, 6.038215ms CPU, 1.87s total GPU, 1.89s total wall, 310x 
Pass: Batch: 6.021943ms GPU, 1.87s total GPU, 1.87s total wall, 310x
Run:  [127/247] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 13.613513ms GPU, 13.627153ms CPU, 5.58s total GPU, 5.61s total wall, 410x 
Pass: Batch: 13.610354ms GPU, 5.58s total GPU, 5.58s total wall, 410x
Run:  [128/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 2.338373ms GPU, 2.351858ms CPU, 0.91s total GPU, 0.93s total wall, 388x 
Pass: Batch: 2.335704ms GPU, 0.91s total GPU, 0.91s total wall, 388x
Run:  [129/247] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 2.561258ms GPU, 2.574699ms CPU, 0.82s total GPU, 0.84s total wall, 320x 
Pass: Batch: 2.558499ms GPU, 0.82s total GPU, 0.82s total wall, 320x
Run:  [130/247] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.457957ms GPU, 6.471558ms CPU, 2.22s total GPU, 2.24s total wall, 344x 
Pass: Batch: 6.455195ms GPU, 2.22s total GPU, 2.22s total wall, 344x
Run:  [131/247] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 3.516388ms GPU, 3.530394ms CPU, 1.17s total GPU, 1.20s total wall, 334x 
Pass: Batch: 3.513528ms GPU, 1.17s total GPU, 1.17s total wall, 334x
Run:  [132/247] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.204848ms GPU, 6.218395ms CPU, 2.89s total GPU, 2.92s total wall, 466x 
Pass: Batch: 6.202636ms GPU, 2.89s total GPU, 2.89s total wall, 466x
Run:  [133/247] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 10.122293ms GPU, 10.135869ms CPU, 3.32s total GPU, 3.34s total wall, 328x 
Pass: Batch: 10.119608ms GPU, 3.32s total GPU, 3.32s total wall, 328x
Run:  [134/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.276764ms GPU, 1.290287ms CPU, 0.68s total GPU, 0.72s total wall, 532x 
Pass: Batch: 1.298957ms GPU, 0.69s total GPU, 0.69s total wall, 532x
Run:  [135/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.288427ms GPU, 1.302018ms CPU, 0.47s total GPU, 0.50s total wall, 366x 
Pass: Batch: 1.293170ms GPU, 0.52s total GPU, 0.52s total wall, 404x
Run:  [136/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.307782ms GPU, 1.321452ms CPU, 0.48s total GPU, 0.51s total wall, 366x 
Pass: Batch: 1.312546ms GPU, 0.52s total GPU, 0.52s total wall, 397x
Run:  [137/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.267467ms GPU, 1.281079ms CPU, 0.44s total GPU, 0.47s total wall, 350x 
Pass: Batch: 1.272003ms GPU, 0.52s total GPU, 0.52s total wall, 409x
Run:  [138/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.093178ms GPU, 1.106623ms CPU, 0.38s total GPU, 0.41s total wall, 352x 
Pass: Batch: 1.094835ms GPU, 0.52s total GPU, 0.52s total wall, 476x
Run:  [139/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.102714ms GPU, 1.116033ms CPU, 0.40s total GPU, 0.43s total wall, 366x 
Pass: Batch: 1.104435ms GPU, 0.52s total GPU, 0.52s total wall, 471x
Run:  [140/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.126352ms GPU, 1.139884ms CPU, 0.39s total GPU, 0.41s total wall, 342x 
Pass: Batch: 1.129476ms GPU, 0.52s total GPU, 0.52s total wall, 462x
Run:  [141/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.119631ms GPU, 1.133031ms CPU, 0.42s total GPU, 0.45s total wall, 374x 
Pass: Batch: 1.122072ms GPU, 0.52s total GPU, 0.52s total wall, 464x
Run:  [142/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.116044ms GPU, 1.129557ms CPU, 0.40s total GPU, 0.42s total wall, 354x 
Pass: Batch: 1.118065ms GPU, 0.52s total GPU, 0.52s total wall, 465x
Run:  [143/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.732420ms GPU, 1.745986ms CPU, 0.56s total GPU, 0.59s total wall, 326x 
Pass: Batch: 1.737119ms GPU, 0.57s total GPU, 0.57s total wall, 326x
Run:  [144/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.793664ms GPU, 1.807207ms CPU, 0.57s total GPU, 0.60s total wall, 320x 
Pass: Batch: 1.798019ms GPU, 0.58s total GPU, 0.58s total wall, 320x
Run:  [145/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.540150ms GPU, 1.553432ms CPU, 0.53s total GPU, 0.55s total wall, 342x 
Pass: Batch: 1.544414ms GPU, 0.53s total GPU, 0.53s total wall, 342x
Run:  [146/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.254801ms GPU, 3.268302ms CPU, 1.27s total GPU, 1.30s total wall, 390x 
Pass: Batch: 3.261779ms GPU, 1.27s total GPU, 1.27s total wall, 390x
Run:  [147/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 0.934252ms GPU, 0.947769ms CPU, 0.33s total GPU, 0.36s total wall, 358x 
Pass: Batch: 0.936679ms GPU, 0.51s total GPU, 0.51s total wall, 546x
Run:  [148/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 0.825318ms GPU, 0.838662ms CPU, 0.27s total GPU, 0.30s total wall, 332x 
Pass: Batch: 0.828259ms GPU, 0.52s total GPU, 0.52s total wall, 625x
Run:  [149/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 0.906730ms GPU, 0.920063ms CPU, 0.36s total GPU, 0.39s total wall, 396x 
Pass: Batch: 0.911035ms GPU, 0.52s total GPU, 0.52s total wall, 570x
Run:  [150/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 0.909868ms GPU, 0.923527ms CPU, 0.41s total GPU, 0.44s total wall, 448x 
Pass: Batch: 0.913806ms GPU, 0.52s total GPU, 0.52s total wall, 571x
Run:  [151/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.436788ms GPU, 1.450305ms CPU, 0.48s total GPU, 0.51s total wall, 334x 
Pass: Batch: 1.441051ms GPU, 0.52s total GPU, 0.52s total wall, 362x
Run:  [152/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.339046ms GPU, 1.352757ms CPU, 0.41s total GPU, 0.44s total wall, 308x 
Pass: Batch: 1.343731ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [153/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.626268ms GPU, 1.639828ms CPU, 0.51s total GPU, 0.54s total wall, 316x 
Pass: Batch: 1.624571ms GPU, 0.52s total GPU, 0.52s total wall, 321x
Run:  [154/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.621838ms GPU, 1.635428ms CPU, 0.54s total GPU, 0.56s total wall, 332x 
Pass: Batch: 1.621646ms GPU, 0.54s total GPU, 0.54s total wall, 332x
Run:  [155/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.675950ms GPU, 1.689861ms CPU, 0.60s total GPU, 0.63s total wall, 358x 
Pass: Batch: 1.677000ms GPU, 0.60s total GPU, 0.60s total wall, 358x
Run:  [156/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.188388ms GPU, 2.201925ms CPU, 0.69s total GPU, 0.71s total wall, 316x 
Pass: Batch: 2.187915ms GPU, 0.69s total GPU, 0.69s total wall, 316x
Run:  [157/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.171342ms GPU, 1.184797ms CPU, 0.48s total GPU, 0.51s total wall, 412x 
Pass: Batch: 1.176170ms GPU, 0.52s total GPU, 0.52s total wall, 441x
Run:  [158/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.197770ms GPU, 1.211312ms CPU, 0.52s total GPU, 0.55s total wall, 438x 
Pass: Batch: 1.200818ms GPU, 0.53s total GPU, 0.53s total wall, 438x
Run:  [159/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.260940ms GPU, 2.274525ms CPU, 0.70s total GPU, 0.72s total wall, 310x 
Pass: Batch: 2.259116ms GPU, 0.70s total GPU, 0.70s total wall, 310x
Run:  [160/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.209365ms GPU, 3.222847ms CPU, 1.08s total GPU, 1.11s total wall, 338x 
Pass: Batch: 3.211618ms GPU, 1.09s total GPU, 1.09s total wall, 338x
Run:  [161/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.188445ms GPU, 3.201805ms CPU, 0.99s total GPU, 1.01s total wall, 310x 
Pass: Batch: 3.189162ms GPU, 0.99s total GPU, 0.99s total wall, 310x
Run:  [162/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.685439ms GPU, 3.698886ms CPU, 1.12s total GPU, 1.14s total wall, 304x 
Pass: Batch: 3.686356ms GPU, 1.12s total GPU, 1.12s total wall, 304x
Run:  [163/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.744268ms GPU, 2.757717ms CPU, 0.87s total GPU, 0.89s total wall, 316x 
Pass: Batch: 2.745234ms GPU, 0.87s total GPU, 0.87s total wall, 316x
Run:  [164/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.236853ms GPU, 3.250339ms CPU, 1.01s total GPU, 1.03s total wall, 312x 
Pass: Batch: 3.238702ms GPU, 1.01s total GPU, 1.01s total wall, 312x
Run:  [165/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.890944ms GPU, 6.904707ms CPU, 2.94s total GPU, 2.97s total wall, 426x 
Pass: Batch: 6.884282ms GPU, 2.93s total GPU, 2.93s total wall, 426x
Run:  [166/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.018194ms GPU, 1.031632ms CPU, 0.52s total GPU, 0.55s total wall, 510x 
Pass: Batch: 1.036786ms GPU, 0.53s total GPU, 0.53s total wall, 510x
Run:  [167/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 0.877677ms GPU, 0.891275ms CPU, 0.30s total GPU, 0.32s total wall, 342x 
Pass: Batch: 0.881563ms GPU, 0.52s total GPU, 0.52s total wall, 589x
Run:  [168/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.086178ms GPU, 2.099689ms CPU, 0.65s total GPU, 0.67s total wall, 312x 
Pass: Batch: 2.085094ms GPU, 0.65s total GPU, 0.65s total wall, 312x
Run:  [169/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.943523ms GPU, 1.956911ms CPU, 0.75s total GPU, 0.77s total wall, 384x 
Pass: Batch: 1.944637ms GPU, 0.75s total GPU, 0.75s total wall, 384x
Run:  [170/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 1.979362ms GPU, 1.992895ms CPU, 0.65s total GPU, 0.67s total wall, 326x 
Pass: Batch: 1.978622ms GPU, 0.65s total GPU, 0.65s total wall, 326x
Run:  [171/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.202749ms GPU, 5.216204ms CPU, 2.07s total GPU, 2.10s total wall, 398x 
Pass: Batch: 5.199682ms GPU, 2.07s total GPU, 2.07s total wall, 398x
Run:  [172/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.308432ms GPU, 1.321957ms CPU, 0.65s total GPU, 0.69s total wall, 496x 
Pass: Batch: 1.326786ms GPU, 0.66s total GPU, 0.66s total wall, 496x
Run:  [173/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.303626ms GPU, 1.317453ms CPU, 0.43s total GPU, 0.46s total wall, 332x 
Pass: Batch: 1.308367ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [174/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.330523ms GPU, 1.344126ms CPU, 0.50s total GPU, 0.53s total wall, 376x 
Pass: Batch: 1.335453ms GPU, 0.52s total GPU, 0.52s total wall, 391x
Run:  [175/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.285083ms GPU, 1.298586ms CPU, 0.43s total GPU, 0.45s total wall, 332x 
Pass: Batch: 1.289474ms GPU, 0.52s total GPU, 0.52s total wall, 405x
Run:  [176/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.110009ms GPU, 1.123606ms CPU, 0.40s total GPU, 0.42s total wall, 356x 
Pass: Batch: 1.113152ms GPU, 0.52s total GPU, 0.52s total wall, 467x
Run:  [177/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.116280ms GPU, 1.129930ms CPU, 0.38s total GPU, 0.41s total wall, 342x 
Pass: Batch: 1.118839ms GPU, 0.52s total GPU, 0.52s total wall, 464x
Run:  [178/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.144881ms GPU, 1.158429ms CPU, 0.43s total GPU, 0.46s total wall, 378x 
Pass: Batch: 1.149382ms GPU, 0.52s total GPU, 0.52s total wall, 453x
Run:  [179/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.119915ms GPU, 1.133415ms CPU, 0.39s total GPU, 0.42s total wall, 348x 
Pass: Batch: 1.123306ms GPU, 0.52s total GPU, 0.52s total wall, 462x
Run:  [180/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.121771ms GPU, 1.135288ms CPU, 0.39s total GPU, 0.42s total wall, 350x 
Pass: Batch: 1.125753ms GPU, 0.52s total GPU, 0.52s total wall, 462x
Run:  [181/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.747226ms GPU, 1.760668ms CPU, 0.60s total GPU, 0.62s total wall, 342x 
Pass: Batch: 1.751238ms GPU, 0.60s total GPU, 0.60s total wall, 342x
Run:  [182/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.798625ms GPU, 1.812252ms CPU, 0.59s total GPU, 0.62s total wall, 328x 
Pass: Batch: 1.802487ms GPU, 0.59s total GPU, 0.59s total wall, 328x
Run:  [183/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.552239ms GPU, 1.565832ms CPU, 0.53s total GPU, 0.56s total wall, 342x 
Pass: Batch: 1.556764ms GPU, 0.53s total GPU, 0.53s total wall, 342x
Run:  [184/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 3.297681ms GPU, 3.311151ms CPU, 1.06s total GPU, 1.09s total wall, 322x 
Pass: Batch: 3.301799ms GPU, 1.06s total GPU, 1.06s total wall, 322x
Run:  [185/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 0.941249ms GPU, 0.954761ms CPU, 0.37s total GPU, 0.40s total wall, 392x 
Pass: Batch: 0.945316ms GPU, 0.52s total GPU, 0.52s total wall, 550x
Run:  [186/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 0.831540ms GPU, 0.845132ms CPU, 0.33s total GPU, 0.36s total wall, 392x 
Pass: Batch: 0.836300ms GPU, 0.52s total GPU, 0.52s total wall, 621x
Run:  [187/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 0.912679ms GPU, 0.926156ms CPU, 0.37s total GPU, 0.40s total wall, 402x 
Pass: Batch: 0.917908ms GPU, 0.52s total GPU, 0.52s total wall, 567x
Run:  [188/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 0.917663ms GPU, 0.931331ms CPU, 0.33s total GPU, 0.36s total wall, 358x 
Pass: Batch: 0.920397ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [189/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.444136ms GPU, 1.457563ms CPU, 0.50s total GPU, 0.53s total wall, 346x 
Pass: Batch: 1.447967ms GPU, 0.52s total GPU, 0.52s total wall, 360x
Run:  [190/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Pure]
Pass: Cold: 1.350159ms GPU, 1.363635ms CPU, 0.46s total GPU, 0.48s total wall, 338x 
Pass: Batch: 1.354632ms GPU, 0.52s total GPU, 0.52s total wall, 385x
Run:  [191/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 1.636080ms GPU, 1.649474ms CPU, 0.53s total GPU, 0.55s total wall, 324x 
Pass: Batch: 1.635587ms GPU, 0.53s total GPU, 0.53s total wall, 324x
Run:  [192/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 1.633330ms GPU, 1.646708ms CPU, 0.54s total GPU, 0.56s total wall, 328x 
Pass: Batch: 1.633033ms GPU, 0.54s total GPU, 0.54s total wall, 328x
Run:  [193/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 1.683799ms GPU, 1.697215ms CPU, 0.56s total GPU, 0.59s total wall, 334x 
Pass: Batch: 1.684823ms GPU, 0.56s total GPU, 0.56s total wall, 334x
Run:  [194/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 2.551832ms GPU, 2.565379ms CPU, 0.84s total GPU, 0.86s total wall, 328x 
Pass: Batch: 2.550781ms GPU, 0.84s total GPU, 0.84s total wall, 328x
Run:  [195/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 1.175100ms GPU, 1.188765ms CPU, 0.45s total GPU, 0.48s total wall, 386x 
Pass: Batch: 1.180089ms GPU, 0.52s total GPU, 0.52s total wall, 441x
Run:  [196/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 1.197253ms GPU, 1.210674ms CPU, 0.36s total GPU, 0.38s total wall, 302x 
Pass: Batch: 1.200223ms GPU, 0.52s total GPU, 0.52s total wall, 433x
Run:  [197/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 2.273051ms GPU, 2.286433ms CPU, 0.70s total GPU, 0.73s total wall, 310x 
Pass: Batch: 2.271384ms GPU, 0.70s total GPU, 0.70s total wall, 310x
Run:  [198/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 3.218377ms GPU, 3.231879ms CPU, 1.08s total GPU, 1.10s total wall, 336x 
Pass: Batch: 3.219148ms GPU, 1.08s total GPU, 1.08s total wall, 336x
Run:  [199/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 3.196461ms GPU, 3.210040ms CPU, 1.02s total GPU, 1.05s total wall, 320x 
Pass: Batch: 3.196928ms GPU, 1.02s total GPU, 1.02s total wall, 320x
Run:  [200/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 3.697459ms GPU, 3.711013ms CPU, 1.18s total GPU, 1.21s total wall, 320x 
Pass: Batch: 3.701782ms GPU, 1.18s total GPU, 1.18s total wall, 320x
Run:  [201/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 2.757325ms GPU, 2.771166ms CPU, 0.90s total GPU, 0.92s total wall, 326x 
Pass: Batch: 2.757459ms GPU, 0.90s total GPU, 0.90s total wall, 326x
Run:  [202/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 3.235230ms GPU, 3.248749ms CPU, 1.35s total GPU, 1.37s total wall, 416x 
Pass: Batch: 3.236118ms GPU, 1.35s total GPU, 1.35s total wall, 416x
Run:  [203/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 6.961889ms GPU, 6.975264ms CPU, 2.98s total GPU, 3.01s total wall, 428x 
Pass: Batch: 6.941955ms GPU, 2.97s total GPU, 2.97s total wall, 428x
Run:  [204/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 1.021538ms GPU, 1.035066ms CPU, 0.50s total GPU, 0.53s total wall, 490x 
Pass: Batch: 1.040359ms GPU, 0.52s total GPU, 0.52s total wall, 501x
Run:  [205/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 0.882895ms GPU, 0.896577ms CPU, 0.25s total GPU, 0.27s total wall, 282x 
Pass: Batch: 0.886746ms GPU, 0.52s total GPU, 0.52s total wall, 588x
Run:  [206/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 2.088870ms GPU, 2.102333ms CPU, 0.67s total GPU, 0.69s total wall, 320x 
Pass: Batch: 2.087341ms GPU, 0.67s total GPU, 0.67s total wall, 320x
Run:  [207/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 1.956355ms GPU, 1.969768ms CPU, 0.77s total GPU, 0.80s total wall, 394x 
Pass: Batch: 1.957119ms GPU, 0.77s total GPU, 0.77s total wall, 394x
Run:  [208/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 1.985413ms GPU, 1.999001ms CPU, 0.63s total GPU, 0.65s total wall, 318x 
Pass: Batch: 1.984551ms GPU, 0.63s total GPU, 0.63s total wall, 318x
Run:  [209/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Pure]
Pass: Cold: 5.201554ms GPU, 5.214993ms CPU, 2.23s total GPU, 2.26s total wall, 428x 
Pass: Batch: 5.198573ms GPU, 2.22s total GPU, 2.23s total wall, 428x
Run:  [210/247] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.166944ms GPU, 1.180513ms CPU, 0.63s total GPU, 0.67s total wall, 542x 
Pass: Batch: 1.183719ms GPU, 0.64s total GPU, 0.64s total wall, 542x
Run:  [211/247] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.169675ms GPU, 1.183113ms CPU, 0.36s total GPU, 0.38s total wall, 304x 
Pass: Batch: 1.174653ms GPU, 0.52s total GPU, 0.52s total wall, 444x
Run:  [212/247] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.221316ms GPU, 1.234898ms CPU, 0.41s total GPU, 0.44s total wall, 336x 
Pass: Batch: 1.226514ms GPU, 0.52s total GPU, 0.52s total wall, 426x
Run:  [213/247] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.309550ms GPU, 1.322837ms CPU, 0.44s total GPU, 0.47s total wall, 338x 
Pass: Batch: 1.314050ms GPU, 0.52s total GPU, 0.52s total wall, 397x
Run:  [214/247] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.221593ms GPU, 1.234969ms CPU, 0.45s total GPU, 0.48s total wall, 368x 
Pass: Batch: 1.225869ms GPU, 0.52s total GPU, 0.52s total wall, 421x
Run:  [215/247] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.218989ms GPU, 1.232375ms CPU, 0.41s total GPU, 0.43s total wall, 334x 
Pass: Batch: 1.222178ms GPU, 0.52s total GPU, 0.52s total wall, 424x
Run:  [216/247] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.242242ms GPU, 1.255827ms CPU, 0.65s total GPU, 0.69s total wall, 520x 
Pass: Batch: 1.247116ms GPU, 0.65s total GPU, 0.65s total wall, 520x
Run:  [217/247] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.928674ms GPU, 0.942309ms CPU, 0.37s total GPU, 0.40s total wall, 394x 
Pass: Batch: 0.934061ms GPU, 0.52s total GPU, 0.52s total wall, 556x
Run:  [218/247] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.926168ms GPU, 0.939615ms CPU, 0.36s total GPU, 0.39s total wall, 390x 
Pass: Batch: 0.931055ms GPU, 0.52s total GPU, 0.52s total wall, 558x
Run:  [219/247] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.540028ms GPU, 1.553420ms CPU, 0.51s total GPU, 0.53s total wall, 330x 
Pass: Batch: 1.545104ms GPU, 0.52s total GPU, 0.52s total wall, 338x
Run:  [220/247] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.629995ms GPU, 1.643492ms CPU, 0.50s total GPU, 0.53s total wall, 308x 
Pass: Batch: 1.634550ms GPU, 0.52s total GPU, 0.52s total wall, 320x
Run:  [221/247] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.377586ms GPU, 1.390942ms CPU, 0.47s total GPU, 0.50s total wall, 342x 
Pass: Batch: 1.382028ms GPU, 0.52s total GPU, 0.52s total wall, 377x
Run:  [222/247] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.737032ms GPU, 3.750574ms CPU, 1.42s total GPU, 1.45s total wall, 380x 
Pass: Batch: 3.739796ms GPU, 1.42s total GPU, 1.42s total wall, 380x
Run:  [223/247] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.796258ms GPU, 0.809743ms CPU, 0.31s total GPU, 0.34s total wall, 388x 
Pass: Batch: 0.801611ms GPU, 0.52s total GPU, 0.52s total wall, 649x
Run:  [224/247] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.785471ms GPU, 0.799105ms CPU, 0.30s total GPU, 0.33s total wall, 378x 
Pass: Batch: 0.788402ms GPU, 0.52s total GPU, 0.52s total wall, 657x
Run:  [225/247] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.715599ms GPU, 0.729035ms CPU, 0.31s total GPU, 0.35s total wall, 436x 
Pass: Batch: 0.721409ms GPU, 0.52s total GPU, 0.52s total wall, 725x
Run:  [226/247] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.726015ms GPU, 0.739458ms CPU, 0.30s total GPU, 0.33s total wall, 416x 
Pass: Batch: 0.731733ms GPU, 0.52s total GPU, 0.52s total wall, 712x
Run:  [227/247] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.259223ms GPU, 1.272965ms CPU, 0.38s total GPU, 0.40s total wall, 302x 
Pass: Batch: 1.264073ms GPU, 0.52s total GPU, 0.52s total wall, 412x
Run:  [228/247] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.446780ms GPU, 1.460327ms CPU, 0.48s total GPU, 0.51s total wall, 332x 
Pass: Batch: 1.451352ms GPU, 0.52s total GPU, 0.52s total wall, 360x
Run:  [229/247] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.391573ms GPU, 1.404898ms CPU, 0.59s total GPU, 0.62s total wall, 424x 
Pass: Batch: 1.391519ms GPU, 0.59s total GPU, 0.59s total wall, 424x
Run:  [230/247] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.378308ms GPU, 1.391770ms CPU, 0.49s total GPU, 0.51s total wall, 354x 
Pass: Batch: 1.377196ms GPU, 0.52s total GPU, 0.52s total wall, 378x
Run:  [231/247] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.437847ms GPU, 1.451417ms CPU, 0.49s total GPU, 0.51s total wall, 338x 
Pass: Batch: 1.437201ms GPU, 0.52s total GPU, 0.52s total wall, 364x
Run:  [232/247] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.938641ms GPU, 1.952136ms CPU, 0.61s total GPU, 0.63s total wall, 314x 
Pass: Batch: 1.937832ms GPU, 0.61s total GPU, 0.61s total wall, 314x
Run:  [233/247] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.362296ms GPU, 1.375707ms CPU, 0.74s total GPU, 0.77s total wall, 540x 
Pass: Batch: 1.365439ms GPU, 0.74s total GPU, 0.74s total wall, 540x
Run:  [234/247] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.362520ms GPU, 1.375974ms CPU, 0.42s total GPU, 0.44s total wall, 310x 
Pass: Batch: 1.364540ms GPU, 0.52s total GPU, 0.52s total wall, 383x
Run:  [235/247] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.297013ms GPU, 2.310757ms CPU, 0.74s total GPU, 0.77s total wall, 324x 
Pass: Batch: 2.295438ms GPU, 0.74s total GPU, 0.74s total wall, 324x
Run:  [236/247] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.024103ms GPU, 3.037698ms CPU, 0.99s total GPU, 1.01s total wall, 328x 
Pass: Batch: 3.023566ms GPU, 0.99s total GPU, 0.99s total wall, 328x
Run:  [237/247] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.967191ms GPU, 2.980548ms CPU, 0.94s total GPU, 0.97s total wall, 318x 
Pass: Batch: 2.966274ms GPU, 0.94s total GPU, 0.94s total wall, 318x
Run:  [238/247] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.549036ms GPU, 3.562548ms CPU, 1.13s total GPU, 1.15s total wall, 318x 
Pass: Batch: 3.551216ms GPU, 1.13s total GPU, 1.13s total wall, 318x
Run:  [239/247] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.487867ms GPU, 2.501288ms CPU, 0.78s total GPU, 0.80s total wall, 314x 
Pass: Batch: 2.487381ms GPU, 0.78s total GPU, 0.78s total wall, 314x
Run:  [240/247] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.963057ms GPU, 2.976646ms CPU, 0.94s total GPU, 0.96s total wall, 316x 
Pass: Batch: 2.963858ms GPU, 0.94s total GPU, 0.94s total wall, 316x
Run:  [241/247] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.652704ms GPU, 5.666220ms CPU, 1.81s total GPU, 1.83s total wall, 320x 
Pass: Batch: 5.651085ms GPU, 1.81s total GPU, 1.81s total wall, 320x
Run:  [242/247] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.868446ms GPU, 0.881928ms CPU, 0.52s total GPU, 0.56s total wall, 602x 
Pass: Batch: 0.881445ms GPU, 0.53s total GPU, 0.53s total wall, 602x
Run:  [243/247] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.803701ms GPU, 0.817155ms CPU, 0.25s total GPU, 0.27s total wall, 306x 
Pass: Batch: 0.807258ms GPU, 0.52s total GPU, 0.52s total wall, 642x
Run:  [244/247] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.836103ms GPU, 1.849508ms CPU, 0.59s total GPU, 0.61s total wall, 320x 
Pass: Batch: 1.834045ms GPU, 0.59s total GPU, 0.59s total wall, 320x
Run:  [245/247] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.663455ms GPU, 1.676852ms CPU, 0.51s total GPU, 0.53s total wall, 304x 
Pass: Batch: 1.662666ms GPU, 0.52s total GPU, 0.52s total wall, 314x
Run:  [246/247] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.588294ms GPU, 1.601782ms CPU, 0.55s total GPU, 0.58s total wall, 348x 
Pass: Batch: 1.588674ms GPU, 0.55s total GPU, 0.55s total wall, 348x
Run:  [247/247] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.736891ms GPU, 4.750472ms CPU, 1.47s total GPU, 1.49s total wall, 310x 
Pass: Batch: 4.738544ms GPU, 1.47s total GPU, 1.47s total wall, 310x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|
|           Native_FP64 | 1069547520 |     26x |   1.323 ms | 0.14% |   1.309 ms | 0.04% | 817.179G |    401x |   1.306 ms |
|              DF64_48b | 1069547520 |    846x | 437.541 us | 1.15% | 423.591 us | 1.24% |   2.525T |   1204x | 438.223 us |
|      CCCL_fp32mp2_mid | 1069547520 |    368x | 255.116 us | 2.30% | 240.804 us | 2.38% |   4.442T |   2183x | 239.815 us |
|              TF72_72b | 1069547520 |    414x | 988.380 us | 4.40% | 971.176 us | 0.73% |   1.101T |    531x | 977.272 us |
|             uFP64_61b | 1069547520 |    654x | 500.295 us | 1.11% | 486.585 us | 1.09% |   2.198T |   1060x | 496.521 us |
|        uFP64_DualPipe | 1069547520 |    330x | 397.229 us | 0.31% | 383.011 us | 0.10% |   2.792T |   1363x | 390.238 us |
|           uFP64_Exact | 1069547520 |    306x | 894.743 us | 0.32% | 880.407 us | 0.10% |   1.215T |    589x | 886.680 us |
|      uFP64_Exact_Pure | 1069547520 |    352x | 896.487 us | 0.14% | 882.852 us | 0.10% |   1.211T |    588x | 889.194 us |
|             SoftFloat | 1069547520 |    338x |   2.177 ms | 0.20% |   2.163 ms | 0.19% | 494.390G |    338x |   2.164 ms |
|          Mesa_float64 | 1069547520 |    442x |   2.200 ms | 0.49% |   2.186 ms | 0.30% | 489.216G |    442x |   2.185 ms |
|  uFP64_Exact_DualPipe |  802160640 |    528x | 456.234 us | 0.56% | 442.733 us | 0.53% |   1.812T |   1169x | 452.327 us |
|             BFP64_58b | 1069547520 |     10x |  54.102 us | 0.69% |  40.960 us | 0.00% |  26.112T |  12584x |  39.923 us |
|      CCCL_fp64emu_mid | 1069547520 |    372x |   1.157 ms | 0.14% |   1.144 ms | 0.11% | 935.212G |    453x |   1.151 ms |
|     CCCL_fp64emu_high | 1069547520 |    436x |   2.021 ms | 0.14% |   2.008 ms | 0.13% | 532.759G |    436x |   2.014 ms |
|  CCCL_fp64emu_unp_mid | 1069547520 |    356x | 939.700 us | 0.13% | 926.021 us | 0.09% |   1.155T |    562x | 932.283 us |
| CCCL_fp64emu_unp_high | 1069547520 |    328x |   1.324 ms | 0.14% |   1.310 ms | 0.10% | 816.218G |    396x |   1.317 ms |

## bench_mul

### [0] NVIDIA GeForce RTX 5090

|        Method         |    Ops     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|
|           Native_FP64 | 1069547520 |    312x |   1.325 ms | 0.48% |   1.312 ms | 0.49% | 815.501G |    401x |   1.306 ms |
|              DF64_48b | 1069547520 |    474x | 171.213 us | 0.69% | 157.783 us | 0.36% |   6.779T |   3241x | 161.356 us |
|      CCCL_fp32mp2_mid | 1069547520 |    176x | 191.404 us | 0.39% | 178.303 us | 0.27% |   5.998T |   2893x | 180.383 us |
|              TF72_72b | 1069547520 |    420x |   1.119 ms | 0.24% |   1.106 ms | 0.20% | 967.309G |    473x |   1.111 ms |
|         TF64_Anchored | 1069547520 |     10x | 560.817 us | 0.18% | 546.816 us | 0.00% |   1.956T |    940x | 542.729 us |
|         TF64_DualPipe |  701890560 |    386x | 294.612 us | 1.85% | 281.001 us | 1.74% |   2.498T |   1863x | 287.677 us |
|             uFP64_61b | 1069547520 |    352x | 376.619 us | 1.28% | 362.681 us | 1.31% |   2.949T |   1431x | 368.001 us |
|        uFP64_DualPipe | 1069547520 |     22x | 365.670 us | 0.26% | 352.349 us | 0.12% |   3.035T |   1477x | 351.039 us |
|           uFP64_Exact | 1069547520 |    328x | 804.057 us | 0.13% | 790.527 us | 0.08% |   1.353T |    658x | 796.280 us |
|      uFP64_Exact_Pure | 1069547520 |    472x | 806.737 us | 0.15% | 793.219 us | 0.12% |   1.348T |    654x | 799.040 us |
|             SoftFloat | 1069547520 |    364x |   1.987 ms | 0.10% |   1.973 ms | 0.08% | 542.052G |    364x |   1.977 ms |
|          Mesa_float64 | 1069547520 |    326x |   2.058 ms | 0.25% |   2.044 ms | 0.24% | 523.237G |    326x |   2.045 ms |
|  uFP64_Exact_DualPipe |  802160640 |    394x | 408.052 us | 0.30% | 394.521 us | 0.25% |   2.033T |   1316x | 401.823 us |
|             BFP64_58b | 1069547520 |    176x | 331.746 us | 0.54% | 317.970 us | 0.31% |   3.364T |   1615x | 322.768 us |
|        BFP64_DualPipe | 1604321280 |     22x | 398.709 us | 0.30% | 385.116 us | 0.11% |   4.166T |   1348x | 380.766 us |
|      CCCL_fp64emu_mid | 1069547520 |    338x | 791.306 us | 0.24% | 777.707 us | 0.18% |   1.375T |    664x | 782.654 us |
|     CCCL_fp64emu_high | 1069547520 |    306x |   1.924 ms | 0.09% |   1.910 ms | 0.07% | 559.943G |    306x |   1.915 ms |
|  CCCL_fp64emu_unp_mid | 1069547520 |     58x | 475.300 us | 0.27% | 460.836 us | 0.06% |   2.321T |   1124x | 462.353 us |
| CCCL_fp64emu_unp_high | 1069547520 |    496x | 910.624 us | 0.19% | 897.133 us | 0.13% |   1.192T |    577x | 904.444 us |

## bench_fma

### [0] NVIDIA GeForce RTX 5090

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|
|               Native_FP64 | 1069547520 |    324x |   1.326 ms | 0.50% |   1.312 ms | 0.50% | 815.080G |    401x |   1.307 ms |
|          DF64_Kouya26_48b | 1069547520 |    916x | 381.450 us | 1.17% | 367.957 us | 1.16% |   2.907T |   1382x | 380.710 us |
|              DF64_Opt_48b | 1069547520 |    458x | 362.241 us | 2.01% | 348.772 us | 2.08% |   3.067T |   1486x | 353.487 us |
|             DF64_Lazy_48b | 1069547520 |    458x | 228.233 us | 1.32% | 214.821 us | 1.39% |   4.979T |   2430x | 219.009 us |
|          CCCL_fp32mp2_mid | 1069547520 |    498x | 343.006 us | 2.45% | 329.354 us | 2.46% |   3.247T |   1576x | 332.730 us |
|          CCCL_fp32mp2_low | 1069547520 |    370x | 307.224 us | 1.11% | 293.582 us | 0.55% |   3.643T |   1766x | 300.383 us |
|          TF72_Kouya26_72b | 1069547520 |    380x |   1.631 ms | 0.30% |   1.617 ms | 0.28% | 661.316G |    380x |   1.631 ms |
|                 uFP64_61b | 1069547520 |    592x | 876.573 us | 1.76% | 863.134 us | 1.79% |   1.239T |    599x | 874.392 us |
|            uFP64_DualPipe | 1336934400 |    360x | 754.251 us | 0.17% | 740.669 us | 0.13% |   1.805T |    702x | 747.170 us |
|               uFP64_Exact | 1069547520 |    340x |   1.291 ms | 0.10% |   1.278 ms | 0.09% | 836.881G |    408x |   1.285 ms |
|          uFP64_Exact_Pure | 1069547520 |    334x |   1.282 ms | 0.12% |   1.268 ms | 0.09% | 843.210G |    412x |   1.275 ms |
|                 SoftFloat | 1069547520 |    332x |   3.557 ms | 0.17% |   3.544 ms | 0.16% | 301.802G |    332x |   3.545 ms |
|      uFP64_Exact_DualPipe | 1069547520 |    420x | 746.020 us | 0.30% | 732.398 us | 0.28% |   1.460T |    706x | 740.513 us |
|        BFP64_SplitAcc_58b | 1069547520 |     42x | 254.876 us | 0.34% | 241.762 us | 0.18% |   4.424T |   2146x | 238.691 us |
|            BFP64_DualPipe | 2406481920 |     10x | 504.809 us | 0.20% | 491.520 us | 0.00% |   4.896T |   1059x | 491.272 us |
|            TC_FP64_MMA_S8 | 1069547520 |    100x | 159.655 us | 0.81% | 145.163 us | 0.46% |   7.368T |   3638x | 140.937 us |
|             Ozaki2_CRT_S8 | 4278190080 |     10x | 157.308 us | 0.79% | 143.360 us | 0.00% |  29.842T |   3621x | 142.220 us |
|           Ozaki2_DualPipe | 2197585920 |     10x |  89.114 us | 0.92% |  75.776 us | 0.00% |  29.001T |  20532x |  72.657 us |
|     TriPipe_TC_BFP_Native | 2673868800 |     52x | 429.835 us | 0.29% | 415.942 us | 0.15% |   6.428T |   1250x | 410.938 us |
|      CCCL_fp64emu_mid_mad | 1069547520 |    342x |   2.454 ms | 0.49% |   2.441 ms | 0.49% | 438.229G |    342x |   2.452 ms |
|     CCCL_fp64emu_high_fma | 1069547520 |    374x |   4.290 ms | 0.06% |   4.276 ms | 0.05% | 250.128G |    374x |   4.282 ms |
|  CCCL_fp64emu_unp_mid_mad | 1069547520 |    372x |   1.370 ms | 0.10% |   1.356 ms | 0.10% | 788.626G |    385x |   1.363 ms |
|  CCCL_fp64emu_unp_mid_fma | 1069547520 |    330x |   3.241 ms | 0.07% |   3.227 ms | 0.05% | 331.441G |    330x |   3.231 ms |
| CCCL_fp64emu_unp_high_fma | 1069547520 |    542x |   3.238 ms | 0.06% |   3.225 ms | 0.05% | 331.656G |    542x |   3.229 ms |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 5090

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   div |          Native_FP64 | 267386880 |    302x |   2.460 ms | 0.38% |   2.447 ms | 0.38% | 109.284G |    302x |   2.441 ms |
|  sqrt |          Native_FP64 | 267386880 |    374x |   2.466 ms | 0.05% |   2.453 ms | 0.03% | 109.004G |    374x |   2.450 ms |
| rsqrt |          Native_FP64 | 267386880 |     10x |   1.597 ms | 0.08% |   1.583 ms | 0.00% | 168.900G |    332x |   1.580 ms |
|   div |         DF64_Opt_48b | 267386880 |    320x | 103.683 us | 1.01% |  90.127 us | 0.13% |   2.967T |   5665x |  96.288 us |
|   div |     CCCL_fp32mp2_mid | 267386880 |     26x | 112.307 us | 1.38% |  98.462 us | 0.57% |   2.716T |  15105x |  98.142 us |
|  sqrt |     CCCL_fp32mp2_mid | 267386880 |    410x | 107.847 us | 3.94% |  94.332 us | 4.63% |   2.835T |   5738x |  92.195 us |
| rsqrt |     CCCL_fp32mp2_mid | 267386880 |     10x |  99.886 us | 1.02% |  86.016 us | 0.00% |   3.109T |   5867x |  87.827 us |
|   div |      uFP64_Cubic_60b | 267386880 |    344x | 376.786 us | 0.44% | 363.263 us | 0.28% | 736.070G |   1424x | 369.450 us |
|  sqrt |      uFP64_Cubic_60b | 267386880 |    566x | 266.572 us | 0.57% | 253.071 us | 0.42% |   1.057T |   2038x | 258.345 us |
| rsqrt |      uFP64_Cubic_60b | 267386880 |    646x | 260.536 us | 0.60% | 246.979 us | 0.41% |   1.083T |   2090x | 252.078 us |
|   div |       uFP64_DualPipe | 150405120 |    316x | 206.269 us | 0.53% | 192.494 us | 0.16% | 781.351G |   2689x | 198.761 us |
|   div |          uFP64_Exact | 267386880 |    302x | 509.739 us | 0.25% | 496.144 us | 0.18% | 538.930G |   1046x | 502.386 us |
|  sqrt |          uFP64_Exact | 267386880 |    274x | 365.991 us | 0.33% | 352.389 us | 0.14% | 758.784G |   1445x | 358.550 us |
| rsqrt |          uFP64_Exact | 267386880 |    156x | 271.739 us | 0.52% | 258.314 us | 0.28% |   1.035T |   1995x | 263.007 us |
|   div |     uFP64_Exact_Pure | 267386880 |    132x | 511.830 us | 0.27% | 497.983 us | 0.16% | 536.940G |   1045x | 504.378 us |
|  sqrt |     uFP64_Exact_Pure | 267386880 |    160x | 366.454 us | 0.37% | 352.536 us | 0.21% | 758.466G |   1471x | 358.543 us |
| rsqrt |     uFP64_Exact_Pure | 267386880 |    186x | 272.356 us | 0.65% | 258.369 us | 0.30% |   1.035T |   1995x | 262.916 us |
|   div |            SoftFloat | 267386880 |    394x |   1.107 ms | 0.31% |   1.093 ms | 0.29% | 244.614G |    474x |   1.094 ms |
|  sqrt |            SoftFloat | 267386880 |    384x | 806.945 us | 0.25% | 793.333 us | 0.21% | 337.042G |    651x | 798.358 us |
|  sqrt |         Mesa_float64 | 267386880 |    380x |   1.441 ms | 1.27% |   1.427 ms | 1.29% | 187.373G |    380x |   1.447 ms |
|   div | uFP64_Exact_DualPipe | 158760960 |    300x | 285.946 us | 0.36% | 272.391 us | 0.08% | 582.841G |   1894x | 279.533 us |
|   div |    CCCL_fp64emu_high | 267386880 |    348x |   1.199 ms | 0.18% |   1.186 ms | 0.15% | 225.506G |    439x |   1.190 ms |
|  sqrt |    CCCL_fp64emu_high | 267386880 |    344x |   1.063 ms | 0.23% |   1.049 ms | 0.20% | 254.825G |    494x |   1.053 ms |
| rsqrt |    CCCL_fp64emu_high | 267386880 |    348x |   2.234 ms | 0.11% |   2.220 ms | 0.10% | 120.427G |    348x |   2.224 ms |
|   div | CCCL_fp64emu_unp_mid | 267386880 |    532x |   1.061 ms | 0.18% |   1.048 ms | 0.16% | 255.229G |    532x |   1.053 ms |
|  sqrt | CCCL_fp64emu_unp_mid | 267386880 |    402x | 963.091 us | 0.22% | 949.534 us | 0.16% | 281.598G |    548x | 950.752 us |
| rsqrt | CCCL_fp64emu_unp_mid | 267386880 |    346x |   1.895 ms | 0.16% |   1.881 ms | 0.14% | 142.118G |    346x |   1.885 ms |

## bench_math

### [0] NVIDIA GeForce RTX 5090

|  Op   | Domain |      Method      |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|--------|------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   log | Narrow |      Native_FP64 | 133693440 |    300x |   4.789 ms | 0.24% |   4.775 ms | 0.24% |  27.997G |    300x |   4.771 ms |
|  log2 | Narrow |      Native_FP64 | 133693440 |    386x |   5.112 ms | 0.03% |   5.099 ms | 0.02% |  26.221G |    386x |   5.096 ms |
| log10 | Narrow |      Native_FP64 | 133693440 |    430x |   5.112 ms | 0.02% |   5.098 ms | 0.02% |  26.223G |    430x |   5.096 ms |
| log1p | Narrow |      Native_FP64 | 133693440 |    334x |   3.636 ms | 0.04% |   3.622 ms | 0.02% |  36.907G |    334x |   3.620 ms |
|   exp | Narrow |      Native_FP64 | 133693440 |    304x |   2.621 ms | 0.05% |   2.608 ms | 0.03% |  51.270G |    304x |   2.605 ms |
|  exp2 | Narrow |      Native_FP64 | 133693440 |    412x |   2.783 ms | 0.04% |   2.770 ms | 0.03% |  48.265G |    412x |   2.753 ms |
| expm1 | Narrow |      Native_FP64 | 133693440 |    340x |   3.214 ms | 0.04% |   3.201 ms | 0.02% |  41.772G |    340x |   3.198 ms |
|   sin | Narrow |      Native_FP64 | 133693440 |    316x |   3.198 ms | 0.05% |   3.184 ms | 0.03% |  41.987G |    316x |   3.182 ms |
|   cos | Narrow |      Native_FP64 | 133693440 |    324x |   3.197 ms | 0.04% |   3.183 ms | 0.03% |  41.998G |    324x |   3.181 ms |
|   tan | Narrow |      Native_FP64 | 133693440 |    394x |   4.342 ms | 0.03% |   4.328 ms | 0.02% |  30.887G |    394x |   4.326 ms |
|  atan | Narrow |      Native_FP64 | 133693440 |    326x |   4.043 ms | 0.03% |   4.030 ms | 0.02% |  33.176G |    326x |   4.027 ms |
| atan2 | Narrow |      Native_FP64 | 133693440 |    330x |   5.872 ms | 0.02% |   5.859 ms | 0.02% |  22.820G |    330x |   5.856 ms |
|   pow | Narrow |      Native_FP64 | 133693440 |    442x |  13.460 ms | 0.01% |  13.446 ms | 0.01% |   9.943G |    442x |  13.443 ms |
|  cbrt | Narrow |      Native_FP64 | 133693440 |    380x |   2.185 ms | 0.04% |   2.171 ms | 0.03% |  61.573G |    380x |   2.169 ms |
| hypot | Narrow |      Native_FP64 | 133693440 |    508x |   2.413 ms | 0.05% |   2.399 ms | 0.04% |  55.724G |    508x |   2.397 ms |
|  sinh | Narrow |      Native_FP64 | 133693440 |    330x |   1.620 ms | 0.09% |   1.607 ms | 0.06% |  83.195G |    330x |   1.604 ms |
|  cosh | Narrow |      Native_FP64 | 133693440 |    414x |   3.368 ms | 0.03% |   3.354 ms | 0.02% |  39.856G |    414x |   3.352 ms |
|  tanh | Narrow |      Native_FP64 | 133693440 |    626x |   2.454 ms | 0.05% |   2.440 ms | 0.03% |  54.788G |    626x |   2.438 ms |
|  erfc | Narrow |      Native_FP64 | 133693440 |    346x |   9.970 ms | 0.01% |   9.956 ms | 0.01% |  13.428G |    346x |   9.954 ms |
|   log |   Wide |      Native_FP64 | 133693440 |    336x |   4.930 ms | 0.03% |   4.916 ms | 0.02% |  27.194G |    336x |   4.914 ms |
|  log2 |   Wide |      Native_FP64 | 133693440 |    364x |   5.251 ms | 0.14% |   5.237 ms | 0.02% |  25.531G |    364x |   5.234 ms |
| log10 |   Wide |      Native_FP64 | 133693440 |    304x |   5.250 ms | 0.03% |   5.237 ms | 0.02% |  25.531G |    304x |   5.234 ms |
| log1p |   Wide |      Native_FP64 | 133693440 |    306x |   8.671 ms | 0.02% |   8.657 ms | 0.01% |  15.443G |    306x |   8.655 ms |
|   exp |   Wide |      Native_FP64 | 133693440 |    322x |   2.765 ms | 0.05% |   2.751 ms | 0.03% |  48.597G |    322x |   2.748 ms |
|  exp2 |   Wide |      Native_FP64 | 133693440 |    312x |   2.928 ms | 0.04% |   2.914 ms | 0.02% |  45.873G |    312x |   2.912 ms |
| expm1 |   Wide |      Native_FP64 | 133693440 |    412x |   3.700 ms | 0.04% |   3.687 ms | 0.02% |  36.264G |    412x |   3.684 ms |
|   sin |   Wide |      Native_FP64 | 133693440 |    460x |   3.366 ms | 0.05% |   3.352 ms | 0.04% |  39.883G |    460x |   3.349 ms |
|   cos |   Wide |      Native_FP64 | 133693440 |    308x |   3.365 ms | 0.05% |   3.352 ms | 0.04% |  39.890G |    308x |   3.349 ms |
|   tan |   Wide |      Native_FP64 | 133693440 |    340x |   5.460 ms | 0.02% |   5.447 ms | 0.01% |  24.546G |    340x |   5.444 ms |
|  atan |   Wide |      Native_FP64 | 133693440 |    330x |   4.806 ms | 0.03% |   4.793 ms | 0.02% |  27.895G |    330x |   4.790 ms |
| atan2 |   Wide |      Native_FP64 | 133693440 |    310x |   6.038 ms | 0.02% |   6.025 ms | 0.02% |  22.191G |    310x |   6.022 ms |
|   pow |   Wide |      Native_FP64 | 133693440 |    410x |  13.627 ms | 0.01% |  13.614 ms | 0.01% |   9.821G |    410x |  13.610 ms |
|  cbrt |   Wide |      Native_FP64 | 133693440 |    388x |   2.352 ms | 0.05% |   2.338 ms | 0.03% |  57.174G |    388x |   2.336 ms |
| hypot |   Wide |      Native_FP64 | 133693440 |    320x |   2.575 ms | 0.05% |   2.561 ms | 0.03% |  52.198G |    320x |   2.558 ms |
|  sinh |   Wide |      Native_FP64 | 133693440 |    344x |   6.472 ms | 0.02% |   6.458 ms | 0.01% |  20.702G |    344x |   6.455 ms |
|  cosh |   Wide |      Native_FP64 | 133693440 |    334x |   3.530 ms | 0.29% |   3.516 ms | 0.02% |  38.020G |    334x |   3.514 ms |
|  tanh |   Wide |      Native_FP64 | 133693440 |    466x |   6.218 ms | 0.02% |   6.205 ms | 0.01% |  21.547G |    466x |   6.203 ms |
|  erfc |   Wide |      Native_FP64 | 133693440 |    328x |  10.136 ms | 0.01% |  10.122 ms | 0.01% |  13.208G |    328x |  10.120 ms |
|   log | Narrow |      uFP64_Exact | 133693440 |    532x |   1.290 ms | 1.41% |   1.277 ms | 1.43% | 104.713G |    532x |   1.299 ms |
|  log2 | Narrow |      uFP64_Exact | 133693440 |    366x |   1.302 ms | 0.18% |   1.288 ms | 0.14% | 103.765G |    404x |   1.293 ms |
| log10 | Narrow |      uFP64_Exact | 133693440 |    366x |   1.321 ms | 0.22% |   1.308 ms | 0.18% | 102.229G |    397x |   1.313 ms |
| log1p | Narrow |      uFP64_Exact | 133693440 |    350x |   1.281 ms | 0.24% |   1.267 ms | 0.21% | 105.481G |    409x |   1.272 ms |
|   exp | Narrow |      uFP64_Exact | 133693440 |    352x |   1.107 ms | 0.28% |   1.093 ms | 0.26% | 122.298G |    476x |   1.095 ms |
|  exp2 | Narrow |      uFP64_Exact | 133693440 |    366x |   1.116 ms | 0.27% |   1.103 ms | 0.25% | 121.240G |    471x |   1.104 ms |
| expm1 | Narrow |      uFP64_Exact | 133693440 |    342x |   1.140 ms | 0.26% |   1.126 ms | 0.24% | 118.696G |    462x |   1.129 ms |
|   sin | Narrow |      uFP64_Exact | 133693440 |    374x |   1.133 ms | 0.24% |   1.120 ms | 0.22% | 119.409G |    464x |   1.122 ms |
|   cos | Narrow |      uFP64_Exact | 133693440 |    354x |   1.130 ms | 0.25% |   1.116 ms | 0.22% | 119.792G |    465x |   1.118 ms |
|   tan | Narrow |      uFP64_Exact | 133693440 |    326x |   1.746 ms | 0.17% |   1.732 ms | 0.16% |  77.172G |    326x |   1.737 ms |
|  atan | Narrow |      uFP64_Exact | 133693440 |    320x |   1.807 ms | 0.19% |   1.794 ms | 0.17% |  74.537G |    320x |   1.798 ms |
| atan2 | Narrow |      uFP64_Exact | 133693440 |    342x |   1.553 ms | 0.20% |   1.540 ms | 0.19% |  86.805G |    342x |   1.544 ms |
|   pow | Narrow |      uFP64_Exact | 133693440 |    390x |   3.268 ms | 0.10% |   3.255 ms | 0.09% |  41.076G |    390x |   3.262 ms |
|  cbrt | Narrow |      uFP64_Exact | 133693440 |    358x | 947.769 us | 0.26% | 934.252 us | 0.22% | 143.102G |    546x | 936.679 us |
| hypot | Narrow |      uFP64_Exact | 133693440 |    332x | 838.662 us | 0.24% | 825.318 us | 0.22% | 161.990G |    625x | 828.259 us |
|  sinh | Narrow |      uFP64_Exact | 133693440 |    396x | 920.063 us | 0.23% | 906.730 us | 0.22% | 147.446G |    570x | 911.035 us |
|  cosh | Narrow |      uFP64_Exact | 133693440 |    448x | 923.527 us | 0.40% | 909.868 us | 0.22% | 146.937G |    571x | 913.806 us |
|  tanh | Narrow |      uFP64_Exact | 133693440 |    334x |   1.450 ms | 0.25% |   1.437 ms | 0.23% |  93.050G |    362x |   1.441 ms |
|  erfc | Narrow |      uFP64_Exact | 133693440 |    308x |   1.353 ms | 0.23% |   1.339 ms | 0.18% |  99.842G |    387x |   1.344 ms |
|   log |   Wide |      uFP64_Exact | 133693440 |    316x |   1.640 ms | 0.27% |   1.626 ms | 0.26% |  82.209G |    321x |   1.625 ms |
|  log2 |   Wide |      uFP64_Exact | 133693440 |    332x |   1.635 ms | 0.46% |   1.622 ms | 0.45% |  82.433G |    332x |   1.622 ms |
| log10 |   Wide |      uFP64_Exact | 133693440 |    358x |   1.690 ms | 0.57% |   1.676 ms | 0.07% |  79.772G |    358x |   1.677 ms |
| log1p |   Wide |      uFP64_Exact | 133693440 |    316x |   2.202 ms | 0.15% |   2.188 ms | 0.13% |  61.092G |    316x |   2.188 ms |
|   exp |   Wide |      uFP64_Exact | 133693440 |    412x |   1.185 ms | 0.23% |   1.171 ms | 0.22% | 114.137G |    441x |   1.176 ms |
|  exp2 |   Wide |      uFP64_Exact | 133693440 |    438x |   1.211 ms | 0.15% |   1.198 ms | 0.11% | 111.619G |    438x |   1.201 ms |
| expm1 |   Wide |      uFP64_Exact | 133693440 |    310x |   2.275 ms | 0.19% |   2.261 ms | 0.17% |  59.132G |    310x |   2.259 ms |
|   sin |   Wide |      uFP64_Exact | 133693440 |    338x |   3.223 ms | 0.07% |   3.209 ms | 0.06% |  41.657G |    338x |   3.212 ms |
|   cos |   Wide |      uFP64_Exact | 133693440 |    310x |   3.202 ms | 0.07% |   3.188 ms | 0.06% |  41.931G |    310x |   3.189 ms |
|   tan |   Wide |      uFP64_Exact | 133693440 |    304x |   3.699 ms | 0.05% |   3.685 ms | 0.04% |  36.276G |    304x |   3.686 ms |
|  atan |   Wide |      uFP64_Exact | 133693440 |    316x |   2.758 ms | 0.14% |   2.744 ms | 0.13% |  48.717G |    316x |   2.745 ms |
| atan2 |   Wide |      uFP64_Exact | 133693440 |    312x |   3.250 ms | 0.06% |   3.237 ms | 0.05% |  41.304G |    312x |   3.239 ms |
|   pow |   Wide |      uFP64_Exact | 133693440 |    426x |   6.905 ms | 0.32% |   6.891 ms | 0.31% |  19.401G |    426x |   6.884 ms |
|  cbrt |   Wide |      uFP64_Exact | 133693440 |    510x |   1.032 ms | 1.47% |   1.018 ms | 1.49% | 131.305G |    510x |   1.037 ms |
| hypot |   Wide |      uFP64_Exact | 133693440 |    342x | 891.275 us | 0.17% | 877.677 us | 0.12% | 152.326G |    589x | 881.563 us |
|  sinh |   Wide |      uFP64_Exact | 133693440 |    312x |   2.100 ms | 0.19% |   2.086 ms | 0.18% |  64.085G |    312x |   2.085 ms |
|  cosh |   Wide |      uFP64_Exact | 133693440 |    384x |   1.957 ms | 0.08% |   1.944 ms | 0.05% |  68.789G |    384x |   1.945 ms |
|  tanh |   Wide |      uFP64_Exact | 133693440 |    326x |   1.993 ms | 0.19% |   1.979 ms | 0.18% |  67.544G |    326x |   1.979 ms |
|  erfc |   Wide |      uFP64_Exact | 133693440 |    398x |   5.216 ms | 0.04% |   5.203 ms | 0.03% |  25.697G |    398x |   5.200 ms |
|   log | Narrow | uFP64_Exact_Pure | 133693440 |    496x |   1.322 ms | 1.30% |   1.308 ms | 1.31% | 102.178G |    496x |   1.327 ms |
|  log2 | Narrow | uFP64_Exact_Pure | 133693440 |    332x |   1.317 ms | 0.44% |   1.304 ms | 0.12% | 102.555G |    399x |   1.308 ms |
| log10 | Narrow | uFP64_Exact_Pure | 133693440 |    376x |   1.344 ms | 0.15% |   1.331 ms | 0.11% | 100.482G |    391x |   1.335 ms |
| log1p | Narrow | uFP64_Exact_Pure | 133693440 |    332x |   1.299 ms | 0.16% |   1.285 ms | 0.14% | 104.035G |    405x |   1.289 ms |
|   exp | Narrow | uFP64_Exact_Pure | 133693440 |    356x |   1.124 ms | 0.25% |   1.110 ms | 0.21% | 120.444G |    467x |   1.113 ms |
|  exp2 | Narrow | uFP64_Exact_Pure | 133693440 |    342x |   1.130 ms | 0.20% |   1.116 ms | 0.18% | 119.767G |    464x |   1.119 ms |
| expm1 | Narrow | uFP64_Exact_Pure | 133693440 |    378x |   1.158 ms | 0.23% |   1.145 ms | 0.21% | 116.775G |    453x |   1.149 ms |
|   sin | Narrow | uFP64_Exact_Pure | 133693440 |    348x |   1.133 ms | 0.24% |   1.120 ms | 0.21% | 119.378G |    462x |   1.123 ms |
|   cos | Narrow | uFP64_Exact_Pure | 133693440 |    350x |   1.135 ms | 0.22% |   1.122 ms | 0.21% | 119.181G |    462x |   1.126 ms |
|   tan | Narrow | uFP64_Exact_Pure | 133693440 |    342x |   1.761 ms | 0.15% |   1.747 ms | 0.13% |  76.518G |    342x |   1.751 ms |
|  atan | Narrow | uFP64_Exact_Pure | 133693440 |    328x |   1.812 ms | 0.12% |   1.799 ms | 0.10% |  74.331G |    328x |   1.802 ms |
| atan2 | Narrow | uFP64_Exact_Pure | 133693440 |    342x |   1.566 ms | 0.18% |   1.552 ms | 0.15% |  86.129G |    342x |   1.557 ms |
|   pow | Narrow | uFP64_Exact_Pure | 133693440 |    322x |   3.311 ms | 0.10% |   3.298 ms | 0.09% |  40.542G |    322x |   3.302 ms |
|  cbrt | Narrow | uFP64_Exact_Pure | 133693440 |    392x | 954.761 us | 0.26% | 941.249 us | 0.22% | 142.038G |    550x | 945.316 us |
| hypot | Narrow | uFP64_Exact_Pure | 133693440 |    392x | 845.132 us | 0.25% | 831.540 us | 0.21% | 160.778G |    621x | 836.300 us |
|  sinh | Narrow | uFP64_Exact_Pure | 133693440 |    402x | 926.156 us | 0.21% | 912.679 us | 0.18% | 146.485G |    567x | 917.908 us |
|  cosh | Narrow | uFP64_Exact_Pure | 133693440 |    358x | 931.331 us | 0.23% | 917.663 us | 0.17% | 145.689G |    562x | 920.397 us |
|  tanh | Narrow | uFP64_Exact_Pure | 133693440 |    346x |   1.458 ms | 0.17% |   1.444 ms | 0.15% |  92.577G |    360x |   1.448 ms |
|  erfc | Narrow | uFP64_Exact_Pure | 133693440 |    338x |   1.364 ms | 0.16% |   1.350 ms | 0.14% |  99.020G |    385x |   1.355 ms |
|   log |   Wide | uFP64_Exact_Pure | 133693440 |    324x |   1.649 ms | 0.28% |   1.636 ms | 0.27% |  81.716G |    324x |   1.636 ms |
|  log2 |   Wide | uFP64_Exact_Pure | 133693440 |    328x |   1.647 ms | 0.21% |   1.633 ms | 0.20% |  81.853G |    328x |   1.633 ms |
| log10 |   Wide | uFP64_Exact_Pure | 133693440 |    334x |   1.697 ms | 0.13% |   1.684 ms | 0.11% |  79.400G |    334x |   1.685 ms |
| log1p |   Wide | uFP64_Exact_Pure | 133693440 |    328x |   2.565 ms | 0.13% |   2.552 ms | 0.12% |  52.391G |    328x |   2.551 ms |
|   exp |   Wide | uFP64_Exact_Pure | 133693440 |    386x |   1.189 ms | 0.23% |   1.175 ms | 0.24% | 113.772G |    441x |   1.180 ms |
|  exp2 |   Wide | uFP64_Exact_Pure | 133693440 |    302x |   1.211 ms | 0.13% |   1.197 ms | 0.09% | 111.667G |    433x |   1.200 ms |
| expm1 |   Wide | uFP64_Exact_Pure | 133693440 |    310x |   2.286 ms | 0.16% |   2.273 ms | 0.15% |  58.817G |    310x |   2.271 ms |
|   sin |   Wide | uFP64_Exact_Pure | 133693440 |    336x |   3.232 ms | 0.07% |   3.218 ms | 0.07% |  41.541G |    336x |   3.219 ms |
|   cos |   Wide | uFP64_Exact_Pure | 133693440 |    320x |   3.210 ms | 0.07% |   3.196 ms | 0.06% |  41.825G |    320x |   3.197 ms |
|   tan |   Wide | uFP64_Exact_Pure | 133693440 |    320x |   3.711 ms | 0.08% |   3.697 ms | 0.07% |  36.158G |    320x |   3.702 ms |
|  atan |   Wide | uFP64_Exact_Pure | 133693440 |    326x |   2.771 ms | 0.21% |   2.757 ms | 0.10% |  48.487G |    326x |   2.757 ms |
| atan2 |   Wide | uFP64_Exact_Pure | 133693440 |    416x |   3.249 ms | 0.06% |   3.235 ms | 0.05% |  41.324G |    416x |   3.236 ms |
|   pow |   Wide | uFP64_Exact_Pure | 133693440 |    428x |   6.975 ms | 0.46% |   6.962 ms | 0.46% |  19.204G |    428x |   6.942 ms |
|  cbrt |   Wide | uFP64_Exact_Pure | 133693440 |    490x |   1.035 ms | 1.58% |   1.022 ms | 1.58% | 130.875G |    501x |   1.040 ms |
| hypot |   Wide | uFP64_Exact_Pure | 133693440 |    282x | 896.577 us | 0.15% | 882.895 us | 0.08% | 151.426G |    588x | 886.746 us |
|  sinh |   Wide | uFP64_Exact_Pure | 133693440 |    320x |   2.102 ms | 0.18% |   2.089 ms | 0.17% |  64.003G |    320x |   2.087 ms |
|  cosh |   Wide | uFP64_Exact_Pure | 133693440 |    394x |   1.970 ms | 0.08% |   1.956 ms | 0.06% |  68.338G |    394x |   1.957 ms |
|  tanh |   Wide | uFP64_Exact_Pure | 133693440 |    318x |   1.999 ms | 0.19% |   1.985 ms | 0.17% |  67.338G |    318x |   1.985 ms |
|  erfc |   Wide | uFP64_Exact_Pure | 133693440 |    428x |   5.215 ms | 0.04% |   5.202 ms | 0.03% |  25.703G |    428x |   5.199 ms |
|   log | Narrow |       uFP64_Fast | 133693440 |    542x |   1.181 ms | 1.40% |   1.167 ms | 1.42% | 114.567G |    542x |   1.184 ms |
|  log2 | Narrow |       uFP64_Fast | 133693440 |    304x |   1.183 ms | 0.11% |   1.170 ms | 0.08% | 114.300G |    444x |   1.175 ms |
| log10 | Narrow |       uFP64_Fast | 133693440 |    336x |   1.235 ms | 0.13% |   1.221 ms | 0.09% | 109.467G |    426x |   1.227 ms |
| log1p | Narrow |       uFP64_Fast | 133693440 |    338x |   1.323 ms | 0.13% |   1.310 ms | 0.12% | 102.091G |    397x |   1.314 ms |
|   exp | Narrow |       uFP64_Fast | 133693440 |    368x |   1.235 ms | 0.20% |   1.222 ms | 0.19% | 109.442G |    421x |   1.226 ms |
|  exp2 | Narrow |       uFP64_Fast | 133693440 |    334x |   1.232 ms | 0.21% |   1.219 ms | 0.19% | 109.676G |    424x |   1.222 ms |
| expm1 | Narrow |       uFP64_Fast | 133693440 |    520x |   1.256 ms | 0.17% |   1.242 ms | 0.14% | 107.623G |    520x |   1.247 ms |
|   sin | Narrow |       uFP64_Fast | 133693440 |    394x | 942.309 us | 0.41% | 928.674 us | 0.18% | 143.962G |    556x | 934.061 us |
|   cos | Narrow |       uFP64_Fast | 133693440 |    390x | 939.615 us | 0.22% | 926.168 us | 0.19% | 144.351G |    558x | 931.055 us |
|   tan | Narrow |       uFP64_Fast | 133693440 |    330x |   1.553 ms | 0.12% |   1.540 ms | 0.09% |  86.812G |    338x |   1.545 ms |
|  atan | Narrow |       uFP64_Fast | 133693440 |    308x |   1.643 ms | 0.12% |   1.630 ms | 0.09% |  82.021G |    320x |   1.635 ms |
| atan2 | Narrow |       uFP64_Fast | 133693440 |    342x |   1.391 ms | 0.13% |   1.378 ms | 0.11% |  97.049G |    377x |   1.382 ms |
|   pow | Narrow |       uFP64_Fast | 133693440 |    380x |   3.751 ms | 0.08% |   3.737 ms | 0.07% |  35.775G |    380x |   3.740 ms |
|  cbrt | Narrow |       uFP64_Fast | 133693440 |    388x | 809.743 us | 0.23% | 796.258 us | 0.19% | 167.902G |    649x | 801.611 us |
| hypot | Narrow |       uFP64_Fast | 133693440 |    378x | 799.105 us | 0.26% | 785.471 us | 0.19% | 170.208G |    657x | 788.402 us |
|  sinh | Narrow |       uFP64_Fast | 133693440 |    436x | 729.035 us | 0.21% | 715.599 us | 0.14% | 186.827G |    725x | 721.409 us |
|  cosh | Narrow |       uFP64_Fast | 133693440 |    416x | 739.458 us | 0.22% | 726.015 us | 0.18% | 184.147G |    712x | 731.733 us |
|  tanh | Narrow |       uFP64_Fast | 133693440 |    302x |   1.273 ms | 0.16% |   1.259 ms | 0.11% | 106.171G |    412x |   1.264 ms |
|  erfc | Narrow |       uFP64_Fast | 133693440 |    332x |   1.460 ms | 0.14% |   1.447 ms | 0.12% |  92.408G |    360x |   1.451 ms |
|   log |   Wide |       uFP64_Fast | 133693440 |    424x |   1.405 ms | 0.14% |   1.392 ms | 0.12% |  96.074G |    424x |   1.392 ms |
|  log2 |   Wide |       uFP64_Fast | 133693440 |    354x |   1.392 ms | 0.16% |   1.378 ms | 0.14% |  96.998G |    378x |   1.377 ms |
| log10 |   Wide |       uFP64_Fast | 133693440 |    338x |   1.451 ms | 0.14% |   1.438 ms | 0.12% |  92.982G |    364x |   1.437 ms |
| log1p |   Wide |       uFP64_Fast | 133693440 |    314x |   1.952 ms | 0.19% |   1.939 ms | 0.17% |  68.962G |    314x |   1.938 ms |
|   exp |   Wide |       uFP64_Fast | 133693440 |    540x |   1.376 ms | 0.13% |   1.362 ms | 0.10% |  98.138G |    540x |   1.365 ms |
|  exp2 |   Wide |       uFP64_Fast | 133693440 |    310x |   1.376 ms | 0.13% |   1.363 ms | 0.10% |  98.122G |    383x |   1.365 ms |
| expm1 |   Wide |       uFP64_Fast | 133693440 |    324x |   2.311 ms | 0.27% |   2.297 ms | 0.15% |  58.203G |    324x |   2.295 ms |
|   sin |   Wide |       uFP64_Fast | 133693440 |    328x |   3.038 ms | 0.06% |   3.024 ms | 0.05% |  44.209G |    328x |   3.024 ms |
|   cos |   Wide |       uFP64_Fast | 133693440 |    318x |   2.981 ms | 0.07% |   2.967 ms | 0.06% |  45.057G |    318x |   2.966 ms |
|   tan |   Wide |       uFP64_Fast | 133693440 |    318x |   3.563 ms | 0.10% |   3.549 ms | 0.10% |  37.670G |    318x |   3.551 ms |
|  atan |   Wide |       uFP64_Fast | 133693440 |    314x |   2.501 ms | 0.11% |   2.488 ms | 0.10% |  53.738G |    314x |   2.487 ms |
| atan2 |   Wide |       uFP64_Fast | 133693440 |    316x |   2.977 ms | 0.11% |   2.963 ms | 0.10% |  45.120G |    316x |   2.964 ms |
|   pow |   Wide |       uFP64_Fast | 133693440 |    320x |   5.666 ms | 0.25% |   5.653 ms | 0.24% |  23.651G |    320x |   5.651 ms |
|  cbrt |   Wide |       uFP64_Fast | 133693440 |    602x | 881.928 us | 1.36% | 868.446 us | 1.38% | 153.946G |    602x | 881.445 us |
| hypot |   Wide |       uFP64_Fast | 133693440 |    306x | 817.155 us | 0.18% | 803.701 us | 0.13% | 166.347G |    642x | 807.258 us |
|  sinh |   Wide |       uFP64_Fast | 133693440 |    320x |   1.850 ms | 0.16% |   1.836 ms | 0.16% |  72.814G |    320x |   1.834 ms |
|  cosh |   Wide |       uFP64_Fast | 133693440 |    304x |   1.677 ms | 0.09% |   1.663 ms | 0.06% |  80.371G |    314x |   1.663 ms |
|  tanh |   Wide |       uFP64_Fast | 133693440 |    348x |   1.602 ms | 0.19% |   1.588 ms | 0.18% |  84.174G |    348x |   1.589 ms |
|  erfc |   Wide |       uFP64_Fast | 133693440 |    310x |   4.750 ms | 0.05% |   4.737 ms | 0.04% |  28.224G |    310x |   4.739 ms |
