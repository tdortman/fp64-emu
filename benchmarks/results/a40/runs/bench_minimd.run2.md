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
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 53.770869ms GPU, 54.582124ms CPU, 14.79s total GPU, 15.02s total wall, 275x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 111.098560ms GPU, 112.129148ms CPU, 14.89s total GPU, 15.03s total wall, 134x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 48.569300ms GPU, 49.379976ms CPU, 14.77s total GPU, 15.03s total wall, 304x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 104.961334ms GPU, 105.990920ms CPU, 14.90s total GPU, 15.06s total wall, 142x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 72.475473ms GPU, 73.283898ms CPU, 14.86s total GPU, 15.03s total wall, 205x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 142.691826ms GPU, 143.712648ms CPU, 14.98s total GPU, 15.09s total wall, 105x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 11.473084ms GPU, 12.275543ms CPU, 5.87s total GPU, 6.31s total wall, 512x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 23.441650ms GPU, 24.458559ms CPU, 14.37s total GPU, 15.02s total wall, 613x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 28.561506ms GPU, 29.344478ms CPU, 9.83s total GPU, 10.11s total wall, 344x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 83.367286ms GPU, 84.363688ms CPU, 14.84s total GPU, 15.03s total wall, 178x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 38.482997ms GPU, 39.282823ms CPU, 14.70s total GPU, 15.02s total wall, 382x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 70.973794ms GPU, 71.993679ms CPU, 14.83s total GPU, 15.06s total wall, 209x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 96.470287ms GPU, 97.258910ms CPU, 14.95s total GPU, 15.08s total wall, 155x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 173.907230ms GPU, 174.908475ms CPU, 14.96s total GPU, 15.05s total wall, 86x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 85.943966ms GPU, 86.731544ms CPU, 14.87s total GPU, 15.01s total wall, 173x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 141.399407ms GPU, 142.396780ms CPU, 14.99s total GPU, 15.10s total wall, 106x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 28.496787ms GPU, 29.620998ms CPU, 14.42s total GPU, 15.01s total wall, 506x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 49.369970ms GPU, 51.011402ms CPU, 14.51s total GPU, 15.01s total wall, 294x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 31.498406ms GPU, 32.302350ms CPU, 13.99s total GPU, 14.36s total wall, 444x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 58.333751ms GPU, 59.352172ms CPU, 14.76s total GPU, 15.03s total wall, 253x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 31.669811ms GPU, 32.470229ms CPU, 14.63s total GPU, 15.02s total wall, 462x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 58.698638ms GPU, 59.713918ms CPU, 14.73s total GPU, 15.00s total wall, 251x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 45.686226ms GPU, 46.469410ms CPU, 14.76s total GPU, 15.02s total wall, 323x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 77.937648ms GPU, 78.931390ms CPU, 14.81s total GPU, 15.01s total wall, 190x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA A40

| Workload |        Method         | AtomSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    275x |  54.582 ms | 0.15% |  53.771 ms | 0.15% |  59.512M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    134x | 112.129 ms | 0.38% | 111.099 ms | 0.39% |  28.803M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    304x |  49.380 ms | 0.33% |  48.569 ms | 0.33% |  65.885M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    142x | 105.991 ms | 0.44% | 104.961 ms | 0.45% |  30.487M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    205x |  73.284 ms | 0.34% |  72.475 ms | 0.34% |  44.153M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    105x | 143.713 ms | 0.03% | 142.692 ms | 0.03% |  22.426M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    512x |  12.276 ms | 0.61% |  11.473 ms | 0.63% | 278.914M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    613x |  24.459 ms | 0.47% |  23.442 ms | 0.49% | 136.509M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    344x |  29.344 ms | 0.16% |  28.562 ms | 0.15% | 112.039M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    178x |  84.364 ms | 0.02% |  83.367 ms | 0.01% |  38.384M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |            uFP64_fast |   3200000 |    382x |  39.283 ms | 0.46% |  38.483 ms | 0.46% |  83.154M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    209x |  71.994 ms | 0.37% |  70.974 ms | 0.38% |  45.087M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    155x |  97.259 ms | 0.12% |  96.470 ms | 0.12% |  33.171M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |     86x | 174.908 ms | 0.09% | 173.907 ms | 0.09% |  18.401M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    173x |  86.732 ms | 0.41% |  85.944 ms | 0.42% |  37.234M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    106x | 142.397 ms | 0.05% | 141.399 ms | 0.05% |  22.631M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    506x |  29.621 ms | 2.79% |  28.497 ms | 2.90% | 112.293M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    294x |  51.011 ms | 1.30% |  49.370 ms | 1.34% |  64.817M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    444x |  32.302 ms | 0.28% |  31.498 ms | 0.28% | 101.592M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    253x |  59.352 ms | 0.33% |  58.334 ms | 0.33% |  54.857M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    462x |  32.470 ms | 0.34% |  31.670 ms | 0.34% | 101.043M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    251x |  59.714 ms | 0.42% |  58.699 ms | 0.43% |  54.516M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |           Native_FP64 |   3200000 |    323x |  46.469 ms | 0.12% |  45.686 ms | 0.12% |  70.043M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    190x |  78.931 ms | 0.03% |  77.938 ms | 0.01% |  41.058M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
