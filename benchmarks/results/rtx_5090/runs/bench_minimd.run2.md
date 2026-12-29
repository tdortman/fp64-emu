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
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 15.757861ms GPU, 16.384969ms CPU, 5.23s total GPU, 5.46s total wall, 332x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 32.448499ms GPU, 33.244439ms CPU, 14.63s total GPU, 15.02s total wall, 451x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.111830ms GPU, 14.739166ms CPU, 5.48s total GPU, 5.74s total wall, 388x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.754181ms GPU, 31.538929ms CPU, 11.44s total GPU, 11.76s total wall, 372x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 21.142862ms GPU, 21.767630ms CPU, 6.77s total GPU, 6.99s total wall, 320x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 40.545816ms GPU, 41.339156ms CPU, 14.72s total GPU, 15.03s total wall, 363x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.961085ms GPU, 4.585764ms CPU, 1.51s total GPU, 1.78s total wall, 382x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.839988ms GPU, 8.632138ms CPU, 2.49s total GPU, 2.77s total wall, 318x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 7.728822ms GPU, 8.359533ms CPU, 2.52s total GPU, 2.75s total wall, 326x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 23.916413ms GPU, 24.703677ms CPU, 7.84s total GPU, 8.12s total wall, 328x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 10.320302ms GPU, 10.947507ms CPU, 3.57s total GPU, 3.81s total wall, 346x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 18.754167ms GPU, 19.543093ms CPU, 7.09s total GPU, 7.41s total wall, 378x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 29.667421ms GPU, 30.290759ms CPU, 14.69s total GPU, 15.03s total wall, 495x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 49.300609ms GPU, 50.098085ms CPU, 14.79s total GPU, 15.05s total wall, 300x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 27.630485ms GPU, 28.259233ms CPU, 10.89s total GPU, 11.16s total wall, 394x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 43.340679ms GPU, 44.129743ms CPU, 14.74s total GPU, 15.03s total wall, 340x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 7.369941ms GPU, 8.238010ms CPU, 3.01s total GPU, 3.39s total wall, 408x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 13.206335ms GPU, 14.462494ms CPU, 7.29s total GPU, 8.02s total wall, 552x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 8.875847ms GPU, 9.505020ms CPU, 3.00s total GPU, 3.24s total wall, 338x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 15.930433ms GPU, 16.721321ms CPU, 5.73s total GPU, 6.04s total wall, 360x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 9.061140ms GPU, 9.685987ms CPU, 3.82s total GPU, 4.12s total wall, 422x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 16.482755ms GPU, 17.273199ms CPU, 12.13s total GPU, 12.76s total wall, 736x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 14.051230ms GPU, 14.676857ms CPU, 4.69s total GPU, 4.92s total wall, 334x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 23.878607ms GPU, 24.670572ms CPU, 8.02s total GPU, 8.31s total wall, 336x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    332x | 16.385 ms | 0.31% | 15.758 ms | 0.19% | 203.073M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    451x | 33.244 ms | 0.18% | 32.448 ms | 0.08% |  98.618M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    388x | 14.739 ms | 0.29% | 14.112 ms | 0.04% | 226.760M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    372x | 31.539 ms | 0.16% | 30.754 ms | 0.04% | 104.051M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    320x | 21.768 ms | 0.19% | 21.143 ms | 0.03% | 151.351M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    363x | 41.339 ms | 0.14% | 40.546 ms | 0.04% |  78.923M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    382x |  4.586 ms | 0.91% |  3.961 ms | 0.11% | 807.859M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    318x |  8.632 ms | 0.64% |  7.840 ms | 0.09% | 408.164M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    326x |  8.360 ms | 0.89% |  7.729 ms | 0.16% | 414.035M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    328x | 24.704 ms | 0.22% | 23.916 ms | 0.02% | 133.799M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |            uFP64_fast |   3200000 |    346x | 10.948 ms | 0.45% | 10.320 ms | 0.19% | 310.068M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    378x | 19.543 ms | 0.27% | 18.754 ms | 0.05% | 170.629M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    495x | 30.291 ms | 0.22% | 29.667 ms | 0.18% | 107.862M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |    300x | 50.098 ms | 0.21% | 49.301 ms | 0.19% |  64.908M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    394x | 28.259 ms | 0.22% | 27.630 ms | 0.16% | 115.814M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    340x | 44.130 ms | 0.13% | 43.341 ms | 0.03% |  73.834M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    408x |  8.238 ms | 0.81% |  7.370 ms | 0.30% | 434.196M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    552x | 14.462 ms | 0.72% | 13.206 ms | 0.33% | 242.308M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    338x |  9.505 ms | 0.47% |  8.876 ms | 0.06% | 360.529M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    360x | 16.721 ms | 0.36% | 15.930 ms | 0.15% | 200.873M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    422x |  9.686 ms | 0.47% |  9.061 ms | 0.08% | 353.156M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    736x | 17.273 ms | 0.35% | 16.483 ms | 0.17% | 194.142M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |           Native_FP64 |   3200000 |    334x | 14.677 ms | 0.30% | 14.051 ms | 0.03% | 227.738M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    336x | 24.671 ms | 0.24% | 23.879 ms | 0.01% | 134.011M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
