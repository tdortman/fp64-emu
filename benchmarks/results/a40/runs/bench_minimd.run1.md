# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45219 MiB Free / 45490 MiB Total
* Global Memory Bus Peak: 696 GB/sec (384-bit DDR @7251MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 6144 KiB
* Maximum Active Blocks: 16/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 45.687755ms GPU, 46.586417ms CPU, 14.71s total GPU, 15.02s total wall, 322x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 77.956519ms GPU, 79.097434ms CPU, 14.81s total GPU, 15.04s total wall, 190x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 32.195031ms GPU, 33.115116ms CPU, 14.58s total GPU, 15.03s total wall, 453x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 59.858375ms GPU, 61.026892ms CPU, 14.73s total GPU, 15.03s total wall, 246x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 32.271731ms GPU, 33.191898ms CPU, 14.59s total GPU, 15.03s total wall, 452x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 60.053542ms GPU, 61.252992ms CPU, 14.71s total GPU, 15.02s total wall, 245x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 26.412185ms GPU, 27.677258ms CPU, 14.29s total GPU, 15.01s total wall, 541x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 48.122233ms GPU, 49.911748ms CPU, 14.48s total GPU, 15.04s total wall, 301x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 88.028028ms GPU, 88.942471ms CPU, 14.88s total GPU, 15.04s total wall, 169x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 145.034801ms GPU, 146.191239ms CPU, 14.94s total GPU, 15.07s total wall, 103x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 97.303338ms GPU, 98.214205ms CPU, 14.89s total GPU, 15.04s total wall, 153x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 174.812156ms GPU, 175.981351ms CPU, 15.03s total GPU, 15.14s total wall, 86x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 39.891678ms GPU, 40.809970ms CPU, 14.68s total GPU, 15.04s total wall, 368x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 73.294415ms GPU, 74.464783ms CPU, 14.81s total GPU, 15.05s total wall, 202x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 28.592949ms GPU, 29.494779ms CPU, 14.53s total GPU, 15.01s total wall, 508x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 83.422612ms GPU, 84.572674ms CPU, 14.85s total GPU, 15.07s total wall, 178x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 11.739182ms GPU, 12.658633ms CPU, 13.85s total GPU, 15.00s total wall, 1180x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 24.076062ms GPU, 25.240666ms CPU, 14.28s total GPU, 15.00s total wall, 593x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 74.236735ms GPU, 75.159701ms CPU, 14.85s total GPU, 15.04s total wall, 200x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 146.327052ms GPU, 147.502852ms CPU, 14.93s total GPU, 15.05s total wall, 102x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 49.846880ms GPU, 50.776252ms CPU, 14.75s total GPU, 15.05s total wall, 296x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 107.802328ms GPU, 108.982586ms CPU, 14.88s total GPU, 15.05s total wall, 138x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 55.256223ms GPU, 56.193193ms CPU, 14.75s total GPU, 15.02s total wall, 267x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 114.189282ms GPU, 115.374311ms CPU, 14.84s total GPU, 15.01s total wall, 130x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA A40

| Workload |        Method         | AtomSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |           Native_FP64 |   3200000 |    322x |  46.586 ms | 0.14% |  45.688 ms | 0.13% |  70.041M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    190x |  79.097 ms | 0.10% |  77.957 ms | 0.09% |  41.049M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    453x |  33.115 ms | 0.57% |  32.195 ms | 0.57% |  99.394M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    246x |  61.027 ms | 0.44% |  59.858 ms | 0.44% |  53.460M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    452x |  33.192 ms | 0.53% |  32.272 ms | 0.54% |  99.158M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    245x |  61.253 ms | 0.46% |  60.054 ms | 0.44% |  53.286M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    541x |  27.677 ms | 3.55% |  26.412 ms | 3.71% | 121.156M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    301x |  49.912 ms | 1.02% |  48.122 ms | 1.06% |  66.497M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    169x |  88.942 ms | 0.29% |  88.028 ms | 0.29% |  36.352M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    103x | 146.191 ms | 0.23% | 145.035 ms | 0.23% |  22.064M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    153x |  98.214 ms | 0.13% |  97.303 ms | 0.12% |  32.887M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |     86x | 175.981 ms | 0.28% | 174.812 ms | 0.28% |  18.305M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    368x |  40.810 ms | 0.46% |  39.892 ms | 0.47% |  80.217M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    202x |  74.465 ms | 0.36% |  73.294 ms | 0.36% |  43.660M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    508x |  29.495 ms | 0.30% |  28.593 ms | 0.31% | 111.916M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    178x |  84.573 ms | 0.11% |  83.423 ms | 0.10% |  38.359M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |   1180x |  12.659 ms | 0.88% |  11.739 ms | 0.87% | 272.591M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    593x |  25.241 ms | 0.68% |  24.076 ms | 0.68% | 132.912M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    200x |  75.160 ms | 0.21% |  74.237 ms | 0.21% |  43.105M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    102x | 147.503 ms | 0.25% | 146.327 ms | 0.25% |  21.869M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    296x |  50.776 ms | 0.33% |  49.847 ms | 0.33% |  64.197M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    138x | 108.983 ms | 0.38% | 107.802 ms | 0.38% |  29.684M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    267x |  56.193 ms | 0.14% |  55.256 ms | 0.13% |  57.912M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    130x | 115.374 ms | 0.36% | 114.189 ms | 0.36% |  28.024M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
