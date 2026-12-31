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
Run:  [1/37] ablation_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 19.318765ms GPU, 20.326519ms CPU, 6.14s total GPU, 6.49s total wall, 318x 
Run:  [2/37] ablation_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 32.786422ms GPU, 34.067410ms CPU, 14.43s total GPU, 15.03s total wall, 440x 
Run:  [3/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 13.577096ms GPU, 14.583230ms CPU, 4.86s total GPU, 5.26s total wall, 358x 
Run:  [4/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 24.911825ms GPU, 26.190154ms CPU, 14.20s total GPU, 14.98s total wall, 570x 
Run:  [5/37] ablation_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 31.328924ms GPU, 32.338364ms CPU, 14.51s total GPU, 15.02s total wall, 463x 
Run:  [6/37] ablation_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 61.203815ms GPU, 62.482751ms CPU, 14.69s total GPU, 15.02s total wall, 240x 
Run:  [7/37] ablation_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 38.094599ms GPU, 39.104152ms CPU, 14.59s total GPU, 15.01s total wall, 383x 
Run:  [8/37] ablation_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 66.606481ms GPU, 67.891114ms CPU, 14.72s total GPU, 15.03s total wall, 221x 
Run:  [9/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64_Packed]
Pass: Cold: 31.526525ms GPU, 32.542092ms CPU, 14.50s total GPU, 15.02s total wall, 460x 
Run:  [10/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64_Packed]
Pass: Cold: 55.682569ms GPU, 56.962808ms CPU, 14.64s total GPU, 15.01s total wall, 263x 
Run:  [11/37] ablation_burrau [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 786.828671ms GPU, 786.882960ms CPU, 15.74s total GPU, 15.74s total wall, 20x 
Pass: Batch: 786.787451ms GPU, 15.74s total GPU, 15.74s total wall, 20x
Run:  [12/37] ablation_burrau [Device=0 Method=Native_FP64]
Pass: Cold: 307.070963ms GPU, 307.107037ms CPU, 15.05s total GPU, 15.05s total wall, 49x 
Pass: Batch: 306.854234ms GPU, 15.04s total GPU, 15.04s total wall, 49x
Run:  [13/37] ablation_burrau [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 1040.285897ms GPU, 1040.342043ms CPU, 15.60s total GPU, 15.61s total wall, 15x 
Pass: Batch: 1040.264714ms GPU, 15.60s total GPU, 15.60s total wall, 15x
Run:  [14/37] ablation_burrau [Device=0 Method=uFP64_Packed]
Pass: Cold: 508.967000ms GPU, 509.005008ms CPU, 15.27s total GPU, 15.27s total wall, 30x 
Pass: Batch: 509.137907ms GPU, 15.27s total GPU, 15.27s total wall, 30x
Run:  [15/37] ablation_burrau [Device=0 Method=uFP64]
Pass: Cold: 257.093152ms GPU, 257.127358ms CPU, 15.17s total GPU, 15.18s total wall, 59x 
Pass: Batch: 257.361215ms GPU, 15.18s total GPU, 15.18s total wall, 59x
Run:  [16/37] ablation_npb_ep [Device=0 Method=Native_FP64]
Pass: Cold: 95.623717ms GPU, 95.652196ms CPU, 15.01s total GPU, 15.03s total wall, 157x 
Pass: Batch: 95.595329ms GPU, 15.01s total GPU, 15.01s total wall, 157x
Run:  [17/37] ablation_npb_ep [Device=0 Method=uFP64_Packed]
Pass: Cold: 107.696359ms GPU, 107.728049ms CPU, 15.08s total GPU, 15.09s total wall, 140x 
Pass: Batch: 107.831726ms GPU, 15.10s total GPU, 15.10s total wall, 140x
Run:  [18/37] ablation_npb_ep [Device=0 Method=uFP64]
Pass: Cold: 54.044537ms GPU, 54.072210ms CPU, 14.97s total GPU, 15.00s total wall, 277x 
Pass: Batch: 54.159038ms GPU, 15.00s total GPU, 15.00s total wall, 277x
Run:  [19/37] ablation_npb_ep [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 143.488018ms GPU, 143.518186ms CPU, 15.07s total GPU, 15.08s total wall, 105x 
Pass: Batch: 143.485259ms GPU, 15.07s total GPU, 15.07s total wall, 105x
Run:  [20/37] ablation_npb_ep [Device=0 Method=SoftFloat]
Pass: Cold: 176.175276ms GPU, 176.204877ms CPU, 15.15s total GPU, 15.16s total wall, 86x 
Pass: Batch: 176.137021ms GPU, 15.15s total GPU, 15.15s total wall, 86x
Run:  [21/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=Native_FP64]
Pass: Cold: 49.247211ms GPU, 49.275083ms CPU, 14.97s total GPU, 15.00s total wall, 304x 
Pass: Batch: 49.237986ms GPU, 14.97s total GPU, 14.97s total wall, 304x
Run:  [22/37] ablation_stiff_ode [Device=0 Problem=E5 Method=Native_FP64]
Pass: Cold: 130.062439ms GPU, 130.092206ms CPU, 15.09s total GPU, 15.10s total wall, 116x 
Pass: Batch: 129.888554ms GPU, 15.07s total GPU, 15.07s total wall, 116x
Run:  [23/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_AoS]
Pass: Cold: 45.707331ms GPU, 45.734607ms CPU, 14.99s total GPU, 15.03s total wall, 328x 
Pass: Batch: 45.717485ms GPU, 15.00s total GPU, 15.00s total wall, 328x
Run:  [24/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_AoS]
Pass: Cold: 176.859585ms GPU, 176.890135ms CPU, 15.03s total GPU, 15.04s total wall, 85x 
Pass: Batch: 176.897164ms GPU, 15.04s total GPU, 15.04s total wall, 85x
Run:  [25/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64]
Pass: Cold: 46.457538ms GPU, 46.484432ms CPU, 15.01s total GPU, 15.04s total wall, 323x 
Pass: Batch: 46.476441ms GPU, 15.01s total GPU, 15.01s total wall, 323x
Run:  [26/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64]
Pass: Cold: 130.536233ms GPU, 130.567791ms CPU, 15.01s total GPU, 15.02s total wall, 115x 
Pass: Batch: 130.539935ms GPU, 15.01s total GPU, 15.01s total wall, 115x
Run:  [27/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_Packed]
Pass: Cold: 132.974257ms GPU, 133.003592ms CPU, 15.03s total GPU, 15.04s total wall, 113x 
Pass: Batch: 132.715064ms GPU, 15.00s total GPU, 15.00s total wall, 113x
Run:  [28/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_Packed]
Pass: Cold: 461.085951ms GPU, 461.125263ms CPU, 15.22s total GPU, 15.22s total wall, 33x 
Pass: Batch: 462.660300ms GPU, 15.27s total GPU, 15.27s total wall, 33x
Run:  [29/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=CCCL_fp64emu_high]
Pass: Cold: 113.141206ms GPU, 113.168711ms CPU, 15.05s total GPU, 15.06s total wall, 133x 
Pass: Batch: 112.978262ms GPU, 15.03s total GPU, 15.03s total wall, 133x
Run:  [30/37] ablation_stiff_ode [Device=0 Problem=E5 Method=CCCL_fp64emu_high]
Pass: Cold: 304.269066ms GPU, 304.304381ms CPU, 15.21s total GPU, 15.22s total wall, 50x 
Pass: Batch: 304.461497ms GPU, 15.22s total GPU, 15.22s total wall, 50x
Run:  [31/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=SoftFloat]
Pass: Cold: 92.034313ms GPU, 92.062797ms CPU, 15.00s total GPU, 15.02s total wall, 163x 
Pass: Batch: 92.040809ms GPU, 15.00s total GPU, 15.00s total wall, 163x
Run:  [32/37] ablation_stiff_ode [Device=0 Problem=E5 Method=SoftFloat]
Pass: Cold: 371.801508ms GPU, 371.836734ms CPU, 15.24s total GPU, 15.25s total wall, 41x 
Pass: Batch: 370.702110ms GPU, 15.20s total GPU, 15.20s total wall, 41x
Run:  [33/37] ablation_orient2d [Device=0 Method=SoftFloat]
Pass: Cold: 1.366376ms GPU, 1.390119ms CPU, 0.60s total GPU, 0.63s total wall, 438x 
Pass: Batch: 1.358233ms GPU, 0.59s total GPU, 0.59s total wall, 438x
Run:  [34/37] ablation_orient2d [Device=0 Method=uFP64_Packed]
Pass: Cold: 2.224828ms GPU, 2.249829ms CPU, 1.49s total GPU, 1.54s total wall, 670x 
Pass: Batch: 2.081500ms GPU, 1.39s total GPU, 1.39s total wall, 670x
Run:  [35/37] ablation_orient2d [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.688298ms GPU, 1.713424ms CPU, 0.70s total GPU, 0.73s total wall, 414x 
Pass: Batch: 1.596253ms GPU, 0.66s total GPU, 0.66s total wall, 414x
Run:  [36/37] ablation_orient2d [Device=0 Method=uFP64]
Pass: Cold: 0.955666ms GPU, 0.980329ms CPU, 0.53s total GPU, 0.57s total wall, 556x 
Pass: Batch: 0.888770ms GPU, 0.51s total GPU, 0.51s total wall, 579x
Run:  [37/37] ablation_orient2d [Device=0 Method=Native_FP64]
Pass: Cold: 0.780079ms GPU, 0.804398ms CPU, 0.28s total GPU, 0.31s total wall, 356x 
Pass: Batch: 0.774773ms GPU, 0.52s total GPU, 0.52s total wall, 671x
```

# Benchmark Results

## ablation_minimd

### [0] NVIDIA GeForce RTX 4090

| Workload |      Method       | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |    Exact    | Bit-Exact |
|----------|-------------------|-----------|---------|-----------|-------|-----------|-------|----------|-------------|-----------|
|   LJ_32k |       Native_FP64 |   3200000 |    318x | 20.327 ms | 0.07% | 19.319 ms | 0.01% | 165.642M | 32000/32000 |       yes |
|  EAM_32k |       Native_FP64 |   3200000 |    440x | 34.067 ms | 0.06% | 32.786 ms | 0.01% |  97.601M | 32000/32000 |       yes |
|   LJ_32k |             uFP64 |   3200000 |    358x | 14.583 ms | 0.12% | 13.577 ms | 0.08% | 235.691M | 32000/32000 |       yes |
|  EAM_32k |             uFP64 |   3200000 |    570x | 26.190 ms | 0.21% | 24.912 ms | 0.20% | 128.453M | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_high |   3200000 |    463x | 32.338 ms | 0.05% | 31.329 ms | 0.03% | 102.142M | 32000/32000 |       yes |
|  EAM_32k | CCCL_fp64emu_high |   3200000 |    240x | 62.483 ms | 0.04% | 61.204 ms | 0.03% |  52.284M | 32000/32000 |       yes |
|   LJ_32k |         SoftFloat |   3200000 |    383x | 39.104 ms | 0.04% | 38.095 ms | 0.01% |  84.001M | 32000/32000 |       yes |
|  EAM_32k |         SoftFloat |   3200000 |    221x | 67.891 ms | 0.04% | 66.606 ms | 0.03% |  48.043M | 32000/32000 |       yes |
|   LJ_32k |      uFP64_Packed |   3200000 |    460x | 32.542 ms | 0.16% | 31.527 ms | 0.16% | 101.502M | 32000/32000 |       yes |
|  EAM_32k |      uFP64_Packed |   3200000 |    263x | 56.963 ms | 0.09% | 55.683 ms | 0.08% |  57.469M | 32000/32000 |       yes |

## ablation_burrau

### [0] NVIDIA GeForce RTX 4090

|      Method       | TrajSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| CCCL_fp64emu_high | 573440000 |     20x | 786.883 ms | 0.05% | 786.829 ms | 0.05% | 728.799M |     20x | 786.787 ms | 16384/16384 |       yes |
|       Native_FP64 | 573440000 |     49x | 307.107 ms | 0.00% | 307.071 ms | 0.00% |   1.867G |     49x | 306.854 ms | 16384/16384 |       yes |
|  SoftFloat_Inline | 573440000 |     15x |    1.040 s | 0.05% |    1.040 s | 0.05% | 551.233M |     15x |    1.040 s | 16384/16384 |       yes |
|      uFP64_Packed | 573440000 |     30x | 509.005 ms | 0.06% | 508.967 ms | 0.06% |   1.127G |     30x | 509.138 ms | 16384/16384 |       yes |
|             uFP64 | 573440000 |     59x | 257.127 ms | 0.09% | 257.093 ms | 0.09% |   2.230G |     59x | 257.361 ms | 16384/16384 |       yes |

## ablation_npb_ep

### [0] NVIDIA GeForce RTX 4090

|      Method       |   Pairs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Sum Err | Bit-Exact |
|-------------------|------------|---------|------------|-------|------------|-------|---------|---------|------------|---------|-----------|
|       Native_FP64 | 1073741824 |    157x |  95.652 ms | 0.04% |  95.624 ms | 0.04% | 11.229G |    157x |  95.595 ms | 4.5e-13 |       yes |
|      uFP64_Packed | 1073741824 |    140x | 107.728 ms | 0.38% | 107.696 ms | 0.38% |  9.970G |    140x | 107.832 ms | 4.5e-13 |       yes |
|             uFP64 | 1073741824 |    277x |  54.072 ms | 0.26% |  54.045 ms | 0.26% | 19.868G |    277x |  54.159 ms | 4.5e-13 |       yes |
| CCCL_fp64emu_high | 1073741824 |    105x | 143.518 ms | 0.02% | 143.488 ms | 0.02% |  7.483G |    105x | 143.485 ms | 4.5e-13 |       yes |
|         SoftFloat | 1073741824 |     86x | 176.205 ms | 0.06% | 176.175 ms | 0.07% |  6.095G |     86x | 176.137 ms | 4.5e-13 |       yes |

## ablation_stiff_ode

### [0] NVIDIA GeForce RTX 4090

|  Problem  |      Method       | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-----------|-------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| Robertson |       Native_FP64 | 65536 |    304x |  49.275 ms | 0.05% |  49.247 ms | 0.05% |   1.331M |    304x |  49.238 ms | 65536/65536 |       yes |
|        E5 |       Native_FP64 | 65536 |    116x | 130.092 ms | 0.18% | 130.062 ms | 0.19% | 503.881K |    116x | 129.889 ms | 65536/65536 |       yes |
| Robertson |         uFP64_AoS | 65536 |    328x |  45.735 ms | 0.20% |  45.707 ms | 0.20% |   1.434M |    328x |  45.717 ms | 65536/65536 |       yes |
|        E5 |         uFP64_AoS | 65536 |     85x | 176.890 ms | 0.20% | 176.860 ms | 0.20% | 370.554K |     85x | 176.897 ms | 65536/65536 |       yes |
| Robertson |             uFP64 | 65536 |    323x |  46.484 ms | 0.40% |  46.458 ms | 0.40% |   1.411M |    323x |  46.476 ms | 65536/65536 |       yes |
|        E5 |             uFP64 | 65536 |    115x | 130.568 ms | 0.08% | 130.536 ms | 0.08% | 502.052K |    115x | 130.540 ms | 65536/65536 |       yes |
| Robertson |      uFP64_Packed | 65536 |    113x | 133.004 ms | 1.95% | 132.974 ms | 1.95% | 492.847K |    113x | 132.715 ms | 65536/65536 |       yes |
|        E5 |      uFP64_Packed | 65536 |     33x | 461.125 ms | 0.79% | 461.086 ms | 0.79% | 142.134K |     33x | 462.660 ms | 65536/65536 |       yes |
| Robertson | CCCL_fp64emu_high | 65536 |    133x | 113.169 ms | 0.46% | 113.141 ms | 0.46% | 579.241K |    133x | 112.978 ms | 65536/65536 |       yes |
|        E5 | CCCL_fp64emu_high | 65536 |     50x | 304.304 ms | 0.87% | 304.269 ms | 0.87% | 215.388K |     50x | 304.461 ms | 65536/65536 |       yes |
| Robertson |         SoftFloat | 65536 |    163x |  92.063 ms | 0.01% |  92.034 ms | 0.01% | 712.082K |    163x |  92.041 ms | 65536/65536 |       yes |
|        E5 |         SoftFloat | 65536 |     41x | 371.837 ms | 1.96% | 371.802 ms | 1.96% | 176.266K |     41x | 370.702 ms | 65536/65536 |       yes |

## ablation_orient2d

### [0] NVIDIA GeForce RTX 4090

|      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------|-----------|
|         SoftFloat |   1048576 |    438x |   1.390 ms | 0.20% |   1.366 ms | 0.14% | 767.414M |    438x |   1.358 ms |     0 |       yes |
|      uFP64_Packed |   1048576 |    670x |   2.250 ms | 0.91% |   2.225 ms | 0.81% | 471.306M |    670x |   2.082 ms |     0 |       yes |
| CCCL_fp64emu_high |   1048576 |    414x |   1.713 ms | 0.52% |   1.688 ms | 0.22% | 621.085M |    414x |   1.596 ms |  2954 |        no |
|             uFP64 |   1048576 |    556x | 980.329 us | 0.84% | 955.666 us | 0.41% |   1.097G |    579x | 888.770 us |     0 |       yes |
|       Native_FP64 |   1048576 |    356x | 804.398 us | 0.65% | 780.079 us | 0.19% |   1.344G |    671x | 774.773 us |     0 |       yes |
