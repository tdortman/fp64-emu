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
Run:  [1/22] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 46.022026ms GPU, 46.808882ms CPU, 14.73s total GPU, 15.02s total wall, 320x 
Run:  [2/22] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 76.076026ms GPU, 77.044648ms CPU, 14.83s total GPU, 15.05s total wall, 195x 
Run:  [3/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 30.275311ms GPU, 31.113149ms CPU, 14.56s total GPU, 15.03s total wall, 481x 
Run:  [4/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 56.677482ms GPU, 57.653728ms CPU, 14.74s total GPU, 15.02s total wall, 260x 
Run:  [5/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_pure]
Pass: Cold: 31.241046ms GPU, 32.017421ms CPU, 13.75s total GPU, 14.14s total wall, 440x 
Run:  [6/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_pure]
Pass: Cold: 57.451136ms GPU, 58.462967ms CPU, 14.71s total GPU, 15.00s total wall, 256x 
Run:  [7/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 24.291908ms GPU, 25.335081ms CPU, 9.77s total GPU, 10.23s total wall, 402x 
Run:  [8/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 43.803665ms GPU, 45.272204ms CPU, 14.50s total GPU, 15.02s total wall, 331x 
Run:  [9/22] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 80.124031ms GPU, 80.868177ms CPU, 14.90s total GPU, 15.06s total wall, 186x 
Run:  [10/22] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 124.860612ms GPU, 125.789889ms CPU, 14.98s total GPU, 15.11s total wall, 120x 
Run:  [11/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 38.267568ms GPU, 39.006673ms CPU, 14.69s total GPU, 15.02s total wall, 384x 
Run:  [12/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 68.470874ms GPU, 69.386446ms CPU, 14.79s total GPU, 15.01s total wall, 216x 
Run:  [13/22] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 22.774528ms GPU, 23.518175ms CPU, 7.74s total GPU, 8.03s total wall, 340x 
Run:  [14/22] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 71.090634ms GPU, 72.034226ms CPU, 14.79s total GPU, 15.01s total wall, 208x 
Run:  [15/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 11.206319ms GPU, 11.911329ms CPU, 4.57s total GPU, 4.89s total wall, 408x 
Run:  [16/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 22.192436ms GPU, 23.088064ms CPU, 10.52s total GPU, 10.99s total wall, 474x 
Run:  [17/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 61.753894ms GPU, 62.490191ms CPU, 14.82s total GPU, 15.02s total wall, 240x 
Run:  [18/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 116.623561ms GPU, 117.560278ms CPU, 14.93s total GPU, 15.06s total wall, 128x 
Run:  [19/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 42.173772ms GPU, 42.945926ms CPU, 14.72s total GPU, 15.03s total wall, 349x 
Run:  [20/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 85.972092ms GPU, 86.932264ms CPU, 14.87s total GPU, 15.06s total wall, 173x 
Run:  [21/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 44.087976ms GPU, 44.843731ms CPU, 14.73s total GPU, 15.02s total wall, 334x 
Run:  [22/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 89.725626ms GPU, 90.638353ms CPU, 14.89s total GPU, 15.06s total wall, 166x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA GeForce RTX 5070 Ti

| Workload |        Method         | AtomSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |           Native_FP64 |   3200000 |    320x |  46.809 ms | 0.19% |  46.022 ms | 0.03% |  69.532M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    195x |  77.045 ms | 0.10% |  76.076 ms | 0.03% |  42.063M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    481x |  31.113 ms | 0.66% |  30.275 ms | 0.05% | 105.697M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    260x |  57.654 ms | 0.20% |  56.677 ms | 0.04% |  56.460M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_pure |   3200000 |    440x |  32.017 ms | 0.28% |  31.241 ms | 0.05% | 102.429M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |            uFP64_pure |   3200000 |    256x |  58.463 ms | 0.29% |  57.451 ms | 0.03% |  55.700M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    402x |  25.335 ms | 0.37% |  24.292 ms | 0.06% | 131.731M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    331x |  45.272 ms | 6.62% |  43.804 ms | 6.84% |  73.053M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    186x |  80.868 ms | 0.08% |  80.124 ms | 0.04% |  39.938M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    120x | 125.790 ms | 0.06% | 124.861 ms | 0.03% |  25.629M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    384x |  39.007 ms | 0.14% |  38.268 ms | 0.04% |  83.622M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    216x |  69.386 ms | 0.06% |  68.471 ms | 0.03% |  46.735M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    340x |  23.518 ms | 0.32% |  22.775 ms | 0.05% | 140.508M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    208x |  72.034 ms | 0.14% |  71.091 ms | 0.03% |  45.013M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    408x |  11.911 ms | 0.20% |  11.206 ms | 0.12% | 285.553M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    474x |  23.088 ms | 0.16% |  22.192 ms | 0.08% | 144.193M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    240x |  62.490 ms | 0.09% |  61.754 ms | 0.04% |  51.819M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    128x | 117.560 ms | 0.04% | 116.624 ms | 0.03% |  27.439M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    349x |  42.946 ms | 0.31% |  42.174 ms | 0.04% |  75.877M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    173x |  86.932 ms | 0.18% |  85.972 ms | 0.03% |  37.221M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    334x |  44.844 ms | 0.18% |  44.088 ms | 0.04% |  72.582M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    166x |  90.638 ms | 0.04% |  89.726 ms | 0.03% |  35.664M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
