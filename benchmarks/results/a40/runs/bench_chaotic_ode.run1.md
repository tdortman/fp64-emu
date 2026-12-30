# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45219 MiB Free / 45490 MiB Total
* Global Memory Bus Peak: 696 GB/sec (384-bit DDR @7251MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 6144 KiB
* Maximum Active Blocks: 16/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 614.471323ms GPU, 614.526820ms CPU, 15.36s total GPU, 15.36s total wall, 25x 
Pass: Batch: 614.414014ms GPU, 15.36s total GPU, 15.36s total wall, 25x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 522.707934ms GPU, 522.762244ms CPU, 15.16s total GPU, 15.16s total wall, 29x 
Pass: Batch: 524.477518ms GPU, 15.21s total GPU, 15.21s total wall, 29x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 527.714223ms GPU, 527.766677ms CPU, 15.30s total GPU, 15.31s total wall, 29x 
Pass: Batch: 528.923477ms GPU, 15.34s total GPU, 15.34s total wall, 29x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 427.318752ms GPU, 427.375051ms CPU, 15.38s total GPU, 15.39s total wall, 36x 
Pass: Batch: 389.239922ms GPU, 14.01s total GPU, 14.01s total wall, 36x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Warn: Current measurement timed out (16.40s) before accumulating min_samples (8 < 10)
Pass: Cold: 2049.096695ms GPU, 2049.237255ms CPU, 16.39s total GPU, 16.40s total wall, 8x 
Warn: Current measurement timed out (16.39s) before accumulating min_samples (8 < 10)
Pass: Batch: 2049.151581ms GPU, 16.39s total GPU, 16.39s total wall, 8x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Warn: Current measurement timed out (15.59s) before accumulating min_samples (8 < 10)
Pass: Cold: 1948.707184ms GPU, 1948.843887ms CPU, 15.59s total GPU, 15.59s total wall, 8x 
Warn: Current measurement timed out (15.59s) before accumulating min_samples (8 < 10)
Pass: Batch: 1948.420166ms GPU, 15.59s total GPU, 15.59s total wall, 8x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 441.150463ms GPU, 441.202879ms CPU, 15.00s total GPU, 15.00s total wall, 34x 
Pass: Batch: 441.204794ms GPU, 15.00s total GPU, 15.00s total wall, 34x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 117.186147ms GPU, 117.223272ms CPU, 15.00s total GPU, 15.01s total wall, 128x 
Pass: Batch: 117.247442ms GPU, 15.01s total GPU, 15.01s total wall, 128x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 115.253459ms GPU, 115.290543ms CPU, 15.10s total GPU, 15.11s total wall, 131x 
Pass: Batch: 115.241809ms GPU, 15.10s total GPU, 15.10s total wall, 131x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1570.447131ms GPU, 1570.565427ms CPU, 15.70s total GPU, 15.71s total wall, 10x 
Pass: Batch: 1570.482202ms GPU, 15.70s total GPU, 15.71s total wall, 10x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 997.465698ms GPU, 997.541914ms CPU, 15.96s total GPU, 15.96s total wall, 16x 
Pass: Batch: 998.273758ms GPU, 15.97s total GPU, 15.97s total wall, 16x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1050.750985ms GPU, 1050.841886ms CPU, 15.76s total GPU, 15.76s total wall, 15x 
Pass: Batch: 1050.711922ms GPU, 15.76s total GPU, 15.76s total wall, 15x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA A40

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|           Native_FP64 | 573440000 |     25x | 614.527 ms | 0.01% | 614.471 ms | 0.01% | 933.225M |     25x | 614.414 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     29x | 522.762 ms | 0.29% | 522.708 ms | 0.29% |   1.097G |     29x | 524.478 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     29x | 527.767 ms | 0.32% | 527.714 ms | 0.32% |   1.087G |     29x | 528.923 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |     36x | 427.375 ms | 0.07% | 427.319 ms | 0.07% |   1.342G |     36x | 389.240 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |      8x |    2.049 s | 0.05% |    2.049 s | 0.05% | 279.850M |      8x |    2.049 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      SoftFloat_Inline | 573440000 |      8x |    1.949 s | 0.05% |    1.949 s | 0.05% | 294.267M |      8x |    1.948 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |     34x | 441.203 ms | 0.05% | 441.150 ms | 0.04% |   1.300G |     34x | 441.205 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    128x | 117.223 ms | 0.23% | 117.186 ms | 0.23% |   4.893G |    128x | 117.247 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      CCCL_fp32mp2_mid | 573440000 |    131x | 115.291 ms | 0.22% | 115.253 ms | 0.22% |   4.975G |    131x | 115.242 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     10x |    1.571 s | 0.02% |    1.570 s | 0.02% | 365.144M |     10x |    1.570 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|  CCCL_fp64emu_unp_mid | 573440000 |     16x | 997.542 ms | 0.11% | 997.466 ms | 0.11% | 574.897M |     16x | 998.274 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
| CCCL_fp64emu_unp_high | 573440000 |     15x |    1.051 s | 0.11% |    1.051 s | 0.11% | 545.743M |     15x |    1.051 s |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
