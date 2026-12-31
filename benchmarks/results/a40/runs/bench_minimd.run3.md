# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45221 MiB Free / 45490 MiB Total
* Global Memory Bus Peak: 696 GB/sec (384-bit DDR @7251MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 6144 KiB
* Maximum Active Blocks: 16/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 48.060833ms GPU, 48.862035ms CPU, 14.75s total GPU, 15.01s total wall, 307x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 104.361633ms GPU, 105.382332ms CPU, 14.92s total GPU, 15.08s total wall, 143x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 45.676813ms GPU, 46.453539ms CPU, 14.75s total GPU, 15.02s total wall, 323x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 77.906445ms GPU, 78.889703ms CPU, 14.88s total GPU, 15.08s total wall, 191x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 38.223579ms GPU, 39.013503ms CPU, 14.72s total GPU, 15.04s total wall, 385x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 70.685018ms GPU, 71.688073ms CPU, 14.84s total GPU, 15.06s total wall, 210x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 28.359579ms GPU, 29.467827ms CPU, 14.44s total GPU, 15.02s total wall, 509x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 49.239457ms GPU, 50.860195ms CPU, 14.53s total GPU, 15.02s total wall, 295x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 31.594715ms GPU, 32.385961ms CPU, 14.63s total GPU, 15.02s total wall, 463x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 58.612045ms GPU, 59.614447ms CPU, 14.77s total GPU, 15.03s total wall, 252x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 31.500661ms GPU, 32.291895ms CPU, 14.62s total GPU, 15.00s total wall, 464x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 58.336620ms GPU, 59.339863ms CPU, 14.76s total GPU, 15.03s total wall, 253x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 53.784197ms GPU, 54.584951ms CPU, 14.79s total GPU, 15.02s total wall, 275x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 110.986433ms GPU, 112.002735ms CPU, 14.87s total GPU, 15.01s total wall, 134x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 28.561006ms GPU, 29.335930ms CPU, 10.68s total GPU, 10.99s total wall, 374x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 83.369893ms GPU, 84.352182ms CPU, 14.84s total GPU, 15.02s total wall, 178x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 72.050634ms GPU, 72.845721ms CPU, 14.84s total GPU, 15.02s total wall, 206x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 142.408226ms GPU, 143.417054ms CPU, 14.95s total GPU, 15.06s total wall, 105x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 96.446385ms GPU, 97.225628ms CPU, 14.95s total GPU, 15.08s total wall, 155x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 174.011273ms GPU, 174.997152ms CPU, 14.96s total GPU, 15.05s total wall, 86x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 11.415776ms GPU, 12.207509ms CPU, 5.94s total GPU, 6.37s total wall, 520x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 23.360375ms GPU, 24.362352ms CPU, 14.37s total GPU, 15.01s total wall, 615x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 85.768134ms GPU, 86.545931ms CPU, 14.92s total GPU, 15.07s total wall, 174x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 141.345387ms GPU, 142.329264ms CPU, 14.98s total GPU, 15.09s total wall, 106x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA A40

| Workload |        Method         | AtomSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    307x |  48.862 ms | 0.17% |  48.061 ms | 0.17% |  66.582M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    143x | 105.382 ms | 0.34% | 104.362 ms | 0.35% |  30.663M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k |           Native_FP64 |   3200000 |    323x |  46.454 ms | 0.11% |  45.677 ms | 0.11% |  70.057M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    191x |  78.890 ms | 0.02% |  77.906 ms | 0.01% |  41.075M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    385x |  39.014 ms | 0.44% |  38.224 ms | 0.45% |  83.718M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    210x |  71.688 ms | 0.37% |  70.685 ms | 0.37% |  45.271M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    509x |  29.468 ms | 2.76% |  28.360 ms | 2.87% | 112.837M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    295x |  50.860 ms | 1.26% |  49.239 ms | 1.31% |  64.989M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    463x |  32.386 ms | 0.46% |  31.595 ms | 0.47% | 101.283M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    252x |  59.614 ms | 0.35% |  58.612 ms | 0.35% |  54.596M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    464x |  32.292 ms | 0.30% |  31.501 ms | 0.30% | 101.585M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    253x |  59.340 ms | 0.30% |  58.337 ms | 0.31% |  54.854M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    275x |  54.585 ms | 0.05% |  53.784 ms | 0.04% |  59.497M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    134x | 112.003 ms | 0.41% | 110.986 ms | 0.41% |  28.832M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    374x |  29.336 ms | 0.12% |  28.561 ms | 0.12% | 112.041M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    178x |  84.352 ms | 0.02% |  83.370 ms | 0.01% |  38.383M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    206x |  72.846 ms | 0.41% |  72.051 ms | 0.41% |  44.413M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    105x | 143.417 ms | 0.34% | 142.408 ms | 0.35% |  22.471M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    155x |  97.226 ms | 0.09% |  96.446 ms | 0.09% |  33.179M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |     86x | 174.997 ms | 0.08% | 174.011 ms | 0.08% |  18.390M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    520x |  12.208 ms | 0.54% |  11.416 ms | 0.57% | 280.314M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    615x |  24.362 ms | 0.45% |  23.360 ms | 0.46% | 136.984M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |             SoftFloat |   3200000 |    174x |  86.546 ms | 0.38% |  85.768 ms | 0.38% |  37.310M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    106x | 142.329 ms | 0.16% | 141.345 ms | 0.16% |  22.640M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
