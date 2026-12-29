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
Pass: Cold: 77.211475ms GPU, 77.226165ms CPU, 15.06s total GPU, 15.07s total wall, 195x 
Pass: Batch: 77.090746ms GPU, 15.03s total GPU, 15.03s total wall, 195x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 74.326061ms GPU, 74.340776ms CPU, 15.01s total GPU, 15.03s total wall, 202x 
Pass: Batch: 74.324446ms GPU, 15.01s total GPU, 15.01s total wall, 202x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 35.854449ms GPU, 35.868958ms CPU, 14.99s total GPU, 15.02s total wall, 418x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (417 < 418)
Pass: Batch: 35.999047ms GPU, 15.01s total GPU, 15.01s total wall, 417x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 36.003712ms GPU, 36.018035ms CPU, 14.98s total GPU, 15.01s total wall, 416x 
Pass: Batch: 36.046493ms GPU, 15.00s total GPU, 15.00s total wall, 416x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 29.516640ms GPU, 29.535023ms CPU, 14.96s total GPU, 15.01s total wall, 507x 
Pass: Batch: 29.547625ms GPU, 14.98s total GPU, 14.98s total wall, 507x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 133.950016ms GPU, 133.964775ms CPU, 15.00s total GPU, 15.01s total wall, 112x 
Pass: Batch: 133.987305ms GPU, 15.01s total GPU, 15.01s total wall, 112x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 138.129379ms GPU, 138.144405ms CPU, 15.06s total GPU, 15.06s total wall, 109x 
Pass: Batch: 137.872000ms GPU, 15.03s total GPU, 15.03s total wall, 109x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 29.188291ms GPU, 29.202174ms CPU, 14.97s total GPU, 15.01s total wall, 513x 
Pass: Batch: 29.225339ms GPU, 14.99s total GPU, 14.99s total wall, 513x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 8.567090ms GPU, 8.580857ms CPU, 2.67s total GPU, 2.69s total wall, 312x 
Pass: Batch: 8.572022ms GPU, 2.67s total GPU, 2.67s total wall, 312x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 11.320369ms GPU, 11.333951ms CPU, 4.05s total GPU, 4.08s total wall, 358x 
Pass: Batch: 11.323026ms GPU, 4.05s total GPU, 4.05s total wall, 358x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 6.262840ms GPU, 6.277420ms CPU, 1.95s total GPU, 1.97s total wall, 312x 
Pass: Batch: 6.269138ms GPU, 1.96s total GPU, 1.96s total wall, 312x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 9.985979ms GPU, 9.999680ms CPU, 3.28s total GPU, 3.30s total wall, 328x 
Pass: Batch: 9.988499ms GPU, 3.28s total GPU, 3.28s total wall, 328x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 103.247866ms GPU, 103.262312ms CPU, 15.07s total GPU, 15.09s total wall, 146x 
Pass: Batch: 103.278630ms GPU, 15.08s total GPU, 15.08s total wall, 146x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 43.703332ms GPU, 43.717435ms CPU, 14.99s total GPU, 15.02s total wall, 343x 
Pass: Batch: 43.703549ms GPU, 14.99s total GPU, 14.99s total wall, 343x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 70.159972ms GPU, 70.173912ms CPU, 15.01s total GPU, 15.03s total wall, 214x 
Pass: Batch: 70.151318ms GPU, 15.01s total GPU, 15.01s total wall, 214x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |        Native_FP64_libm | 2147483648 |    195x |  77.226 ms | 0.24% |  77.211 ms | 0.24% |  27.813G |    195x |  77.091 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |             Native_FP64 | 2147483648 |    202x |  74.341 ms | 0.01% |  74.326 ms | 0.01% |  28.893G |    202x |  74.324 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    418x |  35.869 ms | 0.37% |  35.854 ms | 0.37% |  59.894G |    417x |  35.999 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    416x |  36.018 ms | 0.13% |  36.004 ms | 0.13% |  59.646G |    416x |  36.046 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    507x |  29.535 ms | 0.19% |  29.517 ms | 0.19% |  72.755G |    507x |  29.548 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |    112x | 133.965 ms | 0.07% | 133.950 ms | 0.07% |  16.032G |    112x | 133.987 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        SoftFloat_Inline | 2147483648 |    109x | 138.144 ms | 0.25% | 138.129 ms | 0.25% |  15.547G |    109x | 137.872 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_fast | 2147483648 |    513x |  29.202 ms | 0.23% |  29.188 ms | 0.23% |  73.573G |    513x |  29.225 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    312x |   8.581 ms | 0.24% |   8.567 ms | 0.24% | 250.667G |    312x |   8.572 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    358x |  11.334 ms | 0.19% |  11.320 ms | 0.19% | 189.701G |    358x |  11.323 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    312x |   6.277 ms | 0.32% |   6.263 ms | 0.23% | 342.893G |    312x |   6.269 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    328x |  10.000 ms | 0.16% |   9.986 ms | 0.16% | 215.050G |    328x |   9.988 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    146x | 103.262 ms | 0.08% | 103.248 ms | 0.08% |  20.799G |    146x | 103.279 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    343x |  43.717 ms | 0.16% |  43.703 ms | 0.16% |  49.138G |    343x |  43.704 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    214x |  70.174 ms | 0.15% |  70.160 ms | 0.15% |  30.608G |    214x |  70.151 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
