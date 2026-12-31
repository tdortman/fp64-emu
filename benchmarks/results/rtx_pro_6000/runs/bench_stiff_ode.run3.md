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
Run:  [1/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 62.852100ms GPU, 62.867726ms CPU, 15.02s total GPU, 15.05s total wall, 239x 
Pass: Batch: 62.818214ms GPU, 15.01s total GPU, 15.01s total wall, 239x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 22.747991ms GPU, 22.762893ms CPU, 7.42s total GPU, 7.45s total wall, 326x 
Pass: Batch: 22.728428ms GPU, 7.41s total GPU, 7.41s total wall, 326x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 130.595650ms GPU, 130.611726ms CPU, 15.02s total GPU, 15.03s total wall, 115x 
Pass: Batch: 130.613030ms GPU, 15.02s total GPU, 15.02s total wall, 115x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 27.882920ms GPU, 27.899493ms CPU, 14.95s total GPU, 15.00s total wall, 536x 
Pass: Batch: 27.866928ms GPU, 14.94s total GPU, 14.94s total wall, 536x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 313.390484ms GPU, 313.408245ms CPU, 15.04s total GPU, 15.05s total wall, 48x 
Pass: Batch: 313.566694ms GPU, 15.05s total GPU, 15.05s total wall, 48x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 107.561582ms GPU, 107.579061ms CPU, 15.06s total GPU, 15.07s total wall, 140x 
Pass: Batch: 107.552541ms GPU, 15.06s total GPU, 15.06s total wall, 140x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 607.169739ms GPU, 607.188466ms CPU, 15.18s total GPU, 15.18s total wall, 25x 
Pass: Batch: 608.643164ms GPU, 15.22s total GPU, 15.22s total wall, 25x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 202.408396ms GPU, 202.425998ms CPU, 15.18s total GPU, 15.19s total wall, 75x 
Warn: Current measurement timed out (15.00s) before accumulating min_samples (74 < 75)
Pass: Batch: 202.728954ms GPU, 15.00s total GPU, 15.00s total wall, 74x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 43.091514ms GPU, 43.108351ms CPU, 15.00s total GPU, 15.03s total wall, 348x 
Pass: Batch: 43.080064ms GPU, 14.99s total GPU, 14.99s total wall, 348x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 14.527029ms GPU, 14.543200ms CPU, 4.42s total GPU, 4.45s total wall, 304x 
Pass: Batch: 14.523584ms GPU, 4.42s total GPU, 4.42s total wall, 304x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 92.472219ms GPU, 92.489538ms CPU, 15.07s total GPU, 15.09s total wall, 163x 
Pass: Batch: 92.471004ms GPU, 15.07s total GPU, 15.07s total wall, 163x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 19.013263ms GPU, 19.029450ms CPU, 11.03s total GPU, 11.09s total wall, 580x 
Pass: Batch: 19.008679ms GPU, 11.03s total GPU, 11.03s total wall, 580x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 30.063125ms GPU, 30.079681ms CPU, 10.40s total GPU, 10.44s total wall, 346x 
Pass: Batch: 30.055986ms GPU, 10.40s total GPU, 10.40s total wall, 346x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 11.507397ms GPU, 11.523582ms CPU, 3.80s total GPU, 3.83s total wall, 330x 
Pass: Batch: 11.504711ms GPU, 3.80s total GPU, 3.80s total wall, 330x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 102.989926ms GPU, 103.007438ms CPU, 15.04s total GPU, 15.05s total wall, 146x 
Pass: Batch: 102.981983ms GPU, 15.04s total GPU, 15.04s total wall, 146x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 38.604397ms GPU, 38.620976ms CPU, 14.98s total GPU, 15.02s total wall, 388x 
Pass: Batch: 38.602586ms GPU, 14.98s total GPU, 14.98s total wall, 388x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 53.229124ms GPU, 53.245918ms CPU, 15.01s total GPU, 15.04s total wall, 282x 
Pass: Batch: 53.226858ms GPU, 15.01s total GPU, 15.01s total wall, 282x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 21.524795ms GPU, 21.540917ms CPU, 11.19s total GPU, 11.25s total wall, 520x 
Pass: Batch: 21.511163ms GPU, 11.19s total GPU, 11.19s total wall, 520x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 115.804880ms GPU, 115.822174ms CPU, 15.05s total GPU, 15.07s total wall, 130x 
Pass: Batch: 115.779091ms GPU, 15.05s total GPU, 15.05s total wall, 130x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 43.006421ms GPU, 43.023108ms CPU, 14.97s total GPU, 15.00s total wall, 348x 
Pass: Batch: 42.995280ms GPU, 14.96s total GPU, 14.96s total wall, 348x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 30.074285ms GPU, 30.090630ms CPU, 14.98s total GPU, 15.03s total wall, 498x 
Pass: Batch: 30.058651ms GPU, 14.97s total GPU, 14.97s total wall, 498x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 11.506391ms GPU, 11.522363ms CPU, 4.35s total GPU, 4.39s total wall, 378x 
Pass: Batch: 11.505130ms GPU, 4.35s total GPU, 4.35s total wall, 378x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 78.699734ms GPU, 78.718947ms CPU, 15.03s total GPU, 15.05s total wall, 191x 
Pass: Batch: 78.730408ms GPU, 15.04s total GPU, 15.04s total wall, 191x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 46.289060ms GPU, 46.306485ms CPU, 15.00s total GPU, 15.03s total wall, 324x 
Pass: Batch: 46.230410ms GPU, 14.98s total GPU, 14.98s total wall, 324x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 127.043652ms GPU, 127.060898ms CPU, 15.12s total GPU, 15.13s total wall, 119x 
Pass: Batch: 125.819248ms GPU, 14.97s total GPU, 14.97s total wall, 119x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 43.971221ms GPU, 43.987872ms CPU, 14.99s total GPU, 15.03s total wall, 341x 
Pass: Batch: 43.919595ms GPU, 14.98s total GPU, 14.98s total wall, 341x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 279.598972ms GPU, 279.616782ms CPU, 15.10s total GPU, 15.10s total wall, 54x 
Pass: Batch: 278.828976ms GPU, 15.06s total GPU, 15.06s total wall, 54x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 99.429726ms GPU, 99.446902ms CPU, 15.01s total GPU, 15.03s total wall, 151x 
Pass: Batch: 99.394608ms GPU, 15.01s total GPU, 15.01s total wall, 151x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 10.166741ms GPU, 10.182858ms CPU, 3.60s total GPU, 3.64s total wall, 354x 
Pass: Batch: 10.163067ms GPU, 3.60s total GPU, 3.60s total wall, 354x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.798795ms GPU, 4.814715ms CPU, 2.34s total GPU, 2.39s total wall, 488x 
Pass: Batch: 4.795239ms GPU, 2.34s total GPU, 2.34s total wall, 488x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 16.606219ms GPU, 16.622353ms CPU, 5.31s total GPU, 5.35s total wall, 320x 
Pass: Batch: 16.600320ms GPU, 5.31s total GPU, 5.31s total wall, 320x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 6.910012ms GPU, 6.925962ms CPU, 2.29s total GPU, 2.33s total wall, 332x 
Pass: Batch: 6.906970ms GPU, 2.29s total GPU, 2.29s total wall, 332x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 63.025838ms GPU, 63.042843ms CPU, 15.00s total GPU, 15.03s total wall, 238x 
Pass: Batch: 62.991718ms GPU, 14.99s total GPU, 14.99s total wall, 238x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 23.512963ms GPU, 23.529355ms CPU, 7.29s total GPU, 7.32s total wall, 310x 
Pass: Batch: 23.493820ms GPU, 7.28s total GPU, 7.28s total wall, 310x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 130.883243ms GPU, 130.900700ms CPU, 15.05s total GPU, 15.06s total wall, 115x 
Pass: Batch: 130.826282ms GPU, 15.05s total GPU, 15.05s total wall, 115x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 27.937919ms GPU, 27.954227ms CPU, 14.95s total GPU, 15.00s total wall, 535x 
Pass: Batch: 27.919108ms GPU, 14.94s total GPU, 14.94s total wall, 535x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 64.772749ms GPU, 64.789790ms CPU, 15.03s total GPU, 15.05s total wall, 232x 
Pass: Batch: 64.730186ms GPU, 15.02s total GPU, 15.02s total wall, 232x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 25.506196ms GPU, 25.522119ms CPU, 8.06s total GPU, 8.09s total wall, 316x 
Pass: Batch: 25.502499ms GPU, 8.06s total GPU, 8.06s total wall, 316x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 148.400707ms GPU, 148.418142ms CPU, 15.14s total GPU, 15.15s total wall, 102x 
Pass: Batch: 148.295732ms GPU, 15.13s total GPU, 15.13s total wall, 102x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 56.708832ms GPU, 56.725790ms CPU, 15.03s total GPU, 15.06s total wall, 265x 
Pass: Batch: 56.689735ms GPU, 15.02s total GPU, 15.02s total wall, 265x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 197.153479ms GPU, 197.170065ms CPU, 15.18s total GPU, 15.19s total wall, 77x 
Pass: Batch: 197.134044ms GPU, 15.18s total GPU, 15.18s total wall, 77x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 70.789105ms GPU, 70.805685ms CPU, 15.01s total GPU, 15.03s total wall, 212x 
Pass: Batch: 70.783376ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 261.866937ms GPU, 261.883914ms CPU, 15.19s total GPU, 15.19s total wall, 58x 
Pass: Batch: 261.893382ms GPU, 15.19s total GPU, 15.19s total wall, 58x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 93.922920ms GPU, 93.938652ms CPU, 15.03s total GPU, 15.04s total wall, 160x 
Pass: Batch: 93.898987ms GPU, 15.02s total GPU, 15.02s total wall, 160x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 12.344222ms GPU, 12.359754ms CPU, 4.74s total GPU, 4.78s total wall, 384x 
Pass: Batch: 12.343270ms GPU, 4.74s total GPU, 4.74s total wall, 384x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 5.690502ms GPU, 5.706096ms CPU, 2.29s total GPU, 2.33s total wall, 402x 
Pass: Batch: 5.665863ms GPU, 2.28s total GPU, 2.28s total wall, 402x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 20.921918ms GPU, 20.937980ms CPU, 8.62s total GPU, 8.66s total wall, 412x 
Pass: Batch: 20.919386ms GPU, 8.62s total GPU, 8.62s total wall, 412x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 8.858427ms GPU, 8.873868ms CPU, 5.16s total GPU, 5.21s total wall, 582x 
Pass: Batch: 8.856562ms GPU, 5.15s total GPU, 5.15s total wall, 582x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 |                 uFP64 | 16384 |    239x |  62.868 ms | 0.01% |  62.852 ms | 0.01% | 260.675K |    239x |  62.818 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    326x |  22.763 ms | 0.02% |  22.748 ms | 0.02% | 720.239K |    326x |  22.728 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |    115x | 130.612 ms | 0.32% | 130.596 ms | 0.32% | 501.824K |    115x | 130.613 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    536x |  27.899 ms | 0.15% |  27.883 ms | 0.15% |   2.350M |    536x |  27.867 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     48x | 313.408 ms | 0.57% | 313.390 ms | 0.57% |  52.280K |     48x | 313.567 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    140x | 107.579 ms | 0.00% | 107.562 ms | 0.00% | 152.322K |    140x | 107.553 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |     25x | 607.188 ms | 2.51% | 607.170 ms | 2.51% | 107.937K |     25x | 608.643 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     75x | 202.426 ms | 0.39% | 202.408 ms | 0.39% | 323.781K |     74x | 202.729 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    348x |  43.108 ms | 0.01% |  43.092 ms | 0.01% | 380.214K |    348x |  43.080 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    304x |  14.543 ms | 0.01% |  14.527 ms | 0.00% |   1.128M |    304x |  14.524 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |    163x |  92.490 ms | 0.09% |  92.472 ms | 0.09% | 708.710K |    163x |  92.471 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    580x |  19.029 ms | 0.10% |  19.013 ms | 0.10% |   3.447M |    580x |  19.009 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |           Native_FP64 | 16384 |    346x |  30.080 ms | 0.05% |  30.063 ms | 0.05% | 544.987K |    346x |  30.056 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    330x |  11.524 ms | 0.01% |  11.507 ms | 0.01% |   1.424M |    330x |  11.505 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |    146x | 103.007 ms | 0.01% | 102.990 ms | 0.01% | 636.334K |    146x | 102.982 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    388x |  38.621 ms | 0.01% |  38.604 ms | 0.01% |   1.698M |    388x |  38.603 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    282x |  53.246 ms | 0.01% |  53.229 ms | 0.01% | 307.801K |    282x |  53.227 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    520x |  21.541 ms | 0.01% |  21.525 ms | 0.01% | 761.169K |    520x |  21.511 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    130x | 115.822 ms | 0.28% | 115.805 ms | 0.28% | 565.917K |    130x | 115.779 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    348x |  43.023 ms | 0.26% |  43.006 ms | 0.26% |   1.524M |    348x |  42.995 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    498x |  30.091 ms | 0.17% |  30.074 ms | 0.17% | 544.784K |    498x |  30.059 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    378x |  11.522 ms | 0.04% |  11.506 ms | 0.03% |   1.424M |    378x |  11.505 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    191x |  78.719 ms | 0.04% |  78.700 ms | 0.04% | 832.735K |    191x |  78.730 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  63.3% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    324x |  46.306 ms | 0.60% |  46.289 ms | 0.60% |   1.416M |    324x |  46.230 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    119x | 127.061 ms | 2.92% | 127.044 ms | 2.93% | 128.964K |    119x | 125.819 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    341x |  43.988 ms | 0.01% |  43.971 ms | 0.01% | 372.607K |    341x |  43.920 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     54x | 279.617 ms | 0.79% | 279.599 ms | 0.79% | 234.393K |     54x | 278.829 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    151x |  99.447 ms | 0.32% |  99.430 ms | 0.32% | 659.119K |    151x |  99.395 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    354x |  10.183 ms | 0.01% |  10.167 ms | 0.01% |   1.612M |    354x |  10.163 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    488x |   4.815 ms | 0.03% |   4.799 ms | 0.03% |   3.414M |    488x |   4.795 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    320x |  16.622 ms | 0.05% |  16.606 ms | 0.05% |   3.946M |    320x |  16.600 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    332x |   6.926 ms | 0.03% |   6.910 ms | 0.02% |   9.484M |    332x |   6.907 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |          uFP64_native | 16384 |    238x |  63.043 ms | 0.01% |  63.026 ms | 0.01% | 259.957K |    238x |  62.992 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    310x |  23.529 ms | 0.01% |  23.513 ms | 0.01% | 696.807K |    310x |  23.494 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |    115x | 130.901 ms | 0.13% | 130.883 ms | 0.13% | 500.721K |    115x | 130.826 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    535x |  27.954 ms | 0.16% |  27.938 ms | 0.16% |   2.346M |    535x |  27.919 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    232x |  64.790 ms | 0.01% |  64.773 ms | 0.01% | 252.946K |    232x |  64.730 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    316x |  25.522 ms | 0.01% |  25.506 ms | 0.01% | 642.354K |    316x |  25.502 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |    102x | 148.418 ms | 0.35% | 148.401 ms | 0.35% | 441.615K |    102x | 148.296 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    265x |  56.726 ms | 0.29% |  56.709 ms | 0.29% |   1.156M |    265x |  56.690 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |             SoftFloat | 16384 |     77x | 197.170 ms | 0.01% | 197.153 ms | 0.01% |  83.103K |     77x | 197.134 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    212x |  70.806 ms | 0.01% |  70.789 ms | 0.01% | 231.448K |    212x |  70.783 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     58x | 261.884 ms | 0.02% | 261.867 ms | 0.02% | 250.265K |     58x | 261.893 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |    160x |  93.939 ms | 0.03% |  93.923 ms | 0.03% | 697.764K |    160x |  93.899 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    384x |  12.360 ms | 0.12% |  12.344 ms | 0.12% |   1.327M |    384x |  12.343 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    402x |   5.706 ms | 0.20% |   5.691 ms | 0.20% |   2.879M |    402x |   5.666 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    412x |  20.938 ms | 0.06% |  20.922 ms | 0.06% |   3.132M |    412x |  20.919 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    582x |   8.874 ms | 0.09% |   8.858 ms | 0.08% |   7.398M |    582x |   8.857 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
