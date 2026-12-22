# Devices

## [0] `NVIDIA GeForce RTX 5070 Ti`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 70
* SM Default Clock Rate: 2452 MHz
* Global Memory: 15592 MiB Free / 15901 MiB Total
* Global Memory Bus Peak: 896 GB/sec (256-bit DDR @14001MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 49152 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/9] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 215.287265ms GPU, 215.331221ms CPU, 15.07s total GPU, 15.08s total wall, 70x 
Pass: Batch: 215.267868ms GPU, 15.07s total GPU, 15.07s total wall, 70x
Run:  [2/9] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 207.571139ms GPU, 207.614780ms CPU, 15.15s total GPU, 15.16s total wall, 73x 
Pass: Batch: 207.568098ms GPU, 15.15s total GPU, 15.15s total wall, 73x
Run:  [3/9] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 98.870413ms GPU, 98.914796ms CPU, 15.03s total GPU, 15.05s total wall, 152x 
Pass: Batch: 98.862487ms GPU, 15.03s total GPU, 15.03s total wall, 152x
Run:  [4/9] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 75.929378ms GPU, 75.969786ms CPU, 15.03s total GPU, 15.06s total wall, 198x 
Pass: Batch: 75.933969ms GPU, 15.03s total GPU, 15.04s total wall, 198x
Run:  [5/9] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 28.387525ms GPU, 28.427417ms CPU, 13.29s total GPU, 13.34s total wall, 468x 
Pass: Batch: 28.384916ms GPU, 13.28s total GPU, 13.28s total wall, 468x
Run:  [6/9] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 19.972669ms GPU, 20.005952ms CPU, 9.07s total GPU, 9.12s total wall, 454x 
Pass: Batch: 19.969152ms GPU, 9.07s total GPU, 9.07s total wall, 454x
Run:  [7/9] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 286.554247ms GPU, 286.601801ms CPU, 15.19s total GPU, 15.20s total wall, 53x 
Pass: Batch: 286.522288ms GPU, 15.19s total GPU, 15.19s total wall, 53x
Run:  [8/9] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 113.052943ms GPU, 113.103193ms CPU, 15.04s total GPU, 15.06s total wall, 133x 
Pass: Batch: 113.058522ms GPU, 15.04s total GPU, 15.04s total wall, 133x
Run:  [9/9] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 198.326339ms GPU, 198.372584ms CPU, 15.07s total GPU, 15.08s total wall, 76x 
Pass: Batch: 198.311291ms GPU, 15.07s total GPU, 15.07s total wall, 76x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 5070 Ti

| Class |        Method         |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians |
|-------|-----------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|
|     B |      Native_FP64_libm | 2147483648 |     70x | 215.331 ms | 0.02% | 215.287 ms | 0.02% |   9.975G |     70x | 215.268 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |
|     B |           Native_FP64 | 2147483648 |     73x | 207.615 ms | 0.02% | 207.571 ms | 0.02% |  10.346G |     73x | 207.568 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |
|     B |                 uFP64 | 2147483648 |    152x |  98.915 ms | 0.03% |  98.870 ms | 0.03% |  21.720G |    152x |  98.862 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |
|     B |            uFP64_fast | 2147483648 |    198x |  75.970 ms | 0.03% |  75.929 ms | 0.02% |  28.283G |    198x |  75.934 ms | 40338.155424412864 | -26606.691928111217 | 7.1e-13 | 843345606 |
|     B |              DF64_48b | 2147483648 |    468x |  28.427 ms | 0.05% |  28.388 ms | 0.04% |  75.649G |    468x |  28.385 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |
|     B |      CCCL_fp32mp2_mid | 2147483648 |    454x |  20.006 ms | 0.09% |  19.973 ms | 0.07% | 107.521G |    454x |  19.969 ms | 40338.155424418757 | -26606.691928106447 | 5.3e-13 | 843345606 |
|     B |     CCCL_fp64emu_high | 2147483648 |     53x | 286.602 ms | 0.03% | 286.554 ms | 0.03% |   7.494G |     53x | 286.522 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |
|     B |  CCCL_fp64emu_unp_mid | 2147483648 |    133x | 113.103 ms | 0.03% | 113.053 ms | 0.02% |  18.995G |    133x | 113.059 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |
|     B | CCCL_fp64emu_unp_high | 2147483648 |     76x | 198.373 ms | 0.02% | 198.326 ms | 0.02% |  10.828G |     76x | 198.311 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |
