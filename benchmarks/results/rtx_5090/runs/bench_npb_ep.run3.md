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
Pass: Cold: 35.892851ms GPU, 35.907260ms CPU, 15.00s total GPU, 15.04s total wall, 418x 
Warn: Current measurement timed out (15.02s) before accumulating min_samples (417 < 418)
Pass: Batch: 36.028692ms GPU, 15.02s total GPU, 15.02s total wall, 417x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 36.027913ms GPU, 36.042287ms CPU, 14.99s total GPU, 15.02s total wall, 416x 
Pass: Batch: 36.063831ms GPU, 15.00s total GPU, 15.00s total wall, 416x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 74.457387ms GPU, 74.472364ms CPU, 15.04s total GPU, 15.05s total wall, 202x 
Pass: Batch: 74.323313ms GPU, 15.01s total GPU, 15.01s total wall, 202x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 8.471532ms GPU, 8.485813ms CPU, 2.97s total GPU, 2.99s total wall, 350x 
Pass: Batch: 8.522208ms GPU, 2.98s total GPU, 2.98s total wall, 350x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 69.856282ms GPU, 69.870999ms CPU, 15.02s total GPU, 15.04s total wall, 215x 
Pass: Batch: 69.961469ms GPU, 15.04s total GPU, 15.04s total wall, 215x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 133.917962ms GPU, 133.932818ms CPU, 15.00s total GPU, 15.01s total wall, 112x 
Pass: Batch: 133.976430ms GPU, 15.01s total GPU, 15.01s total wall, 112x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 43.636407ms GPU, 43.650245ms CPU, 15.01s total GPU, 15.04s total wall, 344x 
Pass: Batch: 43.659901ms GPU, 15.02s total GPU, 15.02s total wall, 344x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 77.335009ms GPU, 77.349621ms CPU, 15.00s total GPU, 15.02s total wall, 194x 
Pass: Batch: 77.094764ms GPU, 14.96s total GPU, 14.96s total wall, 194x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 29.367276ms GPU, 29.385569ms CPU, 14.98s total GPU, 15.02s total wall, 510x 
Pass: Batch: 29.469376ms GPU, 15.03s total GPU, 15.03s total wall, 510x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 11.300553ms GPU, 11.314549ms CPU, 4.09s total GPU, 4.12s total wall, 362x 
Pass: Batch: 11.305506ms GPU, 4.09s total GPU, 4.09s total wall, 362x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 9.965646ms GPU, 9.979703ms CPU, 3.11s total GPU, 3.13s total wall, 312x 
Pass: Batch: 9.972696ms GPU, 3.11s total GPU, 3.11s total wall, 312x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 29.197564ms GPU, 29.211527ms CPU, 14.98s total GPU, 15.02s total wall, 513x 
Pass: Batch: 29.231687ms GPU, 15.00s total GPU, 15.00s total wall, 513x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 103.258912ms GPU, 103.272887ms CPU, 15.08s total GPU, 15.09s total wall, 146x 
Pass: Batch: 103.257238ms GPU, 15.08s total GPU, 15.08s total wall, 146x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 138.071821ms GPU, 138.086857ms CPU, 15.05s total GPU, 15.06s total wall, 109x 
Pass: Batch: 137.765152ms GPU, 15.02s total GPU, 15.02s total wall, 109x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 6.239304ms GPU, 6.253117ms CPU, 2.03s total GPU, 2.06s total wall, 326x 
Pass: Batch: 6.258744ms GPU, 2.04s total GPU, 2.04s total wall, 326x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |                   uFP64 | 2147483648 |    418x |  35.907 ms | 0.36% |  35.893 ms | 0.36% |  59.830G |    417x |  36.029 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    416x |  36.042 ms | 0.13% |  36.028 ms | 0.13% |  59.606G |    416x |  36.064 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |             Native_FP64 | 2147483648 |    202x |  74.472 ms | 0.25% |  74.457 ms | 0.25% |  28.842G |    202x |  74.323 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                DF64_48b | 2147483648 |    350x |   8.486 ms | 0.81% |   8.472 ms | 0.81% | 253.494G |    350x |   8.522 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    215x |  69.871 ms | 0.12% |  69.856 ms | 0.12% |  30.741G |    215x |  69.961 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
|     B |               SoftFloat | 2147483648 |    112x | 133.933 ms | 0.08% | 133.918 ms | 0.08% |  16.036G |    112x | 133.976 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    344x |  43.650 ms | 0.21% |  43.636 ms | 0.21% |  49.213G |    344x |  43.660 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |        Native_FP64_libm | 2147483648 |    194x |  77.350 ms | 0.25% |  77.335 ms | 0.25% |  27.769G |    194x |  77.095 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |          uFP64_DualPipe | 2147483648 |    510x |  29.386 ms | 0.46% |  29.367 ms | 0.46% |  73.125G |    510x |  29.469 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |         DF64_48b_fdlibm | 2147483648 |    362x |  11.315 ms | 0.11% |  11.301 ms | 0.12% | 190.034G |    362x |  11.306 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    312x |   9.980 ms | 0.19% |   9.966 ms | 0.19% | 215.489G |    312x |   9.973 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |              uFP64_fast | 2147483648 |    513x |  29.212 ms | 0.13% |  29.198 ms | 0.13% |  73.550G |    513x |  29.232 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    146x | 103.273 ms | 0.06% | 103.259 ms | 0.06% |  20.797G |    146x | 103.257 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        SoftFloat_Inline | 2147483648 |    109x | 138.087 ms | 0.27% | 138.072 ms | 0.27% |  15.553G |    109x | 137.765 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    326x |   6.253 ms | 0.79% |   6.239 ms | 0.79% | 344.186G |    326x |   6.259 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
