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
Pass: Cold: 0.726509ms GPU, 0.740363ms CPU, 0.29s total GPU, 0.32s total wall, 402x 
Pass: Batch: 0.729326ms GPU, 0.52s total GPU, 0.52s total wall, 714x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 0.758082ms GPU, 0.772224ms CPU, 0.25s total GPU, 0.27s total wall, 328x 
Pass: Batch: 0.755605ms GPU, 0.52s total GPU, 0.52s total wall, 689x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 1.671854ms GPU, 1.685694ms CPU, 1.04s total GPU, 1.08s total wall, 620x 
Pass: Batch: 1.677953ms GPU, 1.04s total GPU, 1.04s total wall, 620x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.374656ms GPU, 0.388876ms CPU, 0.16s total GPU, 0.19s total wall, 418x 
Pass: Batch: 0.370836ms GPU, 0.52s total GPU, 0.52s total wall, 1391x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.344157ms GPU, 0.358090ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.340319ms GPU, 0.51s total GPU, 0.51s total wall, 1513x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.715041ms GPU, 0.729190ms CPU, 0.25s total GPU, 0.28s total wall, 354x 
Pass: Batch: 0.713265ms GPU, 0.52s total GPU, 0.52s total wall, 728x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 30.806598ms GPU, 31.435528ms CPU, 14.69s total GPU, 15.03s total wall, 477x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 53.635806ms GPU, 54.427700ms CPU, 14.80s total GPU, 15.04s total wall, 276x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 135.610616ms GPU, 135.625802ms CPU, 15.05s total GPU, 15.06s total wall, 111x 
Pass: Batch: 135.741146ms GPU, 15.07s total GPU, 15.07s total wall, 111x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 641.823708ms GPU, 641.839650ms CPU, 15.40s total GPU, 15.41s total wall, 24x 
Pass: Batch: 641.729474ms GPU, 15.40s total GPU, 15.40s total wall, 24x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 115.945353ms GPU, 115.961242ms CPU, 15.07s total GPU, 15.08s total wall, 130x 
Pass: Batch: 115.834618ms GPU, 15.06s total GPU, 15.06s total wall, 130x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 43.277036ms GPU, 43.291155ms CPU, 14.97s total GPU, 15.00s total wall, 346x 
Pass: Batch: 43.270481ms GPU, 14.97s total GPU, 14.97s total wall, 346x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 278.760769ms GPU, 278.776662ms CPU, 15.05s total GPU, 15.06s total wall, 54x 
Pass: Batch: 278.641251ms GPU, 15.05s total GPU, 15.05s total wall, 54x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 102.118728ms GPU, 102.133503ms CPU, 15.01s total GPU, 15.02s total wall, 147x 
Pass: Batch: 102.125629ms GPU, 15.01s total GPU, 15.01s total wall, 147x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.110993ms GPU, 1.124940ms CPU, 0.68s total GPU, 0.72s total wall, 610x 
Pass: Batch: 1.116868ms GPU, 0.68s total GPU, 0.68s total wall, 610x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.115332ms GPU, 1.129070ms CPU, 0.61s total GPU, 0.65s total wall, 548x 
Pass: Batch: 1.117967ms GPU, 0.61s total GPU, 0.61s total wall, 548x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.179967ms GPU, 1.193540ms CPU, 0.47s total GPU, 0.50s total wall, 398x 
Pass: Batch: 1.177292ms GPU, 0.52s total GPU, 0.52s total wall, 445x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 1.715509ms GPU, 1.729353ms CPU, 0.74s total GPU, 0.77s total wall, 432x 
Pass: Batch: 1.717642ms GPU, 0.74s total GPU, 0.74s total wall, 432x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 1.715513ms GPU, 1.729237ms CPU, 0.72s total GPU, 0.74s total wall, 418x 
Pass: Batch: 1.717532ms GPU, 0.72s total GPU, 0.72s total wall, 418x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 1.703401ms GPU, 1.717273ms CPU, 0.77s total GPU, 0.80s total wall, 452x 
Pass: Batch: 1.704860ms GPU, 0.77s total GPU, 0.77s total wall, 452x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA GeForce RTX 5090

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    402x | 740.363 us | 0.51% | 726.509 us | 0.48% | 404.126G |    714x | 729.326 us |
|   mul | 293601280 |    328x | 772.224 us | 0.23% | 758.082 us | 0.17% | 387.295G |    689x | 755.605 us |
|   fma | 293601280 |    620x |   1.686 ms | 0.20% |   1.672 ms | 0.20% | 175.614G |    620x |   1.678 ms |
|   div |  73400320 |    418x | 388.876 us | 0.42% | 374.656 us | 0.28% | 195.914G |   1391x | 370.836 us |
|  sqrt |  73400320 |     22x | 358.090 us | 0.35% | 344.157 us | 0.13% | 213.276G |   1513x | 340.319 us |
| rsqrt |  73400320 |    354x | 729.190 us | 0.19% | 715.041 us | 0.12% | 102.652G |    728x | 713.265 us |

## bench_cccl_lib_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    477x | 31.436 ms | 0.17% | 30.807 ms | 0.12% | 32000/32000 |       yes |
|  EAM_32k |    276x | 54.428 ms | 0.12% | 53.636 ms | 0.06% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |    111x | 135.626 ms | 0.13% | 135.611 ms | 0.13% | 15.836G |    111x | 135.741 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     24x | 641.840 ms | 0.02% | 641.824 ms | 0.02% |     24x | 641.729 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    130x | 115.961 ms | 0.01% | 115.945 ms | 0.01% |    130x | 115.835 ms | 16384/16384 |       yes |
| Robertson | 16384 |    346x |  43.291 ms | 0.02% |  43.277 ms | 0.02% |    346x |  43.270 ms | 16384/16384 |       yes |
|        E5 | 65536 |     54x | 278.777 ms | 0.12% | 278.761 ms | 0.12% |     54x | 278.641 ms | 65536/65536 |       yes |
| Robertson | 65536 |    147x | 102.134 ms | 0.11% | 102.119 ms | 0.11% |    147x | 102.126 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    610x | 1.125 ms | 0.49% | 1.111 ms | 0.50% | 943.819M |    610x |  1.117 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    548x | 1.129 ms | 0.49% | 1.115 ms | 0.49% | 940.147M |    548x |  1.118 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    398x | 1.194 ms | 0.37% | 1.180 ms | 0.38% | 888.648M |    445x |  1.177 ms |           0 |    PASS |
|            Random |   call |   1048576 |    432x | 1.729 ms | 1.07% | 1.716 ms | 1.09% | 611.233M |    432x |  1.718 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    418x | 1.729 ms | 1.08% | 1.716 ms | 1.09% | 611.232M |    418x |  1.718 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    452x | 1.717 ms | 1.03% | 1.703 ms | 1.04% | 615.578M |    452x |  1.705 ms |           0 |    PASS |
