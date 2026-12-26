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
Pass: Cold: 77.091887ms GPU, 77.106855ms CPU, 15.03s total GPU, 15.05s total wall, 195x 
Pass: Batch: 77.081090ms GPU, 15.03s total GPU, 15.03s total wall, 195x
Run:  [2/14] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 74.322198ms GPU, 74.336995ms CPU, 15.01s total GPU, 15.03s total wall, 202x 
Pass: Batch: 74.321863ms GPU, 15.01s total GPU, 15.01s total wall, 202x
Run:  [3/14] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 36.392796ms GPU, 36.407386ms CPU, 14.99s total GPU, 15.03s total wall, 412x 
Warn: Current measurement timed out (15.03s) before accumulating min_samples (411 < 412)
Pass: Batch: 36.557801ms GPU, 15.03s total GPU, 15.03s total wall, 411x
Run:  [4/14] bench_npb_ep [Device=0 Class=B Method=uFP64_pure]
Pass: Cold: 36.612158ms GPU, 36.626553ms CPU, 14.97s total GPU, 15.01s total wall, 409x 
Pass: Batch: 36.653469ms GPU, 14.99s total GPU, 14.99s total wall, 409x
Run:  [5/14] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 29.235679ms GPU, 29.253965ms CPU, 11.58s total GPU, 11.61s total wall, 396x 
Pass: Batch: 29.268213ms GPU, 11.59s total GPU, 11.59s total wall, 396x
Run:  [6/14] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 133.931621ms GPU, 133.946513ms CPU, 15.00s total GPU, 15.01s total wall, 112x 
Pass: Batch: 133.949567ms GPU, 15.00s total GPU, 15.00s total wall, 112x
Run:  [7/14] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 29.470554ms GPU, 29.484629ms CPU, 14.97s total GPU, 15.01s total wall, 508x 
Pass: Batch: 29.476625ms GPU, 14.97s total GPU, 14.97s total wall, 508x
Run:  [8/14] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 8.572678ms GPU, 8.586637ms CPU, 2.69s total GPU, 2.71s total wall, 314x 
Pass: Batch: 8.578355ms GPU, 2.69s total GPU, 2.69s total wall, 314x
Run:  [9/14] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 11.330083ms GPU, 11.343923ms CPU, 4.21s total GPU, 4.24s total wall, 372x 
Pass: Batch: 11.336175ms GPU, 4.22s total GPU, 4.22s total wall, 372x
Run:  [10/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 6.268533ms GPU, 6.282221ms CPU, 1.99s total GPU, 2.01s total wall, 318x 
Pass: Batch: 6.275172ms GPU, 2.00s total GPU, 2.00s total wall, 318x
Run:  [11/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 9.990581ms GPU, 10.004284ms CPU, 3.28s total GPU, 3.30s total wall, 328x 
Pass: Batch: 9.994424ms GPU, 3.28s total GPU, 3.28s total wall, 328x
Run:  [12/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 103.298346ms GPU, 103.313015ms CPU, 15.08s total GPU, 15.09s total wall, 146x 
Pass: Batch: 103.333043ms GPU, 15.09s total GPU, 15.09s total wall, 146x
Run:  [13/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 43.712130ms GPU, 43.726013ms CPU, 14.99s total GPU, 15.02s total wall, 343x 
Pass: Batch: 43.712254ms GPU, 14.99s total GPU, 14.99s total wall, 343x
Run:  [14/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 70.200176ms GPU, 70.214133ms CPU, 15.02s total GPU, 15.04s total wall, 214x 
Pass: Batch: 70.187229ms GPU, 15.02s total GPU, 15.02s total wall, 214x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |        Native_FP64_libm | 2147483648 |    195x |  77.107 ms | 0.08% |  77.092 ms | 0.08% |  27.856G |    195x |  77.081 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |             Native_FP64 | 2147483648 |    202x |  74.337 ms | 0.01% |  74.322 ms | 0.01% |  28.894G |    202x |  74.322 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    412x |  36.407 ms | 0.35% |  36.393 ms | 0.35% |  59.008G |    411x |  36.558 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_pure | 2147483648 |    409x |  36.627 ms | 0.14% |  36.612 ms | 0.14% |  58.655G |    409x |  36.653 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    396x |  29.254 ms | 0.17% |  29.236 ms | 0.18% |  73.454G |    396x |  29.268 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |    112x | 133.947 ms | 0.08% | 133.932 ms | 0.08% |  16.034G |    112x | 133.950 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_fast | 2147483648 |    508x |  29.485 ms | 0.22% |  29.471 ms | 0.22% |  72.869G |    508x |  29.477 ms | 40338.155424412864 | -26606.691928111217 | 7.1e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    314x |   8.587 ms | 0.22% |   8.573 ms | 0.22% | 250.503G |    314x |   8.578 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    372x |  11.344 ms | 0.19% |  11.330 ms | 0.19% | 189.538G |    372x |  11.336 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    318x |   6.282 ms | 0.19% |   6.269 ms | 0.19% | 342.582G |    318x |   6.275 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    328x |  10.004 ms | 0.15% |   9.991 ms | 0.15% | 214.951G |    328x |   9.994 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    146x | 103.313 ms | 0.07% | 103.298 ms | 0.07% |  20.789G |    146x | 103.333 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    343x |  43.726 ms | 0.16% |  43.712 ms | 0.16% |  49.128G |    343x |  43.712 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    214x |  70.214 ms | 0.11% |  70.200 ms | 0.11% |  30.591G |    214x |  70.187 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
