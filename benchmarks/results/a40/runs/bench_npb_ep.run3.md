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
Run:  [1/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 132.675305ms GPU, 132.702024ms CPU, 15.12s total GPU, 15.13s total wall, 114x 
Warn: Current measurement timed out (15.11s) before accumulating min_samples (113 < 114)
Pass: Batch: 133.729463ms GPU, 15.11s total GPU, 15.11s total wall, 113x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 134.195538ms GPU, 134.222518ms CPU, 15.03s total GPU, 15.04s total wall, 112x 
Pass: Batch: 134.406063ms GPU, 15.05s total GPU, 15.05s total wall, 112x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 238.264890ms GPU, 238.293817ms CPU, 15.01s total GPU, 15.01s total wall, 63x 
Pass: Batch: 238.251388ms GPU, 15.01s total GPU, 15.01s total wall, 63x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 26.391963ms GPU, 26.416853ms CPU, 9.34s total GPU, 9.36s total wall, 354x 
Pass: Batch: 26.556856ms GPU, 9.40s total GPU, 9.40s total wall, 354x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 237.471041ms GPU, 237.499521ms CPU, 15.20s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.909665ms GPU, 15.23s total GPU, 15.23s total wall, 64x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 429.297661ms GPU, 429.329338ms CPU, 15.03s total GPU, 15.03s total wall, 35x 
Pass: Batch: 429.491627ms GPU, 15.03s total GPU, 15.03s total wall, 35x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 152.528740ms GPU, 152.555837ms CPU, 15.10s total GPU, 15.11s total wall, 99x 
Pass: Batch: 152.624339ms GPU, 15.11s total GPU, 15.11s total wall, 99x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 251.557991ms GPU, 251.586585ms CPU, 15.09s total GPU, 15.10s total wall, 60x 
Pass: Batch: 251.547033ms GPU, 15.09s total GPU, 15.09s total wall, 60x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 100.654857ms GPU, 100.688000ms CPU, 15.00s total GPU, 15.01s total wall, 149x 
Warn: Current measurement timed out (15.02s) before accumulating min_samples (148 < 149)
Pass: Batch: 101.466456ms GPU, 15.02s total GPU, 15.02s total wall, 148x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 34.796587ms GPU, 34.821705ms CPU, 15.00s total GPU, 15.02s total wall, 431x 
Pass: Batch: 34.882028ms GPU, 15.03s total GPU, 15.03s total wall, 431x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 32.071654ms GPU, 32.096895ms CPU, 12.32s total GPU, 12.33s total wall, 384x 
Pass: Batch: 32.103024ms GPU, 12.33s total GPU, 12.33s total wall, 384x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 118.240078ms GPU, 118.266553ms CPU, 15.02s total GPU, 15.02s total wall, 127x 
Pass: Batch: 118.249626ms GPU, 15.02s total GPU, 15.02s total wall, 127x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 354.955384ms GPU, 354.985995ms CPU, 15.26s total GPU, 15.27s total wall, 43x 
Pass: Batch: 354.926463ms GPU, 15.26s total GPU, 15.26s total wall, 43x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 414.994599ms GPU, 415.026190ms CPU, 15.35s total GPU, 15.36s total wall, 37x 
Pass: Batch: 415.007469ms GPU, 15.36s total GPU, 15.36s total wall, 37x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 20.416339ms GPU, 20.441347ms CPU, 9.76s total GPU, 9.78s total wall, 478x 
Pass: Batch: 20.434516ms GPU, 9.77s total GPU, 9.77s total wall, 478x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA A40

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |                   uFP64 | 2147483648 |    114x | 132.702 ms | 0.50% | 132.675 ms | 0.50% |  16.186G |    113x | 133.729 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    112x | 134.223 ms | 0.22% | 134.196 ms | 0.22% |  16.003G |    112x | 134.406 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |             Native_FP64 | 2147483648 |     63x | 238.294 ms | 0.04% | 238.265 ms | 0.04% |   9.013G |     63x | 238.251 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                DF64_48b | 2147483648 |    354x |  26.417 ms | 0.69% |  26.392 ms | 0.69% |  81.369G |    354x |  26.557 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |     64x | 237.500 ms | 0.28% | 237.471 ms | 0.28% |   9.043G |     64x | 237.910 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
|     B |               SoftFloat | 2147483648 |     35x | 429.329 ms | 0.00% | 429.298 ms | 0.00% |   5.002G |     35x | 429.492 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |     99x | 152.556 ms | 0.18% | 152.529 ms | 0.18% |  14.079G |     99x | 152.624 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |        Native_FP64_libm | 2147483648 |     60x | 251.587 ms | 0.02% | 251.558 ms | 0.02% |   8.537G |     60x | 251.547 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |          uFP64_DualPipe | 2147483648 |    149x | 100.688 ms | 0.45% | 100.655 ms | 0.45% |  21.335G |    148x | 101.466 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |         DF64_48b_fdlibm | 2147483648 |    431x |  34.822 ms | 0.49% |  34.797 ms | 0.49% |  61.715G |    431x |  34.882 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    384x |  32.097 ms | 0.45% |  32.072 ms | 0.45% |  66.959G |    384x |  32.103 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |              uFP64_fast | 2147483648 |    127x | 118.267 ms | 0.31% | 118.240 ms | 0.31% |  18.162G |    127x | 118.250 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |     43x | 354.986 ms | 0.26% | 354.955 ms | 0.26% |   6.050G |     43x | 354.926 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        SoftFloat_Inline | 2147483648 |     37x | 415.026 ms | 0.04% | 414.995 ms | 0.04% |   5.175G |     37x | 415.007 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    478x |  20.441 ms | 0.61% |  20.416 ms | 0.61% | 105.185G |    478x |  20.435 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
