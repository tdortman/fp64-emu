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
Pass: Cold: 2.895462ms GPU, 2.919550ms CPU, 0.67s total GPU, 0.68s total wall, 232x 
Pass: Batch: 2.892986ms GPU, 0.67s total GPU, 0.67s total wall, 232x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 2.408521ms GPU, 2.432578ms CPU, 0.80s total GPU, 0.81s total wall, 332x 
Pass: Batch: 2.413312ms GPU, 0.80s total GPU, 0.80s total wall, 332x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 5.773376ms GPU, 5.797774ms CPU, 1.76s total GPU, 1.77s total wall, 304x 
Pass: Batch: 5.771277ms GPU, 1.75s total GPU, 1.75s total wall, 304x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 1.102477ms GPU, 1.126556ms CPU, 0.37s total GPU, 0.38s total wall, 334x 
Pass: Batch: 1.107554ms GPU, 0.53s total GPU, 0.53s total wall, 475x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 1.191235ms GPU, 1.215062ms CPU, 0.66s total GPU, 0.68s total wall, 554x 
Pass: Batch: 1.190461ms GPU, 0.66s total GPU, 0.66s total wall, 554x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 2.308273ms GPU, 2.332372ms CPU, 0.72s total GPU, 0.73s total wall, 312x 
Pass: Batch: 2.307833ms GPU, 0.72s total GPU, 0.72s total wall, 312x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 95.446299ms GPU, 96.253444ms CPU, 14.89s total GPU, 15.02s total wall, 156x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 174.263963ms GPU, 175.292235ms CPU, 14.99s total GPU, 15.08s total wall, 86x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 456.514373ms GPU, 456.548323ms CPU, 15.06s total GPU, 15.07s total wall, 33x 
Pass: Batch: 456.557673ms GPU, 15.07s total GPU, 15.07s total wall, 33x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Warn: Current measurement timed out (15.05s) before accumulating min_samples (8 < 10)
Pass: Cold: 1880.921600ms GPU, 1880.979889ms CPU, 15.05s total GPU, 15.05s total wall, 8x 
Warn: Current measurement timed out (15.04s) before accumulating min_samples (8 < 10)
Pass: Batch: 1880.356750ms GPU, 15.04s total GPU, 15.04s total wall, 8x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 240.230774ms GPU, 240.260642ms CPU, 15.13s total GPU, 15.14s total wall, 63x 
Pass: Batch: 240.228779ms GPU, 15.13s total GPU, 15.13s total wall, 63x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 88.712301ms GPU, 88.739034ms CPU, 14.99s total GPU, 15.00s total wall, 169x 
Pass: Batch: 88.709862ms GPU, 14.99s total GPU, 14.99s total wall, 169x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 868.599698ms GPU, 868.640604ms CPU, 15.63s total GPU, 15.64s total wall, 18x 
Pass: Batch: 868.440077ms GPU, 15.63s total GPU, 15.63s total wall, 18x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 270.704093ms GPU, 270.734582ms CPU, 15.16s total GPU, 15.16s total wall, 56x 
Pass: Batch: 270.708404ms GPU, 15.16s total GPU, 15.16s total wall, 56x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 4.371961ms GPU, 4.396302ms CPU, 1.33s total GPU, 1.34s total wall, 304x 
Pass: Batch: 4.368701ms GPU, 1.33s total GPU, 1.33s total wall, 304x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 4.374192ms GPU, 4.398411ms CPU, 1.32s total GPU, 1.33s total wall, 302x 
Pass: Batch: 4.370913ms GPU, 1.32s total GPU, 1.32s total wall, 302x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 4.629140ms GPU, 4.653384ms CPU, 2.40s total GPU, 2.42s total wall, 518x 
Pass: Batch: 4.625734ms GPU, 2.40s total GPU, 2.40s total wall, 518x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 7.809092ms GPU, 7.833549ms CPU, 3.75s total GPU, 3.77s total wall, 480x 
Pass: Batch: 7.813681ms GPU, 3.75s total GPU, 3.75s total wall, 480x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 7.813102ms GPU, 7.837681ms CPU, 3.52s total GPU, 3.54s total wall, 450x 
Pass: Batch: 7.815682ms GPU, 3.52s total GPU, 3.52s total wall, 450x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 7.875284ms GPU, 7.899808ms CPU, 3.47s total GPU, 3.48s total wall, 440x 
Pass: Batch: 7.879282ms GPU, 3.47s total GPU, 3.47s total wall, 440x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA A40

|  Op   |    Ops    | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU |
|-------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|
|   add | 293601280 |    232x | 2.920 ms | 0.06% | 2.895 ms | 0.04% | 101.400G |    232x |  2.893 ms |
|   mul | 293601280 |    332x | 2.433 ms | 0.11% | 2.409 ms | 0.11% | 121.901G |    332x |  2.413 ms |
|   fma | 293601280 |    304x | 5.798 ms | 0.02% | 5.773 ms | 0.01% |  50.854G |    304x |  5.771 ms |
|   div |  73400320 |    334x | 1.127 ms | 0.47% | 1.102 ms | 0.48% |  66.578G |    475x |  1.108 ms |
|  sqrt |  73400320 |    554x | 1.215 ms | 0.54% | 1.191 ms | 0.54% |  61.617G |    554x |  1.190 ms |
| rsqrt |  73400320 |    312x | 2.332 ms | 0.19% | 2.308 ms | 0.19% |  31.799G |    312x |  2.308 ms |

## bench_cccl_lib_minimd

### [0] NVIDIA A40

| Workload | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|------------|-------|------------|-------|-------------|-----------|
|   LJ_32k |    156x |  96.253 ms | 0.04% |  95.446 ms | 0.03% | 32000/32000 |       yes |
|  EAM_32k |     86x | 175.292 ms | 0.29% | 174.264 ms | 0.29% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA A40

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|--------|---------|------------|-----------|
|     B | 2147483648 |     33x | 456.548 ms | 0.02% | 456.514 ms | 0.02% | 4.704G |     33x | 456.558 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA A40

| Samples | CPU Time | Noise | GPU Time | Noise | Samples | Batch GPU | Bit-Exact |
|---------|----------|-------|----------|-------|---------|-----------|-----------|
|      8x |  1.881 s | 0.01% |  1.881 s | 0.01% |      8x |   1.880 s |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA A40

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |     63x | 240.261 ms | 0.01% | 240.231 ms | 0.01% |     63x | 240.229 ms | 16384/16384 |       yes |
| Robertson | 16384 |    169x |  88.739 ms | 0.01% |  88.712 ms | 0.01% |    169x |  88.710 ms | 16384/16384 |       yes |
|        E5 | 65536 |     18x | 868.641 ms | 0.04% | 868.600 ms | 0.04% |     18x | 868.440 ms | 65536/65536 |       yes |
| Robertson | 65536 |     56x | 270.735 ms | 0.07% | 270.704 ms | 0.07% |     56x | 270.708 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA A40

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    304x | 4.396 ms | 0.02% | 4.372 ms | 0.01% | 239.841M |    304x |  4.369 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    302x | 4.398 ms | 0.02% | 4.374 ms | 0.01% | 239.719M |    302x |  4.371 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    518x | 4.653 ms | 0.02% | 4.629 ms | 0.01% | 226.516M |    518x |  4.626 ms |           0 |    PASS |
|            Random |   call |   1048576 |    480x | 7.834 ms | 0.29% | 7.809 ms | 0.29% | 134.276M |    480x |  7.814 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    450x | 7.838 ms | 0.27% | 7.813 ms | 0.27% | 134.207M |    450x |  7.816 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    440x | 7.900 ms | 0.26% | 7.875 ms | 0.26% | 133.148M |    440x |  7.879 ms |           0 |    PASS |
