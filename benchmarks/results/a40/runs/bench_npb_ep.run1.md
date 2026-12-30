# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45219 MiB Free / 45490 MiB Total
* Global Memory Bus Peak: 696 GB/sec (384-bit DDR @7251MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 6144 KiB
* Maximum Active Blocks: 16/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 251.556234ms GPU, 251.593354ms CPU, 15.09s total GPU, 15.10s total wall, 60x 
Pass: Batch: 251.546783ms GPU, 15.09s total GPU, 15.09s total wall, 60x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 238.255226ms GPU, 238.289196ms CPU, 15.01s total GPU, 15.01s total wall, 63x 
Pass: Batch: 238.252223ms GPU, 15.01s total GPU, 15.01s total wall, 63x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 135.629472ms GPU, 135.661003ms CPU, 15.05s total GPU, 15.06s total wall, 111x 
Warn: Current measurement timed out (15.06s) before accumulating min_samples (110 < 111)
Pass: Batch: 136.941132ms GPU, 15.06s total GPU, 15.06s total wall, 110x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 137.245838ms GPU, 137.279364ms CPU, 15.10s total GPU, 15.10s total wall, 110x 
Pass: Batch: 137.595614ms GPU, 15.14s total GPU, 15.14s total wall, 110x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 104.787703ms GPU, 104.831178ms CPU, 15.09s total GPU, 15.10s total wall, 144x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (143 < 144)
Pass: Batch: 104.953569ms GPU, 15.01s total GPU, 15.01s total wall, 143x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 442.112683ms GPU, 442.156458ms CPU, 15.03s total GPU, 15.03s total wall, 34x 
Pass: Batch: 442.516127ms GPU, 15.05s total GPU, 15.05s total wall, 34x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 424.434464ms GPU, 424.475156ms CPU, 15.28s total GPU, 15.28s total wall, 36x 
Pass: Batch: 424.429824ms GPU, 15.28s total GPU, 15.28s total wall, 36x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 121.833924ms GPU, 121.867826ms CPU, 15.11s total GPU, 15.12s total wall, 124x 
Pass: Batch: 121.868176ms GPU, 15.11s total GPU, 15.11s total wall, 124x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 27.769858ms GPU, 27.799241ms CPU, 15.00s total GPU, 15.03s total wall, 540x 
Pass: Batch: 27.782037ms GPU, 15.00s total GPU, 15.00s total wall, 540x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 36.081519ms GPU, 36.112068ms CPU, 15.01s total GPU, 15.03s total wall, 416x 
Pass: Batch: 36.090571ms GPU, 15.01s total GPU, 15.01s total wall, 416x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 21.138632ms GPU, 21.167823ms CPU, 14.97s total GPU, 15.01s total wall, 708x 
Pass: Batch: 21.159922ms GPU, 14.98s total GPU, 14.98s total wall, 708x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 33.187852ms GPU, 33.217886ms CPU, 15.00s total GPU, 15.03s total wall, 452x 
Pass: Batch: 33.204973ms GPU, 15.01s total GPU, 15.01s total wall, 452x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 366.128696ms GPU, 366.170794ms CPU, 15.01s total GPU, 15.01s total wall, 41x 
Pass: Batch: 366.087901ms GPU, 15.01s total GPU, 15.01s total wall, 41x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 157.714990ms GPU, 157.754650ms CPU, 15.14s total GPU, 15.15s total wall, 96x 
Pass: Batch: 157.780861ms GPU, 15.15s total GPU, 15.15s total wall, 96x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 246.091332ms GPU, 246.130877ms CPU, 15.01s total GPU, 15.02s total wall, 61x 
Pass: Batch: 246.039194ms GPU, 15.01s total GPU, 15.01s total wall, 61x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA A40

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |        Native_FP64_libm | 2147483648 |     60x | 251.593 ms | 0.02% | 251.556 ms | 0.01% |   8.537G |     60x | 251.547 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |             Native_FP64 | 2147483648 |     63x | 238.289 ms | 0.00% | 238.255 ms | 0.00% |   9.013G |     63x | 238.252 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    111x | 135.661 ms | 0.49% | 135.629 ms | 0.49% |  15.833G |    110x | 136.941 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    110x | 137.279 ms | 0.35% | 137.246 ms | 0.35% |  15.647G |    110x | 137.596 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    144x | 104.831 ms | 0.22% | 104.788 ms | 0.22% |  20.494G |    143x | 104.954 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |     34x | 442.156 ms | 0.17% | 442.113 ms | 0.17% |   4.857G |     34x | 442.516 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        SoftFloat_Inline | 2147483648 |     36x | 424.475 ms | 0.06% | 424.434 ms | 0.06% |   5.060G |     36x | 424.430 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_fast | 2147483648 |    124x | 121.868 ms | 0.29% | 121.834 ms | 0.28% |  17.626G |    124x | 121.868 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    540x |  27.799 ms | 0.48% |  27.770 ms | 0.48% |  77.331G |    540x |  27.782 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    416x |  36.112 ms | 0.32% |  36.082 ms | 0.31% |  59.518G |    416x |  36.091 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    708x |  21.168 ms | 0.66% |  21.139 ms | 0.66% | 101.590G |    708x |  21.160 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    452x |  33.218 ms | 0.42% |  33.188 ms | 0.42% |  64.707G |    452x |  33.205 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |     41x | 366.171 ms | 0.13% | 366.129 ms | 0.13% |   5.865G |     41x | 366.088 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |     96x | 157.755 ms | 0.30% | 157.715 ms | 0.30% |  13.616G |     96x | 157.781 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |     61x | 246.131 ms | 0.15% | 246.091 ms | 0.15% |   8.726G |     61x | 246.039 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
