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
Pass: Cold: 1.184744ms GPU, 1.211434ms CPU, 0.45s total GPU, 0.49s total wall, 378x 
Pass: Batch: 1.184782ms GPU, 0.52s total GPU, 0.52s total wall, 441x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 1.043129ms GPU, 1.068532ms CPU, 0.40s total GPU, 0.44s total wall, 380x 
Pass: Batch: 1.041463ms GPU, 0.52s total GPU, 0.52s total wall, 501x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 2.377866ms GPU, 2.409630ms CPU, 0.99s total GPU, 1.04s total wall, 416x 
Pass: Batch: 2.376197ms GPU, 0.99s total GPU, 0.99s total wall, 416x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.461846ms GPU, 0.485768ms CPU, 0.30s total GPU, 0.37s total wall, 652x 
Pass: Batch: 0.460885ms GPU, 0.52s total GPU, 0.52s total wall, 1126x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.495366ms GPU, 0.520403ms CPU, 0.16s total GPU, 0.19s total wall, 316x 
Pass: Batch: 0.493774ms GPU, 0.52s total GPU, 0.52s total wall, 1051x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.956419ms GPU, 0.981392ms CPU, 0.33s total GPU, 0.36s total wall, 340x 
Pass: Batch: 0.955152ms GPU, 0.52s total GPU, 0.52s total wall, 547x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 42.085277ms GPU, 43.098554ms CPU, 14.65s total GPU, 15.03s total wall, 348x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 76.003361ms GPU, 77.286537ms CPU, 14.74s total GPU, 15.01s total wall, 194x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 185.831772ms GPU, 185.863237ms CPU, 15.05s total GPU, 15.06s total wall, 81x 
Pass: Batch: 185.851415ms GPU, 15.05s total GPU, 15.05s total wall, 81x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 930.693686ms GPU, 930.741898ms CPU, 15.82s total GPU, 15.82s total wall, 17x 
Pass: Batch: 930.421893ms GPU, 15.82s total GPU, 15.82s total wall, 17x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 121.692768ms GPU, 121.725881ms CPU, 15.09s total GPU, 15.10s total wall, 124x 
Pass: Batch: 121.697745ms GPU, 15.09s total GPU, 15.09s total wall, 124x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 45.504985ms GPU, 45.533981ms CPU, 14.97s total GPU, 15.01s total wall, 329x 
Pass: Batch: 45.504186ms GPU, 14.97s total GPU, 14.97s total wall, 329x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 309.088339ms GPU, 309.124428ms CPU, 15.15s total GPU, 15.15s total wall, 49x 
Pass: Batch: 309.688288ms GPU, 15.17s total GPU, 15.18s total wall, 49x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 110.043932ms GPU, 110.074169ms CPU, 15.08s total GPU, 15.09s total wall, 137x 
Pass: Batch: 110.012121ms GPU, 15.07s total GPU, 15.07s total wall, 137x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.812857ms GPU, 1.839119ms CPU, 0.58s total GPU, 0.61s total wall, 322x 
Pass: Batch: 1.806883ms GPU, 0.58s total GPU, 0.58s total wall, 322x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.814396ms GPU, 1.841086ms CPU, 0.55s total GPU, 0.57s total wall, 302x 
Pass: Batch: 1.808144ms GPU, 0.55s total GPU, 0.55s total wall, 302x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.918738ms GPU, 1.942527ms CPU, 0.61s total GPU, 0.64s total wall, 320x 
Pass: Batch: 1.912569ms GPU, 0.61s total GPU, 0.61s total wall, 320x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 2.160341ms GPU, 2.184366ms CPU, 0.73s total GPU, 0.76s total wall, 338x 
Pass: Batch: 2.179893ms GPU, 0.74s total GPU, 0.74s total wall, 338x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 2.186899ms GPU, 2.211692ms CPU, 1.51s total GPU, 1.57s total wall, 690x 
Pass: Batch: 2.178459ms GPU, 1.50s total GPU, 1.50s total wall, 690x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 2.177845ms GPU, 2.202327ms CPU, 1.51s total GPU, 1.57s total wall, 694x 
Pass: Batch: 2.163554ms GPU, 1.50s total GPU, 1.50s total wall, 694x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA GeForce RTX 4090

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    378x |   1.211 ms | 1.23% |   1.185 ms | 0.12% | 247.818G |    441x |   1.185 ms |
|   mul | 293601280 |    380x |   1.069 ms | 0.65% |   1.043 ms | 0.05% | 281.462G |    501x |   1.041 ms |
|   fma | 293601280 |    416x |   2.410 ms | 0.59% |   2.378 ms | 0.03% | 123.473G |    416x |   2.376 ms |
|   div |  73400320 |    652x | 485.768 us | 0.72% | 461.846 us | 0.10% | 158.928G |   1126x | 460.885 us |
|  sqrt |  73400320 |    316x | 520.403 us | 1.54% | 495.366 us | 0.12% | 148.174G |   1051x | 493.774 us |
| rsqrt |  73400320 |    340x | 981.392 us | 0.51% | 956.419 us | 0.07% |  76.745G |    547x | 955.152 us |

## bench_cccl_lib_minimd

### [0] NVIDIA GeForce RTX 4090

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    348x | 43.099 ms | 0.05% | 42.085 ms | 0.04% | 32000/32000 |       yes |
|  EAM_32k |    194x | 77.287 ms | 0.04% | 76.003 ms | 0.03% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA GeForce RTX 4090

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |     81x | 185.863 ms | 0.01% | 185.832 ms | 0.01% | 11.556G |     81x | 185.851 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA GeForce RTX 4090

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     17x | 930.742 ms | 0.05% | 930.694 ms | 0.05% |     17x | 930.422 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA GeForce RTX 4090

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    124x | 121.726 ms | 0.01% | 121.693 ms | 0.01% |    124x | 121.698 ms | 16384/16384 |       yes |
| Robertson | 16384 |    329x |  45.534 ms | 0.02% |  45.505 ms | 0.00% |    329x |  45.504 ms | 16384/16384 |       yes |
|        E5 | 65536 |     49x | 309.124 ms | 0.15% | 309.088 ms | 0.15% |     49x | 309.688 ms | 65536/65536 |       yes |
| Robertson | 65536 |    137x | 110.074 ms | 0.08% | 110.044 ms | 0.08% |    137x | 110.012 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA GeForce RTX 4090

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    322x | 1.839 ms | 0.54% | 1.813 ms | 0.10% | 578.411M |    322x |  1.807 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    302x | 1.841 ms | 0.55% | 1.814 ms | 0.03% | 577.920M |    302x |  1.808 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    320x | 1.943 ms | 0.13% | 1.919 ms | 0.03% | 546.493M |    320x |  1.913 ms |           0 |    PASS |
|            Random |   call |   1048576 |    338x | 2.184 ms | 0.33% | 2.160 ms | 0.28% | 485.375M |    338x |  2.180 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    690x | 2.212 ms | 1.00% | 2.187 ms | 0.98% | 479.481M |    690x |  2.178 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    694x | 2.202 ms | 0.53% | 2.178 ms | 0.49% | 481.474M |    694x |  2.164 ms |           0 |    PASS |
