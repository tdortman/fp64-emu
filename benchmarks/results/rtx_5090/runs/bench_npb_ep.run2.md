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
Pass: Cold: 70.164308ms GPU, 70.178943ms CPU, 15.02s total GPU, 15.03s total wall, 214x 
Pass: Batch: 70.192721ms GPU, 15.02s total GPU, 15.02s total wall, 214x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 43.686754ms GPU, 43.701178ms CPU, 14.98s total GPU, 15.01s total wall, 343x 
Pass: Batch: 43.705187ms GPU, 14.99s total GPU, 14.99s total wall, 343x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 103.272931ms GPU, 103.287809ms CPU, 15.08s total GPU, 15.09s total wall, 146x 
Pass: Batch: 103.276328ms GPU, 15.08s total GPU, 15.08s total wall, 146x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 9.992058ms GPU, 10.006265ms CPU, 3.14s total GPU, 3.16s total wall, 314x 
Pass: Batch: 9.997084ms GPU, 3.14s total GPU, 3.14s total wall, 314x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 6.272870ms GPU, 6.287204ms CPU, 2.08s total GPU, 2.10s total wall, 332x 
Pass: Batch: 6.276889ms GPU, 2.08s total GPU, 2.08s total wall, 332x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 11.344600ms GPU, 11.358736ms CPU, 4.36s total GPU, 4.38s total wall, 384x 
Pass: Batch: 11.343715ms GPU, 4.36s total GPU, 4.36s total wall, 384x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 8.578624ms GPU, 8.592455ms CPU, 2.76s total GPU, 2.78s total wall, 322x 
Pass: Batch: 8.581861ms GPU, 2.76s total GPU, 2.76s total wall, 322x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 29.271532ms GPU, 29.285898ms CPU, 14.99s total GPU, 15.03s total wall, 512x 
Pass: Batch: 29.272770ms GPU, 14.99s total GPU, 14.99s total wall, 512x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 138.058160ms GPU, 138.073131ms CPU, 15.05s total GPU, 15.06s total wall, 109x 
Pass: Batch: 137.935338ms GPU, 15.03s total GPU, 15.04s total wall, 109x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 133.953257ms GPU, 133.968042ms CPU, 15.00s total GPU, 15.01s total wall, 112x 
Pass: Batch: 133.962407ms GPU, 15.00s total GPU, 15.00s total wall, 112x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 29.526863ms GPU, 29.545179ms CPU, 12.76s total GPU, 12.79s total wall, 432x 
Pass: Batch: 29.554906ms GPU, 12.77s total GPU, 12.77s total wall, 432x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 36.122101ms GPU, 36.136015ms CPU, 14.99s total GPU, 15.02s total wall, 415x 
Pass: Batch: 36.135325ms GPU, 15.00s total GPU, 15.00s total wall, 415x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 36.186918ms GPU, 36.200740ms CPU, 14.98s total GPU, 15.01s total wall, 414x 
Pass: Batch: 36.207311ms GPU, 14.99s total GPU, 14.99s total wall, 414x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 74.563176ms GPU, 74.577194ms CPU, 14.99s total GPU, 15.00s total wall, 201x 
Pass: Batch: 74.327139ms GPU, 14.94s total GPU, 14.94s total wall, 201x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 77.097380ms GPU, 77.112146ms CPU, 15.03s total GPU, 15.05s total wall, 195x 
Pass: Batch: 77.094761ms GPU, 15.03s total GPU, 15.03s total wall, 195x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    214x |  70.179 ms | 0.20% |  70.164 ms | 0.20% |  30.606G |    214x |  70.193 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    343x |  43.701 ms | 0.15% |  43.687 ms | 0.15% |  49.156G |    343x |  43.705 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    146x | 103.288 ms | 0.07% | 103.273 ms | 0.07% |  20.794G |    146x | 103.276 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    314x |  10.006 ms | 0.35% |   9.992 ms | 0.35% | 214.919G |    314x |   9.997 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    332x |   6.287 ms | 0.21% |   6.273 ms | 0.21% | 342.345G |    332x |   6.277 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    384x |  11.359 ms | 0.18% |  11.345 ms | 0.19% | 189.296G |    384x |  11.344 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    322x |   8.592 ms | 0.17% |   8.579 ms | 0.17% | 250.330G |    322x |   8.582 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |              uFP64_fast | 2147483648 |    512x |  29.286 ms | 0.16% |  29.272 ms | 0.16% |  73.364G |    512x |  29.273 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |        SoftFloat_Inline | 2147483648 |    109x | 138.073 ms | 0.21% | 138.058 ms | 0.21% |  15.555G |    109x | 137.935 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |    112x | 133.968 ms | 0.09% | 133.953 ms | 0.09% |  16.032G |    112x | 133.962 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    432x |  29.545 ms | 0.36% |  29.527 ms | 0.36% |  72.730G |    432x |  29.555 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    415x |  36.136 ms | 0.13% |  36.122 ms | 0.13% |  59.451G |    415x |  36.135 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    414x |  36.201 ms | 0.16% |  36.187 ms | 0.16% |  59.344G |    414x |  36.207 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |             Native_FP64 | 2147483648 |    201x |  74.577 ms | 0.25% |  74.563 ms | 0.25% |  28.801G |    201x |  74.327 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        Native_FP64_libm | 2147483648 |    195x |  77.112 ms | 0.02% |  77.097 ms | 0.02% |  27.854G |    195x |  77.095 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
