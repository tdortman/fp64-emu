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
Run:  [1/18] bench_cccl_lib_ops [Device=0 Op=add]
Pass: Cold: 1.913610ms GPU, 1.934909ms CPU, 0.60s total GPU, 0.63s total wall, 316x 
Pass: Batch: 1.910272ms GPU, 0.60s total GPU, 0.60s total wall, 316x
Run:  [2/18] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 1.993767ms GPU, 2.014961ms CPU, 0.73s total GPU, 0.76s total wall, 366x 
Pass: Batch: 1.990787ms GPU, 0.73s total GPU, 0.73s total wall, 366x
Run:  [3/18] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 4.413326ms GPU, 4.436020ms CPU, 1.80s total GPU, 1.84s total wall, 408x 
Pass: Batch: 4.409904ms GPU, 1.80s total GPU, 1.80s total wall, 408x
Run:  [4/18] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.954266ms GPU, 0.973266ms CPU, 0.36s total GPU, 0.40s total wall, 382x 
Pass: Batch: 0.951288ms GPU, 0.52s total GPU, 0.52s total wall, 546x
Run:  [5/18] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.884656ms GPU, 0.904487ms CPU, 0.30s total GPU, 0.33s total wall, 338x 
Pass: Batch: 0.881695ms GPU, 0.52s total GPU, 0.52s total wall, 592x
Run:  [6/18] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 1.837442ms GPU, 1.855984ms CPU, 0.62s total GPU, 0.65s total wall, 340x 
Pass: Batch: 1.834291ms GPU, 0.62s total GPU, 0.62s total wall, 340x
Run:  [7/18] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 98.259220ms GPU, 99.039214ms CPU, 14.94s total GPU, 15.07s total wall, 152x 
Run:  [8/18] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 206.355708ms GPU, 207.334034ms CPU, 15.06s total GPU, 15.15s total wall, 73x 
Run:  [9/18] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 357.210673ms GPU, 357.259673ms CPU, 15.00s total GPU, 15.01s total wall, 42x 
Pass: Batch: 357.214480ms GPU, 15.00s total GPU, 15.00s total wall, 42x
Run:  [10/18] bench_cccl_lib_chaotic_ode [Device=0]
Warn: Current measurement timed out (16.03s) before accumulating min_samples (9 < 10)
Pass: Cold: 1780.790826ms GPU, 1780.839968ms CPU, 16.03s total GPU, 16.03s total wall, 9x 
Warn: Current measurement timed out (16.02s) before accumulating min_samples (9 < 10)
Pass: Batch: 1780.409437ms GPU, 16.02s total GPU, 16.02s total wall, 9x
Run:  [11/18] bench_cccl_lib_stiff_ode [Device=0 Problem=E5]
Pass: Cold: 170.444416ms GPU, 170.492508ms CPU, 15.00s total GPU, 15.01s total wall, 88x 
Pass: Batch: 170.406406ms GPU, 15.00s total GPU, 15.00s total wall, 88x
Run:  [12/18] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson]
Pass: Cold: 62.493287ms GPU, 62.542481ms CPU, 15.00s total GPU, 15.03s total wall, 240x 
Pass: Batch: 62.487072ms GPU, 15.00s total GPU, 15.00s total wall, 240x
Run:  [13/18] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 3.048601ms GPU, 3.070684ms CPU, 1.10s total GPU, 1.12s total wall, 360x 
Pass: Batch: 3.044295ms GPU, 1.10s total GPU, 1.10s total wall, 360x
Run:  [14/18] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 3.050658ms GPU, 3.070924ms CPU, 0.96s total GPU, 0.98s total wall, 314x 
Pass: Batch: 3.046720ms GPU, 0.96s total GPU, 0.96s total wall, 314x
Run:  [15/18] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 3.251476ms GPU, 3.270773ms CPU, 1.33s total GPU, 1.35s total wall, 408x 
Pass: Batch: 3.247475ms GPU, 1.32s total GPU, 1.33s total wall, 408x
Run:  [16/18] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 3.624523ms GPU, 3.645839ms CPU, 1.18s total GPU, 1.21s total wall, 326x 
Pass: Batch: 3.614993ms GPU, 1.18s total GPU, 1.18s total wall, 326x
Run:  [17/18] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 3.624401ms GPU, 3.643456ms CPU, 1.33s total GPU, 1.35s total wall, 366x 
Pass: Batch: 3.615752ms GPU, 1.32s total GPU, 1.32s total wall, 366x
Run:  [18/18] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 3.632677ms GPU, 3.654045ms CPU, 1.71s total GPU, 1.75s total wall, 472x 
Pass: Batch: 3.622945ms GPU, 1.71s total GPU, 1.71s total wall, 472x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA GeForce RTX 5070 Ti

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    316x |   1.935 ms | 0.41% |   1.914 ms | 0.15% | 153.428G |    316x |   1.910 ms |
|   mul | 293601280 |    366x |   2.015 ms | 0.32% |   1.994 ms | 0.14% | 147.260G |    366x |   1.991 ms |
|   fma | 293601280 |    408x |   4.436 ms | 0.37% |   4.413 ms | 0.20% |  66.526G |    408x |   4.410 ms |
|   div |  73400320 |    382x | 973.266 us | 0.54% | 954.266 us | 0.19% |  76.918G |    546x | 951.288 us |
|  sqrt |  73400320 |    338x | 904.487 us | 1.30% | 884.656 us | 0.20% |  82.970G |    592x | 881.695 us |
| rsqrt |  73400320 |    340x |   1.856 ms | 0.35% |   1.837 ms | 0.15% |  39.947G |    340x |   1.834 ms |

## bench_cccl_lib_minimd

### [0] NVIDIA GeForce RTX 5070 Ti

| Workload | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|------------|-------|------------|-------|-------------|-----------|
|   LJ_32k |    152x |  99.039 ms | 0.08% |  98.259 ms | 0.03% | 32000/32000 |       yes |
|  EAM_32k |     73x | 207.334 ms | 0.04% | 206.356 ms | 0.02% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA GeForce RTX 5070 Ti

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|--------|---------|------------|-----------|
|     B | 2147483648 |     42x | 357.260 ms | 0.02% | 357.211 ms | 0.02% | 6.012G |     42x | 357.214 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA GeForce RTX 5070 Ti

| Samples | CPU Time | Noise | GPU Time | Noise | Samples | Batch GPU | Bit-Exact |
|---------|----------|-------|----------|-------|---------|-----------|-----------|
|      9x |  1.781 s | 0.01% |  1.781 s | 0.01% |      9x |   1.780 s |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA GeForce RTX 5070 Ti

|  Problem  | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 |     88x | 170.493 ms | 0.03% | 170.444 ms | 0.03% |     88x | 170.406 ms | 16384/16384 |       yes |
| Robertson |    240x |  62.542 ms | 0.08% |  62.493 ms | 0.06% |    240x |  62.487 ms | 16384/16384 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA GeForce RTX 5070 Ti

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    360x | 3.071 ms | 0.23% | 3.049 ms | 0.08% | 343.953M |    360x |  3.044 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    314x | 3.071 ms | 0.14% | 3.051 ms | 0.08% | 343.721M |    314x |  3.047 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    408x | 3.271 ms | 0.12% | 3.251 ms | 0.06% | 322.492M |    408x |  3.247 ms |           0 |    PASS |
|            Random |   call |   1048576 |    326x | 3.646 ms | 0.28% | 3.625 ms | 0.21% | 289.300M |    326x |  3.615 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    366x | 3.643 ms | 0.26% | 3.624 ms | 0.21% | 289.310M |    366x |  3.616 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    472x | 3.654 ms | 0.26% | 3.633 ms | 0.21% | 288.651M |    472x |  3.623 ms |           0 |    PASS |
