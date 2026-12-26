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
Run:  [1/14] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 77.504707ms GPU, 77.519639ms CPU, 15.04s total GPU, 15.05s total wall, 194x 
Pass: Batch: 77.117935ms GPU, 14.96s total GPU, 14.96s total wall, 194x
Run:  [2/14] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 74.348052ms GPU, 74.362773ms CPU, 15.02s total GPU, 15.03s total wall, 202x 
Pass: Batch: 74.347699ms GPU, 15.02s total GPU, 15.02s total wall, 202x
Run:  [3/14] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 36.087662ms GPU, 36.101967ms CPU, 14.98s total GPU, 15.01s total wall, 415x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (414 < 415)
Pass: Batch: 36.255867ms GPU, 15.01s total GPU, 15.01s total wall, 414x
Run:  [4/14] bench_npb_ep [Device=0 Class=B Method=uFP64_pure]
Pass: Cold: 36.350059ms GPU, 36.364628ms CPU, 14.98s total GPU, 15.01s total wall, 412x 
Pass: Batch: 36.425939ms GPU, 15.01s total GPU, 15.01s total wall, 412x
Run:  [5/14] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 29.701228ms GPU, 29.719287ms CPU, 14.97s total GPU, 15.01s total wall, 504x 
Pass: Batch: 29.727102ms GPU, 14.98s total GPU, 14.98s total wall, 504x
Run:  [6/14] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 134.826001ms GPU, 134.841253ms CPU, 15.10s total GPU, 15.11s total wall, 112x 
Pass: Batch: 134.850519ms GPU, 15.10s total GPU, 15.10s total wall, 112x
Run:  [7/14] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 29.577875ms GPU, 29.591930ms CPU, 14.97s total GPU, 15.00s total wall, 506x 
Pass: Batch: 29.582202ms GPU, 14.97s total GPU, 14.97s total wall, 506x
Run:  [8/14] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 8.672256ms GPU, 8.686385ms CPU, 2.91s total GPU, 2.94s total wall, 336x 
Pass: Batch: 8.675959ms GPU, 2.92s total GPU, 2.92s total wall, 336x
Run:  [9/14] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 11.469123ms GPU, 11.482526ms CPU, 4.29s total GPU, 4.32s total wall, 374x 
Pass: Batch: 11.478678ms GPU, 4.29s total GPU, 4.29s total wall, 374x
Run:  [10/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 6.344628ms GPU, 6.358367ms CPU, 2.04s total GPU, 2.06s total wall, 322x 
Pass: Batch: 6.350883ms GPU, 2.04s total GPU, 2.05s total wall, 322x
Run:  [11/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 10.105974ms GPU, 10.119436ms CPU, 4.14s total GPU, 4.17s total wall, 410x 
Pass: Batch: 10.108423ms GPU, 4.14s total GPU, 4.14s total wall, 410x
Run:  [12/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 104.213916ms GPU, 104.228698ms CPU, 15.01s total GPU, 15.02s total wall, 144x 
Pass: Batch: 104.228992ms GPU, 15.01s total GPU, 15.01s total wall, 144x
Run:  [13/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 44.386493ms GPU, 44.400059ms CPU, 15.00s total GPU, 15.03s total wall, 338x 
Pass: Batch: 44.392588ms GPU, 15.00s total GPU, 15.00s total wall, 338x
Run:  [14/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 70.841939ms GPU, 70.855951ms CPU, 15.02s total GPU, 15.03s total wall, 212x 
Pass: Batch: 70.828601ms GPU, 15.02s total GPU, 15.02s total wall, 212x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |        Native_FP64_libm | 2147483648 |    194x |  77.520 ms | 0.03% |  77.505 ms | 0.03% |  27.708G |    194x |  77.118 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |             Native_FP64 | 2147483648 |    202x |  74.363 ms | 0.01% |  74.348 ms | 0.01% |  28.884G |    202x |  74.348 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    415x |  36.102 ms | 0.36% |  36.088 ms | 0.36% |  59.507G |    414x |  36.256 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_pure | 2147483648 |    412x |  36.365 ms | 0.25% |  36.350 ms | 0.25% |  59.078G |    412x |  36.426 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    504x |  29.719 ms | 0.13% |  29.701 ms | 0.13% |  72.303G |    504x |  29.727 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |    112x | 134.841 ms | 0.07% | 134.826 ms | 0.07% |  15.928G |    112x | 134.851 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_fast | 2147483648 |    506x |  29.592 ms | 0.26% |  29.578 ms | 0.26% |  72.604G |    506x |  29.582 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    336x |   8.686 ms | 0.24% |   8.672 ms | 0.25% | 247.627G |    336x |   8.676 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    374x |  11.483 ms | 0.20% |  11.469 ms | 0.20% | 187.240G |    374x |  11.479 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    322x |   6.358 ms | 0.25% |   6.345 ms | 0.25% | 338.473G |    322x |   6.351 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    410x |  10.119 ms | 0.19% |  10.106 ms | 0.19% | 212.496G |    410x |  10.108 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    144x | 104.229 ms | 0.06% | 104.214 ms | 0.06% |  20.606G |    144x | 104.229 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    338x |  44.400 ms | 0.30% |  44.386 ms | 0.30% |  48.381G |    338x |  44.393 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    212x |  70.856 ms | 0.13% |  70.842 ms | 0.13% |  30.314G |    212x |  70.829 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
