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
Run:  [1/14] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 215.269113ms GPU, 215.319977ms CPU, 15.07s total GPU, 15.08s total wall, 70x 
Pass: Batch: 215.263730ms GPU, 15.07s total GPU, 15.07s total wall, 70x
Run:  [2/14] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 207.532229ms GPU, 207.581241ms CPU, 15.15s total GPU, 15.16s total wall, 73x 
Pass: Batch: 207.525529ms GPU, 15.15s total GPU, 15.15s total wall, 73x
Run:  [3/14] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 100.765924ms GPU, 100.813099ms CPU, 15.01s total GPU, 15.04s total wall, 149x 
Pass: Batch: 100.764666ms GPU, 15.01s total GPU, 15.01s total wall, 149x
Run:  [4/14] bench_npb_ep [Device=0 Class=B Method=uFP64_pure]
Pass: Cold: 110.337792ms GPU, 110.386480ms CPU, 15.01s total GPU, 15.03s total wall, 136x 
Pass: Batch: 110.329934ms GPU, 15.00s total GPU, 15.01s total wall, 136x
Run:  [5/14] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 77.378576ms GPU, 77.454858ms CPU, 15.01s total GPU, 15.05s total wall, 194x 
Pass: Batch: 77.381520ms GPU, 15.01s total GPU, 15.01s total wall, 194x
Run:  [6/14] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 356.060208ms GPU, 356.109108ms CPU, 15.31s total GPU, 15.32s total wall, 43x 
Pass: Batch: 356.066199ms GPU, 15.31s total GPU, 15.31s total wall, 43x
Run:  [7/14] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 76.047365ms GPU, 76.103075ms CPU, 14.98s total GPU, 15.01s total wall, 197x 
Pass: Batch: 76.045184ms GPU, 14.98s total GPU, 14.98s total wall, 197x
Run:  [8/14] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 21.497122ms GPU, 21.547979ms CPU, 9.42s total GPU, 9.48s total wall, 438x 
Pass: Batch: 21.494645ms GPU, 9.41s total GPU, 9.41s total wall, 438x
Run:  [9/14] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 28.372066ms GPU, 28.429881ms CPU, 10.89s total GPU, 10.96s total wall, 384x 
Pass: Batch: 28.369435ms GPU, 10.89s total GPU, 10.89s total wall, 384x
Run:  [10/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 15.596884ms GPU, 15.669047ms CPU, 5.49s total GPU, 5.55s total wall, 352x 
Pass: Batch: 15.593429ms GPU, 5.49s total GPU, 5.49s total wall, 352x
Run:  [11/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 24.956068ms GPU, 24.997021ms CPU, 9.93s total GPU, 9.98s total wall, 398x 
Pass: Batch: 24.954301ms GPU, 9.93s total GPU, 9.93s total wall, 398x
Run:  [12/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 273.420455ms GPU, 273.467608ms CPU, 15.04s total GPU, 15.05s total wall, 55x 
Pass: Batch: 273.410821ms GPU, 15.04s total GPU, 15.04s total wall, 55x
Run:  [13/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 112.843207ms GPU, 112.889631ms CPU, 15.01s total GPU, 15.03s total wall, 133x 
Pass: Batch: 112.836164ms GPU, 15.01s total GPU, 15.01s total wall, 133x
Run:  [14/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 184.838557ms GPU, 184.885943ms CPU, 15.16s total GPU, 15.17s total wall, 82x 
Pass: Batch: 184.841042ms GPU, 15.16s total GPU, 15.16s total wall, 82x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 5070 Ti

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |        Native_FP64_libm | 2147483648 |     70x | 215.320 ms | 0.02% | 215.269 ms | 0.02% |   9.976G |     70x | 215.264 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |             Native_FP64 | 2147483648 |     73x | 207.581 ms | 0.06% | 207.532 ms | 0.06% |  10.348G |     73x | 207.526 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    149x | 100.813 ms | 0.03% | 100.766 ms | 0.03% |  21.312G |    149x | 100.765 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_pure | 2147483648 |    136x | 110.386 ms | 0.03% | 110.338 ms | 0.03% |  19.463G |    136x | 110.330 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    194x |  77.455 ms | 0.04% |  77.379 ms | 0.03% |  27.753G |    194x |  77.382 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |     43x | 356.109 ms | 0.02% | 356.060 ms | 0.01% |   6.031G |     43x | 356.066 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_fast | 2147483648 |    197x |  76.103 ms | 0.05% |  76.047 ms | 0.03% |  28.239G |    197x |  76.045 ms | 40338.155424412864 | -26606.691928111217 | 7.1e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    438x |  21.548 ms | 0.07% |  21.497 ms | 0.05% |  99.896G |    438x |  21.495 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    384x |  28.430 ms | 0.11% |  28.372 ms | 0.06% |  75.690G |    384x |  28.369 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    352x |  15.669 ms | 1.15% |  15.597 ms | 0.08% | 137.687G |    352x |  15.593 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    398x |  24.997 ms | 0.10% |  24.956 ms | 0.04% |  86.051G |    398x |  24.954 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |     55x | 273.468 ms | 0.02% | 273.420 ms | 0.02% |   7.854G |     55x | 273.411 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    133x | 112.890 ms | 0.02% | 112.843 ms | 0.02% |  19.031G |    133x | 112.836 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |     82x | 184.886 ms | 0.02% | 184.839 ms | 0.02% |  11.618G |     82x | 184.841 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
