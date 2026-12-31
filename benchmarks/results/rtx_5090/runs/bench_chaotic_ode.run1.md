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
Run:  [1/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 226.487586ms GPU, 226.502647ms CPU, 15.17s total GPU, 15.18s total wall, 67x 
Pass: Batch: 225.902142ms GPU, 15.14s total GPU, 15.14s total wall, 67x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 169.304168ms GPU, 169.319619ms CPU, 15.07s total GPU, 15.07s total wall, 89x 
Pass: Batch: 169.519876ms GPU, 15.09s total GPU, 15.09s total wall, 89x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 170.415959ms GPU, 170.430032ms CPU, 15.00s total GPU, 15.00s total wall, 88x 
Pass: Batch: 170.457388ms GPU, 15.00s total GPU, 15.00s total wall, 88x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 143.938053ms GPU, 143.955571ms CPU, 15.11s total GPU, 15.12s total wall, 105x 
Pass: Batch: 143.775661ms GPU, 15.10s total GPU, 15.10s total wall, 105x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 841.765944ms GPU, 841.784323ms CPU, 15.15s total GPU, 15.15s total wall, 18x 
Pass: Batch: 842.166789ms GPU, 15.16s total GPU, 15.16s total wall, 18x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 746.672073ms GPU, 746.688767ms CPU, 15.68s total GPU, 15.68s total wall, 21x 
Pass: Batch: 746.845282ms GPU, 15.68s total GPU, 15.68s total wall, 21x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 135.992551ms GPU, 136.006602ms CPU, 15.10s total GPU, 15.10s total wall, 111x 
Pass: Batch: 136.035723ms GPU, 15.10s total GPU, 15.10s total wall, 111x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 40.651661ms GPU, 40.665447ms CPU, 15.00s total GPU, 15.03s total wall, 369x 
Pass: Batch: 40.730530ms GPU, 15.03s total GPU, 15.03s total wall, 369x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 39.856305ms GPU, 39.869858ms CPU, 14.99s total GPU, 15.01s total wall, 376x 
Pass: Batch: 39.921591ms GPU, 15.01s total GPU, 15.01s total wall, 376x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 512.659932ms GPU, 512.674840ms CPU, 15.38s total GPU, 15.38s total wall, 30x 
Pass: Batch: 512.661580ms GPU, 15.38s total GPU, 15.38s total wall, 30x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 342.407958ms GPU, 342.422609ms CPU, 15.07s total GPU, 15.07s total wall, 44x 
Pass: Batch: 342.410459ms GPU, 15.07s total GPU, 15.07s total wall, 44x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 371.719194ms GPU, 371.733983ms CPU, 15.24s total GPU, 15.24s total wall, 41x 
Pass: Batch: 371.721407ms GPU, 15.24s total GPU, 15.24s total wall, 41x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|           Native_FP64 | 573440000 |     67x | 226.503 ms | 0.23% | 226.488 ms | 0.23% |   2.532G |     67x | 225.902 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     89x | 169.320 ms | 0.12% | 169.304 ms | 0.12% |   3.387G |     89x | 169.520 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     88x | 170.430 ms | 0.06% | 170.416 ms | 0.06% |   3.365G |     88x | 170.457 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |    105x | 143.956 ms | 0.08% | 143.938 ms | 0.08% |   3.984G |    105x | 143.776 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |     18x | 841.784 ms | 0.02% | 841.766 ms | 0.02% | 681.234M |     18x | 842.167 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      SoftFloat_Inline | 573440000 |     21x | 746.689 ms | 0.07% | 746.672 ms | 0.07% | 767.994M |     21x | 746.845 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |    111x | 136.007 ms | 0.07% | 135.993 ms | 0.07% |   4.217G |    111x | 136.036 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    369x |  40.665 ms | 0.39% |  40.652 ms | 0.39% |  14.106G |    369x |  40.731 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      CCCL_fp32mp2_mid | 573440000 |    376x |  39.870 ms | 0.30% |  39.856 ms | 0.30% |  14.388G |    376x |  39.922 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     30x | 512.675 ms | 0.02% | 512.660 ms | 0.02% |   1.119G |     30x | 512.662 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|  CCCL_fp64emu_unp_mid | 573440000 |     44x | 342.423 ms | 0.03% | 342.408 ms | 0.03% |   1.675G |     44x | 342.410 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
| CCCL_fp64emu_unp_high | 573440000 |     41x | 371.734 ms | 0.02% | 371.719 ms | 0.02% |   1.543G |     41x | 371.721 ms |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
