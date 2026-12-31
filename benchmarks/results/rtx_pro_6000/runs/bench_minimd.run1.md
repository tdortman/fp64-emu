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
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 15.634829ms GPU, 16.218561ms CPU, 4.97s total GPU, 5.19s total wall, 318x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 26.454097ms GPU, 27.184693ms CPU, 10.58s total GPU, 10.91s total wall, 400x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 10.486542ms GPU, 11.068096ms CPU, 4.26s total GPU, 4.53s total wall, 406x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 18.746462ms GPU, 19.471635ms CPU, 8.92s total GPU, 9.31s total wall, 476x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 10.316438ms GPU, 10.895421ms CPU, 3.57s total GPU, 3.80s total wall, 346x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 18.352048ms GPU, 19.075602ms CPU, 6.90s total GPU, 7.21s total wall, 376x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 8.381268ms GPU, 9.189135ms CPU, 5.23s total GPU, 5.79s total wall, 624x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 14.864583ms GPU, 16.023921ms CPU, 8.89s total GPU, 9.63s total wall, 598x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 31.983235ms GPU, 32.561162ms CPU, 12.22s total GPU, 12.47s total wall, 382x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 50.255561ms GPU, 50.977890ms CPU, 14.78s total GPU, 15.01s total wall, 294x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 34.224943ms GPU, 34.802417ms CPU, 14.72s total GPU, 15.00s total wall, 430x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 56.495409ms GPU, 57.219040ms CPU, 14.80s total GPU, 15.01s total wall, 262x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 12.105151ms GPU, 12.683180ms CPU, 3.92s total GPU, 4.14s total wall, 324x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 21.767568ms GPU, 22.486734ms CPU, 13.89s total GPU, 14.40s total wall, 638x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 8.669282ms GPU, 9.243084ms CPU, 2.90s total GPU, 3.12s total wall, 334x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 26.712947ms GPU, 27.432102ms CPU, 12.29s total GPU, 12.66s total wall, 460x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.571890ms GPU, 5.146256ms CPU, 1.93s total GPU, 2.21s total wall, 422x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.931630ms GPU, 9.650783ms CPU, 4.34s total GPU, 4.73s total wall, 486x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 24.569318ms GPU, 25.145577ms CPU, 9.34s total GPU, 9.59s total wall, 380x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 46.954901ms GPU, 47.676623ms CPU, 14.79s total GPU, 15.05s total wall, 315x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 16.483180ms GPU, 17.058770ms CPU, 7.62s total GPU, 7.92s total wall, 462x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 35.727481ms GPU, 36.447850ms CPU, 12.72s total GPU, 13.01s total wall, 356x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 18.435889ms GPU, 19.012026ms CPU, 11.43s total GPU, 11.84s total wall, 620x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 37.527222ms GPU, 38.254712ms CPU, 12.91s total GPU, 13.19s total wall, 344x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |           Native_FP64 |   3200000 |    318x | 16.219 ms | 0.02% | 15.635 ms | 0.02% | 204.671M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    400x | 27.185 ms | 0.02% | 26.454 ms | 0.01% | 120.964M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    406x | 11.068 ms | 0.16% | 10.487 ms | 0.17% | 305.153M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    476x | 19.472 ms | 0.05% | 18.746 ms | 0.05% | 170.699M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    346x | 10.895 ms | 0.04% | 10.316 ms | 0.03% | 310.185M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    376x | 19.076 ms | 0.04% | 18.352 ms | 0.03% | 174.367M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    624x |  9.189 ms | 0.24% |  8.381 ms | 0.26% | 381.804M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    598x | 16.024 ms | 0.13% | 14.865 ms | 0.14% | 215.277M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    382x | 32.561 ms | 0.02% | 31.983 ms | 0.02% | 100.052M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    294x | 50.978 ms | 0.02% | 50.256 ms | 0.02% |  63.675M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    430x | 34.802 ms | 0.17% | 34.225 ms | 0.17% |  93.499M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |    262x | 57.219 ms | 0.13% | 56.495 ms | 0.13% |  56.642M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    324x | 12.683 ms | 0.03% | 12.105 ms | 0.02% | 264.350M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    638x | 22.487 ms | 0.24% | 21.768 ms | 0.24% | 147.008M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    334x |  9.243 ms | 0.05% |  8.669 ms | 0.04% | 369.119M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    460x | 27.432 ms | 0.02% | 26.713 ms | 0.02% | 119.792M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    422x |  5.146 ms | 0.06% |  4.572 ms | 0.05% | 699.929M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    486x |  9.651 ms | 0.05% |  8.932 ms | 0.05% | 358.277M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    380x | 25.146 ms | 0.02% | 24.569 ms | 0.02% | 130.244M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    315x | 47.677 ms | 0.03% | 46.955 ms | 0.03% |  68.150M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    462x | 17.059 ms | 0.03% | 16.483 ms | 0.03% | 194.137M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    356x | 36.448 ms | 0.03% | 35.727 ms | 0.03% |  89.567M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    620x | 19.012 ms | 0.02% | 18.436 ms | 0.02% | 173.574M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    344x | 38.255 ms | 0.09% | 37.527 ms | 0.09% |  85.271M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
