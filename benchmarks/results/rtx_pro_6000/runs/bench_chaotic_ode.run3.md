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
Run:  [1/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 400.613106ms GPU, 400.630333ms CPU, 15.22s total GPU, 15.23s total wall, 38x 
Pass: Batch: 400.602786ms GPU, 15.22s total GPU, 15.22s total wall, 38x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 198.134380ms GPU, 198.151467ms CPU, 15.06s total GPU, 15.07s total wall, 76x 
Pass: Batch: 198.082484ms GPU, 15.05s total GPU, 15.05s total wall, 76x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 158.826959ms GPU, 158.842411ms CPU, 15.09s total GPU, 15.10s total wall, 95x 
Pass: Batch: 158.824782ms GPU, 15.09s total GPU, 15.09s total wall, 95x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 598.975929ms GPU, 598.992912ms CPU, 15.57s total GPU, 15.58s total wall, 26x 
Pass: Batch: 599.014538ms GPU, 15.57s total GPU, 15.57s total wall, 26x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 270.964618ms GPU, 270.981157ms CPU, 15.17s total GPU, 15.18s total wall, 56x 
Pass: Batch: 270.093878ms GPU, 15.13s total GPU, 15.13s total wall, 56x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 434.948859ms GPU, 434.965655ms CPU, 15.22s total GPU, 15.23s total wall, 35x 
Pass: Batch: 434.929786ms GPU, 15.22s total GPU, 15.22s total wall, 35x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 998.473537ms GPU, 998.495975ms CPU, 15.98s total GPU, 15.98s total wall, 16x 
Pass: Batch: 998.499783ms GPU, 15.98s total GPU, 15.98s total wall, 16x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 44.343887ms GPU, 44.359266ms CPU, 14.99s total GPU, 15.02s total wall, 338x 
Pass: Batch: 44.329178ms GPU, 14.98s total GPU, 14.98s total wall, 338x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 168.011644ms GPU, 168.030590ms CPU, 15.12s total GPU, 15.13s total wall, 90x 
Pass: Batch: 167.733549ms GPU, 15.10s total GPU, 15.10s total wall, 90x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 198.959239ms GPU, 198.975551ms CPU, 15.12s total GPU, 15.13s total wall, 76x 
Pass: Batch: 198.959163ms GPU, 15.12s total GPU, 15.12s total wall, 76x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 45.218271ms GPU, 45.233425ms CPU, 15.01s total GPU, 15.05s total wall, 332x 
Pass: Batch: 45.212554ms GPU, 15.01s total GPU, 15.01s total wall, 332x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 885.838192ms GPU, 885.857583ms CPU, 15.06s total GPU, 15.06s total wall, 17x 
Pass: Batch: 885.892987ms GPU, 15.06s total GPU, 15.06s total wall, 17x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|  CCCL_fp64emu_unp_mid | 573440000 |     38x | 400.630 ms | 0.01% | 400.613 ms | 0.01% |   1.431G |     38x | 400.603 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
|                 uFP64 | 573440000 |     76x | 198.151 ms | 0.01% | 198.134 ms | 0.01% |   2.894G |     76x | 198.082 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |     95x | 158.842 ms | 0.00% | 158.827 ms | 0.00% |   3.610G |     95x | 158.825 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     26x | 598.993 ms | 0.00% | 598.976 ms | 0.00% | 957.367M |     26x | 599.015 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|           Native_FP64 | 573440000 |     56x | 270.981 ms | 0.11% | 270.965 ms | 0.11% |   2.116G |     56x | 270.094 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
| CCCL_fp64emu_unp_high | 573440000 |     35x | 434.966 ms | 0.01% | 434.949 ms | 0.01% |   1.318G |     35x | 434.930 ms |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
|             SoftFloat | 573440000 |     16x | 998.496 ms | 0.01% | 998.474 ms | 0.01% | 574.317M |     16x | 998.500 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      CCCL_fp32mp2_mid | 573440000 |    338x |  44.359 ms | 0.06% |  44.344 ms | 0.06% |  12.932G |    338x |  44.329 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|        uFP64_DualPipe | 573440000 |     90x | 168.031 ms | 0.02% | 168.012 ms | 0.02% |   3.413G |     90x | 167.734 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     76x | 198.976 ms | 0.03% | 198.959 ms | 0.03% |   2.882G |     76x | 198.959 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|              DF64_48b | 573440000 |    332x |  45.233 ms | 0.03% |  45.218 ms | 0.03% |  12.682G |    332x |  45.213 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      SoftFloat_Inline | 573440000 |     17x | 885.858 ms | 0.06% | 885.838 ms | 0.06% | 647.342M |     17x | 885.893 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
