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
Run:  [1/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 69.266512ms GPU, 69.293699ms CPU, 15.03s total GPU, 15.05s total wall, 217x 
Pass: Batch: 69.236802ms GPU, 15.02s total GPU, 15.02s total wall, 217x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 24.909973ms GPU, 24.935485ms CPU, 9.12s total GPU, 9.15s total wall, 366x 
Pass: Batch: 24.903748ms GPU, 9.11s total GPU, 9.11s total wall, 366x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 219.501479ms GPU, 219.532676ms CPU, 15.15s total GPU, 15.15s total wall, 69x 
Pass: Batch: 219.528685ms GPU, 15.15s total GPU, 15.15s total wall, 69x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 56.716945ms GPU, 56.743851ms CPU, 15.03s total GPU, 15.06s total wall, 265x 
Pass: Batch: 56.722777ms GPU, 15.03s total GPU, 15.03s total wall, 265x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 59.589237ms GPU, 59.616438ms CPU, 15.02s total GPU, 15.04s total wall, 252x 
Pass: Batch: 59.481050ms GPU, 14.99s total GPU, 14.99s total wall, 252x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 20.735370ms GPU, 20.762587ms CPU, 10.99s total GPU, 11.05s total wall, 530x 
Pass: Batch: 20.726914ms GPU, 10.99s total GPU, 10.99s total wall, 530x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 177.425685ms GPU, 177.457468ms CPU, 15.08s total GPU, 15.09s total wall, 85x 
Pass: Batch: 177.717491ms GPU, 15.11s total GPU, 15.11s total wall, 85x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 43.215272ms GPU, 43.243240ms CPU, 15.00s total GPU, 15.03s total wall, 347x 
Pass: Batch: 43.253382ms GPU, 15.01s total GPU, 15.01s total wall, 347x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 130.617555ms GPU, 130.648348ms CPU, 15.02s total GPU, 15.03s total wall, 115x 
Pass: Batch: 130.487314ms GPU, 15.01s total GPU, 15.01s total wall, 115x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 49.254652ms GPU, 49.282602ms CPU, 14.97s total GPU, 15.01s total wall, 304x 
Pass: Batch: 49.217134ms GPU, 14.96s total GPU, 14.96s total wall, 304x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 304.321420ms GPU, 304.359040ms CPU, 15.22s total GPU, 15.22s total wall, 50x 
Pass: Batch: 304.668728ms GPU, 15.23s total GPU, 15.23s total wall, 50x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 113.169534ms GPU, 113.197687ms CPU, 15.05s total GPU, 15.07s total wall, 133x 
Pass: Batch: 112.896579ms GPU, 15.02s total GPU, 15.02s total wall, 133x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.174191ms GPU, 8.199452ms CPU, 2.75s total GPU, 2.78s total wall, 336x 
Pass: Batch: 8.173751ms GPU, 2.75s total GPU, 2.75s total wall, 336x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.580164ms GPU, 3.606052ms CPU, 1.42s total GPU, 1.46s total wall, 396x 
Pass: Batch: 3.578663ms GPU, 1.42s total GPU, 1.42s total wall, 396x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 22.222329ms GPU, 22.248830ms CPU, 14.93s total GPU, 15.00s total wall, 672x 
Pass: Batch: 22.313286ms GPU, 14.99s total GPU, 14.99s total wall, 672x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.866272ms GPU, 7.891326ms CPU, 5.46s total GPU, 5.53s total wall, 694x 
Pass: Batch: 7.883391ms GPU, 5.47s total GPU, 5.47s total wall, 694x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 10.930473ms GPU, 10.956323ms CPU, 6.78s total GPU, 6.84s total wall, 620x 
Pass: Batch: 10.929089ms GPU, 6.78s total GPU, 6.78s total wall, 620x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 4.695326ms GPU, 4.719793ms CPU, 3.54s total GPU, 3.62s total wall, 754x 
Pass: Batch: 4.694243ms GPU, 3.54s total GPU, 3.54s total wall, 754x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 29.435942ms GPU, 29.462847ms CPU, 14.95s total GPU, 15.00s total wall, 508x 
Pass: Batch: 29.495321ms GPU, 14.98s total GPU, 14.98s total wall, 508x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 10.473586ms GPU, 10.499408ms CPU, 7.92s total GPU, 7.99s total wall, 756x 
Pass: Batch: 10.491431ms GPU, 7.93s total GPU, 7.93s total wall, 756x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 48.249088ms GPU, 48.275664ms CPU, 15.01s total GPU, 15.04s total wall, 311x 
Pass: Batch: 48.163719ms GPU, 14.98s total GPU, 14.98s total wall, 311x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 13.835852ms GPU, 13.861536ms CPU, 5.45s total GPU, 5.49s total wall, 394x 
Pass: Batch: 13.832821ms GPU, 5.45s total GPU, 5.45s total wall, 394x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 105.916144ms GPU, 105.945669ms CPU, 15.04s total GPU, 15.06s total wall, 142x 
Pass: Batch: 105.933113ms GPU, 15.04s total GPU, 15.04s total wall, 142x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 32.619277ms GPU, 32.646104ms CPU, 14.97s total GPU, 15.02s total wall, 459x 
Pass: Batch: 32.616191ms GPU, 14.97s total GPU, 14.97s total wall, 459x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 304.310204ms GPU, 304.345533ms CPU, 15.22s total GPU, 15.22s total wall, 50x 
Pass: Batch: 303.307634ms GPU, 15.17s total GPU, 15.17s total wall, 50x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 105.673187ms GPU, 105.701583ms CPU, 15.01s total GPU, 15.02s total wall, 142x 
Pass: Batch: 105.624934ms GPU, 15.00s total GPU, 15.00s total wall, 142x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 613.255063ms GPU, 613.299082ms CPU, 15.33s total GPU, 15.33s total wall, 25x 
Pass: Batch: 612.375667ms GPU, 15.31s total GPU, 15.31s total wall, 25x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 209.066571ms GPU, 209.098467ms CPU, 15.05s total GPU, 15.06s total wall, 72x 
Pass: Batch: 208.966945ms GPU, 15.05s total GPU, 15.05s total wall, 72x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 163.094279ms GPU, 163.125592ms CPU, 15.00s total GPU, 15.01s total wall, 92x 
Pass: Batch: 163.091057ms GPU, 15.00s total GPU, 15.00s total wall, 92x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 59.726712ms GPU, 59.755436ms CPU, 14.99s total GPU, 15.02s total wall, 251x 
Pass: Batch: 59.725843ms GPU, 14.99s total GPU, 14.99s total wall, 251x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 367.045724ms GPU, 367.080212ms CPU, 15.05s total GPU, 15.05s total wall, 41x 
Pass: Batch: 371.998601ms GPU, 15.25s total GPU, 15.25s total wall, 41x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 91.944531ms GPU, 91.973980ms CPU, 14.99s total GPU, 15.00s total wall, 163x 
Pass: Batch: 92.036330ms GPU, 15.00s total GPU, 15.00s total wall, 163x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 32.796030ms GPU, 32.822984ms CPU, 14.95s total GPU, 15.00s total wall, 456x 
Pass: Batch: 32.760767ms GPU, 14.94s total GPU, 14.94s total wall, 456x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 12.394033ms GPU, 12.418790ms CPU, 7.16s total GPU, 7.23s total wall, 578x 
Pass: Batch: 12.394001ms GPU, 7.16s total GPU, 7.16s total wall, 578x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 100.350616ms GPU, 100.384685ms CPU, 15.05s total GPU, 15.07s total wall, 150x 
Pass: Batch: 100.404044ms GPU, 15.06s total GPU, 15.06s total wall, 150x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 25.397603ms GPU, 25.425661ms CPU, 14.96s total GPU, 15.02s total wall, 589x 
Pass: Batch: 25.411867ms GPU, 14.97s total GPU, 14.97s total wall, 589x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 60.213111ms GPU, 60.241078ms CPU, 14.99s total GPU, 15.02s total wall, 249x 
Pass: Batch: 60.190446ms GPU, 14.99s total GPU, 14.99s total wall, 249x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 22.123720ms GPU, 22.150329ms CPU, 12.21s total GPU, 12.27s total wall, 552x 
Pass: Batch: 22.112001ms GPU, 12.21s total GPU, 12.21s total wall, 552x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 130.233270ms GPU, 130.264715ms CPU, 15.11s total GPU, 15.12s total wall, 116x 
Pass: Batch: 130.229389ms GPU, 15.11s total GPU, 15.11s total wall, 116x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 46.078572ms GPU, 46.106318ms CPU, 14.98s total GPU, 15.01s total wall, 325x 
Pass: Batch: 46.088852ms GPU, 14.98s total GPU, 14.98s total wall, 325x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 60.227587ms GPU, 60.257144ms CPU, 15.00s total GPU, 15.02s total wall, 249x 
Pass: Batch: 60.161446ms GPU, 14.98s total GPU, 14.98s total wall, 249x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 22.527790ms GPU, 22.554495ms CPU, 10.00s total GPU, 10.05s total wall, 444x 
Pass: Batch: 22.516949ms GPU, 10.00s total GPU, 10.00s total wall, 444x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 130.037830ms GPU, 130.067782ms CPU, 15.08s total GPU, 15.10s total wall, 116x 
Pass: Batch: 130.014999ms GPU, 15.08s total GPU, 15.08s total wall, 116x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 46.435252ms GPU, 46.462651ms CPU, 15.00s total GPU, 15.03s total wall, 323x 
Pass: Batch: 46.443044ms GPU, 15.00s total GPU, 15.00s total wall, 323x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 32.801344ms GPU, 32.828548ms CPU, 14.96s total GPU, 15.01s total wall, 456x 
Pass: Batch: 32.793588ms GPU, 14.95s total GPU, 14.95s total wall, 456x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 12.447343ms GPU, 12.472874ms CPU, 5.25s total GPU, 5.30s total wall, 422x 
Pass: Batch: 12.448897ms GPU, 5.25s total GPU, 5.25s total wall, 422x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 130.396814ms GPU, 130.427719ms CPU, 15.00s total GPU, 15.01s total wall, 115x 
Pass: Batch: 130.384475ms GPU, 14.99s total GPU, 14.99s total wall, 115x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 49.239769ms GPU, 49.267740ms CPU, 14.97s total GPU, 15.00s total wall, 304x 
Pass: Batch: 49.070189ms GPU, 14.92s total GPU, 14.92s total wall, 304x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA GeForce RTX 4090

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    217x |  69.294 ms | 0.01% |  69.267 ms | 0.01% | 236.536K |    217x |  69.237 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    366x |  24.935 ms | 0.03% |  24.910 ms | 0.01% | 657.729K |    366x |  24.904 ms | 16384/16384 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |     69x | 219.533 ms | 0.11% | 219.501 ms | 0.11% | 298.567K |     69x | 219.529 ms | 65536/65536 |      992.8 |    7.13e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    265x |  56.744 ms | 0.37% |  56.717 ms | 0.37% |   1.155M |    265x |  56.723 ms | 65536/65536 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    252x |  59.616 ms | 0.08% |  59.589 ms | 0.08% | 274.949K |    252x |  59.481 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    530x |  20.763 ms | 0.04% |  20.735 ms | 0.01% | 790.147K |    530x |  20.727 ms | 16384/16384 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |     85x | 177.457 ms | 0.55% | 177.426 ms | 0.55% | 369.372K |     85x | 177.717 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    347x |  43.243 ms | 0.24% |  43.215 ms | 0.23% |   1.517M |    347x |  43.253 ms | 65536/65536 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    115x | 130.648 ms | 0.09% | 130.618 ms | 0.09% | 125.435K |    115x | 130.487 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    304x |  49.283 ms | 0.01% |  49.255 ms | 0.01% | 332.639K |    304x |  49.217 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     50x | 304.359 ms | 0.88% | 304.321 ms | 0.88% | 215.351K |     50x | 304.669 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    133x | 113.198 ms | 0.44% | 113.170 ms | 0.44% | 579.096K |    133x | 112.897 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    336x |   8.199 ms | 0.10% |   8.174 ms | 0.07% |   2.004M |    336x |   8.174 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.79e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    396x |   3.606 ms | 0.22% |   3.580 ms | 0.02% |   4.576M |    396x |   3.579 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    672x |  22.249 ms | 1.00% |  22.222 ms | 1.00% |   2.949M |    672x |  22.313 ms | 65536/65536 |      967.5 |    6.10e+12 |    6.37e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    694x |   7.891 ms | 0.37% |   7.866 ms | 0.37% |   8.331M |    694x |   7.883 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    620x |  10.956 ms | 0.25% |  10.930 ms | 0.24% |   1.499M |    620x |  10.929 ms |  8413/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    754x |   4.720 ms | 0.19% |   4.695 ms | 0.18% |   3.489M |    754x |   4.694 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    508x |  29.463 ms | 0.84% |  29.436 ms | 0.84% |   2.226M |    508x |  29.495 ms | 33718/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    756x |  10.499 ms | 0.44% |  10.474 ms | 0.44% |   6.257M |    756x |  10.491 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    311x |  48.276 ms | 0.23% |  48.249 ms | 0.23% | 339.571K |    311x |  48.164 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    394x |  13.862 ms | 0.05% |  13.836 ms | 0.01% |   1.184M |    394x |  13.833 ms | 16384/16384 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |    142x | 105.946 ms | 0.10% | 105.916 ms | 0.10% | 618.754K |    142x | 105.933 ms | 65536/65536 |      993.0 |    1.44e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    459x |  32.646 ms | 0.11% |  32.619 ms | 0.11% |   2.009M |    459x |  32.616 ms | 65536/65536 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     50x | 304.346 ms | 0.37% | 304.310 ms | 0.37% |  53.840K |     50x | 303.308 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    142x | 105.702 ms | 0.01% | 105.673 ms | 0.00% | 155.044K |    142x | 105.625 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |     25x | 613.299 ms | 0.52% | 613.255 ms | 0.52% | 106.866K |     25x | 612.376 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     72x | 209.098 ms | 0.74% | 209.067 ms | 0.74% | 313.470K |     72x | 208.967 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |             SoftFloat | 16384 |     92x | 163.126 ms | 0.01% | 163.094 ms | 0.00% | 100.457K |     92x | 163.091 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    251x |  59.755 ms | 0.01% |  59.727 ms | 0.00% | 274.316K |    251x |  59.726 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     41x | 367.080 ms | 0.06% | 367.046 ms | 0.06% | 178.550K |     41x | 371.999 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |    163x |  91.974 ms | 0.06% |  91.945 ms | 0.06% | 712.778K |    163x |  92.036 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    456x |  32.823 ms | 0.07% |  32.796 ms | 0.07% | 499.573K |    456x |  32.761 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    578x |  12.419 ms | 0.05% |  12.394 ms | 0.05% |   1.322M |    578x |  12.394 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    150x | 100.385 ms | 0.06% | 100.351 ms | 0.06% | 653.070K |    150x | 100.404 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  75.0% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    589x |  25.426 ms | 0.14% |  25.398 ms | 0.14% |   2.580M |    589x |  25.412 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |          uFP64_native | 16384 |    249x |  60.241 ms | 0.05% |  60.213 ms | 0.05% | 272.100K |    249x |  60.190 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    552x |  22.150 ms | 0.03% |  22.124 ms | 0.01% | 740.563K |    552x |  22.112 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |    116x | 130.265 ms | 0.12% | 130.233 ms | 0.12% | 503.220K |    116x | 130.229 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    325x |  46.106 ms | 0.23% |  46.079 ms | 0.23% |   1.422M |    325x |  46.089 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 |                 uFP64 | 16384 |    249x |  60.257 ms | 0.02% |  60.228 ms | 0.02% | 272.035K |    249x |  60.161 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    444x |  22.554 ms | 0.04% |  22.528 ms | 0.02% | 727.280K |    444x |  22.517 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |    116x | 130.068 ms | 0.09% | 130.038 ms | 0.09% | 503.976K |    116x | 130.015 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    323x |  46.463 ms | 0.43% |  46.435 ms | 0.43% |   1.411M |    323x |  46.443 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |           Native_FP64 | 16384 |    456x |  32.829 ms | 0.09% |  32.801 ms | 0.09% | 499.492K |    456x |  32.794 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    422x |  12.473 ms | 0.08% |  12.447 ms | 0.07% |   1.316M |    422x |  12.449 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |    115x | 130.428 ms | 0.03% | 130.397 ms | 0.03% | 502.589K |    115x | 130.384 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    304x |  49.268 ms | 0.02% |  49.240 ms | 0.01% |   1.331M |    304x |  49.070 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
