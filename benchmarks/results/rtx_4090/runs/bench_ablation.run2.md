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
Run:  [1/37] ablation_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 38.008235ms GPU, 39.018351ms CPU, 14.60s total GPU, 15.02s total wall, 384x 
Run:  [2/37] ablation_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 66.562620ms GPU, 67.849647ms CPU, 14.71s total GPU, 15.02s total wall, 221x 
Run:  [3/37] ablation_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 31.291364ms GPU, 32.303352ms CPU, 14.49s total GPU, 15.00s total wall, 463x 
Run:  [4/37] ablation_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 61.145642ms GPU, 62.420372ms CPU, 14.67s total GPU, 15.00s total wall, 240x 
Run:  [5/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64_Packed]
Pass: Cold: 31.495315ms GPU, 32.506545ms CPU, 14.52s total GPU, 15.03s total wall, 461x 
Run:  [6/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64_Packed]
Pass: Cold: 55.633478ms GPU, 56.902402ms CPU, 14.69s total GPU, 15.05s total wall, 264x 
Run:  [7/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 13.641742ms GPU, 14.651496ms CPU, 6.52s total GPU, 7.05s total wall, 478x 
Run:  [8/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 24.939707ms GPU, 26.213136ms CPU, 14.24s total GPU, 15.02s total wall, 571x 
Run:  [9/37] ablation_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 19.424122ms GPU, 20.440860ms CPU, 11.81s total GPU, 12.49s total wall, 608x 
Run:  [10/37] ablation_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 32.876326ms GPU, 34.157846ms CPU, 14.40s total GPU, 15.00s total wall, 438x 
Run:  [11/37] ablation_burrau [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 1040.072380ms GPU, 1040.129891ms CPU, 15.60s total GPU, 15.60s total wall, 15x 
Pass: Batch: 1039.975806ms GPU, 15.60s total GPU, 15.60s total wall, 15x
Run:  [12/37] ablation_burrau [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 786.632294ms GPU, 786.681781ms CPU, 15.73s total GPU, 15.74s total wall, 20x 
Pass: Batch: 786.724948ms GPU, 15.73s total GPU, 15.73s total wall, 20x
Run:  [13/37] ablation_burrau [Device=0 Method=uFP64_Packed]
Pass: Cold: 509.253373ms GPU, 509.295360ms CPU, 15.28s total GPU, 15.28s total wall, 30x 
Pass: Batch: 509.454394ms GPU, 15.28s total GPU, 15.28s total wall, 30x
Run:  [14/37] ablation_burrau [Device=0 Method=uFP64]
Pass: Cold: 257.471093ms GPU, 257.505273ms CPU, 15.19s total GPU, 15.20s total wall, 59x 
Pass: Batch: 257.515130ms GPU, 15.19s total GPU, 15.19s total wall, 59x
Run:  [15/37] ablation_burrau [Device=0 Method=Native_FP64]
Pass: Cold: 307.159734ms GPU, 307.196705ms CPU, 15.05s total GPU, 15.06s total wall, 49x 
Pass: Batch: 306.240958ms GPU, 15.01s total GPU, 15.01s total wall, 49x
Run:  [16/37] ablation_npb_ep [Device=0 Method=SoftFloat]
Pass: Cold: 175.653231ms GPU, 175.683730ms CPU, 15.11s total GPU, 15.12s total wall, 86x 
Pass: Batch: 176.049861ms GPU, 15.14s total GPU, 15.14s total wall, 86x
Run:  [17/37] ablation_npb_ep [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 142.441473ms GPU, 142.471404ms CPU, 15.10s total GPU, 15.11s total wall, 106x 
Pass: Batch: 142.446360ms GPU, 15.10s total GPU, 15.10s total wall, 106x
Run:  [18/37] ablation_npb_ep [Device=0 Method=uFP64_Packed]
Pass: Cold: 108.248869ms GPU, 108.279189ms CPU, 15.05s total GPU, 15.06s total wall, 139x 
Pass: Batch: 108.240181ms GPU, 15.05s total GPU, 15.05s total wall, 139x
Run:  [19/37] ablation_npb_ep [Device=0 Method=uFP64]
Pass: Cold: 54.192355ms GPU, 54.219220ms CPU, 15.01s total GPU, 15.04s total wall, 277x 
Pass: Batch: 54.188918ms GPU, 15.01s total GPU, 15.01s total wall, 277x
Run:  [20/37] ablation_npb_ep [Device=0 Method=Native_FP64]
Pass: Cold: 95.847774ms GPU, 95.880003ms CPU, 15.05s total GPU, 15.07s total wall, 157x 
Pass: Batch: 95.640764ms GPU, 15.02s total GPU, 15.02s total wall, 157x
Run:  [21/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=SoftFloat]
Pass: Cold: 91.917579ms GPU, 91.945505ms CPU, 15.07s total GPU, 15.09s total wall, 164x 
Pass: Batch: 91.945708ms GPU, 15.08s total GPU, 15.08s total wall, 164x
Run:  [22/37] ablation_stiff_ode [Device=0 Problem=E5 Method=SoftFloat]
Pass: Cold: 379.794588ms GPU, 379.831769ms CPU, 15.19s total GPU, 15.20s total wall, 40x 
Pass: Batch: 374.926240ms GPU, 15.00s total GPU, 15.00s total wall, 40x
Run:  [23/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=CCCL_fp64emu_high]
Pass: Cold: 113.107417ms GPU, 113.135821ms CPU, 15.04s total GPU, 15.06s total wall, 133x 
Pass: Batch: 112.971386ms GPU, 15.03s total GPU, 15.03s total wall, 133x
Run:  [24/37] ablation_stiff_ode [Device=0 Problem=E5 Method=CCCL_fp64emu_high]
Pass: Cold: 304.650004ms GPU, 304.683353ms CPU, 15.23s total GPU, 15.24s total wall, 50x 
Pass: Batch: 304.709099ms GPU, 15.24s total GPU, 15.24s total wall, 50x
Run:  [25/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_Packed]
Pass: Cold: 132.867761ms GPU, 132.896341ms CPU, 15.01s total GPU, 15.03s total wall, 113x 
Pass: Batch: 132.804636ms GPU, 15.01s total GPU, 15.01s total wall, 113x
Run:  [26/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_Packed]
Pass: Cold: 461.952357ms GPU, 461.998586ms CPU, 15.24s total GPU, 15.25s total wall, 33x 
Pass: Batch: 461.508719ms GPU, 15.23s total GPU, 15.23s total wall, 33x
Run:  [27/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_AoS]
Pass: Cold: 45.548349ms GPU, 45.577015ms CPU, 14.99s total GPU, 15.02s total wall, 329x 
Pass: Batch: 45.566405ms GPU, 14.99s total GPU, 14.99s total wall, 329x
Run:  [28/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_AoS]
Pass: Cold: 176.884003ms GPU, 176.915323ms CPU, 15.04s total GPU, 15.04s total wall, 85x 
Pass: Batch: 176.852472ms GPU, 15.03s total GPU, 15.03s total wall, 85x
Run:  [29/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64]
Pass: Cold: 46.468909ms GPU, 46.496058ms CPU, 15.01s total GPU, 15.04s total wall, 323x 
Pass: Batch: 46.459182ms GPU, 15.01s total GPU, 15.01s total wall, 323x
Run:  [30/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64]
Pass: Cold: 130.629383ms GPU, 130.659338ms CPU, 15.02s total GPU, 15.03s total wall, 115x 
Pass: Batch: 130.584735ms GPU, 15.02s total GPU, 15.02s total wall, 115x
Run:  [31/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=Native_FP64]
Pass: Cold: 49.275999ms GPU, 49.302090ms CPU, 14.98s total GPU, 15.01s total wall, 304x 
Pass: Batch: 49.238007ms GPU, 14.97s total GPU, 14.97s total wall, 304x
Run:  [32/37] ablation_stiff_ode [Device=0 Problem=E5 Method=Native_FP64]
Pass: Cold: 130.390902ms GPU, 130.421403ms CPU, 14.99s total GPU, 15.01s total wall, 115x 
Pass: Batch: 130.387485ms GPU, 14.99s total GPU, 14.99s total wall, 115x
Run:  [33/37] ablation_orient2d [Device=0 Method=SoftFloat]
Pass: Cold: 1.362100ms GPU, 1.386647ms CPU, 0.45s total GPU, 0.48s total wall, 332x 
Pass: Batch: 1.355916ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [34/37] ablation_orient2d [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.688433ms GPU, 1.712774ms CPU, 0.60s total GPU, 0.63s total wall, 356x 
Pass: Batch: 1.591762ms GPU, 0.57s total GPU, 0.57s total wall, 356x
Run:  [35/37] ablation_orient2d [Device=0 Method=uFP64_Packed]
Pass: Cold: 2.218858ms GPU, 2.243061ms CPU, 1.28s total GPU, 1.33s total wall, 578x 
Pass: Batch: 2.082940ms GPU, 1.20s total GPU, 1.20s total wall, 578x
Run:  [36/37] ablation_orient2d [Device=0 Method=uFP64]
Pass: Cold: 0.953291ms GPU, 0.977702ms CPU, 0.38s total GPU, 0.41s total wall, 402x 
Pass: Batch: 0.885845ms GPU, 0.51s total GPU, 0.51s total wall, 580x
Run:  [37/37] ablation_orient2d [Device=0 Method=Native_FP64]
Pass: Cold: 0.779551ms GPU, 0.804214ms CPU, 0.27s total GPU, 0.30s total wall, 348x 
Pass: Batch: 0.771122ms GPU, 0.52s total GPU, 0.52s total wall, 672x
```

# Benchmark Results

## ablation_minimd

### [0] NVIDIA GeForce RTX 4090

| Workload |      Method       | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |    Exact    | Bit-Exact |
|----------|-------------------|-----------|---------|-----------|-------|-----------|-------|----------|-------------|-----------|
|   LJ_32k |         SoftFloat |   3200000 |    384x | 39.018 ms | 0.30% | 38.008 ms | 0.26% |  84.192M | 32000/32000 |       yes |
|  EAM_32k |         SoftFloat |   3200000 |    221x | 67.850 ms | 0.05% | 66.563 ms | 0.03% |  48.075M | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_high |   3200000 |    463x | 32.303 ms | 0.05% | 31.291 ms | 0.03% | 102.265M | 32000/32000 |       yes |
|  EAM_32k | CCCL_fp64emu_high |   3200000 |    240x | 62.420 ms | 0.04% | 61.146 ms | 0.03% |  52.334M | 32000/32000 |       yes |
|   LJ_32k |      uFP64_Packed |   3200000 |    461x | 32.507 ms | 0.16% | 31.495 ms | 0.16% | 101.602M | 32000/32000 |       yes |
|  EAM_32k |      uFP64_Packed |   3200000 |    264x | 56.902 ms | 0.09% | 55.633 ms | 0.09% |  57.519M | 32000/32000 |       yes |
|   LJ_32k |             uFP64 |   3200000 |    478x | 14.651 ms | 0.10% | 13.642 ms | 0.05% | 234.574M | 32000/32000 |       yes |
|  EAM_32k |             uFP64 |   3200000 |    571x | 26.213 ms | 0.09% | 24.940 ms | 0.03% | 128.309M | 32000/32000 |       yes |
|   LJ_32k |       Native_FP64 |   3200000 |    608x | 20.441 ms | 0.08% | 19.424 ms | 0.04% | 164.744M | 32000/32000 |       yes |
|  EAM_32k |       Native_FP64 |   3200000 |    438x | 34.158 ms | 0.27% | 32.876 ms | 0.26% |  97.334M | 32000/32000 |       yes |

## ablation_burrau

### [0] NVIDIA GeForce RTX 4090

|      Method       | TrajSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
|  SoftFloat_Inline | 573440000 |     15x |    1.040 s | 0.04% |    1.040 s | 0.04% | 551.346M |     15x |    1.040 s | 16384/16384 |       yes |
| CCCL_fp64emu_high | 573440000 |     20x | 786.682 ms | 0.04% | 786.632 ms | 0.04% | 728.981M |     20x | 786.725 ms | 16384/16384 |       yes |
|      uFP64_Packed | 573440000 |     30x | 509.295 ms | 0.05% | 509.253 ms | 0.05% |   1.126G |     30x | 509.454 ms | 16384/16384 |       yes |
|             uFP64 | 573440000 |     59x | 257.505 ms | 0.12% | 257.471 ms | 0.12% |   2.227G |     59x | 257.515 ms | 16384/16384 |       yes |
|       Native_FP64 | 573440000 |     49x | 307.197 ms | 0.26% | 307.160 ms | 0.26% |   1.867G |     49x | 306.241 ms | 16384/16384 |       yes |

## ablation_npb_ep

### [0] NVIDIA GeForce RTX 4090

|      Method       |   Pairs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Sum Err | Bit-Exact |
|-------------------|------------|---------|------------|-------|------------|-------|---------|---------|------------|---------|-----------|
|         SoftFloat | 1073741824 |     86x | 175.684 ms | 0.02% | 175.653 ms | 0.02% |  6.113G |     86x | 176.050 ms | 4.5e-13 |       yes |
| CCCL_fp64emu_high | 1073741824 |    106x | 142.471 ms | 0.01% | 142.441 ms | 0.01% |  7.538G |    106x | 142.446 ms | 4.5e-13 |       yes |
|      uFP64_Packed | 1073741824 |    139x | 108.279 ms | 0.18% | 108.249 ms | 0.18% |  9.919G |    139x | 108.240 ms | 4.5e-13 |       yes |
|             uFP64 | 1073741824 |    277x |  54.219 ms | 0.06% |  54.192 ms | 0.06% | 19.814G |    277x |  54.189 ms | 4.5e-13 |       yes |
|       Native_FP64 | 1073741824 |    157x |  95.880 ms | 0.02% |  95.848 ms | 0.02% | 11.203G |    157x |  95.641 ms | 4.5e-13 |       yes |

## ablation_stiff_ode

### [0] NVIDIA GeForce RTX 4090

|  Problem  |      Method       | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-----------|-------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| Robertson |         SoftFloat | 65536 |    164x |  91.946 ms | 0.03% |  91.918 ms | 0.03% | 712.987K |    164x |  91.946 ms | 65536/65536 |       yes |
|        E5 |         SoftFloat | 65536 |     40x | 379.832 ms | 1.87% | 379.795 ms | 1.87% | 172.556K |     40x | 374.926 ms | 65536/65536 |       yes |
| Robertson | CCCL_fp64emu_high | 65536 |    133x | 113.136 ms | 0.38% | 113.107 ms | 0.38% | 579.414K |    133x | 112.971 ms | 65536/65536 |       yes |
|        E5 | CCCL_fp64emu_high | 65536 |     50x | 304.683 ms | 0.87% | 304.650 ms | 0.87% | 215.119K |     50x | 304.709 ms | 65536/65536 |       yes |
| Robertson |      uFP64_Packed | 65536 |    113x | 132.896 ms | 2.00% | 132.868 ms | 2.00% | 493.242K |    113x | 132.805 ms | 65536/65536 |       yes |
|        E5 |      uFP64_Packed | 65536 |     33x | 461.999 ms | 0.87% | 461.952 ms | 0.87% | 141.867K |     33x | 461.509 ms | 65536/65536 |       yes |
| Robertson |         uFP64_AoS | 65536 |    329x |  45.577 ms | 0.17% |  45.548 ms | 0.17% |   1.439M |    329x |  45.566 ms | 65536/65536 |       yes |
|        E5 |         uFP64_AoS | 65536 |     85x | 176.915 ms | 0.17% | 176.884 ms | 0.17% | 370.503K |     85x | 176.852 ms | 65536/65536 |       yes |
| Robertson |             uFP64 | 65536 |    323x |  46.496 ms | 0.52% |  46.469 ms | 0.52% |   1.410M |    323x |  46.459 ms | 65536/65536 |       yes |
|        E5 |             uFP64 | 65536 |    115x | 130.659 ms | 0.11% | 130.629 ms | 0.11% | 501.694K |    115x | 130.585 ms | 65536/65536 |       yes |
| Robertson |       Native_FP64 | 65536 |    304x |  49.302 ms | 0.09% |  49.276 ms | 0.09% |   1.330M |    304x |  49.238 ms | 65536/65536 |       yes |
|        E5 |       Native_FP64 | 65536 |    115x | 130.421 ms | 0.03% | 130.391 ms | 0.03% | 502.612K |    115x | 130.387 ms | 65536/65536 |       yes |

## ablation_orient2d

### [0] NVIDIA GeForce RTX 4090

|      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------|-----------|
|         SoftFloat |   1048576 |    332x |   1.387 ms | 0.46% |   1.362 ms | 0.18% | 769.823M |    387x |   1.356 ms |     0 |       yes |
| CCCL_fp64emu_high |   1048576 |    356x |   1.713 ms | 0.38% |   1.688 ms | 0.24% | 621.035M |    356x |   1.592 ms |  2954 |        no |
|      uFP64_Packed |   1048576 |    578x |   2.243 ms | 0.79% |   2.219 ms | 0.76% | 472.575M |    578x |   2.083 ms |     0 |       yes |
|             uFP64 |   1048576 |    402x | 977.702 us | 0.68% | 953.291 us | 0.37% |   1.100G |    580x | 885.845 us |     0 |       yes |
|       Native_FP64 |   1048576 |    348x | 804.214 us | 0.75% | 779.551 us | 0.09% |   1.345G |    672x | 771.122 us |     0 |       yes |
