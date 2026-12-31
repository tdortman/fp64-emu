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
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 13.982416ms GPU, 14.551861ms CPU, 4.53s total GPU, 4.74s total wall, 324x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 23.762088ms GPU, 24.484456ms CPU, 8.08s total GPU, 8.35s total wall, 340x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 9.005190ms GPU, 9.575227ms CPU, 5.01s total GPU, 5.36s total wall, 556x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 16.400224ms GPU, 17.115255ms CPU, 9.68s total GPU, 10.14s total wall, 590x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 8.872546ms GPU, 9.446100ms CPU, 3.53s total GPU, 3.79s total wall, 398x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 15.904592ms GPU, 16.623793ms CPU, 7.28s total GPU, 7.64s total wall, 458x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 7.461163ms GPU, 8.251250ms CPU, 4.00s total GPU, 4.46s total wall, 536x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 13.150110ms GPU, 14.295525ms CPU, 9.07s total GPU, 9.91s total wall, 690x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 27.608451ms GPU, 28.176295ms CPU, 12.26s total GPU, 12.54s total wall, 444x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 43.342588ms GPU, 44.066172ms CPU, 14.74s total GPU, 15.01s total wall, 340x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 29.582810ms GPU, 30.154426ms CPU, 14.70s total GPU, 15.02s total wall, 497x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 49.135608ms GPU, 49.851146ms CPU, 14.79s total GPU, 15.03s total wall, 301x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 10.318171ms GPU, 10.888538ms CPU, 3.90s total GPU, 4.14s total wall, 378x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 18.749657ms GPU, 19.469875ms CPU, 7.76s total GPU, 8.09s total wall, 414x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 7.725729ms GPU, 8.293123ms CPU, 2.70s total GPU, 2.93s total wall, 350x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 23.918074ms GPU, 24.637370ms CPU, 8.23s total GPU, 8.50s total wall, 344x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.944502ms GPU, 4.512757ms CPU, 1.27s total GPU, 1.47s total wall, 322x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.834949ms GPU, 8.553398ms CPU, 2.59s total GPU, 2.84s total wall, 330x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 21.140078ms GPU, 21.712430ms CPU, 9.26s total GPU, 9.54s total wall, 438x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 40.525362ms GPU, 41.243249ms CPU, 14.75s total GPU, 15.04s total wall, 364x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.105988ms GPU, 14.675546ms CPU, 5.22s total GPU, 5.45s total wall, 370x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.755490ms GPU, 31.476645ms CPU, 12.30s total GPU, 12.62s total wall, 400x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 15.763171ms GPU, 16.334262ms CPU, 5.52s total GPU, 5.74s total wall, 350x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 32.450030ms GPU, 33.165446ms CPU, 14.47s total GPU, 14.82s total wall, 446x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |           Native_FP64 |   3200000 |    324x | 14.552 ms | 0.16% | 13.982 ms | 0.02% | 228.859M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    340x | 24.484 ms | 0.11% | 23.762 ms | 0.01% | 134.668M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    556x |  9.575 ms | 0.31% |  9.005 ms | 0.27% | 355.351M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    590x | 17.115 ms | 0.29% | 16.400 ms | 0.28% | 195.119M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    398x |  9.446 ms | 0.28% |  8.873 ms | 0.08% | 360.663M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    458x | 16.624 ms | 0.20% | 15.905 ms | 0.13% | 201.200M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    536x |  8.251 ms | 0.31% |  7.461 ms | 0.13% | 428.888M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    690x | 14.296 ms | 0.45% | 13.150 ms | 0.34% | 243.344M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    444x | 28.176 ms | 0.34% | 27.608 ms | 0.33% | 115.907M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    340x | 44.066 ms | 0.07% | 43.343 ms | 0.03% |  73.830M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    497x | 30.154 ms | 0.22% | 29.583 ms | 0.21% | 108.171M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |    301x | 49.851 ms | 0.13% | 49.136 ms | 0.12% |  65.126M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    378x | 10.889 ms | 0.21% | 10.318 ms | 0.15% | 310.132M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    414x | 19.470 ms | 0.15% | 18.750 ms | 0.05% | 170.670M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    350x |  8.293 ms | 0.23% |  7.726 ms | 0.08% | 414.200M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    344x | 24.637 ms | 0.12% | 23.918 ms | 0.02% | 133.790M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    322x |  4.513 ms | 0.35% |  3.945 ms | 0.07% | 811.256M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    330x |  8.553 ms | 0.41% |  7.835 ms | 0.21% | 408.426M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    438x | 21.712 ms | 0.10% | 21.140 ms | 0.03% | 151.371M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    364x | 41.243 ms | 0.07% | 40.525 ms | 0.03% |  78.963M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    370x | 14.676 ms | 0.16% | 14.106 ms | 0.07% | 226.854M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    400x | 31.477 ms | 0.09% | 30.755 ms | 0.05% | 104.046M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    350x | 16.334 ms | 0.12% | 15.763 ms | 0.07% | 203.005M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    446x | 33.165 ms | 0.12% | 32.450 ms | 0.08% |  98.613M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
