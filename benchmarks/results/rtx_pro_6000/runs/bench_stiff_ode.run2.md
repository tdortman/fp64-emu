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
Run:  [1/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 64.922104ms GPU, 64.937583ms CPU, 15.00s total GPU, 15.02s total wall, 231x 
Pass: Batch: 64.887028ms GPU, 14.99s total GPU, 14.99s total wall, 231x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 25.513586ms GPU, 25.528521ms CPU, 8.83s total GPU, 8.86s total wall, 346x 
Pass: Batch: 25.493782ms GPU, 8.82s total GPU, 8.82s total wall, 346x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 148.310495ms GPU, 148.326704ms CPU, 15.13s total GPU, 15.14s total wall, 102x 
Pass: Batch: 148.253573ms GPU, 15.12s total GPU, 15.12s total wall, 102x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 56.733733ms GPU, 56.750858ms CPU, 14.98s total GPU, 15.00s total wall, 264x 
Pass: Batch: 56.699768ms GPU, 14.97s total GPU, 14.97s total wall, 264x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 53.313133ms GPU, 53.329857ms CPU, 14.98s total GPU, 15.01s total wall, 281x 
Pass: Batch: 53.288413ms GPU, 14.97s total GPU, 14.97s total wall, 281x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 21.608267ms GPU, 21.624648ms CPU, 7.17s total GPU, 7.21s total wall, 332x 
Pass: Batch: 21.594023ms GPU, 7.17s total GPU, 7.17s total wall, 332x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 115.862549ms GPU, 115.879910ms CPU, 15.06s total GPU, 15.08s total wall, 130x 
Pass: Batch: 115.795585ms GPU, 15.05s total GPU, 15.05s total wall, 130x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 43.046268ms GPU, 43.062723ms CPU, 14.98s total GPU, 15.02s total wall, 348x 
Pass: Batch: 43.047456ms GPU, 14.98s total GPU, 14.98s total wall, 348x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 126.648300ms GPU, 126.666067ms CPU, 15.07s total GPU, 15.08s total wall, 119x 
Pass: Batch: 126.056660ms GPU, 15.00s total GPU, 15.00s total wall, 119x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 43.891915ms GPU, 43.908422ms CPU, 14.97s total GPU, 15.00s total wall, 341x 
Pass: Batch: 43.853452ms GPU, 14.95s total GPU, 14.95s total wall, 341x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 279.515040ms GPU, 279.532834ms CPU, 15.09s total GPU, 15.10s total wall, 54x 
Pass: Batch: 279.615511ms GPU, 15.10s total GPU, 15.10s total wall, 54x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 99.441682ms GPU, 99.459070ms CPU, 15.02s total GPU, 15.03s total wall, 151x 
Pass: Batch: 99.440943ms GPU, 15.02s total GPU, 15.02s total wall, 151x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 10.166660ms GPU, 10.182730ms CPU, 3.09s total GPU, 3.12s total wall, 304x 
Pass: Batch: 10.163234ms GPU, 3.09s total GPU, 3.09s total wall, 304x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.798217ms GPU, 4.814177ms CPU, 2.10s total GPU, 2.15s total wall, 438x 
Pass: Batch: 4.795144ms GPU, 2.10s total GPU, 2.10s total wall, 438x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 16.607791ms GPU, 16.623942ms CPU, 6.01s total GPU, 6.05s total wall, 362x 
Pass: Batch: 16.601339ms GPU, 6.01s total GPU, 6.01s total wall, 362x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 6.908922ms GPU, 6.924854ms CPU, 2.46s total GPU, 2.50s total wall, 356x 
Pass: Batch: 6.907694ms GPU, 2.46s total GPU, 2.46s total wall, 356x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 12.344632ms GPU, 12.360683ms CPU, 6.30s total GPU, 6.35s total wall, 510x 
Pass: Batch: 12.341497ms GPU, 6.29s total GPU, 6.29s total wall, 510x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 5.686882ms GPU, 5.702550ms CPU, 2.10s total GPU, 2.14s total wall, 370x 
Pass: Batch: 5.666382ms GPU, 2.10s total GPU, 2.10s total wall, 370x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 20.920922ms GPU, 20.937078ms CPU, 9.67s total GPU, 9.71s total wall, 462x 
Pass: Batch: 20.918754ms GPU, 9.66s total GPU, 9.66s total wall, 462x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 8.857875ms GPU, 8.873939ms CPU, 3.58s total GPU, 3.62s total wall, 404x 
Pass: Batch: 8.857073ms GPU, 3.58s total GPU, 3.58s total wall, 404x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 43.092123ms GPU, 43.108460ms CPU, 13.88s total GPU, 13.91s total wall, 322x 
Pass: Batch: 43.083095ms GPU, 13.87s total GPU, 13.87s total wall, 322x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 14.527114ms GPU, 14.543307ms CPU, 4.50s total GPU, 4.54s total wall, 310x 
Pass: Batch: 14.523567ms GPU, 4.50s total GPU, 4.50s total wall, 310x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 92.530334ms GPU, 92.547428ms CPU, 14.99s total GPU, 15.01s total wall, 162x 
Pass: Batch: 92.523254ms GPU, 14.99s total GPU, 14.99s total wall, 162x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 19.012468ms GPU, 19.028587ms CPU, 8.86s total GPU, 8.91s total wall, 466x 
Pass: Batch: 19.008811ms GPU, 8.86s total GPU, 8.86s total wall, 466x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 313.324735ms GPU, 313.343799ms CPU, 15.04s total GPU, 15.04s total wall, 48x 
Pass: Batch: 313.270283ms GPU, 15.04s total GPU, 15.04s total wall, 48x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 107.756114ms GPU, 107.772682ms CPU, 15.09s total GPU, 15.10s total wall, 140x 
Pass: Batch: 107.671454ms GPU, 15.07s total GPU, 15.07s total wall, 140x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 607.908325ms GPU, 607.925650ms CPU, 15.20s total GPU, 15.20s total wall, 25x 
Pass: Batch: 605.845801ms GPU, 15.15s total GPU, 15.15s total wall, 25x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 213.528389ms GPU, 213.544988ms CPU, 15.16s total GPU, 15.17s total wall, 71x 
Pass: Batch: 213.458452ms GPU, 15.16s total GPU, 15.16s total wall, 71x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 197.111485ms GPU, 197.128006ms CPU, 15.18s total GPU, 15.19s total wall, 77x 
Pass: Batch: 197.113569ms GPU, 15.18s total GPU, 15.18s total wall, 77x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 70.797329ms GPU, 70.813544ms CPU, 15.01s total GPU, 15.03s total wall, 212x 
Pass: Batch: 70.790392ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 261.943914ms GPU, 261.962273ms CPU, 15.19s total GPU, 15.20s total wall, 58x 
Pass: Batch: 261.907732ms GPU, 15.19s total GPU, 15.19s total wall, 58x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 93.916792ms GPU, 93.933155ms CPU, 15.03s total GPU, 15.04s total wall, 160x 
Pass: Batch: 93.897002ms GPU, 15.02s total GPU, 15.02s total wall, 160x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 30.073316ms GPU, 30.089475ms CPU, 14.98s total GPU, 15.03s total wall, 498x 
Pass: Batch: 30.057110ms GPU, 14.97s total GPU, 14.97s total wall, 498x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 11.507146ms GPU, 11.523103ms CPU, 5.68s total GPU, 5.74s total wall, 494x 
Pass: Batch: 11.504970ms GPU, 5.68s total GPU, 5.68s total wall, 494x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 78.718085ms GPU, 78.737644ms CPU, 15.04s total GPU, 15.06s total wall, 191x 
Pass: Batch: 78.740240ms GPU, 15.04s total GPU, 15.04s total wall, 191x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 46.215913ms GPU, 46.233354ms CPU, 14.97s total GPU, 15.01s total wall, 324x 
Pass: Batch: 46.139060ms GPU, 14.95s total GPU, 14.95s total wall, 324x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 63.047059ms GPU, 63.064150ms CPU, 15.01s total GPU, 15.03s total wall, 238x 
Pass: Batch: 63.008632ms GPU, 15.00s total GPU, 15.00s total wall, 238x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 23.540580ms GPU, 23.556785ms CPU, 8.85s total GPU, 8.89s total wall, 376x 
Pass: Batch: 23.519309ms GPU, 8.84s total GPU, 8.84s total wall, 376x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 130.935175ms GPU, 130.952352ms CPU, 15.06s total GPU, 15.07s total wall, 115x 
Pass: Batch: 130.878310ms GPU, 15.05s total GPU, 15.05s total wall, 115x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 27.944214ms GPU, 27.960579ms CPU, 14.95s total GPU, 15.01s total wall, 535x 
Pass: Batch: 27.927821ms GPU, 14.94s total GPU, 14.94s total wall, 535x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 62.717718ms GPU, 62.733861ms CPU, 14.99s total GPU, 15.01s total wall, 239x 
Pass: Batch: 62.713259ms GPU, 14.99s total GPU, 14.99s total wall, 239x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 22.753489ms GPU, 22.769178ms CPU, 8.19s total GPU, 8.23s total wall, 360x 
Pass: Batch: 22.751124ms GPU, 8.19s total GPU, 8.19s total wall, 360x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 130.436475ms GPU, 130.453250ms CPU, 15.00s total GPU, 15.01s total wall, 115x 
Pass: Batch: 130.489213ms GPU, 15.01s total GPU, 15.01s total wall, 115x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 27.883750ms GPU, 27.899495ms CPU, 14.95s total GPU, 15.00s total wall, 536x 
Pass: Batch: 27.867522ms GPU, 14.94s total GPU, 14.94s total wall, 536x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 30.075152ms GPU, 30.091078ms CPU, 14.98s total GPU, 15.03s total wall, 498x 
Pass: Batch: 30.054753ms GPU, 14.97s total GPU, 14.97s total wall, 498x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 11.505637ms GPU, 11.521202ms CPU, 4.92s total GPU, 4.97s total wall, 428x 
Pass: Batch: 11.504793ms GPU, 4.92s total GPU, 4.92s total wall, 428x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 102.970345ms GPU, 102.987356ms CPU, 15.03s total GPU, 15.05s total wall, 146x 
Pass: Batch: 102.975128ms GPU, 15.03s total GPU, 15.03s total wall, 146x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 38.605089ms GPU, 38.620897ms CPU, 14.05s total GPU, 14.09s total wall, 364x 
Pass: Batch: 38.601795ms GPU, 14.05s total GPU, 14.05s total wall, 364x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    231x |  64.938 ms | 0.01% |  64.922 ms | 0.01% | 252.364K |    231x |  64.887 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    346x |  25.529 ms | 0.01% |  25.514 ms | 0.01% | 642.168K |    346x |  25.494 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |    102x | 148.327 ms | 0.41% | 148.310 ms | 0.41% | 441.884K |    102x | 148.254 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    264x |  56.751 ms | 0.27% |  56.734 ms | 0.27% |   1.155M |    264x |  56.700 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    281x |  53.330 ms | 0.01% |  53.313 ms | 0.01% | 307.316K |    281x |  53.288 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    332x |  21.625 ms | 0.01% |  21.608 ms | 0.01% | 758.228K |    332x |  21.594 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    130x | 115.880 ms | 0.29% | 115.863 ms | 0.29% | 565.636K |    130x | 115.796 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    348x |  43.063 ms | 0.27% |  43.046 ms | 0.27% |   1.522M |    348x |  43.047 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    119x | 126.666 ms | 3.12% | 126.648 ms | 3.12% | 129.366K |    119x | 126.057 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    341x |  43.908 ms | 0.01% |  43.892 ms | 0.01% | 373.281K |    341x |  43.853 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     54x | 279.533 ms | 0.75% | 279.515 ms | 0.75% | 234.463K |     54x | 279.616 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    151x |  99.459 ms | 0.29% |  99.442 ms | 0.29% | 659.040K |    151x |  99.441 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    304x |  10.183 ms | 0.01% |  10.167 ms | 0.01% |   1.612M |    304x |  10.163 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    438x |   4.814 ms | 0.03% |   4.798 ms | 0.02% |   3.415M |    438x |   4.795 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    362x |  16.624 ms | 0.07% |  16.608 ms | 0.07% |   3.946M |    362x |  16.601 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    356x |   6.925 ms | 0.03% |   6.909 ms | 0.02% |   9.486M |    356x |   6.908 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    510x |  12.361 ms | 0.11% |  12.345 ms | 0.11% |   1.327M |    510x |  12.341 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    370x |   5.703 ms | 0.30% |   5.687 ms | 0.30% |   2.881M |    370x |   5.666 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    462x |  20.937 ms | 0.06% |  20.921 ms | 0.06% |   3.133M |    462x |  20.919 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    404x |   8.874 ms | 0.09% |   8.858 ms | 0.09% |   7.399M |    404x |   8.857 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    322x |  43.108 ms | 0.02% |  43.092 ms | 0.02% | 380.209K |    322x |  43.083 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    310x |  14.543 ms | 0.01% |  14.527 ms | 0.00% |   1.128M |    310x |  14.524 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |    162x |  92.547 ms | 0.11% |  92.530 ms | 0.11% | 708.265K |    162x |  92.523 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    466x |  19.029 ms | 0.10% |  19.012 ms | 0.10% |   3.447M |    466x |  19.009 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     48x | 313.344 ms | 0.75% | 313.325 ms | 0.75% |  52.291K |     48x | 313.270 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    140x | 107.773 ms | 0.00% | 107.756 ms | 0.00% | 152.047K |    140x | 107.671 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |     25x | 607.926 ms | 2.16% | 607.908 ms | 2.16% | 107.806K |     25x | 605.846 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     71x | 213.545 ms | 0.14% | 213.528 ms | 0.14% | 306.919K |     71x | 213.458 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |             SoftFloat | 16384 |     77x | 197.128 ms | 0.01% | 197.111 ms | 0.01% |  83.120K |     77x | 197.114 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    212x |  70.814 ms | 0.01% |  70.797 ms | 0.01% | 231.421K |    212x |  70.790 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     58x | 261.962 ms | 0.02% | 261.944 ms | 0.02% | 250.191K |     58x | 261.908 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |    160x |  93.933 ms | 0.02% |  93.917 ms | 0.02% | 697.809K |    160x |  93.897 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    498x |  30.089 ms | 0.16% |  30.073 ms | 0.16% | 544.802K |    498x |  30.057 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    494x |  11.523 ms | 0.03% |  11.507 ms | 0.03% |   1.424M |    494x |  11.505 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    191x |  78.738 ms | 0.03% |  78.718 ms | 0.03% | 832.541K |    191x |  78.740 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  63.3% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    324x |  46.233 ms | 0.56% |  46.216 ms | 0.56% |   1.418M |    324x |  46.139 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |          uFP64_native | 16384 |    238x |  63.064 ms | 0.01% |  63.047 ms | 0.01% | 259.869K |    238x |  63.009 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    376x |  23.557 ms | 0.01% |  23.541 ms | 0.01% | 695.990K |    376x |  23.519 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |    115x | 130.952 ms | 0.24% | 130.935 ms | 0.24% | 500.522K |    115x | 130.878 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    535x |  27.961 ms | 0.16% |  27.944 ms | 0.16% |   2.345M |    535x |  27.928 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 |                 uFP64 | 16384 |    239x |  62.734 ms | 0.01% |  62.718 ms | 0.01% | 261.234K |    239x |  62.713 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    360x |  22.769 ms | 0.01% |  22.753 ms | 0.01% | 720.065K |    360x |  22.751 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |    115x | 130.453 ms | 0.26% | 130.436 ms | 0.26% | 502.436K |    115x | 130.489 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    536x |  27.899 ms | 0.14% |  27.884 ms | 0.14% |   2.350M |    536x |  27.868 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |           Native_FP64 | 16384 |    498x |  30.091 ms | 0.16% |  30.075 ms | 0.16% | 544.769K |    498x |  30.055 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    428x |  11.521 ms | 0.03% |  11.506 ms | 0.03% |   1.424M |    428x |  11.505 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |    146x | 102.987 ms | 0.01% | 102.970 ms | 0.01% | 636.455K |    146x | 102.975 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    364x |  38.621 ms | 0.01% |  38.605 ms | 0.01% |   1.698M |    364x |  38.602 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
