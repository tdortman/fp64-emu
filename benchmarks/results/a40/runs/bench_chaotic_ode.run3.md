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
Run:  [1/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 963.439167ms GPU, 963.478845ms CPU, 15.42s total GPU, 15.42s total wall, 16x 
Pass: Batch: 967.370964ms GPU, 15.48s total GPU, 15.48s total wall, 16x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 514.108276ms GPU, 514.141223ms CPU, 15.42s total GPU, 15.43s total wall, 30x 
Pass: Batch: 514.990660ms GPU, 15.45s total GPU, 15.45s total wall, 30x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 428.542862ms GPU, 428.575249ms CPU, 15.00s total GPU, 15.00s total wall, 35x 
Pass: Batch: 429.067399ms GPU, 15.02s total GPU, 15.02s total wall, 35x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1531.739648ms GPU, 1531.789683ms CPU, 15.32s total GPU, 15.32s total wall, 10x 
Pass: Batch: 1532.019507ms GPU, 15.32s total GPU, 15.32s total wall, 10x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 614.464551ms GPU, 614.498887ms CPU, 15.36s total GPU, 15.36s total wall, 25x 
Pass: Batch: 614.417485ms GPU, 15.36s total GPU, 15.36s total wall, 25x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1013.925675ms GPU, 1013.969986ms CPU, 15.21s total GPU, 15.21s total wall, 15x 
Pass: Batch: 1017.619625ms GPU, 15.26s total GPU, 15.26s total wall, 15x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Warn: Current measurement timed out (16.06s) before accumulating min_samples (8 < 10)
Pass: Cold: 2007.533813ms GPU, 2007.590196ms CPU, 16.06s total GPU, 16.06s total wall, 8x 
Warn: Current measurement timed out (16.06s) before accumulating min_samples (8 < 10)
Pass: Batch: 2007.459671ms GPU, 16.06s total GPU, 16.06s total wall, 8x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 110.876499ms GPU, 110.904666ms CPU, 15.08s total GPU, 15.09s total wall, 136x 
Pass: Batch: 110.975439ms GPU, 15.09s total GPU, 15.09s total wall, 136x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 418.237184ms GPU, 418.275433ms CPU, 15.06s total GPU, 15.06s total wall, 36x 
Pass: Batch: 404.595313ms GPU, 14.57s total GPU, 14.57s total wall, 36x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 515.448083ms GPU, 515.482537ms CPU, 15.46s total GPU, 15.47s total wall, 30x 
Pass: Batch: 515.793384ms GPU, 15.47s total GPU, 15.47s total wall, 30x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 113.268482ms GPU, 113.296204ms CPU, 15.06s total GPU, 15.07s total wall, 133x 
Pass: Batch: 113.301283ms GPU, 15.07s total GPU, 15.07s total wall, 133x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Warn: Current measurement timed out (15.34s) before accumulating min_samples (8 < 10)
Pass: Cold: 1917.400055ms GPU, 1917.456236ms CPU, 15.34s total GPU, 15.34s total wall, 8x 
Warn: Current measurement timed out (15.35s) before accumulating min_samples (8 < 10)
Pass: Batch: 1918.235947ms GPU, 15.35s total GPU, 15.35s total wall, 8x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA A40

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|  CCCL_fp64emu_unp_mid | 573440000 |     16x | 963.479 ms | 0.22% | 963.439 ms | 0.22% | 595.201M |     16x | 967.371 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
|                 uFP64 | 573440000 |     30x | 514.141 ms | 0.23% | 514.108 ms | 0.23% |   1.115G |     30x | 514.991 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |     35x | 428.575 ms | 0.21% | 428.543 ms | 0.21% |   1.338G |     35x | 429.067 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     10x |    1.532 s | 0.02% |    1.532 s | 0.02% | 374.372M |     10x |    1.532 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|           Native_FP64 | 573440000 |     25x | 614.499 ms | 0.01% | 614.465 ms | 0.01% | 933.235M |     25x | 614.417 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
| CCCL_fp64emu_unp_high | 573440000 |     15x |    1.014 s | 0.26% |    1.014 s | 0.26% | 565.564M |     15x |    1.018 s |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
|             SoftFloat | 573440000 |      8x |    2.008 s | 0.01% |    2.008 s | 0.01% | 285.644M |      8x |    2.007 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      CCCL_fp32mp2_mid | 573440000 |    136x | 110.905 ms | 0.23% | 110.876 ms | 0.23% |   5.172G |    136x | 110.975 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|        uFP64_DualPipe | 573440000 |     36x | 418.275 ms | 0.11% | 418.237 ms | 0.11% |   1.371G |     36x | 404.595 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     30x | 515.483 ms | 0.13% | 515.448 ms | 0.13% |   1.113G |     30x | 515.793 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|              DF64_48b | 573440000 |    133x | 113.296 ms | 0.21% | 113.268 ms | 0.21% |   5.063G |    133x | 113.301 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      SoftFloat_Inline | 573440000 |      8x |    1.917 s | 0.03% |    1.917 s | 0.03% | 299.072M |      8x |    1.918 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
