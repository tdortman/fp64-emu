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
Pass: Cold: 341.825279ms GPU, 341.841059ms CPU, 15.04s total GPU, 15.04s total wall, 44x 
Pass: Batch: 342.237649ms GPU, 15.06s total GPU, 15.06s total wall, 44x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 170.040847ms GPU, 170.055851ms CPU, 15.13s total GPU, 15.14s total wall, 89x 
Pass: Batch: 170.060848ms GPU, 15.14s total GPU, 15.14s total wall, 89x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 136.106128ms GPU, 136.121561ms CPU, 15.11s total GPU, 15.12s total wall, 111x 
Pass: Batch: 136.100288ms GPU, 15.11s total GPU, 15.11s total wall, 111x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 512.530914ms GPU, 512.546881ms CPU, 15.38s total GPU, 15.38s total wall, 30x 
Pass: Batch: 512.589547ms GPU, 15.38s total GPU, 15.38s total wall, 30x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 227.522235ms GPU, 227.537602ms CPU, 15.02s total GPU, 15.02s total wall, 66x 
Pass: Batch: 225.921529ms GPU, 14.91s total GPU, 14.91s total wall, 66x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 371.355272ms GPU, 371.371259ms CPU, 15.23s total GPU, 15.23s total wall, 41x 
Pass: Batch: 371.597158ms GPU, 15.24s total GPU, 15.24s total wall, 41x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 841.837233ms GPU, 841.855797ms CPU, 15.15s total GPU, 15.15s total wall, 18x 
Pass: Batch: 842.047370ms GPU, 15.16s total GPU, 15.16s total wall, 18x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 39.619794ms GPU, 39.634321ms CPU, 14.98s total GPU, 15.00s total wall, 378x 
Pass: Batch: 39.761885ms GPU, 15.03s total GPU, 15.03s total wall, 378x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 145.019069ms GPU, 145.036275ms CPU, 15.08s total GPU, 15.09s total wall, 104x 
Pass: Batch: 144.612863ms GPU, 15.04s total GPU, 15.04s total wall, 104x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 170.455645ms GPU, 170.470607ms CPU, 15.00s total GPU, 15.01s total wall, 88x 
Pass: Batch: 170.518835ms GPU, 15.01s total GPU, 15.01s total wall, 88x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 40.731486ms GPU, 40.745913ms CPU, 14.99s total GPU, 15.02s total wall, 368x 
Pass: Batch: 40.797520ms GPU, 15.01s total GPU, 15.01s total wall, 368x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 748.483779ms GPU, 748.500615ms CPU, 15.72s total GPU, 15.72s total wall, 21x 
Pass: Batch: 747.692941ms GPU, 15.70s total GPU, 15.70s total wall, 21x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|  CCCL_fp64emu_unp_mid | 573440000 |     44x | 341.841 ms | 0.10% | 341.825 ms | 0.10% |   1.678G |     44x | 342.238 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
|                 uFP64 | 573440000 |     89x | 170.056 ms | 0.08% | 170.041 ms | 0.08% |   3.372G |     89x | 170.061 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |    111x | 136.122 ms | 0.08% | 136.106 ms | 0.08% |   4.213G |    111x | 136.100 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     30x | 512.547 ms | 0.02% | 512.531 ms | 0.02% |   1.119G |     30x | 512.590 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|           Native_FP64 | 573440000 |     66x | 227.538 ms | 0.23% | 227.522 ms | 0.23% |   2.520G |     66x | 225.922 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
| CCCL_fp64emu_unp_high | 573440000 |     41x | 371.371 ms | 0.08% | 371.355 ms | 0.08% |   1.544G |     41x | 371.597 ms |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
|             SoftFloat | 573440000 |     18x | 841.856 ms | 0.03% | 841.837 ms | 0.03% | 681.177M |     18x | 842.047 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      CCCL_fp32mp2_mid | 573440000 |    378x |  39.634 ms | 0.36% |  39.620 ms | 0.36% |  14.474G |    378x |  39.762 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|        uFP64_DualPipe | 573440000 |    104x | 145.036 ms | 0.08% | 145.019 ms | 0.08% |   3.954G |    104x | 144.613 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     88x | 170.471 ms | 0.06% | 170.456 ms | 0.06% |   3.364G |     88x | 170.519 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|              DF64_48b | 573440000 |    368x |  40.746 ms | 0.41% |  40.731 ms | 0.41% |  14.079G |    368x |  40.798 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      SoftFloat_Inline | 573440000 |     21x | 748.501 ms | 0.30% | 748.484 ms | 0.30% | 766.136M |     21x | 747.693 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
