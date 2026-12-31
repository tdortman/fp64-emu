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
Pass: Cold: 0.726192ms GPU, 0.739664ms CPU, 0.29s total GPU, 0.32s total wall, 400x 
Pass: Batch: 0.726435ms GPU, 0.52s total GPU, 0.52s total wall, 713x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 0.754980ms GPU, 0.768240ms CPU, 0.24s total GPU, 0.26s total wall, 316x 
Pass: Batch: 0.752456ms GPU, 0.52s total GPU, 0.52s total wall, 691x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 1.662073ms GPU, 1.675776ms CPU, 0.59s total GPU, 0.62s total wall, 356x 
Pass: Batch: 1.672894ms GPU, 0.60s total GPU, 0.60s total wall, 356x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.373163ms GPU, 0.386565ms CPU, 0.12s total GPU, 0.15s total wall, 324x 
Pass: Batch: 0.369173ms GPU, 0.52s total GPU, 0.52s total wall, 1402x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.342187ms GPU, 0.356107ms CPU, 0.01s total GPU, 0.02s total wall, 36x 
Pass: Batch: 0.338914ms GPU, 0.52s total GPU, 0.52s total wall, 1531x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.711619ms GPU, 0.724793ms CPU, 0.21s total GPU, 0.24s total wall, 302x 
Pass: Batch: 0.711986ms GPU, 0.52s total GPU, 0.52s total wall, 732x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 30.679138ms GPU, 31.258032ms CPU, 14.70s total GPU, 15.00s total wall, 479x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 53.514126ms GPU, 54.248933ms CPU, 14.82s total GPU, 15.05s total wall, 277x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 135.416234ms GPU, 135.430185ms CPU, 15.03s total GPU, 15.04s total wall, 111x 
Pass: Batch: 135.610879ms GPU, 15.05s total GPU, 15.05s total wall, 111x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 641.655472ms GPU, 641.670685ms CPU, 15.40s total GPU, 15.40s total wall, 24x 
Pass: Batch: 641.646866ms GPU, 15.40s total GPU, 15.40s total wall, 24x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 115.931806ms GPU, 115.945555ms CPU, 15.07s total GPU, 15.08s total wall, 130x 
Pass: Batch: 115.547881ms GPU, 15.02s total GPU, 15.02s total wall, 130x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 43.270864ms GPU, 43.284241ms CPU, 14.45s total GPU, 14.48s total wall, 334x 
Pass: Batch: 43.265545ms GPU, 14.45s total GPU, 14.45s total wall, 334x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 278.718731ms GPU, 278.733083ms CPU, 15.05s total GPU, 15.05s total wall, 54x 
Pass: Batch: 278.569771ms GPU, 15.04s total GPU, 15.04s total wall, 54x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 102.123652ms GPU, 102.138200ms CPU, 15.01s total GPU, 15.02s total wall, 147x 
Pass: Batch: 102.120202ms GPU, 15.01s total GPU, 15.01s total wall, 147x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.110510ms GPU, 1.124216ms CPU, 0.65s total GPU, 0.69s total wall, 584x 
Pass: Batch: 1.116514ms GPU, 0.65s total GPU, 0.65s total wall, 584x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.101824ms GPU, 1.115692ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.110867ms GPU, 0.53s total GPU, 0.53s total wall, 478x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.175719ms GPU, 1.189034ms CPU, 0.39s total GPU, 0.41s total wall, 330x 
Pass: Batch: 1.177065ms GPU, 0.52s total GPU, 0.52s total wall, 446x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 1.713847ms GPU, 1.727068ms CPU, 0.74s total GPU, 0.76s total wall, 430x 
Pass: Batch: 1.715733ms GPU, 0.74s total GPU, 0.74s total wall, 430x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 1.713499ms GPU, 1.727459ms CPU, 0.73s total GPU, 0.76s total wall, 428x 
Pass: Batch: 1.715822ms GPU, 0.73s total GPU, 0.73s total wall, 428x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 1.702014ms GPU, 1.715145ms CPU, 0.75s total GPU, 0.77s total wall, 438x 
Pass: Batch: 1.702891ms GPU, 0.75s total GPU, 0.75s total wall, 438x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA GeForce RTX 5090

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    400x | 739.664 us | 0.50% | 726.192 us | 0.50% | 404.302G |    713x | 726.435 us |
|   mul | 293601280 |    316x | 768.240 us | 0.16% | 754.980 us | 0.13% | 388.886G |    691x | 752.456 us |
|   fma | 293601280 |    356x |   1.676 ms | 0.11% |   1.662 ms | 0.10% | 176.648G |    356x |   1.673 ms |
|   div |  73400320 |    324x | 386.565 us | 0.34% | 373.163 us | 0.24% | 196.698G |   1402x | 369.173 us |
|  sqrt |  73400320 |     36x | 356.107 us | 0.50% | 342.187 us | 0.17% | 214.504G |   1531x | 338.914 us |
| rsqrt |  73400320 |    302x | 724.793 us | 0.18% | 711.619 us | 0.14% | 103.146G |    732x | 711.986 us |

## bench_cccl_lib_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    479x | 31.258 ms | 0.14% | 30.679 ms | 0.12% | 32000/32000 |       yes |
|  EAM_32k |    277x | 54.249 ms | 0.27% | 53.514 ms | 0.20% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |    111x | 135.430 ms | 0.13% | 135.416 ms | 0.13% | 15.858G |    111x | 135.611 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     24x | 641.671 ms | 0.02% | 641.655 ms | 0.02% |     24x | 641.647 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    130x | 115.946 ms | 0.01% | 115.932 ms | 0.01% |    130x | 115.548 ms | 16384/16384 |       yes |
| Robertson | 16384 |    334x |  43.284 ms | 0.02% |  43.271 ms | 0.01% |    334x |  43.266 ms | 16384/16384 |       yes |
|        E5 | 65536 |     54x | 278.733 ms | 0.13% | 278.719 ms | 0.13% |     54x | 278.570 ms | 65536/65536 |       yes |
| Robertson | 65536 |    147x | 102.138 ms | 0.11% | 102.124 ms | 0.11% |    147x | 102.120 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    584x | 1.124 ms | 0.49% | 1.111 ms | 0.48% | 944.229M |    584x |  1.117 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |     10x | 1.116 ms | 0.11% | 1.102 ms | 0.00% | 951.673M |    478x |  1.111 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    330x | 1.189 ms | 0.32% | 1.176 ms | 0.32% | 891.859M |    446x |  1.177 ms |           0 |    PASS |
|            Random |   call |   1048576 |    430x | 1.727 ms | 1.05% | 1.714 ms | 1.06% | 611.826M |    430x |  1.716 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    428x | 1.727 ms | 1.15% | 1.713 ms | 1.05% | 611.950M |    428x |  1.716 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    438x | 1.715 ms | 1.02% | 1.702 ms | 1.02% | 616.080M |    438x |  1.703 ms |           0 |    PASS |
