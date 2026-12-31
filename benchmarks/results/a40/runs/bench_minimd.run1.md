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
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 45.669760ms GPU, 46.445350ms CPU, 14.75s total GPU, 15.02s total wall, 323x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 77.932490ms GPU, 78.923712ms CPU, 14.81s total GPU, 15.00s total wall, 190x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 31.177896ms GPU, 31.972992ms CPU, 14.62s total GPU, 15.02s total wall, 469x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 58.157717ms GPU, 59.165936ms CPU, 14.77s total GPU, 15.04s total wall, 254x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 31.359646ms GPU, 32.158898ms CPU, 14.61s total GPU, 15.01s total wall, 466x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 58.229324ms GPU, 59.238349ms CPU, 14.79s total GPU, 15.06s total wall, 254x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 27.820975ms GPU, 28.929061ms CPU, 14.41s total GPU, 15.01s total wall, 518x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 49.295148ms GPU, 50.916429ms CPU, 14.54s total GPU, 15.03s total wall, 295x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 85.974122ms GPU, 86.755577ms CPU, 14.87s total GPU, 15.02s total wall, 173x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 141.419299ms GPU, 142.409688ms CPU, 14.99s total GPU, 15.10s total wall, 106x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 96.469984ms GPU, 97.251359ms CPU, 14.95s total GPU, 15.08s total wall, 155x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 173.708252ms GPU, 174.699979ms CPU, 14.94s total GPU, 15.03s total wall, 86x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 38.644386ms GPU, 39.443054ms CPU, 14.68s total GPU, 15.01s total wall, 380x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 70.989481ms GPU, 71.996890ms CPU, 14.84s total GPU, 15.06s total wall, 209x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 28.555448ms GPU, 29.331838ms CPU, 9.71s total GPU, 9.99s total wall, 340x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 83.325946ms GPU, 84.317523ms CPU, 14.83s total GPU, 15.02s total wall, 178x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 11.328697ms GPU, 12.125181ms CPU, 7.00s total GPU, 7.52s total wall, 618x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 23.258285ms GPU, 24.268094ms CPU, 14.35s total GPU, 15.00s total wall, 617x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 72.297870ms GPU, 73.102276ms CPU, 14.89s total GPU, 15.07s total wall, 206x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 142.687467ms GPU, 143.703178ms CPU, 14.98s total GPU, 15.09s total wall, 105x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 48.475871ms GPU, 49.279474ms CPU, 14.79s total GPU, 15.04s total wall, 305x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 104.847974ms GPU, 105.873182ms CPU, 14.89s total GPU, 15.04s total wall, 142x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 53.794298ms GPU, 54.597684ms CPU, 14.79s total GPU, 15.03s total wall, 275x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 111.079944ms GPU, 112.099931ms CPU, 14.88s total GPU, 15.03s total wall, 134x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA A40

| Workload |        Method         | AtomSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |           Native_FP64 |   3200000 |    323x |  46.445 ms | 0.03% |  45.670 ms | 0.03% |  70.068M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    190x |  78.924 ms | 0.03% |  77.932 ms | 0.01% |  41.061M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    469x |  31.973 ms | 0.57% |  31.178 ms | 0.59% | 102.637M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    254x |  59.166 ms | 0.42% |  58.158 ms | 0.42% |  55.023M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    466x |  32.159 ms | 0.43% |  31.360 ms | 0.44% | 102.042M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    254x |  59.238 ms | 0.20% |  58.229 ms | 0.20% |  54.955M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    518x |  28.929 ms | 3.29% |  27.821 ms | 3.42% | 115.021M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    295x |  50.916 ms | 1.22% |  49.295 ms | 1.26% |  64.915M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    173x |  86.756 ms | 0.40% |  85.974 ms | 0.41% |  37.221M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    106x | 142.410 ms | 0.05% | 141.419 ms | 0.05% |  22.628M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    155x |  97.251 ms | 0.10% |  96.470 ms | 0.10% |  33.171M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |     86x | 174.700 ms | 0.07% | 173.708 ms | 0.07% |  18.422M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    380x |  39.443 ms | 0.15% |  38.644 ms | 0.15% |  82.806M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    209x |  71.997 ms | 0.43% |  70.989 ms | 0.44% |  45.077M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    340x |  29.332 ms | 0.15% |  28.555 ms | 0.15% | 112.063M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    178x |  84.318 ms | 0.02% |  83.326 ms | 0.01% |  38.403M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    618x |  12.125 ms | 0.64% |  11.329 ms | 0.69% | 282.468M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    617x |  24.268 ms | 0.56% |  23.258 ms | 0.58% | 137.585M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    206x |  73.102 ms | 0.14% |  72.298 ms | 0.14% |  44.261M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    105x | 143.703 ms | 0.03% | 142.687 ms | 0.03% |  22.427M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    305x |  49.279 ms | 0.05% |  48.476 ms | 0.04% |  66.012M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    142x | 105.873 ms | 0.34% | 104.848 ms | 0.34% |  30.520M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    275x |  54.598 ms | 0.04% |  53.794 ms | 0.04% |  59.486M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    134x | 112.100 ms | 0.39% | 111.080 ms | 0.39% |  28.808M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
