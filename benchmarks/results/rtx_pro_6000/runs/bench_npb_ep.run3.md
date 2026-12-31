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
Run:  [1/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 34.358146ms GPU, 34.373228ms CPU, 12.58s total GPU, 12.61s total wall, 366x 
Pass: Batch: 34.354729ms GPU, 12.57s total GPU, 12.57s total wall, 366x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 34.376388ms GPU, 34.391391ms CPU, 13.13s total GPU, 13.17s total wall, 382x 
Pass: Batch: 34.376611ms GPU, 13.13s total GPU, 13.13s total wall, 382x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 75.229617ms GPU, 75.245230ms CPU, 15.05s total GPU, 15.06s total wall, 200x 
Pass: Batch: 75.230496ms GPU, 15.05s total GPU, 15.05s total wall, 200x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 7.861635ms GPU, 7.876328ms CPU, 2.56s total GPU, 2.59s total wall, 326x 
Pass: Batch: 7.860324ms GPU, 2.56s total GPU, 2.56s total wall, 326x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 67.762859ms GPU, 67.778517ms CPU, 15.04s total GPU, 15.07s total wall, 222x 
Pass: Batch: 67.759451ms GPU, 15.04s total GPU, 15.04s total wall, 222x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 132.819978ms GPU, 132.836715ms CPU, 15.01s total GPU, 15.02s total wall, 113x 
Pass: Batch: 132.817479ms GPU, 15.01s total GPU, 15.01s total wall, 113x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 41.556222ms GPU, 41.571352ms CPU, 13.30s total GPU, 13.33s total wall, 320x 
Pass: Batch: 41.550685ms GPU, 13.30s total GPU, 13.30s total wall, 320x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 78.087872ms GPU, 78.103594ms CPU, 14.99s total GPU, 15.01s total wall, 192x 
Pass: Batch: 78.093034ms GPU, 14.99s total GPU, 14.99s total wall, 192x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 29.372951ms GPU, 29.392048ms CPU, 9.46s total GPU, 9.49s total wall, 322x 
Pass: Batch: 29.373616ms GPU, 9.46s total GPU, 9.46s total wall, 322x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 10.346716ms GPU, 10.361319ms CPU, 4.14s total GPU, 4.18s total wall, 400x 
Pass: Batch: 10.342769ms GPU, 4.14s total GPU, 4.14s total wall, 400x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 9.130601ms GPU, 9.145185ms CPU, 2.83s total GPU, 2.86s total wall, 310x 
Pass: Batch: 9.126892ms GPU, 2.83s total GPU, 2.83s total wall, 310x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 27.741567ms GPU, 27.756535ms CPU, 10.60s total GPU, 10.64s total wall, 382x 
Pass: Batch: 27.738489ms GPU, 10.60s total GPU, 10.60s total wall, 382x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 100.307033ms GPU, 100.323372ms CPU, 15.05s total GPU, 15.06s total wall, 150x 
Pass: Batch: 100.306686ms GPU, 15.05s total GPU, 15.05s total wall, 150x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 144.702480ms GPU, 144.718690ms CPU, 15.05s total GPU, 15.06s total wall, 104x 
Pass: Batch: 144.692158ms GPU, 15.05s total GPU, 15.05s total wall, 104x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 5.728918ms GPU, 5.743455ms CPU, 1.78s total GPU, 1.80s total wall, 310x 
Pass: Batch: 5.725845ms GPU, 1.78s total GPU, 1.78s total wall, 310x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |                   uFP64 | 2147483648 |    366x |  34.373 ms | 0.02% |  34.358 ms | 0.02% |  62.503G |    366x |  34.355 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    382x |  34.391 ms | 0.02% |  34.376 ms | 0.02% |  62.470G |    382x |  34.377 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |             Native_FP64 | 2147483648 |    200x |  75.245 ms | 0.04% |  75.230 ms | 0.04% |  28.546G |    200x |  75.230 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                DF64_48b | 2147483648 |    326x |   7.876 ms | 0.03% |   7.862 ms | 0.03% | 273.160G |    326x |   7.860 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    222x |  67.779 ms | 0.01% |  67.763 ms | 0.01% |  31.691G |    222x |  67.759 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
|     B |               SoftFloat | 2147483648 |    113x | 132.837 ms | 0.01% | 132.820 ms | 0.01% |  16.168G |    113x | 132.817 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    320x |  41.571 ms | 0.01% |  41.556 ms | 0.01% |  51.677G |    320x |  41.551 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |        Native_FP64_libm | 2147483648 |    192x |  78.104 ms | 0.06% |  78.088 ms | 0.06% |  27.501G |    192x |  78.093 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |          uFP64_DualPipe | 2147483648 |    322x |  29.392 ms | 0.03% |  29.373 ms | 0.03% |  73.111G |    322x |  29.374 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |         DF64_48b_fdlibm | 2147483648 |    400x |  10.361 ms | 0.02% |  10.347 ms | 0.02% | 207.552G |    400x |  10.343 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    310x |   9.145 ms | 0.02% |   9.131 ms | 0.01% | 235.196G |    310x |   9.127 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |              uFP64_fast | 2147483648 |    382x |  27.757 ms | 0.01% |  27.742 ms | 0.01% |  77.410G |    382x |  27.738 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    150x | 100.323 ms | 0.01% | 100.307 ms | 0.02% |  21.409G |    150x | 100.307 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        SoftFloat_Inline | 2147483648 |    104x | 144.719 ms | 0.04% | 144.702 ms | 0.04% |  14.841G |    104x | 144.692 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    310x |   5.743 ms | 0.03% |   5.729 ms | 0.03% | 374.850G |    310x |   5.726 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
