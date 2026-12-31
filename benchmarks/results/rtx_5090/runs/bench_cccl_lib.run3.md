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
Pass: Cold: 0.728414ms GPU, 0.741892ms CPU, 0.53s total GPU, 0.59s total wall, 730x 
Pass: Batch: 0.730053ms GPU, 0.53s total GPU, 0.53s total wall, 730x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 0.758470ms GPU, 0.771914ms CPU, 0.28s total GPU, 0.30s total wall, 364x 
Pass: Batch: 0.755883ms GPU, 0.52s total GPU, 0.52s total wall, 687x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 1.672977ms GPU, 1.686594ms CPU, 0.99s total GPU, 1.03s total wall, 590x 
Pass: Batch: 1.678732ms GPU, 0.99s total GPU, 0.99s total wall, 590x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.376739ms GPU, 0.390311ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.371048ms GPU, 0.51s total GPU, 0.51s total wall, 1384x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.344065ms GPU, 0.358162ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.340348ms GPU, 0.52s total GPU, 0.52s total wall, 1524x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.715072ms GPU, 0.728626ms CPU, 0.24s total GPU, 0.27s total wall, 338x 
Pass: Batch: 0.713353ms GPU, 0.52s total GPU, 0.52s total wall, 726x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 30.790315ms GPU, 31.369584ms CPU, 14.35s total GPU, 14.65s total wall, 466x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 53.616417ms GPU, 54.342995ms CPU, 14.80s total GPU, 15.02s total wall, 276x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 135.586639ms GPU, 135.600481ms CPU, 15.05s total GPU, 15.06s total wall, 111x 
Pass: Batch: 135.735394ms GPU, 15.07s total GPU, 15.07s total wall, 111x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 641.768018ms GPU, 641.782590ms CPU, 15.40s total GPU, 15.40s total wall, 24x 
Pass: Batch: 641.707049ms GPU, 15.40s total GPU, 15.40s total wall, 24x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 115.932056ms GPU, 115.945787ms CPU, 15.07s total GPU, 15.08s total wall, 130x 
Pass: Batch: 115.927192ms GPU, 15.07s total GPU, 15.07s total wall, 130x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 43.273461ms GPU, 43.286701ms CPU, 15.02s total GPU, 15.04s total wall, 347x 
Pass: Batch: 43.268794ms GPU, 15.01s total GPU, 15.01s total wall, 347x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 278.695216ms GPU, 278.709556ms CPU, 15.05s total GPU, 15.05s total wall, 54x 
Pass: Batch: 278.727888ms GPU, 15.05s total GPU, 15.05s total wall, 54x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 102.098882ms GPU, 102.112439ms CPU, 15.01s total GPU, 15.02s total wall, 147x 
Pass: Batch: 102.120874ms GPU, 15.01s total GPU, 15.01s total wall, 147x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.112963ms GPU, 1.126664ms CPU, 0.62s total GPU, 0.66s total wall, 558x 
Pass: Batch: 1.117435ms GPU, 0.62s total GPU, 0.62s total wall, 558x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.114646ms GPU, 1.127576ms CPU, 0.53s total GPU, 0.56s total wall, 476x 
Pass: Batch: 1.117466ms GPU, 0.53s total GPU, 0.53s total wall, 476x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.176215ms GPU, 1.189467ms CPU, 0.40s total GPU, 0.42s total wall, 336x 
Pass: Batch: 1.177112ms GPU, 0.52s total GPU, 0.52s total wall, 445x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 1.716019ms GPU, 1.729221ms CPU, 0.77s total GPU, 0.80s total wall, 450x 
Pass: Batch: 1.717598ms GPU, 0.77s total GPU, 0.77s total wall, 450x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 1.716200ms GPU, 1.729746ms CPU, 0.76s total GPU, 0.78s total wall, 440x 
Pass: Batch: 1.717180ms GPU, 0.76s total GPU, 0.76s total wall, 440x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 1.702409ms GPU, 1.715555ms CPU, 0.74s total GPU, 0.77s total wall, 436x 
Pass: Batch: 1.704147ms GPU, 0.74s total GPU, 0.74s total wall, 436x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA GeForce RTX 5090

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    730x | 741.892 us | 0.58% | 728.414 us | 0.58% | 403.069G |    730x | 730.053 us |
|   mul | 293601280 |    364x | 771.914 us | 0.22% | 758.470 us | 0.18% | 387.097G |    687x | 755.883 us |
|   fma | 293601280 |    590x |   1.687 ms | 0.20% |   1.673 ms | 0.21% | 175.496G |    590x |   1.679 ms |
|   div |  73400320 |     22x | 390.311 us | 0.25% | 376.739 us | 0.12% | 194.831G |   1384x | 371.048 us |
|  sqrt |  73400320 |     22x | 358.162 us | 0.27% | 344.065 us | 0.00% | 213.332G |   1524x | 340.348 us |
| rsqrt |  73400320 |    338x | 728.626 us | 0.17% | 715.072 us | 0.13% | 102.647G |    726x | 713.353 us |

## bench_cccl_lib_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    466x | 31.370 ms | 0.17% | 30.790 ms | 0.15% | 32000/32000 |       yes |
|  EAM_32k |    276x | 54.343 ms | 0.07% | 53.616 ms | 0.06% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA GeForce RTX 5090

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |    111x | 135.600 ms | 0.12% | 135.587 ms | 0.12% | 15.838G |    111x | 135.735 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA GeForce RTX 5090

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     24x | 641.783 ms | 0.02% | 641.768 ms | 0.02% |     24x | 641.707 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    130x | 115.946 ms | 0.01% | 115.932 ms | 0.01% |    130x | 115.927 ms | 16384/16384 |       yes |
| Robertson | 16384 |    347x |  43.287 ms | 0.02% |  43.273 ms | 0.02% |    347x |  43.269 ms | 16384/16384 |       yes |
|        E5 | 65536 |     54x | 278.710 ms | 0.12% | 278.695 ms | 0.12% |     54x | 278.728 ms | 65536/65536 |       yes |
| Robertson | 65536 |    147x | 102.112 ms | 0.11% | 102.099 ms | 0.11% |    147x | 102.121 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    558x | 1.127 ms | 0.69% | 1.113 ms | 0.68% | 942.148M |    558x |  1.117 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    476x | 1.128 ms | 0.52% | 1.115 ms | 0.52% | 940.726M |    476x |  1.117 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    336x | 1.189 ms | 0.38% | 1.176 ms | 0.39% | 891.483M |    445x |  1.177 ms |           0 |    PASS |
|            Random |   call |   1048576 |    450x | 1.729 ms | 1.05% | 1.716 ms | 1.06% | 611.051M |    450x |  1.718 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    440x | 1.730 ms | 1.06% | 1.716 ms | 1.08% | 610.987M |    440x |  1.717 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    436x | 1.716 ms | 1.04% | 1.702 ms | 1.05% | 615.937M |    436x |  1.704 ms |           0 |    PASS |
