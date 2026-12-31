# Devices

## [0] `NVIDIA GeForce RTX 4090`
* SM Version: 890 (PTX Version: 890)
* Number of SMs: 128
* SM Default Clock Rate: 2535 MHz
* Global Memory: 23726 MiB Free / 24125 MiB Total
* Global Memory Bus Peak: 1008 GB/sec (384-bit DDR @10501MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 73728 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 32.701373ms GPU, 32.728310ms CPU, 14.98s total GPU, 15.03s total wall, 458x 
Pass: Batch: 32.702766ms GPU, 14.98s total GPU, 14.98s total wall, 458x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 12.394846ms GPU, 12.420179ms CPU, 5.68s total GPU, 5.73s total wall, 458x 
Pass: Batch: 12.392363ms GPU, 5.68s total GPU, 5.68s total wall, 458x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 129.893027ms GPU, 129.924141ms CPU, 15.07s total GPU, 15.08s total wall, 116x 
Pass: Batch: 129.882478ms GPU, 15.07s total GPU, 15.07s total wall, 116x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 49.071697ms GPU, 49.099273ms CPU, 15.02s total GPU, 15.05s total wall, 306x 
Pass: Batch: 49.070140ms GPU, 15.02s total GPU, 15.02s total wall, 306x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 59.980325ms GPU, 60.008923ms CPU, 15.00s total GPU, 15.02s total wall, 250x 
Pass: Batch: 60.109301ms GPU, 15.03s total GPU, 15.03s total wall, 250x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 22.458550ms GPU, 22.485588ms CPU, 9.70s total GPU, 9.75s total wall, 432x 
Pass: Batch: 22.453568ms GPU, 9.70s total GPU, 9.70s total wall, 432x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 130.165962ms GPU, 130.195569ms CPU, 15.10s total GPU, 15.11s total wall, 116x 
Pass: Batch: 130.142453ms GPU, 15.10s total GPU, 15.10s total wall, 116x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 46.454745ms GPU, 46.481979ms CPU, 15.00s total GPU, 15.04s total wall, 323x 
Pass: Batch: 46.437149ms GPU, 15.00s total GPU, 15.00s total wall, 323x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 60.341505ms GPU, 60.369487ms CPU, 15.03s total GPU, 15.05s total wall, 249x 
Pass: Batch: 60.267684ms GPU, 15.01s total GPU, 15.01s total wall, 249x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 22.101077ms GPU, 22.127727ms CPU, 7.78s total GPU, 7.82s total wall, 352x 
Pass: Batch: 22.094176ms GPU, 7.78s total GPU, 7.78s total wall, 352x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 130.280397ms GPU, 130.310716ms CPU, 15.11s total GPU, 15.12s total wall, 116x 
Pass: Batch: 130.247575ms GPU, 15.11s total GPU, 15.11s total wall, 116x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 46.100337ms GPU, 46.128725ms CPU, 14.98s total GPU, 15.02s total wall, 325x 
Pass: Batch: 46.094931ms GPU, 14.98s total GPU, 14.98s total wall, 325x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 32.795768ms GPU, 32.821221ms CPU, 14.95s total GPU, 15.00s total wall, 456x 
Pass: Batch: 32.755456ms GPU, 14.94s total GPU, 14.94s total wall, 456x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 12.395948ms GPU, 12.420118ms CPU, 6.64s total GPU, 6.70s total wall, 536x 
Pass: Batch: 12.393531ms GPU, 6.64s total GPU, 6.64s total wall, 536x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 100.516645ms GPU, 100.549158ms CPU, 15.08s total GPU, 15.09s total wall, 150x 
Pass: Batch: 100.562432ms GPU, 15.08s total GPU, 15.08s total wall, 150x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 25.403675ms GPU, 25.432084ms CPU, 12.30s total GPU, 12.35s total wall, 484x 
Pass: Batch: 25.412380ms GPU, 12.30s total GPU, 12.30s total wall, 484x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 163.931756ms GPU, 163.961424ms CPU, 15.08s total GPU, 15.09s total wall, 92x 
Pass: Batch: 163.926255ms GPU, 15.08s total GPU, 15.08s total wall, 92x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 59.943691ms GPU, 59.971473ms CPU, 14.99s total GPU, 15.01s total wall, 250x 
Pass: Batch: 59.941856ms GPU, 14.99s total GPU, 14.99s total wall, 250x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 366.749732ms GPU, 366.783419ms CPU, 15.04s total GPU, 15.04s total wall, 41x 
Pass: Batch: 368.503111ms GPU, 15.11s total GPU, 15.11s total wall, 41x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 91.970486ms GPU, 91.999572ms CPU, 14.99s total GPU, 15.01s total wall, 163x 
Pass: Batch: 92.027675ms GPU, 15.00s total GPU, 15.00s total wall, 163x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 304.169720ms GPU, 304.202689ms CPU, 15.21s total GPU, 15.21s total wall, 50x 
Pass: Batch: 303.952922ms GPU, 15.20s total GPU, 15.20s total wall, 50x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 105.890114ms GPU, 105.923692ms CPU, 15.04s total GPU, 15.05s total wall, 142x 
Pass: Batch: 105.841026ms GPU, 15.03s total GPU, 15.03s total wall, 142x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 615.079641ms GPU, 615.121063ms CPU, 15.38s total GPU, 15.38s total wall, 25x 
Pass: Batch: 615.059807ms GPU, 15.38s total GPU, 15.38s total wall, 25x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 209.728410ms GPU, 209.761089ms CPU, 15.10s total GPU, 15.11s total wall, 72x 
Pass: Batch: 209.521029ms GPU, 15.09s total GPU, 15.09s total wall, 72x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 48.146552ms GPU, 48.173381ms CPU, 14.97s total GPU, 15.01s total wall, 311x 
Pass: Batch: 48.128054ms GPU, 14.97s total GPU, 14.97s total wall, 311x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 13.838091ms GPU, 13.863509ms CPU, 6.28s total GPU, 6.33s total wall, 454x 
Pass: Batch: 13.833919ms GPU, 6.28s total GPU, 6.28s total wall, 454x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 105.594079ms GPU, 105.624487ms CPU, 14.99s total GPU, 15.01s total wall, 142x 
Pass: Batch: 105.580170ms GPU, 14.99s total GPU, 14.99s total wall, 142x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 32.617413ms GPU, 32.643909ms CPU, 14.97s total GPU, 15.02s total wall, 459x 
Pass: Batch: 32.619280ms GPU, 14.97s total GPU, 14.97s total wall, 459x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 10.931204ms GPU, 10.955987ms CPU, 6.30s total GPU, 6.36s total wall, 576x 
Pass: Batch: 10.931812ms GPU, 6.30s total GPU, 6.30s total wall, 576x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 4.705252ms GPU, 4.730324ms CPU, 2.61s total GPU, 2.67s total wall, 554x 
Pass: Batch: 4.704924ms GPU, 2.61s total GPU, 2.61s total wall, 554x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 29.497023ms GPU, 29.522530ms CPU, 14.95s total GPU, 15.00s total wall, 507x 
Pass: Batch: 29.529113ms GPU, 14.97s total GPU, 14.97s total wall, 507x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 10.463068ms GPU, 10.488563ms CPU, 6.78s total GPU, 6.85s total wall, 648x 
Pass: Batch: 10.472477ms GPU, 6.79s total GPU, 6.79s total wall, 648x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.202843ms GPU, 8.228376ms CPU, 3.18s total GPU, 3.22s total wall, 388x 
Pass: Batch: 8.196956ms GPU, 3.18s total GPU, 3.18s total wall, 388x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.581062ms GPU, 3.606002ms CPU, 1.10s total GPU, 1.13s total wall, 306x 
Pass: Batch: 3.578877ms GPU, 1.10s total GPU, 1.10s total wall, 306x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 22.254611ms GPU, 22.280875ms CPU, 14.93s total GPU, 15.00s total wall, 671x 
Pass: Batch: 22.269921ms GPU, 14.94s total GPU, 14.94s total wall, 671x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.864495ms GPU, 7.891242ms CPU, 3.66s total GPU, 3.72s total wall, 466x 
Pass: Batch: 7.881594ms GPU, 3.67s total GPU, 3.67s total wall, 466x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 130.712353ms GPU, 130.740825ms CPU, 15.03s total GPU, 15.04s total wall, 115x 
Pass: Batch: 130.649134ms GPU, 15.02s total GPU, 15.02s total wall, 115x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 49.260317ms GPU, 49.287867ms CPU, 14.98s total GPU, 15.01s total wall, 304x 
Pass: Batch: 49.222262ms GPU, 14.96s total GPU, 14.96s total wall, 304x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 304.526949ms GPU, 304.561384ms CPU, 15.23s total GPU, 15.23s total wall, 50x 
Pass: Batch: 304.534068ms GPU, 15.23s total GPU, 15.23s total wall, 50x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 112.857819ms GPU, 112.886261ms CPU, 15.01s total GPU, 15.02s total wall, 133x 
Pass: Batch: 112.937314ms GPU, 15.02s total GPU, 15.02s total wall, 133x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 59.598695ms GPU, 59.626799ms CPU, 15.02s total GPU, 15.05s total wall, 252x 
Pass: Batch: 59.599292ms GPU, 15.02s total GPU, 15.02s total wall, 252x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 20.776599ms GPU, 20.803980ms CPU, 10.72s total GPU, 10.78s total wall, 516x 
Pass: Batch: 20.774042ms GPU, 10.72s total GPU, 10.72s total wall, 516x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 177.904477ms GPU, 177.935173ms CPU, 15.12s total GPU, 15.13s total wall, 85x 
Pass: Batch: 177.823463ms GPU, 15.11s total GPU, 15.12s total wall, 85x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 43.121141ms GPU, 43.147040ms CPU, 15.01s total GPU, 15.04s total wall, 348x 
Pass: Batch: 43.114983ms GPU, 15.00s total GPU, 15.00s total wall, 348x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 69.316266ms GPU, 69.344211ms CPU, 15.04s total GPU, 15.06s total wall, 217x 
Pass: Batch: 69.281532ms GPU, 15.03s total GPU, 15.03s total wall, 217x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 24.930177ms GPU, 24.956415ms CPU, 9.92s total GPU, 9.96s total wall, 398x 
Pass: Batch: 24.916232ms GPU, 9.92s total GPU, 9.92s total wall, 398x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 219.496823ms GPU, 219.527330ms CPU, 15.15s total GPU, 15.15s total wall, 69x 
Pass: Batch: 219.506180ms GPU, 15.15s total GPU, 15.15s total wall, 69x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 56.698454ms GPU, 56.725177ms CPU, 15.03s total GPU, 15.05s total wall, 265x 
Pass: Batch: 56.704893ms GPU, 15.03s total GPU, 15.03s total wall, 265x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA GeForce RTX 4090

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 |           Native_FP64 | 16384 |    458x |  32.728 ms | 0.05% |  32.701 ms | 0.05% | 501.019K |    458x |  32.703 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    458x |  12.420 ms | 0.06% |  12.395 ms | 0.05% |   1.322M |    458x |  12.392 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |    116x | 129.924 ms | 0.04% | 129.893 ms | 0.04% | 504.538K |    116x | 129.882 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    306x |  49.099 ms | 0.02% |  49.072 ms | 0.01% |   1.336M |    306x |  49.070 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 16384 |                 uFP64 | 16384 |    250x |  60.009 ms | 0.17% |  59.980 ms | 0.17% | 273.156K |    250x |  60.109 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    432x |  22.486 ms | 0.03% |  22.459 ms | 0.01% | 729.522K |    432x |  22.454 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |    116x | 130.196 ms | 0.11% | 130.166 ms | 0.11% | 503.480K |    116x | 130.142 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    323x |  46.482 ms | 0.40% |  46.455 ms | 0.40% |   1.411M |    323x |  46.437 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |          uFP64_native | 16384 |    249x |  60.369 ms | 0.02% |  60.342 ms | 0.02% | 271.521K |    249x |  60.268 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    352x |  22.128 ms | 0.03% |  22.101 ms | 0.01% | 741.321K |    352x |  22.094 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |    116x | 130.311 ms | 0.11% | 130.280 ms | 0.11% | 503.038K |    116x | 130.248 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    325x |  46.129 ms | 0.25% |  46.100 ms | 0.25% |   1.422M |    325x |  46.095 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    456x |  32.821 ms | 0.07% |  32.796 ms | 0.06% | 499.577K |    456x |  32.755 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    536x |  12.420 ms | 0.06% |  12.396 ms | 0.05% |   1.322M |    536x |  12.394 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    150x | 100.549 ms | 0.09% | 100.517 ms | 0.09% | 651.992K |    150x | 100.562 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  75.0% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    484x |  25.432 ms | 0.13% |  25.404 ms | 0.13% |   2.580M |    484x |  25.412 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |             SoftFloat | 16384 |     92x | 163.961 ms | 0.01% | 163.932 ms | 0.01% |  99.944K |     92x | 163.926 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    250x |  59.971 ms | 0.01% |  59.944 ms | 0.00% | 273.323K |    250x |  59.942 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     41x | 366.783 ms | 0.07% | 366.750 ms | 0.07% | 178.694K |     41x | 368.503 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |    163x |  92.000 ms | 0.08% |  91.970 ms | 0.08% | 712.576K |    163x |  92.028 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     50x | 304.203 ms | 0.40% | 304.170 ms | 0.40% |  53.865K |     50x | 303.953 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    142x | 105.924 ms | 0.01% | 105.890 ms | 0.00% | 154.726K |    142x | 105.841 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |     25x | 615.121 ms | 0.54% | 615.080 ms | 0.54% | 106.549K |     25x | 615.060 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     72x | 209.761 ms | 0.69% | 209.728 ms | 0.69% | 312.480K |     72x | 209.521 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    311x |  48.173 ms | 0.01% |  48.147 ms | 0.01% | 340.294K |    311x |  48.128 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    454x |  13.864 ms | 0.06% |  13.838 ms | 0.04% |   1.184M |    454x |  13.834 ms | 16384/16384 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |    142x | 105.624 ms | 0.04% | 105.594 ms | 0.04% | 620.641K |    142x | 105.580 ms | 65536/65536 |      993.0 |    1.44e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    459x |  32.644 ms | 0.11% |  32.617 ms | 0.11% |   2.009M |    459x |  32.619 ms | 65536/65536 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    576x |  10.956 ms | 0.15% |  10.931 ms | 0.15% |   1.499M |    576x |  10.932 ms |  8413/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    554x |   4.730 ms | 0.22% |   4.705 ms | 0.18% |   3.482M |    554x |   4.705 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    507x |  29.523 ms | 0.93% |  29.497 ms | 0.93% |   2.222M |    507x |  29.529 ms | 33718/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    648x |  10.489 ms | 0.28% |  10.463 ms | 0.28% |   6.264M |    648x |  10.472 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    388x |   8.228 ms | 0.35% |   8.203 ms | 0.35% |   1.997M |    388x |   8.197 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.79e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    306x |   3.606 ms | 0.17% |   3.581 ms | 0.07% |   4.575M |    306x |   3.579 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    671x |  22.281 ms | 1.01% |  22.255 ms | 1.01% |   2.945M |    671x |  22.270 ms | 65536/65536 |      967.5 |    6.10e+12 |    6.37e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    466x |   7.891 ms | 0.42% |   7.864 ms | 0.41% |   8.333M |    466x |   7.882 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    115x | 130.741 ms | 0.11% | 130.712 ms | 0.11% | 125.344K |    115x | 130.649 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    304x |  49.288 ms | 0.06% |  49.260 ms | 0.06% | 332.600K |    304x |  49.222 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     50x | 304.561 ms | 0.91% | 304.527 ms | 0.91% | 215.206K |     50x | 304.534 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    133x | 112.886 ms | 0.39% | 112.858 ms | 0.39% | 580.695K |    133x | 112.937 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    252x |  59.627 ms | 0.01% |  59.599 ms | 0.01% | 274.905K |    252x |  59.599 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    516x |  20.804 ms | 0.04% |  20.777 ms | 0.01% | 788.580K |    516x |  20.774 ms | 16384/16384 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |     85x | 177.935 ms | 0.53% | 177.904 ms | 0.53% | 368.377K |     85x | 177.823 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    348x |  43.147 ms | 0.22% |  43.121 ms | 0.22% |   1.520M |    348x |  43.115 ms | 65536/65536 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    217x |  69.344 ms | 0.02% |  69.316 ms | 0.02% | 236.366K |    217x |  69.282 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    398x |  24.956 ms | 0.03% |  24.930 ms | 0.01% | 657.195K |    398x |  24.916 ms | 16384/16384 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |     69x | 219.527 ms | 0.11% | 219.497 ms | 0.11% | 298.574K |     69x | 219.506 ms | 65536/65536 |      992.8 |    7.13e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    265x |  56.725 ms | 0.31% |  56.698 ms | 0.31% |   1.156M |    265x |  56.705 ms | 65536/65536 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
