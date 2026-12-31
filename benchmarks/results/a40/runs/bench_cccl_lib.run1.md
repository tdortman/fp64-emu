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
Run:  [1/20] bench_cccl_lib_ops [Device=0 Op=add]
Pass: Cold: 2.896230ms GPU, 2.919996ms CPU, 0.77s total GPU, 0.78s total wall, 266x 
Pass: Batch: 2.892958ms GPU, 0.77s total GPU, 0.77s total wall, 266x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 2.408144ms GPU, 2.431969ms CPU, 0.79s total GPU, 0.81s total wall, 330x 
Pass: Batch: 2.405987ms GPU, 0.79s total GPU, 0.79s total wall, 330x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 5.773367ms GPU, 5.797576ms CPU, 1.73s total GPU, 1.75s total wall, 300x 
Pass: Batch: 5.771243ms GPU, 1.73s total GPU, 1.73s total wall, 300x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 1.092626ms GPU, 1.116474ms CPU, 0.37s total GPU, 0.38s total wall, 338x 
Pass: Batch: 1.102822ms GPU, 0.53s total GPU, 0.53s total wall, 479x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 1.197703ms GPU, 1.221826ms CPU, 0.22s total GPU, 0.23s total wall, 182x 
Pass: Batch: 1.185708ms GPU, 0.52s total GPU, 0.52s total wall, 438x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 2.303147ms GPU, 2.327149ms CPU, 1.31s total GPU, 1.34s total wall, 570x 
Pass: Batch: 2.309039ms GPU, 1.32s total GPU, 1.34s total wall, 570x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 95.427552ms GPU, 96.231131ms CPU, 14.89s total GPU, 15.02s total wall, 156x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 173.907670ms GPU, 175.146742ms CPU, 14.96s total GPU, 15.07s total wall, 86x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 456.277395ms GPU, 456.309645ms CPU, 15.06s total GPU, 15.06s total wall, 33x 
Pass: Batch: 456.341267ms GPU, 15.06s total GPU, 15.06s total wall, 33x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Warn: Current measurement timed out (15.04s) before accumulating min_samples (8 < 10)
Pass: Cold: 1880.438263ms GPU, 1880.494210ms CPU, 15.04s total GPU, 15.04s total wall, 8x 
Warn: Current measurement timed out (15.04s) before accumulating min_samples (8 < 10)
Pass: Batch: 1880.029343ms GPU, 15.04s total GPU, 15.04s total wall, 8x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 240.226207ms GPU, 240.254899ms CPU, 15.13s total GPU, 15.14s total wall, 63x 
Pass: Batch: 240.230061ms GPU, 15.13s total GPU, 15.13s total wall, 63x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 88.711689ms GPU, 88.737760ms CPU, 14.99s total GPU, 15.00s total wall, 169x 
Pass: Batch: 88.709438ms GPU, 14.99s total GPU, 14.99s total wall, 169x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 868.557709ms GPU, 868.596193ms CPU, 15.63s total GPU, 15.64s total wall, 18x 
Pass: Batch: 868.555091ms GPU, 15.63s total GPU, 15.63s total wall, 18x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 270.736804ms GPU, 270.765746ms CPU, 15.16s total GPU, 15.16s total wall, 56x 
Pass: Batch: 270.752947ms GPU, 15.16s total GPU, 15.16s total wall, 56x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 4.371884ms GPU, 4.395955ms CPU, 1.86s total GPU, 1.88s total wall, 426x 
Pass: Batch: 4.368653ms GPU, 1.86s total GPU, 1.86s total wall, 426x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 4.374123ms GPU, 4.398091ms CPU, 1.46s total GPU, 1.47s total wall, 334x 
Pass: Batch: 4.370831ms GPU, 1.46s total GPU, 1.46s total wall, 334x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 4.629065ms GPU, 4.653181ms CPU, 2.09s total GPU, 2.11s total wall, 452x 
Pass: Batch: 4.625666ms GPU, 2.09s total GPU, 2.09s total wall, 452x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 7.809182ms GPU, 7.833328ms CPU, 3.19s total GPU, 3.20s total wall, 408x 
Pass: Batch: 7.811416ms GPU, 3.19s total GPU, 3.19s total wall, 408x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 7.812772ms GPU, 7.837073ms CPU, 3.70s total GPU, 3.72s total wall, 474x 
Pass: Batch: 7.817743ms GPU, 3.71s total GPU, 3.71s total wall, 474x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 7.870534ms GPU, 7.894771ms CPU, 3.90s total GPU, 3.93s total wall, 496x 
Pass: Batch: 7.875989ms GPU, 3.91s total GPU, 3.91s total wall, 496x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA A40

|  Op   |    Ops    | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU |
|-------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|
|   add | 293601280 |    266x | 2.920 ms | 0.14% | 2.896 ms | 0.14% | 101.374G |    266x |  2.893 ms |
|   mul | 293601280 |    330x | 2.432 ms | 0.03% | 2.408 ms | 0.03% | 121.920G |    330x |  2.406 ms |
|   fma | 293601280 |    300x | 5.798 ms | 0.02% | 5.773 ms | 0.01% |  50.854G |    300x |  5.771 ms |
|   div |  73400320 |    338x | 1.116 ms | 0.27% | 1.093 ms | 0.28% |  67.178G |    479x |  1.103 ms |
|  sqrt |  73400320 |    182x | 1.222 ms | 0.37% | 1.198 ms | 0.36% |  61.284G |    438x |  1.186 ms |
| rsqrt |  73400320 |    570x | 2.327 ms | 0.63% | 2.303 ms | 0.64% |  31.870G |    570x |  2.309 ms |

## bench_cccl_lib_minimd

### [0] NVIDIA A40

| Workload | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|------------|-------|------------|-------|-------------|-----------|
|   LJ_32k |    156x |  96.231 ms | 0.14% |  95.428 ms | 0.14% | 32000/32000 |       yes |
|  EAM_32k |     86x | 175.147 ms | 1.11% | 173.908 ms | 0.02% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA A40

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|--------|---------|------------|-----------|
|     B | 2147483648 |     33x | 456.310 ms | 0.04% | 456.277 ms | 0.04% | 4.707G |     33x | 456.341 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA A40

| Samples | CPU Time | Noise | GPU Time | Noise | Samples | Batch GPU | Bit-Exact |
|---------|----------|-------|----------|-------|---------|-----------|-----------|
|      8x |  1.880 s | 0.02% |  1.880 s | 0.02% |      8x |   1.880 s |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA A40

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |     63x | 240.255 ms | 0.01% | 240.226 ms | 0.01% |     63x | 240.230 ms | 16384/16384 |       yes |
| Robertson | 16384 |    169x |  88.738 ms | 0.01% |  88.712 ms | 0.01% |    169x |  88.709 ms | 16384/16384 |       yes |
|        E5 | 65536 |     18x | 868.596 ms | 0.06% | 868.558 ms | 0.06% |     18x | 868.555 ms | 65536/65536 |       yes |
| Robertson | 65536 |     56x | 270.766 ms | 0.07% | 270.737 ms | 0.07% |     56x | 270.753 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA A40

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    426x | 4.396 ms | 0.02% | 4.372 ms | 0.01% | 239.845M |    426x |  4.369 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    334x | 4.398 ms | 0.02% | 4.374 ms | 0.01% | 239.723M |    334x |  4.371 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    452x | 4.653 ms | 0.02% | 4.629 ms | 0.01% | 226.520M |    452x |  4.626 ms |           0 |    PASS |
|            Random |   call |   1048576 |    408x | 7.833 ms | 0.24% | 7.809 ms | 0.24% | 134.275M |    408x |  7.811 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    474x | 7.837 ms | 0.24% | 7.813 ms | 0.24% | 134.213M |    474x |  7.818 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    496x | 7.895 ms | 0.28% | 7.871 ms | 0.28% | 133.228M |    496x |  7.876 ms |           0 |    PASS |
