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
Pass: Cold: 14.054815ms GPU, 14.673952ms CPU, 5.48s total GPU, 5.75s total wall, 390x 
Run:  [2/22] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 23.883336ms GPU, 24.671803ms CPU, 7.64s total GPU, 7.92s total wall, 320x 
Run:  [3/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 8.866065ms GPU, 9.488506ms CPU, 3.00s total GPU, 3.23s total wall, 338x 
Run:  [4/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 16.034131ms GPU, 16.812331ms CPU, 6.99s total GPU, 7.36s total wall, 436x 
Run:  [5/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_pure]
Pass: Cold: 9.091626ms GPU, 9.715842ms CPU, 3.29s total GPU, 3.54s total wall, 362x 
Run:  [6/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_pure]
Pass: Cold: 16.605947ms GPU, 17.389241ms CPU, 8.54s total GPU, 8.97s total wall, 514x 
Run:  [7/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 7.214124ms GPU, 8.078244ms CPU, 4.40s total GPU, 4.97s total wall, 610x 
Run:  [8/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 12.739768ms GPU, 13.987999ms CPU, 8.20s total GPU, 9.05s total wall, 644x 
Run:  [9/22] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 27.697283ms GPU, 28.315169ms CPU, 9.80s total GPU, 10.05s total wall, 354x 
Run:  [10/22] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 43.429199ms GPU, 44.214364ms CPU, 14.72s total GPU, 15.01s total wall, 339x 
Run:  [11/22] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 10.332969ms GPU, 10.956451ms CPU, 3.80s total GPU, 4.06s total wall, 368x 
Run:  [12/22] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 18.877251ms GPU, 19.655087ms CPU, 7.06s total GPU, 7.38s total wall, 374x 
Run:  [13/22] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 7.732911ms GPU, 8.354883ms CPU, 2.58s total GPU, 2.81s total wall, 334x 
Run:  [14/22] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 23.926354ms GPU, 24.711603ms CPU, 9.52s total GPU, 9.86s total wall, 398x 
Run:  [15/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.971284ms GPU, 4.588828ms CPU, 1.95s total GPU, 2.29s total wall, 492x 
Run:  [16/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.874417ms GPU, 8.660366ms CPU, 2.80s total GPU, 3.11s total wall, 356x 
Run:  [17/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 21.193769ms GPU, 21.815729ms CPU, 7.42s total GPU, 7.66s total wall, 350x 
Run:  [18/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 40.792099ms GPU, 41.572900ms CPU, 14.73s total GPU, 15.03s total wall, 361x 
Run:  [19/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.129685ms GPU, 14.752753ms CPU, 6.95s total GPU, 7.29s total wall, 492x 
Run:  [20/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.926806ms GPU, 31.710666ms CPU, 11.32s total GPU, 11.63s total wall, 366x 
Run:  [21/22] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 15.787874ms GPU, 16.407336ms CPU, 5.46s total GPU, 5.70s total wall, 346x 
Run:  [22/22] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 32.620120ms GPU, 33.404018ms CPU, 12.20s total GPU, 12.52s total wall, 374x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |           Native_FP64 |   3200000 |    390x | 14.674 ms | 0.28% | 14.055 ms | 0.02% | 227.680M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    320x | 24.672 ms | 0.23% | 23.883 ms | 0.01% | 133.985M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    338x |  9.489 ms | 0.48% |  8.866 ms | 0.25% | 360.927M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    436x | 16.812 ms | 0.41% | 16.034 ms | 0.25% | 199.574M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_pure |   3200000 |    362x |  9.716 ms | 0.47% |  9.092 ms | 0.09% | 351.972M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |            uFP64_pure |   3200000 |    514x | 17.389 ms | 0.39% | 16.606 ms | 0.25% | 192.702M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    610x |  8.078 ms | 0.83% |  7.214 ms | 0.21% | 443.574M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    644x | 13.988 ms | 0.69% | 12.740 ms | 0.22% | 251.182M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    354x | 28.315 ms | 0.16% | 27.697 ms | 0.04% | 115.535M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    339x | 44.214 ms | 0.12% | 43.429 ms | 0.03% |  73.683M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    368x | 10.956 ms | 0.41% | 10.333 ms | 0.04% | 309.688M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    374x | 19.655 ms | 0.30% | 18.877 ms | 0.13% | 169.516M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    334x |  8.355 ms | 0.60% |  7.733 ms | 0.18% | 413.816M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    398x | 24.712 ms | 0.21% | 23.926 ms | 0.02% | 133.744M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    492x |  4.589 ms | 1.01% |  3.971 ms | 0.41% | 805.785M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    356x |  8.660 ms | 0.64% |  7.874 ms | 0.19% | 406.379M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    350x | 21.816 ms | 0.21% | 21.194 ms | 0.06% | 150.988M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    361x | 41.573 ms | 0.15% | 40.792 ms | 0.08% |  78.447M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    492x | 14.753 ms | 0.32% | 14.130 ms | 0.05% | 226.474M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    366x | 31.711 ms | 0.18% | 30.927 ms | 0.08% | 103.470M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    346x | 16.407 ms | 0.26% | 15.788 ms | 0.07% | 202.687M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    374x | 33.404 ms | 0.16% | 32.620 ms | 0.07% |  98.099M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
