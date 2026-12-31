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
Run:  [1/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 67.761659ms GPU, 67.777267ms CPU, 15.04s total GPU, 15.07s total wall, 222x 
Pass: Batch: 67.764518ms GPU, 15.04s total GPU, 15.04s total wall, 222x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 41.553632ms GPU, 41.568892ms CPU, 15.00s total GPU, 15.04s total wall, 361x 
Pass: Batch: 41.554039ms GPU, 15.00s total GPU, 15.00s total wall, 361x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 100.308575ms GPU, 100.324370ms CPU, 15.05s total GPU, 15.06s total wall, 150x 
Pass: Batch: 100.307805ms GPU, 15.05s total GPU, 15.05s total wall, 150x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 9.130457ms GPU, 9.145114ms CPU, 2.76s total GPU, 2.78s total wall, 302x 
Pass: Batch: 9.126688ms GPU, 2.76s total GPU, 2.76s total wall, 302x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 5.728793ms GPU, 5.743495ms CPU, 1.76s total GPU, 1.79s total wall, 308x 
Pass: Batch: 5.725394ms GPU, 1.76s total GPU, 1.76s total wall, 308x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 10.345565ms GPU, 10.360352ms CPU, 3.39s total GPU, 3.42s total wall, 328x 
Pass: Batch: 10.342172ms GPU, 3.39s total GPU, 3.39s total wall, 328x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 7.861116ms GPU, 7.875736ms CPU, 2.44s total GPU, 2.47s total wall, 310x 
Pass: Batch: 7.858949ms GPU, 2.44s total GPU, 2.44s total wall, 310x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 27.742853ms GPU, 27.757869ms CPU, 9.43s total GPU, 9.47s total wall, 340x 
Pass: Batch: 27.740253ms GPU, 9.43s total GPU, 9.43s total wall, 340x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 144.827699ms GPU, 144.843891ms CPU, 15.06s total GPU, 15.07s total wall, 104x 
Pass: Batch: 144.821482ms GPU, 15.06s total GPU, 15.06s total wall, 104x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 132.818926ms GPU, 132.834867ms CPU, 15.01s total GPU, 15.02s total wall, 113x 
Pass: Batch: 132.817435ms GPU, 15.01s total GPU, 15.01s total wall, 113x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 29.371741ms GPU, 29.390754ms CPU, 14.95s total GPU, 15.00s total wall, 509x 
Pass: Batch: 29.376125ms GPU, 14.95s total GPU, 14.95s total wall, 509x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 34.377750ms GPU, 34.392747ms CPU, 14.92s total GPU, 14.96s total wall, 434x 
Pass: Batch: 34.372854ms GPU, 14.92s total GPU, 14.92s total wall, 434x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 34.352369ms GPU, 34.367215ms CPU, 10.58s total GPU, 10.61s total wall, 308x 
Pass: Batch: 34.351260ms GPU, 10.58s total GPU, 10.58s total wall, 308x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 75.210241ms GPU, 75.225721ms CPU, 15.04s total GPU, 15.06s total wall, 200x 
Pass: Batch: 75.227684ms GPU, 15.05s total GPU, 15.05s total wall, 200x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 78.094297ms GPU, 78.109748ms CPU, 14.99s total GPU, 15.01s total wall, 192x 
Pass: Batch: 78.084110ms GPU, 14.99s total GPU, 14.99s total wall, 192x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    222x |  67.777 ms | 0.01% |  67.762 ms | 0.01% |  31.692G |    222x |  67.765 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    361x |  41.569 ms | 0.01% |  41.554 ms | 0.01% |  51.680G |    361x |  41.554 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    150x | 100.324 ms | 0.01% | 100.309 ms | 0.01% |  21.409G |    150x | 100.308 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    302x |   9.145 ms | 0.02% |   9.130 ms | 0.02% | 235.200G |    302x |   9.127 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    308x |   5.743 ms | 0.03% |   5.729 ms | 0.02% | 374.858G |    308x |   5.725 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    328x |  10.360 ms | 0.02% |  10.346 ms | 0.02% | 207.575G |    328x |  10.342 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    310x |   7.876 ms | 0.02% |   7.861 ms | 0.02% | 273.178G |    310x |   7.859 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |              uFP64_fast | 2147483648 |    340x |  27.758 ms | 0.01% |  27.743 ms | 0.01% |  77.407G |    340x |  27.740 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |        SoftFloat_Inline | 2147483648 |    104x | 144.844 ms | 0.04% | 144.828 ms | 0.04% |  14.828G |    104x | 144.821 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |    113x | 132.835 ms | 0.01% | 132.819 ms | 0.01% |  16.169G |    113x | 132.817 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    509x |  29.391 ms | 0.02% |  29.372 ms | 0.02% |  73.114G |    509x |  29.376 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    434x |  34.393 ms | 0.02% |  34.378 ms | 0.02% |  62.467G |    434x |  34.373 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    308x |  34.367 ms | 0.01% |  34.352 ms | 0.01% |  62.513G |    308x |  34.351 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |             Native_FP64 | 2147483648 |    200x |  75.226 ms | 0.06% |  75.210 ms | 0.06% |  28.553G |    200x |  75.228 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        Native_FP64_libm | 2147483648 |    192x |  78.110 ms | 0.01% |  78.094 ms | 0.01% |  27.499G |    192x |  78.084 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
