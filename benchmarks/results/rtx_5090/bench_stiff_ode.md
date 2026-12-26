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
Run:  [1/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 31.442778ms GPU, 31.456523ms CPU, 14.78s total GPU, 14.81s total wall, 470x 
Pass: Batch: 31.438339ms GPU, 14.78s total GPU, 14.78s total wall, 470x
Run:  [2/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 11.841451ms GPU, 11.855441ms CPU, 4.57s total GPU, 4.60s total wall, 386x 
Pass: Batch: 11.845881ms GPU, 4.57s total GPU, 4.57s total wall, 386x
Run:  [3/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 103.785494ms GPU, 103.800045ms CPU, 15.05s total GPU, 15.06s total wall, 145x 
Pass: Batch: 103.779394ms GPU, 15.05s total GPU, 15.05s total wall, 145x
Run:  [4/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 38.865329ms GPU, 38.881032ms CPU, 14.69s total GPU, 14.72s total wall, 378x 
Pass: Batch: 38.859651ms GPU, 14.69s total GPU, 14.69s total wall, 378x
Run:  [5/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 55.248362ms GPU, 55.263497ms CPU, 15.03s total GPU, 15.05s total wall, 272x 
Pass: Batch: 55.306254ms GPU, 15.04s total GPU, 15.04s total wall, 272x
Run:  [6/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 20.009485ms GPU, 20.025063ms CPU, 6.16s total GPU, 6.19s total wall, 308x 
Pass: Batch: 19.993490ms GPU, 6.16s total GPU, 6.16s total wall, 308x
Run:  [7/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 116.206798ms GPU, 116.222590ms CPU, 14.99s total GPU, 15.00s total wall, 129x 
Pass: Batch: 116.261862ms GPU, 15.00s total GPU, 15.00s total wall, 129x
Run:  [8/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 42.484037ms GPU, 42.498979ms CPU, 15.00s total GPU, 15.02s total wall, 353x 
Pass: Batch: 42.509912ms GPU, 15.01s total GPU, 15.01s total wall, 353x
Run:  [9/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_pure]
Pass: Cold: 54.420607ms GPU, 54.435840ms CPU, 15.02s total GPU, 15.04s total wall, 276x 
Pass: Batch: 54.389001ms GPU, 15.01s total GPU, 15.01s total wall, 276x
Run:  [10/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_pure]
Pass: Cold: 19.959954ms GPU, 19.975076ms CPU, 6.79s total GPU, 6.81s total wall, 340x 
Pass: Batch: 19.942255ms GPU, 6.78s total GPU, 6.78s total wall, 340x
Run:  [11/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_pure]
Pass: Cold: 114.738391ms GPU, 114.753795ms CPU, 15.03s total GPU, 15.04s total wall, 131x 
Pass: Batch: 114.821104ms GPU, 15.04s total GPU, 15.04s total wall, 131x
Run:  [12/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_pure]
Pass: Cold: 42.386170ms GPU, 42.401428ms CPU, 15.00s total GPU, 15.03s total wall, 354x 
Pass: Batch: 42.382835ms GPU, 15.00s total GPU, 15.00s total wall, 354x
Run:  [13/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 31.553774ms GPU, 31.568924ms CPU, 13.69s total GPU, 13.73s total wall, 434x 
Pass: Batch: 31.554087ms GPU, 13.69s total GPU, 13.69s total wall, 434x
Run:  [14/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 11.890505ms GPU, 11.905271ms CPU, 6.11s total GPU, 6.15s total wall, 514x 
Pass: Batch: 11.890503ms GPU, 6.11s total GPU, 6.11s total wall, 514x
Run:  [15/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 73.229119ms GPU, 73.246882ms CPU, 15.01s total GPU, 15.03s total wall, 205x 
Pass: Batch: 73.367383ms GPU, 15.04s total GPU, 15.04s total wall, 205x
Run:  [16/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 22.165423ms GPU, 22.181646ms CPU, 9.75s total GPU, 9.79s total wall, 440x 
Pass: Batch: 22.156713ms GPU, 9.75s total GPU, 9.75s total wall, 440x
Run:  [17/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 164.950945ms GPU, 164.966407ms CPU, 15.01s total GPU, 15.02s total wall, 91x 
Pass: Batch: 164.945523ms GPU, 15.01s total GPU, 15.01s total wall, 91x
Run:  [18/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 59.530259ms GPU, 59.545293ms CPU, 15.00s total GPU, 15.02s total wall, 252x 
Pass: Batch: 59.529284ms GPU, 15.00s total GPU, 15.00s total wall, 252x
Run:  [19/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 369.011537ms GPU, 369.027814ms CPU, 15.13s total GPU, 15.13s total wall, 41x 
Pass: Batch: 369.093183ms GPU, 15.13s total GPU, 15.13s total wall, 41x
Run:  [20/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 90.428805ms GPU, 90.444073ms CPU, 15.01s total GPU, 15.02s total wall, 166x 
Pass: Batch: 90.448662ms GPU, 15.01s total GPU, 15.01s total wall, 166x
Run:  [21/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 34.040476ms GPU, 34.055689ms CPU, 14.37s total GPU, 14.40s total wall, 422x 
Pass: Batch: 34.004629ms GPU, 14.35s total GPU, 14.35s total wall, 422x
Run:  [22/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 11.917654ms GPU, 11.932615ms CPU, 4.03s total GPU, 4.05s total wall, 338x 
Pass: Batch: 11.914231ms GPU, 4.03s total GPU, 4.03s total wall, 338x
Run:  [23/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 76.275829ms GPU, 76.291126ms CPU, 15.03s total GPU, 15.04s total wall, 197x 
Pass: Batch: 76.355964ms GPU, 15.04s total GPU, 15.04s total wall, 197x
Run:  [24/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 26.590124ms GPU, 26.605081ms CPU, 14.97s total GPU, 15.01s total wall, 563x 
Pass: Batch: 26.590074ms GPU, 14.97s total GPU, 14.97s total wall, 563x
Run:  [25/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 10.486209ms GPU, 10.501002ms CPU, 4.47s total GPU, 4.50s total wall, 426x 
Pass: Batch: 10.475669ms GPU, 4.46s total GPU, 4.46s total wall, 426x
Run:  [26/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 4.725422ms GPU, 4.740106ms CPU, 1.81s total GPU, 1.83s total wall, 382x 
Pass: Batch: 4.725425ms GPU, 1.81s total GPU, 1.81s total wall, 382x
Run:  [27/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 23.189365ms GPU, 23.204379ms CPU, 14.52s total GPU, 14.56s total wall, 626x 
Pass: Batch: 23.230140ms GPU, 14.54s total GPU, 14.54s total wall, 626x
Run:  [28/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 9.462220ms GPU, 9.477053ms CPU, 4.84s total GPU, 4.88s total wall, 512x 
Pass: Batch: 9.470100ms GPU, 4.85s total GPU, 4.85s total wall, 512x
Run:  [29/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.584767ms GPU, 8.599588ms CPU, 2.64s total GPU, 2.67s total wall, 308x 
Pass: Batch: 8.577194ms GPU, 2.64s total GPU, 2.64s total wall, 308x
Run:  [30/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.045340ms GPU, 4.060183ms CPU, 1.59s total GPU, 1.62s total wall, 394x 
Pass: Batch: 4.042383ms GPU, 1.59s total GPU, 1.59s total wall, 394x
Run:  [31/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 18.990244ms GPU, 19.005104ms CPU, 10.33s total GPU, 10.37s total wall, 544x 
Pass: Batch: 19.009461ms GPU, 10.34s total GPU, 10.34s total wall, 544x
Run:  [32/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.744629ms GPU, 7.759399ms CPU, 2.76s total GPU, 2.78s total wall, 356x 
Pass: Batch: 7.752684ms GPU, 2.76s total GPU, 2.76s total wall, 356x
Run:  [33/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 106.544172ms GPU, 106.559592ms CPU, 15.02s total GPU, 15.03s total wall, 141x 
Pass: Batch: 106.120234ms GPU, 14.96s total GPU, 14.96s total wall, 141x
Run:  [34/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 37.449282ms GPU, 37.464500ms CPU, 14.98s total GPU, 15.01s total wall, 400x 
Pass: Batch: 37.404583ms GPU, 14.96s total GPU, 14.96s total wall, 400x
Run:  [35/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 237.138206ms GPU, 237.154281ms CPU, 15.18s total GPU, 15.18s total wall, 64x 
Pass: Batch: 236.732207ms GPU, 15.15s total GPU, 15.15s total wall, 64x
Run:  [36/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 85.061325ms GPU, 85.076766ms CPU, 15.06s total GPU, 15.07s total wall, 177x 
Pass: Batch: 84.979990ms GPU, 15.04s total GPU, 15.04s total wall, 177x
Run:  [37/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 45.363763ms GPU, 45.378999ms CPU, 15.02s total GPU, 15.04s total wall, 331x 
Pass: Batch: 45.315678ms GPU, 15.00s total GPU, 15.00s total wall, 331x
Run:  [38/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.455922ms GPU, 18.470808ms CPU, 6.16s total GPU, 6.19s total wall, 334x 
Pass: Batch: 18.443326ms GPU, 6.16s total GPU, 6.16s total wall, 334x
Run:  [39/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 98.530317ms GPU, 98.546458ms CPU, 15.08s total GPU, 15.09s total wall, 153x 
Pass: Batch: 98.469081ms GPU, 15.07s total GPU, 15.07s total wall, 153x
Run:  [40/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 39.286859ms GPU, 39.302077ms CPU, 15.01s total GPU, 15.04s total wall, 382x 
Pass: Batch: 39.348025ms GPU, 15.03s total GPU, 15.03s total wall, 382x
Run:  [41/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 55.387170ms GPU, 55.402314ms CPU, 15.01s total GPU, 15.03s total wall, 271x 
Pass: Batch: 55.279661ms GPU, 14.98s total GPU, 14.98s total wall, 271x
Run:  [42/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 21.687495ms GPU, 21.702460ms CPU, 9.59s total GPU, 9.62s total wall, 442x 
Pass: Batch: 21.683866ms GPU, 9.58s total GPU, 9.58s total wall, 442x
Run:  [43/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 128.337272ms GPU, 128.352796ms CPU, 15.02s total GPU, 15.02s total wall, 117x 
Pass: Batch: 128.350510ms GPU, 15.02s total GPU, 15.02s total wall, 117x
Run:  [44/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 48.359053ms GPU, 48.374118ms CPU, 14.99s total GPU, 15.01s total wall, 310x 
Pass: Batch: 48.378925ms GPU, 15.00s total GPU, 15.00s total wall, 310x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Bit-Exact |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-----------|
|        E5 | 16384 |           Native_FP64 | 16384 |    470x |  31.457 ms | 0.05% |  31.443 ms | 0.05% | 521.074K |    470x |  31.438 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |           Native_FP64 | 16384 |    386x |  11.855 ms | 0.13% |  11.841 ms | 0.12% |   1.384M |    386x |  11.846 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |           Native_FP64 | 65536 |    145x | 103.800 ms | 0.01% | 103.785 ms | 0.01% | 631.456K |    145x | 103.779 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |           Native_FP64 | 65536 |    378x |  38.881 ms | 0.01% |  38.865 ms | 0.01% |   1.686M |    378x |  38.860 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |                 uFP64 | 16384 |    272x |  55.263 ms | 0.13% |  55.248 ms | 0.13% | 296.552K |    272x |  55.306 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |                 uFP64 | 16384 |    308x |  20.025 ms | 0.01% |  20.009 ms | 0.01% | 818.812K |    308x |  19.993 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |                 uFP64 | 65536 |    129x | 116.223 ms | 0.17% | 116.207 ms | 0.17% | 563.960K |    129x | 116.262 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |                 uFP64 | 65536 |    353x |  42.499 ms | 0.47% |  42.484 ms | 0.47% |   1.543M |    353x |  42.510 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |            uFP64_pure | 16384 |    276x |  54.436 ms | 0.01% |  54.421 ms | 0.01% | 301.062K |    276x |  54.389 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |            uFP64_pure | 16384 |    340x |  19.975 ms | 0.01% |  19.960 ms | 0.01% | 820.844K |    340x |  19.942 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |            uFP64_pure | 65536 |    131x | 114.754 ms | 0.21% | 114.738 ms | 0.21% | 571.178K |    131x | 114.821 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |            uFP64_pure | 65536 |    354x |  42.401 ms | 0.40% |  42.386 ms | 0.40% |   1.546M |    354x |  42.383 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    434x |  31.569 ms | 0.05% |  31.554 ms | 0.05% | 519.241K |    434x |  31.554 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    514x |  11.905 ms | 0.12% |  11.891 ms | 0.12% |   1.378M |    514x |  11.891 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    205x |  73.247 ms | 0.12% |  73.229 ms | 0.12% | 894.945K |    205x |  73.367 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    440x |  22.182 ms | 0.11% |  22.165 ms | 0.11% |   2.957M |    440x |  22.157 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |             SoftFloat | 16384 |     91x | 164.966 ms | 0.05% | 164.951 ms | 0.05% |  99.326K |     91x | 164.946 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |             SoftFloat | 16384 |    252x |  59.545 ms | 0.00% |  59.530 ms | 0.00% | 275.221K |    252x |  59.529 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |             SoftFloat | 65536 |     41x | 369.028 ms | 0.14% | 369.012 ms | 0.14% | 177.599K |     41x | 369.093 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |             SoftFloat | 65536 |    166x |  90.444 ms | 0.25% |  90.429 ms | 0.25% | 724.725K |    166x |  90.449 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |            uFP64_fast | 16384 |    422x |  34.056 ms | 0.18% |  34.040 ms | 0.18% | 481.309K |    422x |  34.005 ms | 16384/16384 |      993.1 |    1.35e+09 |        no |
| Robertson | 16384 |            uFP64_fast | 16384 |    338x |  11.933 ms | 0.01% |  11.918 ms | 0.01% |   1.375M |    338x |  11.914 ms | 16384/16384 |      516.4 |    1.58e-06 |        no |
|        E5 | 65536 |            uFP64_fast | 65536 |    197x |  76.291 ms | 0.33% |  76.276 ms | 0.33% | 859.197K |    197x |  76.356 ms | 65536/65536 |      993.0 |    1.40e+09 |        no |
| Robertson | 65536 |            uFP64_fast | 65536 |    563x |  26.605 ms | 0.57% |  26.590 ms | 0.57% |   2.465M |    563x |  26.590 ms | 65536/65536 |      516.4 |    1.58e-06 |        no |
|        E5 | 16384 |              DF64_48b | 16384 |    426x |  10.501 ms | 0.10% |  10.486 ms | 0.10% |   1.562M |    426x |  10.476 ms |  8435/16384 |      968.0 |    4.33e+12 |        no |
| Robertson | 16384 |              DF64_48b | 16384 |    382x |   4.740 ms | 0.08% |   4.725 ms | 0.08% |   3.467M |    382x |   4.725 ms | 16384/16384 |      516.4 |    1.50e-06 |        no |
|        E5 | 65536 |              DF64_48b | 65536 |    626x |  23.204 ms | 0.26% |  23.189 ms | 0.26% |   2.826M |    626x |  23.230 ms | 33712/65536 |      967.9 |    5.11e+12 |        no |
| Robertson | 65536 |              DF64_48b | 65536 |    512x |   9.477 ms | 0.12% |   9.462 ms | 0.12% |   6.926M |    512x |   9.470 ms | 65536/65536 |      516.4 |    2.41e-06 |        no |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    308x |   8.600 ms | 0.21% |   8.585 ms | 0.21% |   1.908M |    308x |   8.577 ms | 16384/16384 |      967.7 |    5.67e+12 |        no |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    394x |   4.060 ms | 0.05% |   4.045 ms | 0.04% |   4.050M |    394x |   4.042 ms | 16384/16384 |      516.4 |    1.54e-06 |        no |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    544x |  19.005 ms | 0.29% |  18.990 ms | 0.29% |   3.451M |    544x |  19.009 ms | 65536/65536 |      967.5 |    5.67e+12 |        no |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    356x |   7.759 ms | 0.11% |   7.745 ms | 0.11% |   8.462M |    356x |   7.753 ms | 65536/65536 |      516.4 |    1.54e-06 |        no |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    141x | 106.560 ms | 2.04% | 106.544 ms | 2.04% | 153.777K |    141x | 106.120 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    400x |  37.465 ms | 0.01% |  37.449 ms | 0.01% | 437.498K |    400x |  37.405 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     64x | 237.154 ms | 0.43% | 237.138 ms | 0.43% | 276.362K |     64x | 236.732 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    177x |  85.077 ms | 0.26% |  85.061 ms | 0.26% | 770.456K |    177x |  84.980 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    331x |  45.379 ms | 0.13% |  45.364 ms | 0.13% | 361.169K |    331x |  45.316 ms | 16384/16384 |      992.9 |    1.05e+09 |        no |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    334x |  18.471 ms | 0.01% |  18.456 ms | 0.01% | 887.737K |    334x |  18.443 ms | 16384/16384 |      516.4 |    1.58e-06 |        no |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    153x |  98.546 ms | 0.53% |  98.530 ms | 0.53% | 665.135K |    153x |  98.469 ms | 65536/65536 |      992.8 |    1.12e+09 |        no |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    382x |  39.302 ms | 0.41% |  39.287 ms | 0.41% |   1.668M |    382x |  39.348 ms | 65536/65536 |      516.4 |    1.58e-06 |        no |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    271x |  55.402 ms | 0.01% |  55.387 ms | 0.01% | 295.809K |    271x |  55.280 ms | 16384/16384 |      992.9 |    6.93e+08 |        no |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    442x |  21.702 ms | 0.01% |  21.687 ms | 0.01% | 755.458K |    442x |  21.684 ms | 16384/16384 |      516.4 |    1.58e-06 |        no |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |    117x | 128.353 ms | 0.36% | 128.337 ms | 0.36% | 510.654K |    117x | 128.351 ms | 65536/65536 |      992.8 |    7.65e+08 |        no |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    310x |  48.374 ms | 0.31% |  48.359 ms | 0.31% |   1.355M |    310x |  48.379 ms | 65536/65536 |      516.4 |    1.58e-06 |        no |
