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
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 16.479392ms GPU, 17.056632ms CPU, 7.81s total GPU, 8.13s total wall, 474x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 35.714989ms GPU, 36.439313ms CPU, 14.68s total GPU, 15.01s total wall, 411x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 15.637838ms GPU, 16.217238ms CPU, 5.75s total GPU, 6.00s total wall, 368x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 26.456581ms GPU, 27.181236ms CPU, 9.47s total GPU, 9.76s total wall, 358x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 12.103050ms GPU, 12.683134ms CPU, 4.94s total GPU, 5.21s total wall, 408x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 21.738666ms GPU, 22.463551ms CPU, 11.09s total GPU, 11.50s total wall, 510x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 8.340511ms GPU, 9.143267ms CPU, 4.22s total GPU, 4.67s total wall, 506x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 14.877406ms GPU, 16.036509ms CPU, 11.40s total GPU, 12.35s total wall, 766x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 10.488154ms GPU, 11.069831ms CPU, 4.47s total GPU, 4.75s total wall, 426x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 18.656914ms GPU, 19.383673ms CPU, 9.59s total GPU, 10.01s total wall, 514x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 10.253166ms GPU, 10.832476ms CPU, 3.63s total GPU, 3.87s total wall, 354x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 18.240025ms GPU, 18.965326ms CPU, 8.83s total GPU, 9.22s total wall, 484x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 18.354550ms GPU, 18.935372ms CPU, 6.68s total GPU, 6.92s total wall, 364x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 37.517235ms GPU, 38.240796ms CPU, 13.13s total GPU, 13.42s total wall, 350x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 8.669850ms GPU, 9.249889ms CPU, 2.93s total GPU, 3.16s total wall, 338x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 26.712432ms GPU, 27.432663ms CPU, 8.76s total GPU, 9.03s total wall, 328x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 24.569223ms GPU, 25.147254ms CPU, 8.65s total GPU, 8.88s total wall, 352x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 46.836013ms GPU, 47.560261ms CPU, 14.75s total GPU, 15.01s total wall, 315x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 34.238213ms GPU, 34.817754ms CPU, 14.72s total GPU, 15.01s total wall, 430x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 56.491562ms GPU, 57.213931ms CPU, 14.80s total GPU, 15.01s total wall, 262x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.572128ms GPU, 5.148235ms CPU, 1.54s total GPU, 1.76s total wall, 336x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.928192ms GPU, 9.653653ms CPU, 4.11s total GPU, 4.48s total wall, 460x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 31.982850ms GPU, 32.558339ms CPU, 11.32s total GPU, 11.56s total wall, 354x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 50.237545ms GPU, 50.958723ms CPU, 14.77s total GPU, 15.01s total wall, 294x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    474x | 17.057 ms | 0.04% | 16.479 ms | 0.03% | 194.182M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    411x | 36.439 ms | 0.03% | 35.715 ms | 0.03% |  89.598M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k |           Native_FP64 |   3200000 |    368x | 16.217 ms | 0.03% | 15.638 ms | 0.02% | 204.632M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    358x | 27.181 ms | 0.02% | 26.457 ms | 0.01% | 120.953M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    408x | 12.683 ms | 0.03% | 12.103 ms | 0.02% | 264.396M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    510x | 22.464 ms | 0.12% | 21.739 ms | 0.13% | 147.203M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    506x |  9.143 ms | 0.30% |  8.341 ms | 0.32% | 383.670M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    766x | 16.037 ms | 0.14% | 14.877 ms | 0.15% | 215.091M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    426x | 11.070 ms | 0.13% | 10.488 ms | 0.13% | 305.106M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    514x | 19.384 ms | 0.29% | 18.657 ms | 0.30% | 171.518M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    354x | 10.832 ms | 0.25% | 10.253 ms | 0.04% | 312.099M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    484x | 18.965 ms | 0.04% | 18.240 ms | 0.04% | 175.438M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    364x | 18.935 ms | 0.02% | 18.355 ms | 0.02% | 174.344M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    350x | 38.241 ms | 0.02% | 37.517 ms | 0.02% |  85.294M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    338x |  9.250 ms | 0.06% |  8.670 ms | 0.05% | 369.095M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    328x | 27.433 ms | 0.02% | 26.712 ms | 0.01% | 119.794M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    352x | 25.147 ms | 0.02% | 24.569 ms | 0.02% | 130.244M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    315x | 47.560 ms | 0.18% | 46.836 ms | 0.18% |  68.323M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    430x | 34.818 ms | 0.19% | 34.238 ms | 0.19% |  93.463M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |    262x | 57.214 ms | 0.12% | 56.492 ms | 0.12% |  56.646M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    336x |  5.148 ms | 0.06% |  4.572 ms | 0.05% | 699.893M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    460x |  9.654 ms | 0.06% |  8.928 ms | 0.05% | 358.415M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |             SoftFloat |   3200000 |    354x | 32.558 ms | 0.02% | 31.983 ms | 0.02% | 100.054M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    294x | 50.959 ms | 0.02% | 50.238 ms | 0.02% |  63.697M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
