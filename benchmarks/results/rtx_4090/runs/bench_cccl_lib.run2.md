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
Pass: Cold: 1.184445ms GPU, 1.210722ms CPU, 0.44s total GPU, 0.48s total wall, 372x 
Pass: Batch: 1.185044ms GPU, 0.52s total GPU, 0.52s total wall, 442x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 1.043124ms GPU, 1.068700ms CPU, 0.41s total GPU, 0.45s total wall, 390x 
Pass: Batch: 1.041469ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 2.377772ms GPU, 2.406214ms CPU, 1.20s total GPU, 1.26s total wall, 506x 
Pass: Batch: 2.376077ms GPU, 1.20s total GPU, 1.20s total wall, 506x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.461828ms GPU, 0.487661ms CPU, 0.25s total GPU, 0.31s total wall, 534x 
Pass: Batch: 0.460738ms GPU, 0.52s total GPU, 0.52s total wall, 1127x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.495350ms GPU, 0.519912ms CPU, 0.17s total GPU, 0.21s total wall, 350x 
Pass: Batch: 0.493691ms GPU, 0.52s total GPU, 0.52s total wall, 1051x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.956597ms GPU, 0.981654ms CPU, 0.30s total GPU, 0.34s total wall, 318x 
Pass: Batch: 0.955186ms GPU, 0.52s total GPU, 0.52s total wall, 546x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 42.091991ms GPU, 43.109952ms CPU, 14.65s total GPU, 15.04s total wall, 348x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 76.009932ms GPU, 77.293656ms CPU, 14.75s total GPU, 15.02s total wall, 194x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 185.378380ms GPU, 185.413839ms CPU, 15.02s total GPU, 15.03s total wall, 81x 
Pass: Batch: 185.846424ms GPU, 15.05s total GPU, 15.05s total wall, 81x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 930.662224ms GPU, 930.713457ms CPU, 15.82s total GPU, 15.82s total wall, 17x 
Pass: Batch: 930.487628ms GPU, 15.82s total GPU, 15.82s total wall, 17x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 121.668454ms GPU, 121.700574ms CPU, 15.09s total GPU, 15.10s total wall, 124x 
Pass: Batch: 121.669711ms GPU, 15.09s total GPU, 15.09s total wall, 124x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 45.503743ms GPU, 45.532363ms CPU, 14.97s total GPU, 15.01s total wall, 329x 
Pass: Batch: 45.498780ms GPU, 14.97s total GPU, 14.97s total wall, 329x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 308.751784ms GPU, 308.783597ms CPU, 15.13s total GPU, 15.13s total wall, 49x 
Pass: Batch: 309.213003ms GPU, 15.15s total GPU, 15.15s total wall, 49x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 109.820831ms GPU, 109.848639ms CPU, 15.05s total GPU, 15.06s total wall, 137x 
Pass: Batch: 109.803884ms GPU, 15.04s total GPU, 15.04s total wall, 137x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.810291ms GPU, 1.835264ms CPU, 0.55s total GPU, 0.57s total wall, 302x 
Pass: Batch: 1.803646ms GPU, 0.54s total GPU, 0.54s total wall, 302x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.811157ms GPU, 1.836077ms CPU, 0.61s total GPU, 0.64s total wall, 336x 
Pass: Batch: 1.805885ms GPU, 0.61s total GPU, 0.61s total wall, 336x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.913977ms GPU, 1.940419ms CPU, 0.93s total GPU, 0.97s total wall, 486x 
Pass: Batch: 1.908409ms GPU, 0.93s total GPU, 0.93s total wall, 486x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 2.180239ms GPU, 2.204567ms CPU, 1.84s total GPU, 1.91s total wall, 842x 
Pass: Batch: 2.172130ms GPU, 1.83s total GPU, 1.83s total wall, 842x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 2.192182ms GPU, 2.216529ms CPU, 1.46s total GPU, 1.52s total wall, 666x 
Pass: Batch: 2.178030ms GPU, 1.45s total GPU, 1.45s total wall, 666x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 2.174216ms GPU, 2.199116ms CPU, 0.86s total GPU, 0.90s total wall, 396x 
Pass: Batch: 2.167177ms GPU, 0.86s total GPU, 0.86s total wall, 396x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA GeForce RTX 4090

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    372x |   1.211 ms | 0.81% |   1.184 ms | 0.11% | 247.881G |    442x |   1.185 ms |
|   mul | 293601280 |    390x |   1.069 ms | 0.69% |   1.043 ms | 0.05% | 281.464G |    502x |   1.041 ms |
|   fma | 293601280 |    506x |   2.406 ms | 0.47% |   2.378 ms | 0.03% | 123.477G |    506x |   2.376 ms |
|   div |  73400320 |    534x | 487.661 us | 1.25% | 461.828 us | 0.10% | 158.934G |   1127x | 460.738 us |
|  sqrt |  73400320 |    350x | 519.912 us | 1.11% | 495.350 us | 0.12% | 148.179G |   1051x | 493.691 us |
| rsqrt |  73400320 |    318x | 981.654 us | 0.68% | 956.597 us | 0.07% |  76.731G |    546x | 955.186 us |

## bench_cccl_lib_minimd

### [0] NVIDIA GeForce RTX 4090

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    348x | 43.110 ms | 0.06% | 42.092 ms | 0.05% | 32000/32000 |       yes |
|  EAM_32k |    194x | 77.294 ms | 0.05% | 76.010 ms | 0.03% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA GeForce RTX 4090

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |     81x | 185.414 ms | 0.04% | 185.378 ms | 0.04% | 11.584G |     81x | 185.846 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA GeForce RTX 4090

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     17x | 930.713 ms | 0.04% | 930.662 ms | 0.04% |     17x | 930.488 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA GeForce RTX 4090

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    124x | 121.701 ms | 0.01% | 121.668 ms | 0.01% |    124x | 121.670 ms | 16384/16384 |       yes |
| Robertson | 16384 |    329x |  45.532 ms | 0.02% |  45.504 ms | 0.01% |    329x |  45.499 ms | 16384/16384 |       yes |
|        E5 | 65536 |     49x | 308.784 ms | 0.03% | 308.752 ms | 0.03% |     49x | 309.213 ms | 65536/65536 |       yes |
| Robertson | 65536 |    137x | 109.849 ms | 0.08% | 109.821 ms | 0.08% |    137x | 109.804 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA GeForce RTX 4090

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    302x | 1.835 ms | 0.38% | 1.810 ms | 0.05% | 579.231M |    302x |  1.804 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    336x | 1.836 ms | 0.38% | 1.811 ms | 0.05% | 578.954M |    336x |  1.806 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    486x | 1.940 ms | 0.17% | 1.914 ms | 0.04% | 547.852M |    486x |  1.908 ms |           0 |    PASS |
|            Random |   call |   1048576 |    842x | 2.205 ms | 1.06% | 2.180 ms | 1.05% | 480.945M |    842x |  2.172 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    666x | 2.217 ms | 0.64% | 2.192 ms | 0.61% | 478.325M |    666x |  2.178 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    396x | 2.199 ms | 0.45% | 2.174 ms | 0.34% | 482.278M |    396x |  2.167 ms |           0 |    PASS |
