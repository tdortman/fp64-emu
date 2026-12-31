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
Run:  [1/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 15.758265ms GPU, 16.328684ms CPU, 5.61s total GPU, 5.84s total wall, 356x 
Run:  [2/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_high]
Pass: Cold: 32.417520ms GPU, 33.139042ms CPU, 14.13s total GPU, 14.48s total wall, 436x 
Run:  [3/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 14.111261ms GPU, 14.682624ms CPU, 5.25s total GPU, 5.49s total wall, 372x 
Run:  [4/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.726455ms GPU, 31.442276ms CPU, 11.68s total GPU, 11.97s total wall, 380x 
Run:  [5/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 21.141589ms GPU, 21.712213ms CPU, 6.89s total GPU, 7.10s total wall, 326x 
Run:  [6/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 40.538871ms GPU, 41.257287ms CPU, 14.72s total GPU, 15.00s total wall, 363x 
Run:  [7/24] bench_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.961084ms GPU, 4.528024ms CPU, 3.14s total GPU, 3.64s total wall, 792x 
Run:  [8/24] bench_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.841154ms GPU, 8.562568ms CPU, 2.49s total GPU, 2.74s total wall, 318x 
Run:  [9/24] bench_minimd [Device=0 Workload=LJ_32k Method=DF64_48b]
Pass: Cold: 7.729773ms GPU, 8.299826ms CPU, 2.54s total GPU, 2.74s total wall, 328x 
Run:  [10/24] bench_minimd [Device=0 Workload=EAM_32k Method=DF64_48b]
Pass: Cold: 23.920666ms GPU, 24.637853ms CPU, 9.38s total GPU, 9.68s total wall, 392x 
Run:  [11/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_fast]
Pass: Cold: 10.319773ms GPU, 10.891224ms CPU, 3.86s total GPU, 4.10s total wall, 374x 
Run:  [12/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_fast]
Pass: Cold: 18.735224ms GPU, 19.454196ms CPU, 7.83s total GPU, 8.16s total wall, 418x 
Run:  [13/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat_Inline]
Pass: Cold: 29.557432ms GPU, 30.125505ms CPU, 14.69s total GPU, 15.01s total wall, 497x 
Run:  [14/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat_Inline]
Pass: Cold: 49.124154ms GPU, 49.845774ms CPU, 14.79s total GPU, 15.02s total wall, 301x 
Run:  [15/24] bench_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 27.367185ms GPU, 27.938984ms CPU, 9.74s total GPU, 9.97s total wall, 356x 
Run:  [16/24] bench_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 43.338040ms GPU, 44.055976ms CPU, 14.73s total GPU, 15.00s total wall, 340x 
Run:  [17/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_DualPipe]
Pass: Cold: 7.344705ms GPU, 8.141350ms CPU, 4.13s total GPU, 4.61s total wall, 562x 
Run:  [18/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_DualPipe]
Pass: Cold: 13.199659ms GPU, 14.343006ms CPU, 8.92s total GPU, 9.74s total wall, 676x 
Run:  [19/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64_native]
Pass: Cold: 8.876781ms GPU, 9.445841ms CPU, 3.20s total GPU, 3.42s total wall, 360x 
Run:  [20/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64_native]
Pass: Cold: 15.943907ms GPU, 16.660698ms CPU, 5.48s total GPU, 5.75s total wall, 344x 
Run:  [21/24] bench_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 9.068237ms GPU, 9.635047ms CPU, 2.99s total GPU, 3.20s total wall, 330x 
Run:  [22/24] bench_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 16.484051ms GPU, 17.202471ms CPU, 7.12s total GPU, 7.46s total wall, 432x 
Run:  [23/24] bench_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 14.051106ms GPU, 14.621878ms CPU, 4.44s total GPU, 4.64s total wall, 316x 
Run:  [24/24] bench_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 23.878547ms GPU, 24.595749ms CPU, 8.55s total GPU, 8.83s total wall, 358x 
```

# Benchmark Results

## bench_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload |        Method         | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |   Temp   |    PotEng    | |dE/E0|  | Pos RMSD | Exact Atoms | Bit-Exact |
|----------|-----------------------|-----------|---------|-----------|-------|-----------|-------|----------|----------|--------------|----------|----------|-------------|-----------|
|   LJ_32k | CCCL_fp64emu_unp_high |   3200000 |    356x | 16.329 ms | 0.19% | 15.758 ms | 0.17% | 203.068M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.21e-15 |     0/32000 |        no |
|  EAM_32k | CCCL_fp64emu_unp_high |   3200000 |    436x | 33.139 ms | 0.11% | 32.418 ms | 0.08% |  98.712M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     0/32000 |        no |
|   LJ_32k |  CCCL_fp64emu_unp_mid |   3200000 |    372x | 14.683 ms | 0.16% | 14.111 ms | 0.06% | 226.769M |   0.7523 | -5.75013e+00 | 1.80e-03 | 9.19e-15 |     0/32000 |        no |
|  EAM_32k |  CCCL_fp64emu_unp_mid |   3200000 |    380x | 31.442 ms | 0.09% | 30.726 ms | 0.04% | 104.145M | 286.1774 | -3.51199e+06 | 5.54e-07 | 2.32e-15 |     1/32000 |        no |
|   LJ_32k |     CCCL_fp64emu_high |   3200000 |    326x | 21.712 ms | 0.09% | 21.142 ms | 0.04% | 151.360M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |     CCCL_fp64emu_high |   3200000 |    363x | 41.257 ms | 0.07% | 40.539 ms | 0.03% |  78.937M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |      CCCL_fp32mp2_mid |   3200000 |    792x |  4.528 ms | 0.39% |  3.961 ms | 0.09% | 807.860M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.88e-13 |     0/32000 |        no |
|  EAM_32k |      CCCL_fp32mp2_mid |   3200000 |    318x |  8.563 ms | 0.43% |  7.841 ms | 0.15% | 408.103M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.14e-13 |     0/32000 |        no |
|   LJ_32k |              DF64_48b |   3200000 |    328x |  8.300 ms | 0.28% |  7.730 ms | 0.16% | 413.984M |   0.7523 | -5.75013e+00 | 1.80e-03 | 7.80e-13 |     0/32000 |        no |
|  EAM_32k |              DF64_48b |   3200000 |    392x | 24.638 ms | 0.12% | 23.921 ms | 0.02% | 133.776M | 286.1774 | -3.51199e+06 | 5.54e-07 | 8.04e-13 |     0/32000 |        no |
|   LJ_32k |            uFP64_fast |   3200000 |    374x | 10.891 ms | 0.24% | 10.320 ms | 0.17% | 310.084M |   0.7523 | -5.75013e+00 | 1.80e-03 | 1.20e-14 |     0/32000 |        no |
|  EAM_32k |            uFP64_fast |   3200000 |    418x | 19.454 ms | 0.16% | 18.735 ms | 0.08% | 170.801M | 286.1774 | -3.51199e+06 | 5.54e-07 | 7.18e-15 |     0/32000 |        no |
|   LJ_32k |      SoftFloat_Inline |   3200000 |    497x | 30.126 ms | 0.22% | 29.557 ms | 0.22% | 108.264M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |      SoftFloat_Inline |   3200000 |    301x | 49.846 ms | 0.15% | 49.124 ms | 0.14% |  65.141M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |             SoftFloat |   3200000 |    356x | 27.939 ms | 0.09% | 27.367 ms | 0.03% | 116.928M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |             SoftFloat |   3200000 |    340x | 44.056 ms | 0.10% | 43.338 ms | 0.08% |  73.838M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |        uFP64_DualPipe |   3200000 |    562x |  8.141 ms | 0.61% |  7.345 ms | 0.56% | 435.688M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |        uFP64_DualPipe |   3200000 |    676x | 14.343 ms | 0.37% | 13.200 ms | 0.22% | 242.431M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |          uFP64_native |   3200000 |    360x |  9.446 ms | 0.21% |  8.877 ms | 0.08% | 360.491M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |          uFP64_native |   3200000 |    344x | 16.661 ms | 0.25% | 15.944 ms | 0.21% | 200.704M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |                 uFP64 |   3200000 |    330x |  9.635 ms | 0.21% |  9.068 ms | 0.09% | 352.880M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |                 uFP64 |   3200000 |    432x | 17.202 ms | 0.26% | 16.484 ms | 0.22% | 194.127M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
|   LJ_32k |           Native_FP64 |   3200000 |    316x | 14.622 ms | 0.16% | 14.051 ms | 0.05% | 227.740M |   0.7523 | -5.75013e+00 | 1.80e-03 | 0.00e+00 | 32000/32000 |       yes |
|  EAM_32k |           Native_FP64 |   3200000 |    358x | 24.596 ms | 0.10% | 23.879 ms | 0.01% | 134.012M | 286.1774 | -3.51199e+06 | 5.54e-07 | 0.00e+00 | 32000/32000 |       yes |
