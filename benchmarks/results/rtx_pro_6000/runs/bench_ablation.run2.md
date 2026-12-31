# Devices

## [0] `NVIDIA RTX PRO 6000 Blackwell Server Edition`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 188
* SM Default Clock Rate: 2430 MHz
* Global Memory: 96751 MiB Free / 97311 MiB Total
* Global Memory Bus Peak: 1597 GB/sec (512-bit DDR @12481MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 131072 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/37] ablation_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 31.986801ms GPU, 32.564407ms CPU, 12.03s total GPU, 12.28s total wall, 376x 
Run:  [2/37] ablation_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 50.254723ms GPU, 50.980287ms CPU, 14.77s total GPU, 15.01s total wall, 294x 
Run:  [3/37] ablation_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 24.572779ms GPU, 25.149147ms CPU, 10.71s total GPU, 11.00s total wall, 436x 
Run:  [4/37] ablation_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 46.949762ms GPU, 47.678787ms CPU, 14.79s total GPU, 15.05s total wall, 315x 
Run:  [5/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64_Packed]
Pass: Cold: 22.188132ms GPU, 22.765405ms CPU, 8.12s total GPU, 8.36s total wall, 366x 
Run:  [6/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64_Packed]
Pass: Cold: 38.360787ms GPU, 39.084654ms CPU, 14.69s total GPU, 15.00s total wall, 383x 
Run:  [7/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 10.398555ms GPU, 10.974708ms CPU, 6.32s total GPU, 6.73s total wall, 608x 
Run:  [8/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 18.655803ms GPU, 19.379981ms CPU, 9.81s total GPU, 10.24s total wall, 526x 
Run:  [9/37] ablation_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 15.638326ms GPU, 16.214200ms CPU, 6.91s total GPU, 7.21s total wall, 442x 
Run:  [10/37] ablation_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 26.457687ms GPU, 27.182439ms CPU, 8.47s total GPU, 8.73s total wall, 320x 
Run:  [11/37] ablation_burrau [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 886.020450ms GPU, 886.039814ms CPU, 15.06s total GPU, 15.06s total wall, 17x 
Pass: Batch: 886.175853ms GPU, 15.06s total GPU, 15.07s total wall, 17x
Run:  [12/37] ablation_burrau [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 599.769642ms GPU, 599.789291ms CPU, 15.59s total GPU, 15.60s total wall, 26x 
Pass: Batch: 599.511338ms GPU, 15.59s total GPU, 15.59s total wall, 26x
Run:  [13/37] ablation_burrau [Device=0 Method=uFP64_Packed]
Pass: Cold: 375.274650ms GPU, 375.291834ms CPU, 15.01s total GPU, 15.02s total wall, 40x 
Pass: Batch: 375.259610ms GPU, 15.01s total GPU, 15.01s total wall, 40x
Run:  [14/37] ablation_burrau [Device=0 Method=uFP64]
Pass: Cold: 198.054398ms GPU, 198.070436ms CPU, 15.05s total GPU, 15.06s total wall, 76x 
Pass: Batch: 197.986495ms GPU, 15.05s total GPU, 15.05s total wall, 76x
Run:  [15/37] ablation_burrau [Device=0 Method=Native_FP64]
Pass: Cold: 270.937928ms GPU, 270.954216ms CPU, 15.17s total GPU, 15.18s total wall, 56x 
Pass: Batch: 270.083809ms GPU, 15.12s total GPU, 15.12s total wall, 56x
Run:  [16/37] ablation_npb_ep [Device=0 Method=SoftFloat]
Pass: Cold: 132.901815ms GPU, 132.917672ms CPU, 15.02s total GPU, 15.03s total wall, 113x 
Pass: Batch: 132.818302ms GPU, 15.01s total GPU, 15.01s total wall, 113x
Run:  [17/37] ablation_npb_ep [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 100.313449ms GPU, 100.329593ms CPU, 15.05s total GPU, 15.06s total wall, 150x 
Pass: Batch: 100.308684ms GPU, 15.05s total GPU, 15.05s total wall, 150x
Run:  [18/37] ablation_npb_ep [Device=0 Method=uFP64_Packed]
Pass: Cold: 79.427280ms GPU, 79.442675ms CPU, 15.01s total GPU, 15.03s total wall, 189x 
Pass: Batch: 79.425378ms GPU, 15.01s total GPU, 15.01s total wall, 189x
Run:  [19/37] ablation_npb_ep [Device=0 Method=uFP64]
Pass: Cold: 34.358387ms GPU, 34.373298ms CPU, 13.33s total GPU, 13.37s total wall, 388x 
Pass: Batch: 34.351312ms GPU, 13.33s total GPU, 13.33s total wall, 388x
Run:  [20/37] ablation_npb_ep [Device=0 Method=Native_FP64]
Pass: Cold: 75.209692ms GPU, 75.225291ms CPU, 15.04s total GPU, 15.06s total wall, 200x 
Pass: Batch: 75.220388ms GPU, 15.04s total GPU, 15.04s total wall, 200x
Run:  [21/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=SoftFloat]
Pass: Cold: 93.917619ms GPU, 93.933508ms CPU, 15.03s total GPU, 15.04s total wall, 160x 
Pass: Batch: 93.894690ms GPU, 15.02s total GPU, 15.02s total wall, 160x
Run:  [22/37] ablation_stiff_ode [Device=0 Problem=E5 Method=SoftFloat]
Pass: Cold: 261.922286ms GPU, 261.938713ms CPU, 15.19s total GPU, 15.20s total wall, 58x 
Pass: Batch: 261.910181ms GPU, 15.19s total GPU, 15.19s total wall, 58x
Run:  [23/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=CCCL_fp64emu_high]
Pass: Cold: 99.603327ms GPU, 99.619475ms CPU, 15.04s total GPU, 15.06s total wall, 151x 
Pass: Batch: 99.536477ms GPU, 15.03s total GPU, 15.03s total wall, 151x
Run:  [24/37] ablation_stiff_ode [Device=0 Problem=E5 Method=CCCL_fp64emu_high]
Pass: Cold: 279.924245ms GPU, 279.940797ms CPU, 15.12s total GPU, 15.12s total wall, 54x 
Pass: Batch: 279.727728ms GPU, 15.11s total GPU, 15.11s total wall, 54x
Run:  [25/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_Packed]
Pass: Cold: 120.313100ms GPU, 120.328856ms CPU, 15.04s total GPU, 15.05s total wall, 125x 
Pass: Batch: 120.002257ms GPU, 15.00s total GPU, 15.00s total wall, 125x
Run:  [26/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_Packed]
Pass: Cold: 380.262299ms GPU, 380.278930ms CPU, 15.21s total GPU, 15.21s total wall, 40x 
Pass: Batch: 379.928821ms GPU, 15.20s total GPU, 15.20s total wall, 40x
Run:  [27/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_AoS]
Pass: Cold: 45.292002ms GPU, 45.307090ms CPU, 14.99s total GPU, 15.03s total wall, 331x 
Pass: Batch: 45.281123ms GPU, 14.99s total GPU, 14.99s total wall, 331x
Run:  [28/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_AoS]
Pass: Cold: 128.150774ms GPU, 128.166688ms CPU, 14.99s total GPU, 15.01s total wall, 117x 
Pass: Batch: 128.168122ms GPU, 15.00s total GPU, 15.00s total wall, 117x
Run:  [29/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64]
Pass: Cold: 27.886782ms GPU, 27.901640ms CPU, 14.95s total GPU, 15.00s total wall, 536x 
Pass: Batch: 27.869036ms GPU, 14.94s total GPU, 14.94s total wall, 536x
Run:  [30/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64]
Pass: Cold: 130.700440ms GPU, 130.716701ms CPU, 15.03s total GPU, 15.04s total wall, 115x 
Pass: Batch: 130.686143ms GPU, 15.03s total GPU, 15.03s total wall, 115x
Run:  [31/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=Native_FP64]
Pass: Cold: 38.615796ms GPU, 38.630754ms CPU, 12.90s total GPU, 12.93s total wall, 334x 
Pass: Batch: 38.610654ms GPU, 12.90s total GPU, 12.90s total wall, 334x
Run:  [32/37] ablation_stiff_ode [Device=0 Problem=E5 Method=Native_FP64]
Pass: Cold: 103.000811ms GPU, 103.016361ms CPU, 15.04s total GPU, 15.05s total wall, 146x 
Pass: Batch: 102.990816ms GPU, 15.04s total GPU, 15.04s total wall, 146x
Run:  [33/37] ablation_orient2d [Device=0 Method=SoftFloat]
Pass: Cold: 1.176066ms GPU, 1.190617ms CPU, 0.36s total GPU, 0.38s total wall, 302x 
Pass: Batch: 1.166887ms GPU, 0.52s total GPU, 0.52s total wall, 448x
Run:  [34/37] ablation_orient2d [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.013664ms GPU, 1.028174ms CPU, 0.34s total GPU, 0.37s total wall, 338x 
Pass: Batch: 0.929100ms GPU, 0.52s total GPU, 0.52s total wall, 561x
Run:  [35/37] ablation_orient2d [Device=0 Method=uFP64_Packed]
Pass: Cold: 1.449266ms GPU, 1.463813ms CPU, 0.54s total GPU, 0.58s total wall, 376x 
Pass: Batch: 1.421633ms GPU, 0.53s total GPU, 0.53s total wall, 376x
Run:  [36/37] ablation_orient2d [Device=0 Method=uFP64]
Pass: Cold: 0.658526ms GPU, 0.673045ms CPU, 0.21s total GPU, 0.24s total wall, 322x 
Pass: Batch: 0.624397ms GPU, 0.52s total GPU, 0.52s total wall, 833x
Run:  [37/37] ablation_orient2d [Device=0 Method=Native_FP64]
Pass: Cold: 0.613753ms GPU, 0.628208ms CPU, 0.23s total GPU, 0.27s total wall, 382x 
Pass: Batch: 0.609060ms GPU, 0.52s total GPU, 0.52s total wall, 860x
```

# Benchmark Results

## ablation_minimd

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Workload |      Method       | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |    Exact    | Bit-Exact |
|----------|-------------------|-----------|---------|-----------|-------|-----------|-------|----------|-------------|-----------|
|   LJ_32k |         SoftFloat |   3200000 |    376x | 32.564 ms | 0.02% | 31.987 ms | 0.02% | 100.041M | 32000/32000 |       yes |
|  EAM_32k |         SoftFloat |   3200000 |    294x | 50.980 ms | 0.02% | 50.255 ms | 0.02% |  63.676M | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_high |   3200000 |    436x | 25.149 ms | 0.02% | 24.573 ms | 0.02% | 130.225M | 32000/32000 |       yes |
|  EAM_32k | CCCL_fp64emu_high |   3200000 |    315x | 47.679 ms | 0.09% | 46.950 ms | 0.09% |  68.158M | 32000/32000 |       yes |
|   LJ_32k |      uFP64_Packed |   3200000 |    366x | 22.765 ms | 0.04% | 22.188 ms | 0.04% | 144.221M | 32000/32000 |       yes |
|  EAM_32k |      uFP64_Packed |   3200000 |    383x | 39.085 ms | 0.06% | 38.361 ms | 0.06% |  83.419M | 32000/32000 |       yes |
|   LJ_32k |             uFP64 |   3200000 |    608x | 10.975 ms | 0.12% | 10.399 ms | 0.12% | 307.735M | 32000/32000 |       yes |
|  EAM_32k |             uFP64 |   3200000 |    526x | 19.380 ms | 0.04% | 18.656 ms | 0.04% | 171.528M | 32000/32000 |       yes |
|   LJ_32k |       Native_FP64 |   3200000 |    442x | 16.214 ms | 0.02% | 15.638 ms | 0.02% | 204.625M | 32000/32000 |       yes |
|  EAM_32k |       Native_FP64 |   3200000 |    320x | 27.182 ms | 0.01% | 26.458 ms | 0.01% | 120.948M | 32000/32000 |       yes |

## ablation_burrau

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Method       | TrajSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
|  SoftFloat_Inline | 573440000 |     17x | 886.040 ms | 0.07% | 886.020 ms | 0.07% | 647.209M |     17x | 886.176 ms | 16384/16384 |       yes |
| CCCL_fp64emu_high | 573440000 |     26x | 599.789 ms | 0.01% | 599.770 ms | 0.00% | 956.100M |     26x | 599.511 ms | 16384/16384 |       yes |
|      uFP64_Packed | 573440000 |     40x | 375.292 ms | 0.01% | 375.275 ms | 0.01% |   1.528G |     40x | 375.260 ms | 16384/16384 |       yes |
|             uFP64 | 573440000 |     76x | 198.070 ms | 0.04% | 198.054 ms | 0.04% |   2.895G |     76x | 197.986 ms | 16384/16384 |       yes |
|       Native_FP64 | 573440000 |     56x | 270.954 ms | 0.10% | 270.938 ms | 0.10% |   2.116G |     56x | 270.084 ms | 16384/16384 |       yes |

## ablation_npb_ep

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Method       |   Pairs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Sum Err | Bit-Exact |
|-------------------|------------|---------|------------|-------|------------|-------|---------|---------|------------|---------|-----------|
|         SoftFloat | 1073741824 |    113x | 132.918 ms | 0.04% | 132.902 ms | 0.04% |  8.079G |    113x | 132.818 ms | 4.5e-13 |       yes |
| CCCL_fp64emu_high | 1073741824 |    150x | 100.330 ms | 0.02% | 100.313 ms | 0.02% | 10.704G |    150x | 100.309 ms | 4.5e-13 |       yes |
|      uFP64_Packed | 1073741824 |    189x |  79.443 ms | 0.04% |  79.427 ms | 0.04% | 13.519G |    189x |  79.425 ms | 4.5e-13 |       yes |
|             uFP64 | 1073741824 |    388x |  34.373 ms | 0.01% |  34.358 ms | 0.01% | 31.251G |    388x |  34.351 ms | 4.5e-13 |       yes |
|       Native_FP64 | 1073741824 |    200x |  75.225 ms | 0.05% |  75.210 ms | 0.05% | 14.277G |    200x |  75.220 ms | 4.5e-13 |       yes |

## ablation_stiff_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Problem  |      Method       | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-----------|-------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| Robertson |         SoftFloat | 65536 |    160x |  93.934 ms | 0.03% |  93.918 ms | 0.03% | 697.803K |    160x |  93.895 ms | 65536/65536 |       yes |
|        E5 |         SoftFloat | 65536 |     58x | 261.939 ms | 0.02% | 261.922 ms | 0.02% | 250.212K |     58x | 261.910 ms | 65536/65536 |       yes |
| Robertson | CCCL_fp64emu_high | 65536 |    151x |  99.619 ms | 0.30% |  99.603 ms | 0.30% | 657.970K |    151x |  99.536 ms | 65536/65536 |       yes |
|        E5 | CCCL_fp64emu_high | 65536 |     54x | 279.941 ms | 0.59% | 279.924 ms | 0.59% | 234.120K |     54x | 279.728 ms | 65536/65536 |       yes |
| Robertson |      uFP64_Packed | 65536 |    125x | 120.329 ms | 1.35% | 120.313 ms | 1.35% | 544.712K |    125x | 120.002 ms | 65536/65536 |       yes |
|        E5 |      uFP64_Packed | 65536 |     40x | 380.279 ms | 0.33% | 380.262 ms | 0.33% | 172.344K |     40x | 379.929 ms | 65536/65536 |       yes |
| Robertson |         uFP64_AoS | 65536 |    331x |  45.307 ms | 0.18% |  45.292 ms | 0.18% |   1.447M |    331x |  45.281 ms | 65536/65536 |       yes |
|        E5 |         uFP64_AoS | 65536 |    117x | 128.167 ms | 0.36% | 128.151 ms | 0.36% | 511.398K |    117x | 128.168 ms | 65536/65536 |       yes |
| Robertson |             uFP64 | 65536 |    536x |  27.902 ms | 0.15% |  27.887 ms | 0.15% |   2.350M |    536x |  27.869 ms | 65536/65536 |       yes |
|        E5 |             uFP64 | 65536 |    115x | 130.717 ms | 0.23% | 130.700 ms | 0.23% | 501.421K |    115x | 130.686 ms | 65536/65536 |       yes |
| Robertson |       Native_FP64 | 65536 |    334x |  38.631 ms | 0.01% |  38.616 ms | 0.01% |   1.697M |    334x |  38.611 ms | 65536/65536 |       yes |
|        E5 |       Native_FP64 | 65536 |    146x | 103.016 ms | 0.01% | 103.001 ms | 0.01% | 636.267K |    146x | 102.991 ms | 65536/65536 |       yes |

## ablation_orient2d

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------|-----------|
|         SoftFloat |   1048576 |    302x |   1.191 ms | 0.09% |   1.176 ms | 0.08% | 891.596M |    448x |   1.167 ms |     0 |       yes |
| CCCL_fp64emu_high |   1048576 |    338x |   1.028 ms | 0.99% |   1.014 ms | 1.01% |   1.034G |    561x | 929.100 us |  2954 |        no |
|      uFP64_Packed |   1048576 |    376x |   1.464 ms | 0.97% |   1.449 ms | 0.98% | 723.522M |    376x |   1.422 ms |     0 |       yes |
|             uFP64 |   1048576 |    322x | 673.045 us | 0.80% | 658.526 us | 0.81% |   1.592G |    833x | 624.397 us |     0 |       yes |
|       Native_FP64 |   1048576 |    382x | 628.208 us | 0.26% | 613.753 us | 0.25% |   1.708G |    860x | 609.060 us |     0 |       yes |
