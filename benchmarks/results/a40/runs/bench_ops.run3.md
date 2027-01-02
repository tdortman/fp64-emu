# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45221 MiB Free / 45490 MiB Total
* Global Memory Bus Peak: 696 GB/sec (384-bit DDR @7251MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 6144 KiB
* Maximum Active Blocks: 16/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/527] bench_add [Device=0 Method=SoftFloat]
Pass: Cold: 3.402431ms GPU, 3.426340ms CPU, 1.97s total GPU, 2.00s total wall, 580x 
Pass: Batch: 3.399775ms GPU, 1.97s total GPU, 1.97s total wall, 580x
Run:  [2/527] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.798800ms GPU, 0.823082ms CPU, 0.34s total GPU, 0.35s total wall, 420x 
Pass: Batch: 0.796140ms GPU, 0.52s total GPU, 0.52s total wall, 655x
Run:  [3/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.879955ms GPU, 1.904246ms CPU, 0.78s total GPU, 0.80s total wall, 414x 
Pass: Batch: 1.877343ms GPU, 0.78s total GPU, 0.78s total wall, 414x
Run:  [4/527] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 2.362088ms GPU, 2.386308ms CPU, 0.86s total GPU, 0.88s total wall, 366x 
Pass: Batch: 2.359313ms GPU, 0.86s total GPU, 0.86s total wall, 366x
Run:  [5/527] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.121768ms GPU, 0.145932ms CPU, 0.06s total GPU, 0.08s total wall, 486x 
Pass: Batch: 0.119046ms GPU, 1.49s total GPU, 1.49s total wall, 12534x
Run:  [6/527] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.553517ms GPU, 1.577590ms CPU, 0.50s total GPU, 0.51s total wall, 320x 
Pass: Batch: 1.550500ms GPU, 0.52s total GPU, 0.52s total wall, 337x
Run:  [7/527] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.359803ms GPU, 0.383721ms CPU, 0.14s total GPU, 0.15s total wall, 376x 
Pass: Batch: 0.357038ms GPU, 0.52s total GPU, 0.52s total wall, 1451x
Run:  [8/527] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 2.167223ms GPU, 2.191277ms CPU, 0.67s total GPU, 0.69s total wall, 310x 
Pass: Batch: 2.164994ms GPU, 0.67s total GPU, 0.67s total wall, 310x
Run:  [9/527] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 1.380794ms GPU, 1.404942ms CPU, 0.49s total GPU, 0.50s total wall, 352x 
Pass: Batch: 1.403831ms GPU, 0.53s total GPU, 0.53s total wall, 379x
Run:  [10/527] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.650492ms GPU, 0.674758ms CPU, 0.22s total GPU, 0.24s total wall, 342x 
Pass: Batch: 0.650208ms GPU, 0.53s total GPU, 0.53s total wall, 810x
Run:  [11/527] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 1.209384ms GPU, 1.233521ms CPU, 0.68s total GPU, 0.70s total wall, 562x 
Pass: Batch: 1.202127ms GPU, 0.68s total GPU, 0.68s total wall, 562x
Run:  [12/527] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.904221ms GPU, 0.928532ms CPU, 0.41s total GPU, 0.43s total wall, 456x 
Pass: Batch: 0.901611ms GPU, 0.52s total GPU, 0.52s total wall, 578x
Run:  [13/527] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.612117ms GPU, 2.636388ms CPU, 0.90s total GPU, 0.91s total wall, 344x 
Pass: Batch: 2.609607ms GPU, 0.90s total GPU, 0.90s total wall, 344x
Run:  [14/527] bench_add [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.567855ms GPU, 1.591867ms CPU, 0.48s total GPU, 0.49s total wall, 304x 
Pass: Batch: 1.565144ms GPU, 0.52s total GPU, 0.52s total wall, 334x
Run:  [15/527] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.953980ms GPU, 3.979322ms CPU, 1.24s total GPU, 1.26s total wall, 314x 
Pass: Batch: 3.951287ms GPU, 1.24s total GPU, 1.24s total wall, 314x
Run:  [16/527] bench_add [Device=0 Method=Mesa_float64]
Pass: Cold: 4.113460ms GPU, 4.137627ms CPU, 1.69s total GPU, 1.70s total wall, 410x 
Pass: Batch: 4.112139ms GPU, 1.69s total GPU, 1.69s total wall, 410x
Run:  [17/527] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.686449ms GPU, 0.710479ms CPU, 0.21s total GPU, 0.23s total wall, 308x 
Pass: Batch: 0.683807ms GPU, 0.52s total GPU, 0.52s total wall, 761x
Run:  [18/527] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.804095ms GPU, 0.828078ms CPU, 0.32s total GPU, 0.33s total wall, 394x 
Pass: Batch: 0.813443ms GPU, 0.53s total GPU, 0.53s total wall, 651x
Run:  [19/527] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 1.337998ms GPU, 1.362137ms CPU, 0.71s total GPU, 0.73s total wall, 528x 
Pass: Batch: 1.330517ms GPU, 0.70s total GPU, 0.70s total wall, 528x
Run:  [20/527] bench_mul [Device=0 Method=SoftFloat]
Pass: Cold: 2.898964ms GPU, 2.923328ms CPU, 0.89s total GPU, 0.90s total wall, 306x 
Pass: Batch: 2.896414ms GPU, 0.89s total GPU, 0.89s total wall, 306x
Run:  [21/527] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 2.167203ms GPU, 2.191398ms CPU, 0.69s total GPU, 0.71s total wall, 320x 
Pass: Batch: 2.164986ms GPU, 0.69s total GPU, 0.69s total wall, 320x
Run:  [22/527] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.433254ms GPU, 0.457347ms CPU, 0.30s total GPU, 0.33s total wall, 700x 
Pass: Batch: 0.436794ms GPU, 0.53s total GPU, 0.53s total wall, 1206x
Run:  [23/527] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 1.616991ms GPU, 1.641405ms CPU, 0.94s total GPU, 0.97s total wall, 584x 
Pass: Batch: 1.620477ms GPU, 0.95s total GPU, 0.95s total wall, 584x
Run:  [24/527] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.257139ms GPU, 0.281213ms CPU, 0.11s total GPU, 0.13s total wall, 438x 
Pass: Batch: 0.256599ms GPU, 0.52s total GPU, 0.52s total wall, 2031x
Run:  [25/527] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.481476ms GPU, 0.505572ms CPU, 0.15s total GPU, 0.17s total wall, 314x 
Pass: Batch: 0.475147ms GPU, 0.51s total GPU, 0.51s total wall, 1082x
Run:  [26/527] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.563118ms GPU, 0.587225ms CPU, 0.18s total GPU, 0.20s total wall, 326x 
Pass: Batch: 0.560528ms GPU, 0.52s total GPU, 0.52s total wall, 927x
Run:  [27/527] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.122485ms GPU, 3.146796ms CPU, 1.37s total GPU, 1.39s total wall, 438x 
Pass: Batch: 3.119978ms GPU, 1.37s total GPU, 1.37s total wall, 438x
Run:  [28/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.378311ms GPU, 1.402500ms CPU, 0.19s total GPU, 0.20s total wall, 138x 
Pass: Batch: 1.375515ms GPU, 0.52s total GPU, 0.52s total wall, 380x
Run:  [29/527] bench_mul [Device=0 Method=Mesa_float64]
Pass: Cold: 3.454053ms GPU, 3.478333ms CPU, 1.22s total GPU, 1.24s total wall, 354x 
Pass: Batch: 3.451933ms GPU, 1.22s total GPU, 1.22s total wall, 354x
Run:  [30/527] bench_mul [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 1.359192ms GPU, 1.383469ms CPU, 0.49s total GPU, 0.51s total wall, 360x 
Pass: Batch: 1.356476ms GPU, 0.52s total GPU, 0.52s total wall, 386x
Run:  [31/527] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.256477ms GPU, 0.280407ms CPU, 0.16s total GPU, 0.19s total wall, 622x 
Pass: Batch: 0.254412ms GPU, 0.51s total GPU, 0.51s total wall, 2015x
Run:  [32/527] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.672915ms GPU, 0.697104ms CPU, 0.22s total GPU, 0.24s total wall, 334x 
Pass: Batch: 0.670240ms GPU, 0.52s total GPU, 0.52s total wall, 776x
Run:  [33/527] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.597436ms GPU, 0.621549ms CPU, 0.18s total GPU, 0.19s total wall, 302x 
Pass: Batch: 0.594885ms GPU, 0.52s total GPU, 0.52s total wall, 874x
Run:  [34/527] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 1.245549ms GPU, 1.269933ms CPU, 0.37s total GPU, 0.39s total wall, 300x 
Pass: Batch: 1.242829ms GPU, 0.52s total GPU, 0.52s total wall, 420x
Run:  [35/527] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.682899ms GPU, 0.707010ms CPU, 0.23s total GPU, 0.24s total wall, 330x 
Pass: Batch: 0.680002ms GPU, 0.52s total GPU, 0.52s total wall, 764x
Run:  [36/527] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.491032ms GPU, 0.515366ms CPU, 0.06s total GPU, 0.07s total wall, 126x 
Pass: Batch: 0.498540ms GPU, 0.53s total GPU, 0.53s total wall, 1064x
Run:  [37/527] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 1.430088ms GPU, 1.454406ms CPU, 0.90s total GPU, 0.93s total wall, 630x 
Pass: Batch: 1.422232ms GPU, 0.90s total GPU, 0.90s total wall, 630x
Run:  [38/527] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.448559ms GPU, 0.473912ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.452934ms GPU, 0.52s total GPU, 0.52s total wall, 1152x
Run:  [39/527] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.338836ms GPU, 0.363201ms CPU, 0.12s total GPU, 0.13s total wall, 350x 
Pass: Batch: 0.341616ms GPU, 0.52s total GPU, 0.52s total wall, 1529x
Run:  [40/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 5.134222ms GPU, 5.158426ms CPU, 1.80s total GPU, 1.81s total wall, 350x 
Pass: Batch: 5.123868ms GPU, 1.79s total GPU, 1.79s total wall, 350x
Run:  [41/527] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 2.571682ms GPU, 2.595923ms CPU, 0.96s total GPU, 0.97s total wall, 372x 
Pass: Batch: 2.569290ms GPU, 0.96s total GPU, 0.96s total wall, 372x
Run:  [42/527] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.951546ms GPU, 0.976959ms CPU, 0.16s total GPU, 0.16s total wall, 164x 
Pass: Batch: 0.948792ms GPU, 0.52s total GPU, 0.52s total wall, 550x
Run:  [43/527] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.823019ms GPU, 0.847100ms CPU, 0.40s total GPU, 0.42s total wall, 480x 
Pass: Batch: 0.820647ms GPU, 0.52s total GPU, 0.52s total wall, 635x
Run:  [44/527] bench_fma [Device=0 Method=uFP64_Exact_Native]
Pass: Cold: 2.588740ms GPU, 2.613027ms CPU, 0.82s total GPU, 0.84s total wall, 318x 
Pass: Batch: 2.586199ms GPU, 0.82s total GPU, 0.82s total wall, 318x
Run:  [45/527] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.471040ms GPU, 0.495129ms CPU, 0.00s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.468301ms GPU, 0.52s total GPU, 0.52s total wall, 1107x
Run:  [46/527] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.129285ms GPU, 0.153050ms CPU, 0.04s total GPU, 0.06s total wall, 334x 
Pass: Batch: 0.127006ms GPU, 1.49s total GPU, 1.49s total wall, 11769x
Run:  [47/527] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 2.381994ms GPU, 2.406428ms CPU, 0.72s total GPU, 0.73s total wall, 302x 
Pass: Batch: 2.422469ms GPU, 0.73s total GPU, 0.73s total wall, 302x
Run:  [48/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 5.138040ms GPU, 5.162585ms CPU, 1.84s total GPU, 1.86s total wall, 358x 
Pass: Batch: 5.123841ms GPU, 1.83s total GPU, 1.83s total wall, 358x
Run:  [49/527] bench_fma [Device=0 Method=SoftFloat]
Pass: Cold: 5.465763ms GPU, 5.489995ms CPU, 1.86s total GPU, 1.87s total wall, 340x 
Pass: Batch: 5.464558ms GPU, 1.86s total GPU, 1.86s total wall, 340x
Run:  [50/527] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.579428ms GPU, 0.603699ms CPU, 0.22s total GPU, 0.24s total wall, 388x 
Pass: Batch: 0.587430ms GPU, 0.52s total GPU, 0.52s total wall, 892x
Run:  [51/527] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 2.627475ms GPU, 2.651635ms CPU, 0.89s total GPU, 0.90s total wall, 338x 
Pass: Batch: 2.614711ms GPU, 0.88s total GPU, 0.88s total wall, 338x
Run:  [52/527] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 1.865589ms GPU, 1.889720ms CPU, 0.56s total GPU, 0.58s total wall, 302x 
Pass: Batch: 1.862890ms GPU, 0.56s total GPU, 0.56s total wall, 302x
Run:  [53/527] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 1.294419ms GPU, 1.318724ms CPU, 0.43s total GPU, 0.45s total wall, 334x 
Pass: Batch: 1.306558ms GPU, 0.53s total GPU, 0.53s total wall, 405x
Run:  [54/527] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 2.172855ms GPU, 2.197165ms CPU, 1.28s total GPU, 1.30s total wall, 588x 
Pass: Batch: 2.165056ms GPU, 1.27s total GPU, 1.27s total wall, 588x
Run:  [55/527] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 4.655468ms GPU, 4.679707ms CPU, 0.42s total GPU, 0.42s total wall, 90x 
Pass: Batch: 4.652626ms GPU, 0.52s total GPU, 0.52s total wall, 112x
Run:  [56/527] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.235311ms GPU, 0.259326ms CPU, 0.07s total GPU, 0.09s total wall, 318x 
Pass: Batch: 0.232982ms GPU, 0.51s total GPU, 0.51s total wall, 2187x
Run:  [57/527] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.232701ms GPU, 0.256566ms CPU, 0.08s total GPU, 0.09s total wall, 332x 
Pass: Batch: 0.230229ms GPU, 0.51s total GPU, 0.51s total wall, 2215x
Run:  [58/527] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 7.273961ms GPU, 7.298344ms CPU, 2.27s total GPU, 2.28s total wall, 312x 
Pass: Batch: 7.271729ms GPU, 2.27s total GPU, 2.27s total wall, 312x
Run:  [59/527] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.535007ms GPU, 0.559074ms CPU, 0.23s total GPU, 0.25s total wall, 430x 
Pass: Batch: 0.542665ms GPU, 0.53s total GPU, 0.53s total wall, 973x
Run:  [60/527] bench_div_sqrt [Device=0 Op=div Method=SoftFloat]
Pass: Cold: 1.654707ms GPU, 1.679018ms CPU, 0.86s total GPU, 0.88s total wall, 518x 
Pass: Batch: 1.646515ms GPU, 0.85s total GPU, 0.85s total wall, 518x
Run:  [61/527] bench_div_sqrt [Device=0 Op=sqrt Method=SoftFloat]
Pass: Cold: 1.293040ms GPU, 1.317294ms CPU, 0.40s total GPU, 0.42s total wall, 312x 
Pass: Batch: 1.290243ms GPU, 0.52s total GPU, 0.52s total wall, 405x
Run:  [62/527] bench_div_sqrt [Device=0 Op=rsqrt Method=SoftFloat]
Skip: N/A
Run:  [63/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.692274ms GPU, 0.716294ms CPU, 0.06s total GPU, 0.06s total wall, 82x 
Pass: Batch: 0.689505ms GPU, 0.52s total GPU, 0.52s total wall, 755x
Run:  [64/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.440935ms GPU, 0.464911ms CPU, 0.16s total GPU, 0.17s total wall, 358x 
Pass: Batch: 0.438182ms GPU, 0.52s total GPU, 0.52s total wall, 1178x
Run:  [65/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.445406ms GPU, 0.469374ms CPU, 0.08s total GPU, 0.09s total wall, 182x 
Pass: Batch: 0.442612ms GPU, 0.52s total GPU, 0.52s total wall, 1168x
Run:  [66/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.141987ms GPU, 0.165915ms CPU, 0.04s total GPU, 0.06s total wall, 302x 
Pass: Batch: 0.145577ms GPU, 0.52s total GPU, 0.52s total wall, 3594x
Run:  [67/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.353734ms GPU, 0.377865ms CPU, 0.14s total GPU, 0.16s total wall, 404x 
Pass: Batch: 0.346298ms GPU, 0.51s total GPU, 0.51s total wall, 1485x
Run:  [68/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.332111ms GPU, 0.356116ms CPU, 0.10s total GPU, 0.12s total wall, 306x 
Pass: Batch: 0.329445ms GPU, 0.51s total GPU, 0.51s total wall, 1562x
Run:  [69/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 1.685432ms GPU, 1.709656ms CPU, 0.57s total GPU, 0.59s total wall, 340x 
Pass: Batch: 1.699798ms GPU, 0.58s total GPU, 0.58s total wall, 340x
Run:  [70/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.659483ms GPU, 1.683793ms CPU, 0.81s total GPU, 0.83s total wall, 486x 
Pass: Batch: 1.651381ms GPU, 0.80s total GPU, 0.80s total wall, 486x
Run:  [71/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 3.336566ms GPU, 3.360877ms CPU, 1.07s total GPU, 1.08s total wall, 320x 
Pass: Batch: 3.334202ms GPU, 1.07s total GPU, 1.07s total wall, 320x
Run:  [72/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.465062ms GPU, 0.489011ms CPU, 0.20s total GPU, 0.21s total wall, 420x 
Pass: Batch: 0.470835ms GPU, 0.53s total GPU, 0.53s total wall, 1119x
Run:  [73/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [74/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [75/527] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.149521ms GPU, 0.174847ms CPU, 0.01s total GPU, 0.01s total wall, 60x 
Pass: Batch: 0.150295ms GPU, 0.51s total GPU, 0.51s total wall, 3403x
Run:  [76/527] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [77/527] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [78/527] bench_div_sqrt [Device=0 Op=div Method=Mesa_float64]
Pass: Cold: 0.002048ms GPU, 0.023484ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.000045ms GPU, 0.50s total GPU, 0.50s total wall, 11094863x
Skip: N/A
Run:  [79/527] bench_div_sqrt [Device=0 Op=sqrt Method=Mesa_float64]
Pass: Cold: 2.486741ms GPU, 2.510923ms CPU, 1.01s total GPU, 1.03s total wall, 408x 
Pass: Batch: 2.484246ms GPU, 1.01s total GPU, 1.01s total wall, 408x
Run:  [80/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Mesa_float64]
Skip: N/A
Run:  [81/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.358739ms GPU, 0.382708ms CPU, 0.11s total GPU, 0.12s total wall, 302x 
Pass: Batch: 0.358793ms GPU, 0.52s total GPU, 0.52s total wall, 1447x
Run:  [82/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [83/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [84/527] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.554037ms GPU, 1.578335ms CPU, 0.98s total GPU, 1.01s total wall, 632x 
Pass: Batch: 1.558426ms GPU, 0.98s total GPU, 0.98s total wall, 632x
Run:  [85/527] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.451993ms GPU, 1.476296ms CPU, 0.45s total GPU, 0.47s total wall, 312x 
Pass: Batch: 1.448401ms GPU, 0.52s total GPU, 0.52s total wall, 361x
Run:  [86/527] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.846179ms GPU, 2.870503ms CPU, 1.59s total GPU, 1.62s total wall, 560x 
Pass: Batch: 2.858787ms GPU, 1.60s total GPU, 1.60s total wall, 560x
Run:  [87/527] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 4.055008ms GPU, 4.079144ms CPU, 1.57s total GPU, 1.58s total wall, 386x 
Pass: Batch: 4.047180ms GPU, 1.56s total GPU, 1.56s total wall, 386x
Run:  [88/527] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 4.060160ms GPU, 4.084332ms CPU, 0.04s total GPU, 0.04s total wall, 10x 
Pass: Batch: 4.057906ms GPU, 0.52s total GPU, 0.52s total wall, 129x
Run:  [89/527] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 2.619392ms GPU, 2.643906ms CPU, 0.03s total GPU, 0.03s total wall, 10x 
Pass: Batch: 2.617201ms GPU, 0.52s total GPU, 0.52s total wall, 200x
Run:  [90/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.873616ms GPU, 0.897609ms CPU, 0.28s total GPU, 0.29s total wall, 320x 
Pass: Batch: 0.876546ms GPU, 0.53s total GPU, 0.53s total wall, 599x
Run:  [91/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.612732ms GPU, 0.636977ms CPU, 0.23s total GPU, 0.25s total wall, 380x 
Pass: Batch: 0.617283ms GPU, 0.53s total GPU, 0.53s total wall, 852x
Run:  [92/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.475586ms GPU, 0.499786ms CPU, 0.16s total GPU, 0.17s total wall, 328x 
Pass: Batch: 0.469379ms GPU, 0.52s total GPU, 0.52s total wall, 1098x
Run:  [93/527] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_Native]
Pass: Cold: 0.875511ms GPU, 0.899505ms CPU, 0.30s total GPU, 0.32s total wall, 348x 
Pass: Batch: 0.887721ms GPU, 0.53s total GPU, 0.53s total wall, 597x
Run:  [94/527] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.615549ms GPU, 0.639644ms CPU, 0.31s total GPU, 0.33s total wall, 500x 
Pass: Batch: 0.615268ms GPU, 0.52s total GPU, 0.52s total wall, 853x
Run:  [95/527] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_Native]
Pass: Cold: 0.476249ms GPU, 0.500302ms CPU, 0.15s total GPU, 0.17s total wall, 322x 
Pass: Batch: 0.469697ms GPU, 0.51s total GPU, 0.51s total wall, 1095x
Run:  [96/527] bench_math [Device=0 Op=log Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.151747ms GPU, 8.176123ms CPU, 2.56s total GPU, 2.57s total wall, 314x 
Pass: Batch: 8.147632ms GPU, 2.56s total GPU, 2.56s total wall, 314x
Run:  [97/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.691812ms GPU, 8.716160ms CPU, 2.87s total GPU, 2.88s total wall, 330x 
Pass: Batch: 8.689593ms GPU, 2.87s total GPU, 2.87s total wall, 330x
Run:  [98/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.691797ms GPU, 8.716060ms CPU, 2.73s total GPU, 2.74s total wall, 314x 
Pass: Batch: 8.689563ms GPU, 2.73s total GPU, 2.73s total wall, 314x
Run:  [99/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.082224ms GPU, 14.106738ms CPU, 6.31s total GPU, 6.33s total wall, 448x 
Pass: Batch: 14.080082ms GPU, 6.31s total GPU, 6.31s total wall, 448x
Run:  [100/527] bench_math [Device=0 Op=exp Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.311484ms GPU, 4.335832ms CPU, 1.30s total GPU, 1.32s total wall, 302x 
Pass: Batch: 4.309267ms GPU, 1.30s total GPU, 1.30s total wall, 302x
Run:  [101/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.578304ms GPU, 4.602868ms CPU, 0.05s total GPU, 0.05s total wall, 10x 
Pass: Batch: 4.576193ms GPU, 0.52s total GPU, 0.52s total wall, 114x
Run:  [102/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.847616ms GPU, 4.872571ms CPU, 0.05s total GPU, 0.05s total wall, 10x 
Pass: Batch: 4.845454ms GPU, 0.52s total GPU, 0.52s total wall, 108x
Run:  [103/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.310919ms GPU, 5.335099ms CPU, 1.52s total GPU, 1.53s total wall, 286x 
Pass: Batch: 5.308731ms GPU, 1.52s total GPU, 1.52s total wall, 286x
Run:  [104/527] bench_math [Device=0 Op=sin Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.942078ms GPU, 4.966307ms CPU, 1.49s total GPU, 1.51s total wall, 302x 
Pass: Batch: 4.939925ms GPU, 1.49s total GPU, 1.49s total wall, 302x
Run:  [105/527] bench_math [Device=0 Op=cos Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.930884ms GPU, 4.955153ms CPU, 1.70s total GPU, 1.71s total wall, 344x 
Pass: Batch: 4.928833ms GPU, 1.70s total GPU, 1.70s total wall, 344x
Run:  [106/527] bench_math [Device=0 Op=tan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.941591ms GPU, 6.965892ms CPU, 4.94s total GPU, 4.97s total wall, 712x 
Pass: Batch: 6.939353ms GPU, 4.94s total GPU, 4.94s total wall, 712x
Run:  [107/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.671035ms GPU, 6.695176ms CPU, 2.12s total GPU, 2.14s total wall, 318x 
Pass: Batch: 6.668868ms GPU, 2.12s total GPU, 2.12s total wall, 318x
Run:  [108/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.961857ms GPU, 4.986046ms CPU, 2.35s total GPU, 2.37s total wall, 474x 
Pass: Batch: 4.959696ms GPU, 2.35s total GPU, 2.35s total wall, 474x
Run:  [109/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.479070ms GPU, 4.503270ms CPU, 1.94s total GPU, 1.96s total wall, 434x 
Pass: Batch: 4.476886ms GPU, 1.94s total GPU, 1.94s total wall, 434x
Run:  [110/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.178540ms GPU, 7.202797ms CPU, 2.18s total GPU, 2.20s total wall, 304x 
Pass: Batch: 7.176391ms GPU, 2.18s total GPU, 2.18s total wall, 304x
Run:  [111/527] bench_math [Device=0 Op=atan Domain=Narrow Method=Native_FP64]
Pass: Cold: 6.691325ms GPU, 6.715434ms CPU, 2.29s total GPU, 2.30s total wall, 342x 
Pass: Batch: 6.689104ms GPU, 2.29s total GPU, 2.29s total wall, 342x
Run:  [112/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.046372ms GPU, 10.070660ms CPU, 3.03s total GPU, 3.05s total wall, 302x 
Pass: Batch: 10.044169ms GPU, 3.03s total GPU, 3.03s total wall, 302x
Run:  [113/527] bench_math [Device=0 Op=asin Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.342484ms GPU, 11.366779ms CPU, 3.92s total GPU, 3.94s total wall, 346x 
Pass: Batch: 11.340237ms GPU, 3.92s total GPU, 3.92s total wall, 346x
Run:  [114/527] bench_math [Device=0 Op=acos Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.555108ms GPU, 11.579601ms CPU, 3.49s total GPU, 3.50s total wall, 302x 
Pass: Batch: 11.552124ms GPU, 3.49s total GPU, 3.49s total wall, 302x
Run:  [115/527] bench_math [Device=0 Op=pow Domain=Narrow Method=Native_FP64]
Pass: Cold: 22.654827ms GPU, 22.679460ms CPU, 9.79s total GPU, 9.81s total wall, 432x 
Pass: Batch: 22.652628ms GPU, 9.79s total GPU, 9.79s total wall, 432x
Run:  [116/527] bench_math [Device=0 Op=powi Domain=Narrow Method=Native_FP64]
Pass: Cold: 22.654587ms GPU, 22.679290ms CPU, 6.80s total GPU, 6.81s total wall, 300x 
Pass: Batch: 22.652398ms GPU, 6.80s total GPU, 6.80s total wall, 300x
Run:  [117/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.127744ms GPU, 4.152298ms CPU, 0.04s total GPU, 0.04s total wall, 10x 
Pass: Batch: 4.125486ms GPU, 0.52s total GPU, 0.52s total wall, 127x
Run:  [118/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=Native_FP64]
Pass: Cold: 4.410528ms GPU, 4.434686ms CPU, 1.32s total GPU, 1.34s total wall, 300x 
Pass: Batch: 4.408296ms GPU, 1.32s total GPU, 1.32s total wall, 300x
Run:  [119/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.987837ms GPU, 4.011954ms CPU, 1.24s total GPU, 1.26s total wall, 312x 
Pass: Batch: 3.985628ms GPU, 1.24s total GPU, 1.24s total wall, 312x
Run:  [120/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=Native_FP64]
Pass: Cold: 3.158822ms GPU, 3.183071ms CPU, 1.14s total GPU, 1.16s total wall, 362x 
Pass: Batch: 3.156585ms GPU, 1.14s total GPU, 1.14s total wall, 362x
Run:  [121/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.857597ms GPU, 5.881817ms CPU, 2.19s total GPU, 2.21s total wall, 374x 
Pass: Batch: 5.855257ms GPU, 2.19s total GPU, 2.19s total wall, 374x
Run:  [122/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.194317ms GPU, 7.218615ms CPU, 2.33s total GPU, 2.35s total wall, 324x 
Pass: Batch: 7.192108ms GPU, 2.33s total GPU, 2.33s total wall, 324x
Run:  [123/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.884395ms GPU, 5.908577ms CPU, 2.33s total GPU, 2.35s total wall, 396x 
Pass: Batch: 5.882153ms GPU, 2.33s total GPU, 2.33s total wall, 396x
Run:  [124/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=Native_FP64]
Pass: Cold: 7.222659ms GPU, 7.246822ms CPU, 2.96s total GPU, 2.98s total wall, 410x 
Pass: Batch: 7.220386ms GPU, 2.96s total GPU, 2.96s total wall, 410x
Run:  [125/527] bench_math [Device=0 Op=norm Domain=Narrow Method=Native_FP64]
Pass: Cold: 9.297566ms GPU, 9.322104ms CPU, 2.96s total GPU, 2.97s total wall, 318x 
Pass: Batch: 9.295379ms GPU, 2.96s total GPU, 2.96s total wall, 318x
Run:  [126/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.755055ms GPU, 8.779386ms CPU, 2.66s total GPU, 2.68s total wall, 304x 
Pass: Batch: 8.752875ms GPU, 2.66s total GPU, 2.66s total wall, 304x
Run:  [127/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 2.656256ms GPU, 2.681019ms CPU, 0.03s total GPU, 0.03s total wall, 10x 
Pass: Batch: 2.654172ms GPU, 0.52s total GPU, 0.52s total wall, 197x
Run:  [128/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.830796ms GPU, 5.855021ms CPU, 1.92s total GPU, 1.94s total wall, 330x 
Pass: Batch: 5.828636ms GPU, 1.92s total GPU, 1.92s total wall, 330x
Run:  [129/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 10.026028ms GPU, 10.050425ms CPU, 3.25s total GPU, 3.26s total wall, 324x 
Pass: Batch: 10.023731ms GPU, 3.25s total GPU, 3.25s total wall, 324x
Run:  [130/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=Native_FP64]
Pass: Cold: 17.452456ms GPU, 17.477099ms CPU, 8.31s total GPU, 8.33s total wall, 476x 
Pass: Batch: 17.450197ms GPU, 8.31s total GPU, 8.31s total wall, 476x
Run:  [131/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.235305ms GPU, 11.259586ms CPU, 3.51s total GPU, 3.52s total wall, 312x 
Pass: Batch: 11.233060ms GPU, 3.50s total GPU, 3.50s total wall, 312x
Run:  [132/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.232797ms GPU, 11.257103ms CPU, 3.57s total GPU, 3.59s total wall, 318x 
Pass: Batch: 11.230604ms GPU, 3.57s total GPU, 3.57s total wall, 318x
Run:  [133/527] bench_math [Device=0 Op=erf Domain=Narrow Method=Native_FP64]
Pass: Cold: 12.200293ms GPU, 12.224748ms CPU, 3.88s total GPU, 3.89s total wall, 318x 
Pass: Batch: 12.198084ms GPU, 3.88s total GPU, 3.88s total wall, 318x
Run:  [134/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=Native_FP64]
Pass: Cold: 16.565588ms GPU, 16.590111ms CPU, 5.00s total GPU, 5.02s total wall, 302x 
Pass: Batch: 16.563414ms GPU, 5.00s total GPU, 5.00s total wall, 302x
Run:  [135/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=Native_FP64]
Pass: Cold: 11.001122ms GPU, 11.025404ms CPU, 3.61s total GPU, 3.62s total wall, 328x 
Pass: Batch: 10.998884ms GPU, 3.61s total GPU, 3.61s total wall, 328x
Run:  [136/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 13.248215ms GPU, 13.272585ms CPU, 4.24s total GPU, 4.25s total wall, 320x 
Pass: Batch: 13.246048ms GPU, 4.24s total GPU, 4.24s total wall, 320x
Run:  [137/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 14.040826ms GPU, 14.065205ms CPU, 5.81s total GPU, 5.83s total wall, 414x 
Pass: Batch: 14.038583ms GPU, 5.81s total GPU, 5.81s total wall, 414x
Run:  [138/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=Native_FP64]
Pass: Cold: 19.514307ms GPU, 19.538914ms CPU, 6.91s total GPU, 6.92s total wall, 354x 
Pass: Batch: 19.511996ms GPU, 6.91s total GPU, 6.91s total wall, 354x
Run:  [139/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=Native_FP64]
Pass: Cold: 15.124121ms GPU, 15.148423ms CPU, 6.56s total GPU, 6.58s total wall, 434x 
Pass: Batch: 15.121906ms GPU, 6.56s total GPU, 6.56s total wall, 434x
Run:  [140/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 18.658965ms GPU, 18.683412ms CPU, 6.05s total GPU, 6.06s total wall, 324x 
Pass: Batch: 18.656867ms GPU, 6.04s total GPU, 6.04s total wall, 324x
Run:  [141/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=Native_FP64]
Pass: Cold: 8.656583ms GPU, 8.680946ms CPU, 2.67s total GPU, 2.68s total wall, 308x 
Pass: Batch: 8.654369ms GPU, 2.67s total GPU, 2.67s total wall, 308x
Run:  [142/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.385362ms GPU, 5.409586ms CPU, 1.63s total GPU, 1.64s total wall, 302x 
Pass: Batch: 5.383134ms GPU, 1.63s total GPU, 1.63s total wall, 302x
Run:  [143/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.607996ms GPU, 5.632302ms CPU, 1.72s total GPU, 1.73s total wall, 306x 
Pass: Batch: 5.605811ms GPU, 1.72s total GPU, 1.72s total wall, 306x
Run:  [144/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.653392ms GPU, 5.677583ms CPU, 1.81s total GPU, 1.82s total wall, 320x 
Pass: Batch: 5.651178ms GPU, 1.81s total GPU, 1.81s total wall, 320x
Run:  [145/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 5.919001ms GPU, 5.943310ms CPU, 1.81s total GPU, 1.82s total wall, 306x 
Pass: Batch: 5.916769ms GPU, 1.81s total GPU, 1.81s total wall, 306x
Run:  [146/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=Native_FP64]
Pass: Cold: 18.067666ms GPU, 18.092193ms CPU, 5.71s total GPU, 5.72s total wall, 316x 
Pass: Batch: 18.065464ms GPU, 5.71s total GPU, 5.71s total wall, 316x
Run:  [147/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=Native_FP64]
Pass: Cold: 19.582770ms GPU, 19.607251ms CPU, 6.54s total GPU, 6.56s total wall, 334x 
Pass: Batch: 19.580674ms GPU, 6.54s total GPU, 6.54s total wall, 334x
Run:  [148/527] bench_math [Device=0 Op=jn Domain=Narrow Method=Native_FP64]
Pass: Cold: 76.751276ms GPU, 76.776808ms CPU, 15.04s total GPU, 15.05s total wall, 196x 
Pass: Batch: 76.749076ms GPU, 15.04s total GPU, 15.04s total wall, 196x
Run:  [149/527] bench_math [Device=0 Op=yn Domain=Narrow Method=Native_FP64]
Pass: Cold: 43.036009ms GPU, 43.060920ms CPU, 15.02s total GPU, 15.04s total wall, 349x 
Pass: Batch: 43.033773ms GPU, 15.02s total GPU, 15.02s total wall, 349x
Run:  [150/527] bench_math [Device=0 Op=log Domain=Wide Method=Native_FP64]
Pass: Cold: 8.442295ms GPU, 8.466850ms CPU, 2.72s total GPU, 2.73s total wall, 322x 
Pass: Batch: 8.440638ms GPU, 2.72s total GPU, 2.72s total wall, 322x
Run:  [151/527] bench_math [Device=0 Op=log2 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.984576ms GPU, 9.008900ms CPU, 2.75s total GPU, 2.76s total wall, 306x 
Pass: Batch: 8.983268ms GPU, 2.75s total GPU, 2.75s total wall, 306x
Run:  [152/527] bench_math [Device=0 Op=log10 Domain=Wide Method=Native_FP64]
Pass: Cold: 8.984538ms GPU, 9.008947ms CPU, 2.88s total GPU, 2.89s total wall, 320x 
Pass: Batch: 8.983296ms GPU, 2.87s total GPU, 2.87s total wall, 320x
Run:  [153/527] bench_math [Device=0 Op=log1p Domain=Wide Method=Native_FP64]
Pass: Cold: 14.405060ms GPU, 14.429785ms CPU, 4.44s total GPU, 4.45s total wall, 308x 
Pass: Batch: 14.403903ms GPU, 4.44s total GPU, 4.44s total wall, 308x
Run:  [154/527] bench_math [Device=0 Op=exp Domain=Wide Method=Native_FP64]
Pass: Cold: 4.591616ms GPU, 4.616158ms CPU, 0.05s total GPU, 0.05s total wall, 10x 
Pass: Batch: 4.590062ms GPU, 0.52s total GPU, 0.52s total wall, 114x
Run:  [155/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=Native_FP64]
Pass: Cold: 4.858156ms GPU, 4.882653ms CPU, 1.74s total GPU, 1.76s total wall, 358x 
Pass: Batch: 4.856626ms GPU, 1.74s total GPU, 1.74s total wall, 358x
Run:  [156/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=Native_FP64]
Pass: Cold: 5.127636ms GPU, 5.152036ms CPU, 1.56s total GPU, 1.57s total wall, 304x 
Pass: Batch: 5.126134ms GPU, 1.56s total GPU, 1.56s total wall, 304x
Run:  [157/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=Native_FP64]
Pass: Cold: 6.143191ms GPU, 6.167648ms CPU, 2.86s total GPU, 2.88s total wall, 466x 
Pass: Batch: 6.141708ms GPU, 2.86s total GPU, 2.86s total wall, 466x
Run:  [158/527] bench_math [Device=0 Op=sin Domain=Wide Method=Native_FP64]
Pass: Cold: 5.282252ms GPU, 5.306849ms CPU, 1.99s total GPU, 2.00s total wall, 376x 
Pass: Batch: 5.281016ms GPU, 1.99s total GPU, 1.99s total wall, 376x
Run:  [159/527] bench_math [Device=0 Op=cos Domain=Wide Method=Native_FP64]
Pass: Cold: 5.283629ms GPU, 5.307949ms CPU, 2.10s total GPU, 2.12s total wall, 398x 
Pass: Batch: 5.282391ms GPU, 2.10s total GPU, 2.10s total wall, 398x
Run:  [160/527] bench_math [Device=0 Op=tan Domain=Wide Method=Native_FP64]
Pass: Cold: 9.093268ms GPU, 9.117771ms CPU, 2.96s total GPU, 2.98s total wall, 326x 
Pass: Batch: 9.092579ms GPU, 2.96s total GPU, 2.96s total wall, 326x
Run:  [161/527] bench_math [Device=0 Op=sincos Domain=Wide Method=Native_FP64]
Pass: Cold: 6.952963ms GPU, 6.977785ms CPU, 2.13s total GPU, 2.14s total wall, 306x 
Pass: Batch: 6.951544ms GPU, 2.13s total GPU, 2.13s total wall, 306x
Run:  [162/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=Native_FP64]
Pass: Cold: 5.225738ms GPU, 5.250133ms CPU, 1.81s total GPU, 1.82s total wall, 346x 
Pass: Batch: 5.224244ms GPU, 1.81s total GPU, 1.81s total wall, 346x
Run:  [163/527] bench_math [Device=0 Op=cospi Domain=Wide Method=Native_FP64]
Pass: Cold: 4.757509ms GPU, 4.781922ms CPU, 1.86s total GPU, 1.87s total wall, 390x 
Pass: Batch: 4.756052ms GPU, 1.85s total GPU, 1.85s total wall, 390x
Run:  [164/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=Native_FP64]
Pass: Cold: 7.460319ms GPU, 7.484677ms CPU, 3.22s total GPU, 3.24s total wall, 432x 
Pass: Batch: 7.458724ms GPU, 3.22s total GPU, 3.22s total wall, 432x
Run:  [165/527] bench_math [Device=0 Op=atan Domain=Wide Method=Native_FP64]
Pass: Cold: 7.986406ms GPU, 8.010863ms CPU, 4.95s total GPU, 4.98s total wall, 620x 
Pass: Batch: 7.984869ms GPU, 4.95s total GPU, 4.95s total wall, 620x
Run:  [166/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=Native_FP64]
Pass: Cold: 10.340465ms GPU, 10.364999ms CPU, 3.74s total GPU, 3.76s total wall, 362x 
Pass: Batch: 10.338943ms GPU, 3.74s total GPU, 3.74s total wall, 362x
Run:  [167/527] bench_math [Device=0 Op=asin Domain=Wide Method=Native_FP64]
Pass: Cold: 11.637760ms GPU, 11.662939ms CPU, 0.12s total GPU, 0.12s total wall, 10x 
Pass: Batch: 11.635917ms GPU, 0.52s total GPU, 0.52s total wall, 45x
Run:  [168/527] bench_math [Device=0 Op=acos Domain=Wide Method=Native_FP64]
Pass: Cold: 12.441877ms GPU, 12.466524ms CPU, 3.91s total GPU, 3.92s total wall, 314x 
Pass: Batch: 12.440198ms GPU, 3.91s total GPU, 3.91s total wall, 314x
Run:  [169/527] bench_math [Device=0 Op=pow Domain=Wide Method=Native_FP64]
Pass: Cold: 22.946702ms GPU, 22.971523ms CPU, 7.07s total GPU, 7.08s total wall, 308x 
Pass: Batch: 22.945576ms GPU, 7.07s total GPU, 7.07s total wall, 308x
Run:  [170/527] bench_math [Device=0 Op=powi Domain=Wide Method=Native_FP64]
Pass: Cold: 23.221949ms GPU, 23.246680ms CPU, 7.43s total GPU, 7.45s total wall, 320x 
Pass: Batch: 23.220433ms GPU, 7.43s total GPU, 7.43s total wall, 320x
Run:  [171/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 4.421615ms GPU, 4.446037ms CPU, 1.36s total GPU, 1.38s total wall, 308x 
Pass: Batch: 4.419960ms GPU, 1.36s total GPU, 1.36s total wall, 308x
Run:  [172/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=Native_FP64]
Pass: Cold: 4.704801ms GPU, 4.729164ms CPU, 2.04s total GPU, 2.06s total wall, 434x 
Pass: Batch: 4.703376ms GPU, 2.04s total GPU, 2.04s total wall, 434x
Run:  [173/527] bench_math [Device=0 Op=hypot Domain=Wide Method=Native_FP64]
Pass: Cold: 4.272075ms GPU, 4.296691ms CPU, 1.49s total GPU, 1.50s total wall, 348x 
Pass: Batch: 4.270695ms GPU, 1.49s total GPU, 1.49s total wall, 348x
Run:  [174/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=Native_FP64]
Pass: Cold: 3.450380ms GPU, 3.474763ms CPU, 1.20s total GPU, 1.22s total wall, 348x 
Pass: Batch: 3.448473ms GPU, 1.20s total GPU, 1.20s total wall, 348x
Run:  [175/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 6.145634ms GPU, 6.170144ms CPU, 1.87s total GPU, 1.88s total wall, 304x 
Pass: Batch: 6.143629ms GPU, 1.87s total GPU, 1.87s total wall, 304x
Run:  [176/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 7.483228ms GPU, 7.507712ms CPU, 2.24s total GPU, 2.26s total wall, 300x 
Pass: Batch: 7.482006ms GPU, 2.24s total GPU, 2.24s total wall, 300x
Run:  [177/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=Native_FP64]
Pass: Cold: 6.171765ms GPU, 6.196103ms CPU, 3.68s total GPU, 3.71s total wall, 596x 
Pass: Batch: 6.170045ms GPU, 3.68s total GPU, 3.68s total wall, 596x
Run:  [178/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=Native_FP64]
Pass: Cold: 7.508066ms GPU, 7.532471ms CPU, 3.54s total GPU, 3.57s total wall, 472x 
Pass: Batch: 7.506222ms GPU, 3.54s total GPU, 3.54s total wall, 472x
Run:  [179/527] bench_math [Device=0 Op=norm Domain=Wide Method=Native_FP64]
Pass: Cold: 9.572131ms GPU, 9.596410ms CPU, 2.97s total GPU, 2.98s total wall, 310x 
Pass: Batch: 9.570168ms GPU, 2.97s total GPU, 2.97s total wall, 310x
Run:  [180/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=Native_FP64]
Pass: Cold: 9.029310ms GPU, 9.053649ms CPU, 2.73s total GPU, 2.74s total wall, 302x 
Pass: Batch: 9.027875ms GPU, 2.73s total GPU, 2.73s total wall, 302x
Run:  [181/527] bench_math [Device=0 Op=sinh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.752370ms GPU, 10.777009ms CPU, 2.71s total GPU, 2.72s total wall, 252x 
Pass: Batch: 10.750923ms GPU, 2.71s total GPU, 2.71s total wall, 252x
Run:  [182/527] bench_math [Device=0 Op=cosh Domain=Wide Method=Native_FP64]
Pass: Cold: 6.116086ms GPU, 6.140493ms CPU, 3.06s total GPU, 3.08s total wall, 500x 
Pass: Batch: 6.114556ms GPU, 3.06s total GPU, 3.06s total wall, 500x
Run:  [183/527] bench_math [Device=0 Op=tanh Domain=Wide Method=Native_FP64]
Pass: Cold: 10.330373ms GPU, 10.354885ms CPU, 3.12s total GPU, 3.13s total wall, 302x 
Pass: Batch: 10.328783ms GPU, 3.12s total GPU, 3.12s total wall, 302x
Run:  [184/527] bench_math [Device=0 Op=asinh Domain=Wide Method=Native_FP64]
Pass: Cold: 17.756910ms GPU, 17.781503ms CPU, 5.72s total GPU, 5.73s total wall, 322x 
Pass: Batch: 17.755674ms GPU, 5.72s total GPU, 5.72s total wall, 322x
Run:  [185/527] bench_math [Device=0 Op=acosh Domain=Wide Method=Native_FP64]
Pass: Cold: 17.204739ms GPU, 17.229477ms CPU, 5.20s total GPU, 5.21s total wall, 302x 
Pass: Batch: 17.203464ms GPU, 5.20s total GPU, 5.20s total wall, 302x
Run:  [186/527] bench_math [Device=0 Op=atanh Domain=Wide Method=Native_FP64]
Pass: Cold: 11.525628ms GPU, 11.550312ms CPU, 3.46s total GPU, 3.47s total wall, 300x 
Pass: Batch: 11.523567ms GPU, 3.46s total GPU, 3.46s total wall, 300x
Run:  [187/527] bench_math [Device=0 Op=erf Domain=Wide Method=Native_FP64]
Pass: Cold: 12.484118ms GPU, 12.508650ms CPU, 4.17s total GPU, 4.18s total wall, 334x 
Pass: Batch: 12.482615ms GPU, 4.17s total GPU, 4.17s total wall, 334x
Run:  [188/527] bench_math [Device=0 Op=erfc Domain=Wide Method=Native_FP64]
Pass: Cold: 16.856877ms GPU, 16.881558ms CPU, 5.33s total GPU, 5.34s total wall, 316x 
Pass: Batch: 16.855296ms GPU, 5.33s total GPU, 5.33s total wall, 316x
Run:  [189/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=Native_FP64]
Pass: Cold: 20.241332ms GPU, 20.266009ms CPU, 6.88s total GPU, 6.90s total wall, 340x 
Pass: Batch: 20.239836ms GPU, 6.88s total GPU, 6.88s total wall, 340x
Run:  [190/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 13.536566ms GPU, 13.561151ms CPU, 4.12s total GPU, 4.13s total wall, 304x 
Pass: Batch: 13.534838ms GPU, 4.11s total GPU, 4.11s total wall, 304x
Run:  [191/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=Native_FP64]
Pass: Cold: 14.328805ms GPU, 14.353363ms CPU, 5.99s total GPU, 6.01s total wall, 418x 
Pass: Batch: 14.326953ms GPU, 5.99s total GPU, 5.99s total wall, 418x
Run:  [192/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=Native_FP64]
Pass: Cold: 19.801714ms GPU, 19.826436ms CPU, 6.77s total GPU, 6.79s total wall, 342x 
Pass: Batch: 19.800151ms GPU, 6.77s total GPU, 6.77s total wall, 342x
Run:  [193/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=Native_FP64]
Pass: Cold: 15.410446ms GPU, 15.434987ms CPU, 4.62s total GPU, 4.64s total wall, 300x 
Pass: Batch: 15.408743ms GPU, 4.62s total GPU, 4.62s total wall, 300x
Run:  [194/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 45.181256ms GPU, 45.206417ms CPU, 13.83s total GPU, 13.84s total wall, 306x 
Pass: Batch: 45.180034ms GPU, 13.83s total GPU, 13.83s total wall, 306x
Run:  [195/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=Native_FP64]
Pass: Cold: 76.779952ms GPU, 76.805460ms CPU, 15.05s total GPU, 15.06s total wall, 196x 
Pass: Batch: 76.779057ms GPU, 15.05s total GPU, 15.05s total wall, 196x
Run:  [196/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=Native_FP64]
Pass: Cold: 17.364689ms GPU, 17.389362ms CPU, 6.46s total GPU, 6.48s total wall, 372x 
Pass: Batch: 17.363233ms GPU, 6.46s total GPU, 6.46s total wall, 372x
Run:  [197/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=Native_FP64]
Pass: Cold: 17.602365ms GPU, 17.627128ms CPU, 5.46s total GPU, 5.47s total wall, 310x 
Pass: Batch: 17.600994ms GPU, 5.46s total GPU, 5.46s total wall, 310x
Run:  [198/527] bench_math [Device=0 Op=j0 Domain=Wide Method=Native_FP64]
Pass: Cold: 26.805809ms GPU, 26.830621ms CPU, 8.95s total GPU, 8.97s total wall, 334x 
Pass: Batch: 26.803681ms GPU, 8.95s total GPU, 8.95s total wall, 334x
Run:  [199/527] bench_math [Device=0 Op=j1 Domain=Wide Method=Native_FP64]
Pass: Cold: 27.339985ms GPU, 27.364799ms CPU, 8.42s total GPU, 8.43s total wall, 308x 
Pass: Batch: 27.338618ms GPU, 8.42s total GPU, 8.42s total wall, 308x
Run:  [200/527] bench_math [Device=0 Op=y0 Domain=Wide Method=Native_FP64]
Pass: Cold: 36.786519ms GPU, 36.811535ms CPU, 11.85s total GPU, 11.86s total wall, 322x 
Pass: Batch: 36.790736ms GPU, 11.85s total GPU, 11.85s total wall, 322x
Run:  [201/527] bench_math [Device=0 Op=y1 Domain=Wide Method=Native_FP64]
Pass: Cold: 41.979457ms GPU, 42.004719ms CPU, 14.99s total GPU, 15.00s total wall, 357x 
Pass: Batch: 41.978071ms GPU, 14.99s total GPU, 14.99s total wall, 357x
Run:  [202/527] bench_math [Device=0 Op=jn Domain=Wide Method=Native_FP64]
Pass: Cold: 123.343754ms GPU, 123.370148ms CPU, 15.05s total GPU, 15.05s total wall, 122x 
Pass: Batch: 123.342716ms GPU, 15.05s total GPU, 15.05s total wall, 122x
Run:  [203/527] bench_math [Device=0 Op=yn Domain=Wide Method=Native_FP64]
Pass: Cold: 84.628486ms GPU, 84.654240ms CPU, 15.06s total GPU, 15.07s total wall, 178x 
Pass: Batch: 84.644999ms GPU, 15.07s total GPU, 15.07s total wall, 178x
Run:  [204/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.898332ms GPU, 3.922877ms CPU, 2.01s total GPU, 2.03s total wall, 516x 
Pass: Batch: 3.896310ms GPU, 2.01s total GPU, 2.01s total wall, 516x
Run:  [205/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.084554ms GPU, 4.109102ms CPU, 2.57s total GPU, 2.60s total wall, 630x 
Pass: Batch: 4.096330ms GPU, 2.58s total GPU, 2.58s total wall, 630x
Run:  [206/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.198344ms GPU, 4.222915ms CPU, 1.85s total GPU, 1.87s total wall, 440x 
Pass: Batch: 4.206129ms GPU, 1.85s total GPU, 1.85s total wall, 440x
Run:  [207/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.860489ms GPU, 4.885043ms CPU, 2.39s total GPU, 2.41s total wall, 492x 
Pass: Batch: 4.870500ms GPU, 2.40s total GPU, 2.40s total wall, 492x
Run:  [208/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.829854ms GPU, 2.854270ms CPU, 0.97s total GPU, 0.99s total wall, 344x 
Pass: Batch: 2.827687ms GPU, 0.97s total GPU, 0.97s total wall, 344x
Run:  [209/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.927977ms GPU, 2.952717ms CPU, 1.45s total GPU, 1.48s total wall, 496x 
Pass: Batch: 2.938527ms GPU, 1.46s total GPU, 1.46s total wall, 496x
Run:  [210/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.893593ms GPU, 2.917917ms CPU, 1.17s total GPU, 1.19s total wall, 404x 
Pass: Batch: 2.897291ms GPU, 1.17s total GPU, 1.17s total wall, 404x
Run:  [211/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.154012ms GPU, 3.178571ms CPU, 1.29s total GPU, 1.31s total wall, 410x 
Pass: Batch: 3.152978ms GPU, 1.29s total GPU, 1.29s total wall, 410x
Run:  [212/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.103696ms GPU, 3.128148ms CPU, 1.33s total GPU, 1.35s total wall, 430x 
Pass: Batch: 3.096990ms GPU, 1.33s total GPU, 1.33s total wall, 430x
Run:  [213/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.758649ms GPU, 2.783124ms CPU, 1.66s total GPU, 1.69s total wall, 602x 
Pass: Batch: 2.765036ms GPU, 1.66s total GPU, 1.66s total wall, 602x
Run:  [214/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.715175ms GPU, 3.739720ms CPU, 1.37s total GPU, 1.38s total wall, 368x 
Pass: Batch: 3.715932ms GPU, 1.37s total GPU, 1.37s total wall, 368x
Run:  [215/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.105354ms GPU, 4.129767ms CPU, 1.91s total GPU, 1.93s total wall, 466x 
Pass: Batch: 4.126320ms GPU, 1.92s total GPU, 1.92s total wall, 466x
Run:  [216/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.890456ms GPU, 2.915050ms CPU, 1.30s total GPU, 1.32s total wall, 450x 
Pass: Batch: 2.898769ms GPU, 1.30s total GPU, 1.30s total wall, 450x
Run:  [217/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.395312ms GPU, 3.419806ms CPU, 1.29s total GPU, 1.31s total wall, 380x 
Pass: Batch: 3.397605ms GPU, 1.29s total GPU, 1.29s total wall, 380x
Run:  [218/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.461834ms GPU, 4.486507ms CPU, 2.08s total GPU, 2.10s total wall, 466x 
Pass: Batch: 4.468290ms GPU, 2.08s total GPU, 2.08s total wall, 466x
Run:  [219/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.647851ms GPU, 3.672400ms CPU, 1.45s total GPU, 1.47s total wall, 398x 
Pass: Batch: 3.640410ms GPU, 1.45s total GPU, 1.45s total wall, 398x
Run:  [220/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.931640ms GPU, 3.956088ms CPU, 1.53s total GPU, 1.54s total wall, 388x 
Pass: Batch: 3.929289ms GPU, 1.52s total GPU, 1.52s total wall, 388x
Run:  [221/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.589474ms GPU, 7.613664ms CPU, 4.20s total GPU, 4.23s total wall, 554x 
Pass: Batch: 7.600821ms GPU, 4.21s total GPU, 4.21s total wall, 554x
Run:  [222/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.986003ms GPU, 7.010412ms CPU, 3.02s total GPU, 3.04s total wall, 432x 
Pass: Batch: 6.990087ms GPU, 3.02s total GPU, 3.02s total wall, 432x
Run:  [223/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 10.494861ms GPU, 10.519781ms CPU, 8.21s total GPU, 8.24s total wall, 782x 
Pass: Batch: 10.519484ms GPU, 8.23s total GPU, 8.23s total wall, 782x
Run:  [224/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.064017ms GPU, 2.088247ms CPU, 0.63s total GPU, 0.64s total wall, 304x 
Pass: Batch: 2.074186ms GPU, 0.63s total GPU, 0.63s total wall, 304x
Run:  [225/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.004480ms GPU, 2.028474ms CPU, 0.82s total GPU, 0.84s total wall, 408x 
Pass: Batch: 2.006583ms GPU, 0.82s total GPU, 0.82s total wall, 408x
Run:  [226/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.288999ms GPU, 2.312846ms CPU, 1.27s total GPU, 1.30s total wall, 556x 
Pass: Batch: 2.289565ms GPU, 1.27s total GPU, 1.27s total wall, 556x
Run:  [227/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 1.936304ms GPU, 1.960278ms CPU, 0.97s total GPU, 0.99s total wall, 500x 
Pass: Batch: 1.929048ms GPU, 0.96s total GPU, 0.96s total wall, 500x
Run:  [228/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.152008ms GPU, 2.176386ms CPU, 0.65s total GPU, 0.66s total wall, 300x 
Pass: Batch: 2.160401ms GPU, 0.65s total GPU, 0.65s total wall, 300x
Run:  [229/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.162145ms GPU, 2.186411ms CPU, 0.50s total GPU, 0.51s total wall, 230x 
Pass: Batch: 2.159273ms GPU, 0.52s total GPU, 0.52s total wall, 242x
Run:  [230/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.491330ms GPU, 2.515518ms CPU, 0.78s total GPU, 0.80s total wall, 314x 
Pass: Batch: 2.488604ms GPU, 0.78s total GPU, 0.78s total wall, 314x
Run:  [231/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.403418ms GPU, 2.427814ms CPU, 0.99s total GPU, 1.00s total wall, 410x 
Pass: Batch: 2.404507ms GPU, 0.99s total GPU, 0.99s total wall, 410x
Run:  [232/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.769880ms GPU, 2.793973ms CPU, 1.77s total GPU, 1.80s total wall, 638x 
Pass: Batch: 2.775528ms GPU, 1.77s total GPU, 1.77s total wall, 638x
Run:  [233/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.542637ms GPU, 2.566908ms CPU, 0.81s total GPU, 0.83s total wall, 320x 
Pass: Batch: 2.538493ms GPU, 0.81s total GPU, 0.81s total wall, 320x
Run:  [234/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.854753ms GPU, 2.878903ms CPU, 1.43s total GPU, 1.46s total wall, 502x 
Pass: Batch: 2.852054ms GPU, 1.43s total GPU, 1.43s total wall, 502x
Run:  [235/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 2.048685ms GPU, 2.073121ms CPU, 0.70s total GPU, 0.72s total wall, 344x 
Pass: Batch: 2.056516ms GPU, 0.71s total GPU, 0.71s total wall, 344x
Run:  [236/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.613874ms GPU, 3.638722ms CPU, 1.50s total GPU, 1.52s total wall, 414x 
Pass: Batch: 3.615808ms GPU, 1.50s total GPU, 1.50s total wall, 414x
Run:  [237/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.228794ms GPU, 4.253232ms CPU, 2.17s total GPU, 2.19s total wall, 512x 
Pass: Batch: 4.235722ms GPU, 2.17s total GPU, 2.17s total wall, 512x
Run:  [238/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.423059ms GPU, 6.447563ms CPU, 4.48s total GPU, 4.52s total wall, 698x 
Pass: Batch: 6.432372ms GPU, 4.49s total GPU, 4.49s total wall, 698x
Run:  [239/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.354398ms GPU, 7.379198ms CPU, 2.54s total GPU, 2.56s total wall, 346x 
Pass: Batch: 7.354525ms GPU, 2.54s total GPU, 2.54s total wall, 346x
Run:  [240/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 7.108329ms GPU, 7.132860ms CPU, 2.74s total GPU, 2.76s total wall, 386x 
Pass: Batch: 7.120883ms GPU, 2.75s total GPU, 2.75s total wall, 386x
Run:  [241/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.554206ms GPU, 4.578679ms CPU, 2.36s total GPU, 2.38s total wall, 518x 
Pass: Batch: 4.562638ms GPU, 2.36s total GPU, 2.36s total wall, 518x
Run:  [242/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.959812ms GPU, 4.984305ms CPU, 3.23s total GPU, 3.26s total wall, 652x 
Pass: Batch: 4.970139ms GPU, 3.24s total GPU, 3.24s total wall, 652x
Run:  [243/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.964292ms GPU, 3.988807ms CPU, 1.47s total GPU, 1.49s total wall, 372x 
Pass: Batch: 3.967180ms GPU, 1.48s total GPU, 1.48s total wall, 372x
Run:  [244/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.902935ms GPU, 4.927361ms CPU, 0.89s total GPU, 0.90s total wall, 182x 
Pass: Batch: 4.915661ms GPU, 0.89s total GPU, 0.89s total wall, 182x
Run:  [245/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.829963ms GPU, 5.854304ms CPU, 2.34s total GPU, 2.36s total wall, 402x 
Pass: Batch: 5.814705ms GPU, 2.34s total GPU, 2.34s total wall, 402x
Run:  [246/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 5.162388ms GPU, 5.187007ms CPU, 2.16s total GPU, 2.18s total wall, 418x 
Pass: Batch: 5.169581ms GPU, 2.16s total GPU, 2.16s total wall, 418x
Run:  [247/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.438659ms GPU, 6.462942ms CPU, 2.32s total GPU, 2.33s total wall, 360x 
Pass: Batch: 6.432426ms GPU, 2.32s total GPU, 2.32s total wall, 360x
Run:  [248/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 12.629920ms GPU, 12.654681ms CPU, 6.21s total GPU, 6.24s total wall, 492x 
Pass: Batch: 12.625210ms GPU, 6.21s total GPU, 6.21s total wall, 492x
Run:  [249/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.679205ms GPU, 6.703767ms CPU, 3.10s total GPU, 3.12s total wall, 464x 
Pass: Batch: 6.684454ms GPU, 3.10s total GPU, 3.10s total wall, 464x
Run:  [250/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.453639ms GPU, 3.477824ms CPU, 1.24s total GPU, 1.26s total wall, 360x 
Pass: Batch: 3.458540ms GPU, 1.25s total GPU, 1.25s total wall, 360x
Run:  [251/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 3.914163ms GPU, 3.938404ms CPU, 2.22s total GPU, 2.25s total wall, 568x 
Pass: Batch: 3.921370ms GPU, 2.23s total GPU, 2.23s total wall, 568x
Run:  [252/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.492686ms GPU, 4.517159ms CPU, 1.53s total GPU, 1.54s total wall, 340x 
Pass: Batch: 4.498113ms GPU, 1.53s total GPU, 1.53s total wall, 340x
Run:  [253/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 4.945301ms GPU, 4.969749ms CPU, 3.25s total GPU, 3.29s total wall, 658x 
Pass: Batch: 4.954292ms GPU, 3.26s total GPU, 3.26s total wall, 658x
Run:  [254/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.335136ms GPU, 6.359647ms CPU, 3.08s total GPU, 3.10s total wall, 486x 
Pass: Batch: 6.347508ms GPU, 3.08s total GPU, 3.08s total wall, 486x
Run:  [255/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 6.531519ms GPU, 6.556217ms CPU, 2.86s total GPU, 2.88s total wall, 438x 
Pass: Batch: 6.530635ms GPU, 2.86s total GPU, 2.86s total wall, 438x
Run:  [256/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 38.546895ms GPU, 38.571950ms CPU, 13.57s total GPU, 13.59s total wall, 352x 
Pass: Batch: 38.544607ms GPU, 13.57s total GPU, 13.57s total wall, 352x
Run:  [257/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact]
Pass: Cold: 23.685083ms GPU, 23.710394ms CPU, 9.19s total GPU, 9.21s total wall, 388x 
Pass: Batch: 23.703766ms GPU, 9.20s total GPU, 9.20s total wall, 388x
Run:  [258/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.181431ms GPU, 5.205810ms CPU, 2.28s total GPU, 2.30s total wall, 440x 
Pass: Batch: 5.170416ms GPU, 2.27s total GPU, 2.28s total wall, 440x
Run:  [259/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.387046ms GPU, 5.411640ms CPU, 2.83s total GPU, 2.86s total wall, 526x 
Pass: Batch: 5.383493ms GPU, 2.83s total GPU, 2.83s total wall, 526x
Run:  [260/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.579297ms GPU, 5.603794ms CPU, 3.12s total GPU, 3.15s total wall, 560x 
Pass: Batch: 5.576397ms GPU, 3.12s total GPU, 3.12s total wall, 560x
Run:  [261/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.912242ms GPU, 8.936814ms CPU, 3.40s total GPU, 3.42s total wall, 382x 
Pass: Batch: 8.910773ms GPU, 3.40s total GPU, 3.40s total wall, 382x
Run:  [262/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.088070ms GPU, 3.112339ms CPU, 0.98s total GPU, 0.99s total wall, 316x 
Pass: Batch: 3.085176ms GPU, 0.97s total GPU, 0.97s total wall, 316x
Run:  [263/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.258736ms GPU, 3.283177ms CPU, 1.97s total GPU, 2.00s total wall, 606x 
Pass: Batch: 3.263579ms GPU, 1.98s total GPU, 1.98s total wall, 606x
Run:  [264/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.150450ms GPU, 3.174877ms CPU, 1.81s total GPU, 1.84s total wall, 576x 
Pass: Batch: 3.150862ms GPU, 1.81s total GPU, 1.81s total wall, 576x
Run:  [265/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.891916ms GPU, 3.916462ms CPU, 1.60s total GPU, 1.62s total wall, 412x 
Pass: Batch: 3.883992ms GPU, 1.60s total GPU, 1.60s total wall, 412x
Run:  [266/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.639318ms GPU, 3.663857ms CPU, 1.35s total GPU, 1.37s total wall, 372x 
Pass: Batch: 3.637743ms GPU, 1.35s total GPU, 1.35s total wall, 372x
Run:  [267/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.512383ms GPU, 3.536919ms CPU, 1.59s total GPU, 1.62s total wall, 454x 
Pass: Batch: 3.509932ms GPU, 1.59s total GPU, 1.59s total wall, 454x
Run:  [268/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.543071ms GPU, 4.567443ms CPU, 2.95s total GPU, 2.98s total wall, 650x 
Pass: Batch: 4.548354ms GPU, 2.96s total GPU, 2.96s total wall, 650x
Run:  [269/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.047979ms GPU, 5.072612ms CPU, 2.60s total GPU, 2.63s total wall, 516x 
Pass: Batch: 5.046288ms GPU, 2.60s total GPU, 2.60s total wall, 516x
Run:  [270/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.471123ms GPU, 3.495540ms CPU, 1.33s total GPU, 1.35s total wall, 384x 
Pass: Batch: 3.467235ms GPU, 1.33s total GPU, 1.33s total wall, 384x
Run:  [271/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.433630ms GPU, 3.458048ms CPU, 1.78s total GPU, 1.80s total wall, 518x 
Pass: Batch: 3.430754ms GPU, 1.78s total GPU, 1.78s total wall, 518x
Run:  [272/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.856555ms GPU, 4.881209ms CPU, 2.48s total GPU, 2.50s total wall, 510x 
Pass: Batch: 4.857464ms GPU, 2.48s total GPU, 2.48s total wall, 510x
Run:  [273/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.216498ms GPU, 4.241010ms CPU, 1.77s total GPU, 1.79s total wall, 420x 
Pass: Batch: 4.208462ms GPU, 1.77s total GPU, 1.77s total wall, 420x
Run:  [274/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.511459ms GPU, 4.535896ms CPU, 1.96s total GPU, 1.98s total wall, 434x 
Pass: Batch: 4.510029ms GPU, 1.96s total GPU, 1.96s total wall, 434x
Run:  [275/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.057341ms GPU, 8.081699ms CPU, 3.14s total GPU, 3.16s total wall, 390x 
Pass: Batch: 8.055666ms GPU, 3.14s total GPU, 3.14s total wall, 390x
Run:  [276/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact]
Pass: Cold: 8.732031ms GPU, 8.756576ms CPU, 5.26s total GPU, 5.29s total wall, 602x 
Pass: Batch: 8.730364ms GPU, 5.26s total GPU, 5.26s total wall, 602x
Run:  [277/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact]
Pass: Cold: 13.329864ms GPU, 13.354570ms CPU, 10.66s total GPU, 10.70s total wall, 800x 
Pass: Batch: 13.319558ms GPU, 10.66s total GPU, 10.66s total wall, 800x
Run:  [278/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.283332ms GPU, 2.307632ms CPU, 0.84s total GPU, 0.86s total wall, 370x 
Pass: Batch: 2.287926ms GPU, 0.85s total GPU, 0.85s total wall, 370x
Run:  [279/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.080105ms GPU, 2.103992ms CPU, 1.50s total GPU, 1.53s total wall, 720x 
Pass: Batch: 2.081732ms GPU, 1.50s total GPU, 1.50s total wall, 720x
Run:  [280/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.382576ms GPU, 2.407056ms CPU, 1.58s total GPU, 1.61s total wall, 662x 
Pass: Batch: 2.392803ms GPU, 1.58s total GPU, 1.58s total wall, 662x
Run:  [281/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.111786ms GPU, 2.135850ms CPU, 0.96s total GPU, 0.98s total wall, 454x 
Pass: Batch: 2.103970ms GPU, 0.96s total GPU, 0.96s total wall, 454x
Run:  [282/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.422482ms GPU, 2.446681ms CPU, 1.06s total GPU, 1.08s total wall, 438x 
Pass: Batch: 2.420198ms GPU, 1.06s total GPU, 1.06s total wall, 438x
Run:  [283/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.443238ms GPU, 2.467196ms CPU, 1.45s total GPU, 1.47s total wall, 592x 
Pass: Batch: 2.440763ms GPU, 1.44s total GPU, 1.44s total wall, 592x
Run:  [284/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.788702ms GPU, 2.812913ms CPU, 0.91s total GPU, 0.93s total wall, 328x 
Pass: Batch: 2.786273ms GPU, 0.91s total GPU, 0.91s total wall, 328x
Run:  [285/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 2.728659ms GPU, 2.752742ms CPU, 0.93s total GPU, 0.94s total wall, 340x 
Pass: Batch: 2.726283ms GPU, 0.93s total GPU, 0.93s total wall, 340x
Run:  [286/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.101141ms GPU, 3.125320ms CPU, 1.25s total GPU, 1.27s total wall, 404x 
Pass: Batch: 3.098753ms GPU, 1.25s total GPU, 1.25s total wall, 404x
Run:  [287/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.456044ms GPU, 3.480042ms CPU, 1.47s total GPU, 1.48s total wall, 424x 
Pass: Batch: 3.453669ms GPU, 1.46s total GPU, 1.46s total wall, 424x
Run:  [288/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact]
Pass: Cold: 3.773419ms GPU, 3.797727ms CPU, 1.27s total GPU, 1.28s total wall, 336x 
Pass: Batch: 3.770798ms GPU, 1.27s total GPU, 1.27s total wall, 336x
Run:  [289/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.450584ms GPU, 5.475144ms CPU, 2.39s total GPU, 2.41s total wall, 438x 
Pass: Batch: 5.448140ms GPU, 2.39s total GPU, 2.39s total wall, 438x
Run:  [290/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 4.002816ms GPU, 4.027213ms CPU, 1.31s total GPU, 1.33s total wall, 328x 
Pass: Batch: 4.000593ms GPU, 1.31s total GPU, 1.31s total wall, 328x
Run:  [291/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 5.134980ms GPU, 5.159536ms CPU, 2.06s total GPU, 2.08s total wall, 402x 
Pass: Batch: 5.133154ms GPU, 2.06s total GPU, 2.06s total wall, 402x
Run:  [292/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.218428ms GPU, 7.243079ms CPU, 2.96s total GPU, 2.98s total wall, 410x 
Pass: Batch: 7.226635ms GPU, 2.96s total GPU, 2.96s total wall, 410x
Run:  [293/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 7.987110ms GPU, 8.011784ms CPU, 4.65s total GPU, 4.68s total wall, 582x 
Pass: Batch: 8.001812ms GPU, 4.66s total GPU, 4.66s total wall, 582x
Run:  [294/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact]
Pass: Cold: 6.482647ms GPU, 6.507140ms CPU, 3.73s total GPU, 3.76s total wall, 576x 
Pass: Batch: 6.484788ms GPU, 3.74s total GPU, 3.74s total wall, 576x
Run:  [295/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.323209ms GPU, 9.347856ms CPU, 4.05s total GPU, 4.07s total wall, 434x 
Pass: Batch: 9.320698ms GPU, 4.05s total GPU, 4.05s total wall, 434x
Run:  [296/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.119020ms GPU, 10.143714ms CPU, 5.67s total GPU, 5.69s total wall, 560x 
Pass: Batch: 10.119955ms GPU, 5.67s total GPU, 5.67s total wall, 560x
Run:  [297/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact]
Pass: Cold: 14.955179ms GPU, 14.979923ms CPU, 7.42s total GPU, 7.44s total wall, 496x 
Pass: Batch: 14.952033ms GPU, 7.42s total GPU, 7.42s total wall, 496x
Run:  [298/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 10.235050ms GPU, 10.259679ms CPU, 3.64s total GPU, 3.66s total wall, 356x 
Pass: Batch: 10.232265ms GPU, 3.64s total GPU, 3.64s total wall, 356x
Run:  [299/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 9.434038ms GPU, 9.458393ms CPU, 5.00s total GPU, 5.02s total wall, 530x 
Pass: Batch: 9.430876ms GPU, 5.00s total GPU, 5.00s total wall, 530x
Run:  [300/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.747767ms GPU, 11.772405ms CPU, 5.90s total GPU, 5.92s total wall, 502x 
Pass: Batch: 11.745382ms GPU, 5.90s total GPU, 5.90s total wall, 502x
Run:  [301/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact]
Pass: Cold: 11.631131ms GPU, 11.655771ms CPU, 5.23s total GPU, 5.26s total wall, 450x 
Pass: Batch: 11.627431ms GPU, 5.23s total GPU, 5.23s total wall, 450x
Run:  [302/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 30.129263ms GPU, 30.154383ms CPU, 15.00s total GPU, 15.03s total wall, 498x 
Pass: Batch: 30.122002ms GPU, 15.00s total GPU, 15.00s total wall, 498x
Run:  [303/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact]
Pass: Cold: 36.635841ms GPU, 36.661136ms CPU, 14.98s total GPU, 15.00s total wall, 409x 
Pass: Batch: 36.615253ms GPU, 14.98s total GPU, 14.98s total wall, 409x
Run:  [304/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.699953ms GPU, 12.724476ms CPU, 4.47s total GPU, 4.49s total wall, 352x 
Pass: Batch: 12.696267ms GPU, 4.47s total GPU, 4.47s total wall, 352x
Run:  [305/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 12.934223ms GPU, 12.958771ms CPU, 4.01s total GPU, 4.02s total wall, 310x 
Pass: Batch: 12.932043ms GPU, 4.01s total GPU, 4.01s total wall, 310x
Run:  [306/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 15.965588ms GPU, 15.990419ms CPU, 8.62s total GPU, 8.65s total wall, 540x 
Pass: Batch: 15.963801ms GPU, 8.62s total GPU, 8.62s total wall, 540x
Run:  [307/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 16.718025ms GPU, 16.742734ms CPU, 11.90s total GPU, 11.94s total wall, 712x 
Pass: Batch: 16.719844ms GPU, 11.90s total GPU, 11.90s total wall, 712x
Run:  [308/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 21.546538ms GPU, 21.571418ms CPU, 14.97s total GPU, 15.01s total wall, 695x 
Pass: Batch: 21.551451ms GPU, 14.98s total GPU, 14.98s total wall, 695x
Run:  [309/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact]
Pass: Cold: 18.256666ms GPU, 18.281551ms CPU, 12.52s total GPU, 12.56s total wall, 686x 
Pass: Batch: 18.254334ms GPU, 12.52s total GPU, 12.52s total wall, 686x
Run:  [310/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 107.207848ms GPU, 107.234669ms CPU, 15.01s total GPU, 15.02s total wall, 140x 
Pass: Batch: 107.188084ms GPU, 15.01s total GPU, 15.01s total wall, 140x
Run:  [311/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact]
Pass: Cold: 55.757881ms GPU, 55.783642ms CPU, 15.00s total GPU, 15.01s total wall, 269x 
Pass: Batch: 55.768437ms GPU, 15.00s total GPU, 15.00s total wall, 269x
Run:  [312/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.175485ms GPU, 2.199625ms CPU, 0.66s total GPU, 0.67s total wall, 302x 
Pass: Batch: 2.172630ms GPU, 0.66s total GPU, 0.66s total wall, 302x
Run:  [313/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.168815ms GPU, 2.192986ms CPU, 0.65s total GPU, 0.67s total wall, 302x 
Pass: Batch: 2.166058ms GPU, 0.65s total GPU, 0.65s total wall, 302x
Run:  [314/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.257920ms GPU, 2.282251ms CPU, 0.02s total GPU, 0.02s total wall, 10x 
Pass: Batch: 2.255360ms GPU, 0.52s total GPU, 0.52s total wall, 232x
Run:  [315/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.254796ms GPU, 2.279067ms CPU, 0.72s total GPU, 0.73s total wall, 318x 
Pass: Batch: 2.266428ms GPU, 0.72s total GPU, 0.72s total wall, 318x
Run:  [316/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.046905ms GPU, 2.071059ms CPU, 0.73s total GPU, 0.75s total wall, 358x 
Pass: Batch: 2.044247ms GPU, 0.73s total GPU, 0.73s total wall, 358x
Run:  [317/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.068025ms GPU, 2.092222ms CPU, 0.63s total GPU, 0.64s total wall, 304x 
Pass: Batch: 2.065320ms GPU, 0.63s total GPU, 0.63s total wall, 304x
Run:  [318/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.252978ms GPU, 2.277049ms CPU, 1.30s total GPU, 1.32s total wall, 576x 
Pass: Batch: 2.250313ms GPU, 1.30s total GPU, 1.30s total wall, 576x
Run:  [319/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.109780ms GPU, 2.133918ms CPU, 0.67s total GPU, 0.68s total wall, 316x 
Pass: Batch: 2.107120ms GPU, 0.67s total GPU, 0.67s total wall, 316x
Run:  [320/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.742511ms GPU, 1.766654ms CPU, 0.53s total GPU, 0.54s total wall, 304x 
Pass: Batch: 1.739800ms GPU, 0.53s total GPU, 0.53s total wall, 304x
Run:  [321/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.732672ms GPU, 1.757079ms CPU, 0.72s total GPU, 0.74s total wall, 418x 
Pass: Batch: 1.729962ms GPU, 0.72s total GPU, 0.72s total wall, 418x
Run:  [322/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.781069ms GPU, 2.805149ms CPU, 0.84s total GPU, 0.85s total wall, 302x 
Pass: Batch: 2.788996ms GPU, 0.84s total GPU, 0.84s total wall, 302x
Run:  [323/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.595525ms GPU, 2.619812ms CPU, 0.78s total GPU, 0.80s total wall, 302x 
Pass: Batch: 2.602835ms GPU, 0.79s total GPU, 0.79s total wall, 302x
Run:  [324/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.874576ms GPU, 5.899026ms CPU, 1.93s total GPU, 1.94s total wall, 328x 
Pass: Batch: 5.872528ms GPU, 1.93s total GPU, 1.93s total wall, 328x
Run:  [325/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 6.035057ms GPU, 6.059459ms CPU, 3.30s total GPU, 3.32s total wall, 546x 
Pass: Batch: 6.032573ms GPU, 3.29s total GPU, 3.29s total wall, 546x
Run:  [326/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 6.216128ms GPU, 6.240503ms CPU, 1.88s total GPU, 1.89s total wall, 302x 
Pass: Batch: 6.227639ms GPU, 1.88s total GPU, 1.88s total wall, 302x
Run:  [327/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.217886ms GPU, 4.242049ms CPU, 1.30s total GPU, 1.31s total wall, 308x 
Pass: Batch: 4.207054ms GPU, 1.30s total GPU, 1.30s total wall, 308x
Run:  [328/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.542207ms GPU, 3.566320ms CPU, 1.18s total GPU, 1.19s total wall, 332x 
Pass: Batch: 3.539049ms GPU, 1.17s total GPU, 1.18s total wall, 332x
Run:  [329/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.234270ms GPU, 5.258478ms CPU, 1.65s total GPU, 1.67s total wall, 316x 
Pass: Batch: 5.231564ms GPU, 1.65s total GPU, 1.65s total wall, 316x
Run:  [330/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.286902ms GPU, 5.311237ms CPU, 2.74s total GPU, 2.76s total wall, 518x 
Pass: Batch: 5.284293ms GPU, 2.74s total GPU, 2.74s total wall, 518x
Run:  [331/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 6.208971ms GPU, 6.233320ms CPU, 2.40s total GPU, 2.41s total wall, 386x 
Pass: Batch: 6.221039ms GPU, 2.40s total GPU, 2.40s total wall, 386x
Run:  [332/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 0.819648ms GPU, 0.843606ms CPU, 0.33s total GPU, 0.35s total wall, 400x 
Pass: Batch: 0.819653ms GPU, 0.52s total GPU, 0.52s total wall, 638x
Run:  [333/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.524851ms GPU, 1.548886ms CPU, 0.83s total GPU, 0.85s total wall, 542x 
Pass: Batch: 1.529301ms GPU, 0.83s total GPU, 0.83s total wall, 542x
Run:  [334/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.702885ms GPU, 1.727140ms CPU, 0.78s total GPU, 0.80s total wall, 458x 
Pass: Batch: 1.694979ms GPU, 0.78s total GPU, 0.78s total wall, 458x
Run:  [335/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.350673ms GPU, 1.374725ms CPU, 0.83s total GPU, 0.86s total wall, 616x 
Pass: Batch: 1.342569ms GPU, 0.83s total GPU, 0.83s total wall, 616x
Run:  [336/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.544831ms GPU, 1.568982ms CPU, 0.98s total GPU, 1.01s total wall, 636x 
Pass: Batch: 1.539305ms GPU, 0.98s total GPU, 0.98s total wall, 636x
Run:  [337/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.440856ms GPU, 1.465228ms CPU, 0.44s total GPU, 0.45s total wall, 302x 
Pass: Batch: 1.438107ms GPU, 0.52s total GPU, 0.52s total wall, 364x
Run:  [338/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.672303ms GPU, 1.696422ms CPU, 0.54s total GPU, 0.56s total wall, 324x 
Pass: Batch: 1.669521ms GPU, 0.54s total GPU, 0.54s total wall, 324x
Run:  [339/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.765643ms GPU, 1.789784ms CPU, 0.58s total GPU, 0.59s total wall, 326x 
Pass: Batch: 1.763005ms GPU, 0.57s total GPU, 0.57s total wall, 326x
Run:  [340/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.003400ms GPU, 2.027636ms CPU, 0.85s total GPU, 0.86s total wall, 422x 
Pass: Batch: 1.993963ms GPU, 0.84s total GPU, 0.84s total wall, 422x
Run:  [341/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.254765ms GPU, 2.278927ms CPU, 0.94s total GPU, 0.96s total wall, 418x 
Pass: Batch: 2.246186ms GPU, 0.94s total GPU, 0.94s total wall, 418x
Run:  [342/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.573520ms GPU, 2.597693ms CPU, 0.96s total GPU, 0.98s total wall, 374x 
Pass: Batch: 2.570790ms GPU, 0.96s total GPU, 0.96s total wall, 374x
Run:  [343/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.321421ms GPU, 1.345681ms CPU, 0.40s total GPU, 0.41s total wall, 302x 
Pass: Batch: 1.332216ms GPU, 0.53s total GPU, 0.53s total wall, 396x
Run:  [344/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 1.308043ms GPU, 1.332181ms CPU, 0.80s total GPU, 0.83s total wall, 612x 
Pass: Batch: 1.308644ms GPU, 0.80s total GPU, 0.80s total wall, 612x
Run:  [345/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.343054ms GPU, 2.367277ms CPU, 1.13s total GPU, 1.15s total wall, 482x 
Pass: Batch: 2.347138ms GPU, 1.13s total GPU, 1.13s total wall, 482x
Run:  [346/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.853767ms GPU, 3.878019ms CPU, 1.80s total GPU, 1.82s total wall, 466x 
Pass: Batch: 3.859192ms GPU, 1.80s total GPU, 1.80s total wall, 466x
Run:  [347/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.335295ms GPU, 4.359589ms CPU, 2.51s total GPU, 2.54s total wall, 580x 
Pass: Batch: 4.334534ms GPU, 2.51s total GPU, 2.51s total wall, 580x
Run:  [348/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.897851ms GPU, 3.922081ms CPU, 1.73s total GPU, 1.75s total wall, 444x 
Pass: Batch: 3.909604ms GPU, 1.74s total GPU, 1.74s total wall, 444x
Run:  [349/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.399884ms GPU, 2.424049ms CPU, 0.89s total GPU, 0.91s total wall, 372x 
Pass: Batch: 2.404093ms GPU, 0.89s total GPU, 0.89s total wall, 372x
Run:  [350/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 2.539311ms GPU, 2.563529ms CPU, 1.46s total GPU, 1.48s total wall, 574x 
Pass: Batch: 2.543168ms GPU, 1.46s total GPU, 1.46s total wall, 574x
Run:  [351/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.197261ms GPU, 4.221512ms CPU, 3.96s total GPU, 4.00s total wall, 944x 
Pass: Batch: 4.199626ms GPU, 3.96s total GPU, 3.96s total wall, 944x
Run:  [352/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 15.504599ms GPU, 15.529148ms CPU, 11.35s total GPU, 11.38s total wall, 732x 
Pass: Batch: 15.512737ms GPU, 11.36s total GPU, 11.36s total wall, 732x
Run:  [353/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 18.065563ms GPU, 18.090189ms CPU, 10.04s total GPU, 10.07s total wall, 556x 
Pass: Batch: 18.068355ms GPU, 10.05s total GPU, 10.05s total wall, 556x
Run:  [354/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.358141ms GPU, 4.382419ms CPU, 1.39s total GPU, 1.40s total wall, 318x 
Pass: Batch: 4.355613ms GPU, 1.39s total GPU, 1.39s total wall, 318x
Run:  [355/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.667896ms GPU, 4.692434ms CPU, 1.83s total GPU, 1.85s total wall, 392x 
Pass: Batch: 4.674341ms GPU, 1.83s total GPU, 1.83s total wall, 392x
Run:  [356/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 12.761204ms GPU, 12.785724ms CPU, 3.83s total GPU, 3.84s total wall, 300x 
Pass: Batch: 12.747271ms GPU, 3.82s total GPU, 3.82s total wall, 300x
Run:  [357/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 7.756200ms GPU, 7.780411ms CPU, 3.51s total GPU, 3.53s total wall, 452x 
Pass: Batch: 7.754048ms GPU, 3.50s total GPU, 3.50s total wall, 452x
Run:  [358/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.328302ms GPU, 3.352493ms CPU, 1.85s total GPU, 1.88s total wall, 556x 
Pass: Batch: 3.335766ms GPU, 1.85s total GPU, 1.85s total wall, 556x
Run:  [359/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 3.798082ms GPU, 3.822348ms CPU, 2.35s total GPU, 2.37s total wall, 618x 
Pass: Batch: 3.800293ms GPU, 2.35s total GPU, 2.35s total wall, 618x
Run:  [360/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.335964ms GPU, 4.360193ms CPU, 2.38s total GPU, 2.41s total wall, 550x 
Pass: Batch: 4.344558ms GPU, 2.39s total GPU, 2.39s total wall, 550x
Run:  [361/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 4.726362ms GPU, 4.750556ms CPU, 2.63s total GPU, 2.65s total wall, 556x 
Pass: Batch: 4.727500ms GPU, 2.63s total GPU, 2.63s total wall, 556x
Run:  [362/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.943686ms GPU, 5.968027ms CPU, 1.79s total GPU, 1.81s total wall, 302x 
Pass: Batch: 5.951206ms GPU, 1.80s total GPU, 1.80s total wall, 302x
Run:  [363/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 5.963680ms GPU, 5.987942ms CPU, 4.95s total GPU, 4.99s total wall, 830x 
Pass: Batch: 5.968464ms GPU, 4.95s total GPU, 4.95s total wall, 830x
Run:  [364/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 38.449893ms GPU, 38.475011ms CPU, 12.23s total GPU, 12.24s total wall, 318x 
Pass: Batch: 38.440970ms GPU, 12.22s total GPU, 12.22s total wall, 318x
Run:  [365/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Fast]
Pass: Cold: 23.012108ms GPU, 23.037259ms CPU, 11.41s total GPU, 11.44s total wall, 496x 
Pass: Batch: 23.025170ms GPU, 11.42s total GPU, 11.42s total wall, 496x
Run:  [366/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.383039ms GPU, 2.407254ms CPU, 1.07s total GPU, 1.09s total wall, 450x 
Pass: Batch: 2.368023ms GPU, 1.07s total GPU, 1.07s total wall, 450x
Run:  [367/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.361367ms GPU, 2.385849ms CPU, 0.94s total GPU, 0.95s total wall, 396x 
Pass: Batch: 2.365986ms GPU, 0.94s total GPU, 0.94s total wall, 396x
Run:  [368/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.435739ms GPU, 2.460202ms CPU, 0.80s total GPU, 0.82s total wall, 330x 
Pass: Batch: 2.438637ms GPU, 0.80s total GPU, 0.80s total wall, 330x
Run:  [369/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.108658ms GPU, 4.133063ms CPU, 1.25s total GPU, 1.26s total wall, 304x 
Pass: Batch: 4.106301ms GPU, 1.25s total GPU, 1.25s total wall, 304x
Run:  [370/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.240662ms GPU, 2.265003ms CPU, 0.77s total GPU, 0.78s total wall, 342x 
Pass: Batch: 2.237644ms GPU, 0.77s total GPU, 0.77s total wall, 342x
Run:  [371/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.250474ms GPU, 2.274858ms CPU, 0.90s total GPU, 0.92s total wall, 402x 
Pass: Batch: 2.247644ms GPU, 0.90s total GPU, 0.90s total wall, 402x
Run:  [372/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.430868ms GPU, 2.455211ms CPU, 1.15s total GPU, 1.17s total wall, 474x 
Pass: Batch: 2.427576ms GPU, 1.15s total GPU, 1.15s total wall, 474x
Run:  [373/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.934966ms GPU, 3.959454ms CPU, 1.20s total GPU, 1.21s total wall, 304x 
Pass: Batch: 3.932419ms GPU, 1.20s total GPU, 1.20s total wall, 304x
Run:  [374/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.107012ms GPU, 5.131475ms CPU, 1.64s total GPU, 1.66s total wall, 322x 
Pass: Batch: 5.104026ms GPU, 1.64s total GPU, 1.64s total wall, 322x
Run:  [375/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.035008ms GPU, 5.059384ms CPU, 1.53s total GPU, 1.54s total wall, 304x 
Pass: Batch: 5.032010ms GPU, 1.53s total GPU, 1.53s total wall, 304x
Run:  [376/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.775806ms GPU, 5.800171ms CPU, 1.78s total GPU, 1.79s total wall, 308x 
Pass: Batch: 5.772584ms GPU, 1.78s total GPU, 1.78s total wall, 308x
Run:  [377/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.381533ms GPU, 5.406193ms CPU, 2.73s total GPU, 2.76s total wall, 508x 
Pass: Batch: 5.378534ms GPU, 2.73s total GPU, 2.73s total wall, 508x
Run:  [378/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.085067ms GPU, 5.109518ms CPU, 3.25s total GPU, 3.28s total wall, 640x 
Pass: Batch: 5.097230ms GPU, 3.26s total GPU, 3.26s total wall, 640x
Run:  [379/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.090767ms GPU, 5.115482ms CPU, 2.22s total GPU, 2.24s total wall, 436x 
Pass: Batch: 5.093879ms GPU, 2.22s total GPU, 2.22s total wall, 436x
Run:  [380/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.406048ms GPU, 5.430604ms CPU, 1.90s total GPU, 1.92s total wall, 352x 
Pass: Batch: 5.408524ms GPU, 1.90s total GPU, 1.90s total wall, 352x
Run:  [381/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Fast]
Pass: Cold: 4.419310ms GPU, 4.443748ms CPU, 1.62s total GPU, 1.63s total wall, 366x 
Pass: Batch: 4.408376ms GPU, 1.61s total GPU, 1.61s total wall, 366x
Run:  [382/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.059106ms GPU, 5.083560ms CPU, 1.67s total GPU, 1.68s total wall, 330x 
Pass: Batch: 5.057189ms GPU, 1.67s total GPU, 1.67s total wall, 330x
Run:  [383/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.165927ms GPU, 5.190340ms CPU, 1.80s total GPU, 1.81s total wall, 348x 
Pass: Batch: 5.163696ms GPU, 1.80s total GPU, 1.80s total wall, 348x
Run:  [384/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Fast]
Pass: Cold: 7.720165ms GPU, 7.744712ms CPU, 2.32s total GPU, 2.33s total wall, 300x 
Pass: Batch: 7.717902ms GPU, 2.32s total GPU, 2.32s total wall, 300x
Run:  [385/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.933546ms GPU, 6.957956ms CPU, 2.73s total GPU, 2.75s total wall, 394x 
Pass: Batch: 6.930195ms GPU, 2.73s total GPU, 2.73s total wall, 394x
Run:  [386/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Fast]
Pass: Cold: 0.915345ms GPU, 0.939443ms CPU, 0.40s total GPU, 0.42s total wall, 434x 
Pass: Batch: 0.912992ms GPU, 0.52s total GPU, 0.52s total wall, 571x
Run:  [387/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.637722ms GPU, 1.662055ms CPU, 0.84s total GPU, 0.86s total wall, 512x 
Pass: Batch: 1.630740ms GPU, 0.83s total GPU, 0.83s total wall, 512x
Run:  [388/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.794734ms GPU, 1.819040ms CPU, 0.66s total GPU, 0.68s total wall, 370x 
Pass: Batch: 1.792365ms GPU, 0.66s total GPU, 0.66s total wall, 370x
Run:  [389/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.323970ms GPU, 1.348301ms CPU, 0.79s total GPU, 0.82s total wall, 598x 
Pass: Batch: 1.329688ms GPU, 0.80s total GPU, 0.80s total wall, 598x
Run:  [390/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.811699ms GPU, 1.836079ms CPU, 0.85s total GPU, 0.87s total wall, 468x 
Pass: Batch: 1.804128ms GPU, 0.84s total GPU, 0.84s total wall, 468x
Run:  [391/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 1.887633ms GPU, 1.911993ms CPU, 0.63s total GPU, 0.64s total wall, 332x 
Pass: Batch: 1.885085ms GPU, 0.63s total GPU, 0.63s total wall, 332x
Run:  [392/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.310942ms GPU, 2.335251ms CPU, 0.99s total GPU, 1.01s total wall, 430x 
Pass: Batch: 2.308506ms GPU, 0.99s total GPU, 0.99s total wall, 430x
Run:  [393/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.214899ms GPU, 2.239208ms CPU, 0.69s total GPU, 0.70s total wall, 310x 
Pass: Batch: 2.212375ms GPU, 0.69s total GPU, 0.69s total wall, 310x
Run:  [394/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.628829ms GPU, 2.653329ms CPU, 1.15s total GPU, 1.17s total wall, 436x 
Pass: Batch: 2.626367ms GPU, 1.15s total GPU, 1.15s total wall, 436x
Run:  [395/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.248128ms GPU, 3.272669ms CPU, 0.03s total GPU, 0.03s total wall, 10x 
Pass: Batch: 3.245565ms GPU, 0.52s total GPU, 0.52s total wall, 161x
Run:  [396/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.574929ms GPU, 3.599308ms CPU, 1.26s total GPU, 1.27s total wall, 352x 
Pass: Batch: 3.572401ms GPU, 1.26s total GPU, 1.26s total wall, 352x
Run:  [397/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.818801ms GPU, 3.843278ms CPU, 1.49s total GPU, 1.51s total wall, 390x 
Pass: Batch: 3.815794ms GPU, 1.49s total GPU, 1.49s total wall, 390x
Run:  [398/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.731327ms GPU, 3.755681ms CPU, 1.13s total GPU, 1.14s total wall, 302x 
Pass: Batch: 3.727655ms GPU, 1.13s total GPU, 1.13s total wall, 302x
Run:  [399/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 2.563875ms GPU, 2.588317ms CPU, 0.97s total GPU, 0.99s total wall, 380x 
Pass: Batch: 2.561708ms GPU, 0.97s total GPU, 0.97s total wall, 380x
Run:  [400/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 5.947612ms GPU, 5.972186ms CPU, 2.36s total GPU, 2.37s total wall, 396x 
Pass: Batch: 5.944801ms GPU, 2.35s total GPU, 2.35s total wall, 396x
Run:  [401/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 6.471304ms GPU, 6.495806ms CPU, 2.04s total GPU, 2.06s total wall, 316x 
Pass: Batch: 6.468550ms GPU, 2.04s total GPU, 2.04s total wall, 316x
Run:  [402/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Fast]
Pass: Cold: 3.840919ms GPU, 3.865342ms CPU, 1.35s total GPU, 1.37s total wall, 352x 
Pass: Batch: 3.837943ms GPU, 1.35s total GPU, 1.35s total wall, 352x
Run:  [403/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 11.427342ms GPU, 11.451991ms CPU, 5.05s total GPU, 5.07s total wall, 442x 
Pass: Batch: 11.425431ms GPU, 5.05s total GPU, 5.05s total wall, 442x
Run:  [404/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Fast]
Pass: Cold: 13.681955ms GPU, 13.706537ms CPU, 6.79s total GPU, 6.81s total wall, 496x 
Pass: Batch: 13.679879ms GPU, 6.79s total GPU, 6.79s total wall, 496x
Run:  [405/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.414064ms GPU, 9.438781ms CPU, 4.10s total GPU, 4.12s total wall, 436x 
Pass: Batch: 9.411490ms GPU, 4.10s total GPU, 4.10s total wall, 436x
Run:  [406/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 49.938452ms GPU, 49.963821ms CPU, 15.03s total GPU, 15.05s total wall, 301x 
Pass: Batch: 49.931126ms GPU, 15.03s total GPU, 15.03s total wall, 301x
Run:  [407/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 49.797539ms GPU, 49.823131ms CPU, 14.99s total GPU, 15.00s total wall, 301x 
Pass: Batch: 49.781766ms GPU, 14.98s total GPU, 14.98s total wall, 301x
Run:  [408/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Fast]
Pass: Cold: 22.388746ms GPU, 22.413570ms CPU, 13.75s total GPU, 13.77s total wall, 614x 
Pass: Batch: 22.373010ms GPU, 13.74s total GPU, 13.74s total wall, 614x
Run:  [409/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Fast]
Pass: Cold: 9.264273ms GPU, 9.288812ms CPU, 6.21s total GPU, 6.24s total wall, 670x 
Pass: Batch: 9.284331ms GPU, 6.22s total GPU, 6.22s total wall, 670x
Run:  [410/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 23.990066ms GPU, 24.014953ms CPU, 8.35s total GPU, 8.36s total wall, 348x 
Pass: Batch: 23.980464ms GPU, 8.35s total GPU, 8.35s total wall, 348x
Run:  [411/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Fast]
Pass: Cold: 33.042346ms GPU, 33.067435ms CPU, 15.00s total GPU, 15.02s total wall, 454x 
Pass: Batch: 33.035656ms GPU, 15.00s total GPU, 15.00s total wall, 454x
Run:  [412/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 11.921770ms GPU, 11.946314ms CPU, 6.75s total GPU, 6.77s total wall, 566x 
Pass: Batch: 11.919644ms GPU, 6.75s total GPU, 6.75s total wall, 566x
Run:  [413/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 12.257322ms GPU, 12.281899ms CPU, 5.39s total GPU, 5.41s total wall, 440x 
Pass: Batch: 12.255055ms GPU, 5.39s total GPU, 5.39s total wall, 440x
Run:  [414/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 15.014225ms GPU, 15.038934ms CPU, 4.83s total GPU, 4.85s total wall, 322x 
Pass: Batch: 15.011236ms GPU, 4.83s total GPU, 4.83s total wall, 322x
Run:  [415/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 15.214692ms GPU, 15.239488ms CPU, 5.14s total GPU, 5.16s total wall, 338x 
Pass: Batch: 15.211224ms GPU, 5.14s total GPU, 5.14s total wall, 338x
Run:  [416/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 16.846918ms GPU, 16.871626ms CPU, 5.66s total GPU, 5.68s total wall, 336x 
Pass: Batch: 16.843824ms GPU, 5.66s total GPU, 5.66s total wall, 336x
Run:  [417/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Fast]
Pass: Cold: 17.111465ms GPU, 17.136267ms CPU, 5.85s total GPU, 5.87s total wall, 342x 
Pass: Batch: 17.108154ms GPU, 5.85s total GPU, 5.85s total wall, 342x
Run:  [418/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 78.206485ms GPU, 78.232785ms CPU, 15.02s total GPU, 15.03s total wall, 192x 
Pass: Batch: 78.205256ms GPU, 15.02s total GPU, 15.02s total wall, 192x
Run:  [419/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Fast]
Pass: Cold: 41.316826ms GPU, 41.342671ms CPU, 15.00s total GPU, 15.02s total wall, 363x 
Pass: Batch: 41.369382ms GPU, 15.02s total GPU, 15.02s total wall, 363x
Run:  [420/527] bench_math [Device=0 Op=log Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.007124ms GPU, 4.031669ms CPU, 2.03s total GPU, 2.05s total wall, 506x 
Pass: Batch: 4.012979ms GPU, 2.03s total GPU, 2.03s total wall, 506x
Run:  [421/527] bench_math [Device=0 Op=log2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.192726ms GPU, 4.217395ms CPU, 2.22s total GPU, 2.25s total wall, 530x 
Pass: Batch: 4.199086ms GPU, 2.23s total GPU, 2.23s total wall, 530x
Run:  [422/527] bench_math [Device=0 Op=log10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.284682ms GPU, 4.309335ms CPU, 1.98s total GPU, 2.00s total wall, 462x 
Pass: Batch: 4.288758ms GPU, 1.98s total GPU, 1.98s total wall, 462x
Run:  [423/527] bench_math [Device=0 Op=log1p Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.967893ms GPU, 4.992442ms CPU, 2.25s total GPU, 2.27s total wall, 452x 
Pass: Batch: 4.944377ms GPU, 2.23s total GPU, 2.23s total wall, 452x
Run:  [424/527] bench_math [Device=0 Op=exp Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.813625ms GPU, 2.837983ms CPU, 1.68s total GPU, 1.71s total wall, 598x 
Pass: Batch: 2.828103ms GPU, 1.69s total GPU, 1.69s total wall, 598x
Run:  [425/527] bench_math [Device=0 Op=exp2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.985915ms GPU, 3.010353ms CPU, 1.68s total GPU, 1.70s total wall, 562x 
Pass: Batch: 2.990494ms GPU, 1.68s total GPU, 1.68s total wall, 562x
Run:  [426/527] bench_math [Device=0 Op=exp10 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.939601ms GPU, 2.963875ms CPU, 0.89s total GPU, 0.91s total wall, 304x 
Pass: Batch: 2.948251ms GPU, 0.90s total GPU, 0.90s total wall, 304x
Run:  [427/527] bench_math [Device=0 Op=expm1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.227134ms GPU, 3.251638ms CPU, 1.59s total GPU, 1.62s total wall, 494x 
Pass: Batch: 3.239076ms GPU, 1.60s total GPU, 1.60s total wall, 494x
Run:  [428/527] bench_math [Device=0 Op=sin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.147695ms GPU, 3.171889ms CPU, 1.31s total GPU, 1.33s total wall, 416x 
Pass: Batch: 3.152190ms GPU, 1.31s total GPU, 1.31s total wall, 416x
Run:  [429/527] bench_math [Device=0 Op=cos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.805404ms GPU, 2.829890ms CPU, 1.03s total GPU, 1.05s total wall, 368x 
Pass: Batch: 2.816044ms GPU, 1.04s total GPU, 1.04s total wall, 368x
Run:  [430/527] bench_math [Device=0 Op=tan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.777370ms GPU, 3.802029ms CPU, 1.33s total GPU, 1.35s total wall, 352x 
Pass: Batch: 3.785571ms GPU, 1.33s total GPU, 1.33s total wall, 352x
Run:  [431/527] bench_math [Device=0 Op=sincos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.181421ms GPU, 4.206033ms CPU, 1.65s total GPU, 1.67s total wall, 394x 
Pass: Batch: 4.185369ms GPU, 1.65s total GPU, 1.65s total wall, 394x
Run:  [432/527] bench_math [Device=0 Op=sinpi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.906305ms GPU, 2.930640ms CPU, 1.13s total GPU, 1.15s total wall, 388x 
Pass: Batch: 2.913932ms GPU, 1.13s total GPU, 1.13s total wall, 388x
Run:  [433/527] bench_math [Device=0 Op=cospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.409920ms GPU, 3.434396ms CPU, 1.40s total GPU, 1.42s total wall, 410x 
Pass: Batch: 3.412435ms GPU, 1.40s total GPU, 1.40s total wall, 410x
Run:  [434/527] bench_math [Device=0 Op=sincospi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.491737ms GPU, 4.516298ms CPU, 2.15s total GPU, 2.17s total wall, 478x 
Pass: Batch: 4.497764ms GPU, 2.15s total GPU, 2.15s total wall, 478x
Run:  [435/527] bench_math [Device=0 Op=atan Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.635153ms GPU, 3.659674ms CPU, 1.58s total GPU, 1.60s total wall, 436x 
Pass: Batch: 3.632034ms GPU, 1.58s total GPU, 1.58s total wall, 436x
Run:  [436/527] bench_math [Device=0 Op=atan2 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.956512ms GPU, 3.980859ms CPU, 1.77s total GPU, 1.79s total wall, 448x 
Pass: Batch: 3.956048ms GPU, 1.77s total GPU, 1.77s total wall, 448x
Run:  [437/527] bench_math [Device=0 Op=asin Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.778750ms GPU, 7.803055ms CPU, 2.77s total GPU, 2.79s total wall, 356x 
Pass: Batch: 7.776529ms GPU, 2.77s total GPU, 2.77s total wall, 356x
Run:  [438/527] bench_math [Device=0 Op=acos Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.047707ms GPU, 7.072261ms CPU, 2.45s total GPU, 2.47s total wall, 348x 
Pass: Batch: 7.057629ms GPU, 2.46s total GPU, 2.46s total wall, 348x
Run:  [439/527] bench_math [Device=0 Op=pow Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 10.523094ms GPU, 10.547887ms CPU, 9.68s total GPU, 9.72s total wall, 920x 
Pass: Batch: 10.537510ms GPU, 9.69s total GPU, 9.69s total wall, 920x
Run:  [440/527] bench_math [Device=0 Op=powi Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.089469ms GPU, 2.113559ms CPU, 0.64s total GPU, 0.65s total wall, 304x 
Pass: Batch: 2.099119ms GPU, 0.64s total GPU, 0.64s total wall, 304x
Run:  [441/527] bench_math [Device=0 Op=cbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.017146ms GPU, 2.041144ms CPU, 0.90s total GPU, 0.92s total wall, 444x 
Pass: Batch: 2.020666ms GPU, 0.90s total GPU, 0.90s total wall, 444x
Run:  [442/527] bench_math [Device=0 Op=rcbrt Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.319849ms GPU, 2.343986ms CPU, 1.55s total GPU, 1.58s total wall, 670x 
Pass: Batch: 2.321350ms GPU, 1.56s total GPU, 1.56s total wall, 670x
Run:  [443/527] bench_math [Device=0 Op=hypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 1.941975ms GPU, 1.965954ms CPU, 1.65s total GPU, 1.69s total wall, 850x 
Pass: Batch: 1.953814ms GPU, 1.66s total GPU, 1.66s total wall, 850x
Run:  [444/527] bench_math [Device=0 Op=rhypot Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.149574ms GPU, 2.173665ms CPU, 1.37s total GPU, 1.40s total wall, 636x 
Pass: Batch: 2.147562ms GPU, 1.37s total GPU, 1.37s total wall, 636x
Run:  [445/527] bench_math [Device=0 Op=norm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.156931ms GPU, 2.180976ms CPU, 0.92s total GPU, 0.94s total wall, 426x 
Pass: Batch: 2.159068ms GPU, 0.92s total GPU, 0.92s total wall, 426x
Run:  [446/527] bench_math [Device=0 Op=norm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.497671ms GPU, 2.521918ms CPU, 1.46s total GPU, 1.49s total wall, 586x 
Pass: Batch: 2.501681ms GPU, 1.47s total GPU, 1.47s total wall, 586x
Run:  [447/527] bench_math [Device=0 Op=rnorm3d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.419699ms GPU, 2.443933ms CPU, 1.49s total GPU, 1.52s total wall, 616x 
Pass: Batch: 2.427793ms GPU, 1.50s total GPU, 1.50s total wall, 616x
Run:  [448/527] bench_math [Device=0 Op=rnorm4d Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.782272ms GPU, 2.806374ms CPU, 1.29s total GPU, 1.31s total wall, 464x 
Pass: Batch: 2.784532ms GPU, 1.29s total GPU, 1.29s total wall, 464x
Run:  [449/527] bench_math [Device=0 Op=norm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.515900ms GPU, 2.540102ms CPU, 1.03s total GPU, 1.04s total wall, 408x 
Pass: Batch: 2.519188ms GPU, 1.03s total GPU, 1.03s total wall, 408x
Run:  [450/527] bench_math [Device=0 Op=rnorm Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.853888ms GPU, 2.878356ms CPU, 0.03s total GPU, 0.03s total wall, 10x 
Pass: Batch: 2.848707ms GPU, 0.52s total GPU, 0.52s total wall, 184x
Run:  [451/527] bench_math [Device=0 Op=sinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 2.048512ms GPU, 2.072875ms CPU, 1.02s total GPU, 1.04s total wall, 496x 
Pass: Batch: 2.050081ms GPU, 1.02s total GPU, 1.02s total wall, 496x
Run:  [452/527] bench_math [Device=0 Op=cosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.631661ms GPU, 3.656077ms CPU, 1.92s total GPU, 1.94s total wall, 528x 
Pass: Batch: 3.643128ms GPU, 1.92s total GPU, 1.92s total wall, 528x
Run:  [453/527] bench_math [Device=0 Op=tanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.255041ms GPU, 4.279742ms CPU, 1.67s total GPU, 1.69s total wall, 392x 
Pass: Batch: 4.263348ms GPU, 1.67s total GPU, 1.67s total wall, 392x
Run:  [454/527] bench_math [Device=0 Op=asinh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.440796ms GPU, 6.465350ms CPU, 3.89s total GPU, 3.92s total wall, 604x 
Pass: Batch: 6.445822ms GPU, 3.89s total GPU, 3.89s total wall, 604x
Run:  [455/527] bench_math [Device=0 Op=acosh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.372561ms GPU, 7.397300ms CPU, 2.68s total GPU, 2.70s total wall, 364x 
Pass: Batch: 7.370510ms GPU, 2.68s total GPU, 2.68s total wall, 364x
Run:  [456/527] bench_math [Device=0 Op=atanh Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 7.123180ms GPU, 7.147625ms CPU, 3.43s total GPU, 3.45s total wall, 482x 
Pass: Batch: 7.123046ms GPU, 3.43s total GPU, 3.43s total wall, 482x
Run:  [457/527] bench_math [Device=0 Op=erf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.570947ms GPU, 4.595543ms CPU, 1.68s total GPU, 1.70s total wall, 368x 
Pass: Batch: 4.578365ms GPU, 1.68s total GPU, 1.68s total wall, 368x
Run:  [458/527] bench_math [Device=0 Op=erfc Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.953775ms GPU, 4.978339ms CPU, 3.28s total GPU, 3.31s total wall, 662x 
Pass: Batch: 4.966126ms GPU, 3.29s total GPU, 3.29s total wall, 662x
Run:  [459/527] bench_math [Device=0 Op=erfcx Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.004995ms GPU, 4.029450ms CPU, 1.53s total GPU, 1.55s total wall, 382x 
Pass: Batch: 4.009228ms GPU, 1.53s total GPU, 1.53s total wall, 382x
Run:  [460/527] bench_math [Device=0 Op=erfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.892672ms GPU, 4.916897ms CPU, 1.74s total GPU, 1.76s total wall, 356x 
Pass: Batch: 4.906738ms GPU, 1.75s total GPU, 1.75s total wall, 356x
Run:  [461/527] bench_math [Device=0 Op=erfcinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.864928ms GPU, 5.889228ms CPU, 2.29s total GPU, 2.31s total wall, 390x 
Pass: Batch: 5.849715ms GPU, 2.28s total GPU, 2.28s total wall, 390x
Run:  [462/527] bench_math [Device=0 Op=normcdf Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 5.145006ms GPU, 5.169620ms CPU, 2.63s total GPU, 2.66s total wall, 512x 
Pass: Batch: 5.157170ms GPU, 2.64s total GPU, 2.64s total wall, 512x
Run:  [463/527] bench_math [Device=0 Op=normcdfinv Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.482719ms GPU, 6.507064ms CPU, 2.45s total GPU, 2.47s total wall, 378x 
Pass: Batch: 6.471444ms GPU, 2.45s total GPU, 2.45s total wall, 378x
Run:  [464/527] bench_math [Device=0 Op=lgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 12.634228ms GPU, 12.658892ms CPU, 8.01s total GPU, 8.04s total wall, 634x 
Pass: Batch: 12.633958ms GPU, 8.01s total GPU, 8.01s total wall, 634x
Run:  [465/527] bench_math [Device=0 Op=tgamma Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.724888ms GPU, 6.749353ms CPU, 3.42s total GPU, 3.44s total wall, 508x 
Pass: Batch: 6.734695ms GPU, 3.42s total GPU, 3.42s total wall, 508x
Run:  [466/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.461978ms GPU, 3.486287ms CPU, 1.28s total GPU, 1.30s total wall, 370x 
Pass: Batch: 3.464007ms GPU, 1.28s total GPU, 1.28s total wall, 370x
Run:  [467/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 3.916854ms GPU, 3.941162ms CPU, 1.85s total GPU, 1.87s total wall, 472x 
Pass: Batch: 3.928207ms GPU, 1.85s total GPU, 1.85s total wall, 472x
Run:  [468/527] bench_math [Device=0 Op=j0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.495493ms GPU, 4.519678ms CPU, 1.77s total GPU, 1.79s total wall, 394x 
Pass: Batch: 4.496545ms GPU, 1.77s total GPU, 1.77s total wall, 394x
Run:  [469/527] bench_math [Device=0 Op=j1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 4.937889ms GPU, 4.962300ms CPU, 2.39s total GPU, 2.41s total wall, 484x 
Pass: Batch: 4.944644ms GPU, 2.39s total GPU, 2.39s total wall, 484x
Run:  [470/527] bench_math [Device=0 Op=y0 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.369701ms GPU, 6.394183ms CPU, 3.22s total GPU, 3.25s total wall, 506x 
Pass: Batch: 6.373010ms GPU, 3.22s total GPU, 3.22s total wall, 506x
Run:  [471/527] bench_math [Device=0 Op=y1 Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 6.553764ms GPU, 6.578268ms CPU, 3.64s total GPU, 3.67s total wall, 556x 
Pass: Batch: 6.554836ms GPU, 3.64s total GPU, 3.64s total wall, 556x
Run:  [472/527] bench_math [Device=0 Op=jn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 38.593570ms GPU, 38.618720ms CPU, 15.01s total GPU, 15.03s total wall, 389x 
Pass: Batch: 38.590828ms GPU, 15.01s total GPU, 15.01s total wall, 389x
Run:  [473/527] bench_math [Device=0 Op=yn Domain=Narrow Method=uFP64_Exact_Native]
Pass: Cold: 23.607831ms GPU, 23.633011ms CPU, 9.54s total GPU, 9.56s total wall, 404x 
Pass: Batch: 23.631595ms GPU, 9.55s total GPU, 9.55s total wall, 404x
Run:  [474/527] bench_math [Device=0 Op=log Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.191148ms GPU, 5.215627ms CPU, 2.08s total GPU, 2.09s total wall, 400x 
Pass: Batch: 5.186194ms GPU, 2.07s total GPU, 2.07s total wall, 400x
Run:  [475/527] bench_math [Device=0 Op=log2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.377555ms GPU, 5.401862ms CPU, 2.55s total GPU, 2.57s total wall, 474x 
Pass: Batch: 5.380141ms GPU, 2.55s total GPU, 2.55s total wall, 474x
Run:  [476/527] bench_math [Device=0 Op=log10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.577558ms GPU, 5.601932ms CPU, 3.09s total GPU, 3.11s total wall, 554x 
Pass: Batch: 5.578582ms GPU, 3.09s total GPU, 3.09s total wall, 554x
Run:  [477/527] bench_math [Device=0 Op=log1p Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.942961ms GPU, 8.967600ms CPU, 3.13s total GPU, 3.15s total wall, 350x 
Pass: Batch: 8.932788ms GPU, 3.13s total GPU, 3.13s total wall, 350x
Run:  [478/527] bench_math [Device=0 Op=exp Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.065008ms GPU, 3.089255ms CPU, 0.94s total GPU, 0.96s total wall, 308x 
Pass: Batch: 3.062488ms GPU, 0.94s total GPU, 0.94s total wall, 308x
Run:  [479/527] bench_math [Device=0 Op=exp2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.235205ms GPU, 3.259587ms CPU, 1.93s total GPU, 1.96s total wall, 598x 
Pass: Batch: 3.240378ms GPU, 1.94s total GPU, 1.94s total wall, 598x
Run:  [480/527] bench_math [Device=0 Op=exp10 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.123881ms GPU, 3.148062ms CPU, 2.12s total GPU, 2.16s total wall, 680x 
Pass: Batch: 3.140104ms GPU, 2.14s total GPU, 2.14s total wall, 680x
Run:  [481/527] bench_math [Device=0 Op=expm1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.896176ms GPU, 3.920696ms CPU, 1.61s total GPU, 1.62s total wall, 412x 
Pass: Batch: 3.887837ms GPU, 1.60s total GPU, 1.60s total wall, 412x
Run:  [482/527] bench_math [Device=0 Op=sin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.623027ms GPU, 3.647332ms CPU, 1.83s total GPU, 1.86s total wall, 506x 
Pass: Batch: 3.619731ms GPU, 1.83s total GPU, 1.83s total wall, 506x
Run:  [483/527] bench_math [Device=0 Op=cos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.511031ms GPU, 3.535449ms CPU, 1.44s total GPU, 1.46s total wall, 410x 
Pass: Batch: 3.509558ms GPU, 1.44s total GPU, 1.44s total wall, 410x
Run:  [484/527] bench_math [Device=0 Op=tan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.532707ms GPU, 4.557159ms CPU, 2.40s total GPU, 2.43s total wall, 530x 
Pass: Batch: 4.533992ms GPU, 2.40s total GPU, 2.40s total wall, 530x
Run:  [485/527] bench_math [Device=0 Op=sincos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.069170ms GPU, 5.093662ms CPU, 2.78s total GPU, 2.80s total wall, 548x 
Pass: Batch: 5.060632ms GPU, 2.77s total GPU, 2.77s total wall, 548x
Run:  [486/527] bench_math [Device=0 Op=sinpi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.453681ms GPU, 3.477978ms CPU, 1.28s total GPU, 1.30s total wall, 370x 
Pass: Batch: 3.451829ms GPU, 1.28s total GPU, 1.28s total wall, 370x
Run:  [487/527] bench_math [Device=0 Op=cospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.450237ms GPU, 3.474609ms CPU, 1.24s total GPU, 1.26s total wall, 360x 
Pass: Batch: 3.448749ms GPU, 1.24s total GPU, 1.24s total wall, 360x
Run:  [488/527] bench_math [Device=0 Op=sincospi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.867879ms GPU, 4.892263ms CPU, 2.20s total GPU, 2.22s total wall, 452x 
Pass: Batch: 4.875250ms GPU, 2.20s total GPU, 2.20s total wall, 452x
Run:  [489/527] bench_math [Device=0 Op=atan Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.216237ms GPU, 4.240797ms CPU, 1.77s total GPU, 1.79s total wall, 420x 
Pass: Batch: 4.209062ms GPU, 1.77s total GPU, 1.77s total wall, 420x
Run:  [490/527] bench_math [Device=0 Op=atan2 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.493245ms GPU, 4.517733ms CPU, 1.99s total GPU, 2.01s total wall, 442x 
Pass: Batch: 4.490849ms GPU, 1.98s total GPU, 1.99s total wall, 442x
Run:  [491/527] bench_math [Device=0 Op=asin Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.035889ms GPU, 8.060486ms CPU, 2.54s total GPU, 2.55s total wall, 316x 
Pass: Batch: 8.033960ms GPU, 2.54s total GPU, 2.54s total wall, 316x
Run:  [492/527] bench_math [Device=0 Op=acos Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 8.721090ms GPU, 8.745587ms CPU, 2.81s total GPU, 2.82s total wall, 322x 
Pass: Batch: 8.718654ms GPU, 2.81s total GPU, 2.81s total wall, 322x
Run:  [493/527] bench_math [Device=0 Op=pow Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 13.310058ms GPU, 13.334724ms CPU, 8.89s total GPU, 8.92s total wall, 668x 
Pass: Batch: 13.310882ms GPU, 8.89s total GPU, 8.89s total wall, 668x
Run:  [494/527] bench_math [Device=0 Op=powi Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.300662ms GPU, 2.324964ms CPU, 0.83s total GPU, 0.85s total wall, 362x 
Pass: Batch: 2.298023ms GPU, 0.83s total GPU, 0.83s total wall, 362x
Run:  [495/527] bench_math [Device=0 Op=cbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.094359ms GPU, 2.118508ms CPU, 1.12s total GPU, 1.15s total wall, 536x 
Pass: Batch: 2.095478ms GPU, 1.12s total GPU, 1.12s total wall, 536x
Run:  [496/527] bench_math [Device=0 Op=rcbrt Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.388832ms GPU, 2.412940ms CPU, 0.76s total GPU, 0.78s total wall, 320x 
Pass: Batch: 2.380461ms GPU, 0.76s total GPU, 0.76s total wall, 320x
Run:  [497/527] bench_math [Device=0 Op=hypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.102935ms GPU, 2.127174ms CPU, 0.97s total GPU, 0.99s total wall, 460x 
Pass: Batch: 2.095701ms GPU, 0.96s total GPU, 0.96s total wall, 460x
Run:  [498/527] bench_math [Device=0 Op=rhypot Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.414859ms GPU, 2.438957ms CPU, 0.87s total GPU, 0.89s total wall, 360x 
Pass: Batch: 2.412615ms GPU, 0.87s total GPU, 0.87s total wall, 360x
Run:  [499/527] bench_math [Device=0 Op=norm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.450171ms GPU, 2.474492ms CPU, 0.75s total GPU, 0.76s total wall, 306x 
Pass: Batch: 2.448086ms GPU, 0.75s total GPU, 0.75s total wall, 306x
Run:  [500/527] bench_math [Device=0 Op=norm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.796258ms GPU, 2.820496ms CPU, 0.91s total GPU, 0.93s total wall, 326x 
Pass: Batch: 2.793758ms GPU, 0.91s total GPU, 0.91s total wall, 326x
Run:  [501/527] bench_math [Device=0 Op=rnorm3d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 2.722070ms GPU, 2.746263ms CPU, 0.90s total GPU, 0.92s total wall, 332x 
Pass: Batch: 2.719803ms GPU, 0.90s total GPU, 0.90s total wall, 332x
Run:  [502/527] bench_math [Device=0 Op=rnorm4d Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.088737ms GPU, 3.112923ms CPU, 1.06s total GPU, 1.07s total wall, 342x 
Pass: Batch: 3.087824ms GPU, 1.06s total GPU, 1.06s total wall, 342x
Run:  [503/527] bench_math [Device=0 Op=norm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.482332ms GPU, 3.506708ms CPU, 1.25s total GPU, 1.26s total wall, 358x 
Pass: Batch: 3.479830ms GPU, 1.25s total GPU, 1.25s total wall, 358x
Run:  [504/527] bench_math [Device=0 Op=rnorm Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 3.804980ms GPU, 3.829201ms CPU, 1.30s total GPU, 1.32s total wall, 342x 
Pass: Batch: 3.802618ms GPU, 1.30s total GPU, 1.30s total wall, 342x
Run:  [505/527] bench_math [Device=0 Op=sinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.461850ms GPU, 5.486374ms CPU, 1.86s total GPU, 1.87s total wall, 340x 
Pass: Batch: 5.458664ms GPU, 1.86s total GPU, 1.86s total wall, 340x
Run:  [506/527] bench_math [Device=0 Op=cosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 4.005635ms GPU, 4.030000ms CPU, 1.22s total GPU, 1.23s total wall, 304x 
Pass: Batch: 4.003742ms GPU, 1.22s total GPU, 1.22s total wall, 304x
Run:  [507/527] bench_math [Device=0 Op=tanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 5.155823ms GPU, 5.180351ms CPU, 1.86s total GPU, 1.87s total wall, 360x 
Pass: Batch: 5.154153ms GPU, 1.86s total GPU, 1.86s total wall, 360x
Run:  [508/527] bench_math [Device=0 Op=asinh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.197440ms GPU, 7.221940ms CPU, 2.88s total GPU, 2.90s total wall, 400x 
Pass: Batch: 7.202442ms GPU, 2.88s total GPU, 2.88s total wall, 400x
Run:  [509/527] bench_math [Device=0 Op=acosh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 7.955669ms GPU, 7.980406ms CPU, 3.48s total GPU, 3.51s total wall, 438x 
Pass: Batch: 7.972366ms GPU, 3.49s total GPU, 3.49s total wall, 438x
Run:  [510/527] bench_math [Device=0 Op=atanh Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 6.471168ms GPU, 6.495641ms CPU, 4.01s total GPU, 4.04s total wall, 620x 
Pass: Batch: 6.465491ms GPU, 4.01s total GPU, 4.01s total wall, 620x
Run:  [511/527] bench_math [Device=0 Op=erf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.295603ms GPU, 9.320296ms CPU, 4.98s total GPU, 5.01s total wall, 536x 
Pass: Batch: 9.289116ms GPU, 4.98s total GPU, 4.98s total wall, 536x
Run:  [512/527] bench_math [Device=0 Op=erfc Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.117127ms GPU, 10.141642ms CPU, 7.08s total GPU, 7.11s total wall, 700x 
Pass: Batch: 10.117181ms GPU, 7.08s total GPU, 7.08s total wall, 700x
Run:  [513/527] bench_math [Device=0 Op=erfcx Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 15.002945ms GPU, 15.027669ms CPU, 6.66s total GPU, 6.68s total wall, 444x 
Pass: Batch: 15.000749ms GPU, 6.66s total GPU, 6.66s total wall, 444x
Run:  [514/527] bench_math [Device=0 Op=erfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 10.230341ms GPU, 10.254828ms CPU, 3.62s total GPU, 3.64s total wall, 354x 
Pass: Batch: 10.228068ms GPU, 3.62s total GPU, 3.62s total wall, 354x
Run:  [515/527] bench_math [Device=0 Op=erfcinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 9.403012ms GPU, 9.427448ms CPU, 3.20s total GPU, 3.21s total wall, 340x 
Pass: Batch: 9.400413ms GPU, 3.20s total GPU, 3.20s total wall, 340x
Run:  [516/527] bench_math [Device=0 Op=normcdf Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.745257ms GPU, 11.770013ms CPU, 5.21s total GPU, 5.24s total wall, 444x 
Pass: Batch: 11.745252ms GPU, 5.21s total GPU, 5.21s total wall, 444x
Run:  [517/527] bench_math [Device=0 Op=normcdfinv Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 11.581293ms GPU, 11.605950ms CPU, 4.84s total GPU, 4.86s total wall, 418x 
Pass: Batch: 11.580946ms GPU, 4.84s total GPU, 4.84s total wall, 418x
Run:  [518/527] bench_math [Device=0 Op=lgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 30.141683ms GPU, 30.166790ms CPU, 14.98s total GPU, 15.00s total wall, 497x 
Pass: Batch: 30.131928ms GPU, 14.98s total GPU, 14.98s total wall, 497x
Run:  [519/527] bench_math [Device=0 Op=tgamma Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 36.698465ms GPU, 36.723921ms CPU, 15.01s total GPU, 15.03s total wall, 409x 
Pass: Batch: 36.674010ms GPU, 15.00s total GPU, 15.00s total wall, 409x
Run:  [520/527] bench_math [Device=0 Op=cyl_bessel_i0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.670211ms GPU, 12.694639ms CPU, 4.00s total GPU, 4.02s total wall, 316x 
Pass: Batch: 12.667492ms GPU, 4.00s total GPU, 4.00s total wall, 316x
Run:  [521/527] bench_math [Device=0 Op=cyl_bessel_i1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 12.934241ms GPU, 12.958327ms CPU, 4.22s total GPU, 4.23s total wall, 326x 
Pass: Batch: 12.931954ms GPU, 4.22s total GPU, 4.22s total wall, 326x
Run:  [522/527] bench_math [Device=0 Op=j0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.019899ms GPU, 16.044672ms CPU, 8.33s total GPU, 8.35s total wall, 520x 
Pass: Batch: 16.015070ms GPU, 8.33s total GPU, 8.33s total wall, 520x
Run:  [523/527] bench_math [Device=0 Op=j1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 16.735316ms GPU, 16.760092ms CPU, 12.25s total GPU, 12.28s total wall, 732x 
Pass: Batch: 16.728848ms GPU, 12.25s total GPU, 12.25s total wall, 732x
Run:  [524/527] bench_math [Device=0 Op=y0 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 21.668493ms GPU, 21.693424ms CPU, 14.97s total GPU, 15.01s total wall, 691x 
Pass: Batch: 21.656918ms GPU, 14.96s total GPU, 14.97s total wall, 691x
Run:  [525/527] bench_math [Device=0 Op=y1 Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 18.355416ms GPU, 18.380184ms CPU, 10.54s total GPU, 10.56s total wall, 574x 
Pass: Batch: 18.353399ms GPU, 10.53s total GPU, 10.53s total wall, 574x
Run:  [526/527] bench_math [Device=0 Op=jn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 107.336426ms GPU, 107.363498ms CPU, 15.03s total GPU, 15.03s total wall, 140x 
Pass: Batch: 107.310262ms GPU, 15.02s total GPU, 15.02s total wall, 140x
Run:  [527/527] bench_math [Device=0 Op=yn Domain=Wide Method=uFP64_Exact_Native]
Pass: Cold: 56.111708ms GPU, 56.137378ms CPU, 15.04s total GPU, 15.05s total wall, 268x 
Pass: Batch: 56.100324ms GPU, 15.03s total GPU, 15.04s total wall, 268x
```

# Benchmark Results

## bench_add

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|             SoftFloat | 528482304 |    580x |   3.426 ms | 0.17% |   3.402 ms | 0.16% | 155.325G |    580x |   3.400 ms |        0 ULP |
|  uFP64_Exact_DualPipe | 396361728 |    420x | 823.082 us | 0.18% | 798.800 us | 0.05% | 496.196G |    655x | 796.140 us |       finite |
|  CCCL_fp64emu_unp_mid | 528482304 |    414x |   1.904 ms | 0.05% |   1.880 ms | 0.02% | 281.114G |    414x |   1.877 ms | rel 4.54e-15 |
|      CCCL_fp64emu_mid | 528482304 |    366x |   2.386 ms | 0.05% |   2.362 ms | 0.02% | 223.735G |    366x |   2.359 ms | rel 4.11e-15 |
|             BFP64_58b | 528482304 |    486x | 145.932 us | 1.77% | 121.768 us | 0.55% |   4.340T |  12534x | 119.046 us |       finite |
|           uFP64_Exact | 528482304 |    320x |   1.578 ms | 0.15% |   1.554 ms | 0.14% | 340.184G |    337x |   1.551 ms |        0 ULP |
|      CCCL_fp32mp2_mid | 528482304 |    376x | 383.721 us | 1.33% | 359.803 us | 1.37% |   1.469T |   1451x | 357.038 us | rel 8.22e-15 |
|           Native_FP64 | 528482304 |    310x |   2.191 ms | 0.04% |   2.167 ms | 0.02% | 243.852G |    310x |   2.165 ms |        0 ULP |
|              TF72_72b | 528482304 |    352x |   1.405 ms | 0.35% |   1.381 ms | 0.35% | 382.738G |    379x |   1.404 ms | rel 4.54e-15 |
|              DF64_48b | 528482304 |    342x | 674.758 us | 1.62% | 650.492 us | 1.66% | 812.435G |    810x | 650.208 us | rel 2.57e-14 |
|             uFP64_61b | 528482304 |    562x |   1.234 ms | 0.47% |   1.209 ms | 0.47% | 436.985G |    562x |   1.202 ms | rel 4.54e-15 |
|        uFP64_DualPipe | 528482304 |    456x | 928.532 us | 0.13% | 904.221 us | 0.04% | 584.461G |    578x | 901.611 us |       finite |
| CCCL_fp64emu_unp_high | 528482304 |    344x |   2.636 ms | 0.04% |   2.612 ms | 0.02% | 202.320G |    344x |   2.610 ms | rel 4.54e-15 |
|    uFP64_Exact_Native | 528482304 |    304x |   1.592 ms | 0.04% |   1.568 ms | 0.02% | 337.073G |    334x |   1.565 ms |        0 ULP |
|     CCCL_fp64emu_high | 528482304 |    314x |   3.979 ms | 0.04% |   3.954 ms | 0.01% | 133.658G |    314x |   3.951 ms |        0 ULP |
|          Mesa_float64 | 528482304 |    410x |   4.138 ms | 0.13% |   4.113 ms | 0.13% | 128.476G |    410x |   4.112 ms |        0 ULP |

## bench_mul

### [0] NVIDIA A40

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|  uFP64_Exact_DualPipe | 396361728 |    308x | 710.479 us | 0.18% | 686.449 us | 0.10% | 577.409G |    761x | 683.807 us |       finite |
|         TF64_Anchored | 528482304 |    394x | 828.078 us | 0.07% | 804.095 us | 0.06% | 657.239G |    651x | 813.443 us | rel 1.33e-15 |
|           uFP64_Exact | 528482304 |    528x |   1.362 ms | 0.46% |   1.338 ms | 0.46% | 394.980G |    528x |   1.331 ms |        0 ULP |
|             SoftFloat | 528482304 |    306x |   2.923 ms | 0.04% |   2.899 ms | 0.02% | 182.300G |    306x |   2.896 ms |        0 ULP |
|           Native_FP64 | 528482304 |    320x |   2.191 ms | 0.05% |   2.167 ms | 0.02% | 243.855G |    320x |   2.165 ms |        0 ULP |
|         TF64_DualPipe | 346816512 |    700x | 457.347 us | 0.36% | 433.254 us | 0.24% | 800.492G |   1206x | 436.794 us |       finite |
|              TF72_72b | 528482304 |    584x |   1.641 ms | 1.42% |   1.617 ms | 1.44% | 326.831G |    584x |   1.620 ms | rel 1.33e-15 |
|      CCCL_fp32mp2_mid | 528482304 |    438x | 281.213 us | 1.57% | 257.139 us | 1.64% |   2.055T |   2031x | 256.599 us | rel 1.18e-13 |
|             BFP64_58b | 528482304 |    314x | 505.572 us | 0.28% | 481.476 us | 0.24% |   1.098T |   1082x | 475.147 us |       finite |
|        uFP64_DualPipe | 528482304 |    326x | 587.225 us | 0.14% | 563.118 us | 0.11% | 938.492G |    927x | 560.528 us |       finite |
|     CCCL_fp64emu_high | 528482304 |    438x |   3.147 ms | 0.05% |   3.122 ms | 0.02% | 169.251G |    438x |   3.120 ms |        0 ULP |
| CCCL_fp64emu_unp_high | 528482304 |    138x |   1.402 ms | 0.06% |   1.378 ms | 0.03% | 383.427G |    380x |   1.376 ms | rel 1.33e-15 |
|          Mesa_float64 | 528482304 |    354x |   3.478 ms | 0.10% |   3.454 ms | 0.09% | 153.004G |    354x |   3.452 ms |        0 ULP |
|    uFP64_Exact_Native | 528482304 |    360x |   1.383 ms | 0.09% |   1.359 ms | 0.04% | 388.821G |    386x |   1.356 ms |        0 ULP |
|              DF64_48b | 528482304 |    622x | 280.407 us | 0.47% | 256.477 us | 0.47% |   2.061T |   2015x | 254.412 us | rel 1.16e-13 |
|             uFP64_61b | 528482304 |    334x | 697.104 us | 0.22% | 672.915 us | 0.06% | 785.362G |    776x | 670.240 us | rel 2.22e-15 |
|        BFP64_DualPipe | 792723456 |    302x | 621.549 us | 0.25% | 597.436 us | 0.10% |   1.327T |    874x | 594.885 us |       finite |
|      CCCL_fp64emu_mid | 528482304 |    300x |   1.270 ms | 0.08% |   1.246 ms | 0.04% | 424.297G |    420x |   1.243 ms | rel 3.09e-14 |
|  CCCL_fp64emu_unp_mid | 528482304 |    330x | 707.010 us | 0.22% | 682.899 us | 0.09% | 773.880G |    764x | 680.002 us | rel 1.78e-15 |

## bench_fma

### [0] NVIDIA A40

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|          CCCL_fp32mp2_mid |  528482304 |    126x | 515.366 us | 0.42% | 491.032 us | 0.14% |   1.076T |   1064x | 498.540 us | rel 6.01e-14 |
|            uFP64_DualPipe |  660602880 |    630x |   1.454 ms | 0.58% |   1.430 ms | 0.57% | 461.932G |    630x |   1.422 ms |       finite |
|          CCCL_fp32mp2_low |  528482304 |     22x | 473.912 us | 0.42% | 448.559 us | 0.05% |   1.178T |   1152x | 452.934 us | rel 4.06e-13 |
|             DF64_Lazy_48b |  528482304 |    350x | 363.201 us | 0.61% | 338.836 us | 0.34% |   1.560T |   1529x | 341.616 us | rel 1.15e-04 |
|  CCCL_fp64emu_unp_mid_fma |  528482304 |    350x |   5.158 ms | 0.39% |   5.134 ms | 0.39% | 102.933G |    350x |   5.124 ms | rel 8.68e-16 |
|               uFP64_Exact |  528482304 |    372x |   2.596 ms | 0.06% |   2.572 ms | 0.05% | 205.501G |    372x |   2.569 ms |        0 ULP |
|            BFP64_DualPipe | 1189085184 |    164x | 976.959 us | 0.19% | 951.546 us | 0.05% |   1.250T |    550x | 948.792 us |       finite |
|     TriPipe_TC_BFP_Native | 1321205760 |    480x | 847.100 us | 0.14% | 823.019 us | 0.07% |   1.605T |    635x | 820.647 us |       finite |
|        uFP64_Exact_Native |  528482304 |    318x |   2.613 ms | 0.05% |   2.589 ms | 0.03% | 204.147G |    318x |   2.586 ms |        0 ULP |
|        BFP64_SplitAcc_58b |  528482304 |     10x | 495.129 us | 0.11% | 471.040 us | 0.00% |   1.122T |   1107x | 468.301 us |       finite |
|           Ozaki2_DualPipe | 1085865984 |    334x | 153.050 us | 0.48% | 129.285 us | 0.35% |   8.399T |  11769x | 127.006 us |       finite |
|          TF72_Kouya26_72b |  528482304 |    302x |   2.406 ms | 0.66% |   2.382 ms | 0.67% | 221.866G |    302x |   2.422 ms | rel 8.68e-16 |
| CCCL_fp64emu_unp_high_fma |  528482304 |    358x |   5.163 ms | 0.56% |   5.138 ms | 0.56% | 102.857G |    358x |   5.124 ms | rel 8.68e-16 |
|                 SoftFloat |  528482304 |    340x |   5.490 ms | 0.10% |   5.466 ms | 0.10% |  96.690G |    340x |   5.465 ms |        0 ULP |
|          DF64_Kouya26_48b |  528482304 |    388x | 603.699 us | 1.51% | 579.428 us | 1.56% | 912.075G |    892x | 587.430 us | rel 6.59e-14 |
|  CCCL_fp64emu_unp_mid_mad |  528482304 |    338x |   2.652 ms | 0.58% |   2.627 ms | 0.58% | 201.137G |    338x |   2.615 ms | rel 8.68e-16 |
|                 uFP64_61b |  528482304 |    302x |   1.890 ms | 0.06% |   1.866 ms | 0.02% | 283.279G |    302x |   1.863 ms | rel 1.08e-15 |
|      uFP64_Exact_DualPipe |  528482304 |    334x |   1.319 ms | 0.07% |   1.294 ms | 0.03% | 408.278G |    405x |   1.307 ms |       finite |
|               Native_FP64 |  528482304 |    588x |   2.197 ms | 0.43% |   2.173 ms | 0.42% | 243.220G |    588x |   2.165 ms |        0 ULP |
|      CCCL_fp64emu_mid_mad |  528482304 |     90x |   4.680 ms | 0.02% |   4.655 ms | 0.02% | 113.519G |    112x |   4.653 ms | rel 6.51e-16 |
|             Ozaki2_CRT_S8 | 2113929216 |    318x | 259.326 us | 0.34% | 235.311 us | 0.18% |   8.984T |   2187x | 232.982 us |       finite |
|            TC_FP64_MMA_S8 |  528482304 |    332x | 256.566 us | 0.29% | 232.701 us | 0.19% |   2.271T |   2215x | 230.229 us |       finite |
|     CCCL_fp64emu_high_fma |  528482304 |    312x |   7.298 ms | 0.02% |   7.274 ms | 0.01% |  72.654G |    312x |   7.272 ms |        0 ULP |
|              DF64_Opt_48b |  528482304 |    430x | 559.074 us | 0.46% | 535.007 us | 0.46% | 987.805G |    973x | 542.665 us | rel 8.89e-14 |

## bench_div_sqrt

### [0] NVIDIA A40

|  Op   |        Method        |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |
|-------|----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|
|   div |            SoftFloat | 132120576 |    518x |   1.679 ms | 0.61% |   1.655 ms | 0.61% |  79.845G |    518x |   1.647 ms |        0 ULP |
|  sqrt |            SoftFloat | 132120576 |    312x |   1.317 ms | 0.10% |   1.293 ms | 0.06% | 102.178G |    405x |   1.290 ms |        0 ULP |
|   div |      uFP64_Cubic_60b | 132120576 |     82x | 716.294 us | 0.12% | 692.274 us | 0.03% | 190.850G |    755x | 689.505 us | rel 1.35e-16 |
|  sqrt |      uFP64_Cubic_60b | 132120576 |    358x | 464.911 us | 0.18% | 440.935 us | 0.11% | 299.637G |   1178x | 438.182 us | rel 1.11e-16 |
| rsqrt |      uFP64_Cubic_60b | 132120576 |    182x | 469.374 us | 0.16% | 445.406 us | 0.06% | 296.629G |   1168x | 442.612 us |        0 ULP |
|   div |     CCCL_fp32mp2_mid | 132120576 |    302x | 165.915 us | 0.49% | 141.987 us | 0.34% | 930.513G |   3594x | 145.577 us | rel 7.20e-14 |
|  sqrt |     CCCL_fp32mp2_mid | 132120576 |    404x | 377.865 us | 1.63% | 353.734 us | 1.61% | 373.503G |   1485x | 346.298 us | rel 1.11e-16 |
| rsqrt |     CCCL_fp32mp2_mid | 132120576 |    306x | 356.116 us | 0.21% | 332.111 us | 0.14% | 397.821G |   1562x | 329.445 us | rel 3.70e-15 |
|   div |    CCCL_fp64emu_high | 132120576 |    340x |   1.710 ms | 0.28% |   1.685 ms | 0.28% |  78.390G |    340x |   1.700 ms |        0 ULP |
|  sqrt |    CCCL_fp64emu_high | 132120576 |    486x |   1.684 ms | 0.46% |   1.659 ms | 0.46% |  79.616G |    486x |   1.651 ms |        0 ULP |
| rsqrt |    CCCL_fp64emu_high | 132120576 |    320x |   3.361 ms | 0.13% |   3.337 ms | 0.12% |  39.598G |    320x |   3.334 ms |        0 ULP |
|   div | uFP64_Exact_DualPipe |  78446592 |    420x | 489.011 us | 0.61% | 465.062 us | 0.62% | 168.680G |   1119x | 470.835 us |       finite |
|   div |         DF64_Opt_48b | 132120576 |     60x | 174.847 us | 1.02% | 149.521 us | 0.24% | 883.625G |   3403x | 150.295 us | rel 1.19e-13 |
|  sqrt |         Mesa_float64 | 132120576 |    408x |   2.511 ms | 0.13% |   2.487 ms | 0.13% |  53.130G |    408x |   2.484 ms |        0 ULP |
|   div |       uFP64_DualPipe |  74317824 |    302x | 382.708 us | 0.21% | 358.739 us | 0.13% | 207.164G |   1447x | 358.793 us |       finite |
|   div | CCCL_fp64emu_unp_mid | 132120576 |    632x |   1.578 ms | 0.44% |   1.554 ms | 0.43% |  85.018G |    632x |   1.558 ms | rel 2.69e-16 |
|  sqrt | CCCL_fp64emu_unp_mid | 132120576 |    312x |   1.476 ms | 0.24% |   1.452 ms | 0.23% |  90.993G |    361x |   1.448 ms |        0 ULP |
| rsqrt | CCCL_fp64emu_unp_mid | 132120576 |    560x |   2.871 ms | 0.67% |   2.846 ms | 0.68% |  46.420G |    560x |   2.859 ms | rel 1.76e-16 |
|   div |          Native_FP64 | 132120576 |    386x |   4.079 ms | 0.32% |   4.055 ms | 0.33% |  32.582G |    386x |   4.047 ms |        0 ULP |
|  sqrt |          Native_FP64 | 132120576 |     10x |   4.084 ms | 0.02% |   4.060 ms | 0.00% |  32.541G |    129x |   4.058 ms |        0 ULP |
| rsqrt |          Native_FP64 | 132120576 |     10x |   2.644 ms | 0.02% |   2.619 ms | 0.00% |  50.439G |    200x |   2.617 ms |        0 ULP |
|   div |          uFP64_Exact | 132120576 |    320x | 897.609 us | 0.08% | 873.616 us | 0.06% | 151.234G |    599x | 876.546 us |        0 ULP |
|  sqrt |          uFP64_Exact | 132120576 |    380x | 636.977 us | 0.21% | 612.732 us | 0.09% | 215.625G |    852x | 617.283 us |        0 ULP |
| rsqrt |          uFP64_Exact | 132120576 |    328x | 499.786 us | 0.38% | 475.586 us | 0.13% | 277.806G |   1098x | 469.379 us |        0 ULP |
|   div |   uFP64_Exact_Native | 132120576 |    348x | 899.505 us | 0.08% | 875.511 us | 0.04% | 150.907G |    597x | 887.721 us |        0 ULP |
|  sqrt |   uFP64_Exact_Native | 132120576 |    500x | 639.644 us | 0.64% | 615.549 us | 0.63% | 214.639G |    853x | 615.268 us |        0 ULP |
| rsqrt |   uFP64_Exact_Native | 132120576 |    322x | 500.302 us | 0.45% | 476.249 us | 0.44% | 277.419G |   1095x | 469.697 us |        0 ULP |

## bench_math

### [0] NVIDIA A40

|      Op       | Domain |       Method       |   Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Verify    |    SlowPath    |
|---------------|--------|--------------------|----------|---------|------------|-------|------------|-------|----------|---------|------------|--------------|----------------|
|           log | Narrow |        Native_FP64 | 66060288 |    314x |   8.176 ms | 0.10% |   8.152 ms | 0.10% |   8.104G |    314x |   8.148 ms |        0 ULP |              - |
|          log2 | Narrow |        Native_FP64 | 66060288 |    330x |   8.716 ms | 0.01% |   8.692 ms | 0.01% |   7.600G |    330x |   8.690 ms |        0 ULP |              - |
|         log10 | Narrow |        Native_FP64 | 66060288 |    314x |   8.716 ms | 0.01% |   8.692 ms | 0.01% |   7.600G |    314x |   8.690 ms |        0 ULP |              - |
|         log1p | Narrow |        Native_FP64 | 66060288 |    448x |  14.107 ms | 0.01% |  14.082 ms | 0.01% |   4.691G |    448x |  14.080 ms |        0 ULP |              - |
|           exp | Narrow |        Native_FP64 | 66060288 |    302x |   4.336 ms | 0.03% |   4.311 ms | 0.01% |  15.322G |    302x |   4.309 ms |        0 ULP |              - |
|          exp2 | Narrow |        Native_FP64 | 66060288 |     10x |   4.603 ms | 0.02% |   4.578 ms | 0.00% |  14.429G |    114x |   4.576 ms |        0 ULP |              - |
|         exp10 | Narrow |        Native_FP64 | 66060288 |     10x |   4.873 ms | 0.03% |   4.848 ms | 0.00% |  13.627G |    108x |   4.845 ms |        0 ULP |              - |
|         expm1 | Narrow |        Native_FP64 | 66060288 |    286x |   5.335 ms | 0.02% |   5.311 ms | 0.01% |  12.439G |    286x |   5.309 ms |        0 ULP |              - |
|           sin | Narrow |        Native_FP64 | 66060288 |    302x |   4.966 ms | 0.03% |   4.942 ms | 0.02% |  13.367G |    302x |   4.940 ms |        0 ULP |              - |
|           cos | Narrow |        Native_FP64 | 66060288 |    344x |   4.955 ms | 0.03% |   4.931 ms | 0.02% |  13.397G |    344x |   4.929 ms |        0 ULP |              - |
|           tan | Narrow |        Native_FP64 | 66060288 |    712x |   6.966 ms | 0.02% |   6.942 ms | 0.01% |   9.517G |    712x |   6.939 ms |        0 ULP |              - |
|        sincos | Narrow |        Native_FP64 | 66060288 |    318x |   6.695 ms | 0.01% |   6.671 ms | 0.01% |   9.903G |    318x |   6.669 ms |        0 ULP |              - |
|         sinpi | Narrow |        Native_FP64 | 66060288 |    474x |   4.986 ms | 0.02% |   4.962 ms | 0.01% |  13.314G |    474x |   4.960 ms |        0 ULP |              - |
|         cospi | Narrow |        Native_FP64 | 66060288 |    434x |   4.503 ms | 0.03% |   4.479 ms | 0.01% |  14.749G |    434x |   4.477 ms |        0 ULP |              - |
|      sincospi | Narrow |        Native_FP64 | 66060288 |    304x |   7.203 ms | 0.01% |   7.179 ms | 0.01% |   9.202G |    304x |   7.176 ms |        0 ULP |              - |
|          atan | Narrow |        Native_FP64 | 66060288 |    342x |   6.715 ms | 0.02% |   6.691 ms | 0.01% |   9.873G |    342x |   6.689 ms |        0 ULP |              - |
|         atan2 | Narrow |        Native_FP64 | 66060288 |    302x |  10.071 ms | 0.01% |  10.046 ms | 0.01% |   6.576G |    302x |  10.044 ms |        0 ULP |              - |
|          asin | Narrow |        Native_FP64 | 66060288 |    346x |  11.367 ms | 0.01% |  11.342 ms | 0.01% |   5.824G |    346x |  11.340 ms |        0 ULP |              - |
|          acos | Narrow |        Native_FP64 | 66060288 |    302x |  11.580 ms | 0.10% |  11.555 ms | 0.10% |   5.717G |    302x |  11.552 ms |        0 ULP |              - |
|           pow | Narrow |        Native_FP64 | 66060288 |    432x |  22.679 ms | 0.01% |  22.655 ms | 0.00% |   2.916G |    432x |  22.653 ms |        0 ULP |              - |
|          powi | Narrow |        Native_FP64 | 66060288 |    300x |  22.679 ms | 0.01% |  22.655 ms | 0.00% |   2.916G |    300x |  22.652 ms |        0 ULP |              - |
|          cbrt | Narrow |        Native_FP64 | 66060288 |     10x |   4.152 ms | 0.03% |   4.128 ms | 0.00% |  16.004G |    127x |   4.125 ms |        0 ULP |              - |
|         rcbrt | Narrow |        Native_FP64 | 66060288 |    300x |   4.435 ms | 0.03% |   4.411 ms | 0.01% |  14.978G |    300x |   4.408 ms |        0 ULP |              - |
|         hypot | Narrow |        Native_FP64 | 66060288 |    312x |   4.012 ms | 0.03% |   3.988 ms | 0.01% |  16.565G |    312x |   3.986 ms |        0 ULP |              - |
|        rhypot | Narrow |        Native_FP64 | 66060288 |    362x |   3.183 ms | 0.04% |   3.159 ms | 0.02% |  20.913G |    362x |   3.157 ms |        0 ULP |              - |
|        norm3d | Narrow |        Native_FP64 | 66060288 |    374x |   5.882 ms | 0.04% |   5.858 ms | 0.03% |  11.278G |    374x |   5.855 ms |        0 ULP |              - |
|        norm4d | Narrow |        Native_FP64 | 66060288 |    324x |   7.219 ms | 0.01% |   7.194 ms | 0.01% |   9.182G |    324x |   7.192 ms |        0 ULP |              - |
|       rnorm3d | Narrow |        Native_FP64 | 66060288 |    396x |   5.909 ms | 0.02% |   5.884 ms | 0.01% |  11.226G |    396x |   5.882 ms |        0 ULP |              - |
|       rnorm4d | Narrow |        Native_FP64 | 66060288 |    410x |   7.247 ms | 0.01% |   7.223 ms | 0.01% |   9.146G |    410x |   7.220 ms |        0 ULP |              - |
|          norm | Narrow |        Native_FP64 | 66060288 |    318x |   9.322 ms | 0.02% |   9.298 ms | 0.01% |   7.105G |    318x |   9.295 ms |        0 ULP |              - |
|         rnorm | Narrow |        Native_FP64 | 66060288 |    304x |   8.779 ms | 0.01% |   8.755 ms | 0.01% |   7.545G |    304x |   8.753 ms |        0 ULP |              - |
|          sinh | Narrow |        Native_FP64 | 66060288 |     10x |   2.681 ms | 0.04% |   2.656 ms | 0.00% |  24.870G |    197x |   2.654 ms |        0 ULP |              - |
|          cosh | Narrow |        Native_FP64 | 66060288 |    330x |   5.855 ms | 0.02% |   5.831 ms | 0.01% |  11.330G |    330x |   5.829 ms |        0 ULP |              - |
|          tanh | Narrow |        Native_FP64 | 66060288 |    324x |  10.050 ms | 0.01% |  10.026 ms | 0.01% |   6.589G |    324x |  10.024 ms |        0 ULP |              - |
|         asinh | Narrow |        Native_FP64 | 66060288 |    476x |  17.477 ms | 0.01% |  17.452 ms | 0.00% |   3.785G |    476x |  17.450 ms |        0 ULP |              - |
|         acosh | Narrow |        Native_FP64 | 66060288 |    312x |  11.260 ms | 0.01% |  11.235 ms | 0.01% |   5.880G |    312x |  11.233 ms |        0 ULP |              - |
|         atanh | Narrow |        Native_FP64 | 66060288 |    318x |  11.257 ms | 0.01% |  11.233 ms | 0.01% |   5.881G |    318x |  11.231 ms |        0 ULP |              - |
|           erf | Narrow |        Native_FP64 | 66060288 |    318x |  12.225 ms | 0.01% |  12.200 ms | 0.00% |   5.415G |    318x |  12.198 ms |        0 ULP |              - |
|          erfc | Narrow |        Native_FP64 | 66060288 |    302x |  16.590 ms | 0.01% |  16.566 ms | 0.00% |   3.988G |    302x |  16.563 ms |        0 ULP |              - |
|         erfcx | Narrow |        Native_FP64 | 66060288 |    328x |  11.025 ms | 0.01% |  11.001 ms | 0.00% |   6.005G |    328x |  10.999 ms |        0 ULP |              - |
|        erfinv | Narrow |        Native_FP64 | 66060288 |    320x |  13.273 ms | 0.01% |  13.248 ms | 0.00% |   4.986G |    320x |  13.246 ms |        0 ULP |              - |
|       erfcinv | Narrow |        Native_FP64 | 66060288 |    414x |  14.065 ms | 0.01% |  14.041 ms | 0.00% |   4.705G |    414x |  14.039 ms |        0 ULP |              - |
|       normcdf | Narrow |        Native_FP64 | 66060288 |    354x |  19.539 ms | 0.01% |  19.514 ms | 0.00% |   3.385G |    354x |  19.512 ms |        0 ULP |              - |
|    normcdfinv | Narrow |        Native_FP64 | 66060288 |    434x |  15.148 ms | 0.01% |  15.124 ms | 0.00% |   4.368G |    434x |  15.122 ms |        0 ULP |              - |
|        lgamma | Narrow |        Native_FP64 | 66060288 |    324x |  18.683 ms | 0.02% |  18.659 ms | 0.01% |   3.540G |    324x |  18.657 ms |        0 ULP |              - |
|        tgamma | Narrow |        Native_FP64 | 66060288 |    308x |   8.681 ms | 0.02% |   8.657 ms | 0.01% |   7.631G |    308x |   8.654 ms |        0 ULP |              - |
| cyl_bessel_i0 | Narrow |        Native_FP64 | 66060288 |    302x |   5.410 ms | 0.02% |   5.385 ms | 0.01% |  12.267G |    302x |   5.383 ms |        0 ULP |              - |
| cyl_bessel_i1 | Narrow |        Native_FP64 | 66060288 |    306x |   5.632 ms | 0.02% |   5.608 ms | 0.01% |  11.780G |    306x |   5.606 ms |        0 ULP |              - |
|            j0 | Narrow |        Native_FP64 | 66060288 |    320x |   5.678 ms | 0.02% |   5.653 ms | 0.01% |  11.685G |    320x |   5.651 ms |        0 ULP |              - |
|            j1 | Narrow |        Native_FP64 | 66060288 |    306x |   5.943 ms | 0.01% |   5.919 ms | 0.01% |  11.161G |    306x |   5.917 ms |        0 ULP |              - |
|            y0 | Narrow |        Native_FP64 | 66060288 |    316x |  18.092 ms | 0.01% |  18.068 ms | 0.00% |   3.656G |    316x |  18.065 ms |        0 ULP |              - |
|            y1 | Narrow |        Native_FP64 | 66060288 |    334x |  19.607 ms | 0.00% |  19.583 ms | 0.00% |   3.373G |    334x |  19.581 ms |        0 ULP |              - |
|            jn | Narrow |        Native_FP64 | 66060288 |    196x |  76.777 ms | 0.00% |  76.751 ms | 0.00% | 860.706M |    196x |  76.749 ms |        0 ULP |              - |
|            yn | Narrow |        Native_FP64 | 66060288 |    349x |  43.061 ms | 0.00% |  43.036 ms | 0.00% |   1.535G |    349x |  43.034 ms |        0 ULP |              - |
|           log |   Wide |        Native_FP64 | 66060288 |    322x |   8.467 ms | 0.01% |   8.442 ms | 0.01% |   7.825G |    322x |   8.441 ms |        0 ULP |              - |
|          log2 |   Wide |        Native_FP64 | 66060288 |    306x |   9.009 ms | 0.01% |   8.985 ms | 0.01% |   7.353G |    306x |   8.983 ms |        0 ULP |              - |
|         log10 |   Wide |        Native_FP64 | 66060288 |    320x |   9.009 ms | 0.01% |   8.985 ms | 0.01% |   7.353G |    320x |   8.983 ms |        0 ULP |              - |
|         log1p |   Wide |        Native_FP64 | 66060288 |    308x |  14.430 ms | 0.01% |  14.405 ms | 0.00% |   4.586G |    308x |  14.404 ms |        0 ULP |              - |
|           exp |   Wide |        Native_FP64 | 66060288 |     10x |   4.616 ms | 0.02% |   4.592 ms | 0.00% |  14.387G |    114x |   4.590 ms |        0 ULP |              - |
|          exp2 |   Wide |        Native_FP64 | 66060288 |    358x |   4.883 ms | 0.02% |   4.858 ms | 0.01% |  13.598G |    358x |   4.857 ms |        0 ULP |              - |
|         exp10 |   Wide |        Native_FP64 | 66060288 |    304x |   5.152 ms | 0.02% |   5.128 ms | 0.01% |  12.883G |    304x |   5.126 ms |        0 ULP |              - |
|         expm1 |   Wide |        Native_FP64 | 66060288 |    466x |   6.168 ms | 0.02% |   6.143 ms | 0.01% |  10.753G |    466x |   6.142 ms |        0 ULP |              - |
|           sin |   Wide |        Native_FP64 | 66060288 |    376x |   5.307 ms | 0.03% |   5.282 ms | 0.02% |  12.506G |    376x |   5.281 ms |        0 ULP |              - |
|           cos |   Wide |        Native_FP64 | 66060288 |    398x |   5.308 ms | 0.03% |   5.284 ms | 0.02% |  12.503G |    398x |   5.282 ms |        0 ULP |              - |
|           tan |   Wide |        Native_FP64 | 66060288 |    326x |   9.118 ms | 0.09% |   9.093 ms | 0.09% |   7.265G |    326x |   9.093 ms |        0 ULP |              - |
|        sincos |   Wide |        Native_FP64 | 66060288 |    306x |   6.978 ms | 0.02% |   6.953 ms | 0.01% |   9.501G |    306x |   6.952 ms |        0 ULP |              - |
|         sinpi |   Wide |        Native_FP64 | 66060288 |    346x |   5.250 ms | 0.02% |   5.226 ms | 0.02% |  12.641G |    346x |   5.224 ms |        0 ULP |              - |
|         cospi |   Wide |        Native_FP64 | 66060288 |    390x |   4.782 ms | 0.03% |   4.758 ms | 0.02% |  13.885G |    390x |   4.756 ms |        0 ULP |              - |
|      sincospi |   Wide |        Native_FP64 | 66060288 |    432x |   7.485 ms | 0.01% |   7.460 ms | 0.01% |   8.855G |    432x |   7.459 ms |        0 ULP |              - |
|          atan |   Wide |        Native_FP64 | 66060288 |    620x |   8.011 ms | 0.02% |   7.986 ms | 0.01% |   8.272G |    620x |   7.985 ms |        0 ULP |              - |
|         atan2 |   Wide |        Native_FP64 | 66060288 |    362x |  10.365 ms | 0.01% |  10.340 ms | 0.01% |   6.389G |    362x |  10.339 ms |        0 ULP |              - |
|          asin |   Wide |        Native_FP64 | 66060288 |     10x |  11.663 ms | 0.01% |  11.638 ms | 0.00% |   5.676G |     45x |  11.636 ms |        0 ULP |              - |
|          acos |   Wide |        Native_FP64 | 66060288 |    314x |  12.467 ms | 0.01% |  12.442 ms | 0.01% |   5.310G |    314x |  12.440 ms |        0 ULP |              - |
|           pow |   Wide |        Native_FP64 | 66060288 |    308x |  22.972 ms | 0.01% |  22.947 ms | 0.00% |   2.879G |    308x |  22.946 ms |        0 ULP |              - |
|          powi |   Wide |        Native_FP64 | 66060288 |    320x |  23.247 ms | 0.00% |  23.222 ms | 0.00% |   2.845G |    320x |  23.220 ms |        0 ULP |              - |
|          cbrt |   Wide |        Native_FP64 | 66060288 |    308x |   4.446 ms | 0.03% |   4.422 ms | 0.01% |  14.940G |    308x |   4.420 ms |        0 ULP |              - |
|         rcbrt |   Wide |        Native_FP64 | 66060288 |    434x |   4.729 ms | 0.02% |   4.705 ms | 0.01% |  14.041G |    434x |   4.703 ms |        0 ULP |              - |
|         hypot |   Wide |        Native_FP64 | 66060288 |    348x |   4.297 ms | 0.03% |   4.272 ms | 0.01% |  15.463G |    348x |   4.271 ms |        0 ULP |              - |
|        rhypot |   Wide |        Native_FP64 | 66060288 |    348x |   3.475 ms | 0.03% |   3.450 ms | 0.02% |  19.146G |    348x |   3.448 ms |        0 ULP |              - |
|        norm3d |   Wide |        Native_FP64 | 66060288 |    304x |   6.170 ms | 0.02% |   6.146 ms | 0.01% |  10.749G |    304x |   6.144 ms |        0 ULP |              - |
|        norm4d |   Wide |        Native_FP64 | 66060288 |    300x |   7.508 ms | 0.02% |   7.483 ms | 0.01% |   8.828G |    300x |   7.482 ms |        0 ULP |              - |
|       rnorm3d |   Wide |        Native_FP64 | 66060288 |    596x |   6.196 ms | 0.01% |   6.172 ms | 0.01% |  10.704G |    596x |   6.170 ms |        0 ULP |              - |
|       rnorm4d |   Wide |        Native_FP64 | 66060288 |    472x |   7.532 ms | 0.02% |   7.508 ms | 0.01% |   8.799G |    472x |   7.506 ms |        0 ULP |              - |
|          norm |   Wide |        Native_FP64 | 66060288 |    310x |   9.596 ms | 0.01% |   9.572 ms | 0.01% |   6.901G |    310x |   9.570 ms |        0 ULP |              - |
|         rnorm |   Wide |        Native_FP64 | 66060288 |    302x |   9.054 ms | 0.01% |   9.029 ms | 0.01% |   7.316G |    302x |   9.028 ms |        0 ULP |              - |
|          sinh |   Wide |        Native_FP64 | 66060288 |    252x |  10.777 ms | 0.01% |  10.752 ms | 0.00% |   6.144G |    252x |  10.751 ms |        0 ULP |              - |
|          cosh |   Wide |        Native_FP64 | 66060288 |    500x |   6.140 ms | 0.01% |   6.116 ms | 0.01% |  10.801G |    500x |   6.115 ms |        0 ULP |              - |
|          tanh |   Wide |        Native_FP64 | 66060288 |    302x |  10.355 ms | 0.01% |  10.330 ms | 0.00% |   6.395G |    302x |  10.329 ms |        0 ULP |              - |
|         asinh |   Wide |        Native_FP64 | 66060288 |    322x |  17.782 ms | 0.01% |  17.757 ms | 0.00% |   3.720G |    322x |  17.756 ms |        0 ULP |              - |
|         acosh |   Wide |        Native_FP64 | 66060288 |    302x |  17.229 ms | 0.01% |  17.205 ms | 0.00% |   3.840G |    302x |  17.203 ms |        0 ULP |              - |
|         atanh |   Wide |        Native_FP64 | 66060288 |    300x |  11.550 ms | 0.01% |  11.526 ms | 0.01% |   5.732G |    300x |  11.524 ms |        0 ULP |              - |
|           erf |   Wide |        Native_FP64 | 66060288 |    334x |  12.509 ms | 0.01% |  12.484 ms | 0.00% |   5.292G |    334x |  12.483 ms |        0 ULP |              - |
|          erfc |   Wide |        Native_FP64 | 66060288 |    316x |  16.882 ms | 0.01% |  16.857 ms | 0.00% |   3.919G |    316x |  16.855 ms |        0 ULP |              - |
|         erfcx |   Wide |        Native_FP64 | 66060288 |    340x |  20.266 ms | 0.01% |  20.241 ms | 0.00% |   3.264G |    340x |  20.240 ms |        0 ULP |              - |
|        erfinv |   Wide |        Native_FP64 | 66060288 |    304x |  13.561 ms | 0.01% |  13.537 ms | 0.00% |   4.880G |    304x |  13.535 ms |        0 ULP |              - |
|       erfcinv |   Wide |        Native_FP64 | 66060288 |    418x |  14.353 ms | 0.01% |  14.329 ms | 0.00% |   4.610G |    418x |  14.327 ms |        0 ULP |              - |
|       normcdf |   Wide |        Native_FP64 | 66060288 |    342x |  19.826 ms | 0.01% |  19.802 ms | 0.00% |   3.336G |    342x |  19.800 ms |        0 ULP |              - |
|    normcdfinv |   Wide |        Native_FP64 | 66060288 |    300x |  15.435 ms | 0.01% |  15.410 ms | 0.00% |   4.287G |    300x |  15.409 ms |        0 ULP |              - |
|        lgamma |   Wide |        Native_FP64 | 66060288 |    306x |  45.206 ms | 0.00% |  45.181 ms | 0.00% |   1.462G |    306x |  45.180 ms |        0 ULP |              - |
|        tgamma |   Wide |        Native_FP64 | 66060288 |    196x |  76.805 ms | 0.00% |  76.780 ms | 0.00% | 860.385M |    196x |  76.779 ms |        0 ULP |              - |
| cyl_bessel_i0 |   Wide |        Native_FP64 | 66060288 |    372x |  17.389 ms | 0.01% |  17.365 ms | 0.00% |   3.804G |    372x |  17.363 ms |        0 ULP |              - |
| cyl_bessel_i1 |   Wide |        Native_FP64 | 66060288 |    310x |  17.627 ms | 0.01% |  17.602 ms | 0.00% |   3.753G |    310x |  17.601 ms |        0 ULP |              - |
|            j0 |   Wide |        Native_FP64 | 66060288 |    334x |  26.831 ms | 0.02% |  26.806 ms | 0.02% |   2.464G |    334x |  26.804 ms |        0 ULP |              - |
|            j1 |   Wide |        Native_FP64 | 66060288 |    308x |  27.365 ms | 0.00% |  27.340 ms | 0.00% |   2.416G |    308x |  27.339 ms |        0 ULP |              - |
|            y0 |   Wide |        Native_FP64 | 66060288 |    322x |  36.812 ms | 0.08% |  36.787 ms | 0.08% |   1.796G |    322x |  36.791 ms |        0 ULP |              - |
|            y1 |   Wide |        Native_FP64 | 66060288 |    357x |  42.005 ms | 0.02% |  41.979 ms | 0.02% |   1.574G |    357x |  41.978 ms |        0 ULP |              - |
|            jn |   Wide |        Native_FP64 | 66060288 |    122x | 123.370 ms | 0.00% | 123.344 ms | 0.00% | 535.579M |    122x | 123.343 ms |        0 ULP |              - |
|            yn |   Wide |        Native_FP64 | 66060288 |    178x |  84.654 ms | 0.11% |  84.628 ms | 0.11% | 780.592M |    178x |  84.645 ms |        0 ULP |              - |
|           log | Narrow |        uFP64_Exact | 66060288 |    516x |   3.923 ms | 0.44% |   3.898 ms | 0.45% |  16.946G |    516x |   3.896 ms | rel 1.54e-16 |  0.0008% (528) |
|          log2 | Narrow |        uFP64_Exact | 66060288 |    630x |   4.109 ms | 0.90% |   4.085 ms | 0.90% |  16.173G |    630x |   4.096 ms | rel 4.11e-16 |  0.0008% (518) |
|         log10 | Narrow |        uFP64_Exact | 66060288 |    440x |   4.223 ms | 0.56% |   4.198 ms | 0.57% |  15.735G |    440x |   4.206 ms | rel 3.50e-16 |  0.0007% (474) |
|         log1p | Narrow |        uFP64_Exact | 66060288 |    492x |   4.885 ms | 0.52% |   4.860 ms | 0.52% |  13.591G |    492x |   4.870 ms | rel 2.87e-16 |  0.0008% (507) |
|           exp | Narrow |        uFP64_Exact | 66060288 |    344x |   2.854 ms | 0.15% |   2.830 ms | 0.15% |  23.344G |    344x |   2.828 ms | rel 2.70e-16 |   0.0001% (74) |
|          exp2 | Narrow |        uFP64_Exact | 66060288 |    496x |   2.953 ms | 0.44% |   2.928 ms | 0.44% |  22.562G |    496x |   2.939 ms | rel 3.17e-16 |   0.0001% (62) |
|         exp10 | Narrow |        uFP64_Exact | 66060288 |    404x |   2.918 ms | 0.39% |   2.894 ms | 0.39% |  22.830G |    404x |   2.897 ms | rel 2.72e-16 |   0.0001% (36) |
|         expm1 | Narrow |        uFP64_Exact | 66060288 |    410x |   3.179 ms | 0.40% |   3.154 ms | 0.39% |  20.945G |    410x |   3.153 ms | rel 3.48e-16 |  0.0004% (264) |
|           sin | Narrow |        uFP64_Exact | 66060288 |    430x |   3.128 ms | 0.42% |   3.104 ms | 0.42% |  21.284G |    430x |   3.097 ms | rel 2.38e-16 |   0.0001% (87) |
|           cos | Narrow |        uFP64_Exact | 66060288 |    602x |   2.783 ms | 0.75% |   2.759 ms | 0.76% |  23.947G |    602x |   2.765 ms | rel 2.58e-16 |   0.0001% (72) |
|           tan | Narrow |        uFP64_Exact | 66060288 |    368x |   3.740 ms | 0.38% |   3.715 ms | 0.38% |  17.781G |    368x |   3.716 ms | rel 2.04e-16 |  0.0002% (133) |
|        sincos | Narrow |        uFP64_Exact | 66060288 |    466x |   4.130 ms | 0.44% |   4.105 ms | 0.44% |  16.091G |    466x |   4.126 ms | rel 1.67e-16 |  0.0002% (159) |
|         sinpi | Narrow |        uFP64_Exact | 66060288 |    450x |   2.915 ms | 0.67% |   2.890 ms | 0.67% |  22.855G |    450x |   2.899 ms | rel 2.49e-16 |  0.0002% (114) |
|         cospi | Narrow |        uFP64_Exact | 66060288 |    380x |   3.420 ms | 0.46% |   3.395 ms | 0.46% |  19.456G |    380x |   3.398 ms | rel 7.60e-13 |  0.0002% (124) |
|      sincospi | Narrow |        uFP64_Exact | 66060288 |    466x |   4.487 ms | 0.69% |   4.462 ms | 0.70% |  14.806G |    466x |   4.468 ms | rel 2.65e-16 |  0.0011% (748) |
|          atan | Narrow |        uFP64_Exact | 66060288 |    398x |   3.672 ms | 0.70% |   3.648 ms | 0.71% |  18.109G |    398x |   3.640 ms | rel 2.47e-16 |  0.0004% (259) |
|         atan2 | Narrow |        uFP64_Exact | 66060288 |    388x |   3.956 ms | 1.12% |   3.932 ms | 1.13% |  16.802G |    388x |   3.929 ms | rel 3.14e-16 |  0.0004% (239) |
|          asin | Narrow |        uFP64_Exact | 66060288 |    554x |   7.614 ms | 0.39% |   7.589 ms | 0.39% |   8.704G |    554x |   7.601 ms | rel 4.11e-16 |    0.0000% (6) |
|          acos | Narrow |        uFP64_Exact | 66060288 |    432x |   7.010 ms | 0.45% |   6.986 ms | 0.46% |   9.456G |    432x |   6.990 ms | rel 2.18e-16 |   0.0000% (19) |
|           pow | Narrow |        uFP64_Exact | 66060288 |    782x |  10.520 ms | 1.07% |  10.495 ms | 1.07% |   6.295G |    782x |  10.519 ms | rel 2.99e-16 | 0.0062% (4100) |
|          powi | Narrow |        uFP64_Exact | 66060288 |    304x |   2.088 ms | 0.69% |   2.064 ms | 0.69% |  32.006G |    304x |   2.074 ms | rel 3.70e-16 |   0.0000% (33) |
|          cbrt | Narrow |        uFP64_Exact | 66060288 |    408x |   2.028 ms | 0.43% |   2.004 ms | 0.42% |  32.956G |    408x |   2.007 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow |        uFP64_Exact | 66060288 |    556x |   2.313 ms | 0.49% |   2.289 ms | 0.50% |  28.860G |    556x |   2.290 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow |        uFP64_Exact | 66060288 |    500x |   1.960 ms | 0.39% |   1.936 ms | 0.39% |  34.117G |    500x |   1.929 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow |        uFP64_Exact | 66060288 |    300x |   2.176 ms | 0.05% |   2.152 ms | 0.02% |  30.697G |    300x |   2.160 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow |        uFP64_Exact | 66060288 |    230x |   2.186 ms | 0.08% |   2.162 ms | 0.06% |  30.553G |    242x |   2.159 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow |        uFP64_Exact | 66060288 |    314x |   2.516 ms | 0.04% |   2.491 ms | 0.03% |  26.516G |    314x |   2.489 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow |        uFP64_Exact | 66060288 |    410x |   2.428 ms | 0.35% |   2.403 ms | 0.37% |  27.486G |    410x |   2.405 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow |        uFP64_Exact | 66060288 |    638x |   2.794 ms | 0.41% |   2.770 ms | 0.41% |  23.850G |    638x |   2.776 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow |        uFP64_Exact | 66060288 |    320x |   2.567 ms | 0.21% |   2.543 ms | 0.21% |  25.981G |    320x |   2.538 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow |        uFP64_Exact | 66060288 |    502x |   2.879 ms | 0.04% |   2.855 ms | 0.02% |  23.140G |    502x |   2.852 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow |        uFP64_Exact | 66060288 |    344x |   2.073 ms | 0.66% |   2.049 ms | 0.66% |  32.245G |    344x |   2.057 ms | rel 4.19e-16 |  0.0002% (109) |
|          cosh | Narrow |        uFP64_Exact | 66060288 |    414x |   3.639 ms | 0.27% |   3.614 ms | 0.26% |  18.280G |    414x |   3.616 ms | rel 3.91e-16 |   0.0001% (57) |
|          tanh | Narrow |        uFP64_Exact | 66060288 |    512x |   4.253 ms | 0.43% |   4.229 ms | 0.43% |  15.622G |    512x |   4.236 ms | rel 2.49e-16 |  0.0002% (126) |
|         asinh | Narrow |        uFP64_Exact | 66060288 |    698x |   6.448 ms | 0.54% |   6.423 ms | 0.54% |  10.285G |    698x |   6.432 ms | rel 2.44e-16 |  0.0002% (122) |
|         acosh | Narrow |        uFP64_Exact | 66060288 |    346x |   7.379 ms | 0.20% |   7.354 ms | 0.20% |   8.982G |    346x |   7.355 ms | rel 3.55e-16 |  0.0002% (132) |
|         atanh | Narrow |        uFP64_Exact | 66060288 |    386x |   7.133 ms | 0.42% |   7.108 ms | 0.42% |   9.293G |    386x |   7.121 ms | rel 3.98e-16 |  0.0008% (521) |
|           erf | Narrow |        uFP64_Exact | 66060288 |    518x |   4.579 ms | 0.80% |   4.554 ms | 0.80% |  14.505G |    518x |   4.563 ms | rel 2.25e-16 |  0.0002% (129) |
|          erfc | Narrow |        uFP64_Exact | 66060288 |    652x |   4.984 ms | 0.81% |   4.960 ms | 0.81% |  13.319G |    652x |   4.970 ms | rel 2.34e-16 |  0.0015% (988) |
|         erfcx | Narrow |        uFP64_Exact | 66060288 |    372x |   3.989 ms | 0.37% |   3.964 ms | 0.37% |  16.664G |    372x |   3.967 ms | rel 3.57e-16 |   0.0000% (24) |
|        erfinv | Narrow |        uFP64_Exact | 66060288 |    182x |   4.927 ms | 0.18% |   4.903 ms | 0.18% |  13.474G |    182x |   4.916 ms | rel 4.54e-16 |    0.0000% (3) |
|       erfcinv | Narrow |        uFP64_Exact | 66060288 |    402x |   5.854 ms | 0.38% |   5.830 ms | 0.38% |  11.331G |    402x |   5.815 ms | rel 5.58e-16 |    0.0000% (2) |
|       normcdf | Narrow |        uFP64_Exact | 66060288 |    418x |   5.187 ms | 0.43% |   5.162 ms | 0.44% |  12.796G |    418x |   5.170 ms | rel 3.25e-16 |  0.0002% (122) |
|    normcdfinv | Narrow |        uFP64_Exact | 66060288 |    360x |   6.463 ms | 0.63% |   6.439 ms | 0.63% |  10.260G |    360x |   6.432 ms | rel 1.09e-13 |    0.0000% (6) |
|        lgamma | Narrow |        uFP64_Exact | 66060288 |    492x |  12.655 ms | 0.40% |  12.630 ms | 0.40% |   5.230G |    492x |  12.625 ms | rel 3.87e-16 |   0.0001% (77) |
|        tgamma | Narrow |        uFP64_Exact | 66060288 |    464x |   6.704 ms | 0.56% |   6.679 ms | 0.56% |   9.890G |    464x |   6.684 ms | rel 3.40e-16 |   0.0001% (50) |
| cyl_bessel_i0 | Narrow |        uFP64_Exact | 66060288 |    360x |   3.478 ms | 0.41% |   3.454 ms | 0.41% |  19.128G |    360x |   3.459 ms | rel 2.08e-16 |    0.0000% (3) |
| cyl_bessel_i1 | Narrow |        uFP64_Exact | 66060288 |    568x |   3.938 ms | 0.39% |   3.914 ms | 0.39% |  16.877G |    568x |   3.921 ms | rel 4.30e-16 |    0.0000% (5) |
|            j0 | Narrow |        uFP64_Exact | 66060288 |    340x |   4.517 ms | 0.45% |   4.493 ms | 0.46% |  14.704G |    340x |   4.498 ms | rel 5.91e-16 |   0.0000% (18) |
|            j1 | Narrow |        uFP64_Exact | 66060288 |    658x |   4.970 ms | 0.70% |   4.945 ms | 0.70% |  13.358G |    658x |   4.954 ms | rel 2.29e-16 |   0.0001% (46) |
|            y0 | Narrow |        uFP64_Exact | 66060288 |    486x |   6.360 ms | 0.67% |   6.335 ms | 0.67% |  10.428G |    486x |   6.348 ms | rel 4.94e-16 |   0.0001% (82) |
|            y1 | Narrow |        uFP64_Exact | 66060288 |    438x |   6.556 ms | 0.20% |   6.532 ms | 0.20% |  10.114G |    438x |   6.531 ms | rel 5.40e-16 |  0.0002% (140) |
|            jn | Narrow |        uFP64_Exact | 66060288 |    352x |  38.572 ms | 0.01% |  38.547 ms | 0.01% |   1.714G |    352x |  38.545 ms | rel 4.24e-16 |    0.0000% (9) |
|            yn | Narrow |        uFP64_Exact | 66060288 |    388x |  23.710 ms | 0.12% |  23.685 ms | 0.12% |   2.789G |    388x |  23.704 ms | rel 7.72e-16 |   0.0001% (37) |
|           log |   Wide |        uFP64_Exact | 66060288 |    440x |   5.206 ms | 0.55% |   5.181 ms | 0.55% |  12.749G |    440x |   5.170 ms |        0 ULP |  0.0008% (525) |
|          log2 |   Wide |        uFP64_Exact | 66060288 |    526x |   5.412 ms | 0.31% |   5.387 ms | 0.31% |  12.263G |    526x |   5.383 ms | rel 2.50e-14 |  0.0006% (422) |
|         log10 |   Wide |        uFP64_Exact | 66060288 |    560x |   5.604 ms | 0.33% |   5.579 ms | 0.33% |  11.840G |    560x |   5.576 ms | rel 2.68e-14 |  0.0010% (669) |
|         log1p |   Wide |        uFP64_Exact | 66060288 |    382x |   8.937 ms | 0.13% |   8.912 ms | 0.13% |   7.412G |    382x |   8.911 ms |        0 ULP |  0.0006% (387) |
|           exp |   Wide |        uFP64_Exact | 66060288 |    316x |   3.112 ms | 0.17% |   3.088 ms | 0.17% |  21.392G |    316x |   3.085 ms | rel 1.98e-16 |   0.0000% (24) |
|          exp2 |   Wide |        uFP64_Exact | 66060288 |    606x |   3.283 ms | 0.39% |   3.259 ms | 0.39% |  20.272G |    606x |   3.264 ms | rel 2.03e-16 |   0.0001% (56) |
|         exp10 |   Wide |        uFP64_Exact | 66060288 |    576x |   3.175 ms | 0.32% |   3.150 ms | 0.32% |  20.969G |    576x |   3.151 ms | rel 3.90e-16 |   0.0000% (16) |
|         expm1 |   Wide |        uFP64_Exact | 66060288 |    412x |   3.916 ms | 0.40% |   3.892 ms | 0.41% |  16.974G |    412x |   3.884 ms | rel 1.98e-16 |  0.0003% (189) |
|           sin |   Wide |        uFP64_Exact | 66060288 |    372x |   3.664 ms | 0.39% |   3.639 ms | 0.39% |  18.152G |    372x |   3.638 ms | rel 1.32e-15 | 0.0021% (1395) |
|           cos |   Wide |        uFP64_Exact | 66060288 |    454x |   3.537 ms | 0.41% |   3.512 ms | 0.41% |  18.808G |    454x |   3.510 ms | rel 2.84e-16 | 0.0021% (1379) |
|           tan |   Wide |        uFP64_Exact | 66060288 |    650x |   4.567 ms | 0.55% |   4.543 ms | 0.56% |  14.541G |    650x |   4.548 ms | rel 2.93e-16 | 0.0035% (2294) |
|        sincos |   Wide |        uFP64_Exact | 66060288 |    516x |   5.073 ms | 0.46% |   5.048 ms | 0.47% |  13.086G |    516x |   5.046 ms | rel 3.56e-16 | 0.0042% (2774) |
|         sinpi |   Wide |        uFP64_Exact | 66060288 |    384x |   3.496 ms | 0.29% |   3.471 ms | 0.29% |  19.031G |    384x |   3.467 ms | rel 6.21e-16 |  0.0002% (104) |
|         cospi |   Wide |        uFP64_Exact | 66060288 |    518x |   3.458 ms | 0.20% |   3.434 ms | 0.20% |  19.239G |    518x |   3.431 ms | rel 4.34e-16 |  0.0002% (117) |
|      sincospi |   Wide |        uFP64_Exact | 66060288 |    510x |   4.881 ms | 0.47% |   4.857 ms | 0.47% |  13.602G |    510x |   4.857 ms | rel 1.82e-15 |  0.0012% (808) |
|          atan |   Wide |        uFP64_Exact | 66060288 |    420x |   4.241 ms | 0.41% |   4.216 ms | 0.41% |  15.667G |    420x |   4.208 ms | rel 8.48e-16 |  0.0002% (158) |
|         atan2 |   Wide |        uFP64_Exact | 66060288 |    434x |   4.536 ms | 0.30% |   4.511 ms | 0.30% |  14.643G |    434x |   4.510 ms | rel 6.53e-16 |  0.0003% (223) |
|          asin |   Wide |        uFP64_Exact | 66060288 |    390x |   8.082 ms | 0.09% |   8.057 ms | 0.09% |   8.199G |    390x |   8.056 ms | rel 2.03e-15 |   0.0000% (15) |
|          acos |   Wide |        uFP64_Exact | 66060288 |    602x |   8.757 ms | 0.06% |   8.732 ms | 0.05% |   7.565G |    602x |   8.730 ms | rel 2.86e-16 |   0.0000% (16) |
|           pow |   Wide |        uFP64_Exact | 66060288 |    800x |  13.355 ms | 0.52% |  13.330 ms | 0.52% |   4.956G |    800x |  13.320 ms | rel 3.90e-16 | 0.0063% (4161) |
|          powi |   Wide |        uFP64_Exact | 66060288 |    370x |   2.308 ms | 0.46% |   2.283 ms | 0.46% |  28.932G |    370x |   2.288 ms | rel 6.62e-13 |   0.0001% (48) |
|          cbrt |   Wide |        uFP64_Exact | 66060288 |    720x |   2.104 ms | 0.38% |   2.080 ms | 0.38% |  31.758G |    720x |   2.082 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide |        uFP64_Exact | 66060288 |    662x |   2.407 ms | 0.33% |   2.383 ms | 0.33% |  27.726G |    662x |   2.393 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide |        uFP64_Exact | 66060288 |    454x |   2.136 ms | 0.43% |   2.112 ms | 0.43% |  31.282G |    454x |   2.104 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide |        uFP64_Exact | 66060288 |    438x |   2.447 ms | 0.05% |   2.422 ms | 0.04% |  27.270G |    438x |   2.420 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide |        uFP64_Exact | 66060288 |    592x |   2.467 ms | 0.07% |   2.443 ms | 0.05% |  27.038G |    592x |   2.441 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide |        uFP64_Exact | 66060288 |    328x |   2.813 ms | 0.04% |   2.789 ms | 0.04% |  23.689G |    328x |   2.786 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide |        uFP64_Exact | 66060288 |    340x |   2.753 ms | 0.06% |   2.729 ms | 0.05% |  24.210G |    340x |   2.726 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide |        uFP64_Exact | 66060288 |    404x |   3.125 ms | 0.05% |   3.101 ms | 0.04% |  21.302G |    404x |   3.099 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide |        uFP64_Exact | 66060288 |    424x |   3.480 ms | 0.03% |   3.456 ms | 0.02% |  19.114G |    424x |   3.454 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide |        uFP64_Exact | 66060288 |    336x |   3.798 ms | 0.02% |   3.773 ms | 0.01% |  17.507G |    336x |   3.771 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide |        uFP64_Exact | 66060288 |    438x |   5.475 ms | 0.18% |   5.451 ms | 0.17% |  12.120G |    438x |   5.448 ms | rel 4.23e-16 |   0.0001% (87) |
|          cosh |   Wide |        uFP64_Exact | 66060288 |    328x |   4.027 ms | 0.05% |   4.003 ms | 0.05% |  16.503G |    328x |   4.001 ms | rel 2.10e-16 |   0.0001% (47) |
|          tanh |   Wide |        uFP64_Exact | 66060288 |    402x |   5.160 ms | 0.30% |   5.135 ms | 0.31% |  12.865G |    402x |   5.133 ms | rel 6.44e-16 |   0.0001% (88) |
|         asinh |   Wide |        uFP64_Exact | 66060288 |    410x |   7.243 ms | 0.49% |   7.218 ms | 0.49% |   9.152G |    410x |   7.227 ms | rel 3.42e-15 |   0.0001% (56) |
|         acosh |   Wide |        uFP64_Exact | 66060288 |    582x |   8.012 ms | 0.48% |   7.987 ms | 0.48% |   8.271G |    582x |   8.002 ms | rel 3.73e-16 |  0.0002% (103) |
|         atanh |   Wide |        uFP64_Exact | 66060288 |    576x |   6.507 ms | 0.59% |   6.483 ms | 0.59% |  10.190G |    576x |   6.485 ms | rel 3.15e-15 |  0.0007% (473) |
|           erf |   Wide |        uFP64_Exact | 66060288 |    434x |   9.348 ms | 0.68% |   9.323 ms | 0.68% |   7.086G |    434x |   9.321 ms | rel 6.02e-16 |  0.0006% (380) |
|          erfc |   Wide |        uFP64_Exact | 66060288 |    560x |  10.144 ms | 0.37% |  10.119 ms | 0.37% |   6.528G |    560x |  10.120 ms | rel 3.59e-16 | 0.0016% (1061) |
|         erfcx |   Wide |        uFP64_Exact | 66060288 |    496x |  14.980 ms | 0.20% |  14.955 ms | 0.20% |   4.417G |    496x |  14.952 ms | rel 3.49e-16 |   0.0001% (88) |
|        erfinv |   Wide |        uFP64_Exact | 66060288 |    356x |  10.260 ms | 0.16% |  10.235 ms | 0.16% |   6.454G |    356x |  10.232 ms | rel 7.62e-15 |    0.0000% (7) |
|       erfcinv |   Wide |        uFP64_Exact | 66060288 |    530x |   9.458 ms | 0.01% |   9.434 ms | 0.01% |   7.002G |    530x |   9.431 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide |        uFP64_Exact | 66060288 |    502x |  11.772 ms | 0.20% |  11.748 ms | 0.20% |   5.623G |    502x |  11.745 ms | rel 2.20e-16 |  0.0005% (334) |
|    normcdfinv |   Wide |        uFP64_Exact | 66060288 |    450x |  11.656 ms | 0.32% |  11.631 ms | 0.32% |   5.680G |    450x |  11.627 ms | rel 1.39e-15 |    0.0000% (8) |
|        lgamma |   Wide |        uFP64_Exact | 66060288 |    498x |  30.154 ms | 0.30% |  30.129 ms | 0.30% |   2.193G |    498x |  30.122 ms | rel 4.29e-16 |  0.0002% (103) |
|        tgamma |   Wide |        uFP64_Exact | 66060288 |    409x |  36.661 ms | 0.28% |  36.636 ms | 0.28% |   1.803G |    409x |  36.615 ms | rel 3.42e-16 |  0.0002% (148) |
| cyl_bessel_i0 |   Wide |        uFP64_Exact | 66060288 |    352x |  12.724 ms | 0.12% |  12.700 ms | 0.12% |   5.202G |    352x |  12.696 ms | rel 3.59e-16 |    0.0000% (8) |
| cyl_bessel_i1 |   Wide |        uFP64_Exact | 66060288 |    310x |  12.959 ms | 0.02% |  12.934 ms | 0.01% |   5.107G |    310x |  12.932 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide |        uFP64_Exact | 66060288 |    540x |  15.990 ms | 0.14% |  15.966 ms | 0.14% |   4.138G |    540x |  15.964 ms | rel 1.15e-14 |  0.0005% (333) |
|            j1 |   Wide |        uFP64_Exact | 66060288 |    712x |  16.743 ms | 0.40% |  16.718 ms | 0.40% |   3.951G |    712x |  16.720 ms | rel 9.83e-13 |  0.0011% (736) |
|            y0 |   Wide |        uFP64_Exact | 66060288 |    695x |  21.571 ms | 0.52% |  21.547 ms | 0.52% |   3.066G |    695x |  21.551 ms | rel 2.01e-13 | 0.0022% (1425) |
|            y1 |   Wide |        uFP64_Exact | 66060288 |    686x |  18.282 ms | 0.27% |  18.257 ms | 0.27% |   3.618G |    686x |  18.254 ms | rel 1.41e-14 |  0.0006% (374) |
|            jn |   Wide |        uFP64_Exact | 66060288 |    140x | 107.235 ms | 0.12% | 107.208 ms | 0.12% | 616.189M |    140x | 107.188 ms | rel 4.62e-13 |  0.0006% (394) |
|            yn |   Wide |        uFP64_Exact | 66060288 |    269x |  55.784 ms | 0.18% |  55.758 ms | 0.18% |   1.185G |    269x |  55.768 ms | rel 6.55e-16 |  0.0003% (182) |
|           log | Narrow |         uFP64_Fast | 66060288 |    302x |   2.200 ms | 0.04% |   2.175 ms | 0.03% |  30.366G |    302x |   2.173 ms | rel 5.82e-16 |              - |
|          log2 | Narrow |         uFP64_Fast | 66060288 |    302x |   2.193 ms | 0.04% |   2.169 ms | 0.02% |  30.459G |    302x |   2.166 ms | rel 4.39e-16 |              - |
|         log10 | Narrow |         uFP64_Fast | 66060288 |     10x |   2.282 ms | 0.03% |   2.258 ms | 0.00% |  29.257G |    232x |   2.255 ms | rel 5.03e-16 |              - |
|         log1p | Narrow |         uFP64_Fast | 66060288 |    318x |   2.279 ms | 0.06% |   2.255 ms | 0.02% |  29.298G |    318x |   2.266 ms | rel 4.24e-16 |              - |
|           exp | Narrow |         uFP64_Fast | 66060288 |    358x |   2.071 ms | 0.06% |   2.047 ms | 0.03% |  32.273G |    358x |   2.044 ms | rel 4.06e-16 |              - |
|          exp2 | Narrow |         uFP64_Fast | 66060288 |    304x |   2.092 ms | 0.07% |   2.068 ms | 0.03% |  31.944G |    304x |   2.065 ms | rel 4.76e-16 |              - |
|         exp10 | Narrow |         uFP64_Fast | 66060288 |    576x |   2.277 ms | 0.04% |   2.253 ms | 0.02% |  29.321G |    576x |   2.250 ms | rel 5.60e-16 |              - |
|         expm1 | Narrow |         uFP64_Fast | 66060288 |    316x |   2.134 ms | 0.04% |   2.110 ms | 0.02% |  31.311G |    316x |   2.107 ms | rel 3.54e-16 |              - |
|           sin | Narrow |         uFP64_Fast | 66060288 |    304x |   1.767 ms | 0.06% |   1.743 ms | 0.03% |  37.911G |    304x |   1.740 ms | rel 4.55e-16 |              - |
|           cos | Narrow |         uFP64_Fast | 66060288 |    418x |   1.757 ms | 0.09% |   1.733 ms | 0.04% |  38.126G |    418x |   1.730 ms | rel 3.85e-16 |              - |
|           tan | Narrow |         uFP64_Fast | 66060288 |    302x |   2.805 ms | 0.03% |   2.781 ms | 0.02% |  23.754G |    302x |   2.789 ms | rel 6.03e-16 |              - |
|        sincos | Narrow |         uFP64_Fast | 66060288 |    302x |   2.620 ms | 0.05% |   2.596 ms | 0.03% |  25.452G |    302x |   2.603 ms | rel 4.96e-16 |              - |
|         sinpi | Narrow |         uFP64_Fast | 66060288 |    328x |   5.899 ms | 0.03% |   5.875 ms | 0.02% |  11.245G |    328x |   5.873 ms | rel 3.73e-16 |              - |
|         cospi | Narrow |         uFP64_Fast | 66060288 |    546x |   6.059 ms | 0.02% |   6.035 ms | 0.02% |  10.946G |    546x |   6.033 ms | rel 7.35e-14 |              - |
|      sincospi | Narrow |         uFP64_Fast | 66060288 |    302x |   6.241 ms | 0.02% |   6.216 ms | 0.02% |  10.627G |    302x |   6.228 ms | rel 5.10e-16 |              - |
|          atan | Narrow |         uFP64_Fast | 66060288 |    308x |   4.242 ms | 0.40% |   4.218 ms | 0.41% |  15.662G |    308x |   4.207 ms | rel 4.92e-16 |              - |
|         atan2 | Narrow |         uFP64_Fast | 66060288 |    332x |   3.566 ms | 0.03% |   3.542 ms | 0.02% |  18.649G |    332x |   3.539 ms | rel 4.69e-16 |              - |
|          asin | Narrow |         uFP64_Fast | 66060288 |    316x |   5.258 ms | 0.02% |   5.234 ms | 0.01% |  12.621G |    316x |   5.232 ms | rel 4.34e-16 |              - |
|          acos | Narrow |         uFP64_Fast | 66060288 |    518x |   5.311 ms | 0.03% |   5.287 ms | 0.01% |  12.495G |    518x |   5.284 ms | rel 4.31e-16 |              - |
|           pow | Narrow |         uFP64_Fast | 66060288 |    386x |   6.233 ms | 0.06% |   6.209 ms | 0.06% |  10.639G |    386x |   6.221 ms | rel 3.01e-16 |              - |
|          powi | Narrow |         uFP64_Fast | 66060288 |    400x | 843.606 us | 0.14% | 819.648 us | 0.12% |  80.596G |    638x | 819.653 us | rel 5.52e-16 |              - |
|          cbrt | Narrow |         uFP64_Fast | 66060288 |    542x |   1.549 ms | 0.40% |   1.525 ms | 0.39% |  43.322G |    542x |   1.529 ms | rel 4.31e-16 |              - |
|         rcbrt | Narrow |         uFP64_Fast | 66060288 |    458x |   1.727 ms | 0.42% |   1.703 ms | 0.42% |  38.793G |    458x |   1.695 ms | rel 5.25e-16 |              - |
|         hypot | Narrow |         uFP64_Fast | 66060288 |    616x |   1.375 ms | 0.43% |   1.351 ms | 0.43% |  48.909G |    616x |   1.343 ms | rel 5.15e-16 |              - |
|        rhypot | Narrow |         uFP64_Fast | 66060288 |    636x |   1.569 ms | 0.57% |   1.545 ms | 0.57% |  42.762G |    636x |   1.539 ms | rel 5.75e-16 |              - |
|        norm3d | Narrow |         uFP64_Fast | 66060288 |    302x |   1.465 ms | 0.07% |   1.441 ms | 0.03% |  45.848G |    364x |   1.438 ms | rel 4.27e-16 |              - |
|        norm4d | Narrow |         uFP64_Fast | 66060288 |    324x |   1.696 ms | 0.06% |   1.672 ms | 0.03% |  39.503G |    324x |   1.670 ms | rel 3.70e-16 |              - |
|       rnorm3d | Narrow |         uFP64_Fast | 66060288 |    326x |   1.790 ms | 0.05% |   1.766 ms | 0.03% |  37.414G |    326x |   1.763 ms | rel 5.22e-16 |              - |
|       rnorm4d | Narrow |         uFP64_Fast | 66060288 |    422x |   2.028 ms | 0.56% |   2.003 ms | 0.55% |  32.974G |    422x |   1.994 ms | rel 4.02e-16 |              - |
|          norm | Narrow |         uFP64_Fast | 66060288 |    418x |   2.279 ms | 0.41% |   2.255 ms | 0.41% |  29.298G |    418x |   2.246 ms | rel 4.14e-16 |              - |
|         rnorm | Narrow |         uFP64_Fast | 66060288 |    374x |   2.598 ms | 0.04% |   2.574 ms | 0.02% |  25.669G |    374x |   2.571 ms | rel 4.78e-16 |              - |
|          sinh | Narrow |         uFP64_Fast | 66060288 |    302x |   1.346 ms | 0.06% |   1.321 ms | 0.04% |  49.992G |    396x |   1.332 ms | rel 4.40e-16 |              - |
|          cosh | Narrow |         uFP64_Fast | 66060288 |    612x |   1.332 ms | 0.40% |   1.308 ms | 0.39% |  50.503G |    612x |   1.309 ms | rel 3.94e-16 |              - |
|          tanh | Narrow |         uFP64_Fast | 66060288 |    482x |   2.367 ms | 0.40% |   2.343 ms | 0.41% |  28.194G |    482x |   2.347 ms | rel 3.70e-16 |              - |
|         asinh | Narrow |         uFP64_Fast | 66060288 |    466x |   3.878 ms | 0.33% |   3.854 ms | 0.33% |  17.142G |    466x |   3.859 ms | rel 4.63e-16 |              - |
|         acosh | Narrow |         uFP64_Fast | 66060288 |    580x |   4.360 ms | 0.45% |   4.335 ms | 0.46% |  15.238G |    580x |   4.335 ms | rel 4.69e-16 |              - |
|         atanh | Narrow |         uFP64_Fast | 66060288 |    444x |   3.922 ms | 0.03% |   3.898 ms | 0.02% |  16.948G |    444x |   3.910 ms | rel 5.97e-16 |              - |
|           erf | Narrow |         uFP64_Fast | 66060288 |    372x |   2.424 ms | 0.04% |   2.400 ms | 0.02% |  27.526G |    372x |   2.404 ms | rel 4.33e-16 |              - |
|          erfc | Narrow |         uFP64_Fast | 66060288 |    574x |   2.564 ms | 0.41% |   2.539 ms | 0.41% |  26.015G |    574x |   2.543 ms | rel 3.55e-16 |              - |
|         erfcx | Narrow |         uFP64_Fast | 66060288 |    944x |   4.222 ms | 0.43% |   4.197 ms | 0.43% |  15.739G |    944x |   4.200 ms | rel 5.37e-16 |              - |
|        erfinv | Narrow |         uFP64_Fast | 66060288 |    732x |  15.529 ms | 0.42% |  15.505 ms | 0.42% |   4.261G |    732x |  15.513 ms | rel 4.77e-16 |              - |
|       erfcinv | Narrow |         uFP64_Fast | 66060288 |    556x |  18.090 ms | 0.43% |  18.066 ms | 0.43% |   3.657G |    556x |  18.068 ms | rel 4.54e-16 |              - |
|       normcdf | Narrow |         uFP64_Fast | 66060288 |    318x |   4.382 ms | 0.03% |   4.358 ms | 0.01% |  15.158G |    318x |   4.356 ms | rel 4.85e-16 |              - |
|    normcdfinv | Narrow |         uFP64_Fast | 66060288 |    392x |   4.692 ms | 0.75% |   4.668 ms | 0.75% |  14.152G |    392x |   4.674 ms | rel 6.72e-14 |              - |
|        lgamma | Narrow |         uFP64_Fast | 66060288 |    300x |  12.786 ms | 0.36% |  12.761 ms | 0.36% |   5.177G |    300x |  12.747 ms | rel 4.90e-16 |              - |
|        tgamma | Narrow |         uFP64_Fast | 66060288 |    452x |   7.780 ms | 0.01% |   7.756 ms | 0.01% |   8.517G |    452x |   7.754 ms | rel 4.41e-16 |              - |
| cyl_bessel_i0 | Narrow |         uFP64_Fast | 66060288 |    556x |   3.352 ms | 0.44% |   3.328 ms | 0.44% |  19.848G |    556x |   3.336 ms | rel 4.17e-16 |              - |
| cyl_bessel_i1 | Narrow |         uFP64_Fast | 66060288 |    618x |   3.822 ms | 0.45% |   3.798 ms | 0.46% |  17.393G |    618x |   3.800 ms | rel 4.43e-16 |              - |
|            j0 | Narrow |         uFP64_Fast | 66060288 |    550x |   4.360 ms | 0.41% |   4.336 ms | 0.41% |  15.235G |    550x |   4.345 ms | rel 5.98e-16 |              - |
|            j1 | Narrow |         uFP64_Fast | 66060288 |    556x |   4.751 ms | 0.34% |   4.726 ms | 0.34% |  13.977G |    556x |   4.728 ms | rel 3.56e-16 |              - |
|            y0 | Narrow |         uFP64_Fast | 66060288 |    302x |   5.968 ms | 0.06% |   5.944 ms | 0.06% |  11.114G |    302x |   5.951 ms | rel 4.94e-16 |              - |
|            y1 | Narrow |         uFP64_Fast | 66060288 |    830x |   5.988 ms | 0.34% |   5.964 ms | 0.34% |  11.077G |    830x |   5.968 ms | rel 5.63e-16 |              - |
|            jn | Narrow |         uFP64_Fast | 66060288 |    318x |  38.475 ms | 0.12% |  38.450 ms | 0.12% |   1.718G |    318x |  38.441 ms | rel 5.21e-16 |              - |
|            yn | Narrow |         uFP64_Fast | 66060288 |    496x |  23.037 ms | 0.48% |  23.012 ms | 0.48% |   2.871G |    496x |  23.025 ms | rel 6.36e-16 |              - |
|           log |   Wide |         uFP64_Fast | 66060288 |    450x |   2.407 ms | 1.10% |   2.383 ms | 1.11% |  27.721G |    450x |   2.368 ms | rel 2.13e-14 |              - |
|          log2 |   Wide |         uFP64_Fast | 66060288 |    396x |   2.386 ms | 0.90% |   2.361 ms | 0.91% |  27.975G |    396x |   2.366 ms | rel 2.36e-14 |              - |
|         log10 |   Wide |         uFP64_Fast | 66060288 |    330x |   2.460 ms | 0.90% |   2.436 ms | 0.90% |  27.121G |    330x |   2.439 ms | rel 2.22e-14 |              - |
|         log1p |   Wide |         uFP64_Fast | 66060288 |    304x |   4.133 ms | 0.02% |   4.109 ms | 0.01% |  16.078G |    304x |   4.106 ms | rel 4.58e-15 |              - |
|           exp |   Wide |         uFP64_Fast | 66060288 |    342x |   2.265 ms | 0.05% |   2.241 ms | 0.02% |  29.482G |    342x |   2.238 ms | rel 1.69e-13 |              - |
|          exp2 |   Wide |         uFP64_Fast | 66060288 |    402x |   2.275 ms | 0.05% |   2.250 ms | 0.03% |  29.354G |    402x |   2.248 ms | rel 1.16e-13 |              - |
|         exp10 |   Wide |         uFP64_Fast | 66060288 |    474x |   2.455 ms | 0.05% |   2.431 ms | 0.02% |  27.176G |    474x |   2.428 ms | rel 1.75e-13 |              - |
|         expm1 |   Wide |         uFP64_Fast | 66060288 |    304x |   3.959 ms | 0.03% |   3.935 ms | 0.02% |  16.788G |    304x |   3.932 ms | rel 1.69e-13 |              - |
|           sin |   Wide |         uFP64_Fast | 66060288 |    322x |   5.131 ms | 0.04% |   5.107 ms | 0.04% |  12.935G |    322x |   5.104 ms | rel 1.15e-08 |              - |
|           cos |   Wide |         uFP64_Fast | 66060288 |    304x |   5.059 ms | 0.03% |   5.035 ms | 0.03% |  13.120G |    304x |   5.032 ms | rel 2.22e-09 |              - |
|           tan |   Wide |         uFP64_Fast | 66060288 |    308x |   5.800 ms | 0.02% |   5.776 ms | 0.02% |  11.437G |    308x |   5.773 ms | rel 6.86e-07 |              - |
|        sincos |   Wide |         uFP64_Fast | 66060288 |    508x |   5.406 ms | 0.04% |   5.382 ms | 0.03% |  12.275G |    508x |   5.379 ms | rel 3.57e-09 |              - |
|         sinpi |   Wide |         uFP64_Fast | 66060288 |    640x |   5.110 ms | 0.93% |   5.085 ms | 0.93% |  12.991G |    640x |   5.097 ms | rel 2.72e-08 |              - |
|         cospi |   Wide |         uFP64_Fast | 66060288 |    436x |   5.115 ms | 0.34% |   5.091 ms | 0.34% |  12.976G |    436x |   5.094 ms | rel 2.64e-08 |              - |
|      sincospi |   Wide |         uFP64_Fast | 66060288 |    352x |   5.431 ms | 0.17% |   5.406 ms | 0.17% |  12.220G |    352x |   5.409 ms | rel 8.08e-08 |              - |
|          atan |   Wide |         uFP64_Fast | 66060288 |    366x |   4.444 ms | 0.46% |   4.419 ms | 0.46% |  14.948G |    366x |   4.408 ms | rel 1.08e-15 |              - |
|         atan2 |   Wide |         uFP64_Fast | 66060288 |    330x |   5.084 ms | 0.06% |   5.059 ms | 0.06% |  13.058G |    330x |   5.057 ms | rel 1.44e-15 |              - |
|          asin |   Wide |         uFP64_Fast | 66060288 |    348x |   5.190 ms | 0.02% |   5.166 ms | 0.01% |  12.788G |    348x |   5.164 ms | rel 7.05e-14 |              - |
|          acos |   Wide |         uFP64_Fast | 66060288 |    300x |   7.745 ms | 0.01% |   7.720 ms | 0.01% |   8.557G |    300x |   7.718 ms | rel 1.00e-15 |              - |
|           pow |   Wide |         uFP64_Fast | 66060288 |    394x |   6.958 ms | 0.05% |   6.934 ms | 0.05% |   9.528G |    394x |   6.930 ms | rel 5.84e-16 |              - |
|          powi |   Wide |         uFP64_Fast | 66060288 |    434x | 939.443 us | 0.08% | 915.345 us | 0.04% |  72.170G |    571x | 912.992 us | rel 5.66e-10 |              - |
|          cbrt |   Wide |         uFP64_Fast | 66060288 |    512x |   1.662 ms | 0.42% |   1.638 ms | 0.42% |  40.337G |    512x |   1.631 ms | rel 2.90e-15 |              - |
|         rcbrt |   Wide |         uFP64_Fast | 66060288 |    370x |   1.819 ms | 0.05% |   1.795 ms | 0.03% |  36.808G |    370x |   1.792 ms | rel 1.36e-15 |              - |
|         hypot |   Wide |         uFP64_Fast | 66060288 |    598x |   1.348 ms | 0.49% |   1.324 ms | 0.49% |  49.896G |    598x |   1.330 ms | rel 4.49e-16 |              - |
|        rhypot |   Wide |         uFP64_Fast | 66060288 |    468x |   1.836 ms | 0.40% |   1.812 ms | 0.40% |  36.463G |    468x |   1.804 ms | rel 7.20e-16 |              - |
|        norm3d |   Wide |         uFP64_Fast | 66060288 |    332x |   1.912 ms | 0.05% |   1.888 ms | 0.03% |  34.996G |    332x |   1.885 ms | rel 7.76e-16 |              - |
|        norm4d |   Wide |         uFP64_Fast | 66060288 |    430x |   2.335 ms | 0.03% |   2.311 ms | 0.02% |  28.586G |    430x |   2.309 ms | rel 7.76e-16 |              - |
|       rnorm3d |   Wide |         uFP64_Fast | 66060288 |    310x |   2.239 ms | 0.04% |   2.215 ms | 0.02% |  29.825G |    310x |   2.212 ms | rel 3.41e-16 |              - |
|       rnorm4d |   Wide |         uFP64_Fast | 66060288 |    436x |   2.653 ms | 0.05% |   2.629 ms | 0.02% |  25.129G |    436x |   2.626 ms | rel 5.93e-16 |              - |
|          norm |   Wide |         uFP64_Fast | 66060288 |     10x |   3.273 ms | 0.02% |   3.248 ms | 0.00% |  20.338G |    161x |   3.246 ms | rel 7.76e-16 |              - |
|         rnorm |   Wide |         uFP64_Fast | 66060288 |    352x |   3.599 ms | 0.02% |   3.575 ms | 0.01% |  18.479G |    352x |   3.572 ms | rel 4.73e-16 |              - |
|          sinh |   Wide |         uFP64_Fast | 66060288 |    390x |   3.843 ms | 0.24% |   3.819 ms | 0.24% |  17.299G |    390x |   3.816 ms | rel 1.73e-12 |              - |
|          cosh |   Wide |         uFP64_Fast | 66060288 |    302x |   3.756 ms | 0.08% |   3.731 ms | 0.08% |  17.704G |    302x |   3.728 ms | rel 1.08e-13 |              - |
|          tanh |   Wide |         uFP64_Fast | 66060288 |    380x |   2.588 ms | 0.29% |   2.564 ms | 0.29% |  25.766G |    380x |   2.562 ms | rel 1.29e-15 |              - |
|         asinh |   Wide |         uFP64_Fast | 66060288 |    396x |   5.972 ms | 0.03% |   5.948 ms | 0.01% |  11.107G |    396x |   5.945 ms | rel 9.61e-15 |              - |
|         acosh |   Wide |         uFP64_Fast | 66060288 |    316x |   6.496 ms | 0.02% |   6.471 ms | 0.01% |  10.208G |    316x |   6.469 ms | rel 5.60e-16 |              - |
|         atanh |   Wide |         uFP64_Fast | 66060288 |    352x |   3.865 ms | 0.02% |   3.841 ms | 0.02% |  17.199G |    352x |   3.838 ms | rel 1.08e-12 |              - |
|           erf |   Wide |         uFP64_Fast | 66060288 |    442x |  11.452 ms | 0.01% |  11.427 ms | 0.01% |   5.781G |    442x |  11.425 ms | rel 1.92e-15 |              - |
|          erfc |   Wide |         uFP64_Fast | 66060288 |    496x |  13.707 ms | 0.02% |  13.682 ms | 0.02% |   4.828G |    496x |  13.680 ms | rel 3.59e-16 |              - |
|         erfcx |   Wide |         uFP64_Fast | 66060288 |    436x |   9.439 ms | 0.11% |   9.414 ms | 0.11% |   7.017G |    436x |   9.411 ms | rel 1.32e-13 |              - |
|        erfinv |   Wide |         uFP64_Fast | 66060288 |    301x |  49.964 ms | 0.11% |  49.938 ms | 0.11% |   1.323G |    301x |  49.931 ms | rel 3.47e-13 |              - |
|       erfcinv |   Wide |         uFP64_Fast | 66060288 |    301x |  49.823 ms | 0.10% |  49.798 ms | 0.10% |   1.327G |    301x |  49.782 ms | rel 4.36e-14 |              - |
|       normcdf |   Wide |         uFP64_Fast | 66060288 |    614x |  22.414 ms | 0.16% |  22.389 ms | 0.16% |   2.951G |    614x |  22.373 ms | rel 4.40e-16 |              - |
|    normcdfinv |   Wide |         uFP64_Fast | 66060288 |    670x |   9.289 ms | 0.44% |   9.264 ms | 0.44% |   7.131G |    670x |   9.284 ms | rel 1.59e-13 |              - |
|        lgamma |   Wide |         uFP64_Fast | 66060288 |    348x |  24.015 ms | 0.13% |  23.990 ms | 0.13% |   2.754G |    348x |  23.980 ms | rel 1.07e-15 |              - |
|        tgamma |   Wide |         uFP64_Fast | 66060288 |    454x |  33.067 ms | 0.09% |  33.042 ms | 0.09% |   1.999G |    454x |  33.036 ms | rel 1.87e-13 |              - |
| cyl_bessel_i0 |   Wide |         uFP64_Fast | 66060288 |    566x |  11.946 ms | 0.03% |  11.922 ms | 0.03% |   5.541G |    566x |  11.920 ms | rel 7.15e-14 |              - |
| cyl_bessel_i1 |   Wide |         uFP64_Fast | 66060288 |    440x |  12.282 ms | 0.01% |  12.257 ms | 0.01% |   5.389G |    440x |  12.255 ms | rel 7.15e-14 |              - |
|            j0 |   Wide |         uFP64_Fast | 66060288 |    322x |  15.039 ms | 0.02% |  15.014 ms | 0.02% |   4.400G |    322x |  15.011 ms | rel 1.99e-14 |              - |
|            j1 |   Wide |         uFP64_Fast | 66060288 |    338x |  15.239 ms | 0.03% |  15.215 ms | 0.03% |   4.342G |    338x |  15.211 ms | rel 1.00e-12 |              - |
|            y0 |   Wide |         uFP64_Fast | 66060288 |    336x |  16.872 ms | 0.03% |  16.847 ms | 0.03% |   3.921G |    336x |  16.844 ms | rel 2.07e-13 |              - |
|            y1 |   Wide |         uFP64_Fast | 66060288 |    342x |  17.136 ms | 0.03% |  17.111 ms | 0.03% |   3.861G |    342x |  17.108 ms | rel 1.61e-14 |              - |
|            jn |   Wide |         uFP64_Fast | 66060288 |    192x |  78.233 ms | 0.23% |  78.206 ms | 0.23% | 844.691M |    192x |  78.205 ms | rel 4.81e-13 |              - |
|            yn |   Wide |         uFP64_Fast | 66060288 |    363x |  41.343 ms | 0.37% |  41.317 ms | 0.37% |   1.599G |    363x |  41.369 ms | rel 4.70e-15 |              - |
|           log | Narrow | uFP64_Exact_Native | 66060288 |    506x |   4.032 ms | 0.69% |   4.007 ms | 0.69% |  16.486G |    506x |   4.013 ms | rel 1.54e-16 |  0.0008% (528) |
|          log2 | Narrow | uFP64_Exact_Native | 66060288 |    530x |   4.217 ms | 0.84% |   4.193 ms | 0.85% |  15.756G |    530x |   4.199 ms | rel 4.11e-16 |  0.0008% (518) |
|         log10 | Narrow | uFP64_Exact_Native | 66060288 |    462x |   4.309 ms | 0.56% |   4.285 ms | 0.56% |  15.418G |    462x |   4.289 ms | rel 3.50e-16 |  0.0007% (474) |
|         log1p | Narrow | uFP64_Exact_Native | 66060288 |    452x |   4.992 ms | 0.65% |   4.968 ms | 0.66% |  13.297G |    452x |   4.944 ms | rel 2.87e-16 |  0.0008% (507) |
|           exp | Narrow | uFP64_Exact_Native | 66060288 |    598x |   2.838 ms | 0.94% |   2.814 ms | 0.95% |  23.479G |    598x |   2.828 ms | rel 2.70e-16 |   0.0001% (74) |
|          exp2 | Narrow | uFP64_Exact_Native | 66060288 |    562x |   3.010 ms | 0.43% |   2.986 ms | 0.43% |  22.124G |    562x |   2.990 ms | rel 3.17e-16 |   0.0001% (62) |
|         exp10 | Narrow | uFP64_Exact_Native | 66060288 |    304x |   2.964 ms | 0.22% |   2.940 ms | 0.22% |  22.473G |    304x |   2.948 ms | rel 2.72e-16 |   0.0001% (36) |
|         expm1 | Narrow | uFP64_Exact_Native | 66060288 |    494x |   3.252 ms | 0.47% |   3.227 ms | 0.47% |  20.470G |    494x |   3.239 ms | rel 3.48e-16 |  0.0004% (264) |
|           sin | Narrow | uFP64_Exact_Native | 66060288 |    416x |   3.172 ms | 0.43% |   3.148 ms | 0.43% |  20.987G |    416x |   3.152 ms | rel 2.38e-16 |   0.0001% (87) |
|           cos | Narrow | uFP64_Exact_Native | 66060288 |    368x |   2.830 ms | 0.72% |   2.805 ms | 0.72% |  23.548G |    368x |   2.816 ms | rel 2.58e-16 |   0.0001% (72) |
|           tan | Narrow | uFP64_Exact_Native | 66060288 |    352x |   3.802 ms | 0.26% |   3.777 ms | 0.26% |  17.488G |    352x |   3.786 ms | rel 2.04e-16 |  0.0002% (133) |
|        sincos | Narrow | uFP64_Exact_Native | 66060288 |    394x |   4.206 ms | 0.25% |   4.181 ms | 0.25% |  15.799G |    394x |   4.185 ms | rel 1.67e-16 |  0.0002% (159) |
|         sinpi | Narrow | uFP64_Exact_Native | 66060288 |    388x |   2.931 ms | 0.81% |   2.906 ms | 0.82% |  22.730G |    388x |   2.914 ms | rel 2.49e-16 |  0.0002% (114) |
|         cospi | Narrow | uFP64_Exact_Native | 66060288 |    410x |   3.434 ms | 0.32% |   3.410 ms | 0.32% |  19.373G |    410x |   3.412 ms | rel 7.60e-13 |  0.0002% (124) |
|      sincospi | Narrow | uFP64_Exact_Native | 66060288 |    478x |   4.516 ms | 0.55% |   4.492 ms | 0.56% |  14.707G |    478x |   4.498 ms | rel 2.65e-16 |  0.0011% (748) |
|          atan | Narrow | uFP64_Exact_Native | 66060288 |    436x |   3.660 ms | 0.70% |   3.635 ms | 0.70% |  18.173G |    436x |   3.632 ms | rel 2.47e-16 |  0.0004% (259) |
|         atan2 | Narrow | uFP64_Exact_Native | 66060288 |    448x |   3.981 ms | 0.95% |   3.957 ms | 0.95% |  16.697G |    448x |   3.956 ms | rel 3.14e-16 |  0.0004% (239) |
|          asin | Narrow | uFP64_Exact_Native | 66060288 |    356x |   7.803 ms | 0.54% |   7.779 ms | 0.54% |   8.492G |    356x |   7.777 ms | rel 4.11e-16 |    0.0000% (6) |
|          acos | Narrow | uFP64_Exact_Native | 66060288 |    348x |   7.072 ms | 0.18% |   7.048 ms | 0.18% |   9.373G |    348x |   7.058 ms | rel 2.18e-16 |   0.0000% (19) |
|           pow | Narrow | uFP64_Exact_Native | 66060288 |    920x |  10.548 ms | 1.05% |  10.523 ms | 1.05% |   6.278G |    920x |  10.538 ms | rel 2.99e-16 | 0.0062% (4100) |
|          powi | Narrow | uFP64_Exact_Native | 66060288 |    304x |   2.114 ms | 0.74% |   2.089 ms | 0.74% |  31.616G |    304x |   2.099 ms | rel 3.70e-16 |   0.0000% (33) |
|          cbrt | Narrow | uFP64_Exact_Native | 66060288 |    444x |   2.041 ms | 0.44% |   2.017 ms | 0.44% |  32.749G |    444x |   2.021 ms |        0 ULP |    0.0000% (0) |
|         rcbrt | Narrow | uFP64_Exact_Native | 66060288 |    670x |   2.344 ms | 0.31% |   2.320 ms | 0.31% |  28.476G |    670x |   2.321 ms |        0 ULP |    0.0000% (0) |
|         hypot | Narrow | uFP64_Exact_Native | 66060288 |    850x |   1.966 ms | 0.75% |   1.942 ms | 0.76% |  34.017G |    850x |   1.954 ms | rel 2.59e-16 |    0.0000% (0) |
|        rhypot | Narrow | uFP64_Exact_Native | 66060288 |    636x |   2.174 ms | 0.41% |   2.150 ms | 0.41% |  30.732G |    636x |   2.148 ms | rel 3.85e-16 |    0.0000% (0) |
|        norm3d | Narrow | uFP64_Exact_Native | 66060288 |    426x |   2.181 ms | 0.43% |   2.157 ms | 0.43% |  30.627G |    426x |   2.159 ms | rel 4.26e-16 |    0.0000% (0) |
|        norm4d | Narrow | uFP64_Exact_Native | 66060288 |    586x |   2.522 ms | 0.43% |   2.498 ms | 0.43% |  26.449G |    586x |   2.502 ms | rel 3.69e-16 |    0.0000% (0) |
|       rnorm3d | Narrow | uFP64_Exact_Native | 66060288 |    616x |   2.444 ms | 0.40% |   2.420 ms | 0.40% |  27.301G |    616x |   2.428 ms | rel 3.48e-16 |    0.0000% (0) |
|       rnorm4d | Narrow | uFP64_Exact_Native | 66060288 |    464x |   2.806 ms | 0.14% |   2.782 ms | 0.14% |  23.743G |    464x |   2.785 ms | rel 4.01e-16 |    0.0000% (0) |
|          norm | Narrow | uFP64_Exact_Native | 66060288 |    408x |   2.540 ms | 0.45% |   2.516 ms | 0.45% |  26.257G |    408x |   2.519 ms | rel 4.12e-16 |    0.0000% (0) |
|         rnorm | Narrow | uFP64_Exact_Native | 66060288 |     10x |   2.878 ms | 0.02% |   2.854 ms | 0.00% |  23.147G |    184x |   2.849 ms | rel 2.39e-16 |    0.0000% (0) |
|          sinh | Narrow | uFP64_Exact_Native | 66060288 |    496x |   2.073 ms | 0.57% |   2.049 ms | 0.58% |  32.248G |    496x |   2.050 ms | rel 4.19e-16 |  0.0002% (109) |
|          cosh | Narrow | uFP64_Exact_Native | 66060288 |    528x |   3.656 ms | 0.28% |   3.632 ms | 0.28% |  18.190G |    528x |   3.643 ms | rel 3.91e-16 |   0.0001% (57) |
|          tanh | Narrow | uFP64_Exact_Native | 66060288 |    392x |   4.280 ms | 0.43% |   4.255 ms | 0.42% |  15.525G |    392x |   4.263 ms | rel 2.49e-16 |  0.0002% (126) |
|         asinh | Narrow | uFP64_Exact_Native | 66060288 |    604x |   6.465 ms | 0.46% |   6.441 ms | 0.46% |  10.257G |    604x |   6.446 ms | rel 2.44e-16 |  0.0002% (122) |
|         acosh | Narrow | uFP64_Exact_Native | 66060288 |    364x |   7.397 ms | 0.13% |   7.373 ms | 0.13% |   8.960G |    364x |   7.371 ms | rel 3.55e-16 |  0.0002% (132) |
|         atanh | Narrow | uFP64_Exact_Native | 66060288 |    482x |   7.148 ms | 0.53% |   7.123 ms | 0.53% |   9.274G |    482x |   7.123 ms | rel 3.98e-16 |  0.0008% (521) |
|           erf | Narrow | uFP64_Exact_Native | 66060288 |    368x |   4.596 ms | 0.47% |   4.571 ms | 0.47% |  14.452G |    368x |   4.578 ms | rel 2.25e-16 |  0.0002% (129) |
|          erfc | Narrow | uFP64_Exact_Native | 66060288 |    662x |   4.978 ms | 0.83% |   4.954 ms | 0.83% |  13.335G |    662x |   4.966 ms | rel 2.34e-16 |  0.0015% (988) |
|         erfcx | Narrow | uFP64_Exact_Native | 66060288 |    382x |   4.029 ms | 0.31% |   4.005 ms | 0.32% |  16.494G |    382x |   4.009 ms | rel 3.57e-16 |   0.0000% (24) |
|        erfinv | Narrow | uFP64_Exact_Native | 66060288 |    356x |   4.917 ms | 0.42% |   4.893 ms | 0.42% |  13.502G |    356x |   4.907 ms | rel 4.54e-16 |    0.0000% (3) |
|       erfcinv | Narrow | uFP64_Exact_Native | 66060288 |    390x |   5.889 ms | 0.39% |   5.865 ms | 0.39% |  11.264G |    390x |   5.850 ms | rel 5.58e-16 |    0.0000% (2) |
|       normcdf | Narrow | uFP64_Exact_Native | 66060288 |    512x |   5.170 ms | 0.49% |   5.145 ms | 0.49% |  12.840G |    512x |   5.157 ms | rel 3.25e-16 |  0.0002% (122) |
|    normcdfinv | Narrow | uFP64_Exact_Native | 66060288 |    378x |   6.507 ms | 0.58% |   6.483 ms | 0.58% |  10.190G |    378x |   6.471 ms | rel 1.09e-13 |    0.0000% (6) |
|        lgamma | Narrow | uFP64_Exact_Native | 66060288 |    634x |  12.659 ms | 0.36% |  12.634 ms | 0.36% |   5.229G |    634x |  12.634 ms | rel 3.87e-16 |   0.0001% (77) |
|        tgamma | Narrow | uFP64_Exact_Native | 66060288 |    508x |   6.749 ms | 0.44% |   6.725 ms | 0.44% |   9.823G |    508x |   6.735 ms | rel 3.40e-16 |   0.0001% (50) |
| cyl_bessel_i0 | Narrow | uFP64_Exact_Native | 66060288 |    370x |   3.486 ms | 0.44% |   3.462 ms | 0.45% |  19.082G |    370x |   3.464 ms | rel 2.08e-16 |    0.0000% (3) |
| cyl_bessel_i1 | Narrow | uFP64_Exact_Native | 66060288 |    472x |   3.941 ms | 0.22% |   3.917 ms | 0.22% |  16.866G |    472x |   3.928 ms | rel 4.30e-16 |    0.0000% (5) |
|            j0 | Narrow | uFP64_Exact_Native | 66060288 |    394x |   4.520 ms | 0.64% |   4.495 ms | 0.64% |  14.695G |    394x |   4.497 ms | rel 5.91e-16 |   0.0000% (18) |
|            j1 | Narrow | uFP64_Exact_Native | 66060288 |    484x |   4.962 ms | 0.68% |   4.938 ms | 0.68% |  13.378G |    484x |   4.945 ms | rel 2.29e-16 |   0.0001% (46) |
|            y0 | Narrow | uFP64_Exact_Native | 66060288 |    506x |   6.394 ms | 0.57% |   6.370 ms | 0.57% |  10.371G |    506x |   6.373 ms | rel 4.94e-16 |   0.0001% (82) |
|            y1 | Narrow | uFP64_Exact_Native | 66060288 |    556x |   6.578 ms | 0.46% |   6.554 ms | 0.46% |  10.080G |    556x |   6.555 ms | rel 5.40e-16 |  0.0002% (140) |
|            jn | Narrow | uFP64_Exact_Native | 66060288 |    389x |  38.619 ms | 0.01% |  38.594 ms | 0.01% |   1.712G |    389x |  38.591 ms | rel 4.24e-16 |    0.0000% (9) |
|            yn | Narrow | uFP64_Exact_Native | 66060288 |    404x |  23.633 ms | 0.27% |  23.608 ms | 0.27% |   2.798G |    404x |  23.632 ms | rel 7.72e-16 |   0.0001% (37) |
|           log |   Wide | uFP64_Exact_Native | 66060288 |    400x |   5.216 ms | 0.49% |   5.191 ms | 0.49% |  12.726G |    400x |   5.186 ms |        0 ULP |  0.0008% (525) |
|          log2 |   Wide | uFP64_Exact_Native | 66060288 |    474x |   5.402 ms | 0.53% |   5.378 ms | 0.53% |  12.284G |    474x |   5.380 ms | rel 2.50e-14 |  0.0006% (422) |
|         log10 |   Wide | uFP64_Exact_Native | 66060288 |    554x |   5.602 ms | 0.55% |   5.578 ms | 0.55% |  11.844G |    554x |   5.579 ms | rel 2.68e-14 |  0.0010% (669) |
|         log1p |   Wide | uFP64_Exact_Native | 66060288 |    350x |   8.968 ms | 0.27% |   8.943 ms | 0.27% |   7.387G |    350x |   8.933 ms |        0 ULP |  0.0006% (387) |
|           exp |   Wide | uFP64_Exact_Native | 66060288 |    308x |   3.089 ms | 0.21% |   3.065 ms | 0.21% |  21.553G |    308x |   3.062 ms | rel 1.98e-16 |   0.0000% (24) |
|          exp2 |   Wide | uFP64_Exact_Native | 66060288 |    598x |   3.260 ms | 0.47% |   3.235 ms | 0.47% |  20.419G |    598x |   3.240 ms | rel 2.03e-16 |   0.0001% (56) |
|         exp10 |   Wide | uFP64_Exact_Native | 66060288 |    680x |   3.148 ms | 0.45% |   3.124 ms | 0.45% |  21.147G |    680x |   3.140 ms | rel 3.90e-16 |   0.0000% (16) |
|         expm1 |   Wide | uFP64_Exact_Native | 66060288 |    412x |   3.921 ms | 0.37% |   3.896 ms | 0.37% |  16.955G |    412x |   3.888 ms | rel 1.98e-16 |  0.0003% (189) |
|           sin |   Wide | uFP64_Exact_Native | 66060288 |    506x |   3.647 ms | 0.37% |   3.623 ms | 0.37% |  18.233G |    506x |   3.620 ms | rel 1.32e-15 | 0.0021% (1395) |
|           cos |   Wide | uFP64_Exact_Native | 66060288 |    410x |   3.535 ms | 0.40% |   3.511 ms | 0.41% |  18.815G |    410x |   3.510 ms | rel 2.84e-16 | 0.0021% (1379) |
|           tan |   Wide | uFP64_Exact_Native | 66060288 |    530x |   4.557 ms | 0.54% |   4.533 ms | 0.54% |  14.574G |    530x |   4.534 ms | rel 2.93e-16 | 0.0035% (2294) |
|        sincos |   Wide | uFP64_Exact_Native | 66060288 |    548x |   5.094 ms | 0.55% |   5.069 ms | 0.55% |  13.032G |    548x |   5.061 ms | rel 3.56e-16 | 0.0042% (2774) |
|         sinpi |   Wide | uFP64_Exact_Native | 66060288 |    370x |   3.478 ms | 0.29% |   3.454 ms | 0.29% |  19.128G |    370x |   3.452 ms | rel 6.21e-16 |  0.0002% (104) |
|         cospi |   Wide | uFP64_Exact_Native | 66060288 |    360x |   3.475 ms | 0.21% |   3.450 ms | 0.20% |  19.147G |    360x |   3.449 ms | rel 4.34e-16 |  0.0002% (117) |
|      sincospi |   Wide | uFP64_Exact_Native | 66060288 |    452x |   4.892 ms | 0.50% |   4.868 ms | 0.51% |  13.571G |    452x |   4.875 ms | rel 1.82e-15 |  0.0012% (808) |
|          atan |   Wide | uFP64_Exact_Native | 66060288 |    420x |   4.241 ms | 0.42% |   4.216 ms | 0.42% |  15.668G |    420x |   4.209 ms | rel 8.48e-16 |  0.0002% (158) |
|         atan2 |   Wide | uFP64_Exact_Native | 66060288 |    442x |   4.518 ms | 0.28% |   4.493 ms | 0.28% |  14.702G |    442x |   4.491 ms | rel 6.53e-16 |  0.0003% (223) |
|          asin |   Wide | uFP64_Exact_Native | 66060288 |    316x |   8.060 ms | 0.12% |   8.036 ms | 0.12% |   8.221G |    316x |   8.034 ms | rel 2.03e-15 |   0.0000% (15) |
|          acos |   Wide | uFP64_Exact_Native | 66060288 |    322x |   8.746 ms | 0.06% |   8.721 ms | 0.06% |   7.575G |    322x |   8.719 ms | rel 2.86e-16 |   0.0000% (16) |
|           pow |   Wide | uFP64_Exact_Native | 66060288 |    668x |  13.335 ms | 0.53% |  13.310 ms | 0.53% |   4.963G |    668x |  13.311 ms | rel 3.90e-16 | 0.0063% (4161) |
|          powi |   Wide | uFP64_Exact_Native | 66060288 |    362x |   2.325 ms | 0.48% |   2.301 ms | 0.49% |  28.714G |    362x |   2.298 ms | rel 6.62e-13 |   0.0001% (48) |
|          cbrt |   Wide | uFP64_Exact_Native | 66060288 |    536x |   2.119 ms | 0.38% |   2.094 ms | 0.38% |  31.542G |    536x |   2.095 ms |        0 ULP |    0.0000% (0) |
|         rcbrt |   Wide | uFP64_Exact_Native | 66060288 |    320x |   2.413 ms | 0.04% |   2.389 ms | 0.02% |  27.654G |    320x |   2.380 ms |        0 ULP |    0.0000% (0) |
|         hypot |   Wide | uFP64_Exact_Native | 66060288 |    460x |   2.127 ms | 0.39% |   2.103 ms | 0.39% |  31.413G |    460x |   2.096 ms | rel 2.24e-16 |    0.0000% (0) |
|        rhypot |   Wide | uFP64_Exact_Native | 66060288 |    360x |   2.439 ms | 0.04% |   2.415 ms | 0.03% |  27.356G |    360x |   2.413 ms | rel 3.60e-16 |    0.0000% (0) |
|        norm3d |   Wide | uFP64_Exact_Native | 66060288 |    306x |   2.474 ms | 0.07% |   2.450 ms | 0.05% |  26.962G |    306x |   2.448 ms |        0 ULP |    0.0000% (0) |
|        norm4d |   Wide | uFP64_Exact_Native | 66060288 |    326x |   2.820 ms | 0.06% |   2.796 ms | 0.05% |  23.625G |    326x |   2.794 ms |        0 ULP |    0.0000% (0) |
|       rnorm3d |   Wide | uFP64_Exact_Native | 66060288 |    332x |   2.746 ms | 0.06% |   2.722 ms | 0.04% |  24.268G |    332x |   2.720 ms | rel 3.41e-16 |    0.0000% (0) |
|       rnorm4d |   Wide | uFP64_Exact_Native | 66060288 |    342x |   3.113 ms | 0.04% |   3.089 ms | 0.04% |  21.387G |    342x |   3.088 ms | rel 3.95e-16 |    0.0000% (0) |
|          norm |   Wide | uFP64_Exact_Native | 66060288 |    358x |   3.507 ms | 0.04% |   3.482 ms | 0.02% |  18.970G |    358x |   3.480 ms | rel 1.94e-16 |    0.0000% (0) |
|         rnorm |   Wide | uFP64_Exact_Native | 66060288 |    342x |   3.829 ms | 0.04% |   3.805 ms | 0.01% |  17.362G |    342x |   3.803 ms | rel 2.37e-16 |    0.0000% (0) |
|          sinh |   Wide | uFP64_Exact_Native | 66060288 |    340x |   5.486 ms | 0.16% |   5.462 ms | 0.16% |  12.095G |    340x |   5.459 ms | rel 4.23e-16 |   0.0001% (87) |
|          cosh |   Wide | uFP64_Exact_Native | 66060288 |    304x |   4.030 ms | 0.06% |   4.006 ms | 0.06% |  16.492G |    304x |   4.004 ms | rel 2.10e-16 |   0.0001% (47) |
|          tanh |   Wide | uFP64_Exact_Native | 66060288 |    360x |   5.180 ms | 0.28% |   5.156 ms | 0.28% |  12.813G |    360x |   5.154 ms | rel 6.44e-16 |   0.0001% (88) |
|         asinh |   Wide | uFP64_Exact_Native | 66060288 |    400x |   7.222 ms | 0.33% |   7.197 ms | 0.33% |   9.178G |    400x |   7.202 ms | rel 3.42e-15 |   0.0001% (56) |
|         acosh |   Wide | uFP64_Exact_Native | 66060288 |    438x |   7.980 ms | 0.77% |   7.956 ms | 0.77% |   8.304G |    438x |   7.972 ms | rel 3.73e-16 |  0.0002% (103) |
|         atanh |   Wide | uFP64_Exact_Native | 66060288 |    620x |   6.496 ms | 0.59% |   6.471 ms | 0.60% |  10.208G |    620x |   6.465 ms | rel 3.15e-15 |  0.0007% (473) |
|           erf |   Wide | uFP64_Exact_Native | 66060288 |    536x |   9.320 ms | 0.63% |   9.296 ms | 0.63% |   7.107G |    536x |   9.289 ms | rel 6.02e-16 |  0.0006% (380) |
|          erfc |   Wide | uFP64_Exact_Native | 66060288 |    700x |  10.142 ms | 0.40% |  10.117 ms | 0.40% |   6.530G |    700x |  10.117 ms | rel 3.59e-16 | 0.0016% (1061) |
|         erfcx |   Wide | uFP64_Exact_Native | 66060288 |    444x |  15.028 ms | 0.13% |  15.003 ms | 0.13% |   4.403G |    444x |  15.001 ms | rel 3.49e-16 |   0.0001% (88) |
|        erfinv |   Wide | uFP64_Exact_Native | 66060288 |    354x |  10.255 ms | 0.15% |  10.230 ms | 0.15% |   6.457G |    354x |  10.228 ms | rel 7.62e-15 |    0.0000% (7) |
|       erfcinv |   Wide | uFP64_Exact_Native | 66060288 |    340x |   9.427 ms | 0.02% |   9.403 ms | 0.01% |   7.025G |    340x |   9.400 ms | rel 9.67e-16 |    0.0000% (0) |
|       normcdf |   Wide | uFP64_Exact_Native | 66060288 |    444x |  11.770 ms | 0.20% |  11.745 ms | 0.20% |   5.624G |    444x |  11.745 ms | rel 2.20e-16 |  0.0005% (334) |
|    normcdfinv |   Wide | uFP64_Exact_Native | 66060288 |    418x |  11.606 ms | 0.29% |  11.581 ms | 0.29% |   5.704G |    418x |  11.581 ms | rel 1.39e-15 |    0.0000% (8) |
|        lgamma |   Wide | uFP64_Exact_Native | 66060288 |    497x |  30.167 ms | 0.28% |  30.142 ms | 0.28% |   2.192G |    497x |  30.132 ms | rel 4.29e-16 |  0.0002% (103) |
|        tgamma |   Wide | uFP64_Exact_Native | 66060288 |    409x |  36.724 ms | 0.27% |  36.698 ms | 0.27% |   1.800G |    409x |  36.674 ms | rel 3.42e-16 |  0.0002% (148) |
| cyl_bessel_i0 |   Wide | uFP64_Exact_Native | 66060288 |    316x |  12.695 ms | 0.05% |  12.670 ms | 0.05% |   5.214G |    316x |  12.667 ms | rel 3.59e-16 |    0.0000% (8) |
| cyl_bessel_i1 |   Wide | uFP64_Exact_Native | 66060288 |    326x |  12.958 ms | 0.01% |  12.934 ms | 0.01% |   5.107G |    326x |  12.932 ms | rel 3.60e-16 |    0.0000% (0) |
|            j0 |   Wide | uFP64_Exact_Native | 66060288 |    520x |  16.045 ms | 0.13% |  16.020 ms | 0.13% |   4.124G |    520x |  16.015 ms | rel 1.15e-14 |  0.0005% (333) |
|            j1 |   Wide | uFP64_Exact_Native | 66060288 |    732x |  16.760 ms | 0.42% |  16.735 ms | 0.42% |   3.947G |    732x |  16.729 ms | rel 9.83e-13 |  0.0011% (736) |
|            y0 |   Wide | uFP64_Exact_Native | 66060288 |    691x |  21.693 ms | 0.51% |  21.668 ms | 0.51% |   3.049G |    691x |  21.657 ms | rel 2.01e-13 | 0.0022% (1425) |
|            y1 |   Wide | uFP64_Exact_Native | 66060288 |    574x |  18.380 ms | 0.27% |  18.355 ms | 0.27% |   3.599G |    574x |  18.353 ms | rel 1.41e-14 |  0.0006% (374) |
|            jn |   Wide | uFP64_Exact_Native | 66060288 |    140x | 107.363 ms | 0.11% | 107.336 ms | 0.11% | 615.451M |    140x | 107.310 ms | rel 4.62e-13 |  0.0006% (394) |
|            yn |   Wide | uFP64_Exact_Native | 66060288 |    268x |  56.137 ms | 0.16% |  56.112 ms | 0.16% |   1.177G |    268x |  56.100 ms | rel 6.55e-16 |  0.0003% (182) |
