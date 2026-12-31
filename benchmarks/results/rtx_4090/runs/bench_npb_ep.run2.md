# Devices

## [0] `NVIDIA GeForce RTX 4090`
* SM Version: 890 (PTX Version: 890)
* Number of SMs: 128
* SM Default Clock Rate: 2535 MHz
* Global Memory: 23726 MiB Free / 24125 MiB Total
* Global Memory Bus Peak: 1008 GB/sec (384-bit DDR @10501MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 73728 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 96.769984ms GPU, 96.800103ms CPU, 15.00s total GPU, 15.02s total wall, 155x 
Pass: Batch: 97.026300ms GPU, 15.04s total GPU, 15.04s total wall, 155x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 61.981425ms GPU, 62.008103ms CPU, 15.00s total GPU, 15.02s total wall, 242x 
Pass: Batch: 61.982989ms GPU, 15.00s total GPU, 15.00s total wall, 242x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 142.724247ms GPU, 142.753140ms CPU, 15.13s total GPU, 15.14s total wall, 106x 
Pass: Batch: 142.723817ms GPU, 15.13s total GPU, 15.13s total wall, 106x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 12.904589ms GPU, 12.930927ms CPU, 5.86s total GPU, 5.91s total wall, 454x 
Pass: Batch: 12.915475ms GPU, 5.86s total GPU, 5.86s total wall, 454x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.246685ms GPU, 8.272586ms CPU, 4.04s total GPU, 4.09s total wall, 490x 
Pass: Batch: 8.255248ms GPU, 4.05s total GPU, 4.05s total wall, 490x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 14.037399ms GPU, 14.063667ms CPU, 4.91s total GPU, 4.95s total wall, 350x 
Pass: Batch: 14.041094ms GPU, 4.91s total GPU, 4.91s total wall, 350x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 10.798874ms GPU, 10.825027ms CPU, 7.39s total GPU, 7.46s total wall, 684x 
Pass: Batch: 10.834801ms GPU, 7.41s total GPU, 7.41s total wall, 684x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 48.565569ms GPU, 48.591688ms CPU, 15.01s total GPU, 15.04s total wall, 309x 
Pass: Batch: 48.566377ms GPU, 15.01s total GPU, 15.01s total wall, 309x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 184.399193ms GPU, 184.431406ms CPU, 15.12s total GPU, 15.13s total wall, 82x 
Pass: Batch: 182.781504ms GPU, 14.99s total GPU, 14.99s total wall, 82x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 175.625813ms GPU, 175.653478ms CPU, 15.10s total GPU, 15.11s total wall, 86x 
Pass: Batch: 175.624982ms GPU, 15.10s total GPU, 15.10s total wall, 86x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 42.649833ms GPU, 42.684559ms CPU, 14.97s total GPU, 15.01s total wall, 351x 
Pass: Batch: 42.693116ms GPU, 14.99s total GPU, 14.99s total wall, 351x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 53.852130ms GPU, 53.877929ms CPU, 14.97s total GPU, 15.00s total wall, 278x 
Pass: Batch: 53.902819ms GPU, 14.98s total GPU, 14.99s total wall, 278x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 53.978152ms GPU, 54.006193ms CPU, 15.01s total GPU, 15.04s total wall, 278x 
Pass: Batch: 54.000187ms GPU, 15.01s total GPU, 15.01s total wall, 278x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 95.847363ms GPU, 95.877048ms CPU, 15.05s total GPU, 15.07s total wall, 157x 
Pass: Batch: 95.683741ms GPU, 15.02s total GPU, 15.02s total wall, 157x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 100.950457ms GPU, 100.981053ms CPU, 15.04s total GPU, 15.06s total wall, 149x 
Pass: Batch: 100.948784ms GPU, 15.04s total GPU, 15.04s total wall, 149x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 4090

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    155x |  96.800 ms | 0.39% |  96.770 ms | 0.39% |  22.192G |    155x |  97.026 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    242x |  62.008 ms | 0.13% |  61.981 ms | 0.13% |  34.647G |    242x |  61.983 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    106x | 142.753 ms | 0.01% | 142.724 ms | 0.01% |  15.046G |    106x | 142.724 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    454x |  12.931 ms | 0.97% |  12.905 ms | 0.97% | 166.412G |    454x |  12.915 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    490x |   8.273 ms | 0.31% |   8.247 ms | 0.30% | 260.406G |    490x |   8.255 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    350x |  14.064 ms | 0.38% |  14.037 ms | 0.38% | 152.983G |    350x |  14.041 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    684x |  10.825 ms | 0.35% |  10.799 ms | 0.34% | 198.862G |    684x |  10.835 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |              uFP64_fast | 2147483648 |    309x |  48.592 ms | 0.02% |  48.566 ms | 0.01% |  44.218G |    309x |  48.566 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |        SoftFloat_Inline | 2147483648 |     82x | 184.431 ms | 0.24% | 184.399 ms | 0.23% |  11.646G |     82x | 182.782 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |     86x | 175.653 ms | 0.01% | 175.626 ms | 0.01% |  12.228G |     86x | 175.625 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    351x |  42.685 ms | 0.32% |  42.650 ms | 0.32% |  50.352G |    351x |  42.693 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    278x |  53.878 ms | 0.17% |  53.852 ms | 0.17% |  39.877G |    278x |  53.903 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    278x |  54.006 ms | 0.12% |  53.978 ms | 0.11% |  39.784G |    278x |  54.000 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |             Native_FP64 | 2147483648 |    157x |  95.877 ms | 0.02% |  95.847 ms | 0.01% |  22.405G |    157x |  95.684 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        Native_FP64_libm | 2147483648 |    149x | 100.981 ms | 0.01% | 100.950 ms | 0.00% |  21.273G |    149x | 100.949 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
