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
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 19.317642ms GPU, 20.321925ms CPU, 9.70s total GPU, 10.25s total wall, 502x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 32.784514ms GPU, 34.051977ms CPU, 12.85s total GPU, 13.39s total wall, 392x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 13.650479ms GPU, 14.650436ms CPU, 7.40s total GPU, 7.99s total wall, 542x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 24.942465ms GPU, 26.215024ms CPU, 14.24s total GPU, 15.02s total wall, 571x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 13.568161ms GPU, 14.572305ms CPU, 7.33s total GPU, 7.92s total wall, 540x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 24.811000ms GPU, 26.079904ms CPU, 14.24s total GPU, 15.03s total wall, 574x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 11.703442ms GPU, 12.971781ms CPU, 11.40s total GPU, 12.73s total wall, 974x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 21.837621ms GPU, 23.697627ms CPU, 13.78s total GPU, 15.01s total wall, 631x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 38.094576ms GPU, 39.102385ms CPU, 14.59s total GPU, 15.01s total wall, 383x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 66.606115ms GPU, 67.887801ms CPU, 14.72s total GPU, 15.03s total wall, 221x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 45.725111ms GPU, 46.731142ms CPU, 14.68s total GPU, 15.03s total wall, 321x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 83.521569ms GPU, 84.802864ms CPU, 14.78s total GPU, 15.03s total wall, 177x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 17.247523ms GPU, 18.254878ms CPU, 8.21s total GPU, 8.74s total wall, 476x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 31.189983ms GPU, 32.469731ms CPU, 14.38s total GPU, 15.01s total wall, 461x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 12.135287ms GPU, 13.147264ms CPU, 5.39s total GPU, 5.88s total wall, 444x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 35.128729ms GPU, 36.405418ms CPU, 14.44s total GPU, 15.00s total wall, 411x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.929249ms GPU, 5.920948ms CPU, 2.33s total GPU, 2.84s total wall, 472x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 9.990486ms GPU, 11.261378ms CPU, 5.57s total GPU, 6.34s total wall, 558x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 31.313039ms GPU, 32.330842ms CPU, 14.50s total GPU, 15.01s total wall, 463x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 61.194549ms GPU, 62.470448ms CPU, 14.69s total GPU, 15.02s total wall, 240x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 21.427652ms GPU, 22.438956ms CPU, 14.27s total GPU, 15.01s total wall, 666x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 45.565067ms GPU, 46.852114ms CPU, 14.58s total GPU, 15.02s total wall, 320x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 23.684739ms GPU, 24.699519ms CPU, 14.33s total GPU, 15.00s total wall, 605x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 48.150167ms GPU, 49.431366ms CPU, 14.59s total GPU, 15.01s total wall, 303x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA GeForce RTX 4090

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k |           Native_FP64 |   3200000 |    502x | 20.322 ms | 0.08% | 19.318 ms | 0.01% | 165.652M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    392x | 34.052 ms | 0.06% | 32.785 ms | 0.01% |  97.607M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    542x | 14.650 ms | 0.18% | 13.650 ms | 0.17% | 234.424M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    571x | 26.215 ms | 0.09% | 24.942 ms | 0.04% | 128.295M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    540x | 14.572 ms | 0.10% | 13.568 ms | 0.05% | 235.846M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    574x | 26.080 ms | 0.09% | 24.811 ms | 0.03% | 128.975M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    974x | 12.972 ms | 1.01% | 11.703 ms | 1.10% | 273.424M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    631x | 23.698 ms | 0.31% | 21.838 ms | 0.27% | 146.536M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    383x | 39.102 ms | 0.04% | 38.095 ms | 0.01% |  84.001M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    221x | 67.888 ms | 0.05% | 66.606 ms | 0.04% |  48.044M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    321x | 46.731 ms | 0.11% | 45.725 ms | 0.11% |  69.983M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |    177x | 84.803 ms | 0.09% | 83.522 ms | 0.09% |  38.313M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |            uFP64_fast |   3200000 |    476x | 18.255 ms | 0.10% | 17.248 ms | 0.07% | 185.534M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    461x | 32.470 ms | 0.12% | 31.190 ms | 0.10% | 102.597M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.24e-15 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    444x | 13.147 ms | 0.16% | 12.135 ms | 0.07% | 263.694M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    411x | 36.405 ms | 0.07% | 35.129 ms | 0.01% |  91.094M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    472x |  5.921 ms | 0.37% |  4.929 ms | 0.05% | 649.186M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    558x | 11.261 ms | 0.21% |  9.990 ms | 0.11% | 320.305M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.13e-13 |     0/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    463x | 32.331 ms | 0.05% | 31.313 ms | 0.03% | 102.194M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    240x | 62.470 ms | 0.05% | 61.195 ms | 0.03% |  52.292M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    666x | 22.439 ms | 0.08% | 21.428 ms | 0.03% | 149.340M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.26e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    320x | 46.852 ms | 0.05% | 45.565 ms | 0.02% |  70.229M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.35e-15 |     1/32000 |        no |
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    605x | 24.700 ms | 0.06% | 23.685 ms | 0.03% | 135.108M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.27e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    303x | 49.431 ms | 0.05% | 48.150 ms | 0.02% |  66.459M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.35e-15 |     0/32000 |        no |
