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
Pass: Cold: 371.725289ms GPU, 371.740812ms CPU, 15.24s total GPU, 15.24s total wall, 41x 
Pass: Batch: 371.734292ms GPU, 15.24s total GPU, 15.24s total wall, 41x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 342.404329ms GPU, 342.420209ms CPU, 15.07s total GPU, 15.07s total wall, 44x 
Pass: Batch: 342.399287ms GPU, 15.07s total GPU, 15.07s total wall, 44x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 512.415981ms GPU, 512.432977ms CPU, 15.37s total GPU, 15.37s total wall, 30x 
Pass: Batch: 512.447880ms GPU, 15.37s total GPU, 15.37s total wall, 30x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 39.831361ms GPU, 39.845815ms CPU, 14.98s total GPU, 15.00s total wall, 376x 
Pass: Batch: 39.896075ms GPU, 15.00s total GPU, 15.00s total wall, 376x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 40.781880ms GPU, 40.796481ms CPU, 15.01s total GPU, 15.03s total wall, 368x 
Pass: Batch: 40.822078ms GPU, 15.02s total GPU, 15.02s total wall, 368x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 136.100135ms GPU, 136.114995ms CPU, 15.11s total GPU, 15.12s total wall, 111x 
Pass: Batch: 136.133987ms GPU, 15.11s total GPU, 15.11s total wall, 111x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 749.142160ms GPU, 749.159830ms CPU, 15.73s total GPU, 15.73s total wall, 21x 
Pass: Batch: 747.651640ms GPU, 15.70s total GPU, 15.70s total wall, 21x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 841.901910ms GPU, 841.919561ms CPU, 15.15s total GPU, 15.16s total wall, 18x 
Pass: Batch: 841.795742ms GPU, 15.15s total GPU, 15.15s total wall, 18x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 144.709004ms GPU, 144.727001ms CPU, 15.05s total GPU, 15.06s total wall, 104x 
Pass: Batch: 144.562691ms GPU, 15.03s total GPU, 15.03s total wall, 104x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 170.396849ms GPU, 170.411812ms CPU, 14.99s total GPU, 15.00s total wall, 88x 
Pass: Batch: 170.421534ms GPU, 15.00s total GPU, 15.00s total wall, 88x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 170.080291ms GPU, 170.095484ms CPU, 15.14s total GPU, 15.14s total wall, 89x 
Pass: Batch: 170.079006ms GPU, 15.14s total GPU, 15.14s total wall, 89x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 227.375126ms GPU, 227.389675ms CPU, 15.01s total GPU, 15.01s total wall, 66x 
Pass: Batch: 225.894468ms GPU, 14.91s total GPU, 14.91s total wall, 66x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
| CCCL_fp64emu_unp_high | 573440000 |     41x | 371.741 ms | 0.02% | 371.725 ms | 0.02% |   1.543G |     41x | 371.734 ms |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
|  CCCL_fp64emu_unp_mid | 573440000 |     44x | 342.420 ms | 0.03% | 342.404 ms | 0.03% |   1.675G |     44x | 342.399 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     30x | 512.433 ms | 0.02% | 512.416 ms | 0.02% |   1.119G |     30x | 512.448 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      CCCL_fp32mp2_mid | 573440000 |    376x |  39.846 ms | 0.35% |  39.831 ms | 0.35% |  14.397G |    376x |  39.896 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    368x |  40.796 ms | 0.38% |  40.782 ms | 0.38% |  14.061G |    368x |  40.822 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|            uFP64_fast | 573440000 |    111x | 136.115 ms | 0.05% | 136.100 ms | 0.05% |   4.213G |    111x | 136.134 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|      SoftFloat_Inline | 573440000 |     21x | 749.160 ms | 0.22% | 749.142 ms | 0.22% | 765.462M |     21x | 747.652 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |     18x | 841.920 ms | 0.02% | 841.902 ms | 0.02% | 681.124M |     18x | 841.796 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |    104x | 144.727 ms | 0.15% | 144.709 ms | 0.15% |   3.963G |    104x | 144.563 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     88x | 170.412 ms | 0.07% | 170.397 ms | 0.07% |   3.365G |     88x | 170.422 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     89x | 170.095 ms | 0.06% | 170.080 ms | 0.06% |   3.372G |     89x | 170.079 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|           Native_FP64 | 573440000 |     66x | 227.390 ms | 0.24% | 227.375 ms | 0.24% |   2.522G |     66x | 225.894 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
