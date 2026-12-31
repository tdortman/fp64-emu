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
Run:  [1/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 523.185025ms GPU, 523.239043ms CPU, 15.17s total GPU, 15.18s total wall, 29x 
Pass: Batch: 523.261538ms GPU, 15.17s total GPU, 15.17s total wall, 29x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 496.652802ms GPU, 496.691643ms CPU, 15.40s total GPU, 15.40s total wall, 31x 
Pass: Batch: 496.648015ms GPU, 15.40s total GPU, 15.40s total wall, 31x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 786.555695ms GPU, 786.601118ms CPU, 15.73s total GPU, 15.73s total wall, 20x 
Pass: Batch: 786.577115ms GPU, 15.73s total GPU, 15.73s total wall, 20x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 55.076922ms GPU, 55.104839ms CPU, 14.98s total GPU, 15.01s total wall, 272x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (271 < 272)
Pass: Batch: 55.394162ms GPU, 15.01s total GPU, 15.01s total wall, 271x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 56.220452ms GPU, 56.248215ms CPU, 15.01s total GPU, 15.04s total wall, 267x 
Pass: Batch: 56.282580ms GPU, 15.03s total GPU, 15.03s total wall, 267x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 215.427313ms GPU, 215.459536ms CPU, 15.08s total GPU, 15.09s total wall, 70x 
Pass: Batch: 215.425456ms GPU, 15.08s total GPU, 15.08s total wall, 70x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 1040.695052ms GPU, 1040.752546ms CPU, 15.61s total GPU, 15.61s total wall, 15x 
Pass: Batch: 1040.148299ms GPU, 15.60s total GPU, 15.60s total wall, 15x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 1090.012887ms GPU, 1090.072045ms CPU, 15.26s total GPU, 15.26s total wall, 14x 
Pass: Batch: 1089.950562ms GPU, 15.26s total GPU, 15.26s total wall, 14x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 156.283694ms GPU, 156.321434ms CPU, 15.00s total GPU, 15.01s total wall, 96x 
Pass: Batch: 156.740549ms GPU, 15.05s total GPU, 15.05s total wall, 96x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 257.491613ms GPU, 257.524974ms CPU, 15.19s total GPU, 15.20s total wall, 59x 
Pass: Batch: 257.489038ms GPU, 15.19s total GPU, 15.19s total wall, 59x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 257.345136ms GPU, 257.377093ms CPU, 15.18s total GPU, 15.19s total wall, 59x 
Pass: Batch: 257.405753ms GPU, 15.19s total GPU, 15.19s total wall, 59x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 307.011448ms GPU, 307.044123ms CPU, 15.04s total GPU, 15.05s total wall, 49x 
Pass: Batch: 306.220906ms GPU, 15.00s total GPU, 15.01s total wall, 49x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA GeForce RTX 4090

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
| CCCL_fp64emu_unp_high | 573440000 |     29x | 523.239 ms | 0.05% | 523.185 ms | 0.05% |   1.096G |     29x | 523.262 ms |  1367/16384 (8.34%) |      4042/16384 |    9.54e+01 |    4.60e-04 |        no |
|  CCCL_fp64emu_unp_mid | 573440000 |     31x | 496.692 ms | 0.05% | 496.653 ms | 0.05% |   1.155G |     31x | 496.648 ms |  1380/16384 (8.42%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     20x | 786.601 ms | 0.04% | 786.556 ms | 0.04% | 729.052M |     20x | 786.577 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      CCCL_fp32mp2_mid | 573440000 |    272x |  55.105 ms | 1.60% |  55.077 ms | 1.60% |  10.412G |    271x |  55.394 ms | 2355/16384 (14.37%) |      6104/16384 |    1.27e+02 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    267x |  56.248 ms | 1.47% |  56.220 ms | 1.47% |  10.200G |    267x |  56.283 ms | 2322/16384 (14.17%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|            uFP64_fast | 573440000 |     70x | 215.460 ms | 0.18% | 215.427 ms | 0.18% |   2.662G |     70x | 215.425 ms |  1359/16384 (8.29%) |      4040/16384 |    1.06e+02 |    4.55e-04 |        no |
|      SoftFloat_Inline | 573440000 |     15x |    1.041 s | 0.11% |    1.041 s | 0.11% | 551.016M |     15x |    1.040 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |     14x |    1.090 s | 0.01% |    1.090 s | 0.01% | 526.086M |     14x |    1.090 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |     96x | 156.321 ms | 0.23% | 156.284 ms | 0.23% |   3.669G |     96x | 156.741 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     59x | 257.525 ms | 0.15% | 257.492 ms | 0.15% |   2.227G |     59x | 257.489 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     59x | 257.377 ms | 0.14% | 257.345 ms | 0.14% |   2.228G |     59x | 257.406 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|           Native_FP64 | 573440000 |     49x | 307.044 ms | 0.08% | 307.011 ms | 0.08% |   1.868G |     49x | 306.221 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
