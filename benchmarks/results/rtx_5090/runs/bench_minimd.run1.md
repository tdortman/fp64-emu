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
Pass: Cold: 13.981065ms GPU, 14.609601ms CPU, 7.30s total GPU, 7.66s total wall, 522x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 23.758577ms GPU, 24.561736ms CPU, 9.27s total GPU, 9.61s total wall, 390x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 9.006629ms GPU, 9.630701ms CPU, 3.03s total GPU, 3.26s total wall, 336x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 16.328361ms GPU, 17.115685ms CPU, 6.04s total GPU, 6.36s total wall, 370x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 8.837658ms GPU, 9.462647ms CPU, 2.78s total GPU, 2.99s total wall, 314x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 15.853123ms GPU, 16.643940ms CPU, 6.06s total GPU, 6.38s total wall, 382x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 7.442635ms GPU, 8.312548ms CPU, 4.39s total GPU, 4.94s total wall, 590x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 13.093061ms GPU, 14.356966ms CPU, 6.36s total GPU, 7.01s total wall, 486x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 27.481512ms GPU, 28.107469ms CPU, 12.26s total GPU, 12.57s total wall, 446x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 43.344381ms GPU, 44.140037ms CPU, 14.74s total GPU, 15.03s total wall, 340x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 29.572855ms GPU, 30.198561ms CPU, 14.67s total GPU, 15.01s total wall, 496x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 49.158396ms GPU, 49.939634ms CPU, 14.75s total GPU, 15.00s total wall, 300x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 10.320084ms GPU, 10.949890ms CPU, 3.98s total GPU, 4.25s total wall, 386x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 18.761781ms GPU, 19.553661ms CPU, 7.17s total GPU, 7.50s total wall, 382x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 7.725224ms GPU, 8.348033ms CPU, 2.83s total GPU, 3.08s total wall, 366x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 23.916440ms GPU, 24.709686ms CPU, 7.56s total GPU, 7.83s total wall, 316x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.944724ms GPU, 4.570729ms CPU, 1.66s total GPU, 1.96s total wall, 422x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.836588ms GPU, 8.625473ms CPU, 3.81s total GPU, 4.22s total wall, 486x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 21.142070ms GPU, 21.768438ms CPU, 8.33s total GPU, 8.60s total wall, 394x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 40.527471ms GPU, 41.323255ms CPU, 14.71s total GPU, 15.03s total wall, 363x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.106356ms GPU, 14.730412ms CPU, 5.13s total GPU, 5.39s total wall, 364x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.758106ms GPU, 31.551139ms CPU, 10.58s total GPU, 10.88s total wall, 344x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 15.763540ms GPU, 16.391196ms CPU, 5.86s total GPU, 6.12s total wall, 372x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 32.444989ms GPU, 33.233283ms CPU, 13.89s total GPU, 14.25s total wall, 428x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |           Native_FP64 |   3200000 |    522x | 14.610 ms | 0.49% | 13.981 ms | 0.02% | 228.881M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    390x | 24.562 ms | 0.66% | 23.759 ms | 0.01% | 134.688M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    336x |  9.631 ms | 0.44% |  9.007 ms | 0.20% | 355.294M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    370x | 17.116 ms | 0.35% | 16.328 ms | 0.19% | 195.978M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    314x |  9.463 ms | 0.47% |  8.838 ms | 0.07% | 362.087M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    382x | 16.644 ms | 0.38% | 15.853 ms | 0.20% | 201.853M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    590x |  8.313 ms | 0.75% |  7.443 ms | 0.16% | 429.955M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    486x | 14.357 ms | 0.72% | 13.093 ms | 0.26% | 244.404M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    446x | 28.107 ms | 0.42% | 27.482 ms | 0.37% | 116.442M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    340x | 44.140 ms | 0.13% | 43.344 ms | 0.07% |  73.827M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    496x | 30.199 ms | 0.22% | 29.573 ms | 0.17% | 108.207M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |    300x | 49.940 ms | 0.17% | 49.158 ms | 0.13% |  65.096M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    386x | 10.950 ms | 0.40% | 10.320 ms | 0.11% | 310.075M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    382x | 19.554 ms | 0.28% | 18.762 ms | 0.05% | 170.559M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    366x |  8.348 ms | 0.54% |  7.725 ms | 0.06% | 414.227M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    316x | 24.710 ms | 0.23% | 23.916 ms | 0.02% | 133.799M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    422x |  4.571 ms | 0.95% |  3.945 ms | 0.08% | 811.210M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    486x |  8.625 ms | 0.68% |  7.837 ms | 0.13% | 408.341M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    394x | 21.768 ms | 0.19% | 21.142 ms | 0.03% | 151.357M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    363x | 41.323 ms | 0.14% | 40.527 ms | 0.04% |  78.959M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    364x | 14.730 ms | 0.31% | 14.106 ms | 0.05% | 226.848M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    344x | 31.551 ms | 0.18% | 30.758 ms | 0.04% | 104.038M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    372x | 16.391 ms | 0.27% | 15.764 ms | 0.06% | 203.000M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    428x | 33.233 ms | 0.19% | 32.445 ms | 0.09% |  98.628M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
