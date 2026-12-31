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
Run:  [1/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 238.233909ms GPU, 238.262570ms CPU, 15.01s total GPU, 15.01s total wall, 63x 
Pass: Batch: 238.307747ms GPU, 15.01s total GPU, 15.01s total wall, 63x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 152.711478ms GPU, 152.738907ms CPU, 15.12s total GPU, 15.12s total wall, 99x 
Pass: Batch: 152.712803ms GPU, 15.12s total GPU, 15.12s total wall, 99x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 355.133891ms GPU, 355.165243ms CPU, 15.27s total GPU, 15.27s total wall, 43x 
Pass: Batch: 355.124533ms GPU, 15.27s total GPU, 15.27s total wall, 43x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 32.150926ms GPU, 32.176137ms CPU, 14.98s total GPU, 15.00s total wall, 466x 
Pass: Batch: 32.172370ms GPU, 14.99s total GPU, 14.99s total wall, 466x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 20.462225ms GPU, 20.487188ms CPU, 8.51s total GPU, 8.53s total wall, 416x 
Pass: Batch: 20.480160ms GPU, 8.52s total GPU, 8.52s total wall, 416x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 34.970975ms GPU, 34.996325ms CPU, 15.00s total GPU, 15.02s total wall, 429x 
Pass: Batch: 34.989651ms GPU, 15.01s total GPU, 15.01s total wall, 429x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 26.915279ms GPU, 26.940428ms CPU, 14.99s total GPU, 15.02s total wall, 557x 
Pass: Batch: 26.916835ms GPU, 14.99s total GPU, 14.99s total wall, 557x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 118.364757ms GPU, 118.391414ms CPU, 15.03s total GPU, 15.04s total wall, 127x 
Pass: Batch: 118.369652ms GPU, 15.03s total GPU, 15.03s total wall, 127x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 414.844430ms GPU, 414.876421ms CPU, 15.35s total GPU, 15.35s total wall, 37x 
Pass: Batch: 414.841227ms GPU, 15.35s total GPU, 15.35s total wall, 37x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 430.056975ms GPU, 430.089353ms CPU, 15.05s total GPU, 15.05s total wall, 35x 
Pass: Batch: 430.254442ms GPU, 15.06s total GPU, 15.06s total wall, 35x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 102.040771ms GPU, 102.073636ms CPU, 15.00s total GPU, 15.01s total wall, 147x 
Pass: Batch: 102.036842ms GPU, 15.00s total GPU, 15.00s total wall, 147x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 134.814254ms GPU, 134.841044ms CPU, 15.10s total GPU, 15.10s total wall, 112x 
Pass: Batch: 134.822759ms GPU, 15.10s total GPU, 15.10s total wall, 112x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 135.087602ms GPU, 135.114555ms CPU, 14.99s total GPU, 15.00s total wall, 111x 
Pass: Batch: 135.100534ms GPU, 15.00s total GPU, 15.00s total wall, 111x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 238.259476ms GPU, 238.288316ms CPU, 15.01s total GPU, 15.01s total wall, 63x 
Pass: Batch: 238.253214ms GPU, 15.01s total GPU, 15.01s total wall, 63x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 251.552001ms GPU, 251.580984ms CPU, 15.09s total GPU, 15.10s total wall, 60x 
Pass: Batch: 251.548183ms GPU, 15.09s total GPU, 15.09s total wall, 60x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA A40

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |   CCCL_fp64emu_unp_high | 2147483648 |     63x | 238.263 ms | 0.13% | 238.234 ms | 0.13% |   9.014G |     63x | 238.308 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |     99x | 152.739 ms | 0.14% | 152.711 ms | 0.14% |  14.062G |     99x | 152.713 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |     43x | 355.165 ms | 0.27% | 355.134 ms | 0.27% |   6.047G |     43x | 355.125 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    466x |  32.176 ms | 0.54% |  32.151 ms | 0.54% |  66.794G |    466x |  32.172 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    416x |  20.487 ms | 0.50% |  20.462 ms | 0.50% | 104.949G |    416x |  20.480 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    429x |  34.996 ms | 0.42% |  34.971 ms | 0.42% |  61.408G |    429x |  34.990 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    557x |  26.940 ms | 0.50% |  26.915 ms | 0.50% |  79.787G |    557x |  26.917 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |              uFP64_fast | 2147483648 |    127x | 118.391 ms | 0.28% | 118.365 ms | 0.28% |  18.143G |    127x | 118.370 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |        SoftFloat_Inline | 2147483648 |     37x | 414.876 ms | 0.05% | 414.844 ms | 0.05% |   5.177G |     37x | 414.841 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |     35x | 430.089 ms | 0.23% | 430.057 ms | 0.23% |   4.993G |     35x | 430.254 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    147x | 102.074 ms | 0.22% | 102.041 ms | 0.22% |  21.045G |    147x | 102.037 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    112x | 134.841 ms | 0.38% | 134.814 ms | 0.38% |  15.929G |    112x | 134.823 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    111x | 135.115 ms | 0.24% | 135.088 ms | 0.24% |  15.897G |    111x | 135.101 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |             Native_FP64 | 2147483648 |     63x | 238.288 ms | 0.03% | 238.259 ms | 0.03% |   9.013G |     63x | 238.253 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        Native_FP64_libm | 2147483648 |     60x | 251.581 ms | 0.01% | 251.552 ms | 0.01% |   8.537G |     60x | 251.548 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
