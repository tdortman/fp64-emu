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
Run:  [1/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 35.861267ms GPU, 35.874979ms CPU, 14.99s total GPU, 15.02s total wall, 418x 
Warn: Current measurement timed out (15.00s) before accumulating min_samples (417 < 418)
Pass: Batch: 35.981468ms GPU, 15.00s total GPU, 15.00s total wall, 417x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 36.025578ms GPU, 36.039436ms CPU, 14.99s total GPU, 15.02s total wall, 416x 
Pass: Batch: 36.068771ms GPU, 15.00s total GPU, 15.00s total wall, 416x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 74.470347ms GPU, 74.484237ms CPU, 15.04s total GPU, 15.06s total wall, 202x 
Pass: Batch: 74.325265ms GPU, 15.01s total GPU, 15.01s total wall, 202x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 8.475253ms GPU, 8.488965ms CPU, 2.88s total GPU, 2.91s total wall, 340x 
Pass: Batch: 8.523920ms GPU, 2.90s total GPU, 2.90s total wall, 340x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 69.895164ms GPU, 69.908925ms CPU, 15.03s total GPU, 15.04s total wall, 215x 
Pass: Batch: 70.004090ms GPU, 15.05s total GPU, 15.05s total wall, 215x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 133.916032ms GPU, 133.931674ms CPU, 15.00s total GPU, 15.01s total wall, 112x 
Pass: Batch: 133.942524ms GPU, 15.00s total GPU, 15.00s total wall, 112x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 43.641428ms GPU, 43.654499ms CPU, 15.01s total GPU, 15.04s total wall, 344x 
Pass: Batch: 43.672037ms GPU, 15.02s total GPU, 15.02s total wall, 344x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 77.333593ms GPU, 77.347958ms CPU, 15.00s total GPU, 15.02s total wall, 194x 
Pass: Batch: 77.093346ms GPU, 14.96s total GPU, 14.96s total wall, 194x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 29.358830ms GPU, 29.376251ms CPU, 14.97s total GPU, 15.01s total wall, 510x 
Pass: Batch: 29.458593ms GPU, 15.02s total GPU, 15.02s total wall, 510x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 11.305442ms GPU, 11.318785ms CPU, 5.49s total GPU, 5.53s total wall, 486x 
Pass: Batch: 11.313713ms GPU, 5.50s total GPU, 5.50s total wall, 486x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 9.974738ms GPU, 9.988047ms CPU, 3.13s total GPU, 3.15s total wall, 314x 
Pass: Batch: 9.976575ms GPU, 3.13s total GPU, 3.13s total wall, 314x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 29.212604ms GPU, 29.226260ms CPU, 14.99s total GPU, 15.02s total wall, 513x 
Pass: Batch: 29.242861ms GPU, 15.00s total GPU, 15.00s total wall, 513x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 103.254865ms GPU, 103.268335ms CPU, 15.08s total GPU, 15.09s total wall, 146x 
Pass: Batch: 103.263069ms GPU, 15.08s total GPU, 15.08s total wall, 146x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 138.164308ms GPU, 138.178787ms CPU, 15.06s total GPU, 15.07s total wall, 109x 
Pass: Batch: 138.110678ms GPU, 15.05s total GPU, 15.05s total wall, 109x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 6.238657ms GPU, 6.251791ms CPU, 2.08s total GPU, 2.11s total wall, 334x 
Pass: Batch: 6.260356ms GPU, 2.09s total GPU, 2.09s total wall, 334x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |                   uFP64 | 2147483648 |    418x |  35.875 ms | 0.36% |  35.861 ms | 0.36% |  59.883G |    417x |  35.981 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    416x |  36.039 ms | 0.13% |  36.026 ms | 0.13% |  59.610G |    416x |  36.069 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |             Native_FP64 | 2147483648 |    202x |  74.484 ms | 0.25% |  74.470 ms | 0.25% |  28.837G |    202x |  74.325 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                DF64_48b | 2147483648 |    340x |   8.489 ms | 0.87% |   8.475 ms | 0.87% | 253.383G |    340x |   8.524 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    215x |  69.909 ms | 0.15% |  69.895 ms | 0.15% |  30.724G |    215x |  70.004 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
|     B |               SoftFloat | 2147483648 |    112x | 133.932 ms | 0.09% | 133.916 ms | 0.09% |  16.036G |    112x | 133.943 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    344x |  43.654 ms | 0.20% |  43.641 ms | 0.20% |  49.207G |    344x |  43.672 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |        Native_FP64_libm | 2147483648 |    194x |  77.348 ms | 0.25% |  77.334 ms | 0.25% |  27.769G |    194x |  77.093 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |          uFP64_DualPipe | 2147483648 |    510x |  29.376 ms | 0.48% |  29.359 ms | 0.48% |  73.146G |    510x |  29.459 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |         DF64_48b_fdlibm | 2147483648 |    486x |  11.319 ms | 0.10% |  11.305 ms | 0.10% | 189.951G |    486x |  11.314 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    314x |   9.988 ms | 0.16% |   9.975 ms | 0.16% | 215.292G |    314x |   9.977 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |              uFP64_fast | 2147483648 |    513x |  29.226 ms | 0.14% |  29.213 ms | 0.14% |  73.512G |    513x |  29.243 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    146x | 103.268 ms | 0.05% | 103.255 ms | 0.05% |  20.798G |    146x | 103.263 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        SoftFloat_Inline | 2147483648 |    109x | 138.179 ms | 0.27% | 138.164 ms | 0.27% |  15.543G |    109x | 138.111 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    334x |   6.252 ms | 0.80% |   6.239 ms | 0.80% | 344.222G |    334x |   6.260 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
