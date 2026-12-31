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
Run:  [1/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64_libm]
Pass: Cold: 100.668608ms GPU, 100.698647ms CPU, 15.00s total GPU, 15.02s total wall, 149x 
Pass: Batch: 100.671068ms GPU, 15.00s total GPU, 15.00s total wall, 149x
Run:  [2/15] bench_npb_ep [Device=0 Class=B Method=Native_FP64]
Pass: Cold: 95.351894ms GPU, 95.380204ms CPU, 15.07s total GPU, 15.08s total wall, 158x 
Pass: Batch: 95.351066ms GPU, 15.07s total GPU, 15.07s total wall, 158x
Run:  [3/15] bench_npb_ep [Device=0 Class=B Method=uFP64]
Pass: Cold: 53.708726ms GPU, 53.735960ms CPU, 14.98s total GPU, 15.01s total wall, 279x 
Pass: Batch: 53.954900ms GPU, 15.05s total GPU, 15.05s total wall, 279x
Run:  [4/15] bench_npb_ep [Device=0 Class=B Method=uFP64_native]
Pass: Cold: 53.950087ms GPU, 53.976376ms CPU, 15.00s total GPU, 15.03s total wall, 278x 
Pass: Batch: 53.995834ms GPU, 15.01s total GPU, 15.01s total wall, 278x
Run:  [5/15] bench_npb_ep [Device=0 Class=B Method=uFP64_DualPipe]
Pass: Cold: 42.731471ms GPU, 42.766484ms CPU, 15.00s total GPU, 15.04s total wall, 351x 
Pass: Batch: 42.771899ms GPU, 15.01s total GPU, 15.01s total wall, 351x
Run:  [6/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat]
Pass: Cold: 176.347317ms GPU, 176.377705ms CPU, 15.17s total GPU, 15.18s total wall, 86x 
Pass: Batch: 176.338114ms GPU, 15.17s total GPU, 15.17s total wall, 86x
Run:  [7/15] bench_npb_ep [Device=0 Class=B Method=SoftFloat_Inline]
Pass: Cold: 183.980521ms GPU, 184.013865ms CPU, 15.09s total GPU, 15.10s total wall, 82x 
Pass: Batch: 182.508846ms GPU, 14.97s total GPU, 14.97s total wall, 82x
Run:  [8/15] bench_npb_ep [Device=0 Class=B Method=uFP64_fast]
Pass: Cold: 48.090842ms GPU, 48.118011ms CPU, 15.00s total GPU, 15.04s total wall, 312x 
Pass: Batch: 48.105774ms GPU, 15.01s total GPU, 15.01s total wall, 312x
Run:  [9/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b]
Pass: Cold: 10.789495ms GPU, 10.815713ms CPU, 4.38s total GPU, 4.42s total wall, 406x 
Pass: Batch: 10.805843ms GPU, 4.39s total GPU, 4.39s total wall, 406x
Run:  [10/15] bench_npb_ep [Device=0 Class=B Method=DF64_48b_fdlibm]
Pass: Cold: 14.022647ms GPU, 14.048937ms CPU, 5.02s total GPU, 5.06s total wall, 358x 
Pass: Batch: 14.039524ms GPU, 5.03s total GPU, 5.03s total wall, 358x
Run:  [11/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.250623ms GPU, 8.275532ms CPU, 3.35s total GPU, 3.39s total wall, 406x 
Pass: Batch: 8.271075ms GPU, 3.36s total GPU, 3.36s total wall, 406x
Run:  [12/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp32mp2_mid_fdlibm]
Pass: Cold: 12.887044ms GPU, 12.914095ms CPU, 6.68s total GPU, 6.73s total wall, 518x 
Pass: Batch: 12.910511ms GPU, 6.69s total GPU, 6.69s total wall, 518x
Run:  [13/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_high]
Pass: Cold: 143.062070ms GPU, 143.091645ms CPU, 15.02s total GPU, 15.03s total wall, 105x 
Pass: Batch: 143.063777ms GPU, 15.02s total GPU, 15.02s total wall, 105x
Run:  [14/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 61.979145ms GPU, 62.006549ms CPU, 15.00s total GPU, 15.02s total wall, 242x 
Pass: Batch: 61.984443ms GPU, 15.00s total GPU, 15.00s total wall, 242x
Run:  [15/15] bench_npb_ep [Device=0 Class=B Method=CCCL_fp64emu_unp_high]
Pass: Cold: 96.718211ms GPU, 96.746948ms CPU, 14.99s total GPU, 15.01s total wall, 155x 
Pass: Batch: 96.717326ms GPU, 14.99s total GPU, 14.99s total wall, 155x
```

# Benchmark Results

## bench_npb_ep

### [0] NVIDIA GeForce RTX 4090

| Class |         Method          |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |         Sx         |         Sy          | Sum Err | Gaussians | Bit-Exact |
|-------|-------------------------|------------|---------|------------|-------|------------|-------|----------|---------|------------|--------------------|---------------------|---------|-----------|-----------|
|     B |        Native_FP64_libm | 2147483648 |    149x | 100.699 ms | 0.01% | 100.669 ms | 0.01% |  21.332G |    149x | 100.671 ms | 40338.155424418794 | -26606.691928104283 | 4.5e-13 | 843345606 |        no |
|     B |             Native_FP64 | 2147483648 |    158x |  95.380 ms | 0.01% |  95.352 ms | 0.01% |  22.522G |    158x |  95.351 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |                   uFP64 | 2147483648 |    279x |  53.736 ms | 0.30% |  53.709 ms | 0.30% |  39.984G |    279x |  53.955 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |            uFP64_native | 2147483648 |    278x |  53.976 ms | 0.19% |  53.950 ms | 0.19% |  39.805G |    278x |  53.996 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |          uFP64_DualPipe | 2147483648 |    351x |  42.766 ms | 0.34% |  42.731 ms | 0.33% |  50.255G |    351x |  42.772 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |               SoftFloat | 2147483648 |     86x | 176.378 ms | 0.07% | 176.347 ms | 0.07% |  12.178G |     86x | 176.338 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |        SoftFloat_Inline | 2147483648 |     82x | 184.014 ms | 0.40% | 183.981 ms | 0.40% |  11.672G |     82x | 182.509 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |              uFP64_fast | 2147483648 |    312x |  48.118 ms | 0.18% |  48.091 ms | 0.18% |  44.655G |    312x |  48.106 ms | 40338.155424412849 | -26606.691928111202 | 7.1e-13 | 843345606 |        no |
|     B |                DF64_48b | 2147483648 |    406x |  10.816 ms | 1.01% |  10.789 ms | 1.01% | 199.035G |    406x |  10.806 ms | 40338.155424420373 | -26606.691928105221 | 4.8e-13 | 843345606 |        no |
|     B |         DF64_48b_fdlibm | 2147483648 |    358x |  14.049 ms | 0.35% |  14.023 ms | 0.35% | 153.144G |    358x |  14.040 ms | 40338.155424419143 | -26606.691928106313 | 5.2e-13 | 843345606 |        no |
|     B |        CCCL_fp32mp2_mid | 2147483648 |    406x |   8.276 ms | 0.35% |   8.251 ms | 0.34% | 260.281G |    406x |   8.271 ms |  40338.15542441966 | -26606.691928105065 | 4.8e-13 | 843345606 |        no |
|     B | CCCL_fp32mp2_mid_fdlibm | 2147483648 |    518x |  12.914 ms | 0.35% |  12.887 ms | 0.36% | 166.639G |    518x |  12.911 ms | 40338.155424420183 | -26606.691928105683 | 5.0e-13 | 843345606 |        no |
|     B |       CCCL_fp64emu_high | 2147483648 |    105x | 143.092 ms | 0.02% | 143.062 ms | 0.01% |  15.011G |    105x | 143.064 ms | 40338.155424418852 |  -26606.69192810429 | 4.5e-13 | 843345606 |       yes |
|     B |    CCCL_fp64emu_unp_mid | 2147483648 |    242x |  62.007 ms | 0.10% |  61.979 ms | 0.10% |  34.648G |    242x |  61.984 ms |   40338.1554244168 |  -26606.69192810703 | 5.5e-13 | 843345606 |        no |
|     B |   CCCL_fp64emu_unp_high | 2147483648 |    155x |  96.747 ms | 0.01% |  96.718 ms | 0.01% |  22.204G |    155x |  96.717 ms | 40338.155424419085 | -26606.691928104654 | 4.6e-13 | 843345606 |        no |
