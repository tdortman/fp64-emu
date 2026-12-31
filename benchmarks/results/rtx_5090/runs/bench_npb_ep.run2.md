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
Run:  [1/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 70.204483ms GPU, 70.218457ms CPU, 15.02s total GPU, 15.04s total wall, 214x 
Pass: Batch: 70.210562ms GPU, 15.03s total GPU, 15.03s total wall, 214x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 43.707452ms GPU, 43.721191ms CPU, 14.99s total GPU, 15.02s total wall, 343x 
Pass: Batch: 43.712821ms GPU, 14.99s total GPU, 14.99s total wall, 343x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 103.298139ms GPU, 103.312140ms CPU, 15.08s total GPU, 15.09s total wall, 146x 
Pass: Batch: 103.301798ms GPU, 15.08s total GPU, 15.08s total wall, 146x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 9.994817ms GPU, 10.008897ms CPU, 3.12s total GPU, 3.14s total wall, 312x 
Pass: Batch: 10.001125ms GPU, 3.12s total GPU, 3.12s total wall, 312x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 6.272480ms GPU, 6.285961ms CPU, 2.02s total GPU, 2.04s total wall, 322x 
Pass: Batch: 6.278583ms GPU, 2.02s total GPU, 2.02s total wall, 322x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 11.346418ms GPU, 11.360230ms CPU, 4.22s total GPU, 4.25s total wall, 372x 
Pass: Batch: 11.349963ms GPU, 4.22s total GPU, 4.22s total wall, 372x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 8.582180ms GPU, 8.595345ms CPU, 2.71s total GPU, 2.73s total wall, 316x 
Pass: Batch: 8.586933ms GPU, 2.71s total GPU, 2.71s total wall, 316x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 29.293664ms GPU, 29.307509ms CPU, 14.97s total GPU, 15.01s total wall, 511x 
Pass: Batch: 29.284045ms GPU, 14.96s total GPU, 14.96s total wall, 511x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 137.967015ms GPU, 137.980938ms CPU, 15.04s total GPU, 15.05s total wall, 109x 
Pass: Batch: 137.956446ms GPU, 15.04s total GPU, 15.04s total wall, 109x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 133.934538ms GPU, 133.948892ms CPU, 15.00s total GPU, 15.01s total wall, 112x 
Pass: Batch: 133.935932ms GPU, 15.00s total GPU, 15.00s total wall, 112x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 29.523475ms GPU, 29.540932ms CPU, 12.40s total GPU, 12.43s total wall, 420x 
Pass: Batch: 29.544319ms GPU, 12.41s total GPU, 12.41s total wall, 420x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 36.127600ms GPU, 36.141049ms CPU, 14.99s total GPU, 15.02s total wall, 415x 
Pass: Batch: 36.134534ms GPU, 15.00s total GPU, 15.00s total wall, 415x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 36.143815ms GPU, 36.156847ms CPU, 15.00s total GPU, 15.03s total wall, 415x 
Pass: Batch: 36.153733ms GPU, 15.00s total GPU, 15.00s total wall, 415x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 74.649878ms GPU, 74.663472ms CPU, 15.00s total GPU, 15.02s total wall, 201x 
Pass: Batch: 74.333583ms GPU, 14.94s total GPU, 14.94s total wall, 201x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 77.106391ms GPU, 77.120135ms CPU, 15.04s total GPU, 15.05s total wall, 195x 
Pass: Batch: 77.099475ms GPU, 15.03s total GPU, 15.03s total wall, 195x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    214x |  70.218 ms | 0.21% |  70.204 ms | 0.21% |  30.589G |    214x |  70.211 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    343x |  43.721 ms | 0.15% |  43.707 ms | 0.15% |  49.133G |    343x |  43.713 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    146x | 103.312 ms | 0.09% | 103.298 ms | 0.09% |  20.789G |    146x | 103.302 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    312x |  10.009 ms | 0.38% |   9.995 ms | 0.38% | 214.860G |    312x |  10.001 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    322x |   6.286 ms | 0.20% |   6.272 ms | 0.20% | 342.366G |    322x |   6.279 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    372x |  11.360 ms | 0.18% |  11.346 ms | 0.18% | 189.265G |    372x |  11.350 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    316x |   8.595 ms | 0.18% |   8.582 ms | 0.18% | 250.226G |    316x |   8.587 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |              uFP64_fast | 2147483648 |    511x |  29.308 ms | 0.18% |  29.294 ms | 0.18% |  73.309G |    511x |  29.284 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |        SoftFloat_Inline | 2147483648 |    109x | 137.981 ms | 0.20% | 137.967 ms | 0.20% |  15.565G |    109x | 137.956 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |    112x | 133.949 ms | 0.08% | 133.935 ms | 0.08% |  16.034G |    112x | 133.936 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    420x |  29.541 ms | 0.37% |  29.523 ms | 0.37% |  72.738G |    420x |  29.544 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    415x |  36.141 ms | 0.14% |  36.128 ms | 0.14% |  59.442G |    415x |  36.135 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    415x |  36.157 ms | 0.16% |  36.144 ms | 0.16% |  59.415G |    415x |  36.154 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |             Native_FP64 | 2147483648 |    201x |  74.663 ms | 0.19% |  74.650 ms | 0.19% |  28.767G |    201x |  74.334 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        Native_FP64_libm | 2147483648 |    195x |  77.120 ms | 0.02% |  77.106 ms | 0.02% |  27.851G |    195x |  77.099 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
