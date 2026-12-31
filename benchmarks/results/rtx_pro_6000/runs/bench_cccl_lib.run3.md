# Devices

## [0] `NVIDIA RTX PRO 6000 Blackwell Server Edition`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 188
* SM Default Clock Rate: 2430 MHz
* Global Memory: 96751 MiB Free / 97311 MiB Total
* Global Memory Bus Peak: 1597 GB/sec (512-bit DDR @12481MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 131072 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/20] bench_cccl_lib_ops [Device=0 Op=add]
Pass: Cold: 0.731827ms GPU, 0.746290ms CPU, 0.23s total GPU, 0.26s total wall, 314x 
Pass: Batch: 0.728040ms GPU, 0.52s total GPU, 0.52s total wall, 717x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 0.756328ms GPU, 0.770928ms CPU, 0.35s total GPU, 0.40s total wall, 464x 
Pass: Batch: 0.753660ms GPU, 0.52s total GPU, 0.52s total wall, 693x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 1.667887ms GPU, 1.682487ms CPU, 0.43s total GPU, 0.46s total wall, 258x 
Pass: Batch: 1.665004ms GPU, 0.52s total GPU, 0.52s total wall, 314x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.373612ms GPU, 0.388306ms CPU, 0.13s total GPU, 0.17s total wall, 354x 
Pass: Batch: 0.370806ms GPU, 0.52s total GPU, 0.52s total wall, 1394x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.344774ms GPU, 0.359317ms CPU, 0.11s total GPU, 0.14s total wall, 322x 
Pass: Batch: 0.342145ms GPU, 0.52s total GPU, 0.52s total wall, 1513x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.717746ms GPU, 0.732394ms CPU, 0.23s total GPU, 0.26s total wall, 316x 
Pass: Batch: 0.714784ms GPU, 0.52s total GPU, 0.52s total wall, 731x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 35.236705ms GPU, 35.812862ms CPU, 14.73s total GPU, 15.01s total wall, 418x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 61.753860ms GPU, 62.478377ms CPU, 14.82s total GPU, 15.02s total wall, 240x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 131.783860ms GPU, 131.799164ms CPU, 15.02s total GPU, 15.04s total wall, 114x 
Pass: Batch: 131.785054ms GPU, 15.02s total GPU, 15.02s total wall, 114x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 750.367587ms GPU, 750.385401ms CPU, 15.01s total GPU, 15.01s total wall, 20x 
Pass: Batch: 750.529169ms GPU, 15.01s total GPU, 15.01s total wall, 20x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 137.667883ms GPU, 137.684339ms CPU, 15.01s total GPU, 15.02s total wall, 109x 
Pass: Batch: 137.677966ms GPU, 15.01s total GPU, 15.01s total wall, 109x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 51.654502ms GPU, 51.669723ms CPU, 14.98s total GPU, 15.01s total wall, 290x 
Pass: Batch: 51.651002ms GPU, 14.98s total GPU, 14.98s total wall, 290x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 326.581539ms GPU, 326.597939ms CPU, 15.02s total GPU, 15.03s total wall, 46x 
Pass: Batch: 327.172569ms GPU, 15.05s total GPU, 15.05s total wall, 46x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 75.867307ms GPU, 75.882691ms CPU, 15.02s total GPU, 15.04s total wall, 198x 
Pass: Batch: 75.859641ms GPU, 15.02s total GPU, 15.02s total wall, 198x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.135606ms GPU, 1.150273ms CPU, 0.34s total GPU, 0.36s total wall, 298x 
Pass: Batch: 1.129330ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.136664ms GPU, 1.151138ms CPU, 0.35s total GPU, 0.37s total wall, 304x 
Pass: Batch: 1.130029ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.210820ms GPU, 1.225212ms CPU, 0.24s total GPU, 0.26s total wall, 198x 
Pass: Batch: 1.203908ms GPU, 0.52s total GPU, 0.52s total wall, 435x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 1.449310ms GPU, 1.463932ms CPU, 0.60s total GPU, 0.64s total wall, 416x 
Pass: Batch: 1.431109ms GPU, 0.60s total GPU, 0.60s total wall, 416x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 1.449377ms GPU, 1.464057ms CPU, 0.65s total GPU, 0.69s total wall, 450x 
Pass: Batch: 1.431331ms GPU, 0.64s total GPU, 0.64s total wall, 450x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 1.453441ms GPU, 1.467971ms CPU, 0.59s total GPU, 0.62s total wall, 404x 
Pass: Batch: 1.435422ms GPU, 0.58s total GPU, 0.58s total wall, 404x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    314x | 746.290 us | 0.27% | 731.827 us | 0.24% | 401.189G |    717x | 728.040 us |
|   mul | 293601280 |    464x | 770.928 us | 0.15% | 756.328 us | 0.13% | 388.193G |    693x | 753.660 us |
|   fma | 293601280 |    258x |   1.682 ms | 0.07% |   1.668 ms | 0.06% | 176.032G |    314x |   1.665 ms |
|   div |  73400320 |    354x | 388.306 us | 0.38% | 373.612 us | 0.27% | 196.461G |   1394x | 370.806 us |
|  sqrt |  73400320 |    322x | 359.317 us | 0.39% | 344.774 us | 0.28% | 212.894G |   1513x | 342.145 us |
| rsqrt |  73400320 |    316x | 732.394 us | 0.18% | 717.746 us | 0.14% | 102.265G |    731x | 714.784 us |

## bench_cccl_lib_minimd

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    418x | 35.813 ms | 0.13% | 35.237 ms | 0.13% | 32000/32000 |       yes |
|  EAM_32k |    240x | 62.478 ms | 0.10% | 61.754 ms | 0.10% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |    114x | 131.799 ms | 0.01% | 131.784 ms | 0.01% | 16.295G |    114x | 131.785 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     20x | 750.385 ms | 0.00% | 750.368 ms | 0.00% |     20x | 750.529 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    109x | 137.684 ms | 0.01% | 137.668 ms | 0.01% |    109x | 137.678 ms | 16384/16384 |       yes |
| Robertson | 16384 |    290x |  51.670 ms | 0.02% |  51.655 ms | 0.02% |    290x |  51.651 ms | 16384/16384 |       yes |
|        E5 | 65536 |     46x | 326.598 ms | 1.14% | 326.582 ms | 1.14% |     46x | 327.173 ms | 65536/65536 |       yes |
| Robertson | 65536 |    198x |  75.883 ms | 0.02% |  75.867 ms | 0.02% |    198x |  75.860 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    298x | 1.150 ms | 0.17% | 1.136 ms | 0.14% | 923.362M |    463x |  1.129 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    304x | 1.151 ms | 0.10% | 1.137 ms | 0.09% | 922.503M |    463x |  1.130 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    198x | 1.225 ms | 0.11% | 1.211 ms | 0.11% | 866.005M |    435x |  1.204 ms |           0 |    PASS |
|            Random |   call |   1048576 |    416x | 1.464 ms | 0.33% | 1.449 ms | 0.33% | 723.500M |    416x |  1.431 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    450x | 1.464 ms | 0.37% | 1.449 ms | 0.37% | 723.467M |    450x |  1.431 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    404x | 1.468 ms | 0.33% | 1.453 ms | 0.33% | 721.444M |    404x |  1.435 ms |           0 |    PASS |
