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
Pass: Cold: 16.504189ms GPU, 17.117283ms CPU, 9.84s total GPU, 10.24s total wall, 596x 
Run:  [2/22] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 26.501865ms GPU, 27.281219ms CPU, 14.36s total GPU, 14.82s total wall, 542x 
Run:  [3/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 16.327062ms GPU, 16.941857ms CPU, 7.58s total GPU, 7.89s total wall, 464x 
Run:  [4/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 24.780240ms GPU, 25.552200ms CPU, 13.48s total GPU, 13.93s total wall, 544x 
Run:  [5/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_pure]
Pass: Cold: 16.568646ms GPU, 17.182331ms CPU, 5.73s total GPU, 5.97s total wall, 346x 
Run:  [6/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_pure]
Pass: Cold: 24.972801ms GPU, 25.747786ms CPU, 14.53s total GPU, 15.02s total wall, 582x 
Run:  [7/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 11.262667ms GPU, 12.102077ms CPU, 4.41s total GPU, 4.77s total wall, 392x 
Run:  [8/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 18.770017ms GPU, 19.999600ms CPU, 10.21s total GPU, 10.91s total wall, 544x 
Run:  [9/22] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 34.673413ms GPU, 35.285528ms CPU, 14.74s total GPU, 15.02s total wall, 425x 
Run:  [10/22] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 49.546965ms GPU, 50.341944ms CPU, 14.76s total GPU, 15.02s total wall, 298x 
Run:  [11/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 20.990780ms GPU, 21.605439ms CPU, 7.22s total GPU, 7.45s total wall, 344x 
Run:  [12/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 32.923103ms GPU, 33.700858ms CPU, 13.17s total GPU, 13.51s total wall, 400x 
Run:  [13/22] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 9.261777ms GPU, 9.871868ms CPU, 3.35s total GPU, 3.60s total wall, 362x 
Run:  [14/22] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 25.344893ms GPU, 26.122428ms CPU, 8.72s total GPU, 9.01s total wall, 344x 
Run:  [15/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 6.080326ms GPU, 6.694915ms CPU, 4.67s total GPU, 5.19s total wall, 768x 
Run:  [16/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 9.871172ms GPU, 10.647875ms CPU, 3.34s total GPU, 3.62s total wall, 338x 
Run:  [17/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 30.010536ms GPU, 30.625313ms CPU, 13.86s total GPU, 14.18s total wall, 462x 
Run:  [18/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 49.043854ms GPU, 49.824086ms CPU, 14.76s total GPU, 15.02s total wall, 301x 
Run:  [19/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 19.175197ms GPU, 19.786793ms CPU, 8.44s total GPU, 8.73s total wall, 440x 
Run:  [20/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 36.474615ms GPU, 37.250389ms CPU, 14.66s total GPU, 15.00s total wall, 402x 
Run:  [21/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 21.165100ms GPU, 21.779245ms CPU, 8.80s total GPU, 9.09s total wall, 416x 
Run:  [22/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 37.886561ms GPU, 38.659124ms CPU, 14.70s total GPU, 15.02s total wall, 388x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise  | GPU Time  | Noise  |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|--------|-----------|--------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |           Native_FP64 |   3200000 |    596x | 17.117 ms |  0.30% | 16.504 ms |  0.18% | 193.890M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    542x | 27.281 ms |  0.21% | 26.502 ms |  0.02% | 120.746M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    464x | 16.942 ms |  0.28% | 16.327 ms |  0.13% | 195.994M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    544x | 25.552 ms |  0.23% | 24.780 ms |  0.06% | 129.135M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_pure |   3200000 |    346x | 17.182 ms |  0.27% | 16.569 ms |  0.06% | 193.136M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |            uFP64_pure |   3200000 |    582x | 25.748 ms |  0.22% | 24.973 ms |  0.07% | 128.139M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    392x | 12.102 ms |  0.51% | 11.263 ms |  0.12% | 284.125M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    544x | 20.000 ms | 28.33% | 18.770 ms | 30.18% | 170.485M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    425x | 35.286 ms |  0.23% | 34.673 ms |  0.20% |  92.290M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    298x | 50.342 ms |  0.51% | 49.547 ms |  0.48% |  64.585M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    344x | 21.605 ms |  0.21% | 20.991 ms |  0.05% | 152.448M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    400x | 33.701 ms |  0.18% | 32.923 ms |  0.04% |  97.196M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    362x |  9.872 ms |  0.47% |  9.262 ms |  0.15% | 345.506M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    344x | 26.122 ms |  0.21% | 25.345 ms |  0.02% | 126.258M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    768x |  6.695 ms |  0.69% |  6.080 ms |  0.24% | 526.288M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    338x | 10.648 ms |  0.50% |  9.871 ms |  0.07% | 324.176M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    462x | 30.625 ms |  0.15% | 30.011 ms |  0.06% | 106.629M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    301x | 49.824 ms |  0.19% | 49.044 ms |  0.16% |  65.248M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    440x | 19.787 ms |  0.25% | 19.175 ms |  0.05% | 166.882M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    402x | 37.250 ms |  0.35% | 36.475 ms |  0.32% |  87.732M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    416x | 21.779 ms |  0.24% | 21.165 ms |  0.10% | 151.192M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    388x | 38.659 ms |  0.19% | 37.887 ms |  0.15% |  84.463M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
