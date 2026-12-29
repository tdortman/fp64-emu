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
Pass: Cold: 0.726600ms GPU, 0.740446ms CPU, 0.28s total GPU, 0.31s total wall, 384x 
Pass: Batch: 0.729604ms GPU, 0.52s total GPU, 0.52s total wall, 712x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 0.758383ms GPU, 0.772517ms CPU, 0.24s total GPU, 0.27s total wall, 322x 
Pass: Batch: 0.755959ms GPU, 0.52s total GPU, 0.52s total wall, 689x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 1.672583ms GPU, 1.686458ms CPU, 1.00s total GPU, 1.05s total wall, 598x 
Pass: Batch: 1.678329ms GPU, 1.00s total GPU, 1.00s total wall, 598x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.374691ms GPU, 0.388852ms CPU, 0.17s total GPU, 0.21s total wall, 464x 
Pass: Batch: 0.370884ms GPU, 0.52s total GPU, 0.52s total wall, 1392x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.344099ms GPU, 0.358830ms CPU, 0.02s total GPU, 0.02s total wall, 58x 
Pass: Batch: 0.340384ms GPU, 0.52s total GPU, 0.52s total wall, 1513x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.714752ms GPU, 0.729087ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.713366ms GPU, 0.52s total GPU, 0.52s total wall, 730x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 30.811391ms GPU, 31.444019ms CPU, 14.70s total GPU, 15.03s total wall, 477x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 53.643726ms GPU, 54.438853ms CPU, 14.81s total GPU, 15.04s total wall, 276x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 135.547829ms GPU, 135.563039ms CPU, 15.05s total GPU, 15.05s total wall, 111x 
Pass: Batch: 135.673240ms GPU, 15.06s total GPU, 15.06s total wall, 111x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 641.713994ms GPU, 641.730239ms CPU, 15.40s total GPU, 15.40s total wall, 24x 
Pass: Batch: 641.675326ms GPU, 15.40s total GPU, 15.40s total wall, 24x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 115.921684ms GPU, 115.936159ms CPU, 15.07s total GPU, 15.08s total wall, 130x 
Pass: Batch: 115.812716ms GPU, 15.06s total GPU, 15.06s total wall, 130x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 43.267880ms GPU, 43.282440ms CPU, 15.01s total GPU, 15.04s total wall, 347x 
Pass: Batch: 43.264009ms GPU, 15.01s total GPU, 15.01s total wall, 347x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 278.620956ms GPU, 278.636329ms CPU, 15.05s total GPU, 15.05s total wall, 54x 
Pass: Batch: 278.819300ms GPU, 15.06s total GPU, 15.06s total wall, 54x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 102.089032ms GPU, 102.103268ms CPU, 15.01s total GPU, 15.02s total wall, 147x 
Pass: Batch: 102.141374ms GPU, 15.01s total GPU, 15.01s total wall, 147x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.112384ms GPU, 1.126349ms CPU, 0.58s total GPU, 0.61s total wall, 518x 
Pass: Batch: 1.116650ms GPU, 0.58s total GPU, 0.58s total wall, 518x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.113984ms GPU, 1.127652ms CPU, 0.53s total GPU, 0.57s total wall, 480x 
Pass: Batch: 1.116892ms GPU, 0.54s total GPU, 0.54s total wall, 480x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.179886ms GPU, 1.193491ms CPU, 0.62s total GPU, 0.65s total wall, 524x 
Pass: Batch: 1.177336ms GPU, 0.62s total GPU, 0.62s total wall, 524x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 1.714568ms GPU, 1.728342ms CPU, 0.72s total GPU, 0.74s total wall, 418x 
Pass: Batch: 1.716491ms GPU, 0.72s total GPU, 0.72s total wall, 418x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 1.715829ms GPU, 1.729678ms CPU, 0.79s total GPU, 0.82s total wall, 462x 
Pass: Batch: 1.716610ms GPU, 0.79s total GPU, 0.79s total wall, 462x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 1.702284ms GPU, 1.716237ms CPU, 0.78s total GPU, 0.81s total wall, 460x 
Pass: Batch: 1.703455ms GPU, 0.78s total GPU, 0.78s total wall, 460x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA GeForce RTX 5090

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    384x | 740.446 us | 0.50% | 726.600 us | 0.51% | 404.075G |    712x | 729.604 us |
|   mul | 293601280 |    322x | 772.517 us | 0.23% | 758.383 us | 0.17% | 387.141G |    689x | 755.959 us |
|   fma | 293601280 |    598x |   1.686 ms | 0.19% |   1.673 ms | 0.19% | 175.538G |    598x |   1.678 ms |
|   div |  73400320 |    464x | 388.852 us | 0.43% | 374.691 us | 0.26% | 195.895G |   1392x | 370.884 us |
|  sqrt |  73400320 |     58x | 358.830 us | 0.34% | 344.099 us | 0.08% | 213.312G |   1513x | 340.384 us |
| rsqrt |  73400320 |     10x | 729.087 us | 0.13% | 714.752 us | 0.00% | 102.693G |    730x | 713.366 us |

## bench_cccl_lib_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    477x | 31.444 ms | 0.19% | 30.811 ms | 0.12% | 32000/32000 |       yes |
|  EAM_32k |    276x | 54.439 ms | 0.12% | 53.644 ms | 0.06% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |    111x | 135.563 ms | 0.13% | 135.548 ms | 0.13% | 15.843G |    111x | 135.673 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     24x | 641.730 ms | 0.02% | 641.714 ms | 0.02% |     24x | 641.675 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    130x | 115.936 ms | 0.00% | 115.922 ms | 0.00% |    130x | 115.813 ms | 16384/16384 |       yes |
| Robertson | 16384 |    347x |  43.282 ms | 0.01% |  43.268 ms | 0.01% |    347x |  43.264 ms | 16384/16384 |       yes |
|        E5 | 65536 |     54x | 278.636 ms | 0.13% | 278.621 ms | 0.13% |     54x | 278.819 ms | 65536/65536 |       yes |
| Robertson | 65536 |    147x | 102.103 ms | 0.10% | 102.089 ms | 0.10% |    147x | 102.141 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    518x | 1.126 ms | 0.66% | 1.112 ms | 0.65% | 942.638M |    518x |  1.117 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    480x | 1.128 ms | 0.52% | 1.114 ms | 0.53% | 941.285M |    480x |  1.117 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    524x | 1.193 ms | 0.40% | 1.180 ms | 0.40% | 888.709M |    524x |  1.177 ms |           0 |    PASS |
|            Random |   call |   1048576 |    418x | 1.728 ms | 1.07% | 1.715 ms | 1.08% | 611.569M |    418x |  1.716 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    462x | 1.730 ms | 1.05% | 1.716 ms | 1.07% | 611.119M |    462x |  1.717 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    460x | 1.716 ms | 1.01% | 1.702 ms | 1.01% | 615.982M |    460x |  1.703 ms |           0 |    PASS |
