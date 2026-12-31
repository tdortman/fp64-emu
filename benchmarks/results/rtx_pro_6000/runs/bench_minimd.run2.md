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
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 18.435265ms GPU, 19.013739ms CPU, 6.64s total GPU, 6.88s total wall, 360x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 37.675803ms GPU, 38.404214ms CPU, 13.64s total GPU, 13.93s total wall, 362x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 16.484289ms GPU, 17.065557ms CPU, 6.10s total GPU, 6.35s total wall, 370x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 35.706783ms GPU, 36.434847ms CPU, 14.68s total GPU, 15.01s total wall, 411x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 24.471490ms GPU, 25.047397ms CPU, 7.64s total GPU, 7.84s total wall, 312x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 46.787810ms GPU, 47.510392ms CPU, 14.78s total GPU, 15.04s total wall, 316x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.548962ms GPU, 5.124581ms CPU, 1.63s total GPU, 1.87s total wall, 358x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.880128ms GPU, 9.601278ms CPU, 3.07s total GPU, 3.35s total wall, 346x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 8.669418ms GPU, 9.247355ms CPU, 3.47s total GPU, 3.73s total wall, 400x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 26.711702ms GPU, 27.439560ms CPU, 8.76s total GPU, 9.03s total wall, 328x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 12.104198ms GPU, 12.686513ms CPU, 4.24s total GPU, 4.47s total wall, 350x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 21.750625ms GPU, 22.476735ms CPU, 11.44s total GPU, 11.87s total wall, 526x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 34.240636ms GPU, 34.821723ms CPU, 14.72s total GPU, 15.01s total wall, 430x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 56.552271ms GPU, 57.274602ms CPU, 14.82s total GPU, 15.03s total wall, 262x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 31.985904ms GPU, 32.563664ms CPU, 11.51s total GPU, 11.75s total wall, 360x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 50.236141ms GPU, 50.957950ms CPU, 14.77s total GPU, 15.01s total wall, 294x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 8.333294ms GPU, 9.138644ms CPU, 3.88s total GPU, 4.30s total wall, 466x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 14.881245ms GPU, 16.038203ms CPU, 7.77s total GPU, 8.42s total wall, 522x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 10.319276ms GPU, 10.899528ms CPU, 3.51s total GPU, 3.74s total wall, 340x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 18.237089ms GPU, 18.961220ms CPU, 7.40s total GPU, 7.73s total wall, 406x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 10.396550ms GPU, 10.977622ms CPU, 3.95s total GPU, 4.21s total wall, 380x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 18.605675ms GPU, 19.330837ms CPU, 8.07s total GPU, 8.43s total wall, 434x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 15.637158ms GPU, 16.212559ms CPU, 5.00s total GPU, 5.22s total wall, 320x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 26.458390ms GPU, 27.181107ms CPU, 9.26s total GPU, 9.54s total wall, 350x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    360x | 19.014 ms | 0.04% | 18.435 ms | 0.02% | 173.580M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    362x | 38.404 ms | 0.03% | 37.676 ms | 0.03% |  84.935M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    370x | 17.066 ms | 0.03% | 16.484 ms | 0.03% | 194.124M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    411x | 36.435 ms | 0.15% | 35.707 ms | 0.15% |  89.619M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    312x | 25.047 ms | 0.02% | 24.471 ms | 0.02% | 130.764M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    316x | 47.510 ms | 0.03% | 46.788 ms | 0.03% |  68.394M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    358x |  5.125 ms | 0.06% |  4.549 ms | 0.05% | 703.457M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    346x |  9.601 ms | 0.06% |  8.880 ms | 0.06% | 360.355M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    400x |  9.247 ms | 0.05% |  8.669 ms | 0.05% | 369.114M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    328x | 27.440 ms | 0.02% | 26.712 ms | 0.02% | 119.798M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |            uFP64_fast |   3200000 |    350x | 12.687 ms | 0.03% | 12.104 ms | 0.02% | 264.371M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    526x | 22.477 ms | 0.15% | 21.751 ms | 0.16% | 147.122M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    430x | 34.822 ms | 0.17% | 34.241 ms | 0.18% |  93.456M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |    262x | 57.275 ms | 0.15% | 56.552 ms | 0.15% |  56.585M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    360x | 32.564 ms | 0.02% | 31.986 ms | 0.02% | 100.044M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    294x | 50.958 ms | 0.03% | 50.236 ms | 0.03% |  63.699M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    466x |  9.139 ms | 0.18% |  8.333 ms | 0.19% | 384.002M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    522x | 16.038 ms | 0.14% | 14.881 ms | 0.15% | 215.036M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    340x | 10.900 ms | 0.04% | 10.319 ms | 0.03% | 310.099M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    406x | 18.961 ms | 0.09% | 18.237 ms | 0.09% | 175.467M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    380x | 10.978 ms | 0.09% | 10.397 ms | 0.09% | 307.794M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    434x | 19.331 ms | 0.07% | 18.606 ms | 0.07% | 171.991M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |           Native_FP64 |   3200000 |    320x | 16.213 ms | 0.02% | 15.637 ms | 0.02% | 204.641M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    350x | 27.181 ms | 0.02% | 26.458 ms | 0.01% | 120.945M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
