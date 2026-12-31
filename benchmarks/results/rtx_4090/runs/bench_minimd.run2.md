# Devices

## [0] `NVIDIA GeForce RTX 4090`
* SM Version: 890 (PTX Version: 890)
* Number of SMs: 128
* SM Default Clock Rate: 2535 MHz
* Global Memory: 23726 MiB Free / 24125 MiB Total
* Global Memory Bus Peak: 1008 GB/sec (384-bit DDR @10501MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 73728 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 23.581076ms GPU, 24.580407ms CPU, 10.52s total GPU, 11.01s total wall, 446x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 48.130440ms GPU, 49.394964ms CPU, 14.63s total GPU, 15.05s total wall, 304x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 21.442740ms GPU, 22.440735ms CPU, 14.28s total GPU, 15.01s total wall, 666x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 45.576359ms GPU, 46.848522ms CPU, 14.58s total GPU, 15.02s total wall, 320x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 31.327105ms GPU, 32.327810ms CPU, 14.50s total GPU, 15.01s total wall, 463x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 61.213218ms GPU, 62.488768ms CPU, 14.69s total GPU, 15.02s total wall, 240x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.958824ms GPU, 5.966517ms CPU, 2.54s total GPU, 3.10s total wall, 512x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 10.009942ms GPU, 11.286104ms CPU, 9.07s total GPU, 10.31s total wall, 906x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 12.136157ms GPU, 13.144685ms CPU, 4.00s total GPU, 4.37s total wall, 330x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 35.127367ms GPU, 36.400626ms CPU, 13.77s total GPU, 14.31s total wall, 392x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 17.207739ms GPU, 18.213124ms CPU, 8.23s total GPU, 8.75s total wall, 478x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 31.239024ms GPU, 32.506516ms CPU, 14.40s total GPU, 15.03s total wall, 461x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 45.590535ms GPU, 46.590239ms CPU, 14.68s total GPU, 15.03s total wall, 322x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 83.295099ms GPU, 84.560771ms CPU, 14.83s total GPU, 15.07s total wall, 178x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 37.909305ms GPU, 38.908653ms CPU, 14.60s total GPU, 15.02s total wall, 385x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 66.290865ms GPU, 67.565020ms CPU, 14.72s total GPU, 15.02s total wall, 222x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 11.576725ms GPU, 12.973016ms CPU, 13.29s total GPU, 15.00s total wall, 1148x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 21.789327ms GPU, 23.785425ms CPU, 13.71s total GPU, 15.02s total wall, 629x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 13.555816ms GPU, 14.551556ms CPU, 8.05s total GPU, 8.70s total wall, 594x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 24.799608ms GPU, 26.061316ms CPU, 14.23s total GPU, 15.01s total wall, 574x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 13.637681ms GPU, 14.634795ms CPU, 10.04s total GPU, 10.84s total wall, 736x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 24.925206ms GPU, 26.189323ms CPU, 11.07s total GPU, 11.67s total wall, 444x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 19.388522ms GPU, 20.384304ms CPU, 7.41s total GPU, 7.82s total wall, 382x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 32.903868ms GPU, 34.171069ms CPU, 14.28s total GPU, 14.87s total wall, 434x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA GeForce RTX 4090

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    446x | 24.580 ms | 0.07% | 23.581 ms | 0.03% | 135.702M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.27e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    304x | 49.395 ms | 0.10% | 48.130 ms | 0.11% |  66.486M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.35e-15 |     0/32000 |        no |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    666x | 22.441 ms | 0.06% | 21.443 ms | 0.03% | 149.235M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.26e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    320x | 46.849 ms | 0.05% | 45.576 ms | 0.02% |  70.212M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.35e-15 |     1/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    463x | 32.328 ms | 0.06% | 31.327 ms | 0.03% | 102.148M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    240x | 62.489 ms | 0.05% | 61.213 ms | 0.03% |  52.276M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    512x |  5.967 ms | 0.25% |  4.959 ms | 0.04% | 645.314M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    906x | 11.286 ms | 0.21% | 10.010 ms | 0.10% | 319.682M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.13e-13 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    330x | 13.145 ms | 0.13% | 12.136 ms | 0.09% | 263.675M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    392x | 36.401 ms | 0.05% | 35.127 ms | 0.01% |  91.097M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |            uFP64_fast |   3200000 |    478x | 18.213 ms | 0.11% | 17.208 ms | 0.07% | 185.963M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    461x | 32.507 ms | 0.10% | 31.239 ms | 0.07% | 102.436M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.24e-15 |     0/32000 |        no |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    322x | 46.590 ms | 0.16% | 45.591 ms | 0.16% |  70.190M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |    178x | 84.561 ms | 0.09% | 83.295 ms | 0.09% |  38.418M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    385x | 38.909 ms | 0.05% | 37.909 ms | 0.01% |  84.412M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    222x | 67.565 ms | 0.05% | 66.291 ms | 0.03% |  48.272M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |   1148x | 12.973 ms | 1.11% | 11.577 ms | 1.22% | 276.417M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    629x | 23.785 ms | 0.38% | 21.789 ms | 0.32% | 146.861M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    594x | 14.552 ms | 0.11% | 13.556 ms | 0.07% | 236.061M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    574x | 26.061 ms | 0.08% | 24.800 ms | 0.03% | 129.034M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    736x | 14.635 ms | 0.11% | 13.638 ms | 0.05% | 234.644M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    444x | 26.189 ms | 0.08% | 24.925 ms | 0.03% | 128.384M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |           Native_FP64 |   3200000 |    382x | 20.384 ms | 0.10% | 19.389 ms | 0.09% | 165.046M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    434x | 34.171 ms | 0.06% | 32.904 ms | 0.01% |  97.253M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
