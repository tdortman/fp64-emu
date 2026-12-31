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
Run:  [1/20] bench_cccl_lib_ops [Device=0 Op=add]
Pass: Cold: 1.185482ms GPU, 1.210418ms CPU, 0.72s total GPU, 0.79s total wall, 608x 
Pass: Batch: 1.185155ms GPU, 0.72s total GPU, 0.72s total wall, 608x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 1.043115ms GPU, 1.068076ms CPU, 0.38s total GPU, 0.42s total wall, 360x 
Pass: Batch: 1.041469ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 2.377774ms GPU, 2.405610ms CPU, 0.73s total GPU, 0.76s total wall, 306x 
Pass: Batch: 2.376075ms GPU, 0.73s total GPU, 0.73s total wall, 306x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.461781ms GPU, 0.487558ms CPU, 0.19s total GPU, 0.24s total wall, 418x 
Pass: Batch: 0.460820ms GPU, 0.52s total GPU, 0.52s total wall, 1127x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.494847ms GPU, 0.518888ms CPU, 0.20s total GPU, 0.24s total wall, 404x 
Pass: Batch: 0.493131ms GPU, 0.52s total GPU, 0.52s total wall, 1053x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.954947ms GPU, 0.980906ms CPU, 0.37s total GPU, 0.42s total wall, 392x 
Pass: Batch: 0.953529ms GPU, 0.52s total GPU, 0.52s total wall, 547x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 42.091171ms GPU, 43.107636ms CPU, 14.65s total GPU, 15.04s total wall, 348x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 75.986688ms GPU, 77.268598ms CPU, 14.74s total GPU, 15.01s total wall, 194x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 185.348423ms GPU, 185.380400ms CPU, 15.01s total GPU, 15.02s total wall, 81x 
Pass: Batch: 185.364712ms GPU, 15.01s total GPU, 15.01s total wall, 81x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 930.589197ms GPU, 930.639347ms CPU, 15.82s total GPU, 15.82s total wall, 17x 
Pass: Batch: 930.432122ms GPU, 15.82s total GPU, 15.82s total wall, 17x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 121.657287ms GPU, 121.688631ms CPU, 15.09s total GPU, 15.10s total wall, 124x 
Pass: Batch: 121.677158ms GPU, 15.09s total GPU, 15.09s total wall, 124x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 45.508693ms GPU, 45.535995ms CPU, 14.97s total GPU, 15.01s total wall, 329x 
Pass: Batch: 45.506327ms GPU, 14.97s total GPU, 14.97s total wall, 329x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 308.972725ms GPU, 309.006730ms CPU, 15.14s total GPU, 15.15s total wall, 49x 
Pass: Batch: 309.027543ms GPU, 15.14s total GPU, 15.14s total wall, 49x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 109.751128ms GPU, 109.780473ms CPU, 15.04s total GPU, 15.05s total wall, 137x 
Pass: Batch: 109.754629ms GPU, 15.04s total GPU, 15.04s total wall, 137x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.811976ms GPU, 1.837356ms CPU, 1.07s total GPU, 1.12s total wall, 588x 
Pass: Batch: 1.806804ms GPU, 1.06s total GPU, 1.06s total wall, 588x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.813785ms GPU, 1.840364ms CPU, 0.58s total GPU, 0.61s total wall, 322x 
Pass: Batch: 1.807980ms GPU, 0.58s total GPU, 0.58s total wall, 322x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.917544ms GPU, 1.941030ms CPU, 0.64s total GPU, 0.66s total wall, 332x 
Pass: Batch: 1.912354ms GPU, 0.63s total GPU, 0.64s total wall, 332x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 2.178987ms GPU, 2.203475ms CPU, 1.81s total GPU, 1.89s total wall, 832x 
Pass: Batch: 2.172714ms GPU, 1.81s total GPU, 1.81s total wall, 832x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 2.188053ms GPU, 2.212297ms CPU, 1.53s total GPU, 1.59s total wall, 698x 
Pass: Batch: 2.174907ms GPU, 1.52s total GPU, 1.52s total wall, 698x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 2.177457ms GPU, 2.202009ms CPU, 1.50s total GPU, 1.56s total wall, 690x 
Pass: Batch: 2.164196ms GPU, 1.49s total GPU, 1.49s total wall, 690x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA GeForce RTX 4090

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    608x |   1.210 ms | 0.56% |   1.185 ms | 0.22% | 247.664G |    608x |   1.185 ms |
|   mul | 293601280 |    360x |   1.068 ms | 0.59% |   1.043 ms | 0.09% | 281.466G |    502x |   1.041 ms |
|   fma | 293601280 |    306x |   2.406 ms | 0.45% |   2.378 ms | 0.03% | 123.477G |    306x |   2.376 ms |
|   div |  73400320 |    418x | 487.558 us | 1.26% | 461.781 us | 0.10% | 158.950G |   1127x | 460.820 us |
|  sqrt |  73400320 |    404x | 518.888 us | 0.94% | 494.847 us | 0.10% | 148.329G |   1053x | 493.131 us |
| rsqrt |  73400320 |    392x | 980.906 us | 1.16% | 954.947 us | 0.06% |  76.863G |    547x | 953.529 us |

## bench_cccl_lib_minimd

### [0] NVIDIA GeForce RTX 4090

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    348x | 43.108 ms | 0.06% | 42.091 ms | 0.05% | 32000/32000 |       yes |
|  EAM_32k |    194x | 77.269 ms | 0.04% | 75.987 ms | 0.03% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA GeForce RTX 4090

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |     81x | 185.380 ms | 0.01% | 185.348 ms | 0.01% | 11.586G |     81x | 185.365 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA GeForce RTX 4090

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     17x | 930.639 ms | 0.04% | 930.589 ms | 0.04% |     17x | 930.432 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA GeForce RTX 4090

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    124x | 121.689 ms | 0.01% | 121.657 ms | 0.01% |    124x | 121.677 ms | 16384/16384 |       yes |
| Robertson | 16384 |    329x |  45.536 ms | 0.01% |  45.509 ms | 0.00% |    329x |  45.506 ms | 16384/16384 |       yes |
|        E5 | 65536 |     49x | 309.007 ms | 0.05% | 308.973 ms | 0.05% |     49x | 309.028 ms | 65536/65536 |       yes |
| Robertson | 65536 |    137x | 109.780 ms | 0.05% | 109.751 ms | 0.05% |    137x | 109.755 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA GeForce RTX 4090

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    588x | 1.837 ms | 0.43% | 1.812 ms | 0.11% | 578.692M |    588x |  1.807 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    322x | 1.840 ms | 0.54% | 1.814 ms | 0.07% | 578.115M |    322x |  1.808 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    332x | 1.941 ms | 0.10% | 1.918 ms | 0.11% | 546.833M |    332x |  1.912 ms |           0 |    PASS |
|            Random |   call |   1048576 |    832x | 2.203 ms | 1.06% | 2.179 ms | 1.04% | 481.222M |    832x |  2.173 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    698x | 2.212 ms | 0.64% | 2.188 ms | 0.61% | 479.228M |    698x |  2.175 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    690x | 2.202 ms | 0.59% | 2.177 ms | 0.54% | 481.560M |    690x |  2.164 ms |           0 |    PASS |
