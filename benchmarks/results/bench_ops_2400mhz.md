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
Run:  [1/78] bench_add [Device=0 Method=Native_FP64]
Pass: Cold: 1.054628ms GPU, 1.074085ms CPU, 0.35s total GPU, 0.38s total wall, 334x 
Pass: Batch: 1.051646ms GPU, 0.52s total GPU, 0.52s total wall, 495x
Run:  [2/78] bench_add [Device=0 Method=DF64_48b]
Pass: Cold: 0.323881ms GPU, 0.340671ms CPU, 0.11s total GPU, 0.14s total wall, 352x 
Pass: Batch: 0.320993ms GPU, 0.51s total GPU, 0.51s total wall, 1585x
Run:  [3/78] bench_add [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.185428ms GPU, 0.202449ms CPU, 0.02s total GPU, 0.03s total wall, 98x 
Pass: Batch: 0.183252ms GPU, 0.50s total GPU, 0.50s total wall, 2744x
Run:  [4/78] bench_add [Device=0 Method=TF72_72b]
Pass: Cold: 0.710675ms GPU, 0.728050ms CPU, 0.24s total GPU, 0.27s total wall, 336x 
Pass: Batch: 0.706778ms GPU, 0.51s total GPU, 0.51s total wall, 724x
Run:  [5/78] bench_add [Device=0 Method=uFP64_61b]
Pass: Cold: 0.361818ms GPU, 0.378973ms CPU, 0.11s total GPU, 0.14s total wall, 308x 
Pass: Batch: 0.358862ms GPU, 0.51s total GPU, 0.51s total wall, 1427x
Run:  [6/78] bench_add [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.282877ms GPU, 0.300873ms CPU, 0.10s total GPU, 0.13s total wall, 364x 
Pass: Batch: 0.280010ms GPU, 0.50s total GPU, 0.50s total wall, 1794x
Run:  [7/78] bench_add [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.568039ms GPU, 0.585177ms CPU, 0.22s total GPU, 0.25s total wall, 386x 
Pass: Batch: 0.565292ms GPU, 0.52s total GPU, 0.52s total wall, 917x
Run:  [8/78] bench_add [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.292180ms GPU, 0.309078ms CPU, 0.10s total GPU, 0.13s total wall, 354x 
Pass: Batch: 0.289128ms GPU, 0.51s total GPU, 0.51s total wall, 1766x
Run:  [9/78] bench_add [Device=0 Method=BFP64_58b]
Pass: Cold: 0.032768ms GPU, 0.049023ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.030247ms GPU, 1.30s total GPU, 1.30s total wall, 43092x
Run:  [10/78] bench_add [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.845187ms GPU, 0.862536ms CPU, 0.39s total GPU, 0.43s total wall, 456x 
Pass: Batch: 0.842272ms GPU, 0.52s total GPU, 0.52s total wall, 615x
Run:  [11/78] bench_add [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.457987ms GPU, 1.476144ms CPU, 0.54s total GPU, 0.57s total wall, 368x 
Pass: Batch: 1.454815ms GPU, 0.54s total GPU, 0.54s total wall, 368x
Run:  [12/78] bench_add [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.684162ms GPU, 0.700945ms CPU, 0.34s total GPU, 0.39s total wall, 502x 
Pass: Batch: 0.681228ms GPU, 0.52s total GPU, 0.52s total wall, 764x
Run:  [13/78] bench_add [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.975483ms GPU, 0.992452ms CPU, 0.32s total GPU, 0.35s total wall, 332x 
Pass: Batch: 0.972319ms GPU, 0.52s total GPU, 0.52s total wall, 536x
Run:  [14/78] bench_mul [Device=0 Method=Native_FP64]
Pass: Cold: 1.054333ms GPU, 1.071108ms CPU, 0.45s total GPU, 0.49s total wall, 428x 
Pass: Batch: 1.052001ms GPU, 0.52s total GPU, 0.52s total wall, 496x
Run:  [15/78] bench_mul [Device=0 Method=DF64_48b]
Pass: Cold: 0.127719ms GPU, 0.144780ms CPU, 0.04s total GPU, 0.07s total wall, 328x 
Pass: Batch: 0.124945ms GPU, 1.45s total GPU, 1.45s total wall, 11640x
Run:  [16/78] bench_mul [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.149809ms GPU, 0.166859ms CPU, 0.05s total GPU, 0.09s total wall, 362x 
Pass: Batch: 0.146930ms GPU, 1.49s total GPU, 1.49s total wall, 10143x
Run:  [17/78] bench_mul [Device=0 Method=TF72_72b]
Pass: Cold: 0.805259ms GPU, 0.823908ms CPU, 0.26s total GPU, 0.29s total wall, 322x 
Pass: Batch: 0.803978ms GPU, 0.52s total GPU, 0.52s total wall, 644x
Run:  [18/78] bench_mul [Device=0 Method=TF64_Anchored]
Pass: Cold: 0.393851ms GPU, 0.416214ms CPU, 0.06s total GPU, 0.07s total wall, 142x 
Pass: Batch: 0.390820ms GPU, 0.51s total GPU, 0.51s total wall, 1311x
Run:  [19/78] bench_mul [Device=0 Method=TF64_DualPipe]
Pass: Cold: 0.307595ms GPU, 0.326912ms CPU, 0.03s total GPU, 0.04s total wall, 96x 
Pass: Batch: 0.304659ms GPU, 0.51s total GPU, 0.51s total wall, 1686x
Run:  [20/78] bench_mul [Device=0 Method=uFP64_61b]
Pass: Cold: 0.294672ms GPU, 0.311697ms CPU, 0.11s total GPU, 0.14s total wall, 368x 
Pass: Batch: 0.291557ms GPU, 0.51s total GPU, 0.51s total wall, 1736x
Run:  [21/78] bench_mul [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.272572ms GPU, 0.290484ms CPU, 0.07s total GPU, 0.10s total wall, 272x 
Pass: Batch: 0.269674ms GPU, 0.51s total GPU, 0.51s total wall, 1887x
Run:  [22/78] bench_mul [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.555312ms GPU, 0.573619ms CPU, 0.22s total GPU, 0.26s total wall, 398x 
Pass: Batch: 0.552359ms GPU, 0.52s total GPU, 0.52s total wall, 939x
Run:  [23/78] bench_mul [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.285616ms GPU, 0.303880ms CPU, 0.09s total GPU, 0.12s total wall, 332x 
Pass: Batch: 0.282489ms GPU, 0.51s total GPU, 0.51s total wall, 1790x
Run:  [24/78] bench_mul [Device=0 Method=BFP64_58b]
Pass: Cold: 0.241637ms GPU, 0.259578ms CPU, 0.07s total GPU, 0.10s total wall, 300x 
Pass: Batch: 0.238876ms GPU, 0.51s total GPU, 0.51s total wall, 2130x
Run:  [25/78] bench_mul [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.300284ms GPU, 0.319383ms CPU, 0.16s total GPU, 0.21s total wall, 536x 
Pass: Batch: 0.297442ms GPU, 0.51s total GPU, 0.51s total wall, 1726x
Run:  [26/78] bench_mul [Device=0 Method=CCCL_fp64emu_mid]
Pass: Cold: 0.609775ms GPU, 0.629435ms CPU, 0.26s total GPU, 0.30s total wall, 426x 
Pass: Batch: 0.606745ms GPU, 0.52s total GPU, 0.52s total wall, 852x
Run:  [27/78] bench_mul [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.362090ms GPU, 1.381619ms CPU, 0.43s total GPU, 0.46s total wall, 314x 
Pass: Batch: 1.359003ms GPU, 0.52s total GPU, 0.52s total wall, 384x
Run:  [28/78] bench_mul [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.352477ms GPU, 0.371159ms CPU, 0.17s total GPU, 0.21s total wall, 472x 
Pass: Batch: 0.349651ms GPU, 0.51s total GPU, 0.51s total wall, 1470x
Run:  [29/78] bench_mul [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.646196ms GPU, 0.664121ms CPU, 0.20s total GPU, 0.23s total wall, 314x 
Pass: Batch: 0.643279ms GPU, 0.52s total GPU, 0.52s total wall, 805x
Run:  [30/78] bench_fma [Device=0 Method=Native_FP64]
Pass: Cold: 1.054285ms GPU, 1.074833ms CPU, 0.46s total GPU, 0.50s total wall, 438x 
Pass: Batch: 1.052000ms GPU, 0.52s total GPU, 0.52s total wall, 498x
Run:  [31/78] bench_fma [Device=0 Method=DF64_Kouya26_48b]
Pass: Cold: 0.281025ms GPU, 0.298656ms CPU, 0.10s total GPU, 0.13s total wall, 342x 
Pass: Batch: 0.278366ms GPU, 0.51s total GPU, 0.51s total wall, 1828x
Run:  [32/78] bench_fma [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 0.256592ms GPU, 0.275287ms CPU, 0.08s total GPU, 0.11s total wall, 322x 
Pass: Batch: 0.253527ms GPU, 0.53s total GPU, 0.53s total wall, 2076x
Run:  [33/78] bench_fma [Device=0 Method=DF64_Lazy_48b]
Pass: Cold: 0.161792ms GPU, 0.178653ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.158667ms GPU, 1.50s total GPU, 1.50s total wall, 9444x
Run:  [34/78] bench_fma [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.295237ms GPU, 0.312627ms CPU, 0.10s total GPU, 0.13s total wall, 348x 
Pass: Batch: 0.292437ms GPU, 0.51s total GPU, 0.51s total wall, 1754x
Run:  [35/78] bench_fma [Device=0 Method=CCCL_fp32mp2_low]
Pass: Cold: 0.266520ms GPU, 0.284406ms CPU, 0.08s total GPU, 0.11s total wall, 314x 
Pass: Batch: 0.263398ms GPU, 0.51s total GPU, 0.51s total wall, 1934x
Run:  [36/78] bench_fma [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 1.139685ms GPU, 1.163911ms CPU, 0.39s total GPU, 0.43s total wall, 344x 
Pass: Batch: 1.136466ms GPU, 0.52s total GPU, 0.52s total wall, 459x
Run:  [37/78] bench_fma [Device=0 Method=uFP64_61b]
Pass: Cold: 0.681168ms GPU, 0.700306ms CPU, 0.22s total GPU, 0.25s total wall, 322x 
Pass: Batch: 0.678044ms GPU, 0.52s total GPU, 0.52s total wall, 766x
Run:  [38/78] bench_fma [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 0.544391ms GPU, 0.561932ms CPU, 0.29s total GPU, 0.34s total wall, 532x 
Pass: Batch: 0.541160ms GPU, 0.51s total GPU, 0.51s total wall, 948x
Run:  [39/78] bench_fma [Device=0 Method=uFP64_Exact]
Pass: Cold: 0.960151ms GPU, 0.978979ms CPU, 0.46s total GPU, 0.51s total wall, 484x 
Pass: Batch: 0.957159ms GPU, 0.52s total GPU, 0.52s total wall, 544x
Run:  [40/78] bench_fma [Device=0 Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.540959ms GPU, 0.558524ms CPU, 0.26s total GPU, 0.30s total wall, 484x 
Pass: Batch: 0.537869ms GPU, 0.52s total GPU, 0.52s total wall, 962x
Run:  [41/78] bench_fma [Device=0 Method=BFP64_SplitAcc_58b]
Pass: Cold: 0.187587ms GPU, 0.204792ms CPU, 0.06s total GPU, 0.09s total wall, 346x 
Pass: Batch: 0.184849ms GPU, 1.49s total GPU, 1.49s total wall, 8040x
Run:  [42/78] bench_fma [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.378785ms GPU, 0.397379ms CPU, 0.11s total GPU, 0.14s total wall, 302x 
Pass: Batch: 0.375974ms GPU, 0.51s total GPU, 0.51s total wall, 1366x
Run:  [43/78] bench_fma [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.114688ms GPU, 0.131832ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.112489ms GPU, 1.48s total GPU, 1.48s total wall, 13125x
Run:  [44/78] bench_fma [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.115391ms GPU, 0.132149ms CPU, 0.03s total GPU, 0.06s total wall, 300x 
Pass: Batch: 0.112806ms GPU, 1.47s total GPU, 1.47s total wall, 13065x
Run:  [45/78] bench_fma [Device=0 Method=Ozaki2_DualPipe]
Pass: Cold: 0.088370ms GPU, 0.104763ms CPU, 0.04s total GPU, 0.07s total wall, 400x 
Pass: Batch: 0.085799ms GPU, 1.46s total GPU, 1.46s total wall, 16971x
Run:  [46/78] bench_fma [Device=0 Method=TriPipe_TC_BFP_Native]
Pass: Cold: 0.306946ms GPU, 0.324907ms CPU, 0.11s total GPU, 0.15s total wall, 368x 
Pass: Batch: 0.303917ms GPU, 0.50s total GPU, 0.50s total wall, 1650x
Run:  [47/78] bench_fma [Device=0 Method=CCCL_fp64emu_mid_mad]
Pass: Cold: 1.775970ms GPU, 1.797518ms CPU, 0.55s total GPU, 0.58s total wall, 310x 
Pass: Batch: 1.773350ms GPU, 0.55s total GPU, 0.55s total wall, 310x
Run:  [48/78] bench_fma [Device=0 Method=CCCL_fp64emu_high_fma]
Pass: Cold: 3.478268ms GPU, 3.499003ms CPU, 1.29s total GPU, 1.32s total wall, 370x 
Pass: Batch: 3.475426ms GPU, 1.29s total GPU, 1.29s total wall, 370x
Run:  [49/78] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_mad]
Pass: Cold: 0.994696ms GPU, 1.013898ms CPU, 0.39s total GPU, 0.42s total wall, 388x 
Pass: Batch: 0.991661ms GPU, 0.52s total GPU, 0.52s total wall, 523x
Run:  [50/78] bench_fma [Device=0 Method=CCCL_fp64emu_unp_mid_fma]
Pass: Cold: 2.683903ms GPU, 2.705517ms CPU, 0.85s total GPU, 0.88s total wall, 316x 
Pass: Batch: 2.680855ms GPU, 0.85s total GPU, 0.85s total wall, 316x
Run:  [51/78] bench_fma [Device=0 Method=CCCL_fp64emu_unp_high_fma]
Pass: Cold: 2.683988ms GPU, 2.705832ms CPU, 1.01s total GPU, 1.05s total wall, 376x 
Pass: Batch: 2.681369ms GPU, 1.01s total GPU, 1.01s total wall, 376x
Run:  [52/78] bench_div_sqrt [Device=0 Op=div Method=Native_FP64]
Pass: Cold: 1.966236ms GPU, 1.984252ms CPU, 0.72s total GPU, 0.76s total wall, 368x 
Pass: Batch: 1.963637ms GPU, 0.72s total GPU, 0.72s total wall, 368x
Run:  [53/78] bench_div_sqrt [Device=0 Op=sqrt Method=Native_FP64]
Pass: Cold: 1.973816ms GPU, 1.993488ms CPU, 1.14s total GPU, 1.20s total wall, 580x 
Pass: Batch: 1.971361ms GPU, 1.14s total GPU, 1.14s total wall, 580x
Run:  [54/78] bench_div_sqrt [Device=0 Op=rsqrt Method=Native_FP64]
Pass: Cold: 1.545870ms GPU, 1.565498ms CPU, 0.49s total GPU, 0.51s total wall, 314x 
Pass: Batch: 1.543766ms GPU, 0.52s total GPU, 0.52s total wall, 339x
Run:  [55/78] bench_div_sqrt [Device=0 Op=div Method=DF64_Opt_48b]
Pass: Cold: 0.072101ms GPU, 0.088927ms CPU, 0.02s total GPU, 0.04s total wall, 248x 
Pass: Batch: 0.069286ms GPU, 1.39s total GPU, 1.39s total wall, 20040x
Run:  [56/78] bench_div_sqrt [Device=0 Op=sqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [57/78] bench_div_sqrt [Device=0 Op=rsqrt Method=DF64_Opt_48b]
Skip: N/A
Run:  [58/78] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.071680ms GPU, 0.089032ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.068597ms GPU, 1.43s total GPU, 1.43s total wall, 20793x
Run:  [59/78] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.086016ms GPU, 0.102479ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.082776ms GPU, 1.43s total GPU, 1.43s total wall, 17304x
Run:  [60/78] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.122880ms GPU, 0.139592ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.119425ms GPU, 1.47s total GPU, 1.47s total wall, 12348x
Run:  [61/78] bench_div_sqrt [Device=0 Op=div Method=uFP64_Cubic_60b]
Pass: Cold: 0.273876ms GPU, 0.292786ms CPU, 0.09s total GPU, 0.12s total wall, 332x 
Pass: Batch: 0.270771ms GPU, 0.51s total GPU, 0.51s total wall, 1871x
Run:  [62/78] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.198532ms GPU, 0.216904ms CPU, 0.11s total GPU, 0.16s total wall, 566x 
Pass: Batch: 0.195405ms GPU, 0.50s total GPU, 0.50s total wall, 2574x
Run:  [63/78] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Cubic_60b]
Pass: Cold: 0.188509ms GPU, 0.207486ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.185747ms GPU, 0.51s total GPU, 0.51s total wall, 2719x
Run:  [64/78] bench_div_sqrt [Device=0 Op=div Method=uFP64_DualPipe]
Pass: Cold: 0.209237ms GPU, 0.226852ms CPU, 0.10s total GPU, 0.14s total wall, 486x 
Pass: Batch: 0.206135ms GPU, 0.50s total GPU, 0.50s total wall, 2432x
Run:  [65/78] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [66/78] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_DualPipe]
Skip: N/A
Run:  [67/78] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact]
Pass: Cold: 0.374784ms GPU, 0.391176ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.371703ms GPU, 0.51s total GPU, 0.51s total wall, 1385x
Run:  [68/78] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact]
Pass: Cold: 0.263867ms GPU, 0.281609ms CPU, 0.08s total GPU, 0.11s total wall, 316x 
Pass: Batch: 0.260780ms GPU, 0.51s total GPU, 0.51s total wall, 1971x
Run:  [69/78] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact]
Pass: Cold: 0.197986ms GPU, 0.216602ms CPU, 0.08s total GPU, 0.11s total wall, 392x 
Pass: Batch: 0.194901ms GPU, 0.51s total GPU, 0.51s total wall, 2596x
Run:  [70/78] bench_div_sqrt [Device=0 Op=div Method=uFP64_Exact_DualPipe]
Pass: Cold: 0.312643ms GPU, 0.330136ms CPU, 0.17s total GPU, 0.21s total wall, 532x 
Pass: Batch: 0.309502ms GPU, 0.51s total GPU, 0.51s total wall, 1657x
Run:  [71/78] bench_div_sqrt [Device=0 Op=sqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [72/78] bench_div_sqrt [Device=0 Op=rsqrt Method=uFP64_Exact_DualPipe]
Skip: N/A
Run:  [73/78] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_high]
Pass: Cold: 0.889368ms GPU, 0.909238ms CPU, 0.38s total GPU, 0.42s total wall, 432x 
Pass: Batch: 0.886460ms GPU, 0.52s total GPU, 0.52s total wall, 584x
Run:  [74/78] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_high]
Pass: Cold: 0.797488ms GPU, 0.816068ms CPU, 0.33s total GPU, 0.37s total wall, 412x 
Pass: Batch: 0.794380ms GPU, 0.52s total GPU, 0.52s total wall, 656x
Run:  [75/78] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_high]
Pass: Cold: 1.651249ms GPU, 1.671364ms CPU, 0.52s total GPU, 0.55s total wall, 314x 
Pass: Batch: 1.648209ms GPU, 0.52s total GPU, 0.52s total wall, 316x
Run:  [76/78] bench_div_sqrt [Device=0 Op=div Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.791793ms GPU, 0.809241ms CPU, 0.24s total GPU, 0.27s total wall, 306x 
Pass: Batch: 0.788937ms GPU, 0.52s total GPU, 0.52s total wall, 659x
Run:  [77/78] bench_div_sqrt [Device=0 Op=sqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.731555ms GPU, 0.748145ms CPU, 0.26s total GPU, 0.29s total wall, 352x 
Pass: Batch: 0.728661ms GPU, 0.52s total GPU, 0.52s total wall, 714x
Run:  [78/78] bench_div_sqrt [Device=0 Op=rsqrt Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.422842ms GPU, 1.443706ms CPU, 0.46s total GPU, 0.48s total wall, 320x 
Pass: Batch: 1.420601ms GPU, 0.52s total GPU, 0.52s total wall, 367x
```

# Benchmark Results

## bench_add

### [0] NVIDIA GeForce RTX 5070 Ti

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|           Native_FP64 | 293601280 |    334x |   1.074 ms | 0.43% |   1.055 ms | 0.18% | 278.393G |    495x |   1.052 ms |
|              DF64_48b | 293601280 |    352x | 340.671 us | 1.37% | 323.881 us | 1.27% | 906.511G |   1585x | 320.993 us |
|      CCCL_fp32mp2_mid | 293601280 |     98x | 202.449 us | 2.17% | 185.428 us | 1.64% |   1.583T |   2744x | 183.252 us |
|              TF72_72b | 293601280 |    336x | 728.050 us | 2.42% | 710.675 us | 2.42% | 413.130G |    724x | 706.778 us |
|             uFP64_61b | 293601280 |    308x | 378.973 us | 0.93% | 361.818 us | 0.35% | 811.461G |   1427x | 358.862 us |
|        uFP64_DualPipe | 293601280 |    364x | 300.873 us | 5.06% | 282.877 us | 0.41% |   1.038T |   1794x | 280.010 us |
|           uFP64_Exact | 293601280 |    386x | 585.177 us | 0.58% | 568.039 us | 0.30% | 516.868G |    917x | 565.292 us |
|  uFP64_Exact_DualPipe | 220200960 |    354x | 309.078 us | 1.28% | 292.180 us | 0.41% | 753.648G |   1766x | 289.128 us |
|             BFP64_58b | 293601280 |     10x |  49.023 us | 3.02% |  32.768 us | 0.00% |   8.960T |  43092x |  30.247 us |
|      CCCL_fp64emu_mid | 293601280 |    456x | 862.536 us | 0.29% | 845.187 us | 0.18% | 347.380G |    615x | 842.272 us |
|     CCCL_fp64emu_high | 293601280 |    368x |   1.476 ms | 0.26% |   1.458 ms | 0.14% | 201.374G |    368x |   1.455 ms |
|  CCCL_fp64emu_unp_mid | 293601280 |    502x | 700.945 us | 0.33% | 684.162 us | 0.22% | 429.140G |    764x | 681.228 us |
| CCCL_fp64emu_unp_high | 293601280 |    332x | 992.452 us | 0.32% | 975.483 us | 0.19% | 300.980G |    536x | 972.319 us |

## bench_mul

### [0] NVIDIA GeForce RTX 5070 Ti

|        Method         |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|           Native_FP64 | 293601280 |    428x |   1.071 ms | 0.23% |   1.054 ms | 0.17% | 278.471G |    496x |   1.052 ms |
|              DF64_48b | 293601280 |    328x | 144.780 us | 2.15% | 127.719 us | 0.83% |   2.299T |  11640x | 124.945 us |
|      CCCL_fp32mp2_mid | 293601280 |    362x | 166.859 us | 1.65% | 149.809 us | 0.50% |   1.960T |  10143x | 146.930 us |
|              TF72_72b | 293601280 |    322x | 823.908 us | 1.82% | 805.259 us | 0.89% | 364.605G |    644x | 803.978 us |
|         TF64_Anchored | 293601280 |    142x | 416.214 us | 1.49% | 393.851 us | 0.42% | 745.463G |   1311x | 390.820 us |
|         TF64_DualPipe | 289013760 |     96x | 326.912 us | 1.42% | 307.595 us | 0.35% | 939.592G |   1686x | 304.659 us |
|             uFP64_61b | 293601280 |    368x | 311.697 us | 0.80% | 294.672 us | 0.29% | 996.366G |   1736x | 291.557 us |
|        uFP64_DualPipe | 293601280 |    272x | 290.484 us | 1.46% | 272.572 us | 0.30% |   1.077T |   1887x | 269.674 us |
|           uFP64_Exact | 293601280 |    398x | 573.619 us | 0.66% | 555.312 us | 0.30% | 528.714G |    939x | 552.359 us |
|  uFP64_Exact_DualPipe | 220200960 |    332x | 303.880 us | 1.42% | 285.616 us | 0.46% | 770.969G |   1790x | 282.489 us |
|             BFP64_58b | 293601280 |    300x | 259.578 us | 1.46% | 241.637 us | 0.42% |   1.215T |   2130x | 238.876 us |
|        BFP64_DualPipe | 440401920 |    536x | 319.383 us | 2.61% | 300.284 us | 0.47% |   1.467T |   1726x | 297.442 us |
|      CCCL_fp64emu_mid | 293601280 |    426x | 629.435 us | 1.13% | 609.775 us | 0.23% | 481.491G |    852x | 606.745 us |
|     CCCL_fp64emu_high | 293601280 |    314x |   1.382 ms | 0.37% |   1.362 ms | 0.15% | 215.552G |    384x |   1.359 ms |
|  CCCL_fp64emu_unp_mid | 293601280 |    472x | 371.159 us | 2.48% | 352.477 us | 0.30% | 832.966G |   1470x | 349.651 us |
| CCCL_fp64emu_unp_high | 293601280 |    314x | 664.121 us | 0.51% | 646.196 us | 0.21% | 454.353G |    805x | 643.279 us |

## bench_fma

### [0] NVIDIA GeForce RTX 5070 Ti

|          Method           |    FMAs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|---------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|
|               Native_FP64 |  293601280 |    438x |   1.075 ms | 0.67% |   1.054 ms | 0.17% | 278.484G |    498x |   1.052 ms |
|          DF64_Kouya26_48b |  293601280 |    342x | 298.656 us | 1.78% | 281.025 us | 0.84% |   1.045T |   1828x | 278.366 us |
|              DF64_Opt_48b |  293601280 |    322x | 275.287 us | 5.73% | 256.592 us | 2.77% |   1.144T |   2076x | 253.527 us |
|             DF64_Lazy_48b |  293601280 |     10x | 178.653 us | 1.26% | 161.792 us | 0.00% |   1.815T |   9444x | 158.667 us |
|          CCCL_fp32mp2_mid |  293601280 |    348x | 312.627 us | 1.44% | 295.237 us | 0.27% | 994.459G |   1754x | 292.437 us |
|          CCCL_fp32mp2_low |  293601280 |    314x | 284.406 us | 2.65% | 266.520 us | 0.27% |   1.102T |   1934x | 263.398 us |
|          TF72_Kouya26_72b |  293601280 |    344x |   1.164 ms | 1.19% |   1.140 ms | 0.18% | 257.616G |    459x |   1.136 ms |
|                 uFP64_61b |  293601280 |    322x | 700.306 us | 0.64% | 681.168 us | 0.27% | 431.026G |    766x | 678.044 us |
|            uFP64_DualPipe |  367001600 |    532x | 561.932 us | 0.67% | 544.391 us | 0.33% | 674.151G |    948x | 541.160 us |
|               uFP64_Exact |  293601280 |    484x | 978.979 us | 0.55% | 960.151 us | 0.20% | 305.786G |    544x | 957.159 us |
|      uFP64_Exact_DualPipe |  293601280 |    484x | 558.524 us | 0.67% | 540.959 us | 0.31% | 542.742G |    962x | 537.869 us |
|        BFP64_SplitAcc_58b |  293601280 |    346x | 204.792 us | 5.03% | 187.587 us | 0.56% |   1.565T |   8040x | 184.849 us |
|            BFP64_DualPipe |  660602880 |    302x | 397.379 us | 1.15% | 378.785 us | 0.22% |   1.744T |   1366x | 375.974 us |
|            TC_FP64_MMA_S8 |  293601280 |     10x | 131.832 us | 0.84% | 114.688 us | 0.00% |   2.560T |  13125x | 112.489 us |
|             Ozaki2_CRT_S8 | 1174405120 |    300x | 132.149 us | 1.96% | 115.391 us | 0.84% |  10.178T |  13065x | 112.806 us |
|           Ozaki2_DualPipe |  904888320 |    400x | 104.763 us | 2.33% |  88.370 us | 0.83% |  10.240T |  16971x |  85.799 us |
|     TriPipe_TC_BFP_Native |  734003200 |    368x | 324.907 us | 1.11% | 306.946 us | 0.40% |   2.391T |   1650x | 303.917 us |
|      CCCL_fp64emu_mid_mad |  293601280 |    310x |   1.798 ms | 0.95% |   1.776 ms | 0.16% | 165.319G |    310x |   1.773 ms |
|     CCCL_fp64emu_high_fma |  293601280 |    370x |   3.499 ms | 0.13% |   3.478 ms | 0.07% |  84.410G |    370x |   3.475 ms |
|  CCCL_fp64emu_unp_mid_mad |  293601280 |    388x |   1.014 ms | 0.71% | 994.696 us | 0.17% | 295.167G |    523x | 991.661 us |
|  CCCL_fp64emu_unp_mid_fma |  293601280 |    316x |   2.706 ms | 0.23% |   2.684 ms | 0.10% | 109.393G |    316x |   2.681 ms |
| CCCL_fp64emu_unp_high_fma |  293601280 |    376x |   2.706 ms | 0.20% |   2.684 ms | 0.11% | 109.390G |    376x |   2.681 ms |

## bench_div_sqrt

### [0] NVIDIA GeForce RTX 5070 Ti

|  Op   |        Method        |   Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|----------------------|----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   div |          Native_FP64 | 73400320 |    368x |   1.984 ms | 0.18% |   1.966 ms | 0.13% |  37.330G |    368x |   1.964 ms |
|  sqrt |          Native_FP64 | 73400320 |    580x |   1.993 ms | 0.23% |   1.974 ms | 0.13% |  37.187G |    580x |   1.971 ms |
| rsqrt |          Native_FP64 | 73400320 |    314x |   1.565 ms | 0.28% |   1.546 ms | 0.15% |  47.482G |    339x |   1.544 ms |
|   div |         DF64_Opt_48b | 73400320 |    248x |  88.927 us | 3.78% |  72.101 us | 1.15% |   1.018T |  20040x |  69.286 us |
|   div |     CCCL_fp32mp2_mid | 73400320 |     10x |  89.032 us | 2.87% |  71.680 us | 0.00% |   1.024T |  20793x |  68.597 us |
|  sqrt |     CCCL_fp32mp2_mid | 73400320 |     10x | 102.479 us | 0.55% |  86.016 us | 0.00% | 853.333G |  17304x |  82.776 us |
| rsqrt |     CCCL_fp32mp2_mid | 73400320 |     10x | 139.592 us | 0.73% | 122.880 us | 0.00% | 597.333G |  12348x | 119.425 us |
|   div |      uFP64_Cubic_60b | 73400320 |    332x | 292.786 us | 1.99% | 273.876 us | 0.38% | 268.006G |   1871x | 270.771 us |
|  sqrt |      uFP64_Cubic_60b | 73400320 |    566x | 216.904 us | 2.02% | 198.532 us | 0.31% | 369.715G |   2574x | 195.405 us |
| rsqrt |      uFP64_Cubic_60b | 73400320 |     22x | 207.486 us | 1.76% | 188.509 us | 0.23% | 389.373G |   2719x | 185.747 us |
|   div |       uFP64_DualPipe | 61931520 |    486x | 226.852 us | 2.23% | 209.237 us | 0.37% | 295.987G |   2432x | 206.135 us |
|   div |          uFP64_Exact | 73400320 |     10x | 391.176 us | 0.41% | 374.784 us | 0.00% | 195.847G |   1385x | 371.703 us |
|  sqrt |          uFP64_Exact | 73400320 |    316x | 281.609 us | 1.36% | 263.867 us | 0.36% | 278.171G |   1971x | 260.780 us |
| rsqrt |          uFP64_Exact | 73400320 |    392x | 216.602 us | 8.17% | 197.986 us | 0.50% | 370.735G |   2596x | 194.901 us |
|   div | uFP64_Exact_DualPipe | 65372160 |    532x | 330.136 us | 1.31% | 312.643 us | 0.42% | 209.095G |   1657x | 309.502 us |
|   div |    CCCL_fp64emu_high | 73400320 |    432x | 909.238 us | 0.97% | 889.368 us | 0.21% |  82.531G |    584x | 886.460 us |
|  sqrt |    CCCL_fp64emu_high | 73400320 |    412x | 816.068 us | 0.56% | 797.488 us | 0.24% |  92.039G |    656x | 794.380 us |
| rsqrt |    CCCL_fp64emu_high | 73400320 |    314x |   1.671 ms | 0.48% |   1.651 ms | 0.15% |  44.451G |    316x |   1.648 ms |
|   div | CCCL_fp64emu_unp_mid | 73400320 |    306x | 809.241 us | 0.34% | 791.793 us | 0.18% |  92.701G |    659x | 788.937 us |
|  sqrt | CCCL_fp64emu_unp_mid | 73400320 |    352x | 748.145 us | 0.33% | 731.555 us | 0.22% | 100.335G |    714x | 728.661 us |
| rsqrt | CCCL_fp64emu_unp_mid | 73400320 |    320x |   1.444 ms | 1.21% |   1.423 ms | 0.15% |  51.587G |    367x |   1.421 ms |
