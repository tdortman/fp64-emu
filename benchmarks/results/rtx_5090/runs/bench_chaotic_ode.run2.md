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
Run:  [1/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 371.715395ms GPU, 371.731034ms CPU, 15.24s total GPU, 15.24s total wall, 41x 
Pass: Batch: 371.717505ms GPU, 15.24s total GPU, 15.24s total wall, 41x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 342.428768ms GPU, 342.443272ms CPU, 15.07s total GPU, 15.07s total wall, 44x 
Pass: Batch: 342.423025ms GPU, 15.07s total GPU, 15.07s total wall, 44x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 512.476731ms GPU, 512.491620ms CPU, 15.37s total GPU, 15.38s total wall, 30x 
Pass: Batch: 512.500905ms GPU, 15.38s total GPU, 15.38s total wall, 30x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 39.891244ms GPU, 39.905320ms CPU, 15.00s total GPU, 15.03s total wall, 376x 
Pass: Batch: 39.951075ms GPU, 15.02s total GPU, 15.02s total wall, 376x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 40.811099ms GPU, 40.824706ms CPU, 14.98s total GPU, 15.00s total wall, 367x 
Pass: Batch: 40.855890ms GPU, 14.99s total GPU, 14.99s total wall, 367x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 136.154351ms GPU, 136.168358ms CPU, 15.11s total GPU, 15.12s total wall, 111x 
Pass: Batch: 136.153498ms GPU, 15.11s total GPU, 15.11s total wall, 111x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 750.156287ms GPU, 750.175749ms CPU, 15.00s total GPU, 15.00s total wall, 20x 
Pass: Batch: 746.774292ms GPU, 14.94s total GPU, 14.94s total wall, 20x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 841.794790ms GPU, 841.812075ms CPU, 15.15s total GPU, 15.15s total wall, 18x 
Pass: Batch: 841.671963ms GPU, 15.15s total GPU, 15.15s total wall, 18x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 143.627276ms GPU, 143.643816ms CPU, 15.08s total GPU, 15.09s total wall, 105x 
Pass: Batch: 143.455720ms GPU, 15.06s total GPU, 15.06s total wall, 105x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 170.404749ms GPU, 170.419008ms CPU, 15.00s total GPU, 15.00s total wall, 88x 
Pass: Batch: 170.422814ms GPU, 15.00s total GPU, 15.00s total wall, 88x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 169.635817ms GPU, 169.649828ms CPU, 15.10s total GPU, 15.10s total wall, 89x 
Pass: Batch: 169.649704ms GPU, 15.10s total GPU, 15.10s total wall, 89x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 227.369379ms GPU, 227.383617ms CPU, 15.01s total GPU, 15.01s total wall, 66x 
Pass: Batch: 225.894670ms GPU, 14.91s total GPU, 14.91s total wall, 66x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
| CCCL_fp64emu_unp_high | 573440000 |     41x | 371.731 ms | 0.02% | 371.715 ms | 0.02% |   1.543G |     41x | 371.718 ms |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
|  CCCL_fp64emu_unp_mid | 573440000 |     44x | 342.443 ms | 0.02% | 342.429 ms | 0.02% |   1.675G |     44x | 342.423 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     30x | 512.492 ms | 0.03% | 512.477 ms | 0.03% |   1.119G |     30x | 512.501 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      CCCL_fp32mp2_mid | 573440000 |    376x |  39.905 ms | 0.35% |  39.891 ms | 0.35% |  14.375G |    376x |  39.951 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    367x |  40.825 ms | 0.39% |  40.811 ms | 0.39% |  14.051G |    367x |  40.856 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|            uFP64_fast | 573440000 |    111x | 136.168 ms | 0.07% | 136.154 ms | 0.07% |   4.212G |    111x | 136.153 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|      SoftFloat_Inline | 573440000 |     20x | 750.176 ms | 0.35% | 750.156 ms | 0.35% | 764.427M |     20x | 746.774 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |     18x | 841.812 ms | 0.02% | 841.795 ms | 0.02% | 681.211M |     18x | 841.672 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |    105x | 143.644 ms | 0.13% | 143.627 ms | 0.13% |   3.993G |    105x | 143.456 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     88x | 170.419 ms | 0.05% | 170.405 ms | 0.05% |   3.365G |     88x | 170.423 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     89x | 169.650 ms | 0.06% | 169.636 ms | 0.06% |   3.380G |     89x | 169.650 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|           Native_FP64 | 573440000 |     66x | 227.384 ms | 0.25% | 227.369 ms | 0.25% |   2.522G |     66x | 225.895 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
