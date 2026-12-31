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
Run:  [1/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1024.624243ms GPU, 1024.666946ms CPU, 15.37s total GPU, 15.37s total wall, 15x 
Pass: Batch: 1024.624414ms GPU, 15.37s total GPU, 15.37s total wall, 15x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 973.302593ms GPU, 973.343744ms CPU, 15.57s total GPU, 15.57s total wall, 16x 
Pass: Batch: 973.265087ms GPU, 15.57s total GPU, 15.57s total wall, 16x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1532.252966ms GPU, 1532.303922ms CPU, 15.32s total GPU, 15.32s total wall, 10x 
Pass: Batch: 1532.210791ms GPU, 15.32s total GPU, 15.32s total wall, 10x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 111.239449ms GPU, 111.266480ms CPU, 15.02s total GPU, 15.02s total wall, 135x 
Pass: Batch: 111.257010ms GPU, 15.02s total GPU, 15.02s total wall, 135x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 113.408015ms GPU, 113.435049ms CPU, 15.08s total GPU, 15.09s total wall, 133x 
Pass: Batch: 113.411655ms GPU, 15.08s total GPU, 15.08s total wall, 133x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 430.128217ms GPU, 430.161414ms CPU, 15.05s total GPU, 15.06s total wall, 35x 
Pass: Batch: 430.034698ms GPU, 15.05s total GPU, 15.05s total wall, 35x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Warn: Current measurement timed out (15.34s) before accumulating min_samples (8 < 10)
Pass: Cold: 1917.431808ms GPU, 1917.488448ms CPU, 15.34s total GPU, 15.34s total wall, 8x 
Warn: Current measurement timed out (15.34s) before accumulating min_samples (8 < 10)
Pass: Batch: 1917.195145ms GPU, 15.34s total GPU, 15.34s total wall, 8x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Warn: Current measurement timed out (16.06s) before accumulating min_samples (8 < 10)
Pass: Cold: 2007.497864ms GPU, 2007.555325ms CPU, 16.06s total GPU, 16.06s total wall, 8x 
Warn: Current measurement timed out (16.06s) before accumulating min_samples (8 < 10)
Pass: Batch: 2007.499619ms GPU, 16.06s total GPU, 16.06s total wall, 8x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 418.463263ms GPU, 418.500624ms CPU, 15.06s total GPU, 15.07s total wall, 36x 
Pass: Batch: 416.105706ms GPU, 14.98s total GPU, 14.98s total wall, 36x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 515.759167ms GPU, 515.793043ms CPU, 15.47s total GPU, 15.47s total wall, 30x 
Pass: Batch: 515.960274ms GPU, 15.48s total GPU, 15.48s total wall, 30x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 516.018933ms GPU, 516.052793ms CPU, 15.48s total GPU, 15.48s total wall, 30x 
Pass: Batch: 515.964172ms GPU, 15.48s total GPU, 15.48s total wall, 30x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 614.452671ms GPU, 614.488619ms CPU, 15.36s total GPU, 15.36s total wall, 25x 
Pass: Batch: 614.418621ms GPU, 15.36s total GPU, 15.36s total wall, 25x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA A40

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
| CCCL_fp64emu_unp_high | 573440000 |     15x |    1.025 s | 0.06% |    1.025 s | 0.06% | 559.659M |     15x |    1.025 s |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
|  CCCL_fp64emu_unp_mid | 573440000 |     16x | 973.344 ms | 0.02% | 973.303 ms | 0.02% | 589.169M |     16x | 973.265 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     10x |    1.532 s | 0.01% |    1.532 s | 0.01% | 374.246M |     10x |    1.532 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      CCCL_fp32mp2_mid | 573440000 |    135x | 111.266 ms | 0.21% | 111.239 ms | 0.21% |   5.155G |    135x | 111.257 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    133x | 113.435 ms | 0.18% | 113.408 ms | 0.18% |   5.056G |    133x | 113.412 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|            uFP64_fast | 573440000 |     35x | 430.161 ms | 0.09% | 430.128 ms | 0.09% |   1.333G |     35x | 430.035 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|      SoftFloat_Inline | 573440000 |      8x |    1.917 s | 0.03% |    1.917 s | 0.03% | 299.067M |      8x |    1.917 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |      8x |    2.008 s | 0.00% |    2.007 s | 0.00% | 285.649M |      8x |    2.007 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |     36x | 418.501 ms | 0.06% | 418.463 ms | 0.06% |   1.370G |     36x | 416.106 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     30x | 515.793 ms | 0.04% | 515.759 ms | 0.04% |   1.112G |     30x | 515.960 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     30x | 516.053 ms | 0.06% | 516.019 ms | 0.06% |   1.111G |     30x | 515.964 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|           Native_FP64 | 573440000 |     25x | 614.489 ms | 0.01% | 614.453 ms | 0.01% | 933.253M |     25x | 614.419 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
