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
Pass: Cold: 227.285100ms GPU, 227.300752ms CPU, 15.00s total GPU, 15.01s total wall, 66x 
Pass: Batch: 226.112052ms GPU, 14.92s total GPU, 14.92s total wall, 66x
Run:  [2/11] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 169.763851ms GPU, 169.779018ms CPU, 15.11s total GPU, 15.12s total wall, 89x 
Pass: Batch: 169.845048ms GPU, 15.12s total GPU, 15.12s total wall, 89x
Run:  [3/11] bench_chaotic_ode [Device=0 Method=uFP64_pure]
Pass: Cold: 169.226745ms GPU, 169.241581ms CPU, 15.06s total GPU, 15.07s total wall, 89x 
Pass: Batch: 169.278985ms GPU, 15.07s total GPU, 15.07s total wall, 89x
Run:  [4/11] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 142.787751ms GPU, 142.805413ms CPU, 14.99s total GPU, 15.00s total wall, 105x 
Pass: Batch: 142.585264ms GPU, 14.97s total GPU, 14.97s total wall, 105x
Run:  [5/11] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 846.690250ms GPU, 846.706781ms CPU, 15.24s total GPU, 15.24s total wall, 18x 
Pass: Batch: 844.311228ms GPU, 15.20s total GPU, 15.20s total wall, 18x
Run:  [6/11] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 134.928832ms GPU, 134.943300ms CPU, 15.11s total GPU, 15.12s total wall, 112x 
Warn: Current measurement timed out (15.00s) before accumulating min_samples (111 < 112)
Pass: Batch: 135.155396ms GPU, 15.00s total GPU, 15.00s total wall, 111x
Run:  [7/11] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 41.181913ms GPU, 41.196192ms CPU, 14.99s total GPU, 15.02s total wall, 364x 
Pass: Batch: 41.220408ms GPU, 15.00s total GPU, 15.00s total wall, 364x
Run:  [8/11] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 40.341281ms GPU, 40.355557ms CPU, 15.01s total GPU, 15.03s total wall, 372x 
Pass: Batch: 40.397311ms GPU, 15.03s total GPU, 15.03s total wall, 372x
Run:  [9/11] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 516.003192ms GPU, 516.064188ms CPU, 15.48s total GPU, 15.48s total wall, 30x 
Pass: Batch: 515.962941ms GPU, 15.48s total GPU, 15.48s total wall, 30x
Run:  [10/11] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 342.780511ms GPU, 342.795986ms CPU, 15.08s total GPU, 15.09s total wall, 44x 
Pass: Batch: 342.806948ms GPU, 15.08s total GPU, 15.08s total wall, 44x
Run:  [11/11] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 372.968875ms GPU, 372.984241ms CPU, 15.29s total GPU, 15.29s total wall, 41x 
Pass: Batch: 373.069996ms GPU, 15.30s total GPU, 15.30s total wall, 41x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|           Native_FP64 | 573440000 |     66x | 227.301 ms | 0.11% | 227.285 ms | 0.11% |   2.523G |     66x | 226.112 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     89x | 169.779 ms | 0.09% | 169.764 ms | 0.09% |   3.378G |     89x | 169.845 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_pure | 573440000 |     89x | 169.242 ms | 0.06% | 169.227 ms | 0.06% |   3.389G |     89x | 169.279 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |    105x | 142.805 ms | 0.08% | 142.788 ms | 0.08% |   4.016G |    105x | 142.585 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |     18x | 846.707 ms | 0.51% | 846.690 ms | 0.51% | 677.272M |     18x | 844.311 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |    112x | 134.943 ms | 0.09% | 134.929 ms | 0.09% |   4.250G |    111x | 135.155 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    364x |  41.196 ms | 0.35% |  41.182 ms | 0.35% |  13.925G |    364x |  41.220 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      CCCL_fp32mp2_mid | 573440000 |    372x |  40.356 ms | 0.33% |  40.341 ms | 0.33% |  14.215G |    372x |  40.397 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     30x | 516.064 ms | 0.04% | 516.003 ms | 0.02% |   1.111G |     30x | 515.963 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|  CCCL_fp64emu_unp_mid | 573440000 |     44x | 342.796 ms | 0.03% | 342.781 ms | 0.03% |   1.673G |     44x | 342.807 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
| CCCL_fp64emu_unp_high | 573440000 |     41x | 372.984 ms | 0.04% | 372.969 ms | 0.04% |   1.538G |     41x | 373.070 ms |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
