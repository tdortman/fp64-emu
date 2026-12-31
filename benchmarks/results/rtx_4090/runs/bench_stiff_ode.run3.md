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
Run:  [1/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 60.112488ms GPU, 60.140346ms CPU, 15.03s total GPU, 15.06s total wall, 250x 
Pass: Batch: 60.106248ms GPU, 15.03s total GPU, 15.03s total wall, 250x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 22.457844ms GPU, 22.483594ms CPU, 7.99s total GPU, 8.03s total wall, 356x 
Pass: Batch: 22.452482ms GPU, 7.99s total GPU, 7.99s total wall, 356x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 130.007008ms GPU, 130.038831ms CPU, 15.08s total GPU, 15.09s total wall, 116x 
Pass: Batch: 130.230586ms GPU, 15.11s total GPU, 15.11s total wall, 116x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 46.430857ms GPU, 46.458025ms CPU, 15.00s total GPU, 15.03s total wall, 323x 
Pass: Batch: 46.433939ms GPU, 15.00s total GPU, 15.00s total wall, 323x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 304.103602ms GPU, 304.138112ms CPU, 15.21s total GPU, 15.21s total wall, 50x 
Pass: Batch: 303.697683ms GPU, 15.18s total GPU, 15.19s total wall, 50x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 105.612068ms GPU, 105.641612ms CPU, 15.00s total GPU, 15.01s total wall, 142x 
Pass: Batch: 105.565687ms GPU, 14.99s total GPU, 14.99s total wall, 142x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 612.224634ms GPU, 612.268129ms CPU, 15.31s total GPU, 15.31s total wall, 25x 
Pass: Batch: 611.171504ms GPU, 15.28s total GPU, 15.28s total wall, 25x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 208.610773ms GPU, 208.642916ms CPU, 15.02s total GPU, 15.03s total wall, 72x 
Pass: Batch: 208.961492ms GPU, 15.05s total GPU, 15.05s total wall, 72x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 48.275074ms GPU, 48.301605ms CPU, 15.01s total GPU, 15.05s total wall, 311x 
Pass: Batch: 48.255934ms GPU, 15.01s total GPU, 15.01s total wall, 311x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 13.807303ms GPU, 13.832302ms CPU, 5.50s total GPU, 5.54s total wall, 398x 
Pass: Batch: 13.805051ms GPU, 5.49s total GPU, 5.49s total wall, 398x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 105.594504ms GPU, 105.625975ms CPU, 14.99s total GPU, 15.01s total wall, 142x 
Pass: Batch: 105.573074ms GPU, 14.99s total GPU, 14.99s total wall, 142x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 32.549641ms GPU, 32.576886ms CPU, 14.97s total GPU, 15.02s total wall, 460x 
Pass: Batch: 32.550640ms GPU, 14.97s total GPU, 14.97s total wall, 460x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 32.796797ms GPU, 32.823613ms CPU, 12.86s total GPU, 12.90s total wall, 392x 
Pass: Batch: 32.793587ms GPU, 12.86s total GPU, 12.86s total wall, 392x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 12.416064ms GPU, 12.441616ms CPU, 9.81s total GPU, 9.89s total wall, 790x 
Pass: Batch: 12.392756ms GPU, 9.79s total GPU, 9.79s total wall, 790x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 129.892125ms GPU, 129.922343ms CPU, 15.07s total GPU, 15.08s total wall, 116x 
Pass: Batch: 129.877651ms GPU, 15.07s total GPU, 15.07s total wall, 116x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 49.071756ms GPU, 49.099999ms CPU, 15.02s total GPU, 15.05s total wall, 306x 
Pass: Batch: 49.070539ms GPU, 15.02s total GPU, 15.02s total wall, 306x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 59.282104ms GPU, 59.310018ms CPU, 15.00s total GPU, 15.03s total wall, 253x 
Pass: Batch: 59.277248ms GPU, 15.00s total GPU, 15.00s total wall, 253x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 20.641154ms GPU, 20.667943ms CPU, 8.79s total GPU, 8.84s total wall, 426x 
Pass: Batch: 20.638275ms GPU, 8.79s total GPU, 8.79s total wall, 426x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 177.876091ms GPU, 177.905353ms CPU, 15.12s total GPU, 15.13s total wall, 85x 
Pass: Batch: 177.986597ms GPU, 15.13s total GPU, 15.13s total wall, 85x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 43.223684ms GPU, 43.250800ms CPU, 15.00s total GPU, 15.03s total wall, 347x 
Pass: Batch: 43.248197ms GPU, 15.01s total GPU, 15.01s total wall, 347x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 32.803924ms GPU, 32.829800ms CPU, 14.17s total GPU, 14.22s total wall, 432x 
Pass: Batch: 32.792264ms GPU, 14.17s total GPU, 14.17s total wall, 432x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 12.447416ms GPU, 12.472478ms CPU, 6.15s total GPU, 6.20s total wall, 494x 
Pass: Batch: 12.449212ms GPU, 6.15s total GPU, 6.15s total wall, 494x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 100.364967ms GPU, 100.396711ms CPU, 15.05s total GPU, 15.07s total wall, 150x 
Pass: Batch: 100.402353ms GPU, 15.06s total GPU, 15.06s total wall, 150x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 25.396108ms GPU, 25.425167ms CPU, 14.96s total GPU, 15.02s total wall, 589x 
Pass: Batch: 25.412907ms GPU, 14.97s total GPU, 14.97s total wall, 589x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 130.594730ms GPU, 130.624355ms CPU, 15.02s total GPU, 15.03s total wall, 115x 
Pass: Batch: 130.524838ms GPU, 15.01s total GPU, 15.01s total wall, 115x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 49.274076ms GPU, 49.301393ms CPU, 14.98s total GPU, 15.01s total wall, 304x 
Pass: Batch: 49.255074ms GPU, 14.97s total GPU, 14.97s total wall, 304x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 304.829610ms GPU, 304.865742ms CPU, 15.24s total GPU, 15.25s total wall, 50x 
Pass: Batch: 304.432831ms GPU, 15.22s total GPU, 15.22s total wall, 50x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 113.003823ms GPU, 113.034213ms CPU, 15.03s total GPU, 15.04s total wall, 133x 
Pass: Batch: 112.959830ms GPU, 15.02s total GPU, 15.02s total wall, 133x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.171833ms GPU, 8.197762ms CPU, 3.02s total GPU, 3.06s total wall, 370x 
Pass: Batch: 8.173037ms GPU, 3.02s total GPU, 3.02s total wall, 370x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.580112ms GPU, 3.606297ms CPU, 1.10s total GPU, 1.13s total wall, 306x 
Pass: Batch: 3.578673ms GPU, 1.10s total GPU, 1.10s total wall, 306x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 22.230962ms GPU, 22.256907ms CPU, 14.94s total GPU, 15.01s total wall, 672x 
Pass: Batch: 22.256647ms GPU, 14.96s total GPU, 14.96s total wall, 672x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.846068ms GPU, 7.871742ms CPU, 4.54s total GPU, 4.60s total wall, 578x 
Pass: Batch: 7.855786ms GPU, 4.54s total GPU, 4.54s total wall, 578x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 60.305863ms GPU, 60.332863ms CPU, 15.02s total GPU, 15.04s total wall, 249x 
Pass: Batch: 60.269473ms GPU, 15.01s total GPU, 15.01s total wall, 249x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 22.110688ms GPU, 22.136533ms CPU, 10.61s total GPU, 10.66s total wall, 480x 
Pass: Batch: 22.108916ms GPU, 10.61s total GPU, 10.61s total wall, 480x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 130.293533ms GPU, 130.324175ms CPU, 15.11s total GPU, 15.13s total wall, 116x 
Pass: Batch: 130.319514ms GPU, 15.12s total GPU, 15.12s total wall, 116x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 46.099931ms GPU, 46.125724ms CPU, 14.98s total GPU, 15.02s total wall, 325x 
Pass: Batch: 46.166347ms GPU, 15.00s total GPU, 15.00s total wall, 325x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 69.355206ms GPU, 69.383090ms CPU, 14.98s total GPU, 15.00s total wall, 216x 
Pass: Batch: 69.332700ms GPU, 14.98s total GPU, 14.98s total wall, 216x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 24.974765ms GPU, 24.999956ms CPU, 8.79s total GPU, 8.83s total wall, 352x 
Pass: Batch: 24.962205ms GPU, 8.79s total GPU, 8.79s total wall, 352x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 219.634138ms GPU, 219.666253ms CPU, 15.15s total GPU, 15.16s total wall, 69x 
Pass: Batch: 219.547940ms GPU, 15.15s total GPU, 15.15s total wall, 69x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 56.785093ms GPU, 56.812534ms CPU, 14.99s total GPU, 15.02s total wall, 264x 
Pass: Batch: 56.776534ms GPU, 14.99s total GPU, 14.99s total wall, 264x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 163.945422ms GPU, 163.975544ms CPU, 15.08s total GPU, 15.09s total wall, 92x 
Pass: Batch: 163.926547ms GPU, 15.08s total GPU, 15.08s total wall, 92x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 59.943735ms GPU, 59.970685ms CPU, 14.99s total GPU, 15.01s total wall, 250x 
Pass: Batch: 59.941766ms GPU, 14.99s total GPU, 14.99s total wall, 250x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 366.850974ms GPU, 366.886099ms CPU, 15.04s total GPU, 15.05s total wall, 41x 
Pass: Batch: 368.552492ms GPU, 15.11s total GPU, 15.11s total wall, 41x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 91.993536ms GPU, 92.023810ms CPU, 14.99s total GPU, 15.01s total wall, 163x 
Pass: Batch: 92.034382ms GPU, 15.00s total GPU, 15.00s total wall, 163x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 10.904839ms GPU, 10.929778ms CPU, 6.08s total GPU, 6.14s total wall, 558x 
Pass: Batch: 10.903253ms GPU, 6.08s total GPU, 6.08s total wall, 558x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 4.694047ms GPU, 4.718345ms CPU, 2.19s total GPU, 2.24s total wall, 466x 
Pass: Batch: 4.694191ms GPU, 2.19s total GPU, 2.19s total wall, 466x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 29.429538ms GPU, 29.456470ms CPU, 14.95s total GPU, 15.00s total wall, 508x 
Pass: Batch: 29.458783ms GPU, 14.97s total GPU, 14.97s total wall, 508x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 10.478713ms GPU, 10.504350ms CPU, 6.48s total GPU, 6.54s total wall, 618x 
Pass: Batch: 10.493486ms GPU, 6.48s total GPU, 6.49s total wall, 618x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA GeForce RTX 4090

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 |                 uFP64 | 16384 |    250x |  60.140 ms | 0.10% |  60.112 ms | 0.10% | 272.556K |    250x |  60.106 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    356x |  22.484 ms | 0.02% |  22.458 ms | 0.01% | 729.545K |    356x |  22.452 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |    116x | 130.039 ms | 0.08% | 130.007 ms | 0.08% | 504.096K |    116x | 130.231 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    323x |  46.458 ms | 0.27% |  46.431 ms | 0.27% |   1.411M |    323x |  46.434 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     50x | 304.138 ms | 0.47% | 304.104 ms | 0.47% |  53.876K |     50x | 303.698 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    142x | 105.642 ms | 0.01% | 105.612 ms | 0.01% | 155.134K |    142x | 105.566 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |     25x | 612.268 ms | 0.57% | 612.225 ms | 0.57% | 107.046K |     25x | 611.172 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     72x | 208.643 ms | 0.63% | 208.611 ms | 0.63% | 314.154K |     72x | 208.961 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    311x |  48.302 ms | 0.03% |  48.275 ms | 0.02% | 339.388K |    311x |  48.256 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    398x |  13.832 ms | 0.03% |  13.807 ms | 0.00% |   1.187M |    398x |  13.805 ms | 16384/16384 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |    142x | 105.626 ms | 0.04% | 105.595 ms | 0.04% | 620.638K |    142x | 105.573 ms | 65536/65536 |      993.0 |    1.44e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    460x |  32.577 ms | 0.10% |  32.550 ms | 0.10% |   2.013M |    460x |  32.551 ms | 65536/65536 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 16384 |           Native_FP64 | 16384 |    392x |  32.824 ms | 0.08% |  32.797 ms | 0.08% | 499.561K |    392x |  32.794 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    790x |  12.442 ms | 0.22% |  12.416 ms | 0.22% |   1.320M |    790x |  12.393 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |    116x | 129.922 ms | 0.05% | 129.892 ms | 0.05% | 504.542K |    116x | 129.878 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    306x |  49.100 ms | 0.02% |  49.072 ms | 0.01% |   1.336M |    306x |  49.071 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    253x |  59.310 ms | 0.01% |  59.282 ms | 0.01% | 276.373K |    253x |  59.277 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    426x |  20.668 ms | 0.04% |  20.641 ms | 0.01% | 793.754K |    426x |  20.638 ms | 16384/16384 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |     85x | 177.905 ms | 0.56% | 177.876 ms | 0.56% | 368.436K |     85x | 177.987 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    347x |  43.251 ms | 0.23% |  43.224 ms | 0.23% |   1.516M |    347x |  43.248 ms | 65536/65536 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    432x |  32.830 ms | 0.10% |  32.804 ms | 0.10% | 499.452K |    432x |  32.792 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    494x |  12.472 ms | 0.08% |  12.447 ms | 0.07% |   1.316M |    494x |  12.449 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    150x | 100.397 ms | 0.06% | 100.365 ms | 0.06% | 652.977K |    150x | 100.402 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  75.0% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    589x |  25.425 ms | 0.14% |  25.396 ms | 0.14% |   2.581M |    589x |  25.413 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    115x | 130.624 ms | 0.03% | 130.595 ms | 0.03% | 125.457K |    115x | 130.525 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    304x |  49.301 ms | 0.02% |  49.274 ms | 0.01% | 332.508K |    304x |  49.255 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     50x | 304.866 ms | 0.94% | 304.830 ms | 0.94% | 214.992K |     50x | 304.433 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    133x | 113.034 ms | 0.41% | 113.004 ms | 0.41% | 579.945K |    133x | 112.960 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    370x |   8.198 ms | 0.12% |   8.172 ms | 0.09% |   2.005M |    370x |   8.173 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.79e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    306x |   3.606 ms | 0.22% |   3.580 ms | 0.02% |   4.576M |    306x |   3.579 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    672x |  22.257 ms | 0.95% |  22.231 ms | 0.95% |   2.948M |    672x |  22.257 ms | 65536/65536 |      967.5 |    6.10e+12 |    6.37e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    578x |   7.872 ms | 0.45% |   7.846 ms | 0.45% |   8.353M |    578x |   7.856 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |          uFP64_native | 16384 |    249x |  60.333 ms | 0.06% |  60.306 ms | 0.06% | 271.682K |    249x |  60.269 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    480x |  22.137 ms | 0.03% |  22.111 ms | 0.01% | 740.999K |    480x |  22.109 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |    116x | 130.324 ms | 0.12% | 130.294 ms | 0.12% | 502.987K |    116x | 130.320 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    325x |  46.126 ms | 0.24% |  46.100 ms | 0.24% |   1.422M |    325x |  46.166 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    216x |  69.383 ms | 0.04% |  69.355 ms | 0.03% | 236.233K |    216x |  69.333 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    352x |  25.000 ms | 0.02% |  24.975 ms | 0.01% | 656.022K |    352x |  24.962 ms | 16384/16384 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |     69x | 219.666 ms | 0.11% | 219.634 ms | 0.11% | 298.387K |     69x | 219.548 ms | 65536/65536 |      992.8 |    7.13e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    264x |  56.813 ms | 0.34% |  56.785 ms | 0.34% |   1.154M |    264x |  56.777 ms | 65536/65536 |      516.4 |    1.59e-06 |    3.48e-03 |        no |                     0% |
|        E5 | 16384 |             SoftFloat | 16384 |     92x | 163.976 ms | 0.01% | 163.945 ms | 0.01% |  99.936K |     92x | 163.927 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    250x |  59.971 ms | 0.01% |  59.944 ms | 0.00% | 273.323K |    250x |  59.942 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     41x | 366.886 ms | 0.08% | 366.851 ms | 0.08% | 178.645K |     41x | 368.552 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |    163x |  92.024 ms | 0.07% |  91.994 ms | 0.06% | 712.398K |    163x |  92.034 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    558x |  10.930 ms | 0.14% |  10.905 ms | 0.14% |   1.502M |    558x |  10.903 ms |  8413/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    466x |   4.718 ms | 0.20% |   4.694 ms | 0.18% |   3.490M |    466x |   4.694 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    508x |  29.456 ms | 0.84% |  29.430 ms | 0.84% |   2.227M |    508x |  29.459 ms | 33718/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    618x |  10.504 ms | 0.56% |  10.479 ms | 0.56% |   6.254M |    618x |  10.493 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
