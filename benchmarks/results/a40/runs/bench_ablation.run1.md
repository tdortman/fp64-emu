# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45221 MiB Free / 45490 MiB Total
* Global Memory Bus Peak: 696 GB/sec (384-bit DDR @7251MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 6144 KiB
* Maximum Active Blocks: 16/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/37] ablation_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 45.689840ms GPU, 46.467559ms CPU, 14.76s total GPU, 15.02s total wall, 323x 
Run:  [2/37] ablation_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 77.897798ms GPU, 78.891000ms CPU, 14.88s total GPU, 15.08s total wall, 191x 
Run:  [3/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 31.272048ms GPU, 32.071637ms CPU, 14.64s total GPU, 15.03s total wall, 468x 
Run:  [4/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 58.405738ms GPU, 59.418478ms CPU, 14.78s total GPU, 15.04s total wall, 253x 
Run:  [5/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64_Packed]
Pass: Cold: 71.592803ms GPU, 72.376540ms CPU, 14.89s total GPU, 15.06s total wall, 208x 
Run:  [6/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64_Packed]
Pass: Cold: 128.266071ms GPU, 129.266030ms CPU, 14.88s total GPU, 15.00s total wall, 116x 
Run:  [7/37] ablation_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 72.380385ms GPU, 73.181890ms CPU, 14.84s total GPU, 15.01s total wall, 205x 
Run:  [8/37] ablation_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 142.681780ms GPU, 143.704299ms CPU, 14.98s total GPU, 15.09s total wall, 105x 
Run:  [9/37] ablation_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 85.885390ms GPU, 86.663858ms CPU, 14.86s total GPU, 15.00s total wall, 173x 
Run:  [10/37] ablation_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 141.393205ms GPU, 142.390546ms CPU, 14.99s total GPU, 15.10s total wall, 106x 
Run:  [11/37] ablation_burrau [Device=0 Method=Native_FP64]
Pass: Cold: 614.695681ms GPU, 614.730474ms CPU, 15.37s total GPU, 15.37s total wall, 25x 
Pass: Batch: 614.423647ms GPU, 15.36s total GPU, 15.36s total wall, 25x
Run:  [12/37] ablation_burrau [Device=0 Method=uFP64]
Pass: Cold: 510.944565ms GPU, 510.977606ms CPU, 15.33s total GPU, 15.33s total wall, 30x 
Pass: Batch: 514.228190ms GPU, 15.43s total GPU, 15.43s total wall, 30x
Run:  [13/37] ablation_burrau [Device=0 Method=uFP64_Packed]
Pass: Cold: 1118.179705ms GPU, 1118.224141ms CPU, 15.65s total GPU, 15.66s total wall, 14x 
Pass: Batch: 1118.199629ms GPU, 15.65s total GPU, 15.66s total wall, 14x
Run:  [14/37] ablation_burrau [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1531.436133ms GPU, 1531.487006ms CPU, 15.31s total GPU, 15.32s total wall, 10x 
Pass: Batch: 1531.704456ms GPU, 15.32s total GPU, 15.32s total wall, 10x
Run:  [15/37] ablation_burrau [Device=0 Method=SoftFloat_Inline]
Warn: Current measurement timed out (15.34s) before accumulating min_samples (8 < 10)
Pass: Cold: 1917.371124ms GPU, 1917.426449ms CPU, 15.34s total GPU, 15.34s total wall, 8x 
Warn: Current measurement timed out (15.34s) before accumulating min_samples (8 < 10)
Pass: Batch: 1917.164780ms GPU, 15.34s total GPU, 15.34s total wall, 8x
Run:  [16/37] ablation_npb_ep [Device=0 Method=Native_FP64]
Pass: Cold: 238.271570ms GPU, 238.300479ms CPU, 15.01s total GPU, 15.01s total wall, 63x 
Pass: Batch: 238.252080ms GPU, 15.01s total GPU, 15.01s total wall, 63x
Run:  [17/37] ablation_npb_ep [Device=0 Method=uFP64]
Pass: Cold: 133.306150ms GPU, 133.333296ms CPU, 15.06s total GPU, 15.07s total wall, 113x 
Warn: Current measurement timed out (15.06s) before accumulating min_samples (112 < 113)
Pass: Batch: 134.417910ms GPU, 15.05s total GPU, 15.06s total wall, 112x
Run:  [18/37] ablation_npb_ep [Device=0 Method=uFP64_Packed]
Pass: Cold: 268.444012ms GPU, 268.473396ms CPU, 15.03s total GPU, 15.04s total wall, 56x 
Pass: Batch: 268.796216ms GPU, 15.05s total GPU, 15.05s total wall, 56x
Run:  [19/37] ablation_npb_ep [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 354.479415ms GPU, 354.510203ms CPU, 15.24s total GPU, 15.24s total wall, 43x 
Pass: Batch: 354.700390ms GPU, 15.25s total GPU, 15.25s total wall, 43x
Run:  [20/37] ablation_npb_ep [Device=0 Method=SoftFloat]
Pass: Cold: 429.299479ms GPU, 429.331428ms CPU, 15.03s total GPU, 15.03s total wall, 35x 
Pass: Batch: 429.290417ms GPU, 15.03s total GPU, 15.03s total wall, 35x
Run:  [21/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=Native_FP64]
Pass: Cold: 130.862784ms GPU, 130.889651ms CPU, 15.05s total GPU, 15.05s total wall, 115x 
Pass: Batch: 131.060649ms GPU, 15.07s total GPU, 15.07s total wall, 115x
Run:  [22/37] ablation_stiff_ode [Device=0 Problem=E5 Method=Native_FP64]
Pass: Cold: 337.204771ms GPU, 337.235060ms CPU, 15.17s total GPU, 15.18s total wall, 45x 
Pass: Batch: 337.269857ms GPU, 15.18s total GPU, 15.18s total wall, 45x
Run:  [23/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64]
Pass: Cold: 106.316454ms GPU, 106.342995ms CPU, 15.10s total GPU, 15.10s total wall, 142x 
Warn: Current measurement timed out (15.03s) before accumulating min_samples (141 < 142)
Pass: Batch: 106.614135ms GPU, 15.03s total GPU, 15.03s total wall, 141x
Run:  [24/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64]
Pass: Cold: 369.302951ms GPU, 369.333640ms CPU, 15.14s total GPU, 15.14s total wall, 41x 
Pass: Batch: 368.639405ms GPU, 15.11s total GPU, 15.11s total wall, 41x
Run:  [25/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_AoS]
Pass: Cold: 108.065991ms GPU, 108.092527ms CPU, 15.02s total GPU, 15.03s total wall, 139x 
Pass: Batch: 108.151293ms GPU, 15.03s total GPU, 15.03s total wall, 139x
Run:  [26/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_AoS]
Pass: Cold: 366.879116ms GPU, 366.909974ms CPU, 15.04s total GPU, 15.04s total wall, 41x 
Pass: Batch: 367.344869ms GPU, 15.06s total GPU, 15.06s total wall, 41x
Run:  [27/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_Packed]
Pass: Cold: 366.279979ms GPU, 366.311028ms CPU, 15.02s total GPU, 15.02s total wall, 41x 
Pass: Batch: 366.329852ms GPU, 15.02s total GPU, 15.02s total wall, 41x
Run:  [28/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_Packed]
Pass: Cold: 1207.138071ms GPU, 1207.183299ms CPU, 15.69s total GPU, 15.69s total wall, 13x 
Pass: Batch: 1208.798105ms GPU, 15.71s total GPU, 15.71s total wall, 13x
Run:  [29/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=CCCL_fp64emu_high]
Pass: Cold: 257.325402ms GPU, 257.354625ms CPU, 15.18s total GPU, 15.19s total wall, 59x 
Pass: Batch: 257.488268ms GPU, 15.19s total GPU, 15.19s total wall, 59x
Run:  [30/37] ablation_stiff_ode [Device=0 Problem=E5 Method=CCCL_fp64emu_high]
Pass: Cold: 884.343922ms GPU, 884.383042ms CPU, 15.03s total GPU, 15.03s total wall, 17x 
Pass: Batch: 887.537371ms GPU, 15.09s total GPU, 15.09s total wall, 17x
Run:  [31/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=SoftFloat]
Pass: Cold: 255.306092ms GPU, 255.335144ms CPU, 15.06s total GPU, 15.07s total wall, 59x 
Pass: Batch: 255.351379ms GPU, 15.07s total GPU, 15.07s total wall, 59x
Run:  [32/37] ablation_stiff_ode [Device=0 Problem=E5 Method=SoftFloat]
Pass: Cold: 890.073088ms GPU, 890.112030ms CPU, 15.13s total GPU, 15.13s total wall, 17x 
Pass: Batch: 890.331665ms GPU, 15.14s total GPU, 15.14s total wall, 17x
Run:  [33/37] ablation_orient2d [Device=0 Method=Native_FP64]
Pass: Cold: 1.890939ms GPU, 1.915145ms CPU, 0.62s total GPU, 0.63s total wall, 326x 
Pass: Batch: 1.888473ms GPU, 0.62s total GPU, 0.62s total wall, 326x
Run:  [34/37] ablation_orient2d [Device=0 Method=uFP64]
Pass: Cold: 2.123475ms GPU, 2.147650ms CPU, 1.07s total GPU, 1.09s total wall, 504x 
Pass: Batch: 2.048251ms GPU, 1.47s total GPU, 1.47s total wall, 717x
Run:  [35/37] ablation_orient2d [Device=0 Method=uFP64_Packed]
Pass: Cold: 5.369605ms GPU, 5.393947ms CPU, 3.97s total GPU, 4.00s total wall, 740x 
Pass: Batch: 5.337305ms GPU, 3.95s total GPU, 3.95s total wall, 740x
Run:  [36/37] ablation_orient2d [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.936147ms GPU, 3.960364ms CPU, 1.81s total GPU, 1.83s total wall, 460x 
Pass: Batch: 3.786605ms GPU, 1.74s total GPU, 1.74s total wall, 460x
Run:  [37/37] ablation_orient2d [Device=0 Method=SoftFloat]
Pass: Cold: 3.263491ms GPU, 3.287737ms CPU, 1.01s total GPU, 1.02s total wall, 310x 
Pass: Batch: 3.259002ms GPU, 1.01s total GPU, 1.01s total wall, 310x
```

# Benchmark Results

## ablation_minimd

### [0] NVIDIA A40

| Workload |      Method       | AtomSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  |    Exact    | Bit-Exact |
|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|-------------|-----------|
|   LJ_32k |       Native_FP64 |   3200000 |    323x |  46.468 ms | 0.05% |  45.690 ms | 0.05% |  70.037M | 32000/32000 |       yes |
|  EAM_32k |       Native_FP64 |   3200000 |    191x |  78.891 ms | 0.03% |  77.898 ms | 0.01% |  41.079M | 32000/32000 |       yes |
|   LJ_32k |             uFP64 |   3200000 |    468x |  32.072 ms | 0.51% |  31.272 ms | 0.52% | 102.328M | 32000/32000 |       yes |
|  EAM_32k |             uFP64 |   3200000 |    253x |  59.418 ms | 0.22% |  58.406 ms | 0.22% |  54.789M | 32000/32000 |       yes |
|   LJ_32k |      uFP64_Packed |   3200000 |    208x |  72.377 ms | 0.35% |  71.593 ms | 0.36% |  44.697M | 32000/32000 |       yes |
|  EAM_32k |      uFP64_Packed |   3200000 |    116x | 129.266 ms | 0.25% | 128.266 ms | 0.26% |  24.948M | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_high |   3200000 |    205x |  73.182 ms | 0.22% |  72.380 ms | 0.22% |  44.211M | 32000/32000 |       yes |
|  EAM_32k | CCCL_fp64emu_high |   3200000 |    105x | 143.704 ms | 0.05% | 142.682 ms | 0.05% |  22.428M | 32000/32000 |       yes |
|   LJ_32k |         SoftFloat |   3200000 |    173x |  86.664 ms | 0.43% |  85.885 ms | 0.43% |  37.259M | 32000/32000 |       yes |
|  EAM_32k |         SoftFloat |   3200000 |    106x | 142.391 ms | 0.08% | 141.393 ms | 0.08% |  22.632M | 32000/32000 |       yes |

## ablation_burrau

### [0] NVIDIA A40

|      Method       | TrajSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
|       Native_FP64 | 573440000 |     25x | 614.730 ms | 0.04% | 614.696 ms | 0.04% | 932.884M |     25x | 614.424 ms | 16384/16384 |       yes |
|             uFP64 | 573440000 |     30x | 510.978 ms | 0.27% | 510.945 ms | 0.27% |   1.122G |     30x | 514.228 ms | 16384/16384 |       yes |
|      uFP64_Packed | 573440000 |     14x |    1.118 s | 0.03% |    1.118 s | 0.03% | 512.833M |     14x |    1.118 s | 16384/16384 |       yes |
| CCCL_fp64emu_high | 573440000 |     10x |    1.531 s | 0.01% |    1.531 s | 0.01% | 374.446M |     10x |    1.532 s | 16384/16384 |       yes |
|  SoftFloat_Inline | 573440000 |      8x |    1.917 s | 0.03% |    1.917 s | 0.03% | 299.076M |      8x |    1.917 s | 16384/16384 |       yes |

## ablation_npb_ep

### [0] NVIDIA A40

|      Method       |   Pairs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s | Samples | Batch GPU  | Sum Err | Bit-Exact |
|-------------------|------------|---------|------------|-------|------------|-------|--------|---------|------------|---------|-----------|
|       Native_FP64 | 1073741824 |     63x | 238.300 ms | 0.02% | 238.272 ms | 0.02% | 4.506G |     63x | 238.252 ms | 4.5e-13 |       yes |
|             uFP64 | 1073741824 |    113x | 133.333 ms | 0.41% | 133.306 ms | 0.41% | 8.055G |    112x | 134.418 ms | 4.5e-13 |       yes |
|      uFP64_Packed | 1073741824 |     56x | 268.473 ms | 0.32% | 268.444 ms | 0.32% | 4.000G |     56x | 268.796 ms | 4.5e-13 |       yes |
| CCCL_fp64emu_high | 1073741824 |     43x | 354.510 ms | 0.20% | 354.479 ms | 0.20% | 3.029G |     43x | 354.700 ms | 4.5e-13 |       yes |
|         SoftFloat | 1073741824 |     35x | 429.331 ms | 0.00% | 429.299 ms | 0.00% | 2.501G |     35x | 429.290 ms | 4.5e-13 |       yes |

## ablation_stiff_ode

### [0] NVIDIA A40

|  Problem  |      Method       | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-----------|-------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| Robertson |       Native_FP64 | 65536 |    115x | 130.890 ms | 1.41% | 130.863 ms | 1.41% | 500.799K |    115x | 131.061 ms | 65536/65536 |       yes |
|        E5 |       Native_FP64 | 65536 |     45x | 337.235 ms | 0.04% | 337.205 ms | 0.04% | 194.351K |     45x | 337.270 ms | 65536/65536 |       yes |
| Robertson |             uFP64 | 65536 |    142x | 106.343 ms | 0.48% | 106.316 ms | 0.48% | 616.424K |    141x | 106.614 ms | 65536/65536 |       yes |
|        E5 |             uFP64 | 65536 |     41x | 369.334 ms | 0.70% | 369.303 ms | 0.70% | 177.459K |     41x | 368.639 ms | 65536/65536 |       yes |
| Robertson |         uFP64_AoS | 65536 |    139x | 108.093 ms | 0.84% | 108.066 ms | 0.84% | 606.444K |    139x | 108.151 ms | 65536/65536 |       yes |
|        E5 |         uFP64_AoS | 65536 |     41x | 366.910 ms | 0.26% | 366.879 ms | 0.26% | 178.631K |     41x | 367.345 ms | 65536/65536 |       yes |
| Robertson |      uFP64_Packed | 65536 |     41x | 366.311 ms | 1.14% | 366.280 ms | 1.14% | 178.923K |     41x | 366.330 ms | 65536/65536 |       yes |
|        E5 |      uFP64_Packed | 65536 |     13x |    1.207 s | 0.95% |    1.207 s | 0.95% |  54.290K |     13x |    1.209 s | 65536/65536 |       yes |
| Robertson | CCCL_fp64emu_high | 65536 |     59x | 257.355 ms | 0.28% | 257.325 ms | 0.28% | 254.681K |     59x | 257.488 ms | 65536/65536 |       yes |
|        E5 | CCCL_fp64emu_high | 65536 |     17x | 884.383 ms | 1.04% | 884.344 ms | 1.04% |  74.107K |     17x | 887.537 ms | 65536/65536 |       yes |
| Robertson |         SoftFloat | 65536 |     59x | 255.335 ms | 0.04% | 255.306 ms | 0.04% | 256.696K |     59x | 255.351 ms | 65536/65536 |       yes |
|        E5 |         SoftFloat | 65536 |     17x | 890.112 ms | 0.08% | 890.073 ms | 0.08% |  73.630K |     17x | 890.332 ms | 65536/65536 |       yes |

## ablation_orient2d

### [0] NVIDIA A40

|      Method       | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong | Bit-Exact |
|-------------------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------|-----------|
|       Native_FP64 |   1048576 |    326x | 1.915 ms | 0.04% | 1.891 ms | 0.03% | 554.527M |    326x |  1.888 ms |     0 |       yes |
|             uFP64 |   1048576 |    504x | 2.148 ms | 0.11% | 2.123 ms | 0.11% | 493.802M |    717x |  2.048 ms |     0 |       yes |
|      uFP64_Packed |   1048576 |    740x | 5.394 ms | 1.49% | 5.370 ms | 1.50% | 195.280M |    740x |  5.337 ms |     0 |       yes |
| CCCL_fp64emu_high |   1048576 |    460x | 3.960 ms | 0.03% | 3.936 ms | 0.03% | 266.397M |    460x |  3.787 ms |  2954 |        no |
|         SoftFloat |   1048576 |    310x | 3.288 ms | 0.03% | 3.263 ms | 0.03% | 321.305M |    310x |  3.259 ms |     0 |       yes |
