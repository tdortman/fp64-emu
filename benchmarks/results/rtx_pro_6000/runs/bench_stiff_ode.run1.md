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
Run:  [1/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 30.074753ms GPU, 30.089713ms CPU, 13.35s total GPU, 13.40s total wall, 444x 
Pass: Batch: 30.058190ms GPU, 13.35s total GPU, 13.35s total wall, 444x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 11.504309ms GPU, 11.519093ms CPU, 4.81s total GPU, 4.85s total wall, 418x 
Pass: Batch: 11.502487ms GPU, 4.81s total GPU, 4.81s total wall, 418x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 103.019407ms GPU, 103.035456ms CPU, 15.04s total GPU, 15.06s total wall, 146x 
Pass: Batch: 103.001395ms GPU, 15.04s total GPU, 15.04s total wall, 146x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 38.620999ms GPU, 38.637693ms CPU, 14.29s total GPU, 14.33s total wall, 370x 
Pass: Batch: 38.616451ms GPU, 14.29s total GPU, 14.29s total wall, 370x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 62.724005ms GPU, 62.741478ms CPU, 14.99s total GPU, 15.02s total wall, 239x 
Pass: Batch: 62.690962ms GPU, 14.98s total GPU, 14.98s total wall, 239x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 22.752432ms GPU, 22.768915ms CPU, 7.19s total GPU, 7.22s total wall, 316x 
Pass: Batch: 22.728658ms GPU, 7.18s total GPU, 7.18s total wall, 316x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 130.634245ms GPU, 130.651629ms CPU, 15.02s total GPU, 15.03s total wall, 115x 
Pass: Batch: 130.644300ms GPU, 15.02s total GPU, 15.02s total wall, 115x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 27.887517ms GPU, 27.903789ms CPU, 14.95s total GPU, 15.00s total wall, 536x 
Pass: Batch: 27.870903ms GPU, 14.94s total GPU, 14.94s total wall, 536x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 63.061812ms GPU, 63.078576ms CPU, 15.01s total GPU, 15.03s total wall, 238x 
Pass: Batch: 63.026672ms GPU, 15.00s total GPU, 15.00s total wall, 238x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 23.533901ms GPU, 23.550233ms CPU, 10.64s total GPU, 10.68s total wall, 452x 
Pass: Batch: 23.512630ms GPU, 10.63s total GPU, 10.63s total wall, 452x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 131.145006ms GPU, 131.162541ms CPU, 15.08s total GPU, 15.09s total wall, 115x 
Pass: Batch: 131.108319ms GPU, 15.08s total GPU, 15.08s total wall, 115x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 27.940237ms GPU, 27.956512ms CPU, 14.95s total GPU, 15.00s total wall, 535x 
Pass: Batch: 27.924098ms GPU, 14.94s total GPU, 14.94s total wall, 535x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 30.063818ms GPU, 30.080012ms CPU, 14.97s total GPU, 15.02s total wall, 498x 
Pass: Batch: 30.054340ms GPU, 14.97s total GPU, 14.97s total wall, 498x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 11.507412ms GPU, 11.523408ms CPU, 4.70s total GPU, 4.74s total wall, 408x 
Pass: Batch: 11.504440ms GPU, 4.69s total GPU, 4.69s total wall, 408x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 78.716517ms GPU, 78.735849ms CPU, 15.03s total GPU, 15.05s total wall, 191x 
Pass: Batch: 78.749467ms GPU, 15.04s total GPU, 15.04s total wall, 191x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 46.255850ms GPU, 46.273330ms CPU, 14.99s total GPU, 15.02s total wall, 324x 
Pass: Batch: 46.204758ms GPU, 14.97s total GPU, 14.97s total wall, 324x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 197.149823ms GPU, 197.167523ms CPU, 15.18s total GPU, 15.19s total wall, 77x 
Pass: Batch: 197.133694ms GPU, 15.18s total GPU, 15.18s total wall, 77x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 70.791943ms GPU, 70.808438ms CPU, 15.01s total GPU, 15.03s total wall, 212x 
Pass: Batch: 70.792684ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 261.895273ms GPU, 261.912736ms CPU, 15.19s total GPU, 15.20s total wall, 58x 
Pass: Batch: 261.914928ms GPU, 15.19s total GPU, 15.19s total wall, 58x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 93.902897ms GPU, 93.920030ms CPU, 15.02s total GPU, 15.04s total wall, 160x 
Pass: Batch: 93.893793ms GPU, 15.02s total GPU, 15.02s total wall, 160x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 313.366444ms GPU, 313.385665ms CPU, 15.04s total GPU, 15.05s total wall, 48x 
Pass: Batch: 313.918054ms GPU, 15.07s total GPU, 15.07s total wall, 48x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 107.757837ms GPU, 107.775649ms CPU, 15.09s total GPU, 15.10s total wall, 140x 
Pass: Batch: 107.671611ms GPU, 15.07s total GPU, 15.07s total wall, 140x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 605.760056ms GPU, 605.780119ms CPU, 15.14s total GPU, 15.15s total wall, 25x 
Pass: Batch: 610.935605ms GPU, 15.27s total GPU, 15.27s total wall, 25x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 213.637841ms GPU, 213.654652ms CPU, 15.17s total GPU, 15.18s total wall, 71x 
Pass: Batch: 213.542950ms GPU, 15.16s total GPU, 15.16s total wall, 71x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 43.165681ms GPU, 43.182018ms CPU, 14.98s total GPU, 15.01s total wall, 347x 
Pass: Batch: 43.149425ms GPU, 14.97s total GPU, 14.97s total wall, 347x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 14.527267ms GPU, 14.543238ms CPU, 6.22s total GPU, 6.26s total wall, 428x 
Pass: Batch: 14.523627ms GPU, 6.22s total GPU, 6.22s total wall, 428x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 92.627402ms GPU, 92.644428ms CPU, 15.01s total GPU, 15.02s total wall, 162x 
Pass: Batch: 92.612678ms GPU, 15.00s total GPU, 15.00s total wall, 162x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 19.015113ms GPU, 19.031049ms CPU, 8.94s total GPU, 8.99s total wall, 470x 
Pass: Batch: 19.011682ms GPU, 8.94s total GPU, 8.94s total wall, 470x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 12.345678ms GPU, 12.361784ms CPU, 5.21s total GPU, 5.25s total wall, 422x 
Pass: Batch: 12.342121ms GPU, 5.21s total GPU, 5.21s total wall, 422x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 5.691086ms GPU, 5.707000ms CPU, 2.88s total GPU, 2.93s total wall, 506x 
Pass: Batch: 5.666421ms GPU, 2.87s total GPU, 2.87s total wall, 506x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 20.920373ms GPU, 20.936431ms CPU, 11.05s total GPU, 11.10s total wall, 528x 
Pass: Batch: 20.918946ms GPU, 11.05s total GPU, 11.05s total wall, 528x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 8.859177ms GPU, 8.875068ms CPU, 3.54s total GPU, 3.58s total wall, 400x 
Pass: Batch: 8.856614ms GPU, 3.54s total GPU, 3.54s total wall, 400x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 10.166517ms GPU, 10.182363ms CPU, 3.05s total GPU, 3.08s total wall, 300x 
Pass: Batch: 10.162972ms GPU, 3.05s total GPU, 3.05s total wall, 300x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.797701ms GPU, 4.813727ms CPU, 1.72s total GPU, 1.76s total wall, 358x 
Pass: Batch: 4.794090ms GPU, 1.72s total GPU, 1.72s total wall, 358x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 16.603193ms GPU, 16.619265ms CPU, 5.21s total GPU, 5.25s total wall, 314x 
Pass: Batch: 16.600466ms GPU, 5.21s total GPU, 5.21s total wall, 314x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 6.909905ms GPU, 6.925770ms CPU, 2.99s total GPU, 3.03s total wall, 432x 
Pass: Batch: 6.907060ms GPU, 2.98s total GPU, 2.98s total wall, 432x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 126.353254ms GPU, 126.369976ms CPU, 15.04s total GPU, 15.05s total wall, 119x 
Pass: Batch: 126.133029ms GPU, 15.01s total GPU, 15.01s total wall, 119x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 43.987779ms GPU, 44.003968ms CPU, 15.00s total GPU, 15.04s total wall, 341x 
Pass: Batch: 43.936233ms GPU, 14.98s total GPU, 14.98s total wall, 341x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 279.011690ms GPU, 279.029099ms CPU, 15.07s total GPU, 15.07s total wall, 54x 
Pass: Batch: 278.932484ms GPU, 15.06s total GPU, 15.06s total wall, 54x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 99.468211ms GPU, 99.484902ms CPU, 15.02s total GPU, 15.04s total wall, 151x 
Pass: Batch: 99.264645ms GPU, 14.99s total GPU, 14.99s total wall, 151x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 53.310542ms GPU, 53.327382ms CPU, 14.98s total GPU, 15.01s total wall, 281x 
Pass: Batch: 53.277486ms GPU, 14.97s total GPU, 14.97s total wall, 281x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 21.527450ms GPU, 21.543758ms CPU, 8.57s total GPU, 8.61s total wall, 398x 
Pass: Batch: 21.512395ms GPU, 8.56s total GPU, 8.56s total wall, 398x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 115.878069ms GPU, 115.895325ms CPU, 15.06s total GPU, 15.08s total wall, 130x 
Pass: Batch: 115.822772ms GPU, 15.06s total GPU, 15.06s total wall, 130x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 43.034429ms GPU, 43.051288ms CPU, 14.98s total GPU, 15.01s total wall, 348x 
Pass: Batch: 43.014400ms GPU, 14.97s total GPU, 14.97s total wall, 348x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 64.832173ms GPU, 64.848699ms CPU, 14.98s total GPU, 15.00s total wall, 231x 
Pass: Batch: 64.822221ms GPU, 14.97s total GPU, 14.97s total wall, 231x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 25.488065ms GPU, 25.503951ms CPU, 8.00s total GPU, 8.04s total wall, 314x 
Pass: Batch: 25.484197ms GPU, 8.00s total GPU, 8.00s total wall, 314x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 148.366170ms GPU, 148.383465ms CPU, 15.13s total GPU, 15.14s total wall, 102x 
Pass: Batch: 148.356800ms GPU, 15.13s total GPU, 15.13s total wall, 102x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 56.748191ms GPU, 56.764350ms CPU, 14.98s total GPU, 15.01s total wall, 264x 
Pass: Batch: 56.807709ms GPU, 15.00s total GPU, 15.00s total wall, 264x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 |           Native_FP64 | 16384 |    444x |  30.090 ms | 0.16% |  30.075 ms | 0.16% | 544.776K |    444x |  30.058 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    418x |  11.519 ms | 0.03% |  11.504 ms | 0.03% |   1.424M |    418x |  11.502 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |    146x | 103.035 ms | 0.01% | 103.019 ms | 0.01% | 636.152K |    146x | 103.001 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    370x |  38.638 ms | 0.01% |  38.621 ms | 0.01% |   1.697M |    370x |  38.616 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 16384 |                 uFP64 | 16384 |    239x |  62.741 ms | 0.01% |  62.724 ms | 0.01% | 261.208K |    239x |  62.691 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    316x |  22.769 ms | 0.01% |  22.752 ms | 0.01% | 720.099K |    316x |  22.729 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |    115x | 130.652 ms | 0.40% | 130.634 ms | 0.40% | 501.676K |    115x | 130.644 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    536x |  27.904 ms | 0.15% |  27.888 ms | 0.15% |   2.350M |    536x |  27.871 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |          uFP64_native | 16384 |    238x |  63.079 ms | 0.01% |  63.062 ms | 0.01% | 259.809K |    238x |  63.027 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    452x |  23.550 ms | 0.01% |  23.534 ms | 0.01% | 696.187K |    452x |  23.513 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |    115x | 131.163 ms | 0.22% | 131.145 ms | 0.22% | 499.722K |    115x | 131.108 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    535x |  27.957 ms | 0.17% |  27.940 ms | 0.17% |   2.346M |    535x |  27.924 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    498x |  30.080 ms | 0.05% |  30.064 ms | 0.05% | 544.974K |    498x |  30.054 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    408x |  11.523 ms | 0.01% |  11.507 ms | 0.01% |   1.424M |    408x |  11.504 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    191x |  78.736 ms | 0.04% |  78.717 ms | 0.04% | 832.557K |    191x |  78.749 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  63.3% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    324x |  46.273 ms | 0.57% |  46.256 ms | 0.57% |   1.417M |    324x |  46.205 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |             SoftFloat | 16384 |     77x | 197.168 ms | 0.01% | 197.150 ms | 0.01% |  83.104K |     77x | 197.134 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    212x |  70.808 ms | 0.01% |  70.792 ms | 0.01% | 231.439K |    212x |  70.793 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     58x | 261.913 ms | 0.02% | 261.895 ms | 0.02% | 250.237K |     58x | 261.915 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |    160x |  93.920 ms | 0.02% |  93.903 ms | 0.02% | 697.912K |    160x |  93.894 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     48x | 313.386 ms | 0.33% | 313.366 ms | 0.33% |  52.284K |     48x | 313.918 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    140x | 107.776 ms | 0.00% | 107.758 ms | 0.00% | 152.045K |    140x | 107.672 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |     25x | 605.780 ms | 2.83% | 605.760 ms | 2.83% | 108.188K |     25x | 610.936 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     71x | 213.655 ms | 0.05% | 213.638 ms | 0.05% | 306.762K |     71x | 213.543 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    347x |  43.182 ms | 0.01% |  43.166 ms | 0.01% | 379.561K |    347x |  43.149 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    428x |  14.543 ms | 0.01% |  14.527 ms | 0.00% |   1.128M |    428x |  14.524 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |    162x |  92.644 ms | 0.11% |  92.627 ms | 0.11% | 707.523K |    162x |  92.613 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    470x |  19.031 ms | 0.09% |  19.015 ms | 0.09% |   3.447M |    470x |  19.012 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    422x |  12.362 ms | 0.11% |  12.346 ms | 0.11% |   1.327M |    422x |  12.342 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    506x |   5.707 ms | 0.18% |   5.691 ms | 0.18% |   2.879M |    506x |   5.666 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    528x |  20.936 ms | 0.06% |  20.920 ms | 0.06% |   3.133M |    528x |  20.919 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    400x |   8.875 ms | 0.09% |   8.859 ms | 0.09% |   7.398M |    400x |   8.857 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    300x |  10.182 ms | 0.01% |  10.167 ms | 0.01% |   1.612M |    300x |  10.163 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    358x |   4.814 ms | 0.03% |   4.798 ms | 0.03% |   3.415M |    358x |   4.794 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    314x |  16.619 ms | 0.02% |  16.603 ms | 0.02% |   3.947M |    314x |  16.600 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    432x |   6.926 ms | 0.03% |   6.910 ms | 0.03% |   9.484M |    432x |   6.907 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    119x | 126.370 ms | 2.96% | 126.353 ms | 2.96% | 129.668K |    119x | 126.133 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    341x |  44.004 ms | 0.01% |  43.988 ms | 0.01% | 372.467K |    341x |  43.936 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     54x | 279.029 ms | 0.71% | 279.012 ms | 0.71% | 234.886K |     54x | 278.932 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    151x |  99.485 ms | 0.44% |  99.468 ms | 0.44% | 658.864K |    151x |  99.265 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    281x |  53.327 ms | 0.01% |  53.311 ms | 0.01% | 307.331K |    281x |  53.277 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    398x |  21.544 ms | 0.01% |  21.527 ms | 0.01% | 761.075K |    398x |  21.512 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    130x | 115.895 ms | 0.33% | 115.878 ms | 0.33% | 565.560K |    130x | 115.823 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    348x |  43.051 ms | 0.30% |  43.034 ms | 0.30% |   1.523M |    348x |  43.014 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    231x |  64.849 ms | 0.01% |  64.832 ms | 0.01% | 252.714K |    231x |  64.822 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    314x |  25.504 ms | 0.01% |  25.488 ms | 0.01% | 642.811K |    314x |  25.484 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |    102x | 148.383 ms | 0.34% | 148.366 ms | 0.34% | 441.718K |    102x | 148.357 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    264x |  56.764 ms | 0.53% |  56.748 ms | 0.53% |   1.155M |    264x |  56.808 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
