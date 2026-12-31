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
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 21.426987ms GPU, 22.430370ms CPU, 9.68s total GPU, 10.18s total wall, 452x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 45.524575ms GPU, 46.795154ms CPU, 14.57s total GPU, 15.01s total wall, 320x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 19.396767ms GPU, 20.398682ms CPU, 7.37s total GPU, 7.79s total wall, 380x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 32.908274ms GPU, 34.178698ms CPU, 14.41s total GPU, 15.01s total wall, 438x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 17.265088ms GPU, 18.266918ms CPU, 13.19s total GPU, 14.03s total wall, 764x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 31.264765ms GPU, 32.530684ms CPU, 14.38s total GPU, 15.01s total wall, 460x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 11.468231ms GPU, 12.869779ms CPU, 12.68s total GPU, 14.34s total wall, 1106x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 21.853525ms GPU, 23.715341ms CPU, 13.77s total GPU, 15.00s total wall, 630x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 13.642583ms GPU, 14.651905ms CPU, 5.76s total GPU, 6.22s total wall, 422x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 24.926962ms GPU, 26.206067ms CPU, 13.56s total GPU, 14.31s total wall, 544x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 13.553210ms GPU, 14.560174ms CPU, 5.64s total GPU, 6.10s total wall, 416x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 24.808501ms GPU, 26.081139ms CPU, 10.47s total GPU, 11.05s total wall, 422x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 23.683654ms GPU, 24.693168ms CPU, 13.83s total GPU, 14.48s total wall, 584x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 48.160867ms GPU, 49.439755ms CPU, 14.59s total GPU, 15.01s total wall, 303x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 12.135750ms GPU, 13.139322ms CPU, 4.20s total GPU, 4.58s total wall, 346x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 35.127969ms GPU, 36.402743ms CPU, 13.91s total GPU, 14.46s total wall, 396x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 31.172782ms GPU, 32.178975ms CPU, 14.50s total GPU, 15.01s total wall, 465x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 61.132025ms GPU, 62.396414ms CPU, 14.73s total GPU, 15.06s total wall, 241x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 45.619327ms GPU, 46.635112ms CPU, 14.64s total GPU, 15.00s total wall, 321x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 83.207559ms GPU, 84.478341ms CPU, 14.81s total GPU, 15.06s total wall, 178x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.940731ms GPU, 5.939317ms CPU, 3.62s total GPU, 4.42s total wall, 732x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 10.012634ms GPU, 11.278990ms CPU, 6.79s total GPU, 7.71s total wall, 678x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 38.099951ms GPU, 39.102670ms CPU, 14.59s total GPU, 15.01s total wall, 383x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 66.625680ms GPU, 67.896909ms CPU, 14.72s total GPU, 15.03s total wall, 221x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA GeForce RTX 4090

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    452x | 22.430 ms | 0.21% | 21.427 ms | 0.22% | 149.344M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.26e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    320x | 46.795 ms | 0.05% | 45.525 ms | 0.03% |  70.292M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.35e-15 |     1/32000 |        no |
|   LJ_32k |           Native_FP64 |   3200000 |    380x | 20.399 ms | 0.11% | 19.397 ms | 0.06% | 164.976M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    438x | 34.179 ms | 0.08% | 32.908 ms | 0.01% |  97.240M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    764x | 18.267 ms | 0.26% | 17.265 ms | 0.26% | 185.345M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    460x | 32.531 ms | 0.08% | 31.265 ms | 0.05% | 102.352M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.24e-15 |     0/32000 |        no |
|   LJ_32k |        uFP64_DualPipe |   3200000 |   1106x | 12.870 ms | 0.80% | 11.468 ms | 0.88% | 279.032M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    630x | 23.715 ms | 0.32% | 21.854 ms | 0.28% | 146.429M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    422x | 14.652 ms | 0.10% | 13.643 ms | 0.05% | 234.560M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    544x | 26.206 ms | 0.12% | 24.927 ms | 0.04% | 128.375M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    416x | 14.560 ms | 0.11% | 13.553 ms | 0.05% | 236.106M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    422x | 26.081 ms | 0.08% | 24.809 ms | 0.03% | 128.988M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    584x | 24.693 ms | 0.06% | 23.684 ms | 0.03% | 135.114M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.27e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    303x | 49.440 ms | 0.05% | 48.161 ms | 0.02% |  66.444M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.35e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    346x | 13.139 ms | 0.16% | 12.136 ms | 0.09% | 263.684M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    396x | 36.403 ms | 0.05% | 35.128 ms | 0.01% |  91.096M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    465x | 32.179 ms | 0.05% | 31.173 ms | 0.03% | 102.654M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    241x | 62.396 ms | 0.04% | 61.132 ms | 0.04% |  52.346M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    321x | 46.635 ms | 0.22% | 45.619 ms | 0.22% |  70.146M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |    178x | 84.478 ms | 0.09% | 83.208 ms | 0.08% |  38.458M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    732x |  5.939 ms | 0.49% |  4.941 ms | 0.25% | 647.677M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    678x | 11.279 ms | 0.22% | 10.013 ms | 0.11% | 319.596M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.13e-13 |     0/32000 |        no |
|   LJ_32k |             SoftFloat |   3200000 |    383x | 39.103 ms | 0.05% | 38.100 ms | 0.01% |  83.990M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    221x | 67.897 ms | 0.04% | 66.626 ms | 0.04% |  48.030M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
