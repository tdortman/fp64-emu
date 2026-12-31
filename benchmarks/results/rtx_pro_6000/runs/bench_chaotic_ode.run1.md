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
Run:  [1/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 270.845477ms GPU, 270.862039ms CPU, 15.17s total GPU, 15.17s total wall, 56x 
Pass: Batch: 270.088258ms GPU, 15.12s total GPU, 15.13s total wall, 56x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 198.135634ms GPU, 198.151723ms CPU, 15.06s total GPU, 15.07s total wall, 76x 
Pass: Batch: 198.150553ms GPU, 15.06s total GPU, 15.06s total wall, 76x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 199.119629ms GPU, 199.135855ms CPU, 15.13s total GPU, 15.14s total wall, 76x 
Pass: Batch: 199.043813ms GPU, 15.13s total GPU, 15.13s total wall, 76x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 168.317309ms GPU, 168.336058ms CPU, 15.15s total GPU, 15.16s total wall, 90x 
Pass: Batch: 168.180561ms GPU, 15.14s total GPU, 15.14s total wall, 90x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 998.581055ms GPU, 998.600243ms CPU, 15.98s total GPU, 15.98s total wall, 16x 
Pass: Batch: 998.528507ms GPU, 15.98s total GPU, 15.98s total wall, 16x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 885.875050ms GPU, 885.893583ms CPU, 15.06s total GPU, 15.06s total wall, 17x 
Pass: Batch: 885.869137ms GPU, 15.06s total GPU, 15.06s total wall, 17x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 158.822734ms GPU, 158.838966ms CPU, 15.09s total GPU, 15.10s total wall, 95x 
Pass: Batch: 158.821913ms GPU, 15.09s total GPU, 15.09s total wall, 95x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 45.222831ms GPU, 45.238235ms CPU, 14.97s total GPU, 15.00s total wall, 331x 
Pass: Batch: 45.216308ms GPU, 14.97s total GPU, 14.97s total wall, 331x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 44.320556ms GPU, 44.335649ms CPU, 14.98s total GPU, 15.01s total wall, 338x 
Pass: Batch: 44.324406ms GPU, 14.98s total GPU, 14.98s total wall, 338x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 598.942603ms GPU, 598.960837ms CPU, 15.57s total GPU, 15.58s total wall, 26x 
Pass: Batch: 598.950200ms GPU, 15.57s total GPU, 15.57s total wall, 26x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 400.409976ms GPU, 400.427497ms CPU, 15.22s total GPU, 15.22s total wall, 38x 
Pass: Batch: 400.403274ms GPU, 15.22s total GPU, 15.22s total wall, 38x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 434.684460ms GPU, 434.702255ms CPU, 15.21s total GPU, 15.22s total wall, 35x 
Pass: Batch: 434.785588ms GPU, 15.22s total GPU, 15.22s total wall, 35x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|           Native_FP64 | 573440000 |     56x | 270.862 ms | 0.09% | 270.845 ms | 0.09% |   2.117G |     56x | 270.088 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     76x | 198.152 ms | 0.01% | 198.136 ms | 0.01% |   2.894G |     76x | 198.151 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     76x | 199.136 ms | 0.03% | 199.120 ms | 0.03% |   2.880G |     76x | 199.044 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |     90x | 168.336 ms | 0.03% | 168.317 ms | 0.03% |   3.407G |     90x | 168.181 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |     16x | 998.600 ms | 0.02% | 998.581 ms | 0.02% | 574.255M |     16x | 998.529 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      SoftFloat_Inline | 573440000 |     17x | 885.894 ms | 0.03% | 885.875 ms | 0.03% | 647.315M |     17x | 885.869 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |     95x | 158.839 ms | 0.00% | 158.823 ms | 0.00% |   3.611G |     95x | 158.822 ms |  1376/16384 (8.40%) |      4048/16384 |    1.06e+02 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    331x |  45.238 ms | 0.04% |  45.223 ms | 0.04% |  12.680G |    331x |  45.216 ms | 2333/16384 (14.24%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      CCCL_fp32mp2_mid | 573440000 |    338x |  44.336 ms | 0.03% |  44.321 ms | 0.03% |  12.938G |    338x |  44.324 ms | 2363/16384 (14.42%) |      6107/16384 |    1.27e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     26x | 598.961 ms | 0.00% | 598.943 ms | 0.00% | 957.421M |     26x | 598.950 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|  CCCL_fp64emu_unp_mid | 573440000 |     38x | 400.427 ms | 0.01% | 400.410 ms | 0.01% |   1.432G |     38x | 400.403 ms |  1370/16384 (8.36%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
| CCCL_fp64emu_unp_high | 573440000 |     35x | 434.702 ms | 0.00% | 434.684 ms | 0.00% |   1.319G |     35x | 434.786 ms |  1362/16384 (8.31%) |      4056/16384 |    9.54e+01 |    4.55e-04 |        no |
