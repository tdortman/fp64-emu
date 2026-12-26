# Devices

## [0] `NVIDIA GeForce RTX 5090`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 170
* SM Default Clock Rate: 2422 MHz
* Global Memory: 31663 MiB Free / 32171 MiB Total
* Global Memory Bus Peak: 1792 GB/sec (512-bit DDR @14001MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 98304 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/20] bench_cccl_lib_ops [Device=0 Op=add]
Pass: Cold: 0.728749ms GPU, 0.742404ms CPU, 0.26s total GPU, 0.29s total wall, 356x 
Pass: Batch: 0.730793ms GPU, 0.52s total GPU, 0.52s total wall, 710x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 0.757317ms GPU, 0.771281ms CPU, 0.34s total GPU, 0.37s total wall, 444x 
Pass: Batch: 0.758712ms GPU, 0.52s total GPU, 0.52s total wall, 686x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 1.686151ms GPU, 1.700076ms CPU, 0.60s total GPU, 0.63s total wall, 358x 
Pass: Batch: 1.688982ms GPU, 0.60s total GPU, 0.60s total wall, 358x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.374048ms GPU, 0.387987ms CPU, 0.20s total GPU, 0.24s total wall, 526x 
Pass: Batch: 0.371442ms GPU, 0.52s total GPU, 0.52s total wall, 1397x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.344242ms GPU, 0.358262ms CPU, 0.02s total GPU, 0.02s total wall, 46x 
Pass: Batch: 0.340926ms GPU, 0.52s total GPU, 0.52s total wall, 1511x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.716800ms GPU, 0.730725ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.715635ms GPU, 0.52s total GPU, 0.52s total wall, 728x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 30.786710ms GPU, 31.397960ms CPU, 14.69s total GPU, 15.01s total wall, 477x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 53.735063ms GPU, 54.509583ms CPU, 14.78s total GPU, 15.01s total wall, 275x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 136.582926ms GPU, 136.597893ms CPU, 15.02s total GPU, 15.03s total wall, 110x 
Pass: Batch: 136.738558ms GPU, 15.04s total GPU, 15.04s total wall, 110x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 642.151599ms GPU, 642.167618ms CPU, 15.41s total GPU, 15.41s total wall, 24x 
Pass: Batch: 642.183266ms GPU, 15.41s total GPU, 15.41s total wall, 24x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 115.948615ms GPU, 115.963200ms CPU, 15.07s total GPU, 15.08s total wall, 130x 
Pass: Batch: 115.952088ms GPU, 15.07s total GPU, 15.07s total wall, 130x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 43.503500ms GPU, 43.520358ms CPU, 15.01s total GPU, 15.04s total wall, 345x 
Pass: Batch: 43.479284ms GPU, 15.00s total GPU, 15.00s total wall, 345x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 279.447135ms GPU, 279.462201ms CPU, 15.09s total GPU, 15.09s total wall, 54x 
Pass: Batch: 279.390718ms GPU, 15.09s total GPU, 15.09s total wall, 54x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 102.258060ms GPU, 102.272532ms CPU, 15.03s total GPU, 15.04s total wall, 147x 
Pass: Batch: 102.283840ms GPU, 15.04s total GPU, 15.04s total wall, 147x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.122939ms GPU, 1.136916ms CPU, 0.57s total GPU, 0.61s total wall, 512x 
Pass: Batch: 1.127440ms GPU, 0.58s total GPU, 0.58s total wall, 512x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.124091ms GPU, 1.137437ms CPU, 0.52s total GPU, 0.55s total wall, 462x 
Pass: Batch: 1.127963ms GPU, 0.52s total GPU, 0.52s total wall, 462x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.181363ms GPU, 1.194872ms CPU, 0.39s total GPU, 0.41s total wall, 332x 
Pass: Batch: 1.181906ms GPU, 0.52s total GPU, 0.52s total wall, 443x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 1.730335ms GPU, 1.743936ms CPU, 0.71s total GPU, 0.74s total wall, 412x 
Pass: Batch: 1.732220ms GPU, 0.71s total GPU, 0.71s total wall, 412x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 1.729866ms GPU, 1.743749ms CPU, 0.73s total GPU, 0.76s total wall, 422x 
Pass: Batch: 1.731841ms GPU, 0.73s total GPU, 0.73s total wall, 422x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 1.717590ms GPU, 1.731088ms CPU, 0.74s total GPU, 0.77s total wall, 432x 
Pass: Batch: 1.720500ms GPU, 0.74s total GPU, 0.74s total wall, 432x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA GeForce RTX 5090

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    356x | 742.404 us | 0.50% | 728.749 us | 0.51% | 402.884G |    710x | 730.793 us |
|   mul | 293601280 |    444x | 771.281 us | 0.38% | 757.317 us | 0.22% | 387.686G |    686x | 758.712 us |
|   fma | 293601280 |    358x |   1.700 ms | 0.12% |   1.686 ms | 0.09% | 174.125G |    358x |   1.689 ms |
|   div |  73400320 |    526x | 387.987 us | 0.53% | 374.048 us | 0.43% | 196.232G |   1397x | 371.442 us |
|  sqrt |  73400320 |     46x | 358.262 us | 0.45% | 344.242 us | 0.17% | 213.223G |   1511x | 340.926 us |
| rsqrt |  73400320 |     10x | 730.725 us | 0.10% | 716.800 us | 0.00% | 102.400G |    728x | 715.635 us |

## bench_cccl_lib_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    477x | 31.398 ms | 0.19% | 30.787 ms | 0.13% | 32000/32000 |       yes |
|  EAM_32k |    275x | 54.510 ms | 0.12% | 53.735 ms | 0.06% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |    110x | 136.598 ms | 0.10% | 136.583 ms | 0.10% | 15.723G |    110x | 136.739 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     24x | 642.168 ms | 0.02% | 642.152 ms | 0.02% |     24x | 642.183 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    130x | 115.963 ms | 0.01% | 115.949 ms | 0.00% |    130x | 115.952 ms | 16384/16384 |       yes |
| Robertson | 16384 |    345x |  43.520 ms | 0.02% |  43.504 ms | 0.01% |    345x |  43.479 ms | 16384/16384 |       yes |
|        E5 | 65536 |     54x | 279.462 ms | 0.15% | 279.447 ms | 0.15% |     54x | 279.391 ms | 65536/65536 |       yes |
| Robertson | 65536 |    147x | 102.273 ms | 0.09% | 102.258 ms | 0.09% |    147x | 102.284 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    512x | 1.137 ms | 0.75% | 1.123 ms | 0.75% | 933.778M |    512x |  1.127 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    462x | 1.137 ms | 0.64% | 1.124 ms | 0.65% | 932.822M |    462x |  1.128 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    332x | 1.195 ms | 0.40% | 1.181 ms | 0.41% | 887.599M |    443x |  1.182 ms |           0 |    PASS |
|            Random |   call |   1048576 |    412x | 1.744 ms | 1.12% | 1.730 ms | 1.13% | 605.996M |    412x |  1.732 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    422x | 1.744 ms | 1.11% | 1.730 ms | 1.14% | 606.160M |    422x |  1.732 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    432x | 1.731 ms | 1.13% | 1.718 ms | 1.13% | 610.493M |    432x |  1.721 ms |           0 |    PASS |
