# Devices

## [0] `NVIDIA GeForce RTX 5070 Ti`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 70
* SM Default Clock Rate: 2452 MHz
* Global Memory: 15592 MiB Free / 15901 MiB Total
* Global Memory Bus Peak: 896 GB/sec (256-bit DDR @14001MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 49152 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/11] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 549.664110ms GPU, 549.712638ms CPU, 15.39s total GPU, 15.39s total wall, 28x 
Pass: Batch: 549.650136ms GPU, 15.39s total GPU, 15.39s total wall, 28x
Run:  [2/11] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 420.709067ms GPU, 420.755841ms CPU, 15.15s total GPU, 15.15s total wall, 36x 
Pass: Batch: 420.687320ms GPU, 15.14s total GPU, 15.14s total wall, 36x
Run:  [3/11] bench_chaotic_ode [Device=0 Method=uFP64_pure]
Pass: Cold: 575.603748ms GPU, 575.648795ms CPU, 15.54s total GPU, 15.54s total wall, 27x 
Pass: Batch: 576.156476ms GPU, 15.56s total GPU, 15.56s total wall, 27x
Run:  [4/11] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 305.064351ms GPU, 305.116639ms CPU, 15.25s total GPU, 15.26s total wall, 50x 
Pass: Batch: 303.818997ms GPU, 15.19s total GPU, 15.19s total wall, 50x
Run:  [5/11] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 1557.675610ms GPU, 1557.724436ms CPU, 15.58s total GPU, 15.58s total wall, 10x 
Pass: Batch: 1557.740356ms GPU, 15.58s total GPU, 15.58s total wall, 10x
Run:  [6/11] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 293.426333ms GPU, 293.476446ms CPU, 15.26s total GPU, 15.27s total wall, 52x 
Pass: Batch: 293.417234ms GPU, 15.26s total GPU, 15.26s total wall, 52x
Run:  [7/11] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 88.876977ms GPU, 88.919302ms CPU, 15.02s total GPU, 15.04s total wall, 169x 
Pass: Batch: 88.957700ms GPU, 15.03s total GPU, 15.03s total wall, 169x
Run:  [8/11] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 85.966165ms GPU, 86.004185ms CPU, 15.04s total GPU, 15.07s total wall, 175x 
Pass: Batch: 85.994632ms GPU, 15.05s total GPU, 15.05s total wall, 175x
Run:  [9/11] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1168.205820ms GPU, 1168.253259ms CPU, 15.19s total GPU, 15.19s total wall, 13x 
Pass: Batch: 1168.168964ms GPU, 15.19s total GPU, 15.19s total wall, 13x
Run:  [10/11] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 758.515256ms GPU, 758.563535ms CPU, 15.17s total GPU, 15.17s total wall, 20x 
Pass: Batch: 758.977072ms GPU, 15.18s total GPU, 15.18s total wall, 20x
Run:  [11/11] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 828.074203ms GPU, 828.120523ms CPU, 15.73s total GPU, 15.74s total wall, 19x 
Pass: Batch: 828.240266ms GPU, 15.74s total GPU, 15.74s total wall, 19x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA GeForce RTX 5070 Ti

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|           Native_FP64 | 573440000 |     28x | 549.713 ms | 0.01% | 549.664 ms | 0.01% |   1.043G |     28x | 549.650 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     36x | 420.756 ms | 0.02% | 420.709 ms | 0.02% |   1.363G |     36x | 420.687 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_pure | 573440000 |     27x | 575.649 ms | 0.08% | 575.604 ms | 0.08% | 996.241M |     27x | 576.156 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |     50x | 305.117 ms | 0.02% | 305.064 ms | 0.01% |   1.880G |     50x | 303.819 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |     10x |    1.558 s | 0.01% |    1.558 s | 0.01% | 368.138M |     10x |    1.558 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |     52x | 293.476 ms | 0.02% | 293.426 ms | 0.02% |   1.954G |     52x | 293.417 ms |  1360/16384 (8.30%) |      4051/16384 |    9.95e+01 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    169x |  88.919 ms | 0.17% |  88.877 ms | 0.18% |   6.452G |    169x |  88.958 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      CCCL_fp32mp2_mid | 573440000 |    175x |  86.004 ms | 0.09% |  85.966 ms | 0.09% |   6.671G |    175x |  85.995 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     13x |    1.168 s | 0.06% |    1.168 s | 0.06% | 490.872M |     13x |    1.168 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|  CCCL_fp64emu_unp_mid | 573440000 |     20x | 758.564 ms | 0.01% | 758.515 ms | 0.01% | 756.003M |     20x | 758.977 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
| CCCL_fp64emu_unp_high | 573440000 |     19x | 828.121 ms | 0.01% | 828.074 ms | 0.01% | 692.498M |     19x | 828.240 ms |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
