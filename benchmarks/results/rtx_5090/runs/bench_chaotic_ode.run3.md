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
Run:  [1/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 341.891650ms GPU, 341.906685ms CPU, 15.04s total GPU, 15.05s total wall, 44x 
Pass: Batch: 342.266160ms GPU, 15.06s total GPU, 15.06s total wall, 44x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 169.604112ms GPU, 169.618377ms CPU, 15.09s total GPU, 15.10s total wall, 89x 
Pass: Batch: 169.627732ms GPU, 15.10s total GPU, 15.10s total wall, 89x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 136.088128ms GPU, 136.102287ms CPU, 15.11s total GPU, 15.11s total wall, 111x 
Pass: Batch: 136.137870ms GPU, 15.11s total GPU, 15.11s total wall, 111x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 512.579958ms GPU, 512.594924ms CPU, 15.38s total GPU, 15.38s total wall, 30x 
Pass: Batch: 512.568856ms GPU, 15.38s total GPU, 15.38s total wall, 30x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 227.554910ms GPU, 227.568965ms CPU, 15.02s total GPU, 15.02s total wall, 66x 
Pass: Batch: 225.903008ms GPU, 14.91s total GPU, 14.91s total wall, 66x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 371.310916ms GPU, 371.326940ms CPU, 15.22s total GPU, 15.23s total wall, 41x 
Pass: Batch: 371.591378ms GPU, 15.24s total GPU, 15.24s total wall, 41x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 841.994127ms GPU, 842.011119ms CPU, 15.16s total GPU, 15.16s total wall, 18x 
Pass: Batch: 841.899994ms GPU, 15.15s total GPU, 15.15s total wall, 18x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 39.636619ms GPU, 39.650741ms CPU, 14.98s total GPU, 15.01s total wall, 378x 
Pass: Batch: 39.774800ms GPU, 15.03s total GPU, 15.03s total wall, 378x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 143.822449ms GPU, 143.838486ms CPU, 15.10s total GPU, 15.11s total wall, 105x 
Pass: Batch: 143.490100ms GPU, 15.07s total GPU, 15.07s total wall, 105x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 170.425693ms GPU, 170.440419ms CPU, 15.00s total GPU, 15.00s total wall, 88x 
Pass: Batch: 170.512163ms GPU, 15.01s total GPU, 15.01s total wall, 88x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 40.737953ms GPU, 40.751450ms CPU, 14.99s total GPU, 15.02s total wall, 368x 
Pass: Batch: 40.813848ms GPU, 15.02s total GPU, 15.02s total wall, 368x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 748.646261ms GPU, 748.662298ms CPU, 15.72s total GPU, 15.72s total wall, 21x 
Pass: Batch: 747.626014ms GPU, 15.70s total GPU, 15.70s total wall, 21x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|  CCCL_fp64emu_unp_mid | 573440000 |     44x | 341.907 ms | 0.09% | 341.892 ms | 0.09% |   1.677G |     44x | 342.266 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
|                 uFP64 | 573440000 |     89x | 169.618 ms | 0.06% | 169.604 ms | 0.06% |   3.381G |     89x | 169.628 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |    111x | 136.102 ms | 0.06% | 136.088 ms | 0.06% |   4.214G |    111x | 136.138 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     30x | 512.595 ms | 0.03% | 512.580 ms | 0.03% |   1.119G |     30x | 512.569 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|           Native_FP64 | 573440000 |     66x | 227.569 ms | 0.22% | 227.555 ms | 0.22% |   2.520G |     66x | 225.903 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
| CCCL_fp64emu_unp_high | 573440000 |     41x | 371.327 ms | 0.08% | 371.311 ms | 0.08% |   1.544G |     41x | 371.591 ms |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
|             SoftFloat | 573440000 |     18x | 842.011 ms | 0.06% | 841.994 ms | 0.06% | 681.050M |     18x | 841.900 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      CCCL_fp32mp2_mid | 573440000 |    378x |  39.651 ms | 0.34% |  39.637 ms | 0.34% |  14.467G |    378x |  39.775 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|        uFP64_DualPipe | 573440000 |    105x | 143.838 ms | 0.07% | 143.822 ms | 0.07% |   3.987G |    105x | 143.490 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     88x | 170.440 ms | 0.06% | 170.426 ms | 0.06% |   3.365G |     88x | 170.512 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|              DF64_48b | 573440000 |    368x |  40.751 ms | 0.42% |  40.738 ms | 0.42% |  14.076G |    368x |  40.814 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      SoftFloat_Inline | 573440000 |     21x | 748.662 ms | 0.36% | 748.646 ms | 0.36% | 765.969M |     21x | 747.626 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
