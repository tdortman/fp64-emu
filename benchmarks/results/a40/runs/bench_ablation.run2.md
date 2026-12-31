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
Run:  [1/37] ablation_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 85.571114ms GPU, 86.349985ms CPU, 14.89s total GPU, 15.03s total wall, 174x 
Run:  [2/37] ablation_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 140.729566ms GPU, 141.718498ms CPU, 14.92s total GPU, 15.03s total wall, 106x 
Run:  [3/37] ablation_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 72.146193ms GPU, 72.946507ms CPU, 14.86s total GPU, 15.04s total wall, 206x 
Run:  [4/37] ablation_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 142.242962ms GPU, 143.265175ms CPU, 14.94s total GPU, 15.05s total wall, 105x 
Run:  [5/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64_Packed]
Pass: Cold: 71.584566ms GPU, 72.364603ms CPU, 14.89s total GPU, 15.06s total wall, 208x 
Run:  [6/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64_Packed]
Pass: Cold: 128.232247ms GPU, 129.223324ms CPU, 15.00s total GPU, 15.12s total wall, 117x 
Run:  [7/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 31.591765ms GPU, 32.386834ms CPU, 14.63s total GPU, 15.02s total wall, 463x 
Run:  [8/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 58.620831ms GPU, 59.629568ms CPU, 14.77s total GPU, 15.04s total wall, 252x 
Run:  [9/37] ablation_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 45.699823ms GPU, 46.477763ms CPU, 14.76s total GPU, 15.03s total wall, 323x 
Run:  [10/37] ablation_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 77.921113ms GPU, 78.905430ms CPU, 14.81s total GPU, 15.00s total wall, 190x 
Run:  [11/37] ablation_burrau [Device=0 Method=SoftFloat_Inline]
Warn: Current measurement timed out (15.34s) before accumulating min_samples (8 < 10)
Pass: Cold: 1917.786880ms GPU, 1917.845297ms CPU, 15.34s total GPU, 15.34s total wall, 8x 
Warn: Current measurement timed out (15.34s) before accumulating min_samples (8 < 10)
Pass: Batch: 1917.503662ms GPU, 15.34s total GPU, 15.34s total wall, 8x
Run:  [12/37] ablation_burrau [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1526.550720ms GPU, 1526.603531ms CPU, 15.27s total GPU, 15.27s total wall, 10x 
Pass: Batch: 1527.558667ms GPU, 15.28s total GPU, 15.28s total wall, 10x
Run:  [13/37] ablation_burrau [Device=0 Method=uFP64_Packed]
Pass: Cold: 1117.947675ms GPU, 1117.993691ms CPU, 15.65s total GPU, 15.65s total wall, 14x 
Pass: Batch: 1117.909206ms GPU, 15.65s total GPU, 15.65s total wall, 14x
Run:  [14/37] ablation_burrau [Device=0 Method=uFP64]
Pass: Cold: 515.201200ms GPU, 515.235503ms CPU, 15.46s total GPU, 15.46s total wall, 30x 
Pass: Batch: 515.517657ms GPU, 15.47s total GPU, 15.47s total wall, 30x
Run:  [15/37] ablation_burrau [Device=0 Method=Native_FP64]
Pass: Cold: 614.703633ms GPU, 614.739733ms CPU, 15.37s total GPU, 15.37s total wall, 25x 
Pass: Batch: 614.425957ms GPU, 15.36s total GPU, 15.36s total wall, 25x
Run:  [16/37] ablation_npb_ep [Device=0 Method=SoftFloat]
Pass: Cold: 425.913686ms GPU, 425.946736ms CPU, 15.33s total GPU, 15.34s total wall, 36x 
Warn: Current measurement timed out (15.02s) before accumulating min_samples (35 < 36)
Pass: Batch: 429.143719ms GPU, 15.02s total GPU, 15.02s total wall, 35x
Run:  [17/37] ablation_npb_ep [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 353.809121ms GPU, 353.840981ms CPU, 15.21s total GPU, 15.22s total wall, 43x 
Pass: Batch: 354.092332ms GPU, 15.23s total GPU, 15.23s total wall, 43x
Run:  [18/37] ablation_npb_ep [Device=0 Method=uFP64_Packed]
Pass: Cold: 268.757138ms GPU, 268.787557ms CPU, 15.05s total GPU, 15.05s total wall, 56x 
Pass: Batch: 268.961813ms GPU, 15.06s total GPU, 15.06s total wall, 56x
Run:  [19/37] ablation_npb_ep [Device=0 Method=uFP64]
Pass: Cold: 134.905097ms GPU, 134.932885ms CPU, 15.11s total GPU, 15.12s total wall, 112x 
Pass: Batch: 134.954562ms GPU, 15.11s total GPU, 15.12s total wall, 112x
Run:  [20/37] ablation_npb_ep [Device=0 Method=Native_FP64]
Pass: Cold: 238.313764ms GPU, 238.343429ms CPU, 15.01s total GPU, 15.02s total wall, 63x 
Pass: Batch: 238.250223ms GPU, 15.01s total GPU, 15.01s total wall, 63x
Run:  [21/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=SoftFloat]
Pass: Cold: 255.278427ms GPU, 255.308458ms CPU, 15.06s total GPU, 15.06s total wall, 59x 
Pass: Batch: 255.322590ms GPU, 15.06s total GPU, 15.06s total wall, 59x
Run:  [22/37] ablation_stiff_ode [Device=0 Problem=E5 Method=SoftFloat]
Pass: Cold: 889.929792ms GPU, 889.970360ms CPU, 15.13s total GPU, 15.13s total wall, 17x 
Pass: Batch: 890.090817ms GPU, 15.13s total GPU, 15.13s total wall, 17x
Run:  [23/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=CCCL_fp64emu_high]
Pass: Cold: 257.185722ms GPU, 257.215895ms CPU, 15.17s total GPU, 15.18s total wall, 59x 
Pass: Batch: 257.448247ms GPU, 15.19s total GPU, 15.19s total wall, 59x
Run:  [24/37] ablation_stiff_ode [Device=0 Problem=E5 Method=CCCL_fp64emu_high]
Pass: Cold: 886.839111ms GPU, 886.878794ms CPU, 15.08s total GPU, 15.08s total wall, 17x 
Pass: Batch: 886.426546ms GPU, 15.07s total GPU, 15.07s total wall, 17x
Run:  [25/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_Packed]
Pass: Cold: 365.920358ms GPU, 365.952025ms CPU, 15.00s total GPU, 15.01s total wall, 41x 
Pass: Batch: 366.197483ms GPU, 15.01s total GPU, 15.01s total wall, 41x
Run:  [26/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_Packed]
Pass: Cold: 1204.166269ms GPU, 1204.213289ms CPU, 15.65s total GPU, 15.66s total wall, 13x 
Pass: Batch: 1203.817270ms GPU, 15.65s total GPU, 15.65s total wall, 13x
Run:  [27/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_AoS]
Pass: Cold: 108.163448ms GPU, 108.190258ms CPU, 15.03s total GPU, 15.04s total wall, 139x 
Pass: Batch: 108.049871ms GPU, 15.02s total GPU, 15.02s total wall, 139x
Run:  [28/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_AoS]
Pass: Cold: 367.018009ms GPU, 367.049769ms CPU, 15.05s total GPU, 15.05s total wall, 41x 
Pass: Batch: 366.919274ms GPU, 15.04s total GPU, 15.04s total wall, 41x
Run:  [29/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64]
Pass: Cold: 106.786780ms GPU, 106.813442ms CPU, 15.06s total GPU, 15.06s total wall, 141x 
Pass: Batch: 106.992429ms GPU, 15.09s total GPU, 15.09s total wall, 141x
Run:  [30/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64]
Pass: Cold: 368.814778ms GPU, 368.846489ms CPU, 15.12s total GPU, 15.12s total wall, 41x 
Pass: Batch: 369.457563ms GPU, 15.15s total GPU, 15.15s total wall, 41x
Run:  [31/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=Native_FP64]
Pass: Cold: 131.252019ms GPU, 131.278898ms CPU, 15.09s total GPU, 15.10s total wall, 115x 
Pass: Batch: 131.319306ms GPU, 15.10s total GPU, 15.10s total wall, 115x
Run:  [32/37] ablation_stiff_ode [Device=0 Problem=E5 Method=Native_FP64]
Pass: Cold: 337.246435ms GPU, 337.277233ms CPU, 15.18s total GPU, 15.18s total wall, 45x 
Pass: Batch: 337.209146ms GPU, 15.17s total GPU, 15.17s total wall, 45x
Run:  [33/37] ablation_orient2d [Device=0 Method=SoftFloat]
Pass: Cold: 3.263296ms GPU, 3.287552ms CPU, 1.48s total GPU, 1.49s total wall, 452x 
Pass: Batch: 3.259292ms GPU, 1.47s total GPU, 1.47s total wall, 452x
Run:  [34/37] ablation_orient2d [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 3.936360ms GPU, 3.960733ms CPU, 1.20s total GPU, 1.21s total wall, 304x 
Pass: Batch: 3.786580ms GPU, 1.15s total GPU, 1.15s total wall, 304x
Run:  [35/37] ablation_orient2d [Device=0 Method=uFP64_Packed]
Pass: Cold: 5.324288ms GPU, 5.348637ms CPU, 3.73s total GPU, 3.75s total wall, 700x 
Pass: Batch: 5.342996ms GPU, 3.74s total GPU, 3.74s total wall, 700x
Run:  [36/37] ablation_orient2d [Device=0 Method=uFP64]
Pass: Cold: 2.123894ms GPU, 2.148154ms CPU, 0.79s total GPU, 0.81s total wall, 374x 
Pass: Batch: 2.048003ms GPU, 0.77s total GPU, 0.77s total wall, 374x
Run:  [37/37] ablation_orient2d [Device=0 Method=Native_FP64]
Pass: Cold: 1.890648ms GPU, 1.914805ms CPU, 0.82s total GPU, 0.83s total wall, 432x 
Pass: Batch: 1.888135ms GPU, 0.82s total GPU, 0.82s total wall, 432x
```

# Benchmark Results

## ablation_minimd

### [0] NVIDIA A40

| Workload |      Method       | AtomSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  |    Exact    | Bit-Exact |
|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|-------------|-----------|
|   LJ_32k |         SoftFloat |   3200000 |    174x |  86.350 ms | 0.13% |  85.571 ms | 0.14% |  37.396M | 32000/32000 |       yes |
|  EAM_32k |         SoftFloat |   3200000 |    106x | 141.718 ms | 0.39% | 140.730 ms | 0.39% |  22.739M | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_high |   3200000 |    206x |  72.947 ms | 0.34% |  72.146 ms | 0.34% |  44.354M | 32000/32000 |       yes |
|  EAM_32k | CCCL_fp64emu_high |   3200000 |    105x | 143.265 ms | 0.31% | 142.243 ms | 0.31% |  22.497M | 32000/32000 |       yes |
|   LJ_32k |      uFP64_Packed |   3200000 |    208x |  72.365 ms | 0.33% |  71.585 ms | 0.33% |  44.702M | 32000/32000 |       yes |
|  EAM_32k |      uFP64_Packed |   3200000 |    117x | 129.223 ms | 0.22% | 128.232 ms | 0.23% |  24.955M | 32000/32000 |       yes |
|   LJ_32k |             uFP64 |   3200000 |    463x |  32.387 ms | 0.38% |  31.592 ms | 0.38% | 101.292M | 32000/32000 |       yes |
|  EAM_32k |             uFP64 |   3200000 |    252x |  59.630 ms | 0.33% |  58.621 ms | 0.34% |  54.588M | 32000/32000 |       yes |
|   LJ_32k |       Native_FP64 |   3200000 |    323x |  46.478 ms | 0.13% |  45.700 ms | 0.13% |  70.022M | 32000/32000 |       yes |
|  EAM_32k |       Native_FP64 |   3200000 |    190x |  78.905 ms | 0.03% |  77.921 ms | 0.02% |  41.067M | 32000/32000 |       yes |

## ablation_burrau

### [0] NVIDIA A40

|      Method       | TrajSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
|  SoftFloat_Inline | 573440000 |      8x |    1.918 s | 0.04% |    1.918 s | 0.04% | 299.011M |      8x |    1.918 s | 16384/16384 |       yes |
| CCCL_fp64emu_high | 573440000 |     10x |    1.527 s | 0.03% |    1.527 s | 0.03% | 375.644M |     10x |    1.528 s | 16384/16384 |       yes |
|      uFP64_Packed | 573440000 |     14x |    1.118 s | 0.04% |    1.118 s | 0.04% | 512.940M |     14x |    1.118 s | 16384/16384 |       yes |
|             uFP64 | 573440000 |     30x | 515.236 ms | 0.17% | 515.201 ms | 0.17% |   1.113G |     30x | 515.518 ms | 16384/16384 |       yes |
|       Native_FP64 | 573440000 |     25x | 614.740 ms | 0.04% | 614.704 ms | 0.04% | 932.872M |     25x | 614.426 ms | 16384/16384 |       yes |

## ablation_npb_ep

### [0] NVIDIA A40

|      Method       |   Pairs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s | Samples | Batch GPU  | Sum Err | Bit-Exact |
|-------------------|------------|---------|------------|-------|------------|-------|--------|---------|------------|---------|-----------|
|         SoftFloat | 1073741824 |     36x | 425.947 ms | 0.21% | 425.914 ms | 0.21% | 2.521G |     35x | 429.144 ms | 4.5e-13 |       yes |
| CCCL_fp64emu_high | 1073741824 |     43x | 353.841 ms | 0.04% | 353.809 ms | 0.04% | 3.035G |     43x | 354.092 ms | 4.5e-13 |       yes |
|      uFP64_Packed | 1073741824 |     56x | 268.788 ms | 0.29% | 268.757 ms | 0.29% | 3.995G |     56x | 268.962 ms | 4.5e-13 |       yes |
|             uFP64 | 1073741824 |    112x | 134.933 ms | 0.27% | 134.905 ms | 0.27% | 7.959G |    112x | 134.955 ms | 4.5e-13 |       yes |
|       Native_FP64 | 1073741824 |     63x | 238.343 ms | 0.05% | 238.314 ms | 0.05% | 4.506G |     63x | 238.250 ms | 4.5e-13 |       yes |

## ablation_stiff_ode

### [0] NVIDIA A40

|  Problem  |      Method       | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-----------|-------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| Robertson |         SoftFloat | 65536 |     59x | 255.308 ms | 0.04% | 255.278 ms | 0.04% | 256.724K |     59x | 255.323 ms | 65536/65536 |       yes |
|        E5 |         SoftFloat | 65536 |     17x | 889.970 ms | 0.09% | 889.930 ms | 0.09% |  73.642K |     17x | 890.091 ms | 65536/65536 |       yes |
| Robertson | CCCL_fp64emu_high | 65536 |     59x | 257.216 ms | 0.38% | 257.186 ms | 0.38% | 254.820K |     59x | 257.448 ms | 65536/65536 |       yes |
|        E5 | CCCL_fp64emu_high | 65536 |     17x | 886.879 ms | 0.78% | 886.839 ms | 0.78% |  73.898K |     17x | 886.427 ms | 65536/65536 |       yes |
| Robertson |      uFP64_Packed | 65536 |     41x | 365.952 ms | 1.23% | 365.920 ms | 1.23% | 179.099K |     41x | 366.197 ms | 65536/65536 |       yes |
|        E5 |      uFP64_Packed | 65536 |     13x |    1.204 s | 0.90% |    1.204 s | 0.90% |  54.424K |     13x |    1.204 s | 65536/65536 |       yes |
| Robertson |         uFP64_AoS | 65536 |    139x | 108.190 ms | 0.83% | 108.163 ms | 0.84% | 605.898K |    139x | 108.050 ms | 65536/65536 |       yes |
|        E5 |         uFP64_AoS | 65536 |     41x | 367.050 ms | 0.28% | 367.018 ms | 0.28% | 178.563K |     41x | 366.919 ms | 65536/65536 |       yes |
| Robertson |             uFP64 | 65536 |    141x | 106.813 ms | 0.40% | 106.787 ms | 0.40% | 613.709K |    141x | 106.992 ms | 65536/65536 |       yes |
|        E5 |             uFP64 | 65536 |     41x | 368.846 ms | 0.55% | 368.815 ms | 0.55% | 177.694K |     41x | 369.458 ms | 65536/65536 |       yes |
| Robertson |       Native_FP64 | 65536 |    115x | 131.279 ms | 1.16% | 131.252 ms | 1.16% | 499.314K |    115x | 131.319 ms | 65536/65536 |       yes |
|        E5 |       Native_FP64 | 65536 |     45x | 337.277 ms | 0.05% | 337.246 ms | 0.05% | 194.327K |     45x | 337.209 ms | 65536/65536 |       yes |

## ablation_orient2d

### [0] NVIDIA A40

|      Method       | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong | Bit-Exact |
|-------------------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------|-----------|
|         SoftFloat |   1048576 |    452x | 3.288 ms | 0.03% | 3.263 ms | 0.02% | 321.324M |    452x |  3.259 ms |     0 |       yes |
| CCCL_fp64emu_high |   1048576 |    304x | 3.961 ms | 0.03% | 3.936 ms | 0.03% | 266.382M |    304x |  3.787 ms |  2954 |        no |
|      uFP64_Packed |   1048576 |    700x | 5.349 ms | 1.40% | 5.324 ms | 1.41% | 196.942M |    700x |  5.343 ms |     0 |       yes |
|             uFP64 |   1048576 |    374x | 2.148 ms | 0.11% | 2.124 ms | 0.11% | 493.705M |    374x |  2.048 ms |     0 |       yes |
|       Native_FP64 |   1048576 |    432x | 1.915 ms | 0.05% | 1.891 ms | 0.05% | 554.612M |    432x |  1.888 ms |     0 |       yes |
