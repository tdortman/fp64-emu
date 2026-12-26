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
Pass: Cold: 226.211702ms GPU, 226.226466ms CPU, 15.16s total GPU, 15.16s total wall, 67x 
Pass: Batch: 225.892523ms GPU, 15.13s total GPU, 15.13s total wall, 67x
Run:  [2/11] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 165.290828ms GPU, 165.306226ms CPU, 15.04s total GPU, 15.05s total wall, 91x 
Pass: Batch: 165.605260ms GPU, 15.07s total GPU, 15.07s total wall, 91x
Run:  [3/11] bench_chaotic_ode [Device=0 Method=uFP64_pure]
Pass: Cold: 166.461857ms GPU, 166.476689ms CPU, 15.15s total GPU, 15.15s total wall, 91x 
Pass: Batch: 166.538975ms GPU, 15.16s total GPU, 15.16s total wall, 91x
Run:  [4/11] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 140.306222ms GPU, 140.324140ms CPU, 15.01s total GPU, 15.02s total wall, 107x 
Pass: Batch: 140.001711ms GPU, 14.98s total GPU, 14.98s total wall, 107x
Run:  [5/11] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 841.804009ms GPU, 841.822596ms CPU, 15.15s total GPU, 15.15s total wall, 18x 
Pass: Batch: 842.333344ms GPU, 15.16s total GPU, 15.16s total wall, 18x
Run:  [6/11] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 135.357947ms GPU, 135.373494ms CPU, 15.02s total GPU, 15.03s total wall, 111x 
Pass: Batch: 135.404518ms GPU, 15.03s total GPU, 15.03s total wall, 111x
Run:  [7/11] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 40.661136ms GPU, 40.675374ms CPU, 15.00s total GPU, 15.03s total wall, 369x 
Pass: Batch: 40.726933ms GPU, 15.03s total GPU, 15.03s total wall, 369x
Run:  [8/11] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 39.910368ms GPU, 39.924555ms CPU, 15.01s total GPU, 15.03s total wall, 376x 
Pass: Batch: 39.915738ms GPU, 15.01s total GPU, 15.01s total wall, 376x
Run:  [9/11] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 512.632900ms GPU, 512.648144ms CPU, 15.38s total GPU, 15.38s total wall, 30x 
Pass: Batch: 512.607554ms GPU, 15.38s total GPU, 15.38s total wall, 30x
Run:  [10/11] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 342.435179ms GPU, 342.450785ms CPU, 15.07s total GPU, 15.07s total wall, 44x 
Pass: Batch: 342.440306ms GPU, 15.07s total GPU, 15.07s total wall, 44x
Run:  [11/11] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 371.696142ms GPU, 371.711770ms CPU, 15.24s total GPU, 15.24s total wall, 41x 
Pass: Batch: 371.698834ms GPU, 15.24s total GPU, 15.24s total wall, 41x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|           Native_FP64 | 573440000 |     67x | 226.226 ms | 0.13% | 226.212 ms | 0.13% |   2.535G |     67x | 225.893 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     91x | 165.306 ms | 0.11% | 165.291 ms | 0.11% |   3.469G |     91x | 165.605 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_pure | 573440000 |     91x | 166.477 ms | 0.07% | 166.462 ms | 0.07% |   3.445G |     91x | 166.539 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |    107x | 140.324 ms | 0.11% | 140.306 ms | 0.11% |   4.087G |    107x | 140.002 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |     18x | 841.823 ms | 0.02% | 841.804 ms | 0.02% | 681.204M |     18x | 842.333 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |    111x | 135.373 ms | 0.07% | 135.358 ms | 0.07% |   4.236G |    111x | 135.405 ms |  1360/16384 (8.30%) |      4051/16384 |    9.95e+01 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    369x |  40.675 ms | 0.40% |  40.661 ms | 0.40% |  14.103G |    369x |  40.727 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      CCCL_fp32mp2_mid | 573440000 |    376x |  39.925 ms | 0.30% |  39.910 ms | 0.30% |  14.368G |    376x |  39.916 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     30x | 512.648 ms | 0.02% | 512.633 ms | 0.02% |   1.119G |     30x | 512.608 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|  CCCL_fp64emu_unp_mid | 573440000 |     44x | 342.451 ms | 0.02% | 342.435 ms | 0.02% |   1.675G |     44x | 342.440 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
| CCCL_fp64emu_unp_high | 573440000 |     41x | 371.712 ms | 0.02% | 371.696 ms | 0.02% |   1.543G |     41x | 371.699 ms |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
