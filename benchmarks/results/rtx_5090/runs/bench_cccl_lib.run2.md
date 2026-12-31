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
Pass: Cold: 0.726829ms GPU, 0.740554ms CPU, 0.26s total GPU, 0.29s total wall, 364x 
Pass: Batch: 0.729530ms GPU, 0.52s total GPU, 0.52s total wall, 712x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 0.757988ms GPU, 0.771276ms CPU, 0.26s total GPU, 0.29s total wall, 342x 
Pass: Batch: 0.755785ms GPU, 0.52s total GPU, 0.52s total wall, 689x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 1.672451ms GPU, 1.686065ms CPU, 0.99s total GPU, 1.04s total wall, 592x 
Pass: Batch: 1.678595ms GPU, 0.99s total GPU, 0.99s total wall, 592x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.374549ms GPU, 0.387776ms CPU, 0.19s total GPU, 0.23s total wall, 504x 
Pass: Batch: 0.370875ms GPU, 0.52s total GPU, 0.52s total wall, 1389x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.344064ms GPU, 0.358896ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.340344ms GPU, 0.52s total GPU, 0.52s total wall, 1515x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.714962ms GPU, 0.728364ms CPU, 0.26s total GPU, 0.28s total wall, 358x 
Pass: Batch: 0.713282ms GPU, 0.52s total GPU, 0.52s total wall, 730x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 30.780900ms GPU, 31.357770ms CPU, 14.71s total GPU, 15.02s total wall, 478x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 53.587178ms GPU, 54.315780ms CPU, 14.79s total GPU, 15.01s total wall, 276x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 135.636558ms GPU, 135.650477ms CPU, 15.06s total GPU, 15.06s total wall, 111x 
Pass: Batch: 135.768220ms GPU, 15.07s total GPU, 15.07s total wall, 111x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 641.769348ms GPU, 641.784119ms CPU, 15.40s total GPU, 15.40s total wall, 24x 
Pass: Batch: 641.733617ms GPU, 15.40s total GPU, 15.40s total wall, 24x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 115.930837ms GPU, 115.944462ms CPU, 15.07s total GPU, 15.08s total wall, 130x 
Pass: Batch: 115.914245ms GPU, 15.07s total GPU, 15.07s total wall, 130x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 43.273192ms GPU, 43.286487ms CPU, 15.02s total GPU, 15.04s total wall, 347x 
Pass: Batch: 43.268544ms GPU, 15.01s total GPU, 15.01s total wall, 347x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 278.638080ms GPU, 278.652432ms CPU, 15.05s total GPU, 15.05s total wall, 54x 
Pass: Batch: 278.819935ms GPU, 15.06s total GPU, 15.06s total wall, 54x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 102.075037ms GPU, 102.088634ms CPU, 15.01s total GPU, 15.02s total wall, 147x 
Pass: Batch: 102.123749ms GPU, 15.01s total GPU, 15.01s total wall, 147x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.112709ms GPU, 1.126371ms CPU, 0.78s total GPU, 0.83s total wall, 702x 
Pass: Batch: 1.117254ms GPU, 0.78s total GPU, 0.78s total wall, 702x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.114748ms GPU, 1.127864ms CPU, 0.55s total GPU, 0.58s total wall, 496x 
Pass: Batch: 1.117296ms GPU, 0.55s total GPU, 0.55s total wall, 496x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.179900ms GPU, 1.193242ms CPU, 0.51s total GPU, 0.53s total wall, 430x 
Pass: Batch: 1.177961ms GPU, 0.52s total GPU, 0.52s total wall, 445x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 1.713992ms GPU, 1.729144ms CPU, 0.71s total GPU, 0.73s total wall, 412x 
Pass: Batch: 1.716907ms GPU, 0.71s total GPU, 0.71s total wall, 412x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 1.714153ms GPU, 1.727609ms CPU, 0.76s total GPU, 0.79s total wall, 446x 
Pass: Batch: 1.715863ms GPU, 0.77s total GPU, 0.77s total wall, 446x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 1.701964ms GPU, 1.715203ms CPU, 0.74s total GPU, 0.76s total wall, 432x 
Pass: Batch: 1.703234ms GPU, 0.74s total GPU, 0.74s total wall, 432x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA GeForce RTX 5090

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    364x | 740.554 us | 0.42% | 726.829 us | 0.41% | 403.948G |    712x | 729.530 us |
|   mul | 293601280 |    342x | 771.276 us | 0.20% | 757.988 us | 0.18% | 387.343G |    689x | 755.785 us |
|   fma | 293601280 |    592x |   1.686 ms | 0.21% |   1.672 ms | 0.21% | 175.551G |    592x |   1.679 ms |
|   div |  73400320 |    504x | 387.776 us | 0.37% | 374.549 us | 0.28% | 195.970G |   1389x | 370.875 us |
|  sqrt |  73400320 |     10x | 358.896 us | 0.27% | 344.064 us | 0.00% | 213.333G |   1515x | 340.344 us |
| rsqrt |  73400320 |    358x | 728.364 us | 0.16% | 714.962 us | 0.13% | 102.663G |    730x | 713.282 us |

## bench_cccl_lib_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    478x | 31.358 ms | 0.19% | 30.781 ms | 0.18% | 32000/32000 |       yes |
|  EAM_32k |    276x | 54.316 ms | 0.08% | 53.587 ms | 0.05% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |    111x | 135.650 ms | 0.11% | 135.637 ms | 0.11% | 15.833G |    111x | 135.768 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     24x | 641.784 ms | 0.01% | 641.769 ms | 0.01% |     24x | 641.734 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    130x | 115.944 ms | 0.01% | 115.931 ms | 0.01% |    130x | 115.914 ms | 16384/16384 |       yes |
| Robertson | 16384 |    347x |  43.286 ms | 0.02% |  43.273 ms | 0.02% |    347x |  43.269 ms | 16384/16384 |       yes |
|        E5 | 65536 |     54x | 278.652 ms | 0.11% | 278.638 ms | 0.11% |     54x | 278.820 ms | 65536/65536 |       yes |
| Robertson | 65536 |    147x | 102.089 ms | 0.09% | 102.075 ms | 0.09% |    147x | 102.124 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    702x | 1.126 ms | 0.64% | 1.113 ms | 0.66% | 942.363M |    702x |  1.117 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    496x | 1.128 ms | 0.50% | 1.115 ms | 0.50% | 940.639M |    496x |  1.117 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    430x | 1.193 ms | 0.40% | 1.180 ms | 0.40% | 888.699M |    445x |  1.178 ms |           0 |    PASS |
|            Random |   call |   1048576 |    412x | 1.729 ms | 2.55% | 1.714 ms | 1.02% | 611.774M |    412x |  1.717 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    446x | 1.728 ms | 1.04% | 1.714 ms | 1.05% | 611.717M |    446x |  1.716 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    432x | 1.715 ms | 1.02% | 1.702 ms | 1.03% | 616.098M |    432x |  1.703 ms |           0 |    PASS |
