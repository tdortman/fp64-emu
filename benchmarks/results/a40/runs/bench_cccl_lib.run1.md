# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45219 MiB Free / 45490 MiB Total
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
Pass: Cold: 2.910849ms GPU, 2.939016ms CPU, 3.00s total GPU, 3.05s total wall, 1030x 
Pass: Batch: 2.925160ms GPU, 3.01s total GPU, 3.01s total wall, 1030x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 2.457066ms GPU, 2.485162ms CPU, 1.56s total GPU, 1.59s total wall, 634x 
Pass: Batch: 2.464535ms GPU, 1.56s total GPU, 1.56s total wall, 634x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 5.875464ms GPU, 5.903903ms CPU, 2.08s total GPU, 2.10s total wall, 354x 
Pass: Batch: 5.871608ms GPU, 2.08s total GPU, 2.08s total wall, 354x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 1.130868ms GPU, 1.158741ms CPU, 0.43s total GPU, 0.45s total wall, 380x 
Pass: Batch: 1.137352ms GPU, 0.52s total GPU, 0.52s total wall, 459x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 1.213526ms GPU, 1.242068ms CPU, 0.71s total GPU, 0.74s total wall, 582x 
Pass: Batch: 1.216387ms GPU, 0.71s total GPU, 0.71s total wall, 582x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 2.366886ms GPU, 2.395775ms CPU, 1.83s total GPU, 1.87s total wall, 774x 
Pass: Batch: 2.369392ms GPU, 1.83s total GPU, 1.83s total wall, 774x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 97.677495ms GPU, 98.615353ms CPU, 14.94s total GPU, 15.10s total wall, 153x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 178.430268ms GPU, 179.620466ms CPU, 14.99s total GPU, 15.09s total wall, 84x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 467.349282ms GPU, 467.404820ms CPU, 15.42s total GPU, 15.43s total wall, 33x 
Pass: Batch: 467.542713ms GPU, 15.43s total GPU, 15.43s total wall, 33x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Warn: Current measurement timed out (15.31s) before accumulating min_samples (8 < 10)
Pass: Cold: 1914.047653ms GPU, 1914.176710ms CPU, 15.31s total GPU, 15.31s total wall, 8x 
Warn: Current measurement timed out (15.31s) before accumulating min_samples (8 < 10)
Pass: Batch: 1914.204468ms GPU, 15.31s total GPU, 15.31s total wall, 8x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 240.234549ms GPU, 240.279564ms CPU, 15.13s total GPU, 15.14s total wall, 63x 
Pass: Batch: 240.235769ms GPU, 15.13s total GPU, 15.14s total wall, 63x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 88.720444ms GPU, 88.755323ms CPU, 14.99s total GPU, 15.00s total wall, 169x 
Pass: Batch: 88.717093ms GPU, 14.99s total GPU, 14.99s total wall, 169x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 868.371823ms GPU, 868.459673ms CPU, 15.63s total GPU, 15.63s total wall, 18x 
Pass: Batch: 868.442793ms GPU, 15.63s total GPU, 15.63s total wall, 18x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 273.684490ms GPU, 273.729859ms CPU, 15.05s total GPU, 15.06s total wall, 55x 
Pass: Batch: 274.467512ms GPU, 15.10s total GPU, 15.10s total wall, 55x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 4.440911ms GPU, 4.470365ms CPU, 4.08s total GPU, 4.12s total wall, 918x 
Pass: Batch: 4.444790ms GPU, 4.08s total GPU, 4.08s total wall, 918x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 4.447526ms GPU, 4.476946ms CPU, 3.18s total GPU, 3.21s total wall, 714x 
Pass: Batch: 4.452542ms GPU, 3.18s total GPU, 3.18s total wall, 714x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 4.657756ms GPU, 4.687000ms CPU, 3.41s total GPU, 3.45s total wall, 732x 
Pass: Batch: 4.656717ms GPU, 3.41s total GPU, 3.41s total wall, 732x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 7.903533ms GPU, 7.933710ms CPU, 9.82s total GPU, 9.89s total wall, 1242x 
Pass: Batch: 7.905869ms GPU, 9.82s total GPU, 9.82s total wall, 1242x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 7.906932ms GPU, 7.937938ms CPU, 10.28s total GPU, 10.35s total wall, 1300x 
Pass: Batch: 7.910293ms GPU, 10.28s total GPU, 10.28s total wall, 1300x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 7.960393ms GPU, 7.990031ms CPU, 10.11s total GPU, 10.18s total wall, 1270x 
Pass: Batch: 7.962838ms GPU, 10.11s total GPU, 10.11s total wall, 1270x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA A40

|  Op   |    Ops    | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU |
|-------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|
|   add | 293601280 |   1030x | 2.939 ms | 0.51% | 2.911 ms | 0.50% | 100.864G |   1030x |  2.925 ms |
|   mul | 293601280 |    634x | 2.485 ms | 0.61% | 2.457 ms | 0.61% | 119.493G |    634x |  2.465 ms |
|   fma | 293601280 |    354x | 5.904 ms | 0.09% | 5.875 ms | 0.08% |  49.971G |    354x |  5.872 ms |
|   div |  73400320 |    380x | 1.159 ms | 0.71% | 1.131 ms | 0.70% |  64.906G |    459x |  1.137 ms |
|  sqrt |  73400320 |    582x | 1.242 ms | 0.76% | 1.214 ms | 0.74% |  60.485G |    582x |  1.216 ms |
| rsqrt |  73400320 |    774x | 2.396 ms | 0.47% | 2.367 ms | 0.45% |  31.011G |    774x |  2.369 ms |

## bench_cccl_lib_minimd

### [0] NVIDIA A40

| Workload | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|------------|-------|------------|-------|-------------|-----------|
|   LJ_32k |    153x |  98.615 ms | 0.34% |  97.677 ms | 0.34% | 32000/32000 |       yes |
|  EAM_32k |     84x | 179.620 ms | 0.17% | 178.430 ms | 0.17% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA A40

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|--------|---------|------------|-----------|
|     B | 2147483648 |     33x | 467.405 ms | 0.09% | 467.349 ms | 0.09% | 4.595G |     33x | 467.543 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA A40

| Samples | CPU Time | Noise | GPU Time | Noise | Samples | Batch GPU | Bit-Exact |
|---------|----------|-------|----------|-------|---------|-----------|-----------|
|      8x |  1.914 s | 0.02% |  1.914 s | 0.02% |      8x |   1.914 s |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA A40

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |     63x | 240.280 ms | 0.01% | 240.235 ms | 0.01% |     63x | 240.236 ms | 16384/16384 |       yes |
| Robertson | 16384 |    169x |  88.755 ms | 0.01% |  88.720 ms | 0.01% |    169x |  88.717 ms | 16384/16384 |       yes |
|        E5 | 65536 |     18x | 868.460 ms | 0.04% | 868.372 ms | 0.04% |     18x | 868.443 ms | 65536/65536 |       yes |
| Robertson | 65536 |     55x | 273.730 ms | 0.21% | 273.684 ms | 0.21% |     55x | 274.468 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA A40

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    918x | 4.470 ms | 0.76% | 4.441 ms | 0.76% | 236.117M |    918x |  4.445 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    714x | 4.477 ms | 0.80% | 4.448 ms | 0.80% | 235.766M |    714x |  4.453 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    732x | 4.687 ms | 0.66% | 4.658 ms | 0.66% | 225.125M |    732x |  4.657 ms |           0 |    PASS |
|            Random |   call |   1048576 |   1242x | 7.934 ms | 0.25% | 7.904 ms | 0.23% | 132.672M |   1242x |  7.906 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |   1300x | 7.938 ms | 0.33% | 7.907 ms | 0.28% | 132.615M |   1300x |  7.910 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |   1270x | 7.990 ms | 0.26% | 7.960 ms | 0.25% | 131.724M |   1270x |  7.963 ms |           0 |    PASS |
