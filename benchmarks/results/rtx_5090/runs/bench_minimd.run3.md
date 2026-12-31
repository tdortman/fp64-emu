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
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.085923ms GPU, 14.657656ms CPU, 6.68s total GPU, 6.98s total wall, 474x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.697584ms GPU, 31.416981ms CPU, 11.11s total GPU, 11.40s total wall, 362x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 14.051964ms GPU, 14.625546ms CPU, 4.52s total GPU, 4.73s total wall, 322x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 23.799136ms GPU, 24.523401ms CPU, 12.23s total GPU, 12.64s total wall, 514x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 10.276386ms GPU, 10.849303ms CPU, 3.35s total GPU, 3.56s total wall, 326x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 18.742202ms GPU, 19.461719ms CPU, 7.35s total GPU, 7.66s total wall, 392x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 7.398022ms GPU, 8.203547ms CPU, 3.05s total GPU, 3.41s total wall, 412x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 13.188134ms GPU, 14.352139ms CPU, 7.49s total GPU, 8.19s total wall, 568x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 9.077278ms GPU, 9.652111ms CPU, 3.27s total GPU, 3.50s total wall, 360x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 16.460298ms GPU, 17.180906ms CPU, 6.02s total GPU, 6.31s total wall, 366x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 8.875939ms GPU, 9.448320ms CPU, 2.93s total GPU, 3.14s total wall, 330x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 15.938788ms GPU, 16.656980ms CPU, 5.45s total GPU, 5.72s total wall, 342x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 15.763600ms GPU, 16.337055ms CPU, 5.55s total GPU, 5.77s total wall, 352x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 32.416280ms GPU, 33.134128ms CPU, 13.55s total GPU, 13.88s total wall, 418x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 7.726666ms GPU, 8.299679ms CPU, 2.47s total GPU, 2.68s total wall, 320x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 23.920269ms GPU, 24.641427ms CPU, 8.71s total GPU, 8.99s total wall, 364x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 21.134568ms GPU, 21.708190ms CPU, 9.85s total GPU, 10.15s total wall, 466x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 40.529751ms GPU, 41.252279ms CPU, 14.75s total GPU, 15.04s total wall, 364x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 29.590970ms GPU, 30.164223ms CPU, 14.71s total GPU, 15.02s total wall, 497x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 49.093996ms GPU, 49.816774ms CPU, 14.78s total GPU, 15.01s total wall, 301x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.958401ms GPU, 4.527882ms CPU, 1.26s total GPU, 1.46s total wall, 318x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.834731ms GPU, 8.553006ms CPU, 3.07s total GPU, 3.38s total wall, 392x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 27.398088ms GPU, 27.969416ms CPU, 10.03s total GPU, 10.26s total wall, 366x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 43.334484ms GPU, 44.058585ms CPU, 14.73s total GPU, 15.00s total wall, 340x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    474x | 14.658 ms | 0.28% | 14.086 ms | 0.27% | 227.177M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    362x | 31.417 ms | 0.09% | 30.698 ms | 0.03% | 104.243M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k |           Native_FP64 |   3200000 |    322x | 14.626 ms | 0.15% | 14.052 ms | 0.04% | 227.726M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    514x | 24.523 ms | 0.25% | 23.799 ms | 0.24% | 134.459M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    326x | 10.849 ms | 0.24% | 10.276 ms | 0.19% | 311.394M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    392x | 19.462 ms | 0.14% | 18.742 ms | 0.08% | 170.738M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    412x |  8.204 ms | 0.48% |  7.398 ms | 0.13% | 432.548M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    568x | 14.352 ms | 0.41% | 13.188 ms | 0.33% | 242.642M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    360x |  9.652 ms | 0.26% |  9.077 ms | 0.12% | 352.529M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    366x | 17.181 ms | 0.26% | 16.460 ms | 0.23% | 194.407M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    330x |  9.448 ms | 0.30% |  8.876 ms | 0.08% | 360.525M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    342x | 16.657 ms | 0.22% | 15.939 ms | 0.18% | 200.768M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    352x | 16.337 ms | 0.14% | 15.764 ms | 0.06% | 202.999M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    418x | 33.134 ms | 0.10% | 32.416 ms | 0.08% |  98.716M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    320x |  8.300 ms | 0.24% |  7.727 ms | 0.08% | 414.150M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    364x | 24.641 ms | 0.11% | 23.920 ms | 0.02% | 133.778M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    466x | 21.708 ms | 0.19% | 21.135 ms | 0.14% | 151.411M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    364x | 41.252 ms | 0.07% | 40.530 ms | 0.04% |  78.954M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    497x | 30.164 ms | 0.25% | 29.591 ms | 0.24% | 108.141M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |    301x | 49.817 ms | 0.18% | 49.094 ms | 0.18% |  65.181M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    318x |  4.528 ms | 0.36% |  3.958 ms | 0.11% | 808.407M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    392x |  8.553 ms | 0.27% |  7.835 ms | 0.13% | 408.438M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |             SoftFloat |   3200000 |    366x | 27.969 ms | 0.33% | 27.398 ms | 0.33% | 116.796M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    340x | 44.059 ms | 0.07% | 43.334 ms | 0.05% |  73.844M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
