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
Run:  [1/37] ablation_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 15.637709ms GPU, 16.218850ms CPU, 5.91s total GPU, 6.16s total wall, 378x 
Run:  [2/37] ablation_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 26.457542ms GPU, 27.185215ms CPU, 9.58s total GPU, 9.87s total wall, 362x 
Run:  [3/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 10.479836ms GPU, 11.054456ms CPU, 4.19s total GPU, 4.46s total wall, 400x 
Run:  [4/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 18.776657ms GPU, 19.501241ms CPU, 7.74s total GPU, 8.07s total wall, 412x 
Run:  [5/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64_Packed]
Pass: Cold: 22.274035ms GPU, 22.852144ms CPU, 8.02s total GPU, 8.26s total wall, 360x 
Run:  [6/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64_Packed]
Pass: Cold: 38.513012ms GPU, 39.237592ms CPU, 14.71s total GPU, 15.02s total wall, 382x 
Run:  [7/37] ablation_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 24.574228ms GPU, 25.151825ms CPU, 8.80s total GPU, 9.04s total wall, 358x 
Run:  [8/37] ablation_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 46.785127ms GPU, 47.510039ms CPU, 14.78s total GPU, 15.04s total wall, 316x 
Run:  [9/37] ablation_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 31.945843ms GPU, 32.522609ms CPU, 14.70s total GPU, 15.00s total wall, 460x 
Run:  [10/37] ablation_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 50.257993ms GPU, 50.985604ms CPU, 14.78s total GPU, 15.02s total wall, 294x 
Run:  [11/37] ablation_burrau [Device=0 Method=Native_FP64]
Pass: Cold: 270.906349ms GPU, 270.923132ms CPU, 15.17s total GPU, 15.18s total wall, 56x 
Pass: Batch: 270.136048ms GPU, 15.13s total GPU, 15.13s total wall, 56x
Run:  [12/37] ablation_burrau [Device=0 Method=uFP64]
Pass: Cold: 198.159509ms GPU, 198.175623ms CPU, 15.06s total GPU, 15.07s total wall, 76x 
Pass: Batch: 198.155597ms GPU, 15.06s total GPU, 15.06s total wall, 76x
Run:  [13/37] ablation_burrau [Device=0 Method=uFP64_Packed]
Pass: Cold: 375.289752ms GPU, 375.306340ms CPU, 15.01s total GPU, 15.02s total wall, 40x 
Pass: Batch: 375.246461ms GPU, 15.01s total GPU, 15.01s total wall, 40x
Run:  [14/37] ablation_burrau [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 599.459329ms GPU, 599.477033ms CPU, 15.59s total GPU, 15.59s total wall, 26x 
Pass: Batch: 599.060857ms GPU, 15.58s total GPU, 15.58s total wall, 26x
Run:  [15/37] ablation_burrau [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 885.888058ms GPU, 885.906880ms CPU, 15.06s total GPU, 15.06s total wall, 17x 
Pass: Batch: 886.052688ms GPU, 15.06s total GPU, 15.06s total wall, 17x
Run:  [16/37] ablation_npb_ep [Device=0 Method=Native_FP64]
Pass: Cold: 75.220279ms GPU, 75.235765ms CPU, 15.04s total GPU, 15.06s total wall, 200x 
Pass: Batch: 75.217554ms GPU, 15.04s total GPU, 15.04s total wall, 200x
Run:  [17/37] ablation_npb_ep [Device=0 Method=uFP64]
Pass: Cold: 34.358447ms GPU, 34.373419ms CPU, 12.23s total GPU, 12.27s total wall, 356x 
Pass: Batch: 34.355879ms GPU, 12.23s total GPU, 12.23s total wall, 356x
Run:  [18/37] ablation_npb_ep [Device=0 Method=uFP64_Packed]
Pass: Cold: 79.426814ms GPU, 79.441886ms CPU, 15.01s total GPU, 15.03s total wall, 189x 
Pass: Batch: 79.429518ms GPU, 15.01s total GPU, 15.01s total wall, 189x
Run:  [19/37] ablation_npb_ep [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 100.311422ms GPU, 100.327247ms CPU, 15.05s total GPU, 15.06s total wall, 150x 
Pass: Batch: 100.311078ms GPU, 15.05s total GPU, 15.05s total wall, 150x
Run:  [20/37] ablation_npb_ep [Device=0 Method=SoftFloat]
Pass: Cold: 132.819506ms GPU, 132.835491ms CPU, 15.01s total GPU, 15.02s total wall, 113x 
Pass: Batch: 132.818367ms GPU, 15.01s total GPU, 15.01s total wall, 113x
Run:  [21/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=Native_FP64]
Pass: Cold: 38.626083ms GPU, 38.641372ms CPU, 14.99s total GPU, 15.03s total wall, 388x 
Pass: Batch: 38.622747ms GPU, 14.99s total GPU, 14.99s total wall, 388x
Run:  [22/37] ablation_stiff_ode [Device=0 Problem=E5 Method=Native_FP64]
Pass: Cold: 103.018819ms GPU, 103.034533ms CPU, 15.04s total GPU, 15.06s total wall, 146x 
Pass: Batch: 103.013172ms GPU, 15.04s total GPU, 15.04s total wall, 146x
Run:  [23/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64]
Pass: Cold: 27.888424ms GPU, 27.903552ms CPU, 14.95s total GPU, 15.00s total wall, 536x 
Pass: Batch: 27.872796ms GPU, 14.94s total GPU, 14.94s total wall, 536x
Run:  [24/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64]
Pass: Cold: 130.579731ms GPU, 130.595990ms CPU, 15.02s total GPU, 15.03s total wall, 115x 
Pass: Batch: 130.521671ms GPU, 15.01s total GPU, 15.01s total wall, 115x
Run:  [25/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_AoS]
Pass: Cold: 45.280131ms GPU, 45.295037ms CPU, 14.99s total GPU, 15.02s total wall, 331x 
Pass: Batch: 45.256892ms GPU, 14.98s total GPU, 14.98s total wall, 331x
Run:  [26/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_AoS]
Pass: Cold: 128.176477ms GPU, 128.191673ms CPU, 15.00s total GPU, 15.01s total wall, 117x 
Pass: Batch: 128.177799ms GPU, 15.00s total GPU, 15.00s total wall, 117x
Run:  [27/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_Packed]
Pass: Cold: 119.699996ms GPU, 119.715172ms CPU, 15.08s total GPU, 15.09s total wall, 126x 
Pass: Batch: 119.757461ms GPU, 15.09s total GPU, 15.09s total wall, 126x
Run:  [28/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_Packed]
Pass: Cold: 394.979760ms GPU, 394.995581ms CPU, 15.01s total GPU, 15.01s total wall, 38x 
Pass: Batch: 395.079652ms GPU, 15.01s total GPU, 15.01s total wall, 38x
Run:  [29/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=CCCL_fp64emu_high]
Pass: Cold: 99.355657ms GPU, 99.371704ms CPU, 15.00s total GPU, 15.02s total wall, 151x 
Pass: Batch: 99.414983ms GPU, 15.01s total GPU, 15.01s total wall, 151x
Run:  [30/37] ablation_stiff_ode [Device=0 Problem=E5 Method=CCCL_fp64emu_high]
Pass: Cold: 278.069645ms GPU, 278.085948ms CPU, 15.02s total GPU, 15.02s total wall, 54x 
Pass: Batch: 278.725213ms GPU, 15.05s total GPU, 15.05s total wall, 54x
Run:  [31/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=SoftFloat]
Pass: Cold: 93.913792ms GPU, 93.929923ms CPU, 15.03s total GPU, 15.04s total wall, 160x 
Pass: Batch: 93.892786ms GPU, 15.02s total GPU, 15.02s total wall, 160x
Run:  [32/37] ablation_stiff_ode [Device=0 Problem=E5 Method=SoftFloat]
Pass: Cold: 261.964889ms GPU, 261.981082ms CPU, 15.19s total GPU, 15.20s total wall, 58x 
Pass: Batch: 261.971340ms GPU, 15.19s total GPU, 15.19s total wall, 58x
Run:  [33/37] ablation_orient2d [Device=0 Method=Native_FP64]
Pass: Cold: 0.613988ms GPU, 0.628526ms CPU, 0.20s total GPU, 0.23s total wall, 330x 
Pass: Batch: 0.609090ms GPU, 0.52s total GPU, 0.52s total wall, 857x
Run:  [34/37] ablation_orient2d [Device=0 Method=uFP64]
Pass: Cold: 0.735983ms GPU, 0.750532ms CPU, 0.27s total GPU, 0.30s total wall, 362x 
Pass: Batch: 0.624367ms GPU, 0.52s total GPU, 0.52s total wall, 835x
Run:  [35/37] ablation_orient2d [Device=0 Method=uFP64_Packed]
Pass: Cold: 1.677585ms GPU, 1.692214ms CPU, 0.72s total GPU, 0.75s total wall, 428x 
Pass: Batch: 1.420362ms GPU, 0.61s total GPU, 0.61s total wall, 428x
Run:  [36/37] ablation_orient2d [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.055074ms GPU, 1.069643ms CPU, 0.41s total GPU, 0.44s total wall, 388x 
Pass: Batch: 0.929054ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [37/37] ablation_orient2d [Device=0 Method=SoftFloat]
Pass: Cold: 1.175408ms GPU, 1.190130ms CPU, 0.10s total GPU, 0.11s total wall, 88x 
Pass: Batch: 1.165932ms GPU, 0.52s total GPU, 0.52s total wall, 449x
```

# Benchmark Results

## ablation_minimd

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Workload |      Method       | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |    Exact    | Bit-Exact |
|----------|-------------------|-----------|---------|-----------|-------|-----------|-------|----------|-------------|-----------|
|   LJ_32k |       Native_FP64 |   3200000 |    378x | 16.219 ms | 0.02% | 15.638 ms | 0.02% | 204.634M | 32000/32000 |       yes |
|  EAM_32k |       Native_FP64 |   3200000 |    362x | 27.185 ms | 0.02% | 26.458 ms | 0.01% | 120.948M | 32000/32000 |       yes |
|   LJ_32k |             uFP64 |   3200000 |    400x | 11.054 ms | 0.11% | 10.480 ms | 0.11% | 305.348M | 32000/32000 |       yes |
|  EAM_32k |             uFP64 |   3200000 |    412x | 19.501 ms | 0.07% | 18.777 ms | 0.07% | 170.424M | 32000/32000 |       yes |
|   LJ_32k |      uFP64_Packed |   3200000 |    360x | 22.852 ms | 0.04% | 22.274 ms | 0.04% | 143.665M | 32000/32000 |       yes |
|  EAM_32k |      uFP64_Packed |   3200000 |    382x | 39.238 ms | 0.05% | 38.513 ms | 0.05% |  83.089M | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_high |   3200000 |    358x | 25.152 ms | 0.02% | 24.574 ms | 0.02% | 130.218M | 32000/32000 |       yes |
|  EAM_32k | CCCL_fp64emu_high |   3200000 |    316x | 47.510 ms | 0.03% | 46.785 ms | 0.03% |  68.398M | 32000/32000 |       yes |
|   LJ_32k |         SoftFloat |   3200000 |    460x | 32.523 ms | 0.16% | 31.946 ms | 0.16% | 100.170M | 32000/32000 |       yes |
|  EAM_32k |         SoftFloat |   3200000 |    294x | 50.986 ms | 0.03% | 50.258 ms | 0.03% |  63.671M | 32000/32000 |       yes |

## ablation_burrau

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Method       | TrajSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
|       Native_FP64 | 573440000 |     56x | 270.923 ms | 0.08% | 270.906 ms | 0.08% |   2.117G |     56x | 270.136 ms | 16384/16384 |       yes |
|             uFP64 | 573440000 |     76x | 198.176 ms | 0.01% | 198.160 ms | 0.01% |   2.894G |     76x | 198.156 ms | 16384/16384 |       yes |
|      uFP64_Packed | 573440000 |     40x | 375.306 ms | 0.01% | 375.290 ms | 0.01% |   1.528G |     40x | 375.246 ms | 16384/16384 |       yes |
| CCCL_fp64emu_high | 573440000 |     26x | 599.477 ms | 0.05% | 599.459 ms | 0.05% | 956.595M |     26x | 599.061 ms | 16384/16384 |       yes |
|  SoftFloat_Inline | 573440000 |     17x | 885.907 ms | 0.06% | 885.888 ms | 0.06% | 647.305M |     17x | 886.053 ms | 16384/16384 |       yes |

## ablation_npb_ep

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Method       |   Pairs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Sum Err | Bit-Exact |
|-------------------|------------|---------|------------|-------|------------|-------|---------|---------|------------|---------|-----------|
|       Native_FP64 | 1073741824 |    200x |  75.236 ms | 0.01% |  75.220 ms | 0.01% | 14.275G |    200x |  75.218 ms | 4.5e-13 |       yes |
|             uFP64 | 1073741824 |    356x |  34.373 ms | 0.01% |  34.358 ms | 0.01% | 31.251G |    356x |  34.356 ms | 4.5e-13 |       yes |
|      uFP64_Packed | 1073741824 |    189x |  79.442 ms | 0.04% |  79.427 ms | 0.04% | 13.519G |    189x |  79.430 ms | 4.5e-13 |       yes |
| CCCL_fp64emu_high | 1073741824 |    150x | 100.327 ms | 0.02% | 100.311 ms | 0.02% | 10.704G |    150x | 100.311 ms | 4.5e-13 |       yes |
|         SoftFloat | 1073741824 |    113x | 132.835 ms | 0.01% | 132.820 ms | 0.01% |  8.084G |    113x | 132.818 ms | 4.5e-13 |       yes |

## ablation_stiff_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Problem  |      Method       | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-----------|-------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| Robertson |       Native_FP64 | 65536 |    388x |  38.641 ms | 0.01% |  38.626 ms | 0.01% |   1.697M |    388x |  38.623 ms | 65536/65536 |       yes |
|        E5 |       Native_FP64 | 65536 |    146x | 103.035 ms | 0.01% | 103.019 ms | 0.01% | 636.156K |    146x | 103.013 ms | 65536/65536 |       yes |
| Robertson |             uFP64 | 65536 |    536x |  27.904 ms | 0.14% |  27.888 ms | 0.14% |   2.350M |    536x |  27.873 ms | 65536/65536 |       yes |
|        E5 |             uFP64 | 65536 |    115x | 130.596 ms | 0.19% | 130.580 ms | 0.19% | 501.885K |    115x | 130.522 ms | 65536/65536 |       yes |
| Robertson |         uFP64_AoS | 65536 |    331x |  45.295 ms | 0.18% |  45.280 ms | 0.18% |   1.447M |    331x |  45.257 ms | 65536/65536 |       yes |
|        E5 |         uFP64_AoS | 65536 |    117x | 128.192 ms | 0.44% | 128.176 ms | 0.44% | 511.295K |    117x | 128.178 ms | 65536/65536 |       yes |
| Robertson |      uFP64_Packed | 65536 |    126x | 119.715 ms | 1.24% | 119.700 ms | 1.24% | 547.502K |    126x | 119.757 ms | 65536/65536 |       yes |
|        E5 |      uFP64_Packed | 65536 |     38x | 394.996 ms | 0.14% | 394.980 ms | 0.14% | 165.922K |     38x | 395.080 ms | 65536/65536 |       yes |
| Robertson | CCCL_fp64emu_high | 65536 |    151x |  99.372 ms | 0.33% |  99.356 ms | 0.33% | 659.610K |    151x |  99.415 ms | 65536/65536 |       yes |
|        E5 | CCCL_fp64emu_high | 65536 |     54x | 278.086 ms | 0.70% | 278.070 ms | 0.70% | 235.682K |     54x | 278.725 ms | 65536/65536 |       yes |
| Robertson |         SoftFloat | 65536 |    160x |  93.930 ms | 0.02% |  93.914 ms | 0.02% | 697.831K |    160x |  93.893 ms | 65536/65536 |       yes |
|        E5 |         SoftFloat | 65536 |     58x | 261.981 ms | 0.01% | 261.965 ms | 0.01% | 250.171K |     58x | 261.971 ms | 65536/65536 |       yes |

## ablation_orient2d

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------|-----------|
|       Native_FP64 |   1048576 |    330x | 628.526 us | 0.28% | 613.988 us | 0.27% |   1.708G |    857x | 609.090 us |     0 |       yes |
|             uFP64 |   1048576 |    362x | 750.532 us | 0.78% | 735.983 us | 0.79% |   1.425G |    835x | 624.367 us |     0 |       yes |
|      uFP64_Packed |   1048576 |    428x |   1.692 ms | 0.60% |   1.678 ms | 0.60% | 625.051M |    428x |   1.420 ms |     0 |       yes |
| CCCL_fp64emu_high |   1048576 |    388x |   1.070 ms | 0.88% |   1.055 ms | 0.90% | 993.841M |    562x | 929.054 us |  2954 |        no |
|         SoftFloat |   1048576 |     88x |   1.190 ms | 0.07% |   1.175 ms | 0.05% | 892.095M |    449x |   1.166 ms |     0 |       yes |
