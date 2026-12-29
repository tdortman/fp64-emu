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
Run:  [1/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 226.484681ms GPU, 226.499869ms CPU, 15.17s total GPU, 15.18s total wall, 67x 
Pass: Batch: 225.915567ms GPU, 15.14s total GPU, 15.14s total wall, 67x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 169.784102ms GPU, 169.798986ms CPU, 15.11s total GPU, 15.12s total wall, 89x 
Pass: Batch: 169.999747ms GPU, 15.13s total GPU, 15.13s total wall, 89x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 170.426940ms GPU, 170.442124ms CPU, 15.00s total GPU, 15.00s total wall, 88x 
Pass: Batch: 170.495428ms GPU, 15.00s total GPU, 15.00s total wall, 88x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 145.034704ms GPU, 145.052503ms CPU, 15.08s total GPU, 15.09s total wall, 104x 
Pass: Batch: 144.868032ms GPU, 15.07s total GPU, 15.07s total wall, 104x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 842.361742ms GPU, 842.379288ms CPU, 15.16s total GPU, 15.16s total wall, 18x 
Pass: Batch: 841.774706ms GPU, 15.15s total GPU, 15.15s total wall, 18x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 746.900969ms GPU, 746.918123ms CPU, 15.68s total GPU, 15.69s total wall, 21x 
Pass: Batch: 746.807030ms GPU, 15.68s total GPU, 15.68s total wall, 21x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 135.995632ms GPU, 136.010664ms CPU, 15.10s total GPU, 15.10s total wall, 111x 
Pass: Batch: 136.052967ms GPU, 15.10s total GPU, 15.10s total wall, 111x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 40.626414ms GPU, 40.640485ms CPU, 14.99s total GPU, 15.02s total wall, 369x 
Pass: Batch: 40.721184ms GPU, 15.03s total GPU, 15.03s total wall, 369x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 39.852915ms GPU, 39.867089ms CPU, 14.98s total GPU, 15.01s total wall, 376x 
Pass: Batch: 39.907123ms GPU, 15.01s total GPU, 15.01s total wall, 376x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 512.700417ms GPU, 512.716006ms CPU, 15.38s total GPU, 15.38s total wall, 30x 
Pass: Batch: 512.729549ms GPU, 15.38s total GPU, 15.38s total wall, 30x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 342.455226ms GPU, 342.470563ms CPU, 15.07s total GPU, 15.07s total wall, 44x 
Pass: Batch: 342.421300ms GPU, 15.07s total GPU, 15.07s total wall, 44x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 371.749390ms GPU, 371.764298ms CPU, 15.24s total GPU, 15.24s total wall, 41x 
Pass: Batch: 371.757574ms GPU, 15.24s total GPU, 15.24s total wall, 41x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|           Native_FP64 | 573440000 |     67x | 226.500 ms | 0.22% | 226.485 ms | 0.22% |   2.532G |     67x | 225.916 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     89x | 169.799 ms | 0.12% | 169.784 ms | 0.12% |   3.377G |     89x | 170.000 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     88x | 170.442 ms | 0.04% | 170.427 ms | 0.04% |   3.365G |     88x | 170.495 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |    104x | 145.053 ms | 0.08% | 145.035 ms | 0.08% |   3.954G |    104x | 144.868 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |     18x | 842.379 ms | 0.20% | 842.362 ms | 0.20% | 680.753M |     18x | 841.775 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      SoftFloat_Inline | 573440000 |     21x | 746.918 ms | 0.07% | 746.901 ms | 0.07% | 767.759M |     21x | 746.807 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |    111x | 136.011 ms | 0.06% | 135.996 ms | 0.06% |   4.217G |    111x | 136.053 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    369x |  40.640 ms | 0.37% |  40.626 ms | 0.37% |  14.115G |    369x |  40.721 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      CCCL_fp32mp2_mid | 573440000 |    376x |  39.867 ms | 0.22% |  39.853 ms | 0.22% |  14.389G |    376x |  39.907 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     30x | 512.716 ms | 0.03% | 512.700 ms | 0.03% |   1.118G |     30x | 512.730 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|  CCCL_fp64emu_unp_mid | 573440000 |     44x | 342.471 ms | 0.02% | 342.455 ms | 0.02% |   1.674G |     44x | 342.421 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
| CCCL_fp64emu_unp_high | 573440000 |     41x | 371.764 ms | 0.02% | 371.749 ms | 0.02% |   1.543G |     41x | 371.758 ms |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
