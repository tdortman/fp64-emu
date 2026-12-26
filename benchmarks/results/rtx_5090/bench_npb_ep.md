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
Pass: Cold: 77.376459ms GPU, 77.391207ms CPU, 15.01s total GPU, 15.02s total wall, 194x 
Pass: Batch: 77.102667ms GPU, 14.96s total GPU, 14.96s total wall, 194x
Run:  [2/14] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 74.342095ms GPU, 74.357261ms CPU, 15.02s total GPU, 15.03s total wall, 202x 
Pass: Batch: 74.336128ms GPU, 15.02s total GPU, 15.02s total wall, 202x
Run:  [3/14] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 36.031452ms GPU, 36.046032ms CPU, 14.99s total GPU, 15.02s total wall, 416x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (415 < 416)
Pass: Batch: 36.178197ms GPU, 15.01s total GPU, 15.01s total wall, 415x
Run:  [4/14] bench_npb_ep [Device=0 Class=B Method=uFP64_pure]
Pass: Cold: 36.277786ms GPU, 36.292067ms CPU, 14.98s total GPU, 15.01s total wall, 413x 
Pass: Batch: 36.349207ms GPU, 15.01s total GPU, 15.01s total wall, 413x
Run:  [5/14] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 29.667657ms GPU, 29.685974ms CPU, 14.98s total GPU, 15.02s total wall, 505x 
Pass: Batch: 29.689038ms GPU, 14.99s total GPU, 14.99s total wall, 505x
Run:  [6/14] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 134.732389ms GPU, 134.747182ms CPU, 15.09s total GPU, 15.10s total wall, 112x 
Pass: Batch: 134.743053ms GPU, 15.09s total GPU, 15.09s total wall, 112x
Run:  [7/14] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 29.535014ms GPU, 29.549142ms CPU, 14.97s total GPU, 15.01s total wall, 507x 
Pass: Batch: 29.550052ms GPU, 14.98s total GPU, 14.98s total wall, 507x
Run:  [8/14] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 8.660971ms GPU, 8.675010ms CPU, 3.59s total GPU, 3.61s total wall, 414x 
Pass: Batch: 8.663532ms GPU, 3.59s total GPU, 3.59s total wall, 414x
Run:  [9/14] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 11.464763ms GPU, 11.478614ms CPU, 7.52s total GPU, 7.57s total wall, 656x 
Pass: Batch: 11.466380ms GPU, 7.52s total GPU, 7.52s total wall, 656x
Run:  [10/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 6.341173ms GPU, 6.354797ms CPU, 2.22s total GPU, 2.24s total wall, 350x 
Pass: Batch: 6.346939ms GPU, 2.22s total GPU, 2.22s total wall, 350x
Run:  [11/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 10.100970ms GPU, 10.114871ms CPU, 6.06s total GPU, 6.10s total wall, 600x 
Pass: Batch: 10.101920ms GPU, 6.06s total GPU, 6.06s total wall, 600x
Run:  [12/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 104.102855ms GPU, 104.117073ms CPU, 14.99s total GPU, 15.00s total wall, 144x 
Pass: Batch: 104.111231ms GPU, 14.99s total GPU, 14.99s total wall, 144x
Run:  [13/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 44.315360ms GPU, 44.329232ms CPU, 14.98s total GPU, 15.00s total wall, 338x 
Pass: Batch: 44.329519ms GPU, 14.98s total GPU, 14.98s total wall, 338x
Run:  [14/14] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 70.771340ms GPU, 70.785402ms CPU, 15.00s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.778200ms GPU, 15.00s total GPU, 15.01s total wall, 212x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |        Native_FP64_libm | 2147483648 |    194x |  77.391 ms | 0.24% |  77.376 ms | 0.24% |  27.754G |    194x |  77.103 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |             Native_FP64 | 2147483648 |    202x |  74.357 ms | 0.01% |  74.342 ms | 0.01% |  28.887G |    202x |  74.336 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    416x |  36.046 ms | 0.35% |  36.031 ms | 0.35% |  59.600G |    415x |  36.178 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_pure | 2147483648 |    413x |  36.292 ms | 0.24% |  36.278 ms | 0.24% |  59.196G |    413x |  36.349 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    505x |  29.686 ms | 0.15% |  29.668 ms | 0.15% |  72.385G |    505x |  29.689 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |    112x | 134.747 ms | 0.07% | 134.732 ms | 0.07% |  15.939G |    112x | 134.743 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_fast | 2147483648 |    507x |  29.549 ms | 0.27% |  29.535 ms | 0.27% |  72.710G |    507x |  29.550 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    414x |   8.675 ms | 0.22% |   8.661 ms | 0.22% | 247.950G |    414x |   8.664 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    656x |  11.479 ms | 0.16% |  11.465 ms | 0.16% | 187.312G |    656x |  11.466 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    350x |   6.355 ms | 0.23% |   6.341 ms | 0.23% | 338.657G |    350x |   6.347 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    600x |  10.115 ms | 0.15% |  10.101 ms | 0.15% | 212.602G |    600x |  10.102 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    144x | 104.117 ms | 0.05% | 104.103 ms | 0.05% |  20.628G |    144x | 104.111 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    338x |  44.329 ms | 0.29% |  44.315 ms | 0.29% |  48.459G |    338x |  44.330 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    212x |  70.785 ms | 0.12% |  70.771 ms | 0.12% |  30.344G |    212x |  70.778 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
