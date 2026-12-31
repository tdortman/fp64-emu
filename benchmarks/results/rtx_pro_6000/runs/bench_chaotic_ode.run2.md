# Devices

## [0] `NVIDIA RTX PRO 6000 Blackwell Server Edition`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 188
* SM Default Clock Rate: 2430 MHz
* Global Memory: 96751 MiB Free / 97311 MiB Total
* Global Memory Bus Peak: 1597 GB/sec (512-bit DDR @12481MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 131072 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 434.829225ms GPU, 434.847007ms CPU, 15.22s total GPU, 15.22s total wall, 35x 
Pass: Batch: 434.812367ms GPU, 15.22s total GPU, 15.22s total wall, 35x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 400.552154ms GPU, 400.569974ms CPU, 15.22s total GPU, 15.22s total wall, 38x 
Pass: Batch: 400.561842ms GPU, 15.22s total GPU, 15.22s total wall, 38x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 599.435385ms GPU, 599.453632ms CPU, 15.59s total GPU, 15.59s total wall, 26x 
Pass: Batch: 599.256467ms GPU, 15.58s total GPU, 15.58s total wall, 26x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 44.327854ms GPU, 44.343212ms CPU, 14.98s total GPU, 15.02s total wall, 338x 
Pass: Batch: 44.323838ms GPU, 14.98s total GPU, 14.98s total wall, 338x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 45.225096ms GPU, 45.240359ms CPU, 14.97s total GPU, 15.00s total wall, 331x 
Pass: Batch: 45.222954ms GPU, 14.97s total GPU, 14.97s total wall, 331x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 158.825881ms GPU, 158.842766ms CPU, 15.09s total GPU, 15.10s total wall, 95x 
Pass: Batch: 158.823898ms GPU, 15.09s total GPU, 15.09s total wall, 95x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 885.972868ms GPU, 885.992191ms CPU, 15.06s total GPU, 15.06s total wall, 17x 
Pass: Batch: 885.938258ms GPU, 15.06s total GPU, 15.06s total wall, 17x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 998.513474ms GPU, 998.532607ms CPU, 15.98s total GPU, 15.98s total wall, 16x 
Pass: Batch: 998.570587ms GPU, 15.98s total GPU, 15.98s total wall, 16x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 168.301698ms GPU, 168.321034ms CPU, 15.15s total GPU, 15.16s total wall, 90x 
Pass: Batch: 168.040888ms GPU, 15.12s total GPU, 15.12s total wall, 90x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 199.126366ms GPU, 199.142539ms CPU, 15.13s total GPU, 15.14s total wall, 76x 
Pass: Batch: 199.105700ms GPU, 15.13s total GPU, 15.13s total wall, 76x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 198.003995ms GPU, 198.019977ms CPU, 15.05s total GPU, 15.06s total wall, 76x 
Pass: Batch: 197.970136ms GPU, 15.05s total GPU, 15.05s total wall, 76x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 270.908251ms GPU, 270.924759ms CPU, 15.17s total GPU, 15.18s total wall, 56x 
Pass: Batch: 270.071161ms GPU, 15.12s total GPU, 15.12s total wall, 56x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
| CCCL_fp64emu_unp_high | 573440000 |     35x | 434.847 ms | 0.02% | 434.829 ms | 0.02% |   1.319G |     35x | 434.812 ms |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
|  CCCL_fp64emu_unp_mid | 573440000 |     38x | 400.570 ms | 0.01% | 400.552 ms | 0.01% |   1.432G |     38x | 400.562 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     26x | 599.454 ms | 0.03% | 599.435 ms | 0.03% | 956.634M |     26x | 599.256 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      CCCL_fp32mp2_mid | 573440000 |    338x |  44.343 ms | 0.04% |  44.328 ms | 0.04% |  12.936G |    338x |  44.324 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    331x |  45.240 ms | 0.03% |  45.225 ms | 0.03% |  12.680G |    331x |  45.223 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|            uFP64_fast | 573440000 |     95x | 158.843 ms | 0.01% | 158.826 ms | 0.01% |   3.610G |     95x | 158.824 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|      SoftFloat_Inline | 573440000 |     17x | 885.992 ms | 0.06% | 885.973 ms | 0.06% | 647.243M |     17x | 885.938 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |     16x | 998.533 ms | 0.02% | 998.513 ms | 0.02% | 574.294M |     16x | 998.571 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |     90x | 168.321 ms | 0.03% | 168.302 ms | 0.03% |   3.407G |     90x | 168.041 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     76x | 199.143 ms | 0.02% | 199.126 ms | 0.02% |   2.880G |     76x | 199.106 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     76x | 198.020 ms | 0.04% | 198.004 ms | 0.04% |   2.896G |     76x | 197.970 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|           Native_FP64 | 573440000 |     56x | 270.925 ms | 0.08% | 270.908 ms | 0.08% |   2.117G |     56x | 270.071 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
