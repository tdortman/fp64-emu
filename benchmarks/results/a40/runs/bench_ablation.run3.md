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
Pass: Cold: 45.670375ms GPU, 46.447404ms CPU, 14.75s total GPU, 15.02s total wall, 323x 
Run:  [2/37] ablation_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 77.922137ms GPU, 78.909344ms CPU, 14.81s total GPU, 15.00s total wall, 190x 
Run:  [3/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 31.076469ms GPU, 31.872788ms CPU, 14.61s total GPU, 15.00s total wall, 470x 
Run:  [4/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 58.094624ms GPU, 59.109370ms CPU, 14.76s total GPU, 15.03s total wall, 254x 
Run:  [5/37] ablation_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 72.050738ms GPU, 72.850717ms CPU, 14.84s total GPU, 15.02s total wall, 206x 
Run:  [6/37] ablation_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 142.097721ms GPU, 143.123419ms CPU, 14.92s total GPU, 15.03s total wall, 105x 
Run:  [7/37] ablation_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 85.586037ms GPU, 86.367924ms CPU, 14.89s total GPU, 15.04s total wall, 174x 
Run:  [8/37] ablation_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 141.021532ms GPU, 142.016816ms CPU, 14.95s total GPU, 15.06s total wall, 106x 
Run:  [9/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64_Packed]
Pass: Cold: 71.637027ms GPU, 72.419449ms CPU, 14.83s total GPU, 15.00s total wall, 207x 
Run:  [10/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64_Packed]
Pass: Cold: 128.280611ms GPU, 129.274965ms CPU, 14.88s total GPU, 15.00s total wall, 116x 
Run:  [11/37] ablation_burrau [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1536.775476ms GPU, 1536.828009ms CPU, 15.37s total GPU, 15.37s total wall, 10x 
Pass: Batch: 1537.080115ms GPU, 15.37s total GPU, 15.37s total wall, 10x
Run:  [12/37] ablation_burrau [Device=0 Method=Native_FP64]
Pass: Cold: 614.866125ms GPU, 614.902250ms CPU, 15.37s total GPU, 15.37s total wall, 25x 
Pass: Batch: 614.446367ms GPU, 15.36s total GPU, 15.36s total wall, 25x
Run:  [13/37] ablation_burrau [Device=0 Method=SoftFloat_Inline]
Warn: Current measurement timed out (15.35s) before accumulating min_samples (8 < 10)
Pass: Cold: 1918.055801ms GPU, 1918.114238ms CPU, 15.34s total GPU, 15.35s total wall, 8x 
Warn: Current measurement timed out (15.34s) before accumulating min_samples (8 < 10)
Pass: Batch: 1917.587570ms GPU, 15.34s total GPU, 15.34s total wall, 8x
Run:  [14/37] ablation_burrau [Device=0 Method=uFP64_Packed]
Pass: Cold: 1117.538958ms GPU, 1117.585300ms CPU, 15.65s total GPU, 15.65s total wall, 14x 
Pass: Batch: 1117.557399ms GPU, 15.65s total GPU, 15.65s total wall, 14x
Run:  [15/37] ablation_burrau [Device=0 Method=uFP64]
Pass: Cold: 514.888057ms GPU, 514.922926ms CPU, 15.45s total GPU, 15.45s total wall, 30x 
Pass: Batch: 515.623260ms GPU, 15.47s total GPU, 15.47s total wall, 30x
Run:  [16/37] ablation_npb_ep [Device=0 Method=Native_FP64]
Pass: Cold: 238.310806ms GPU, 238.340570ms CPU, 15.01s total GPU, 15.02s total wall, 63x 
Pass: Batch: 238.251094ms GPU, 15.01s total GPU, 15.01s total wall, 63x
Run:  [17/37] ablation_npb_ep [Device=0 Method=uFP64_Packed]
Pass: Cold: 265.788436ms GPU, 265.818998ms CPU, 15.15s total GPU, 15.15s total wall, 57x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (56 < 57)
Pass: Batch: 268.064695ms GPU, 15.01s total GPU, 15.01s total wall, 56x
Run:  [18/37] ablation_npb_ep [Device=0 Method=uFP64]
Pass: Cold: 134.761976ms GPU, 134.789764ms CPU, 15.09s total GPU, 15.10s total wall, 112x 
Pass: Batch: 135.138492ms GPU, 15.14s total GPU, 15.14s total wall, 112x
Run:  [19/37] ablation_npb_ep [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 356.278724ms GPU, 356.310637ms CPU, 15.32s total GPU, 15.32s total wall, 43x 
Pass: Batch: 356.524954ms GPU, 15.33s total GPU, 15.33s total wall, 43x
Run:  [20/37] ablation_npb_ep [Device=0 Method=SoftFloat]
Pass: Cold: 432.358695ms GPU, 432.391708ms CPU, 15.13s total GPU, 15.13s total wall, 35x 
Pass: Batch: 432.352369ms GPU, 15.13s total GPU, 15.13s total wall, 35x
Run:  [21/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=Native_FP64]
Pass: Cold: 130.827210ms GPU, 130.854627ms CPU, 15.05s total GPU, 15.05s total wall, 115x 
Pass: Batch: 131.296587ms GPU, 15.10s total GPU, 15.10s total wall, 115x
Run:  [22/37] ablation_stiff_ode [Device=0 Problem=E5 Method=Native_FP64]
Pass: Cold: 337.235671ms GPU, 337.267113ms CPU, 15.18s total GPU, 15.18s total wall, 45x 
Pass: Batch: 337.254806ms GPU, 15.18s total GPU, 15.18s total wall, 45x
Run:  [23/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_AoS]
Pass: Cold: 108.111703ms GPU, 108.138906ms CPU, 15.03s total GPU, 15.03s total wall, 139x 
Pass: Batch: 107.960455ms GPU, 15.01s total GPU, 15.01s total wall, 139x
Run:  [24/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_AoS]
Pass: Cold: 366.998103ms GPU, 367.029830ms CPU, 15.05s total GPU, 15.05s total wall, 41x 
Pass: Batch: 367.024210ms GPU, 15.05s total GPU, 15.05s total wall, 41x
Run:  [25/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64]
Pass: Cold: 106.958376ms GPU, 106.985496ms CPU, 15.08s total GPU, 15.09s total wall, 141x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (140 < 141)
Pass: Batch: 107.235966ms GPU, 15.01s total GPU, 15.01s total wall, 140x
Run:  [26/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64]
Pass: Cold: 369.314416ms GPU, 369.346249ms CPU, 15.14s total GPU, 15.14s total wall, 41x 
Pass: Batch: 369.667650ms GPU, 15.16s total GPU, 15.16s total wall, 41x
Run:  [27/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_Packed]
Pass: Cold: 368.245685ms GPU, 368.277679ms CPU, 15.10s total GPU, 15.10s total wall, 41x 
Pass: Batch: 366.705534ms GPU, 15.03s total GPU, 15.04s total wall, 41x
Run:  [28/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_Packed]
Pass: Cold: 1202.725182ms GPU, 1202.771873ms CPU, 15.64s total GPU, 15.64s total wall, 13x 
Pass: Batch: 1206.733417ms GPU, 15.69s total GPU, 15.69s total wall, 13x
Run:  [29/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=CCCL_fp64emu_high]
Pass: Cold: 257.399686ms GPU, 257.429763ms CPU, 15.19s total GPU, 15.19s total wall, 59x 
Pass: Batch: 257.299767ms GPU, 15.18s total GPU, 15.18s total wall, 59x
Run:  [30/37] ablation_stiff_ode [Device=0 Problem=E5 Method=CCCL_fp64emu_high]
Pass: Cold: 887.744331ms GPU, 887.784356ms CPU, 15.09s total GPU, 15.09s total wall, 17x 
Pass: Batch: 887.430675ms GPU, 15.09s total GPU, 15.09s total wall, 17x
Run:  [31/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=SoftFloat]
Pass: Cold: 255.302119ms GPU, 255.332087ms CPU, 15.06s total GPU, 15.07s total wall, 59x 
Pass: Batch: 255.346958ms GPU, 15.07s total GPU, 15.07s total wall, 59x
Run:  [32/37] ablation_stiff_ode [Device=0 Problem=E5 Method=SoftFloat]
Pass: Cold: 890.336379ms GPU, 890.375880ms CPU, 15.14s total GPU, 15.14s total wall, 17x 
Pass: Batch: 889.893996ms GPU, 15.13s total GPU, 15.13s total wall, 17x
Run:  [33/37] ablation_orient2d [Device=0 Method=SoftFloat]
Pass: Cold: 3.264526ms GPU, 3.288626ms CPU, 0.98s total GPU, 0.99s total wall, 300x 
Pass: Batch: 3.259047ms GPU, 0.98s total GPU, 0.98s total wall, 300x
Run:  [34/37] ablation_orient2d [Device=0 Method=uFP64_Packed]
Pass: Cold: 5.358703ms GPU, 5.382944ms CPU, 3.62s total GPU, 3.65s total wall, 676x 
Pass: Batch: 5.345569ms GPU, 3.61s total GPU, 3.61s total wall, 676x
Run:  [35/37] ablation_orient2d [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.938532ms GPU, 3.962652ms CPU, 1.22s total GPU, 1.23s total wall, 310x 
Pass: Batch: 3.786514ms GPU, 1.17s total GPU, 1.17s total wall, 310x
Run:  [36/37] ablation_orient2d [Device=0 Method=uFP64]
Pass: Cold: 2.123689ms GPU, 2.147866ms CPU, 0.79s total GPU, 0.81s total wall, 374x 
Pass: Batch: 2.063543ms GPU, 0.77s total GPU, 0.77s total wall, 374x
Run:  [37/37] ablation_orient2d [Device=0 Method=Native_FP64]
Pass: Cold: 1.893937ms GPU, 1.917989ms CPU, 1.37s total GPU, 1.40s total wall, 726x 
Pass: Batch: 1.888946ms GPU, 1.37s total GPU, 1.37s total wall, 726x
```

# Benchmark Results

## ablation_minimd

### [0] NVIDIA A40

| Workload |      Method       | AtomSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  |    Exact    | Bit-Exact |
|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|-------------|-----------|
|   LJ_32k |       Native_FP64 |   3200000 |    323x |  46.447 ms | 0.03% |  45.670 ms | 0.02% |  70.067M | 32000/32000 |       yes |
|  EAM_32k |       Native_FP64 |   3200000 |    190x |  78.909 ms | 0.02% |  77.922 ms | 0.01% |  41.067M | 32000/32000 |       yes |
|   LJ_32k |             uFP64 |   3200000 |    470x |  31.873 ms | 0.58% |  31.076 ms | 0.60% | 102.972M | 32000/32000 |       yes |
|  EAM_32k |             uFP64 |   3200000 |    254x |  59.109 ms | 0.41% |  58.095 ms | 0.42% |  55.083M | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_high |   3200000 |    206x |  72.851 ms | 0.40% |  72.051 ms | 0.40% |  44.413M | 32000/32000 |       yes |
|  EAM_32k | CCCL_fp64emu_high |   3200000 |    105x | 143.123 ms | 0.38% | 142.098 ms | 0.39% |  22.520M | 32000/32000 |       yes |
|   LJ_32k |         SoftFloat |   3200000 |    174x |  86.368 ms | 0.22% |  85.586 ms | 0.22% |  37.389M | 32000/32000 |       yes |
|  EAM_32k |         SoftFloat |   3200000 |    106x | 142.017 ms | 0.30% | 141.022 ms | 0.30% |  22.692M | 32000/32000 |       yes |
|   LJ_32k |      uFP64_Packed |   3200000 |    207x |  72.419 ms | 0.38% |  71.637 ms | 0.38% |  44.670M | 32000/32000 |       yes |
|  EAM_32k |      uFP64_Packed |   3200000 |    116x | 129.275 ms | 0.23% | 128.281 ms | 0.23% |  24.945M | 32000/32000 |       yes |

## ablation_burrau

### [0] NVIDIA A40

|      Method       | TrajSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| CCCL_fp64emu_high | 573440000 |     10x |    1.537 s | 0.08% |    1.537 s | 0.08% | 373.145M |     10x |    1.537 s | 16384/16384 |       yes |
|       Native_FP64 | 573440000 |     25x | 614.902 ms | 0.04% | 614.866 ms | 0.04% | 932.626M |     25x | 614.446 ms | 16384/16384 |       yes |
|  SoftFloat_Inline | 573440000 |      8x |    1.918 s | 0.04% |    1.918 s | 0.04% | 298.969M |      8x |    1.918 s | 16384/16384 |       yes |
|      uFP64_Packed | 573440000 |     14x |    1.118 s | 0.03% |    1.118 s | 0.03% | 513.128M |     14x |    1.118 s | 16384/16384 |       yes |
|             uFP64 | 573440000 |     30x | 514.923 ms | 0.21% | 514.888 ms | 0.21% |   1.114G |     30x | 515.623 ms | 16384/16384 |       yes |

## ablation_npb_ep

### [0] NVIDIA A40

|      Method       |   Pairs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s | Samples | Batch GPU  | Sum Err | Bit-Exact |
|-------------------|------------|---------|------------|-------|------------|-------|--------|---------|------------|---------|-----------|
|       Native_FP64 | 1073741824 |     63x | 238.341 ms | 0.02% | 238.311 ms | 0.02% | 4.506G |     63x | 238.251 ms | 4.5e-13 |       yes |
|      uFP64_Packed | 1073741824 |     57x | 265.819 ms | 0.58% | 265.788 ms | 0.58% | 4.040G |     56x | 268.065 ms | 4.5e-13 |       yes |
|             uFP64 | 1073741824 |    112x | 134.790 ms | 0.28% | 134.762 ms | 0.28% | 7.968G |    112x | 135.138 ms | 4.5e-13 |       yes |
| CCCL_fp64emu_high | 1073741824 |     43x | 356.311 ms | 0.11% | 356.279 ms | 0.11% | 3.014G |     43x | 356.525 ms | 4.5e-13 |       yes |
|         SoftFloat | 1073741824 |     35x | 432.392 ms | 0.03% | 432.359 ms | 0.03% | 2.483G |     35x | 432.352 ms | 4.5e-13 |       yes |

## ablation_stiff_ode

### [0] NVIDIA A40

|  Problem  |      Method       | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-----------|-------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| Robertson |       Native_FP64 | 65536 |    115x | 130.855 ms | 1.44% | 130.827 ms | 1.44% | 500.936K |    115x | 131.297 ms | 65536/65536 |       yes |
|        E5 |       Native_FP64 | 65536 |     45x | 337.267 ms | 0.04% | 337.236 ms | 0.04% | 194.333K |     45x | 337.255 ms | 65536/65536 |       yes |
| Robertson |         uFP64_AoS | 65536 |    139x | 108.139 ms | 0.84% | 108.112 ms | 0.84% | 606.188K |    139x | 107.960 ms | 65536/65536 |       yes |
|        E5 |         uFP64_AoS | 65536 |     41x | 367.030 ms | 0.25% | 366.998 ms | 0.25% | 178.573K |     41x | 367.024 ms | 65536/65536 |       yes |
| Robertson |             uFP64 | 65536 |    141x | 106.985 ms | 0.45% | 106.958 ms | 0.45% | 612.724K |    140x | 107.236 ms | 65536/65536 |       yes |
|        E5 |             uFP64 | 65536 |     41x | 369.346 ms | 0.65% | 369.314 ms | 0.65% | 177.453K |     41x | 369.668 ms | 65536/65536 |       yes |
| Robertson |      uFP64_Packed | 65536 |     41x | 368.278 ms | 1.50% | 368.246 ms | 1.50% | 177.968K |     41x | 366.706 ms | 65536/65536 |       yes |
|        E5 |      uFP64_Packed | 65536 |     13x |    1.203 s | 1.18% |    1.203 s | 1.18% |  54.490K |     13x |    1.207 s | 65536/65536 |       yes |
| Robertson | CCCL_fp64emu_high | 65536 |     59x | 257.430 ms | 0.36% | 257.400 ms | 0.36% | 254.608K |     59x | 257.300 ms | 65536/65536 |       yes |
|        E5 | CCCL_fp64emu_high | 65536 |     17x | 887.784 ms | 0.54% | 887.744 ms | 0.54% |  73.823K |     17x | 887.431 ms | 65536/65536 |       yes |
| Robertson |         SoftFloat | 65536 |     59x | 255.332 ms | 0.04% | 255.302 ms | 0.04% | 256.700K |     59x | 255.347 ms | 65536/65536 |       yes |
|        E5 |         SoftFloat | 65536 |     17x | 890.376 ms | 0.08% | 890.336 ms | 0.08% |  73.608K |     17x | 889.894 ms | 65536/65536 |       yes |

## ablation_orient2d

### [0] NVIDIA A40

|      Method       | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong | Bit-Exact |
|-------------------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------|-----------|
|         SoftFloat |   1048576 |    300x | 3.289 ms | 0.12% | 3.265 ms | 0.12% | 321.203M |    300x |  3.259 ms |     0 |       yes |
|      uFP64_Packed |   1048576 |    676x | 5.383 ms | 1.53% | 5.359 ms | 1.54% | 195.677M |    676x |  5.346 ms |     0 |       yes |
| CCCL_fp64emu_high |   1048576 |    310x | 3.963 ms | 0.04% | 3.939 ms | 0.03% | 266.235M |    310x |  3.787 ms |  2954 |        no |
|             uFP64 |   1048576 |    374x | 2.148 ms | 0.12% | 2.124 ms | 0.11% | 493.752M |    374x |  2.064 ms |     0 |       yes |
|       Native_FP64 |   1048576 |    726x | 1.918 ms | 0.33% | 1.894 ms | 0.33% | 553.649M |    726x |  1.889 ms |     0 |       yes |
