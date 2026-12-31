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
Run:  [1/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 77.186573ms GPU, 77.200836ms CPU, 15.05s total GPU, 15.06s total wall, 195x 
Pass: Batch: 77.095503ms GPU, 15.03s total GPU, 15.03s total wall, 195x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 74.337229ms GPU, 74.350983ms CPU, 15.02s total GPU, 15.03s total wall, 202x 
Pass: Batch: 74.334223ms GPU, 15.02s total GPU, 15.02s total wall, 202x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 35.825471ms GPU, 35.839599ms CPU, 14.98s total GPU, 15.01s total wall, 418x 
Warn: Current measurement timed out (15.00s) before accumulating min_samples (417 < 418)
Pass: Batch: 35.975403ms GPU, 15.00s total GPU, 15.00s total wall, 417x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 36.021413ms GPU, 36.035322ms CPU, 14.98s total GPU, 15.02s total wall, 416x 
Pass: Batch: 36.070854ms GPU, 15.01s total GPU, 15.01s total wall, 416x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 29.521109ms GPU, 29.538667ms CPU, 12.69s total GPU, 12.73s total wall, 430x 
Pass: Batch: 29.549222ms GPU, 12.71s total GPU, 12.71s total wall, 430x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 133.953407ms GPU, 133.967476ms CPU, 15.00s total GPU, 15.01s total wall, 112x 
Pass: Batch: 133.951104ms GPU, 15.00s total GPU, 15.00s total wall, 112x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 137.911344ms GPU, 137.925319ms CPU, 15.03s total GPU, 15.04s total wall, 109x 
Pass: Batch: 138.024515ms GPU, 15.04s total GPU, 15.04s total wall, 109x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 29.196955ms GPU, 29.210340ms CPU, 14.98s total GPU, 15.02s total wall, 513x 
Pass: Batch: 29.243984ms GPU, 15.00s total GPU, 15.00s total wall, 513x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 8.572346ms GPU, 8.585424ms CPU, 2.74s total GPU, 2.77s total wall, 320x 
Pass: Batch: 8.577642ms GPU, 2.74s total GPU, 2.74s total wall, 320x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 11.331338ms GPU, 11.344646ms CPU, 3.67s total GPU, 3.69s total wall, 324x 
Pass: Batch: 11.335124ms GPU, 3.67s total GPU, 3.67s total wall, 324x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 6.273081ms GPU, 6.286095ms CPU, 2.05s total GPU, 2.07s total wall, 326x 
Pass: Batch: 6.277773ms GPU, 2.05s total GPU, 2.05s total wall, 326x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 9.993343ms GPU, 10.006899ms CPU, 3.38s total GPU, 3.40s total wall, 338x 
Pass: Batch: 9.997257ms GPU, 3.38s total GPU, 3.38s total wall, 338x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 103.336196ms GPU, 103.349673ms CPU, 15.09s total GPU, 15.10s total wall, 146x 
Pass: Batch: 103.352028ms GPU, 15.09s total GPU, 15.09s total wall, 146x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 43.734064ms GPU, 43.748217ms CPU, 15.00s total GPU, 15.03s total wall, 343x 
Pass: Batch: 43.735856ms GPU, 15.00s total GPU, 15.00s total wall, 343x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 70.237917ms GPU, 70.251129ms CPU, 15.03s total GPU, 15.05s total wall, 214x 
Pass: Batch: 70.248710ms GPU, 15.03s total GPU, 15.03s total wall, 214x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |        Native_FP64_libm | 2147483648 |    195x |  77.201 ms | 0.22% |  77.187 ms | 0.22% |  27.822G |    195x |  77.096 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |             Native_FP64 | 2147483648 |    202x |  74.351 ms | 0.01% |  74.337 ms | 0.01% |  28.888G |    202x |  74.334 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    418x |  35.840 ms | 0.38% |  35.825 ms | 0.38% |  59.943G |    417x |  35.975 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    416x |  36.035 ms | 0.13% |  36.021 ms | 0.13% |  59.617G |    416x |  36.071 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    430x |  29.539 ms | 0.19% |  29.521 ms | 0.20% |  72.744G |    430x |  29.549 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |    112x | 133.967 ms | 0.08% | 133.953 ms | 0.08% |  16.032G |    112x | 133.951 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        SoftFloat_Inline | 2147483648 |    109x | 137.925 ms | 0.26% | 137.911 ms | 0.26% |  15.571G |    109x | 138.025 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_fast | 2147483648 |    513x |  29.210 ms | 0.23% |  29.197 ms | 0.23% |  73.552G |    513x |  29.244 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    320x |   8.585 ms | 0.23% |   8.572 ms | 0.24% | 250.513G |    320x |   8.578 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    324x |  11.345 ms | 0.16% |  11.331 ms | 0.17% | 189.517G |    324x |  11.335 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    326x |   6.286 ms | 0.21% |   6.273 ms | 0.21% | 342.333G |    326x |   6.278 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    338x |  10.007 ms | 0.16% |   9.993 ms | 0.16% | 214.891G |    338x |   9.997 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    146x | 103.350 ms | 0.04% | 103.336 ms | 0.04% |  20.782G |    146x | 103.352 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    343x |  43.748 ms | 0.16% |  43.734 ms | 0.16% |  49.103G |    343x |  43.736 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    214x |  70.251 ms | 0.11% |  70.238 ms | 0.11% |  30.574G |    214x |  70.249 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
