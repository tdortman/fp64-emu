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
Pass: Cold: 2.895048ms GPU, 2.918973ms CPU, 0.90s total GPU, 0.92s total wall, 312x 
Pass: Batch: 2.892951ms GPU, 0.90s total GPU, 0.90s total wall, 312x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 2.408483ms GPU, 2.432359ms CPU, 1.00s total GPU, 1.02s total wall, 416x 
Pass: Batch: 2.409465ms GPU, 1.00s total GPU, 1.00s total wall, 416x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 5.777028ms GPU, 5.800989ms CPU, 1.84s total GPU, 1.85s total wall, 318x 
Pass: Batch: 5.771280ms GPU, 1.84s total GPU, 1.84s total wall, 318x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 1.101384ms GPU, 1.125383ms CPU, 0.36s total GPU, 0.37s total wall, 326x 
Pass: Batch: 1.107103ms GPU, 0.53s total GPU, 0.53s total wall, 475x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 1.191097ms GPU, 1.214959ms CPU, 0.71s total GPU, 0.74s total wall, 598x 
Pass: Batch: 1.190318ms GPU, 0.71s total GPU, 0.71s total wall, 598x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 2.307479ms GPU, 2.331556ms CPU, 1.22s total GPU, 1.24s total wall, 528x 
Pass: Batch: 2.307312ms GPU, 1.22s total GPU, 1.22s total wall, 528x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 95.441369ms GPU, 96.243259ms CPU, 14.89s total GPU, 15.02s total wall, 156x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 174.122625ms GPU, 175.142084ms CPU, 14.97s total GPU, 15.07s total wall, 86x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 456.450572ms GPU, 456.483429ms CPU, 15.06s total GPU, 15.06s total wall, 33x 
Pass: Batch: 456.464755ms GPU, 15.06s total GPU, 15.06s total wall, 33x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Warn: Current measurement timed out (15.05s) before accumulating min_samples (8 < 10)
Pass: Cold: 1880.567276ms GPU, 1880.622676ms CPU, 15.04s total GPU, 15.05s total wall, 8x 
Warn: Current measurement timed out (15.04s) before accumulating min_samples (8 < 10)
Pass: Batch: 1880.280045ms GPU, 15.04s total GPU, 15.04s total wall, 8x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 240.228564ms GPU, 240.257391ms CPU, 15.13s total GPU, 15.14s total wall, 63x 
Pass: Batch: 240.227326ms GPU, 15.13s total GPU, 15.13s total wall, 63x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 88.712786ms GPU, 88.738893ms CPU, 14.99s total GPU, 15.00s total wall, 169x 
Pass: Batch: 88.709126ms GPU, 14.99s total GPU, 14.99s total wall, 169x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 868.494392ms GPU, 868.533462ms CPU, 15.63s total GPU, 15.63s total wall, 18x 
Pass: Batch: 868.466122ms GPU, 15.63s total GPU, 15.63s total wall, 18x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 270.698222ms GPU, 270.727554ms CPU, 15.16s total GPU, 15.16s total wall, 56x 
Pass: Batch: 270.718901ms GPU, 15.16s total GPU, 15.16s total wall, 56x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 4.371955ms GPU, 4.396024ms CPU, 1.39s total GPU, 1.40s total wall, 318x 
Pass: Batch: 4.368629ms GPU, 1.39s total GPU, 1.39s total wall, 318x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 4.374140ms GPU, 4.398063ms CPU, 1.41s total GPU, 1.42s total wall, 322x 
Pass: Batch: 4.370890ms GPU, 1.41s total GPU, 1.41s total wall, 322x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 4.629122ms GPU, 4.653192ms CPU, 1.79s total GPU, 1.80s total wall, 386x 
Pass: Batch: 4.625734ms GPU, 1.79s total GPU, 1.79s total wall, 386x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 7.806813ms GPU, 7.831041ms CPU, 3.14s total GPU, 3.16s total wall, 402x 
Pass: Batch: 7.809335ms GPU, 3.14s total GPU, 3.14s total wall, 402x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 7.810010ms GPU, 7.834356ms CPU, 3.17s total GPU, 3.19s total wall, 406x 
Pass: Batch: 7.812616ms GPU, 3.17s total GPU, 3.17s total wall, 406x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 7.868384ms GPU, 7.892462ms CPU, 4.03s total GPU, 4.05s total wall, 512x 
Pass: Batch: 7.875264ms GPU, 4.03s total GPU, 4.03s total wall, 512x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA A40

|  Op   |    Ops    | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU |
|-------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|
|   add | 293601280 |    312x | 2.919 ms | 0.03% | 2.895 ms | 0.02% | 101.415G |    312x |  2.893 ms |
|   mul | 293601280 |    416x | 2.432 ms | 0.10% | 2.408 ms | 0.10% | 121.903G |    416x |  2.409 ms |
|   fma | 293601280 |    318x | 5.801 ms | 0.22% | 5.777 ms | 0.22% |  50.822G |    318x |  5.771 ms |
|   div |  73400320 |    326x | 1.125 ms | 0.51% | 1.101 ms | 0.52% |  66.644G |    475x |  1.107 ms |
|  sqrt |  73400320 |    598x | 1.215 ms | 0.56% | 1.191 ms | 0.57% |  61.624G |    598x |  1.190 ms |
| rsqrt |  73400320 |    528x | 2.332 ms | 0.28% | 2.307 ms | 0.29% |  31.810G |    528x |  2.307 ms |

## bench_cccl_lib_minimd

### [0] NVIDIA A40

| Workload | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|------------|-------|------------|-------|-------------|-----------|
|   LJ_32k |    156x |  96.243 ms | 0.04% |  95.441 ms | 0.04% | 32000/32000 |       yes |
|  EAM_32k |     86x | 175.142 ms | 0.25% | 174.123 ms | 0.25% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA A40

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|--------|---------|------------|-----------|
|     B | 2147483648 |     33x | 456.483 ms | 0.03% | 456.451 ms | 0.03% | 4.705G |     33x | 456.465 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA A40

| Samples | CPU Time | Noise | GPU Time | Noise | Samples | Batch GPU | Bit-Exact |
|---------|----------|-------|----------|-------|---------|-----------|-----------|
|      8x |  1.881 s | 0.02% |  1.881 s | 0.02% |      8x |   1.880 s |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA A40

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |     63x | 240.257 ms | 0.01% | 240.229 ms | 0.01% |     63x | 240.227 ms | 16384/16384 |       yes |
| Robertson | 16384 |    169x |  88.739 ms | 0.01% |  88.713 ms | 0.01% |    169x |  88.709 ms | 16384/16384 |       yes |
|        E5 | 65536 |     18x | 868.533 ms | 0.04% | 868.494 ms | 0.04% |     18x | 868.466 ms | 65536/65536 |       yes |
| Robertson | 65536 |     56x | 270.728 ms | 0.06% | 270.698 ms | 0.06% |     56x | 270.719 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA A40

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    318x | 4.396 ms | 0.02% | 4.372 ms | 0.02% | 239.841M |    318x |  4.369 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    322x | 4.398 ms | 0.02% | 4.374 ms | 0.01% | 239.722M |    322x |  4.371 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    386x | 4.653 ms | 0.02% | 4.629 ms | 0.01% | 226.517M |    386x |  4.626 ms |           0 |    PASS |
|            Random |   call |   1048576 |    402x | 7.831 ms | 0.29% | 7.807 ms | 0.29% | 134.316M |    402x |  7.809 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    406x | 7.834 ms | 0.27% | 7.810 ms | 0.27% | 134.261M |    406x |  7.813 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    512x | 7.892 ms | 0.27% | 7.868 ms | 0.27% | 133.264M |    512x |  7.875 ms |           0 |    PASS |
