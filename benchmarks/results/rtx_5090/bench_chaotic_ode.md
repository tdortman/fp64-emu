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
Run:  [1/11] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 226.146731ms GPU, 226.162363ms CPU, 15.15s total GPU, 15.16s total wall, 67x 
Pass: Batch: 225.957276ms GPU, 15.14s total GPU, 15.14s total wall, 67x
Run:  [2/11] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 169.608491ms GPU, 169.623602ms CPU, 15.10s total GPU, 15.10s total wall, 89x 
Pass: Batch: 169.761045ms GPU, 15.11s total GPU, 15.11s total wall, 89x
Run:  [3/11] bench_chaotic_ode [Device=0 Method=uFP64_pure]
Pass: Cold: 169.164477ms GPU, 169.179671ms CPU, 15.06s total GPU, 15.06s total wall, 89x 
Pass: Batch: 169.198940ms GPU, 15.06s total GPU, 15.06s total wall, 89x
Run:  [4/11] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 142.725329ms GPU, 142.743396ms CPU, 15.13s total GPU, 15.14s total wall, 106x 
Pass: Batch: 142.504642ms GPU, 15.11s total GPU, 15.11s total wall, 106x
Run:  [5/11] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 843.515279ms GPU, 843.531807ms CPU, 15.18s total GPU, 15.18s total wall, 18x 
Pass: Batch: 844.927704ms GPU, 15.21s total GPU, 15.21s total wall, 18x
Run:  [6/11] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 134.847826ms GPU, 134.863247ms CPU, 15.10s total GPU, 15.11s total wall, 112x 
Pass: Batch: 134.987098ms GPU, 15.12s total GPU, 15.12s total wall, 112x
Run:  [7/11] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 41.139180ms GPU, 41.153388ms CPU, 14.97s total GPU, 15.00s total wall, 364x 
Pass: Batch: 41.170664ms GPU, 14.99s total GPU, 14.99s total wall, 364x
Run:  [8/11] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 40.302339ms GPU, 40.316437ms CPU, 14.99s total GPU, 15.02s total wall, 372x 
Pass: Batch: 40.340629ms GPU, 15.01s total GPU, 15.01s total wall, 372x
Run:  [9/11] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 515.574298ms GPU, 515.589970ms CPU, 15.47s total GPU, 15.47s total wall, 30x 
Pass: Batch: 515.604429ms GPU, 15.47s total GPU, 15.47s total wall, 30x
Run:  [10/11] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 342.672268ms GPU, 342.687596ms CPU, 15.08s total GPU, 15.08s total wall, 44x 
Pass: Batch: 342.658456ms GPU, 15.08s total GPU, 15.08s total wall, 44x
Run:  [11/11] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 372.707901ms GPU, 372.723249ms CPU, 15.28s total GPU, 15.28s total wall, 41x 
Pass: Batch: 372.760506ms GPU, 15.28s total GPU, 15.28s total wall, 41x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|           Native_FP64 | 573440000 |     67x | 226.162 ms | 0.07% | 226.147 ms | 0.07% |   2.536G |     67x | 225.957 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     89x | 169.624 ms | 0.11% | 169.608 ms | 0.11% |   3.381G |     89x | 169.761 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_pure | 573440000 |     89x | 169.180 ms | 0.06% | 169.164 ms | 0.06% |   3.390G |     89x | 169.199 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |    106x | 142.743 ms | 0.08% | 142.725 ms | 0.08% |   4.018G |    106x | 142.505 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |     18x | 843.532 ms | 0.35% | 843.515 ms | 0.35% | 679.822M |     18x | 844.928 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |    112x | 134.863 ms | 0.08% | 134.848 ms | 0.08% |   4.252G |    112x | 134.987 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    364x |  41.153 ms | 0.35% |  41.139 ms | 0.35% |  13.939G |    364x |  41.171 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      CCCL_fp32mp2_mid | 573440000 |    372x |  40.316 ms | 0.34% |  40.302 ms | 0.34% |  14.228G |    372x |  40.341 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     30x | 515.590 ms | 0.03% | 515.574 ms | 0.03% |   1.112G |     30x | 515.604 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|  CCCL_fp64emu_unp_mid | 573440000 |     44x | 342.688 ms | 0.02% | 342.672 ms | 0.02% |   1.673G |     44x | 342.658 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
| CCCL_fp64emu_unp_high | 573440000 |     41x | 372.723 ms | 0.02% | 372.708 ms | 0.02% |   1.539G |     41x | 372.761 ms |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
