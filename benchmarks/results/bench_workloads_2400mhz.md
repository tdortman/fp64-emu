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
Run:  [1/27] bench_poly15 [Device=0 Method=Native_FP64]
Pass: Cold: 2.024527ms GPU, 2.044418ms CPU, 0.63s total GPU, 0.65s total wall, 310x 
Pass: Batch: 2.021680ms GPU, 0.63s total GPU, 0.63s total wall, 310x
Run:  [2/27] bench_poly15 [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 2.281357ms GPU, 2.301137ms CPU, 1.08s total GPU, 1.12s total wall, 472x 
Pass: Batch: 2.277556ms GPU, 1.08s total GPU, 1.08s total wall, 472x
Run:  [3/27] bench_poly15 [Device=0 Method=DF64_Opt_48b]
Pass: Cold: 1.285703ms GPU, 1.302680ms CPU, 0.41s total GPU, 0.44s total wall, 320x 
Pass: Batch: 1.282537ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [4/27] bench_poly15 [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.766868ms GPU, 0.784776ms CPU, 0.26s total GPU, 0.29s total wall, 340x 
Pass: Batch: 0.762850ms GPU, 0.52s total GPU, 0.52s total wall, 677x
Run:  [5/27] bench_poly15 [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.194042ms GPU, 2.213024ms CPU, 0.78s total GPU, 0.80s total wall, 354x 
Pass: Batch: 2.190544ms GPU, 0.78s total GPU, 0.78s total wall, 354x
Run:  [6/27] bench_poly15 [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 6.283966ms GPU, 6.311936ms CPU, 2.22s total GPU, 2.26s total wall, 354x 
Pass: Batch: 6.280516ms GPU, 2.22s total GPU, 2.22s total wall, 354x
Run:  [7/27] bench_poly15 [Device=0 Method=BFP64_PS_58b]
Pass: Cold: 0.387620ms GPU, 0.404718ms CPU, 0.12s total GPU, 0.15s total wall, 314x 
Pass: Batch: 0.384065ms GPU, 0.52s total GPU, 0.52s total wall, 1344x
Run:  [8/27] bench_poly15 [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.339589ms GPU, 0.356019ms CPU, 0.17s total GPU, 0.21s total wall, 510x 
Pass: Batch: 0.336309ms GPU, 0.51s total GPU, 0.51s total wall, 1527x
Run:  [9/27] bench_poly15 [Device=0 Method=TC_FP64_32lane]
Pass: Cold: 1.027942ms GPU, 1.047425ms CPU, 0.36s total GPU, 0.38s total wall, 346x 
Pass: Batch: 1.023909ms GPU, 0.52s total GPU, 0.52s total wall, 508x
Run:  [10/27] bench_stencil27 [Device=0 Method=Native_FP64_ZStream]
Pass: Cold: 1.642727ms GPU, 1.661959ms CPU, 0.58s total GPU, 0.61s total wall, 354x 
Pass: Batch: 1.639595ms GPU, 0.58s total GPU, 0.58s total wall, 354x
Run:  [11/27] bench_stencil27 [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.852244ms GPU, 1.870978ms CPU, 0.68s total GPU, 0.71s total wall, 368x 
Pass: Batch: 1.847827ms GPU, 0.68s total GPU, 0.68s total wall, 368x
Run:  [12/27] bench_stencil27 [Device=0 Method=BFP64_ZStream_58b]
Pass: Cold: 0.404244ms GPU, 0.420912ms CPU, 0.14s total GPU, 0.17s total wall, 348x 
Pass: Batch: 0.393348ms GPU, 0.50s total GPU, 0.50s total wall, 1272x
Run:  [13/27] bench_stencil27 [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 0.413929ms GPU, 0.431775ms CPU, 0.16s total GPU, 0.19s total wall, 386x 
Pass: Batch: 0.400974ms GPU, 0.52s total GPU, 0.52s total wall, 1304x
Run:  [14/27] bench_stencil27 [Device=0 Method=TC_FP64_ZStream]
Pass: Cold: 0.627207ms GPU, 0.644238ms CPU, 0.19s total GPU, 0.22s total wall, 308x 
Pass: Batch: 0.621916ms GPU, 0.51s total GPU, 0.51s total wall, 828x
Run:  [15/27] bench_nbody [Device=0 Method=Native_FP64_Tiled]
Pass: Cold: 16.778585ms GPU, 16.815403ms CPU, 7.75s total GPU, 7.81s total wall, 462x 
Pass: Batch: 16.775995ms GPU, 7.75s total GPU, 7.75s total wall, 462x
Run:  [16/27] bench_nbody [Device=0 Method=DF64_Opt_48b_Tiled]
Pass: Cold: 2.960999ms GPU, 2.980850ms CPU, 1.53s total GPU, 1.57s total wall, 516x 
Pass: Batch: 2.958552ms GPU, 1.53s total GPU, 1.53s total wall, 516x
Run:  [17/27] bench_nbody [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.798790ms GPU, 3.827404ms CPU, 1.45s total GPU, 1.49s total wall, 382x 
Pass: Batch: 3.795081ms GPU, 1.45s total GPU, 1.45s total wall, 382x
Run:  [18/27] bench_nbody [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 22.701332ms GPU, 22.740224ms CPU, 8.17s total GPU, 8.22s total wall, 360x 
Pass: Batch: 22.699105ms GPU, 8.17s total GPU, 8.17s total wall, 360x
Run:  [19/27] bench_nbody [Device=0 Method=BFP64_Cubic_58b]
Pass: Cold: 2.788077ms GPU, 2.808081ms CPU, 1.30s total GPU, 1.34s total wall, 466x 
Pass: Batch: 2.784946ms GPU, 1.30s total GPU, 1.30s total wall, 466x
Run:  [20/27] bench_nbody [Device=0 Method=BFP64_DualPipe]
Pass: Cold: 2.686333ms GPU, 2.706434ms CPU, 1.04s total GPU, 1.07s total wall, 386x 
Pass: Batch: 2.683376ms GPU, 1.04s total GPU, 1.04s total wall, 386x
Run:  [21/27] bench_fir64 [Device=0 Method=Native_FP64]
Pass: Cold: 3.817394ms GPU, 3.836394ms CPU, 1.21s total GPU, 1.23s total wall, 316x 
Pass: Batch: 3.815265ms GPU, 1.21s total GPU, 1.21s total wall, 316x
Run:  [22/27] bench_fir64 [Device=0 Method=TF72_Kouya26_72b]
Pass: Cold: 50.760582ms GPU, 50.808668ms CPU, 14.97s total GPU, 15.01s total wall, 295x 
Pass: Batch: 50.754684ms GPU, 14.97s total GPU, 14.97s total wall, 295x
Run:  [23/27] bench_fir64 [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 4.116094ms GPU, 4.137080ms CPU, 1.27s total GPU, 1.29s total wall, 308x 
Pass: Batch: 4.112723ms GPU, 1.27s total GPU, 1.27s total wall, 308x
Run:  [24/27] bench_fir64 [Device=0 Method=BFP64_58b]
Pass: Cold: 0.711742ms GPU, 0.729619ms CPU, 0.23s total GPU, 0.26s total wall, 326x 
Pass: Batch: 0.706517ms GPU, 0.52s total GPU, 0.52s total wall, 731x
Run:  [25/27] bench_fir64 [Device=0 Method=TC_FP64_MMA_S8]
Pass: Cold: 0.505645ms GPU, 0.526827ms CPU, 0.22s total GPU, 0.25s total wall, 426x 
Pass: Batch: 0.498409ms GPU, 0.51s total GPU, 0.51s total wall, 1026x
Run:  [26/27] bench_fir64 [Device=0 Method=Ozaki2_CRT_S8]
Pass: Cold: 0.518991ms GPU, 0.541386ms CPU, 0.16s total GPU, 0.18s total wall, 300x 
Pass: Batch: 0.529238ms GPU, 0.53s total GPU, 0.53s total wall, 1000x
Run:  [27/27] bench_fir64 [Device=0 Method=DualPipe_TC_Nat]
Pass: Cold: 0.494620ms GPU, 0.512623ms CPU, 0.39s total GPU, 0.44s total wall, 780x 
Pass: Batch: 0.489942ms GPU, 0.52s total GPU, 0.52s total wall, 1052x
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA GeForce RTX 5070 Ti

|        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|           Native_FP64 | 503316480 |    310x |   2.044 ms | 0.21% |   2.025 ms | 0.10% | 248.609G |    310x |   2.022 ms |
|      TF72_Kouya26_72b | 503316480 |    472x |   2.301 ms | 0.45% |   2.281 ms | 0.14% | 220.622G |    472x |   2.278 ms |
|          DF64_Opt_48b | 503316480 |    320x |   1.303 ms | 0.22% |   1.286 ms | 0.18% | 391.472G |    408x |   1.283 ms |
|      CCCL_fp32mp2_mid | 503316480 |    340x | 784.776 us | 2.80% | 766.868 us | 0.28% | 656.328G |    677x | 762.850 us |
|  CCCL_fp64emu_unp_mid | 503316480 |    354x |   2.213 ms | 0.19% |   2.194 ms | 0.11% | 229.402G |    354x |   2.191 ms |
| CCCL_fp64emu_unp_high | 503316480 |    354x |   6.312 ms | 0.82% |   6.284 ms | 0.03% |  80.095G |    354x |   6.281 ms |
|          BFP64_PS_58b | 503316480 |    314x | 404.718 us | 0.62% | 387.620 us | 0.25% |   1.298T |   1344x | 384.065 us |
|        BFP64_DualPipe | 503316480 |    510x | 356.019 us | 0.52% | 339.589 us | 0.27% |   1.482T |   1527x | 336.309 us |
|        TC_FP64_32lane | 503316480 |    346x |   1.047 ms | 4.19% |   1.028 ms | 0.21% | 489.635G |    508x |   1.024 ms |

## bench_stencil27

### [0] NVIDIA GeForce RTX 5070 Ti

|        Method        | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  |
|----------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|
|  Native_FP64_ZStream | 452984832 |    354x |   1.662 ms | 0.27% |   1.643 ms | 0.15% | 275.752G | 165.338 GB/s | 18.45% |    354x |   1.640 ms |
| CCCL_fp64emu_unp_mid | 452984832 |    368x |   1.871 ms | 0.25% |   1.852 ms | 0.14% | 244.560G | 146.636 GB/s | 16.36% |    368x |   1.848 ms |
|    BFP64_ZStream_58b | 452984832 |    348x | 420.912 us | 0.54% | 404.244 us | 0.28% |   1.121T | 671.886 GB/s | 74.98% |   1272x | 393.348 us |
|       BFP64_DualPipe | 452984832 |    386x | 431.775 us | 0.83% | 413.929 us | 0.39% |   1.094T | 656.165 GB/s | 73.23% |   1304x | 400.974 us |
|      TC_FP64_ZStream | 452984832 |    308x | 644.238 us | 0.40% | 627.207 us | 0.24% | 722.226G | 433.040 GB/s | 48.33% |    828x | 621.916 us |

## bench_nbody

### [0] NVIDIA GeForce RTX 5070 Ti

|        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise | Elem/s  | Samples | Batch GPU |
|----------------------|--------------|---------|-----------|-------|-----------|-------|---------|---------|-----------|
|    Native_FP64_Tiled |    268435456 |    462x | 16.815 ms | 0.08% | 16.779 ms | 0.05% | 15.999G |    462x | 16.776 ms |
|   DF64_Opt_48b_Tiled |    268435456 |    516x |  2.981 ms | 0.29% |  2.961 ms | 0.08% | 90.657G |    516x |  2.959 ms |
|     CCCL_fp32mp2_mid |    268435456 |    382x |  3.827 ms | 0.46% |  3.799 ms | 0.06% | 70.663G |    382x |  3.795 ms |
| CCCL_fp64emu_unp_mid |    268435456 |    360x | 22.740 ms | 0.06% | 22.701 ms | 0.04% | 11.825G |    360x | 22.699 ms |
|      BFP64_Cubic_58b |    268435456 |    466x |  2.808 ms | 0.14% |  2.788 ms | 0.10% | 96.280G |    466x |  2.785 ms |
|       BFP64_DualPipe |    268435456 |    386x |  2.706 ms | 0.17% |  2.686 ms | 0.11% | 99.926G |    386x |  2.683 ms |

## bench_fir64

### [0] NVIDIA GeForce RTX 5070 Ti

|        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  |
|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|
|          Native_FP64 | 1073741824 |    316x |   3.836 ms | 0.09% |   3.817 ms | 0.05% | 281.276G |  70.319 GB/s |  7.85% |    316x |   3.815 ms |
|     TF72_Kouya26_72b | 1073741824 |    295x |  50.809 ms | 0.06% |  50.761 ms | 0.04% |  21.153G |   5.288 GB/s |  0.59% |    295x |  50.755 ms |
| CCCL_fp64emu_unp_mid | 1073741824 |    308x |   4.137 ms | 0.21% |   4.116 ms | 0.05% | 260.864G |  65.216 GB/s |  7.28% |    308x |   4.113 ms |
|            BFP64_58b | 1073741824 |    326x | 729.619 us | 0.50% | 711.742 us | 0.25% |   1.509T | 377.153 GB/s | 42.09% |    731x | 706.517 us |
|       TC_FP64_MMA_S8 | 1073741824 |    426x | 526.827 us | 2.95% | 505.645 us | 0.27% |   2.124T | 530.879 GB/s | 59.25% |   1026x | 498.409 us |
|        Ozaki2_CRT_S8 | 1073741824 |    300x | 541.386 us | 6.10% | 518.991 us | 0.28% |   2.069T | 517.227 GB/s | 57.72% |   1000x | 529.238 us |
|      DualPipe_TC_Nat | 1073741824 |    780x | 512.623 us | 2.01% | 494.620 us | 0.26% |   2.171T | 542.712 GB/s | 60.57% |   1052x | 489.942 us |
