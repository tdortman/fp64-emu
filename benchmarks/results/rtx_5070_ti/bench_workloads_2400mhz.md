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
Run:  [1/68] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 2.022668ms GPU, 2.045258ms CPU, 0.85s total GPU, 0.89s total wall, 420x 
Pass: Batch: 2.019740ms GPU, 0.85s total GPU, 0.85s total wall, 420x
Run:  [2/68] bench_poly15 [Device=0 Input=Outliers_10pct Method=Native_FP64_Horner]
Pass: Cold: 2.022830ms GPU, 2.041848ms CPU, 0.64s total GPU, 0.66s total wall, 314x 
Pass: Batch: 2.019869ms GPU, 0.63s total GPU, 0.63s total wall, 314x
Run:  [3/68] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 2.149018ms GPU, 2.167675ms CPU, 0.94s total GPU, 0.97s total wall, 436x 
Pass: Batch: 2.146417ms GPU, 0.94s total GPU, 0.94s total wall, 436x
Run:  [4/68] bench_poly15 [Device=0 Input=Outliers_10pct Method=Native_FP64_PS]
Pass: Cold: 2.149078ms GPU, 2.167262ms CPU, 0.74s total GPU, 0.77s total wall, 344x 
Pass: Batch: 2.145929ms GPU, 0.74s total GPU, 0.74s total wall, 344x
Run:  [5/68] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 2.116059ms GPU, 2.134383ms CPU, 0.77s total GPU, 0.79s total wall, 362x 
Pass: Batch: 2.112413ms GPU, 0.76s total GPU, 0.76s total wall, 362x
Run:  [6/68] bench_poly15 [Device=0 Input=Outliers_10pct Method=uFP64_Horner]
Pass: Cold: 2.116198ms GPU, 2.138020ms CPU, 0.73s total GPU, 0.76s total wall, 344x 
Pass: Batch: 2.112712ms GPU, 0.73s total GPU, 0.73s total wall, 344x
Run:  [7/68] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 2.279238ms GPU, 2.296301ms CPU, 0.84s total GPU, 0.87s total wall, 368x 
Pass: Batch: 2.276430ms GPU, 0.84s total GPU, 0.84s total wall, 368x
Run:  [8/68] bench_poly15 [Device=0 Input=Outliers_10pct Method=TF72_Kouya26_72b]
Pass: Cold: 2.280069ms GPU, 2.297874ms CPU, 0.77s total GPU, 0.80s total wall, 338x 
Pass: Batch: 2.276646ms GPU, 0.77s total GPU, 0.77s total wall, 338x
Run:  [9/68] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 1.284964ms GPU, 1.303566ms CPU, 0.61s total GPU, 0.64s total wall, 472x 
Pass: Batch: 1.281356ms GPU, 0.60s total GPU, 0.60s total wall, 472x
Run:  [10/68] bench_poly15 [Device=0 Input=Outliers_10pct Method=DF64_Opt_48b]
Pass: Cold: 1.284771ms GPU, 1.306430ms CPU, 0.54s total GPU, 0.58s total wall, 422x 
Pass: Batch: 1.281213ms GPU, 0.54s total GPU, 0.54s total wall, 422x
Run:  [11/68] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.710133ms GPU, 0.726829ms CPU, 0.13s total GPU, 0.15s total wall, 188x 
Pass: Batch: 0.706731ms GPU, 0.52s total GPU, 0.52s total wall, 729x
Run:  [12/68] bench_poly15 [Device=0 Input=Outliers_10pct Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.710041ms GPU, 0.727157ms CPU, 0.21s total GPU, 0.24s total wall, 300x 
Pass: Batch: 0.706738ms GPU, 0.52s total GPU, 0.52s total wall, 735x
Run:  [13/68] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.206499ms GPU, 2.223897ms CPU, 0.77s total GPU, 0.79s total wall, 348x 
Pass: Batch: 2.203354ms GPU, 0.77s total GPU, 0.77s total wall, 348x
Run:  [14/68] bench_poly15 [Device=0 Input=Outliers_10pct Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.207368ms GPU, 2.225379ms CPU, 0.70s total GPU, 0.72s total wall, 316x 
Pass: Batch: 2.203198ms GPU, 0.70s total GPU, 0.70s total wall, 316x
Run:  [15/68] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 5.780287ms GPU, 5.802627ms CPU, 1.87s total GPU, 1.90s total wall, 324x 
Pass: Batch: 5.777070ms GPU, 1.87s total GPU, 1.87s total wall, 324x
Run:  [16/68] bench_poly15 [Device=0 Input=Outliers_10pct Method=CCCL_fp64emu_unp_high]
Pass: Cold: 5.783724ms GPU, 5.802933ms CPU, 1.76s total GPU, 1.78s total wall, 304x 
Pass: Batch: 5.780817ms GPU, 1.76s total GPU, 1.76s total wall, 304x
Run:  [17/68] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.485354ms GPU, 0.501473ms CPU, 0.10s total GPU, 0.11s total wall, 206x 
Pass: Batch: 0.480837ms GPU, 0.52s total GPU, 0.52s total wall, 1079x
Run:  [18/68] bench_poly15 [Device=0 Input=Outliers_10pct Method=BFP64_Horner_58b]
Pass: Cold: 0.909694ms GPU, 0.926242ms CPU, 0.32s total GPU, 0.35s total wall, 354x 
Pass: Batch: 0.904070ms GPU, 0.52s total GPU, 0.52s total wall, 580x
Run:  [19/68] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.386154ms GPU, 0.404068ms CPU, 0.13s total GPU, 0.15s total wall, 326x 
Pass: Batch: 0.381677ms GPU, 0.52s total GPU, 0.52s total wall, 1350x
Run:  [20/68] bench_poly15 [Device=0 Input=Outliers_10pct Method=BFP64_PS_58b]
Pass: Cold: 0.803880ms GPU, 0.822070ms CPU, 0.29s total GPU, 0.32s total wall, 360x 
Pass: Batch: 0.797924ms GPU, 0.52s total GPU, 0.52s total wall, 652x
Run:  [21/68] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.348930ms GPU, 0.366272ms CPU, 0.11s total GPU, 0.13s total wall, 308x 
Pass: Batch: 0.344677ms GPU, 0.51s total GPU, 0.51s total wall, 1486x
Run:  [22/68] bench_poly15 [Device=0 Input=Outliers_10pct Method=BFP64_DualPipe]
Pass: Cold: 0.894234ms GPU, 0.912141ms CPU, 0.30s total GPU, 0.33s total wall, 338x 
Pass: Batch: 0.888480ms GPU, 0.52s total GPU, 0.52s total wall, 590x
Run:  [23/68] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 1.026851ms GPU, 1.046617ms CPU, 0.21s total GPU, 0.23s total wall, 204x 
Pass: Batch: 1.022675ms GPU, 0.52s total GPU, 0.52s total wall, 510x
Run:  [24/68] bench_poly15 [Device=0 Input=Outliers_10pct Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range
Run:  [25/68] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 1.642433ms GPU, 1.663057ms CPU, 0.70s total GPU, 0.74s total wall, 426x 
Pass: Batch: 1.639532ms GPU, 0.70s total GPU, 0.70s total wall, 426x
Run:  [26/68] bench_stencil27 [Device=0 Input=MixedScale Method=Native_FP64_ZStream]
Pass: Cold: 1.642303ms GPU, 1.663610ms CPU, 0.53s total GPU, 0.56s total wall, 320x 
Pass: Batch: 1.639680ms GPU, 0.52s total GPU, 0.52s total wall, 320x
Run:  [27/68] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 2.447565ms GPU, 2.467464ms CPU, 0.85s total GPU, 0.88s total wall, 348x 
Pass: Batch: 2.445748ms GPU, 0.85s total GPU, 0.85s total wall, 348x
Run:  [28/68] bench_stencil27 [Device=0 Input=MixedScale Method=uFP64_ZStream]
Pass: Cold: 2.447550ms GPU, 2.468439ms CPU, 0.96s total GPU, 1.00s total wall, 394x 
Pass: Batch: 2.446141ms GPU, 0.96s total GPU, 0.96s total wall, 394x
Run:  [29/68] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.854819ms GPU, 1.873015ms CPU, 0.74s total GPU, 0.77s total wall, 398x 
Pass: Batch: 1.850401ms GPU, 0.74s total GPU, 0.74s total wall, 398x
Run:  [30/68] bench_stencil27 [Device=0 Input=MixedScale Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.854769ms GPU, 1.874396ms CPU, 0.67s total GPU, 0.70s total wall, 362x 
Pass: Batch: 1.850620ms GPU, 0.67s total GPU, 0.67s total wall, 362x
Run:  [31/68] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.524529ms GPU, 0.542160ms CPU, 0.30s total GPU, 0.35s total wall, 564x 
Pass: Batch: 0.513888ms GPU, 0.51s total GPU, 0.51s total wall, 987x
Run:  [32/68] bench_stencil27 [Device=0 Input=MixedScale Method=BFP64_ZStream_58b]
Pass: Cold: 1.072326ms GPU, 1.089631ms CPU, 0.52s total GPU, 0.56s total wall, 482x 
Pass: Batch: 1.066713ms GPU, 0.54s total GPU, 0.54s total wall, 503x
Run:  [33/68] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.509285ms GPU, 0.527347ms CPU, 0.22s total GPU, 0.26s total wall, 436x 
Pass: Batch: 0.500759ms GPU, 0.51s total GPU, 0.51s total wall, 1016x
Run:  [34/68] bench_stencil27 [Device=0 Input=MixedScale Method=BFP64_DualPipe]
Pass: Cold: 1.221466ms GPU, 1.239947ms CPU, 0.68s total GPU, 0.73s total wall, 556x 
Pass: Batch: 1.219967ms GPU, 0.68s total GPU, 0.68s total wall, 556x
Run:  [35/68] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.627024ms GPU, 0.644455ms CPU, 0.24s total GPU, 0.27s total wall, 384x 
Pass: Batch: 0.621914ms GPU, 0.51s total GPU, 0.51s total wall, 824x
Run:  [36/68] bench_stencil27 [Device=0 Input=MixedScale Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [37/68] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 16.782446ms GPU, 16.824397ms CPU, 5.64s total GPU, 5.68s total wall, 336x 
Pass: Batch: 16.780349ms GPU, 5.64s total GPU, 5.64s total wall, 336x
Run:  [38/68] bench_nbody [Device=0 Input=Outliers_10pct Method=Native_FP64_Tiled]
Pass: Cold: 16.782794ms GPU, 16.820296ms CPU, 5.77s total GPU, 5.82s total wall, 344x 
Pass: Batch: 16.780002ms GPU, 5.77s total GPU, 5.77s total wall, 344x
Run:  [39/68] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 14.555545ms GPU, 14.595484ms CPU, 4.77s total GPU, 4.81s total wall, 328x 
Pass: Batch: 14.550426ms GPU, 4.77s total GPU, 4.77s total wall, 328x
Run:  [40/68] bench_nbody [Device=0 Input=Outliers_10pct Method=Native_FP64_Cubic]
Pass: Cold: 14.553746ms GPU, 14.590496ms CPU, 4.92s total GPU, 4.96s total wall, 338x 
Pass: Batch: 14.550803ms GPU, 4.92s total GPU, 4.92s total wall, 338x
Run:  [41/68] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 11.587480ms GPU, 11.623077ms CPU, 4.80s total GPU, 4.84s total wall, 414x 
Pass: Batch: 11.582429ms GPU, 4.80s total GPU, 4.80s total wall, 414x
Run:  [42/68] bench_nbody [Device=0 Input=Outliers_10pct Method=uFP64_SplitK]
Pass: Cold: 11.587229ms GPU, 11.623656ms CPU, 4.47s total GPU, 4.52s total wall, 386x 
Pass: Batch: 11.582573ms GPU, 4.47s total GPU, 4.47s total wall, 386x
Run:  [43/68] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 2.944061ms GPU, 2.971380ms CPU, 1.20s total GPU, 1.24s total wall, 408x 
Pass: Batch: 2.940961ms GPU, 1.20s total GPU, 1.20s total wall, 408x
Run:  [44/68] bench_nbody [Device=0 Input=Outliers_10pct Method=DF64_Opt_48b_Tiled]
Pass: Cold: 2.944031ms GPU, 2.965032ms CPU, 1.06s total GPU, 1.09s total wall, 360x 
Pass: Batch: 2.941073ms GPU, 1.06s total GPU, 1.06s total wall, 360x
Run:  [45/68] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.322032ms GPU, 3.345763ms CPU, 1.14s total GPU, 1.18s total wall, 344x 
Pass: Batch: 3.318471ms GPU, 1.14s total GPU, 1.14s total wall, 344x
Run:  [46/68] bench_nbody [Device=0 Input=Outliers_10pct Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.321951ms GPU, 3.340588ms CPU, 1.04s total GPU, 1.07s total wall, 314x 
Pass: Batch: 3.318699ms GPU, 1.04s total GPU, 1.04s total wall, 314x
Run:  [47/68] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 22.660709ms GPU, 22.699418ms CPU, 9.20s total GPU, 9.25s total wall, 406x 
Pass: Batch: 22.658811ms GPU, 9.20s total GPU, 9.20s total wall, 406x
Run:  [48/68] bench_nbody [Device=0 Input=Outliers_10pct Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 22.662088ms GPU, 22.690176ms CPU, 9.02s total GPU, 9.06s total wall, 398x 
Pass: Batch: 22.658346ms GPU, 9.02s total GPU, 9.02s total wall, 398x
Run:  [49/68] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 2.795943ms GPU, 2.815173ms CPU, 1.15s total GPU, 1.18s total wall, 410x 
Pass: Batch: 2.791841ms GPU, 1.14s total GPU, 1.14s total wall, 410x
Run:  [50/68] bench_nbody [Device=0 Input=Outliers_10pct Method=BFP64_Cubic_58b]
Pass: Cold: 5.168849ms GPU, 5.192255ms CPU, 3.53s total GPU, 3.59s total wall, 682x 
Pass: Batch: 5.157278ms GPU, 3.52s total GPU, 3.52s total wall, 682x
Run:  [51/68] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 2.969267ms GPU, 2.988945ms CPU, 0.95s total GPU, 0.98s total wall, 320x 
Pass: Batch: 2.965603ms GPU, 0.95s total GPU, 0.95s total wall, 320x
Run:  [52/68] bench_nbody [Device=0 Input=Outliers_10pct Method=BFP64_DualPipe]
Pass: Cold: 5.246392ms GPU, 5.273650ms CPU, 2.98s total GPU, 3.03s total wall, 568x 
Pass: Batch: 5.242822ms GPU, 2.98s total GPU, 2.98s total wall, 568x
Run:  [53/68] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 3.815795ms GPU, 3.837664ms CPU, 1.53s total GPU, 1.56s total wall, 400x 
Pass: Batch: 3.813409ms GPU, 1.53s total GPU, 1.53s total wall, 400x
Run:  [54/68] bench_fir64 [Device=0 Input=MixedScale Method=Native_FP64]
Pass: Cold: 3.815801ms GPU, 3.838484ms CPU, 1.16s total GPU, 1.19s total wall, 304x 
Pass: Batch: 3.813608ms GPU, 1.16s total GPU, 1.16s total wall, 304x
Run:  [55/68] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 5.073459ms GPU, 5.094565ms CPU, 2.21s total GPU, 2.25s total wall, 436x 
Pass: Batch: 5.069148ms GPU, 2.21s total GPU, 2.21s total wall, 436x
Run:  [56/68] bench_fir64 [Device=0 Input=MixedScale Method=uFP64]
Pass: Cold: 5.072395ms GPU, 5.092085ms CPU, 1.87s total GPU, 1.90s total wall, 368x 
Pass: Batch: 5.069145ms GPU, 1.87s total GPU, 1.87s total wall, 368x
Run:  [57/68] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 50.739433ms GPU, 50.779905ms CPU, 14.97s total GPU, 15.00s total wall, 295x 
Pass: Batch: 50.735866ms GPU, 14.97s total GPU, 14.97s total wall, 295x
Run:  [58/68] bench_fir64 [Device=0 Input=MixedScale Method=TF72_Kouya26_72b]
Pass: Cold: 50.771617ms GPU, 50.812661ms CPU, 14.98s total GPU, 15.01s total wall, 295x 
Pass: Batch: 50.775962ms GPU, 14.98s total GPU, 14.98s total wall, 295x
Run:  [59/68] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 4.113420ms GPU, 4.132338ms CPU, 1.73s total GPU, 1.76s total wall, 420x 
Pass: Batch: 4.109731ms GPU, 1.73s total GPU, 1.73s total wall, 420x
Run:  [60/68] bench_fir64 [Device=0 Input=MixedScale Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 4.113669ms GPU, 4.132607ms CPU, 1.73s total GPU, 1.76s total wall, 420x 
Pass: Batch: 4.109575ms GPU, 1.73s total GPU, 1.73s total wall, 420x
Run:  [61/68] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 0.729714ms GPU, 0.748028ms CPU, 0.33s total GPU, 0.36s total wall, 448x 
Pass: Batch: 0.724076ms GPU, 0.52s total GPU, 0.52s total wall, 712x
Run:  [62/68] bench_fir64 [Device=0 Input=MixedScale Method=BFP64_58b]
Pass: Cold: 1.336589ms GPU, 1.354194ms CPU, 0.56s total GPU, 0.59s total wall, 418x 
Pass: Batch: 1.335757ms GPU, 0.56s total GPU, 0.56s total wall, 418x
Run:  [63/68] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.504825ms GPU, 0.521069ms CPU, 0.16s total GPU, 0.18s total wall, 308x 
Pass: Batch: 0.496414ms GPU, 0.51s total GPU, 0.51s total wall, 1030x
Run:  [64/68] bench_fir64 [Device=0 Input=MixedScale Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [65/68] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.517714ms GPU, 0.534072ms CPU, 0.16s total GPU, 0.18s total wall, 300x 
Pass: Batch: 0.524576ms GPU, 0.52s total GPU, 0.52s total wall, 995x
Run:  [66/68] bench_fir64 [Device=0 Input=MixedScale Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [67/68] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.493987ms GPU, 0.510170ms CPU, 0.15s total GPU, 0.17s total wall, 308x 
Pass: Batch: 0.487523ms GPU, 0.51s total GPU, 0.51s total wall, 1054x
Run:  [68/68] bench_fir64 [Device=0 Input=MixedScale Method=DualPipe_TC_Nat]
Skip: fixed exponent range
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA GeForce RTX 5070 Ti

|     Input      |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Rel Err | Verdict |
|----------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|        Uniform |    Native_FP64_Horner | 503316480 |    420x |   2.045 ms | 0.72% |   2.023 ms | 0.07% | 248.838G |    420x |   2.020 ms |    0.00e+00 |    PASS |
| Outliers_10pct |    Native_FP64_Horner | 503316480 |    314x |   2.042 ms | 0.20% |   2.023 ms | 0.07% | 248.818G |    314x |   2.020 ms |    0.00e+00 |    PASS |
|        Uniform |        Native_FP64_PS | 503316480 |    436x |   2.168 ms | 0.58% |   2.149 ms | 0.07% | 234.208G |    436x |   2.146 ms |    7.06e-16 |    PASS |
| Outliers_10pct |        Native_FP64_PS | 503316480 |    344x |   2.167 ms | 0.14% |   2.149 ms | 0.07% | 234.201G |    344x |   2.146 ms |    7.06e-16 |    PASS |
|        Uniform |          uFP64_Horner | 503316480 |    362x |   2.134 ms | 0.18% |   2.116 ms | 0.10% | 237.856G |    362x |   2.112 ms |    0.00e+00 |    PASS |
| Outliers_10pct |          uFP64_Horner | 503316480 |    344x |   2.138 ms | 0.85% |   2.116 ms | 0.09% | 237.840G |    344x |   2.113 ms |    0.00e+00 |    PASS |
|        Uniform |      TF72_Kouya26_72b | 503316480 |    368x |   2.296 ms | 0.14% |   2.279 ms | 0.12% | 220.827G |    368x |   2.276 ms |    1.09e-15 |    PASS |
| Outliers_10pct |      TF72_Kouya26_72b | 503316480 |    338x |   2.298 ms | 0.49% |   2.280 ms | 0.49% | 220.746G |    338x |   2.277 ms |    1.09e-15 |    PASS |
|        Uniform |          DF64_Opt_48b | 503316480 |    472x |   1.304 ms | 0.36% |   1.285 ms | 0.17% | 391.697G |    472x |   1.281 ms |    9.18e-15 |    PASS |
| Outliers_10pct |          DF64_Opt_48b | 503316480 |    422x |   1.306 ms | 0.72% |   1.285 ms | 0.17% | 391.756G |    422x |   1.281 ms |    9.18e-15 |    PASS |
|        Uniform |      CCCL_fp32mp2_mid | 503316480 |    188x | 726.829 us | 0.23% | 710.133 us | 0.15% | 708.763G |    729x | 706.731 us |    9.52e-15 |    PASS |
| Outliers_10pct |      CCCL_fp32mp2_mid | 503316480 |    300x | 727.157 us | 0.34% | 710.041 us | 0.16% | 708.855G |    735x | 706.738 us |    9.52e-15 |    PASS |
|        Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    348x |   2.224 ms | 0.13% |   2.206 ms | 0.09% | 228.106G |    348x |   2.203 ms |    9.24e-16 |    PASS |
| Outliers_10pct |  CCCL_fp64emu_unp_mid | 503316480 |    316x |   2.225 ms | 0.48% |   2.207 ms | 0.48% | 228.017G |    316x |   2.203 ms |    9.24e-16 |    PASS |
|        Uniform | CCCL_fp64emu_unp_high | 503316480 |    324x |   5.803 ms | 0.11% |   5.780 ms | 0.03% |  87.075G |    324x |   5.777 ms |    9.24e-16 |    PASS |
| Outliers_10pct | CCCL_fp64emu_unp_high | 503316480 |    304x |   5.803 ms | 0.06% |   5.784 ms | 0.03% |  87.023G |    304x |   5.781 ms |    9.24e-16 |    PASS |
|        Uniform |      BFP64_Horner_58b | 503316480 |    206x | 501.473 us | 0.23% | 485.354 us | 0.15% |   1.037T |   1079x | 480.837 us |    9.82e-16 |    PASS |
| Outliers_10pct |      BFP64_Horner_58b | 503316480 |    354x | 926.242 us | 1.12% | 909.694 us | 1.14% | 553.281G |    580x | 904.070 us |    9.82e-16 |    PASS |
|        Uniform |          BFP64_PS_58b | 503316480 |    326x | 404.068 us | 2.78% | 386.154 us | 0.30% |   1.303T |   1350x | 381.677 us |    1.06e-15 |    PASS |
| Outliers_10pct |          BFP64_PS_58b | 503316480 |    360x | 822.070 us | 1.46% | 803.880 us | 1.31% | 626.109G |    652x | 797.924 us |    1.06e-15 |    PASS |
|        Uniform |        BFP64_DualPipe | 503316480 |    308x | 366.272 us | 2.10% | 348.930 us | 0.29% |   1.442T |   1486x | 344.677 us |    1.06e-15 |    PASS |
| Outliers_10pct |        BFP64_DualPipe | 503316480 |    338x | 912.141 us | 1.39% | 894.234 us | 1.40% | 562.847G |    590x | 888.480 us |    1.06e-15 |    PASS |
|        Uniform |        TC_FP64_32lane | 503316480 |    204x |   1.047 ms | 0.88% |   1.027 ms | 0.14% | 490.155G |    510x |   1.023 ms |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA GeForce RTX 5070 Ti

|   Input    |        Method        | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Rel Err | Verdict |
|------------|----------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|-------------|---------|
|     Smooth |  Native_FP64_ZStream | 452984832 |    426x |   1.663 ms | 0.55% |   1.642 ms | 0.15% | 275.801G | 165.368 GB/s | 18.45% |    426x |   1.640 ms |    0.00e+00 |    PASS |
| MixedScale |  Native_FP64_ZStream | 452984832 |    320x |   1.664 ms | 0.43% |   1.642 ms | 0.14% | 275.823G | 165.381 GB/s | 18.46% |    320x |   1.640 ms |    0.00e+00 |    PASS |
|     Smooth |        uFP64_ZStream | 452984832 |    348x |   2.467 ms | 0.31% |   2.448 ms | 0.13% | 185.076G | 110.970 GB/s | 12.38% |    348x |   2.446 ms |    0.00e+00 |    PASS |
| MixedScale |        uFP64_ZStream | 452984832 |    394x |   2.468 ms | 0.67% |   2.448 ms | 0.12% | 185.077G | 110.970 GB/s | 12.38% |    394x |   2.446 ms |    0.00e+00 |    PASS |
|     Smooth | CCCL_fp64emu_unp_mid | 452984832 |    398x |   1.873 ms | 0.19% |   1.855 ms | 0.12% | 244.220G | 146.432 GB/s | 16.34% |    398x |   1.850 ms |    3.89e-16 |    PASS |
| MixedScale | CCCL_fp64emu_unp_mid | 452984832 |    362x |   1.874 ms | 0.44% |   1.855 ms | 0.11% | 244.227G | 146.436 GB/s | 16.34% |    362x |   1.851 ms |    6.29e-16 |    PASS |
|     Smooth |    BFP64_ZStream_58b | 452984832 |    564x | 542.160 us | 0.66% | 524.529 us | 0.28% | 863.603G | 517.809 GB/s | 57.79% |    987x | 513.888 us |    1.67e-15 |    PASS |
| MixedScale |    BFP64_ZStream_58b | 452984832 |    482x |   1.090 ms | 3.44% |   1.072 ms | 3.49% | 422.432G | 253.287 GB/s | 28.27% |    503x |   1.067 ms |    1.67e-15 |    PASS |
|     Smooth |       BFP64_DualPipe | 452984832 |    436x | 527.347 us | 2.35% | 509.285 us | 0.26% | 889.453G | 533.308 GB/s | 59.52% |   1016x | 500.759 us |    1.67e-15 |    PASS |
| MixedScale |       BFP64_DualPipe | 452984832 |    556x |   1.240 ms | 4.00% |   1.221 ms | 4.01% | 370.853G | 222.360 GB/s | 24.82% |    556x |   1.220 ms |    1.67e-15 |    PASS |
|     Smooth |      TC_FP64_ZStream | 452984832 |    384x | 644.455 us | 0.90% | 627.024 us | 0.26% | 722.436G | 433.167 GB/s | 48.34% |    824x | 621.914 us |    9.09e-16 |    PASS |

## bench_nbody

### [0] NVIDIA GeForce RTX 5070 Ti

|     Input      |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise | Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Verdict |
|----------------|----------------------|--------------|---------|-----------|-------|-----------|-------|---------|---------|-----------|----------------|---------|
|        Uniform |    Native_FP64_Tiled |    268435456 |    336x | 16.824 ms | 0.08% | 16.782 ms | 0.06% | 15.995G |    336x | 16.780 ms |       9.51e+01 |    PASS |
| Outliers_10pct |    Native_FP64_Tiled |    268435456 |    344x | 16.820 ms | 0.06% | 16.783 ms | 0.02% | 15.995G |    344x | 16.780 ms |       9.52e+01 |    PASS |
|        Uniform |    Native_FP64_Cubic |    268435456 |    328x | 14.595 ms | 0.17% | 14.556 ms | 0.09% | 18.442G |    328x | 14.550 ms |       7.14e+00 |    PASS |
| Outliers_10pct |    Native_FP64_Cubic |    268435456 |    338x | 14.590 ms | 0.10% | 14.554 ms | 0.09% | 18.444G |    338x | 14.551 ms |       1.03e+01 |    PASS |
|        Uniform |         uFP64_SplitK |    268435456 |    414x | 11.623 ms | 0.12% | 11.587 ms | 0.09% | 23.166G |    414x | 11.582 ms |       7.14e+00 |    PASS |
| Outliers_10pct |         uFP64_SplitK |    268435456 |    386x | 11.624 ms | 0.14% | 11.587 ms | 0.10% | 23.166G |    386x | 11.583 ms |       1.03e+01 |    PASS |
|        Uniform |   DF64_Opt_48b_Tiled |    268435456 |    408x |  2.971 ms | 0.91% |  2.944 ms | 0.10% | 91.179G |    408x |  2.941 ms |       1.97e+05 |    FAIL |
| Outliers_10pct |   DF64_Opt_48b_Tiled |    268435456 |    360x |  2.965 ms | 0.19% |  2.944 ms | 0.09% | 91.180G |    360x |  2.941 ms |       2.38e+05 |    FAIL |
|        Uniform |     CCCL_fp32mp2_mid |    268435456 |    344x |  3.346 ms | 0.22% |  3.322 ms | 0.08% | 80.805G |    344x |  3.318 ms |       2.13e+03 |    FAIL |
| Outliers_10pct |     CCCL_fp32mp2_mid |    268435456 |    314x |  3.341 ms | 0.13% |  3.322 ms | 0.08% | 80.807G |    314x |  3.319 ms |       2.01e+03 |    FAIL |
|        Uniform | CCCL_fp64emu_unp_mid |    268435456 |    406x | 22.699 ms | 0.05% | 22.661 ms | 0.02% | 11.846G |    406x | 22.659 ms |       1.59e+01 |    PASS |
| Outliers_10pct | CCCL_fp64emu_unp_mid |    268435456 |    398x | 22.690 ms | 0.07% | 22.662 ms | 0.05% | 11.845G |    398x | 22.658 ms |       1.90e+01 |    PASS |
|        Uniform |      BFP64_Cubic_58b |    268435456 |    410x |  2.815 ms | 0.16% |  2.796 ms | 0.12% | 96.009G |    410x |  2.792 ms |       8.58e+00 |    PASS |
| Outliers_10pct |      BFP64_Cubic_58b |    268435456 |    682x |  5.192 ms | 1.50% |  5.169 ms | 1.47% | 51.933G |    682x |  5.157 ms |       8.43e+00 |    PASS |
|        Uniform |       BFP64_DualPipe |    268435456 |    320x |  2.989 ms | 0.11% |  2.969 ms | 0.09% | 90.405G |    320x |  2.966 ms |       8.87e+00 |    PASS |
| Outliers_10pct |       BFP64_DualPipe |    268435456 |    568x |  5.274 ms | 1.00% |  5.246 ms | 0.99% | 51.166G |    568x |  5.243 ms |       8.88e+00 |    PASS |

## bench_fir64

### [0] NVIDIA GeForce RTX 5070 Ti

|   Input    |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Rel Err | Verdict |
|------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|-------------|---------|
|     Smooth |          Native_FP64 | 1073741824 |    400x |   3.838 ms | 0.16% |   3.816 ms | 0.04% | 281.394G |  70.349 GB/s |  7.85% |    400x |   3.813 ms |    0.00e+00 |    PASS |
| MixedScale |          Native_FP64 | 1073741824 |    304x |   3.838 ms | 0.19% |   3.816 ms | 0.04% | 281.394G |  70.349 GB/s |  7.85% |    304x |   3.814 ms |    0.00e+00 |    PASS |
|     Smooth |                uFP64 | 1073741824 |    436x |   5.095 ms | 0.23% |   5.073 ms | 0.19% | 211.639G |  52.910 GB/s |  5.90% |    436x |   5.069 ms |    0.00e+00 |    PASS |
| MixedScale |                uFP64 | 1073741824 |    368x |   5.092 ms | 0.10% |   5.072 ms | 0.05% | 211.683G |  52.921 GB/s |  5.91% |    368x |   5.069 ms |    0.00e+00 |    PASS |
|     Smooth |     TF72_Kouya26_72b | 1073741824 |    295x |  50.780 ms | 0.05% |  50.739 ms | 0.04% |  21.162G |   5.290 GB/s |  0.59% |    295x |  50.736 ms |    8.88e-16 |    PASS |
| MixedScale |     TF72_Kouya26_72b | 1073741824 |    295x |  50.813 ms | 0.04% |  50.772 ms | 0.04% |  21.148G |   5.287 GB/s |  0.59% |    295x |  50.776 ms |    1.71e-15 |    PASS |
|     Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    420x |   4.132 ms | 0.08% |   4.113 ms | 0.05% | 261.034G |  65.259 GB/s |  7.28% |    420x |   4.110 ms |    8.88e-16 |    PASS |
| MixedScale | CCCL_fp64emu_unp_mid | 1073741824 |    420x |   4.133 ms | 0.26% |   4.114 ms | 0.25% | 261.018G |  65.255 GB/s |  7.28% |    420x |   4.110 ms |    1.71e-15 |    PASS |
|     Smooth |            BFP64_58b | 1073741824 |    448x | 748.028 us | 0.70% | 729.714 us | 0.24% |   1.471T | 367.865 GB/s | 41.05% |    712x | 724.076 us |    1.11e-15 |    PASS |
| MixedScale |            BFP64_58b | 1073741824 |    418x |   1.354 ms | 1.01% |   1.337 ms | 1.01% | 803.345G | 200.837 GB/s | 22.41% |    418x |   1.336 ms |    1.11e-15 |    PASS |
|     Smooth |       TC_FP64_MMA_S8 | 1073741824 |    308x | 521.069 us | 0.34% | 504.825 us | 0.22% |   2.127T | 531.740 GB/s | 59.34% |   1030x | 496.414 us |    8.88e-16 |    PASS |
|     Smooth |        Ozaki2_CRT_S8 | 1073741824 |    300x | 534.072 us | 0.37% | 517.714 us | 0.24% |   2.074T | 518.503 GB/s | 57.86% |    995x | 524.576 us |    8.88e-16 |    PASS |
|     Smooth |      DualPipe_TC_Nat | 1073741824 |    308x | 510.170 us | 0.34% | 493.987 us | 0.26% |   2.174T | 543.407 GB/s | 60.64% |   1054x | 487.523 us |    8.88e-16 |    PASS |
