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
Pass: Cold: 0.732061ms GPU, 0.745802ms CPU, 0.32s total GPU, 0.35s total wall, 432x 
Pass: Batch: 0.735239ms GPU, 0.52s total GPU, 0.52s total wall, 706x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 0.762171ms GPU, 0.776165ms CPU, 0.30s total GPU, 0.33s total wall, 390x 
Pass: Batch: 0.761183ms GPU, 0.52s total GPU, 0.52s total wall, 683x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 1.691625ms GPU, 1.705563ms CPU, 0.74s total GPU, 0.77s total wall, 438x 
Pass: Batch: 1.694421ms GPU, 0.74s total GPU, 0.74s total wall, 438x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.375627ms GPU, 0.389791ms CPU, 0.19s total GPU, 0.23s total wall, 510x 
Pass: Batch: 0.371456ms GPU, 0.52s total GPU, 0.52s total wall, 1392x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.344205ms GPU, 0.358329ms CPU, 0.11s total GPU, 0.14s total wall, 330x 
Pass: Batch: 0.341037ms GPU, 0.52s total GPU, 0.52s total wall, 1514x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.717165ms GPU, 0.731035ms CPU, 0.23s total GPU, 0.25s total wall, 314x 
Pass: Batch: 0.717399ms GPU, 0.52s total GPU, 0.52s total wall, 726x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 42.778428ms GPU, 43.384949ms CPU, 14.80s total GPU, 15.03s total wall, 346x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 69.576437ms GPU, 70.354808ms CPU, 14.89s total GPU, 15.07s total wall, 214x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 136.613102ms GPU, 136.627764ms CPU, 15.03s total GPU, 15.04s total wall, 110x 
Pass: Batch: 136.799154ms GPU, 15.05s total GPU, 15.05s total wall, 110x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 642.404437ms GPU, 642.420024ms CPU, 15.42s total GPU, 15.42s total wall, 24x 
Pass: Batch: 642.301992ms GPU, 15.42s total GPU, 15.42s total wall, 24x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 115.708771ms GPU, 115.723134ms CPU, 15.04s total GPU, 15.05s total wall, 130x 
Pass: Batch: 115.703976ms GPU, 15.04s total GPU, 15.04s total wall, 130x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 43.632363ms GPU, 43.646306ms CPU, 15.01s total GPU, 15.04s total wall, 344x 
Pass: Batch: 43.549439ms GPU, 14.98s total GPU, 14.98s total wall, 344x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 278.478791ms GPU, 278.493489ms CPU, 15.04s total GPU, 15.04s total wall, 54x 
Pass: Batch: 278.229014ms GPU, 15.02s total GPU, 15.02s total wall, 54x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 105.139150ms GPU, 105.153440ms CPU, 15.03s total GPU, 15.05s total wall, 143x 
Pass: Batch: 105.215751ms GPU, 15.05s total GPU, 15.05s total wall, 143x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.121295ms GPU, 1.135207ms CPU, 0.64s total GPU, 0.67s total wall, 568x 
Pass: Batch: 1.127049ms GPU, 0.64s total GPU, 0.64s total wall, 568x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.122504ms GPU, 1.136051ms CPU, 0.52s total GPU, 0.55s total wall, 460x 
Pass: Batch: 1.127194ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.180869ms GPU, 1.194374ms CPU, 0.43s total GPU, 0.45s total wall, 362x 
Pass: Batch: 1.180734ms GPU, 0.52s total GPU, 0.52s total wall, 444x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 1.728771ms GPU, 1.742536ms CPU, 0.74s total GPU, 0.76s total wall, 426x 
Pass: Batch: 1.731180ms GPU, 0.74s total GPU, 0.74s total wall, 426x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 1.728498ms GPU, 1.742098ms CPU, 0.74s total GPU, 0.77s total wall, 430x 
Pass: Batch: 1.730717ms GPU, 0.74s total GPU, 0.74s total wall, 430x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 1.717004ms GPU, 1.730672ms CPU, 0.77s total GPU, 0.79s total wall, 446x 
Pass: Batch: 1.719597ms GPU, 0.77s total GPU, 0.77s total wall, 446x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA GeForce RTX 5090

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    432x | 745.802 us | 0.58% | 732.061 us | 0.50% | 401.061G |    706x | 735.239 us |
|   mul | 293601280 |    390x | 776.165 us | 0.25% | 762.171 us | 0.22% | 385.217G |    683x | 761.183 us |
|   fma | 293601280 |    438x |   1.706 ms | 0.09% |   1.692 ms | 0.06% | 173.562G |    438x |   1.694 ms |
|   div |  73400320 |    510x | 389.791 us | 0.50% | 375.627 us | 0.33% | 195.407G |   1392x | 371.456 us |
|  sqrt |  73400320 |    330x | 358.329 us | 0.36% | 344.205 us | 0.15% | 213.246G |   1514x | 341.037 us |
| rsqrt |  73400320 |    314x | 731.035 us | 0.18% | 717.165 us | 0.11% | 102.348G |    726x | 717.399 us |

## bench_cccl_lib_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    346x | 43.385 ms | 0.15% | 42.778 ms | 0.11% | 32000/32000 |       yes |
|  EAM_32k |    214x | 70.355 ms | 0.24% | 69.576 ms | 0.23% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |    110x | 136.628 ms | 0.11% | 136.613 ms | 0.11% | 15.719G |    110x | 136.799 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     24x | 642.420 ms | 0.03% | 642.404 ms | 0.03% |     24x | 642.302 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    130x | 115.723 ms | 0.01% | 115.709 ms | 0.01% |    130x | 115.704 ms | 16384/16384 |       yes |
| Robertson | 16384 |    344x |  43.646 ms | 0.01% |  43.632 ms | 0.01% |    344x |  43.549 ms | 16384/16384 |       yes |
|        E5 | 65536 |     54x | 278.493 ms | 0.14% | 278.479 ms | 0.14% |     54x | 278.229 ms | 65536/65536 |       yes |
| Robertson | 65536 |    143x | 105.153 ms | 0.15% | 105.139 ms | 0.15% |    143x | 105.216 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    568x | 1.135 ms | 0.76% | 1.121 ms | 0.77% | 935.148M |    568x |  1.127 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    460x | 1.136 ms | 0.69% | 1.123 ms | 0.69% | 934.140M |    463x |  1.127 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    362x | 1.194 ms | 0.45% | 1.181 ms | 0.44% | 887.970M |    444x |  1.181 ms |           0 |    PASS |
|            Random |   call |   1048576 |    426x | 1.743 ms | 1.11% | 1.729 ms | 1.12% | 606.544M |    426x |  1.731 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    430x | 1.742 ms | 1.11% | 1.728 ms | 1.12% | 606.640M |    430x |  1.731 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    446x | 1.731 ms | 1.09% | 1.717 ms | 1.10% | 610.701M |    446x |  1.720 ms |           0 |    PASS |
