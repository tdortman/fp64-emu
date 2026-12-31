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
Run:  [1/37] ablation_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 13.982233ms GPU, 14.555492ms CPU, 4.31s total GPU, 4.50s total wall, 308x 
Run:  [2/37] ablation_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 23.762220ms GPU, 24.488548ms CPU, 8.55s total GPU, 8.84s total wall, 360x 
Run:  [3/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 8.993734ms GPU, 9.585531ms CPU, 4.73s total GPU, 5.08s total wall, 526x 
Run:  [4/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 16.332296ms GPU, 17.087550ms CPU, 6.24s total GPU, 6.55s total wall, 382x 
Run:  [5/37] ablation_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 21.033850ms GPU, 21.607967ms CPU, 7.87s total GPU, 8.11s total wall, 374x 
Run:  [6/37] ablation_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 40.473303ms GPU, 41.199411ms CPU, 14.73s total GPU, 15.02s total wall, 364x 
Run:  [7/37] ablation_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 27.514196ms GPU, 28.107990ms CPU, 13.59s total GPU, 13.92s total wall, 494x 
Run:  [8/37] ablation_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 43.348842ms GPU, 44.095267ms CPU, 14.74s total GPU, 15.01s total wall, 340x 
Run:  [9/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64_Packed]
Pass: Cold: 19.439857ms GPU, 20.012995ms CPU, 8.13s total GPU, 8.39s total wall, 418x 
Run:  [10/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64_Packed]
Pass: Cold: 33.683310ms GPU, 34.407911ms CPU, 14.69s total GPU, 15.03s total wall, 436x 
Run:  [11/37] ablation_burrau [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 512.326894ms GPU, 512.343186ms CPU, 15.37s total GPU, 15.37s total wall, 30x 
Pass: Batch: 512.450476ms GPU, 15.37s total GPU, 15.37s total wall, 30x
Run:  [12/37] ablation_burrau [Device=0 Method=Native_FP64]
Pass: Cold: 227.263022ms GPU, 227.277852ms CPU, 15.00s total GPU, 15.00s total wall, 66x 
Pass: Batch: 225.905759ms GPU, 14.91s total GPU, 14.91s total wall, 66x
Run:  [13/37] ablation_burrau [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 746.918716ms GPU, 746.935129ms CPU, 15.69s total GPU, 15.69s total wall, 21x 
Pass: Batch: 746.394525ms GPU, 15.67s total GPU, 15.67s total wall, 21x
Run:  [14/37] ablation_burrau [Device=0 Method=uFP64_Packed]
Pass: Cold: 320.323015ms GPU, 320.338132ms CPU, 15.06s total GPU, 15.06s total wall, 47x 
Pass: Batch: 320.745435ms GPU, 15.08s total GPU, 15.08s total wall, 47x
Run:  [15/37] ablation_burrau [Device=0 Method=uFP64]
Pass: Cold: 169.598872ms GPU, 169.613039ms CPU, 15.09s total GPU, 15.10s total wall, 89x 
Pass: Batch: 169.628371ms GPU, 15.10s total GPU, 15.10s total wall, 89x
Run:  [16/37] ablation_npb_ep [Device=0 Method=Native_FP64]
Pass: Cold: 74.465478ms GPU, 74.480269ms CPU, 15.04s total GPU, 15.06s total wall, 202x 
Pass: Batch: 74.336865ms GPU, 15.02s total GPU, 15.02s total wall, 202x
Run:  [17/37] ablation_npb_ep [Device=0 Method=uFP64_Packed]
Pass: Cold: 79.659925ms GPU, 79.675170ms CPU, 15.06s total GPU, 15.07s total wall, 189x 
Pass: Batch: 79.732351ms GPU, 15.07s total GPU, 15.07s total wall, 189x
Run:  [18/37] ablation_npb_ep [Device=0 Method=uFP64]
Pass: Cold: 36.057940ms GPU, 36.071457ms CPU, 15.00s total GPU, 15.03s total wall, 416x 
Pass: Batch: 36.104629ms GPU, 15.02s total GPU, 15.02s total wall, 416x
Run:  [19/37] ablation_npb_ep [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 103.234938ms GPU, 103.248855ms CPU, 15.07s total GPU, 15.08s total wall, 146x 
Pass: Batch: 103.304757ms GPU, 15.08s total GPU, 15.08s total wall, 146x
Run:  [20/37] ablation_npb_ep [Device=0 Method=SoftFloat]
Pass: Cold: 134.006015ms GPU, 134.019830ms CPU, 15.01s total GPU, 15.02s total wall, 112x 
Pass: Batch: 134.018012ms GPU, 15.01s total GPU, 15.01s total wall, 112x
Run:  [21/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=Native_FP64]
Pass: Cold: 39.149216ms GPU, 39.163373ms CPU, 14.99s total GPU, 15.02s total wall, 383x 
Pass: Batch: 39.011945ms GPU, 14.94s total GPU, 14.94s total wall, 383x
Run:  [22/37] ablation_stiff_ode [Device=0 Problem=E5 Method=Native_FP64]
Pass: Cold: 104.173731ms GPU, 104.187741ms CPU, 15.00s total GPU, 15.01s total wall, 144x 
Pass: Batch: 104.170363ms GPU, 15.00s total GPU, 15.00s total wall, 144x
Run:  [23/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_AoS]
Pass: Cold: 40.278954ms GPU, 40.293155ms CPU, 14.98s total GPU, 15.01s total wall, 372x 
Pass: Batch: 40.288295ms GPU, 14.99s total GPU, 14.99s total wall, 372x
Run:  [24/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_AoS]
Pass: Cold: 106.611545ms GPU, 106.625767ms CPU, 15.03s total GPU, 15.04s total wall, 141x 
Pass: Batch: 106.629189ms GPU, 15.03s total GPU, 15.03s total wall, 141x
Run:  [25/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64]
Pass: Cold: 41.352663ms GPU, 41.367499ms CPU, 15.01s total GPU, 15.04s total wall, 363x 
Pass: Batch: 41.355258ms GPU, 15.01s total GPU, 15.01s total wall, 363x
Run:  [26/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64]
Pass: Cold: 112.175050ms GPU, 112.189342ms CPU, 15.03s total GPU, 15.04s total wall, 134x 
Pass: Batch: 112.165083ms GPU, 15.03s total GPU, 15.03s total wall, 134x
Run:  [27/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_Packed]
Pass: Cold: 102.405489ms GPU, 102.419630ms CPU, 15.05s total GPU, 15.06s total wall, 147x 
Pass: Batch: 102.229705ms GPU, 15.03s total GPU, 15.03s total wall, 147x
Run:  [28/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_Packed]
Pass: Cold: 331.829379ms GPU, 331.844854ms CPU, 15.26s total GPU, 15.27s total wall, 46x 
Pass: Batch: 331.811577ms GPU, 15.26s total GPU, 15.26s total wall, 46x
Run:  [29/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=CCCL_fp64emu_high]
Pass: Cold: 85.232320ms GPU, 85.246375ms CPU, 15.00s total GPU, 15.01s total wall, 176x 
Pass: Batch: 85.116512ms GPU, 14.98s total GPU, 14.98s total wall, 176x
Run:  [30/37] ablation_stiff_ode [Device=0 Problem=E5 Method=CCCL_fp64emu_high]
Pass: Cold: 237.750991ms GPU, 237.765822ms CPU, 15.22s total GPU, 15.22s total wall, 64x 
Pass: Batch: 237.662059ms GPU, 15.21s total GPU, 15.21s total wall, 64x
Run:  [31/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=SoftFloat]
Pass: Cold: 90.532198ms GPU, 90.546522ms CPU, 15.03s total GPU, 15.04s total wall, 166x 
Pass: Batch: 90.507419ms GPU, 15.02s total GPU, 15.02s total wall, 166x
Run:  [32/37] ablation_stiff_ode [Device=0 Problem=E5 Method=SoftFloat]
Pass: Cold: 369.683257ms GPU, 369.698476ms CPU, 15.16s total GPU, 15.16s total wall, 41x 
Pass: Batch: 369.572389ms GPU, 15.15s total GPU, 15.15s total wall, 41x
Run:  [33/37] ablation_orient2d [Device=0 Method=SoftFloat]
Pass: Cold: 1.129781ms GPU, 1.142865ms CPU, 0.43s total GPU, 0.46s total wall, 384x 
Pass: Batch: 1.126785ms GPU, 0.52s total GPU, 0.52s total wall, 465x
Run:  [34/37] ablation_orient2d [Device=0 Method=uFP64_Packed]
Pass: Cold: 1.547526ms GPU, 1.560908ms CPU, 0.53s total GPU, 0.55s total wall, 344x 
Pass: Batch: 1.345467ms GPU, 0.52s total GPU, 0.52s total wall, 386x
Run:  [35/37] ablation_orient2d [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 0.999577ms GPU, 1.012849ms CPU, 0.36s total GPU, 0.39s total wall, 362x 
Pass: Batch: 0.911642ms GPU, 0.52s total GPU, 0.52s total wall, 574x
Run:  [36/37] ablation_orient2d [Device=0 Method=uFP64]
Pass: Cold: 0.669526ms GPU, 0.683134ms CPU, 0.23s total GPU, 0.25s total wall, 338x 
Pass: Batch: 0.600750ms GPU, 0.52s total GPU, 0.52s total wall, 869x
Run:  [37/37] ablation_orient2d [Device=0 Method=Native_FP64]
Pass: Cold: 0.585572ms GPU, 0.598748ms CPU, 0.20s total GPU, 0.22s total wall, 342x 
Pass: Batch: 0.578718ms GPU, 0.52s total GPU, 0.52s total wall, 899x
```

# Benchmark Results

## ablation_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload |      Method       | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |    Exact    | Bit-Exact |
|----------|-------------------|-----------|---------|-----------|-------|-----------|-------|----------|-------------|-----------|
|   LJ_32k |       Native_FP64 |   3200000 |    308x | 14.555 ms | 0.15% | 13.982 ms | 0.02% | 228.862M | 32000/32000 |       yes |
|  EAM_32k |       Native_FP64 |   3200000 |    360x | 24.489 ms | 0.11% | 23.762 ms | 0.01% | 134.668M | 32000/32000 |       yes |
|   LJ_32k |             uFP64 |   3200000 |    526x |  9.586 ms | 0.42% |  8.994 ms | 0.38% | 355.803M | 32000/32000 |       yes |
|  EAM_32k |             uFP64 |   3200000 |    382x | 17.088 ms | 0.22% | 16.332 ms | 0.19% | 195.931M | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_high |   3200000 |    374x | 21.608 ms | 0.11% | 21.034 ms | 0.04% | 152.136M | 32000/32000 |       yes |
|  EAM_32k | CCCL_fp64emu_high |   3200000 |    364x | 41.199 ms | 0.14% | 40.473 ms | 0.13% |  79.064M | 32000/32000 |       yes |
|   LJ_32k |         SoftFloat |   3200000 |    494x | 28.108 ms | 0.23% | 27.514 ms | 0.23% | 116.304M | 32000/32000 |       yes |
|  EAM_32k |         SoftFloat |   3200000 |    340x | 44.095 ms | 0.09% | 43.349 ms | 0.07% |  73.820M | 32000/32000 |       yes |
|   LJ_32k |      uFP64_Packed |   3200000 |    418x | 20.013 ms | 0.11% | 19.440 ms | 0.06% | 164.610M | 32000/32000 |       yes |
|  EAM_32k |      uFP64_Packed |   3200000 |    436x | 34.408 ms | 0.09% | 33.683 ms | 0.06% |  95.003M | 32000/32000 |       yes |

## ablation_burrau

### [0] NVIDIA GeForce RTX 5090

|      Method       | TrajSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| CCCL_fp64emu_high | 573440000 |     30x | 512.343 ms | 0.02% | 512.327 ms | 0.02% |   1.119G |     30x | 512.450 ms | 16384/16384 |       yes |
|       Native_FP64 | 573440000 |     66x | 227.278 ms | 0.23% | 227.263 ms | 0.23% |   2.523G |     66x | 225.906 ms | 16384/16384 |       yes |
|  SoftFloat_Inline | 573440000 |     21x | 746.935 ms | 0.09% | 746.919 ms | 0.09% | 767.741M |     21x | 746.395 ms | 16384/16384 |       yes |
|      uFP64_Packed | 573440000 |     47x | 320.338 ms | 0.03% | 320.323 ms | 0.03% |   1.790G |     47x | 320.745 ms | 16384/16384 |       yes |
|             uFP64 | 573440000 |     89x | 169.613 ms | 0.07% | 169.599 ms | 0.07% |   3.381G |     89x | 169.628 ms | 16384/16384 |       yes |

## ablation_npb_ep

### [0] NVIDIA GeForce RTX 5090

|      Method       |   Pairs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Sum Err | Bit-Exact |
|-------------------|------------|---------|------------|-------|------------|-------|---------|---------|------------|---------|-----------|
|       Native_FP64 | 1073741824 |    202x |  74.480 ms | 0.25% |  74.465 ms | 0.25% | 14.419G |    202x |  74.337 ms | 4.5e-13 |       yes |
|      uFP64_Packed | 1073741824 |    189x |  79.675 ms | 0.18% |  79.660 ms | 0.18% | 13.479G |    189x |  79.732 ms | 4.5e-13 |       yes |
|             uFP64 | 1073741824 |    416x |  36.071 ms | 0.21% |  36.058 ms | 0.21% | 29.778G |    416x |  36.105 ms | 4.5e-13 |       yes |
| CCCL_fp64emu_high | 1073741824 |    146x | 103.249 ms | 0.08% | 103.235 ms | 0.08% | 10.401G |    146x | 103.305 ms | 4.5e-13 |       yes |
|         SoftFloat | 1073741824 |    112x | 134.020 ms | 0.07% | 134.006 ms | 0.07% |  8.013G |    112x | 134.018 ms | 4.5e-13 |       yes |

## ablation_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  |      Method       | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-----------|-------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| Robertson |       Native_FP64 | 65536 |    383x |  39.163 ms | 0.25% |  39.149 ms | 0.25% |   1.674M |    383x |  39.012 ms | 65536/65536 |       yes |
|        E5 |       Native_FP64 | 65536 |    144x | 104.188 ms | 0.01% | 104.174 ms | 0.01% | 629.103K |    144x | 104.170 ms | 65536/65536 |       yes |
| Robertson |         uFP64_AoS | 65536 |    372x |  40.293 ms | 0.42% |  40.279 ms | 0.42% |   1.627M |    372x |  40.288 ms | 65536/65536 |       yes |
|        E5 |         uFP64_AoS | 65536 |    141x | 106.626 ms | 0.18% | 106.612 ms | 0.18% | 614.718K |    141x | 106.629 ms | 65536/65536 |       yes |
| Robertson |             uFP64 | 65536 |    363x |  41.367 ms | 0.40% |  41.353 ms | 0.40% |   1.585M |    363x |  41.355 ms | 65536/65536 |       yes |
|        E5 |             uFP64 | 65536 |    134x | 112.189 ms | 0.22% | 112.175 ms | 0.22% | 584.230K |    134x | 112.165 ms | 65536/65536 |       yes |
| Robertson |      uFP64_Packed | 65536 |    147x | 102.420 ms | 0.56% | 102.405 ms | 0.56% | 639.966K |    147x | 102.230 ms | 65536/65536 |       yes |
|        E5 |      uFP64_Packed | 65536 |     46x | 331.845 ms | 0.35% | 331.829 ms | 0.35% | 197.499K |     46x | 331.812 ms | 65536/65536 |       yes |
| Robertson | CCCL_fp64emu_high | 65536 |    176x |  85.246 ms | 0.33% |  85.232 ms | 0.33% | 768.910K |    176x |  85.117 ms | 65536/65536 |       yes |
|        E5 | CCCL_fp64emu_high | 65536 |     64x | 237.766 ms | 0.40% | 237.751 ms | 0.40% | 275.650K |     64x | 237.662 ms | 65536/65536 |       yes |
| Robertson |         SoftFloat | 65536 |    166x |  90.547 ms | 0.24% |  90.532 ms | 0.24% | 723.897K |    166x |  90.507 ms | 65536/65536 |       yes |
|        E5 |         SoftFloat | 65536 |     41x | 369.698 ms | 0.13% | 369.683 ms | 0.13% | 177.276K |     41x | 369.572 ms | 65536/65536 |       yes |

## ablation_orient2d

### [0] NVIDIA GeForce RTX 5090

|      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------|-----------|
|         SoftFloat |   1048576 |    384x |   1.143 ms | 0.52% |   1.130 ms | 0.52% | 928.124M |    465x |   1.127 ms |     0 |       yes |
|      uFP64_Packed |   1048576 |    344x |   1.561 ms | 0.68% |   1.548 ms | 0.68% | 677.582M |    386x |   1.345 ms |     0 |       yes |
| CCCL_fp64emu_high |   1048576 |    362x |   1.013 ms | 0.69% | 999.577 us | 0.72% |   1.049G |    574x | 911.642 us |  2954 |        no |
|             uFP64 |   1048576 |    338x | 683.134 us | 0.59% | 669.526 us | 0.59% |   1.566G |    869x | 600.750 us |     0 |       yes |
|       Native_FP64 |   1048576 |    342x | 598.748 us | 0.53% | 585.572 us | 0.51% |   1.791G |    899x | 578.718 us |     0 |       yes |
