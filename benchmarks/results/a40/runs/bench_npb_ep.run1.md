# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45221 MiB Free / 45490 MiB Total
* Global Memory Bus Peak: 696 GB/sec (384-bit DDR @7251MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 6144 KiB
* Maximum Active Blocks: 16/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 251.552172ms GPU, 251.580817ms CPU, 15.09s total GPU, 15.10s total wall, 60x 
Pass: Batch: 251.549377ms GPU, 15.09s total GPU, 15.09s total wall, 60x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 238.252226ms GPU, 238.280692ms CPU, 15.01s total GPU, 15.01s total wall, 63x 
Pass: Batch: 238.251962ms GPU, 15.01s total GPU, 15.01s total wall, 63x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 132.750074ms GPU, 132.777401ms CPU, 15.00s total GPU, 15.01s total wall, 113x 
Pass: Batch: 133.794709ms GPU, 15.12s total GPU, 15.12s total wall, 113x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 134.201966ms GPU, 134.228849ms CPU, 15.03s total GPU, 15.04s total wall, 112x 
Pass: Batch: 134.392109ms GPU, 15.05s total GPU, 15.05s total wall, 112x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 101.814362ms GPU, 101.847542ms CPU, 15.07s total GPU, 15.08s total wall, 148x 
Pass: Batch: 101.885535ms GPU, 15.08s total GPU, 15.08s total wall, 148x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 430.203466ms GPU, 430.235541ms CPU, 15.06s total GPU, 15.06s total wall, 35x 
Pass: Batch: 430.412374ms GPU, 15.06s total GPU, 15.06s total wall, 35x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 415.032265ms GPU, 415.063883ms CPU, 15.36s total GPU, 15.36s total wall, 37x 
Pass: Batch: 414.979302ms GPU, 15.35s total GPU, 15.35s total wall, 37x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 118.091478ms GPU, 118.118463ms CPU, 15.00s total GPU, 15.00s total wall, 127x 
Pass: Batch: 118.142320ms GPU, 15.00s total GPU, 15.00s total wall, 127x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 26.842467ms GPU, 26.867599ms CPU, 8.75s total GPU, 8.77s total wall, 326x 
Pass: Batch: 26.846569ms GPU, 8.75s total GPU, 8.75s total wall, 326x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 34.846291ms GPU, 34.871424ms CPU, 14.98s total GPU, 15.00s total wall, 430x 
Pass: Batch: 34.874151ms GPU, 15.00s total GPU, 15.00s total wall, 430x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 20.449915ms GPU, 20.474846ms CPU, 10.22s total GPU, 10.25s total wall, 500x 
Pass: Batch: 20.458177ms GPU, 10.23s total GPU, 10.23s total wall, 500x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 32.116232ms GPU, 32.141498ms CPU, 15.00s total GPU, 15.02s total wall, 467x 
Pass: Batch: 32.124334ms GPU, 15.00s total GPU, 15.00s total wall, 467x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 355.196595ms GPU, 355.227573ms CPU, 15.27s total GPU, 15.28s total wall, 43x 
Pass: Batch: 355.152577ms GPU, 15.27s total GPU, 15.27s total wall, 43x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 152.746326ms GPU, 152.773779ms CPU, 15.12s total GPU, 15.13s total wall, 99x 
Pass: Batch: 152.747739ms GPU, 15.12s total GPU, 15.12s total wall, 99x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 238.500213ms GPU, 238.528962ms CPU, 15.03s total GPU, 15.03s total wall, 63x 
Pass: Batch: 238.470251ms GPU, 15.02s total GPU, 15.02s total wall, 63x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA A40

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |        Native_FP64_libm | 2147483648 |     60x | 251.581 ms | 0.00% | 251.552 ms | 0.00% |   8.537G |     60x | 251.549 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |             Native_FP64 | 2147483648 |     63x | 238.281 ms | 0.00% | 238.252 ms | 0.00% |   9.013G |     63x | 238.252 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    113x | 132.777 ms | 0.49% | 132.750 ms | 0.49% |  16.177G |    113x | 133.795 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    112x | 134.229 ms | 0.18% | 134.202 ms | 0.18% |  16.002G |    112x | 134.392 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    148x | 101.848 ms | 0.24% | 101.814 ms | 0.24% |  21.092G |    148x | 101.886 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |     35x | 430.236 ms | 0.23% | 430.203 ms | 0.23% |   4.992G |     35x | 430.412 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        SoftFloat_Inline | 2147483648 |     37x | 415.064 ms | 0.04% | 415.032 ms | 0.04% |   5.174G |     37x | 414.979 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_fast | 2147483648 |    127x | 118.118 ms | 0.28% | 118.091 ms | 0.28% |  18.185G |    127x | 118.142 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    326x |  26.868 ms | 0.36% |  26.842 ms | 0.36% |  80.003G |    326x |  26.847 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    430x |  34.871 ms | 0.55% |  34.846 ms | 0.55% |  61.627G |    430x |  34.874 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    500x |  20.475 ms | 0.51% |  20.450 ms | 0.51% | 105.012G |    500x |  20.458 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    467x |  32.141 ms | 0.41% |  32.116 ms | 0.41% |  66.866G |    467x |  32.124 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |     43x | 355.228 ms | 0.28% | 355.197 ms | 0.28% |   6.046G |     43x | 355.153 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |     99x | 152.774 ms | 0.13% | 152.746 ms | 0.13% |  14.059G |     99x | 152.748 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |     63x | 238.529 ms | 0.18% | 238.500 ms | 0.18% |   9.004G |     63x | 238.470 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
