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
Pass: Cold: 15.635023ms GPU, 16.211066ms CPU, 5.53s total GPU, 5.77s total wall, 354x 
Run:  [2/37] ablation_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 26.454696ms GPU, 27.180318ms CPU, 9.63s total GPU, 9.93s total wall, 364x 
Run:  [3/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 10.485031ms GPU, 11.060055ms CPU, 4.61s total GPU, 4.90s total wall, 440x 
Run:  [4/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 18.776349ms GPU, 19.502734ms CPU, 7.89s total GPU, 8.23s total wall, 420x 
Run:  [5/37] ablation_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 24.570216ms GPU, 25.145056ms CPU, 8.16s total GPU, 8.38s total wall, 332x 
Run:  [6/37] ablation_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 46.960296ms GPU, 47.682724ms CPU, 14.75s total GPU, 15.00s total wall, 314x 
Run:  [7/37] ablation_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 31.985529ms GPU, 32.560703ms CPU, 11.32s total GPU, 11.56s total wall, 354x 
Run:  [8/37] ablation_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 50.257868ms GPU, 50.980402ms CPU, 14.78s total GPU, 15.01s total wall, 294x 
Run:  [9/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64_Packed]
Pass: Cold: 22.277542ms GPU, 22.852300ms CPU, 8.11s total GPU, 8.35s total wall, 364x 
Run:  [10/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64_Packed]
Pass: Cold: 38.480641ms GPU, 39.203254ms CPU, 14.70s total GPU, 15.01s total wall, 382x 
Run:  [11/37] ablation_burrau [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 599.007545ms GPU, 599.029446ms CPU, 15.57s total GPU, 15.58s total wall, 26x 
Pass: Batch: 599.134860ms GPU, 15.58s total GPU, 15.58s total wall, 26x
Run:  [12/37] ablation_burrau [Device=0 Method=Native_FP64]
Pass: Cold: 270.956510ms GPU, 270.973622ms CPU, 15.17s total GPU, 15.18s total wall, 56x 
Pass: Batch: 270.120977ms GPU, 15.13s total GPU, 15.13s total wall, 56x
Run:  [13/37] ablation_burrau [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 885.743555ms GPU, 885.761938ms CPU, 15.06s total GPU, 15.06s total wall, 17x 
Pass: Batch: 886.035562ms GPU, 15.06s total GPU, 15.06s total wall, 17x
Run:  [14/37] ablation_burrau [Device=0 Method=uFP64_Packed]
Pass: Cold: 375.302682ms GPU, 375.320253ms CPU, 15.01s total GPU, 15.02s total wall, 40x 
Pass: Batch: 375.295570ms GPU, 15.01s total GPU, 15.01s total wall, 40x
Run:  [15/37] ablation_burrau [Device=0 Method=uFP64]
Pass: Cold: 198.160155ms GPU, 198.176303ms CPU, 15.06s total GPU, 15.07s total wall, 76x 
Pass: Batch: 198.114019ms GPU, 15.06s total GPU, 15.06s total wall, 76x
Run:  [16/37] ablation_npb_ep [Device=0 Method=Native_FP64]
Pass: Cold: 75.225477ms GPU, 75.241674ms CPU, 15.05s total GPU, 15.06s total wall, 200x 
Pass: Batch: 75.225374ms GPU, 15.05s total GPU, 15.05s total wall, 200x
Run:  [17/37] ablation_npb_ep [Device=0 Method=uFP64_Packed]
Pass: Cold: 79.482061ms GPU, 79.497690ms CPU, 15.02s total GPU, 15.04s total wall, 189x 
Pass: Batch: 79.426645ms GPU, 15.01s total GPU, 15.01s total wall, 189x
Run:  [18/37] ablation_npb_ep [Device=0 Method=uFP64]
Pass: Cold: 34.357416ms GPU, 34.372377ms CPU, 14.98s total GPU, 15.03s total wall, 436x 
Pass: Batch: 34.353541ms GPU, 14.98s total GPU, 14.98s total wall, 436x
Run:  [19/37] ablation_npb_ep [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 100.308808ms GPU, 100.324502ms CPU, 15.05s total GPU, 15.06s total wall, 150x 
Pass: Batch: 100.306618ms GPU, 15.05s total GPU, 15.05s total wall, 150x
Run:  [20/37] ablation_npb_ep [Device=0 Method=SoftFloat]
Pass: Cold: 132.818735ms GPU, 132.834819ms CPU, 15.01s total GPU, 15.02s total wall, 113x 
Pass: Batch: 132.819500ms GPU, 15.01s total GPU, 15.01s total wall, 113x
Run:  [21/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=Native_FP64]
Pass: Cold: 38.630313ms GPU, 38.645497ms CPU, 14.99s total GPU, 15.03s total wall, 388x 
Pass: Batch: 38.623562ms GPU, 14.99s total GPU, 14.99s total wall, 388x
Run:  [22/37] ablation_stiff_ode [Device=0 Problem=E5 Method=Native_FP64]
Pass: Cold: 103.016251ms GPU, 103.032180ms CPU, 15.04s total GPU, 15.06s total wall, 146x 
Pass: Batch: 103.006237ms GPU, 15.04s total GPU, 15.04s total wall, 146x
Run:  [23/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_AoS]
Pass: Cold: 45.280795ms GPU, 45.296156ms CPU, 14.99s total GPU, 15.02s total wall, 331x 
Pass: Batch: 45.246819ms GPU, 14.98s total GPU, 14.98s total wall, 331x
Run:  [24/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_AoS]
Pass: Cold: 128.221596ms GPU, 128.237478ms CPU, 15.00s total GPU, 15.01s total wall, 117x 
Pass: Batch: 128.226451ms GPU, 15.00s total GPU, 15.00s total wall, 117x
Run:  [25/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64]
Pass: Cold: 27.874275ms GPU, 27.889191ms CPU, 14.97s total GPU, 15.02s total wall, 537x 
Pass: Batch: 27.865000ms GPU, 14.96s total GPU, 14.96s total wall, 537x
Run:  [26/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64]
Pass: Cold: 130.551318ms GPU, 130.567107ms CPU, 15.01s total GPU, 15.02s total wall, 115x 
Pass: Batch: 130.535975ms GPU, 15.01s total GPU, 15.01s total wall, 115x
Run:  [27/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_Packed]
Pass: Cold: 119.058343ms GPU, 119.075046ms CPU, 15.00s total GPU, 15.01s total wall, 126x 
Pass: Batch: 119.089173ms GPU, 15.01s total GPU, 15.01s total wall, 126x
Run:  [28/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_Packed]
Pass: Cold: 395.532125ms GPU, 395.548855ms CPU, 15.03s total GPU, 15.03s total wall, 38x 
Pass: Batch: 395.870031ms GPU, 15.04s total GPU, 15.04s total wall, 38x
Run:  [29/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=CCCL_fp64emu_high]
Pass: Cold: 99.440605ms GPU, 99.456368ms CPU, 15.02s total GPU, 15.03s total wall, 151x 
Pass: Batch: 99.362587ms GPU, 15.00s total GPU, 15.00s total wall, 151x
Run:  [30/37] ablation_stiff_ode [Device=0 Problem=E5 Method=CCCL_fp64emu_high]
Pass: Cold: 277.682236ms GPU, 277.698434ms CPU, 14.99s total GPU, 15.00s total wall, 54x 
Pass: Batch: 277.602225ms GPU, 14.99s total GPU, 14.99s total wall, 54x
Run:  [31/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=SoftFloat]
Pass: Cold: 93.915844ms GPU, 93.931388ms CPU, 15.03s total GPU, 15.04s total wall, 160x 
Pass: Batch: 93.896731ms GPU, 15.02s total GPU, 15.02s total wall, 160x
Run:  [32/37] ablation_stiff_ode [Device=0 Problem=E5 Method=SoftFloat]
Pass: Cold: 261.940665ms GPU, 261.957216ms CPU, 15.19s total GPU, 15.20s total wall, 58x 
Pass: Batch: 261.933252ms GPU, 15.19s total GPU, 15.19s total wall, 58x
Run:  [33/37] ablation_orient2d [Device=0 Method=SoftFloat]
Pass: Cold: 1.176069ms GPU, 1.190648ms CPU, 0.35s total GPU, 0.38s total wall, 300x 
Pass: Batch: 1.166830ms GPU, 0.52s total GPU, 0.52s total wall, 448x
Run:  [34/37] ablation_orient2d [Device=0 Method=uFP64_Packed]
Pass: Cold: 1.690135ms GPU, 1.704758ms CPU, 0.89s total GPU, 0.93s total wall, 526x 
Pass: Batch: 1.422172ms GPU, 0.75s total GPU, 0.75s total wall, 526x
Run:  [35/37] ablation_orient2d [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.120839ms GPU, 1.135430ms CPU, 0.46s total GPU, 0.50s total wall, 414x 
Pass: Batch: 0.928593ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [36/37] ablation_orient2d [Device=0 Method=uFP64]
Pass: Cold: 0.657357ms GPU, 0.671852ms CPU, 0.21s total GPU, 0.23s total wall, 312x 
Pass: Batch: 0.623277ms GPU, 0.52s total GPU, 0.52s total wall, 835x
Run:  [37/37] ablation_orient2d [Device=0 Method=Native_FP64]
Pass: Cold: 0.613804ms GPU, 0.628303ms CPU, 0.24s total GPU, 0.27s total wall, 392x 
Pass: Batch: 0.609103ms GPU, 0.52s total GPU, 0.52s total wall, 858x
```

# Benchmark Results

## ablation_minimd

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Workload |      Method       | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |    Exact    | Bit-Exact |
|----------|-------------------|-----------|---------|-----------|-------|-----------|-------|----------|-------------|-----------|
|   LJ_32k |       Native_FP64 |   3200000 |    354x | 16.211 ms | 0.02% | 15.635 ms | 0.02% | 204.669M | 32000/32000 |       yes |
|  EAM_32k |       Native_FP64 |   3200000 |    364x | 27.180 ms | 0.02% | 26.455 ms | 0.01% | 120.962M | 32000/32000 |       yes |
|   LJ_32k |             uFP64 |   3200000 |    440x | 11.060 ms | 0.14% | 10.485 ms | 0.14% | 305.197M | 32000/32000 |       yes |
|  EAM_32k |             uFP64 |   3200000 |    420x | 19.503 ms | 0.05% | 18.776 ms | 0.04% | 170.427M | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_high |   3200000 |    332x | 25.145 ms | 0.02% | 24.570 ms | 0.02% | 130.239M | 32000/32000 |       yes |
|  EAM_32k | CCCL_fp64emu_high |   3200000 |    314x | 47.683 ms | 0.03% | 46.960 ms | 0.03% |  68.143M | 32000/32000 |       yes |
|   LJ_32k |         SoftFloat |   3200000 |    354x | 32.561 ms | 0.02% | 31.986 ms | 0.02% | 100.045M | 32000/32000 |       yes |
|  EAM_32k |         SoftFloat |   3200000 |    294x | 50.980 ms | 0.03% | 50.258 ms | 0.03% |  63.672M | 32000/32000 |       yes |
|   LJ_32k |      uFP64_Packed |   3200000 |    364x | 22.852 ms | 0.04% | 22.278 ms | 0.04% | 143.642M | 32000/32000 |       yes |
|  EAM_32k |      uFP64_Packed |   3200000 |    382x | 39.203 ms | 0.17% | 38.481 ms | 0.17% |  83.159M | 32000/32000 |       yes |

## ablation_burrau

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Method       | TrajSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| CCCL_fp64emu_high | 573440000 |     26x | 599.029 ms | 0.00% | 599.008 ms | 0.00% | 957.317M |     26x | 599.135 ms | 16384/16384 |       yes |
|       Native_FP64 | 573440000 |     56x | 270.974 ms | 0.09% | 270.957 ms | 0.09% |   2.116G |     56x | 270.121 ms | 16384/16384 |       yes |
|  SoftFloat_Inline | 573440000 |     17x | 885.762 ms | 0.04% | 885.744 ms | 0.04% | 647.411M |     17x | 886.036 ms | 16384/16384 |       yes |
|      uFP64_Packed | 573440000 |     40x | 375.320 ms | 0.01% | 375.303 ms | 0.01% |   1.528G |     40x | 375.296 ms | 16384/16384 |       yes |
|             uFP64 | 573440000 |     76x | 198.176 ms | 0.01% | 198.160 ms | 0.01% |   2.894G |     76x | 198.114 ms | 16384/16384 |       yes |

## ablation_npb_ep

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Method       |   Pairs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Sum Err | Bit-Exact |
|-------------------|------------|---------|------------|-------|------------|-------|---------|---------|------------|---------|-----------|
|       Native_FP64 | 1073741824 |    200x |  75.242 ms | 0.01% |  75.225 ms | 0.01% | 14.274G |    200x |  75.225 ms | 4.5e-13 |       yes |
|      uFP64_Packed | 1073741824 |    189x |  79.498 ms | 0.06% |  79.482 ms | 0.06% | 13.509G |    189x |  79.427 ms | 4.5e-13 |       yes |
|             uFP64 | 1073741824 |    436x |  34.372 ms | 0.02% |  34.357 ms | 0.02% | 31.252G |    436x |  34.354 ms | 4.5e-13 |       yes |
| CCCL_fp64emu_high | 1073741824 |    150x | 100.325 ms | 0.02% | 100.309 ms | 0.02% | 10.704G |    150x | 100.307 ms | 4.5e-13 |       yes |
|         SoftFloat | 1073741824 |    113x | 132.835 ms | 0.01% | 132.819 ms | 0.01% |  8.084G |    113x | 132.820 ms | 4.5e-13 |       yes |

## ablation_stiff_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Problem  |      Method       | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-----------|-------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| Robertson |       Native_FP64 | 65536 |    388x |  38.645 ms | 0.01% |  38.630 ms | 0.01% |   1.696M |    388x |  38.624 ms | 65536/65536 |       yes |
|        E5 |       Native_FP64 | 65536 |    146x | 103.032 ms | 0.01% | 103.016 ms | 0.01% | 636.171K |    146x | 103.006 ms | 65536/65536 |       yes |
| Robertson |         uFP64_AoS | 65536 |    331x |  45.296 ms | 0.18% |  45.281 ms | 0.18% |   1.447M |    331x |  45.247 ms | 65536/65536 |       yes |
|        E5 |         uFP64_AoS | 65536 |    117x | 128.237 ms | 0.44% | 128.222 ms | 0.44% | 511.115K |    117x | 128.226 ms | 65536/65536 |       yes |
| Robertson |             uFP64 | 65536 |    537x |  27.889 ms | 0.15% |  27.874 ms | 0.15% |   2.351M |    537x |  27.865 ms | 65536/65536 |       yes |
|        E5 |             uFP64 | 65536 |    115x | 130.567 ms | 0.23% | 130.551 ms | 0.23% | 501.994K |    115x | 130.536 ms | 65536/65536 |       yes |
| Robertson |      uFP64_Packed | 65536 |    126x | 119.075 ms | 1.19% | 119.058 ms | 1.19% | 550.453K |    126x | 119.089 ms | 65536/65536 |       yes |
|        E5 |      uFP64_Packed | 65536 |     38x | 395.549 ms | 0.15% | 395.532 ms | 0.15% | 165.691K |     38x | 395.870 ms | 65536/65536 |       yes |
| Robertson | CCCL_fp64emu_high | 65536 |    151x |  99.456 ms | 0.30% |  99.441 ms | 0.30% | 659.047K |    151x |  99.363 ms | 65536/65536 |       yes |
|        E5 | CCCL_fp64emu_high | 65536 |     54x | 277.698 ms | 0.80% | 277.682 ms | 0.80% | 236.011K |     54x | 277.602 ms | 65536/65536 |       yes |
| Robertson |         SoftFloat | 65536 |    160x |  93.931 ms | 0.02% |  93.916 ms | 0.02% | 697.816K |    160x |  93.897 ms | 65536/65536 |       yes |
|        E5 |         SoftFloat | 65536 |     58x | 261.957 ms | 0.02% | 261.941 ms | 0.02% | 250.194K |     58x | 261.933 ms | 65536/65536 |       yes |

## ablation_orient2d

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------|-----------|
|         SoftFloat |   1048576 |    300x |   1.191 ms | 0.13% |   1.176 ms | 0.08% | 891.594M |    448x |   1.167 ms |     0 |       yes |
|      uFP64_Packed |   1048576 |    526x |   1.705 ms | 0.57% |   1.690 ms | 0.57% | 620.410M |    526x |   1.422 ms |     0 |       yes |
| CCCL_fp64emu_high |   1048576 |    414x |   1.135 ms | 0.94% |   1.121 ms | 0.95% | 935.528M |    562x | 928.593 us |  2954 |        no |
|             uFP64 |   1048576 |    312x | 671.852 us | 0.76% | 657.357 us | 0.77% |   1.595G |    835x | 623.277 us |     0 |       yes |
|       Native_FP64 |   1048576 |    392x | 628.303 us | 0.29% | 613.804 us | 0.28% |   1.708G |    858x | 609.103 us |     0 |       yes |
