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
Run:  [1/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 53.796406ms GPU, 53.824141ms CPU, 15.01s total GPU, 15.04s total wall, 279x 
Pass: Batch: 53.925457ms GPU, 15.05s total GPU, 15.05s total wall, 279x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 53.880900ms GPU, 53.906794ms CPU, 14.98s total GPU, 15.01s total wall, 278x 
Pass: Batch: 54.247364ms GPU, 15.08s total GPU, 15.08s total wall, 278x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 95.771341ms GPU, 95.798442ms CPU, 15.04s total GPU, 15.05s total wall, 157x 
Pass: Batch: 95.615752ms GPU, 15.01s total GPU, 15.01s total wall, 157x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 10.714207ms GPU, 10.740349ms CPU, 5.72s total GPU, 5.78s total wall, 534x 
Pass: Batch: 10.795354ms GPU, 5.76s total GPU, 5.76s total wall, 534x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 96.215835ms GPU, 96.243584ms CPU, 15.01s total GPU, 15.03s total wall, 156x 
Pass: Batch: 96.227682ms GPU, 15.01s total GPU, 15.01s total wall, 156x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 176.052819ms GPU, 176.083533ms CPU, 15.14s total GPU, 15.15s total wall, 86x 
Pass: Batch: 176.050592ms GPU, 15.14s total GPU, 15.14s total wall, 86x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 61.858172ms GPU, 61.891220ms CPU, 15.03s total GPU, 15.06s total wall, 243x 
Pass: Batch: 61.862856ms GPU, 15.03s total GPU, 15.03s total wall, 243x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 101.187700ms GPU, 101.216134ms CPU, 15.08s total GPU, 15.09s total wall, 149x 
Pass: Batch: 100.948257ms GPU, 15.04s total GPU, 15.04s total wall, 149x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 42.529785ms GPU, 42.563751ms CPU, 14.97s total GPU, 15.01s total wall, 352x 
Pass: Batch: 42.612792ms GPU, 15.00s total GPU, 15.00s total wall, 352x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 13.988916ms GPU, 14.013819ms CPU, 5.82s total GPU, 5.86s total wall, 416x 
Pass: Batch: 14.037349ms GPU, 5.84s total GPU, 5.84s total wall, 416x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 12.888572ms GPU, 12.915130ms CPU, 4.28s total GPU, 4.32s total wall, 332x 
Pass: Batch: 12.901681ms GPU, 4.28s total GPU, 4.28s total wall, 332x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 48.326597ms GPU, 48.353427ms CPU, 14.98s total GPU, 15.01s total wall, 310x 
Pass: Batch: 48.328007ms GPU, 14.98s total GPU, 14.98s total wall, 310x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 143.152006ms GPU, 143.180116ms CPU, 15.03s total GPU, 15.04s total wall, 105x 
Pass: Batch: 143.111409ms GPU, 15.03s total GPU, 15.03s total wall, 105x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 183.821930ms GPU, 183.864719ms CPU, 15.07s total GPU, 15.08s total wall, 82x 
Pass: Batch: 181.447045ms GPU, 14.88s total GPU, 14.88s total wall, 82x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.205679ms GPU, 8.230601ms CPU, 3.96s total GPU, 4.01s total wall, 482x 
Pass: Batch: 8.244275ms GPU, 3.97s total GPU, 3.97s total wall, 482x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 4090

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |                   uFP64 | 2147483648 |    279x |  53.824 ms | 0.34% |  53.796 ms | 0.34% |  39.919G |    279x |  53.925 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    278x |  53.907 ms | 0.24% |  53.881 ms | 0.24% |  39.856G |    278x |  54.247 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |             Native_FP64 | 2147483648 |    157x |  95.798 ms | 0.11% |  95.771 ms | 0.11% |  22.423G |    157x |  95.616 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                DF64_48b | 2147483648 |    534x |  10.740 ms | 1.36% |  10.714 ms | 1.35% | 200.433G |    534x |  10.795 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    156x |  96.244 ms | 0.01% |  96.216 ms | 0.01% |  22.319G |    156x |  96.228 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
|     B |               SoftFloat | 2147483648 |     86x | 176.084 ms | 0.01% | 176.053 ms | 0.01% |  12.198G |     86x | 176.051 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    243x |  61.891 ms | 0.09% |  61.858 ms | 0.09% |  34.716G |    243x |  61.863 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |        Native_FP64_libm | 2147483648 |    149x | 101.216 ms | 0.05% | 101.188 ms | 0.05% |  21.223G |    149x | 100.948 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |          uFP64_DualPipe | 2147483648 |    352x |  42.564 ms | 0.43% |  42.530 ms | 0.44% |  50.494G |    352x |  42.613 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |         DF64_48b_fdlibm | 2147483648 |    416x |  14.014 ms | 0.53% |  13.989 ms | 0.53% | 153.513G |    416x |  14.037 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    332x |  12.915 ms | 0.39% |  12.889 ms | 0.39% | 166.619G |    332x |  12.902 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |              uFP64_fast | 2147483648 |    310x |  48.353 ms | 0.02% |  48.327 ms | 0.01% |  44.437G |    310x |  48.328 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    105x | 143.180 ms | 0.16% | 143.152 ms | 0.16% |  15.001G |    105x | 143.111 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        SoftFloat_Inline | 2147483648 |     82x | 183.865 ms | 0.40% | 183.822 ms | 0.40% |  11.682G |     82x | 181.447 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    482x |   8.231 ms | 1.33% |   8.206 ms | 1.33% | 261.707G |    482x |   8.244 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
