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
Run:  [1/37] ablation_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 27.514685ms GPU, 28.096156ms CPU, 9.24s total GPU, 9.46s total wall, 336x 
Run:  [2/37] ablation_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 43.288420ms GPU, 44.012893ms CPU, 14.76s total GPU, 15.03s total wall, 341x 
Run:  [3/37] ablation_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 21.136148ms GPU, 21.728391ms CPU, 7.19s total GPU, 7.41s total wall, 340x 
Run:  [4/37] ablation_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 40.516056ms GPU, 41.272665ms CPU, 14.71s total GPU, 15.01s total wall, 363x 
Run:  [5/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64_Packed]
Pass: Cold: 19.450051ms GPU, 20.028394ms CPU, 8.95s total GPU, 9.24s total wall, 460x 
Run:  [6/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64_Packed]
Pass: Cold: 33.693372ms GPU, 34.417595ms CPU, 14.66s total GPU, 15.00s total wall, 435x 
Run:  [7/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 9.050572ms GPU, 9.644728ms CPU, 3.40s total GPU, 3.65s total wall, 376x 
Run:  [8/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 16.524381ms GPU, 17.270695ms CPU, 7.87s total GPU, 8.25s total wall, 476x 
Run:  [9/37] ablation_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 14.052565ms GPU, 14.627205ms CPU, 4.33s total GPU, 4.53s total wall, 308x 
Run:  [10/37] ablation_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 23.879275ms GPU, 24.612089ms CPU, 8.93s total GPU, 9.23s total wall, 374x 
Run:  [11/37] ablation_burrau [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 747.383373ms GPU, 747.399897ms CPU, 15.70s total GPU, 15.70s total wall, 21x 
Pass: Batch: 746.990885ms GPU, 15.69s total GPU, 15.69s total wall, 21x
Run:  [12/37] ablation_burrau [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 512.272384ms GPU, 512.289489ms CPU, 15.37s total GPU, 15.37s total wall, 30x 
Pass: Batch: 512.325441ms GPU, 15.37s total GPU, 15.37s total wall, 30x
Run:  [13/37] ablation_burrau [Device=0 Method=uFP64_Packed]
Pass: Cold: 321.486894ms GPU, 321.500890ms CPU, 15.11s total GPU, 15.11s total wall, 47x 
Pass: Batch: 321.459895ms GPU, 15.11s total GPU, 15.11s total wall, 47x
Run:  [14/37] ablation_burrau [Device=0 Method=uFP64]
Pass: Cold: 169.654284ms GPU, 169.667989ms CPU, 15.10s total GPU, 15.11s total wall, 89x 
Pass: Batch: 169.692915ms GPU, 15.10s total GPU, 15.10s total wall, 89x
Run:  [15/37] ablation_burrau [Device=0 Method=Native_FP64]
Pass: Cold: 227.460003ms GPU, 227.473707ms CPU, 15.01s total GPU, 15.02s total wall, 66x 
Pass: Batch: 225.946807ms GPU, 14.91s total GPU, 14.91s total wall, 66x
Run:  [16/37] ablation_npb_ep [Device=0 Method=SoftFloat]
Pass: Cold: 133.889243ms GPU, 133.903470ms CPU, 15.00s total GPU, 15.00s total wall, 112x 
Pass: Batch: 133.948681ms GPU, 15.00s total GPU, 15.00s total wall, 112x
Run:  [17/37] ablation_npb_ep [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 103.148263ms GPU, 103.162848ms CPU, 15.06s total GPU, 15.07s total wall, 146x 
Pass: Batch: 103.229425ms GPU, 15.07s total GPU, 15.07s total wall, 146x
Run:  [18/37] ablation_npb_ep [Device=0 Method=uFP64_Packed]
Pass: Cold: 79.765798ms GPU, 79.779134ms CPU, 15.00s total GPU, 15.01s total wall, 188x 
Pass: Batch: 79.800528ms GPU, 15.00s total GPU, 15.00s total wall, 188x
Run:  [19/37] ablation_npb_ep [Device=0 Method=uFP64]
Pass: Cold: 36.162090ms GPU, 36.175504ms CPU, 14.97s total GPU, 15.00s total wall, 414x 
Pass: Batch: 36.181503ms GPU, 14.98s total GPU, 14.98s total wall, 414x
Run:  [20/37] ablation_npb_ep [Device=0 Method=Native_FP64]
Pass: Cold: 74.589301ms GPU, 74.602704ms CPU, 14.99s total GPU, 15.01s total wall, 201x 
Pass: Batch: 74.338352ms GPU, 14.94s total GPU, 14.94s total wall, 201x
Run:  [21/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=SoftFloat]
Pass: Cold: 90.514281ms GPU, 90.528639ms CPU, 15.03s total GPU, 15.04s total wall, 166x 
Pass: Batch: 90.677779ms GPU, 15.05s total GPU, 15.05s total wall, 166x
Run:  [22/37] ablation_stiff_ode [Device=0 Problem=E5 Method=SoftFloat]
Pass: Cold: 369.530953ms GPU, 369.545368ms CPU, 15.15s total GPU, 15.15s total wall, 41x 
Pass: Batch: 369.859570ms GPU, 15.16s total GPU, 15.16s total wall, 41x
Run:  [23/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=CCCL_fp64emu_high]
Pass: Cold: 85.261777ms GPU, 85.276373ms CPU, 15.01s total GPU, 15.02s total wall, 176x 
Pass: Batch: 85.268716ms GPU, 15.01s total GPU, 15.01s total wall, 176x
Run:  [24/37] ablation_stiff_ode [Device=0 Problem=E5 Method=CCCL_fp64emu_high]
Pass: Cold: 237.471247ms GPU, 237.485846ms CPU, 15.20s total GPU, 15.20s total wall, 64x 
Pass: Batch: 237.563924ms GPU, 15.20s total GPU, 15.20s total wall, 64x
Run:  [25/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_Packed]
Pass: Cold: 102.302379ms GPU, 102.316498ms CPU, 15.04s total GPU, 15.05s total wall, 147x 
Pass: Batch: 102.239583ms GPU, 15.03s total GPU, 15.03s total wall, 147x
Run:  [26/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_Packed]
Pass: Cold: 330.989564ms GPU, 331.004587ms CPU, 15.23s total GPU, 15.23s total wall, 46x 
Pass: Batch: 330.757270ms GPU, 15.21s total GPU, 15.21s total wall, 46x
Run:  [27/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_AoS]
Pass: Cold: 40.232027ms GPU, 40.245685ms CPU, 15.01s total GPU, 15.03s total wall, 373x 
Pass: Batch: 40.239291ms GPU, 15.01s total GPU, 15.01s total wall, 373x
Run:  [28/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_AoS]
Pass: Cold: 106.668700ms GPU, 106.682802ms CPU, 15.04s total GPU, 15.05s total wall, 141x 
Pass: Batch: 106.703424ms GPU, 15.05s total GPU, 15.05s total wall, 141x
Run:  [29/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64]
Pass: Cold: 41.328152ms GPU, 41.341861ms CPU, 15.00s total GPU, 15.03s total wall, 363x 
Pass: Batch: 41.376672ms GPU, 15.02s total GPU, 15.02s total wall, 363x
Run:  [30/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64]
Pass: Cold: 112.505367ms GPU, 112.519333ms CPU, 15.08s total GPU, 15.09s total wall, 134x 
Pass: Batch: 112.544464ms GPU, 15.08s total GPU, 15.08s total wall, 134x
Run:  [31/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=Native_FP64]
Pass: Cold: 39.013611ms GPU, 39.026918ms CPU, 13.11s total GPU, 13.13s total wall, 336x 
Pass: Batch: 39.009741ms GPU, 13.11s total GPU, 13.11s total wall, 336x
Run:  [32/37] ablation_stiff_ode [Device=0 Problem=E5 Method=Native_FP64]
Pass: Cold: 104.182791ms GPU, 104.196637ms CPU, 15.00s total GPU, 15.01s total wall, 144x 
Pass: Batch: 104.180429ms GPU, 15.00s total GPU, 15.00s total wall, 144x
Run:  [33/37] ablation_orient2d [Device=0 Method=SoftFloat]
Pass: Cold: 1.128944ms GPU, 1.141951ms CPU, 0.43s total GPU, 0.45s total wall, 380x 
Pass: Batch: 1.126710ms GPU, 0.53s total GPU, 0.53s total wall, 466x
Run:  [34/37] ablation_orient2d [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.001676ms GPU, 1.014969ms CPU, 0.38s total GPU, 0.41s total wall, 382x 
Pass: Batch: 0.905929ms GPU, 0.52s total GPU, 0.52s total wall, 576x
Run:  [35/37] ablation_orient2d [Device=0 Method=uFP64_Packed]
Pass: Cold: 1.537902ms GPU, 1.551097ms CPU, 0.60s total GPU, 0.63s total wall, 392x 
Pass: Batch: 1.339322ms GPU, 0.53s total GPU, 0.53s total wall, 393x
Run:  [36/37] ablation_orient2d [Device=0 Method=uFP64]
Pass: Cold: 0.667468ms GPU, 0.680929ms CPU, 0.34s total GPU, 0.37s total wall, 502x 
Pass: Batch: 0.599305ms GPU, 0.52s total GPU, 0.52s total wall, 865x
Run:  [37/37] ablation_orient2d [Device=0 Method=Native_FP64]
Pass: Cold: 0.583385ms GPU, 0.596440ms CPU, 0.21s total GPU, 0.23s total wall, 354x 
Pass: Batch: 0.578145ms GPU, 0.52s total GPU, 0.52s total wall, 903x
```

# Benchmark Results

## ablation_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload |      Method       | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |    Exact    | Bit-Exact |
|----------|-------------------|-----------|---------|-----------|-------|-----------|-------|----------|-------------|-----------|
|   LJ_32k |         SoftFloat |   3200000 |    336x | 28.096 ms | 0.46% | 27.515 ms | 0.18% | 116.302M | 32000/32000 |       yes |
|  EAM_32k |         SoftFloat |   3200000 |    341x | 44.013 ms | 0.21% | 43.288 ms | 0.21% |  73.923M | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_high |   3200000 |    340x | 21.728 ms | 0.10% | 21.136 ms | 0.03% | 151.399M | 32000/32000 |       yes |
|  EAM_32k | CCCL_fp64emu_high |   3200000 |    363x | 41.273 ms | 0.07% | 40.516 ms | 0.04% |  78.981M | 32000/32000 |       yes |
|   LJ_32k |      uFP64_Packed |   3200000 |    460x | 20.028 ms | 0.12% | 19.450 ms | 0.06% | 164.524M | 32000/32000 |       yes |
|  EAM_32k |      uFP64_Packed |   3200000 |    435x | 34.418 ms | 0.09% | 33.693 ms | 0.06% |  94.974M | 32000/32000 |       yes |
|   LJ_32k |             uFP64 |   3200000 |    376x |  9.645 ms | 0.21% |  9.051 ms | 0.07% | 353.569M | 32000/32000 |       yes |
|  EAM_32k |             uFP64 |   3200000 |    476x | 17.271 ms | 0.24% | 16.524 ms | 0.23% | 193.653M | 32000/32000 |       yes |
|   LJ_32k |       Native_FP64 |   3200000 |    308x | 14.627 ms | 0.18% | 14.053 ms | 0.05% | 227.716M | 32000/32000 |       yes |
|  EAM_32k |       Native_FP64 |   3200000 |    374x | 24.612 ms | 0.14% | 23.879 ms | 0.06% | 134.007M | 32000/32000 |       yes |

## ablation_burrau

### [0] NVIDIA GeForce RTX 5090

|      Method       | TrajSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
|  SoftFloat_Inline | 573440000 |     21x | 747.400 ms | 0.10% | 747.383 ms | 0.10% | 767.264M |     21x | 746.991 ms | 16384/16384 |       yes |
| CCCL_fp64emu_high | 573440000 |     30x | 512.289 ms | 0.02% | 512.272 ms | 0.02% |   1.119G |     30x | 512.325 ms | 16384/16384 |       yes |
|      uFP64_Packed | 573440000 |     47x | 321.501 ms | 0.04% | 321.487 ms | 0.03% |   1.784G |     47x | 321.460 ms | 16384/16384 |       yes |
|             uFP64 | 573440000 |     89x | 169.668 ms | 0.05% | 169.654 ms | 0.05% |   3.380G |     89x | 169.693 ms | 16384/16384 |       yes |
|       Native_FP64 | 573440000 |     66x | 227.474 ms | 0.22% | 227.460 ms | 0.22% |   2.521G |     66x | 225.947 ms | 16384/16384 |       yes |

## ablation_npb_ep

### [0] NVIDIA GeForce RTX 5090

|      Method       |   Pairs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Sum Err | Bit-Exact |
|-------------------|------------|---------|------------|-------|------------|-------|---------|---------|------------|---------|-----------|
|         SoftFloat | 1073741824 |    112x | 133.903 ms | 0.10% | 133.889 ms | 0.10% |  8.020G |    112x | 133.949 ms | 4.5e-13 |       yes |
| CCCL_fp64emu_high | 1073741824 |    146x | 103.163 ms | 0.13% | 103.148 ms | 0.13% | 10.410G |    146x | 103.229 ms | 4.5e-13 |       yes |
|      uFP64_Packed | 1073741824 |    188x |  79.779 ms | 0.14% |  79.766 ms | 0.14% | 13.461G |    188x |  79.801 ms | 4.5e-13 |       yes |
|             uFP64 | 1073741824 |    414x |  36.176 ms | 0.19% |  36.162 ms | 0.19% | 29.692G |    414x |  36.182 ms | 4.5e-13 |       yes |
|       Native_FP64 | 1073741824 |    201x |  74.603 ms | 0.24% |  74.589 ms | 0.24% | 14.395G |    201x |  74.338 ms | 4.5e-13 |       yes |

## ablation_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  |      Method       | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-----------|-------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| Robertson |         SoftFloat | 65536 |    166x |  90.529 ms | 0.25% |  90.514 ms | 0.25% | 724.040K |    166x |  90.678 ms | 65536/65536 |       yes |
|        E5 |         SoftFloat | 65536 |     41x | 369.545 ms | 0.12% | 369.531 ms | 0.12% | 177.349K |     41x | 369.860 ms | 65536/65536 |       yes |
| Robertson | CCCL_fp64emu_high | 65536 |    176x |  85.276 ms | 0.25% |  85.262 ms | 0.25% | 768.645K |    176x |  85.269 ms | 65536/65536 |       yes |
|        E5 | CCCL_fp64emu_high | 65536 |     64x | 237.486 ms | 0.51% | 237.471 ms | 0.51% | 275.974K |     64x | 237.564 ms | 65536/65536 |       yes |
| Robertson |      uFP64_Packed | 65536 |    147x | 102.316 ms | 0.51% | 102.302 ms | 0.51% | 640.611K |    147x | 102.240 ms | 65536/65536 |       yes |
|        E5 |      uFP64_Packed | 65536 |     46x | 331.005 ms | 0.27% | 330.990 ms | 0.27% | 198.000K |     46x | 330.757 ms | 65536/65536 |       yes |
| Robertson |         uFP64_AoS | 65536 |    373x |  40.246 ms | 0.36% |  40.232 ms | 0.36% |   1.629M |    373x |  40.239 ms | 65536/65536 |       yes |
|        E5 |         uFP64_AoS | 65536 |    141x | 106.683 ms | 0.20% | 106.669 ms | 0.20% | 614.388K |    141x | 106.703 ms | 65536/65536 |       yes |
| Robertson |             uFP64 | 65536 |    363x |  41.342 ms | 0.42% |  41.328 ms | 0.42% |   1.586M |    363x |  41.377 ms | 65536/65536 |       yes |
|        E5 |             uFP64 | 65536 |    134x | 112.519 ms | 0.20% | 112.505 ms | 0.20% | 582.514K |    134x | 112.544 ms | 65536/65536 |       yes |
| Robertson |       Native_FP64 | 65536 |    336x |  39.027 ms | 0.02% |  39.014 ms | 0.02% |   1.680M |    336x |  39.010 ms | 65536/65536 |       yes |
|        E5 |       Native_FP64 | 65536 |    144x | 104.197 ms | 0.01% | 104.183 ms | 0.01% | 629.048K |    144x | 104.180 ms | 65536/65536 |       yes |

## ablation_orient2d

### [0] NVIDIA GeForce RTX 5090

|      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------|-----------|
|         SoftFloat |   1048576 |    380x |   1.142 ms | 0.58% |   1.129 ms | 0.60% | 928.812M |    466x |   1.127 ms |     0 |       yes |
| CCCL_fp64emu_high |   1048576 |    382x |   1.015 ms | 0.61% |   1.002 ms | 0.61% |   1.047G |    576x | 905.929 us |  2954 |        no |
|      uFP64_Packed |   1048576 |    392x |   1.551 ms | 0.68% |   1.538 ms | 0.68% | 681.822M |    393x |   1.339 ms |     0 |       yes |
|             uFP64 |   1048576 |    502x | 680.929 us | 0.53% | 667.468 us | 0.52% |   1.571G |    865x | 599.305 us |     0 |       yes |
|       Native_FP64 |   1048576 |    354x | 596.440 us | 0.75% | 583.385 us | 0.55% |   1.797G |    903x | 578.145 us |     0 |       yes |
