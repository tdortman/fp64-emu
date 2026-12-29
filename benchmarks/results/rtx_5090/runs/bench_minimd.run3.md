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
Pass: Cold: 14.088350ms GPU, 14.716560ms CPU, 5.92s total GPU, 6.21s total wall, 420x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.726715ms GPU, 31.519723ms CPU, 12.35s total GPU, 12.70s total wall, 402x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 14.052070ms GPU, 14.679846ms CPU, 5.03s total GPU, 5.28s total wall, 358x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 23.807914ms GPU, 24.594888ms CPU, 14.50s total GPU, 15.02s total wall, 609x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 10.271624ms GPU, 10.898023ms CPU, 3.43s total GPU, 3.66s total wall, 334x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 18.729496ms GPU, 19.519371ms CPU, 7.12s total GPU, 7.44s total wall, 380x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 7.413159ms GPU, 8.274560ms CPU, 4.09s total GPU, 4.60s total wall, 552x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 13.206363ms GPU, 14.465559ms CPU, 8.95s total GPU, 9.85s total wall, 678x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 9.051585ms GPU, 9.675911ms CPU, 3.42s total GPU, 3.68s total wall, 378x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 16.444001ms GPU, 17.232010ms CPU, 5.72s total GPU, 6.02s total wall, 348x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 8.872918ms GPU, 9.499085ms CPU, 3.53s total GPU, 3.81s total wall, 398x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 15.920460ms GPU, 16.708903ms CPU, 5.60s total GPU, 5.91s total wall, 352x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 15.762715ms GPU, 16.390756ms CPU, 6.71s total GPU, 7.01s total wall, 426x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 32.437203ms GPU, 33.228141ms CPU, 13.56s total GPU, 13.92s total wall, 418x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 7.727893ms GPU, 8.351590ms CPU, 2.84s total GPU, 3.10s total wall, 368x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 23.918173ms GPU, 24.708288ms CPU, 8.75s total GPU, 9.07s total wall, 366x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 21.129767ms GPU, 21.754799ms CPU, 6.80s total GPU, 7.03s total wall, 322x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 40.529454ms GPU, 41.317438ms CPU, 14.71s total GPU, 15.02s total wall, 363x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 29.604848ms GPU, 30.232306ms CPU, 14.68s total GPU, 15.03s total wall, 496x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 49.115898ms GPU, 49.913851ms CPU, 14.78s total GPU, 15.04s total wall, 301x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.990922ms GPU, 4.613425ms CPU, 1.59s total GPU, 1.86s total wall, 398x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.838140ms GPU, 8.630274ms CPU, 2.73s total GPU, 3.03s total wall, 348x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 27.620268ms GPU, 28.246132ms CPU, 9.28s total GPU, 9.51s total wall, 336x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 43.341014ms GPU, 44.129194ms CPU, 14.74s total GPU, 15.03s total wall, 340x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    420x | 14.717 ms | 0.35% | 14.088 ms | 0.22% | 227.138M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    402x | 31.520 ms | 0.18% | 30.727 ms | 0.04% | 104.144M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k |           Native_FP64 |   3200000 |    358x | 14.680 ms | 0.30% | 14.052 ms | 0.04% | 227.724M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    609x | 24.595 ms | 0.32% | 23.808 ms | 0.25% | 134.409M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    334x | 10.898 ms | 0.46% | 10.272 ms | 0.28% | 311.538M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    380x | 19.519 ms | 0.29% | 18.729 ms | 0.13% | 170.854M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    552x |  8.275 ms | 0.79% |  7.413 ms | 0.41% | 431.665M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    678x | 14.466 ms | 0.70% | 13.206 ms | 0.33% | 242.307M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    378x |  9.676 ms | 0.44% |  9.052 ms | 0.08% | 353.529M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    348x | 17.232 ms | 0.39% | 16.444 ms | 0.25% | 194.600M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    398x |  9.499 ms | 0.44% |  8.873 ms | 0.09% | 360.648M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    352x | 16.709 ms | 0.34% | 15.920 ms | 0.15% | 200.999M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    426x | 16.391 ms | 0.27% | 15.763 ms | 0.06% | 203.011M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    418x | 33.228 ms | 0.20% | 32.437 ms | 0.08% |  98.652M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    368x |  8.352 ms | 0.53% |  7.728 ms | 0.13% | 414.084M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    366x | 24.708 ms | 0.21% | 23.918 ms | 0.01% | 133.789M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    322x | 21.755 ms | 0.25% | 21.130 ms | 0.18% | 151.445M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    363x | 41.317 ms | 0.13% | 40.529 ms | 0.04% |  78.955M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    496x | 30.232 ms | 0.29% | 29.605 ms | 0.26% | 108.090M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |    301x | 49.914 ms | 0.16% | 49.116 ms | 0.13% |  65.152M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    398x |  4.613 ms | 0.98% |  3.991 ms | 0.41% | 801.820M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    348x |  8.630 ms | 0.64% |  7.838 ms | 0.11% | 408.260M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |             SoftFloat |   3200000 |    336x | 28.246 ms | 0.28% | 27.620 ms | 0.25% | 115.857M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    340x | 44.129 ms | 0.13% | 43.341 ms | 0.03% |  73.833M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
