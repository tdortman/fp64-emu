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
Run:  [1/22] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 14.015762ms GPU, 14.638300ms CPU, 9.39s total GPU, 9.85s total wall, 670x 
Run:  [2/22] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 23.761238ms GPU, 24.553400ms CPU, 8.03s total GPU, 8.32s total wall, 338x 
Run:  [3/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 8.829732ms GPU, 9.453659ms CPU, 3.13s total GPU, 3.37s total wall, 354x 
Run:  [4/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 15.978031ms GPU, 16.760130ms CPU, 5.53s total GPU, 5.82s total wall, 346x 
Run:  [5/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_pure]
Pass: Cold: 9.076639ms GPU, 9.698669ms CPU, 3.85s total GPU, 4.14s total wall, 424x 
Run:  [6/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_pure]
Pass: Cold: 16.545452ms GPU, 17.331334ms CPU, 6.02s total GPU, 6.33s total wall, 364x 
Run:  [7/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 7.214337ms GPU, 8.079440ms CPU, 4.18s total GPU, 4.73s total wall, 580x 
Run:  [8/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 12.751211ms GPU, 14.000667ms CPU, 7.80s total GPU, 8.61s total wall, 612x 
Run:  [9/22] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 27.691121ms GPU, 28.313507ms CPU, 13.85s total GPU, 14.19s total wall, 500x 
Run:  [10/22] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 43.413923ms GPU, 44.200816ms CPU, 14.72s total GPU, 15.01s total wall, 339x 
Run:  [11/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 10.328453ms GPU, 10.953699ms CPU, 3.26s total GPU, 3.48s total wall, 316x 
Run:  [12/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 18.816532ms GPU, 19.596852ms CPU, 7.68s total GPU, 8.02s total wall, 408x 
Run:  [13/22] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 7.730105ms GPU, 8.354486ms CPU, 2.54s total GPU, 2.76s total wall, 328x 
Run:  [14/22] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 23.925719ms GPU, 24.710346ms CPU, 8.42s total GPU, 8.72s total wall, 352x 
Run:  [15/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.962489ms GPU, 4.581787ms CPU, 1.78s total GPU, 2.08s total wall, 448x 
Run:  [16/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.863669ms GPU, 8.649474ms CPU, 3.08s total GPU, 3.42s total wall, 392x 
Run:  [17/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 21.191632ms GPU, 21.814410ms CPU, 9.49s total GPU, 9.80s total wall, 448x 
Run:  [18/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 40.747099ms GPU, 41.529904ms CPU, 14.71s total GPU, 15.02s total wall, 361x 
Run:  [19/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.128676ms GPU, 14.753264ms CPU, 5.26s total GPU, 5.51s total wall, 372x 
Run:  [20/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.892901ms GPU, 31.677389ms CPU, 11.18s total GPU, 11.49s total wall, 362x 
Run:  [21/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 15.785920ms GPU, 16.405082ms CPU, 5.37s total GPU, 5.60s total wall, 340x 
Run:  [22/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 32.579251ms GPU, 33.368285ms CPU, 11.53s total GPU, 11.84s total wall, 354x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |           Native_FP64 |   3200000 |    670x | 14.638 ms | 0.39% | 14.016 ms | 0.25% | 228.314M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    338x | 24.553 ms | 0.23% | 23.761 ms | 0.01% | 134.673M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    354x |  9.454 ms | 0.47% |  8.830 ms | 0.17% | 362.412M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    346x | 16.760 ms | 0.40% | 15.978 ms | 0.23% | 200.275M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_pure |   3200000 |    424x |  9.699 ms | 0.44% |  9.077 ms | 0.09% | 352.553M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |            uFP64_pure |   3200000 |    364x | 17.331 ms | 0.41% | 16.545 ms | 0.27% | 193.407M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    580x |  8.079 ms | 0.81% |  7.214 ms | 0.15% | 443.561M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    612x | 14.001 ms | 0.66% | 12.751 ms | 0.12% | 250.957M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    500x | 28.314 ms | 0.15% | 27.691 ms | 0.03% | 115.561M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    339x | 44.201 ms | 0.13% | 43.414 ms | 0.03% |  73.709M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    316x | 10.954 ms | 0.43% | 10.328 ms | 0.05% | 309.824M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    408x | 19.597 ms | 0.29% | 18.817 ms | 0.11% | 170.063M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    328x |  8.354 ms | 0.56% |  7.730 ms | 0.14% | 413.966M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    352x | 24.710 ms | 0.22% | 23.926 ms | 0.02% | 133.747M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    448x |  4.582 ms | 0.98% |  3.962 ms | 0.42% | 807.573M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    392x |  8.649 ms | 0.64% |  7.864 ms | 0.22% | 406.935M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    448x | 21.814 ms | 0.22% | 21.192 ms | 0.08% | 151.003M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    361x | 41.530 ms | 0.15% | 40.747 ms | 0.08% |  78.533M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    372x | 14.753 ms | 0.30% | 14.129 ms | 0.05% | 226.490M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    362x | 31.677 ms | 0.18% | 30.893 ms | 0.06% | 103.584M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    340x | 16.405 ms | 0.26% | 15.786 ms | 0.05% | 202.712M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    354x | 33.368 ms | 0.17% | 32.579 ms | 0.06% |  98.222M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
