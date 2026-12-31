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
Run:  [1/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 78.109168ms GPU, 78.124833ms CPU, 15.00s total GPU, 15.01s total wall, 192x 
Pass: Batch: 78.104492ms GPU, 15.00s total GPU, 15.00s total wall, 192x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 75.227096ms GPU, 75.242604ms CPU, 15.05s total GPU, 15.06s total wall, 200x 
Pass: Batch: 75.224633ms GPU, 15.04s total GPU, 15.05s total wall, 200x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 34.357546ms GPU, 34.372746ms CPU, 14.22s total GPU, 14.27s total wall, 414x 
Pass: Batch: 34.354332ms GPU, 14.22s total GPU, 14.22s total wall, 414x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 34.374077ms GPU, 34.389153ms CPU, 14.99s total GPU, 15.03s total wall, 436x 
Pass: Batch: 34.375719ms GPU, 14.99s total GPU, 14.99s total wall, 436x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 29.366600ms GPU, 29.385708ms CPU, 14.21s total GPU, 14.26s total wall, 484x 
Pass: Batch: 29.372473ms GPU, 14.22s total GPU, 14.22s total wall, 484x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 132.819170ms GPU, 132.835605ms CPU, 15.01s total GPU, 15.02s total wall, 113x 
Pass: Batch: 132.818081ms GPU, 15.01s total GPU, 15.01s total wall, 113x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 144.712674ms GPU, 144.728937ms CPU, 15.05s total GPU, 15.06s total wall, 104x 
Pass: Batch: 144.727774ms GPU, 15.05s total GPU, 15.05s total wall, 104x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 27.743742ms GPU, 27.758674ms CPU, 9.10s total GPU, 9.13s total wall, 328x 
Pass: Batch: 27.742159ms GPU, 9.10s total GPU, 9.10s total wall, 328x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 7.861708ms GPU, 7.876300ms CPU, 2.42s total GPU, 2.45s total wall, 308x 
Pass: Batch: 7.859586ms GPU, 2.42s total GPU, 2.42s total wall, 308x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 10.346296ms GPU, 10.360955ms CPU, 3.25s total GPU, 3.28s total wall, 314x 
Pass: Batch: 10.342912ms GPU, 3.25s total GPU, 3.25s total wall, 314x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 5.728834ms GPU, 5.743382ms CPU, 1.90s total GPU, 1.93s total wall, 332x 
Pass: Batch: 5.725338ms GPU, 1.90s total GPU, 1.90s total wall, 332x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 9.130537ms GPU, 9.145243ms CPU, 2.94s total GPU, 2.97s total wall, 322x 
Pass: Batch: 9.126587ms GPU, 2.94s total GPU, 2.94s total wall, 322x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 100.310695ms GPU, 100.326551ms CPU, 15.05s total GPU, 15.06s total wall, 150x 
Pass: Batch: 100.308949ms GPU, 15.05s total GPU, 15.05s total wall, 150x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 41.549839ms GPU, 41.564941ms CPU, 14.87s total GPU, 14.91s total wall, 358x 
Pass: Batch: 41.551626ms GPU, 14.88s total GPU, 14.88s total wall, 358x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 67.760502ms GPU, 67.775640ms CPU, 15.04s total GPU, 15.07s total wall, 222x 
Pass: Batch: 67.758995ms GPU, 15.04s total GPU, 15.04s total wall, 222x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |        Native_FP64_libm | 2147483648 |    192x |  78.125 ms | 0.01% |  78.109 ms | 0.01% |  27.493G |    192x |  78.104 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |             Native_FP64 | 2147483648 |    200x |  75.243 ms | 0.01% |  75.227 ms | 0.01% |  28.547G |    200x |  75.225 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    414x |  34.373 ms | 0.02% |  34.358 ms | 0.02% |  62.504G |    414x |  34.354 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    436x |  34.389 ms | 0.01% |  34.374 ms | 0.01% |  62.474G |    436x |  34.376 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    484x |  29.386 ms | 0.02% |  29.367 ms | 0.02% |  73.127G |    484x |  29.372 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |    113x | 132.836 ms | 0.01% | 132.819 ms | 0.01% |  16.168G |    113x | 132.818 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        SoftFloat_Inline | 2147483648 |    104x | 144.729 ms | 0.04% | 144.713 ms | 0.04% |  14.840G |    104x | 144.728 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_fast | 2147483648 |    328x |  27.759 ms | 0.02% |  27.744 ms | 0.02% |  77.404G |    328x |  27.742 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    308x |   7.876 ms | 0.03% |   7.862 ms | 0.02% | 273.157G |    308x |   7.860 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    314x |  10.361 ms | 0.02% |  10.346 ms | 0.02% | 207.561G |    314x |  10.343 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    332x |   5.743 ms | 0.02% |   5.729 ms | 0.02% | 374.855G |    332x |   5.725 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    322x |   9.145 ms | 0.03% |   9.131 ms | 0.01% | 235.198G |    322x |   9.127 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    150x | 100.327 ms | 0.01% | 100.311 ms | 0.01% |  21.408G |    150x | 100.309 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    358x |  41.565 ms | 0.00% |  41.550 ms | 0.00% |  51.685G |    358x |  41.552 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    222x |  67.776 ms | 0.01% |  67.761 ms | 0.01% |  31.692G |    222x |  67.759 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
