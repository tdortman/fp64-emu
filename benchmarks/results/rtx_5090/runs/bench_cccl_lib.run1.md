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
Pass: Cold: 0.725619ms GPU, 0.739236ms CPU, 0.33s total GPU, 0.36s total wall, 454x 
Pass: Batch: 0.726455ms GPU, 0.52s total GPU, 0.52s total wall, 714x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 0.755187ms GPU, 0.769073ms CPU, 0.38s total GPU, 0.42s total wall, 500x 
Pass: Batch: 0.752422ms GPU, 0.52s total GPU, 0.52s total wall, 690x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 1.662093ms GPU, 1.676150ms CPU, 0.50s total GPU, 0.52s total wall, 300x 
Pass: Batch: 1.671667ms GPU, 0.52s total GPU, 0.52s total wall, 314x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.373302ms GPU, 0.387562ms CPU, 0.14s total GPU, 0.17s total wall, 380x 
Pass: Batch: 0.369904ms GPU, 0.52s total GPU, 0.52s total wall, 1397x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.344064ms GPU, 0.358396ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.340184ms GPU, 0.52s total GPU, 0.52s total wall, 1520x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.714617ms GPU, 0.728894ms CPU, 0.29s total GPU, 0.33s total wall, 412x 
Pass: Batch: 0.712965ms GPU, 0.52s total GPU, 0.52s total wall, 730x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 30.713304ms GPU, 31.342887ms CPU, 14.68s total GPU, 15.01s total wall, 478x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 53.563165ms GPU, 54.357084ms CPU, 14.78s total GPU, 15.02s total wall, 276x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 135.443871ms GPU, 135.458695ms CPU, 15.03s total GPU, 15.04s total wall, 111x 
Pass: Batch: 135.582164ms GPU, 15.05s total GPU, 15.05s total wall, 111x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 641.627902ms GPU, 641.643657ms CPU, 15.40s total GPU, 15.40s total wall, 24x 
Pass: Batch: 641.583928ms GPU, 15.40s total GPU, 15.40s total wall, 24x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 115.922243ms GPU, 115.936986ms CPU, 15.07s total GPU, 15.08s total wall, 130x 
Pass: Batch: 115.666606ms GPU, 15.04s total GPU, 15.04s total wall, 130x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 43.271333ms GPU, 43.285461ms CPU, 15.02s total GPU, 15.04s total wall, 347x 
Pass: Batch: 43.266071ms GPU, 15.01s total GPU, 15.01s total wall, 347x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 278.746299ms GPU, 278.761733ms CPU, 15.05s total GPU, 15.06s total wall, 54x 
Pass: Batch: 278.660875ms GPU, 15.05s total GPU, 15.05s total wall, 54x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 102.100623ms GPU, 102.115318ms CPU, 15.01s total GPU, 15.02s total wall, 147x 
Pass: Batch: 102.088554ms GPU, 15.01s total GPU, 15.01s total wall, 147x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.110585ms GPU, 1.124611ms CPU, 0.67s total GPU, 0.71s total wall, 604x 
Pass: Batch: 1.116557ms GPU, 0.67s total GPU, 0.67s total wall, 604x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.112600ms GPU, 1.126460ms CPU, 0.42s total GPU, 0.44s total wall, 378x 
Pass: Batch: 1.116845ms GPU, 0.52s total GPU, 0.52s total wall, 468x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.175789ms GPU, 1.189419ms CPU, 0.39s total GPU, 0.41s total wall, 328x 
Pass: Batch: 1.177031ms GPU, 0.52s total GPU, 0.52s total wall, 446x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 1.715622ms GPU, 1.729437ms CPU, 0.80s total GPU, 0.83s total wall, 466x 
Pass: Batch: 1.716202ms GPU, 0.80s total GPU, 0.80s total wall, 466x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 1.714379ms GPU, 1.728403ms CPU, 0.75s total GPU, 0.78s total wall, 438x 
Pass: Batch: 1.716374ms GPU, 0.75s total GPU, 0.75s total wall, 438x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 1.703246ms GPU, 1.717204ms CPU, 0.78s total GPU, 0.81s total wall, 460x 
Pass: Batch: 1.704288ms GPU, 0.78s total GPU, 0.78s total wall, 460x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA GeForce RTX 5090

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    454x | 739.236 us | 0.56% | 725.619 us | 0.56% | 404.622G |    714x | 726.455 us |
|   mul | 293601280 |    500x | 769.073 us | 0.19% | 755.187 us | 0.13% | 388.779G |    690x | 752.422 us |
|   fma | 293601280 |    300x |   1.676 ms | 0.12% |   1.662 ms | 0.09% | 176.645G |    314x |   1.672 ms |
|   div |  73400320 |    380x | 387.562 us | 0.44% | 373.302 us | 0.30% | 196.625G |   1397x | 369.904 us |
|  sqrt |  73400320 |     10x | 358.396 us | 0.28% | 344.064 us | 0.00% | 213.333G |   1520x | 340.184 us |
| rsqrt |  73400320 |    412x | 728.894 us | 0.22% | 714.617 us | 0.13% | 102.713G |    730x | 712.965 us |

## bench_cccl_lib_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    478x | 31.343 ms | 0.19% | 30.713 ms | 0.13% | 32000/32000 |       yes |
|  EAM_32k |    276x | 54.357 ms | 0.22% | 53.563 ms | 0.20% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |    111x | 135.459 ms | 0.13% | 135.444 ms | 0.13% | 15.855G |    111x | 135.582 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     24x | 641.644 ms | 0.02% | 641.628 ms | 0.02% |     24x | 641.584 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    130x | 115.937 ms | 0.01% | 115.922 ms | 0.01% |    130x | 115.667 ms | 16384/16384 |       yes |
| Robertson | 16384 |    347x |  43.285 ms | 0.02% |  43.271 ms | 0.02% |    347x |  43.266 ms | 16384/16384 |       yes |
|        E5 | 65536 |     54x | 278.762 ms | 0.13% | 278.746 ms | 0.13% |     54x | 278.661 ms | 65536/65536 |       yes |
| Robertson | 65536 |    147x | 102.115 ms | 0.09% | 102.101 ms | 0.09% |    147x | 102.089 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    604x | 1.125 ms | 0.50% | 1.111 ms | 0.51% | 944.165M |    604x |  1.117 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    378x | 1.126 ms | 0.55% | 1.113 ms | 0.55% | 942.455M |    468x |  1.117 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    328x | 1.189 ms | 0.30% | 1.176 ms | 0.30% | 891.806M |    446x |  1.177 ms |           0 |    PASS |
|            Random |   call |   1048576 |    466x | 1.729 ms | 1.04% | 1.716 ms | 1.04% | 611.193M |    466x |  1.716 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    438x | 1.728 ms | 1.05% | 1.714 ms | 1.07% | 611.636M |    438x |  1.716 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    460x | 1.717 ms | 1.00% | 1.703 ms | 1.01% | 615.634M |    460x |  1.704 ms |           0 |    PASS |
