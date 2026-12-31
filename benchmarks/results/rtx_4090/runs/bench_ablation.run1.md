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
Pass: Cold: 19.319145ms GPU, 20.332490ms CPU, 7.61s total GPU, 8.05s total wall, 394x 
Run:  [2/37] ablation_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 32.786386ms GPU, 34.066135ms CPU, 14.43s total GPU, 15.03s total wall, 440x 
Run:  [3/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 13.633549ms GPU, 14.643878ms CPU, 5.62s total GPU, 6.07s total wall, 412x 
Run:  [4/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 24.919697ms GPU, 26.200579ms CPU, 13.86s total GPU, 14.62s total wall, 556x 
Run:  [5/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64_Packed]
Pass: Cold: 31.483704ms GPU, 32.497841ms CPU, 14.51s total GPU, 15.03s total wall, 461x 
Run:  [6/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64_Packed]
Pass: Cold: 55.621868ms GPU, 56.900850ms CPU, 14.68s total GPU, 15.05s total wall, 264x 
Run:  [7/37] ablation_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 31.296112ms GPU, 32.309901ms CPU, 14.49s total GPU, 15.01s total wall, 463x 
Run:  [8/37] ablation_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 61.137327ms GPU, 62.423261ms CPU, 14.67s total GPU, 15.01s total wall, 240x 
Run:  [9/37] ablation_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 38.063183ms GPU, 39.074116ms CPU, 14.58s total GPU, 15.00s total wall, 383x 
Run:  [10/37] ablation_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 66.555634ms GPU, 67.840823ms CPU, 14.71s total GPU, 15.02s total wall, 221x 
Run:  [11/37] ablation_burrau [Device=0 Method=Native_FP64]
Pass: Cold: 307.092925ms GPU, 307.128661ms CPU, 15.05s total GPU, 15.05s total wall, 49x 
Pass: Batch: 307.077585ms GPU, 15.05s total GPU, 15.05s total wall, 49x
Run:  [12/37] ablation_burrau [Device=0 Method=uFP64]
Pass: Cold: 256.605020ms GPU, 256.638896ms CPU, 15.14s total GPU, 15.15s total wall, 59x 
Pass: Batch: 256.883679ms GPU, 15.16s total GPU, 15.16s total wall, 59x
Run:  [13/37] ablation_burrau [Device=0 Method=uFP64_Packed]
Pass: Cold: 509.299347ms GPU, 509.338529ms CPU, 15.28s total GPU, 15.28s total wall, 30x 
Pass: Batch: 509.438970ms GPU, 15.28s total GPU, 15.28s total wall, 30x
Run:  [14/37] ablation_burrau [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 786.644666ms GPU, 786.694658ms CPU, 15.73s total GPU, 15.74s total wall, 20x 
Pass: Batch: 786.672964ms GPU, 15.73s total GPU, 15.73s total wall, 20x
Run:  [15/37] ablation_burrau [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 1040.195760ms GPU, 1040.251293ms CPU, 15.60s total GPU, 15.61s total wall, 15x 
Pass: Batch: 1039.976823ms GPU, 15.60s total GPU, 15.60s total wall, 15x
Run:  [16/37] ablation_npb_ep [Device=0 Method=Native_FP64]
Pass: Cold: 95.643999ms GPU, 95.673184ms CPU, 15.02s total GPU, 15.03s total wall, 157x 
Pass: Batch: 95.616029ms GPU, 15.01s total GPU, 15.01s total wall, 157x
Run:  [17/37] ablation_npb_ep [Device=0 Method=uFP64]
Pass: Cold: 53.858980ms GPU, 53.887413ms CPU, 14.97s total GPU, 15.00s total wall, 278x 
Pass: Batch: 53.967966ms GPU, 15.00s total GPU, 15.00s total wall, 278x
Run:  [18/37] ablation_npb_ep [Device=0 Method=uFP64_Packed]
Pass: Cold: 107.820152ms GPU, 107.849522ms CPU, 14.99s total GPU, 15.00s total wall, 139x 
Pass: Batch: 108.025115ms GPU, 15.02s total GPU, 15.02s total wall, 139x
Run:  [19/37] ablation_npb_ep [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 142.798770ms GPU, 142.828327ms CPU, 14.99s total GPU, 15.01s total wall, 105x 
Pass: Batch: 142.785677ms GPU, 14.99s total GPU, 14.99s total wall, 105x
Run:  [20/37] ablation_npb_ep [Device=0 Method=SoftFloat]
Pass: Cold: 176.190970ms GPU, 176.222728ms CPU, 15.15s total GPU, 15.16s total wall, 86x 
Pass: Batch: 176.129552ms GPU, 15.15s total GPU, 15.15s total wall, 86x
Run:  [21/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=Native_FP64]
Pass: Cold: 49.327114ms GPU, 49.354029ms CPU, 15.00s total GPU, 15.03s total wall, 304x 
Pass: Batch: 49.254117ms GPU, 14.97s total GPU, 14.97s total wall, 304x
Run:  [22/37] ablation_stiff_ode [Device=0 Problem=E5 Method=Native_FP64]
Pass: Cold: 130.394337ms GPU, 130.425645ms CPU, 15.00s total GPU, 15.01s total wall, 115x 
Pass: Batch: 130.391423ms GPU, 15.00s total GPU, 15.00s total wall, 115x
Run:  [23/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64]
Pass: Cold: 46.314321ms GPU, 46.341625ms CPU, 15.01s total GPU, 15.04s total wall, 324x 
Pass: Batch: 46.332660ms GPU, 15.01s total GPU, 15.01s total wall, 324x
Run:  [24/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64]
Pass: Cold: 130.051785ms GPU, 130.082506ms CPU, 15.09s total GPU, 15.10s total wall, 116x 
Pass: Batch: 130.017028ms GPU, 15.08s total GPU, 15.08s total wall, 116x
Run:  [25/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_AoS]
Pass: Cold: 45.574914ms GPU, 45.603427ms CPU, 14.99s total GPU, 15.03s total wall, 329x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (328 < 329)
Pass: Batch: 45.773990ms GPU, 15.01s total GPU, 15.01s total wall, 328x
Run:  [26/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_AoS]
Pass: Cold: 176.950821ms GPU, 176.982876ms CPU, 15.04s total GPU, 15.05s total wall, 85x 
Pass: Batch: 176.877099ms GPU, 15.03s total GPU, 15.03s total wall, 85x
Run:  [27/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_Packed]
Pass: Cold: 132.846831ms GPU, 132.877794ms CPU, 15.01s total GPU, 15.02s total wall, 113x 
Pass: Batch: 132.997122ms GPU, 15.03s total GPU, 15.03s total wall, 113x
Run:  [28/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_Packed]
Pass: Cold: 463.210010ms GPU, 463.252114ms CPU, 15.29s total GPU, 15.29s total wall, 33x 
Pass: Batch: 462.096666ms GPU, 15.25s total GPU, 15.25s total wall, 33x
Run:  [29/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=CCCL_fp64emu_high]
Pass: Cold: 113.132980ms GPU, 113.162001ms CPU, 15.05s total GPU, 15.06s total wall, 133x 
Pass: Batch: 112.967228ms GPU, 15.02s total GPU, 15.02s total wall, 133x
Run:  [30/37] ablation_stiff_ode [Device=0 Problem=E5 Method=CCCL_fp64emu_high]
Pass: Cold: 304.624761ms GPU, 304.660985ms CPU, 15.23s total GPU, 15.24s total wall, 50x 
Pass: Batch: 304.408033ms GPU, 15.22s total GPU, 15.22s total wall, 50x
Run:  [31/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=SoftFloat]
Pass: Cold: 91.951523ms GPU, 91.979910ms CPU, 14.99s total GPU, 15.01s total wall, 163x 
Pass: Batch: 92.034003ms GPU, 15.00s total GPU, 15.00s total wall, 163x
Run:  [32/37] ablation_stiff_ode [Device=0 Problem=E5 Method=SoftFloat]
Pass: Cold: 376.965118ms GPU, 377.001796ms CPU, 15.08s total GPU, 15.08s total wall, 40x 
Pass: Batch: 374.187359ms GPU, 14.97s total GPU, 14.97s total wall, 40x
Run:  [33/37] ablation_orient2d [Device=0 Method=Native_FP64]
Pass: Cold: 0.779611ms GPU, 0.804020ms CPU, 0.29s total GPU, 0.32s total wall, 376x 
Pass: Batch: 0.774488ms GPU, 0.52s total GPU, 0.52s total wall, 672x
Run:  [34/37] ablation_orient2d [Device=0 Method=uFP64]
Pass: Cold: 0.953773ms GPU, 0.978496ms CPU, 0.38s total GPU, 0.41s total wall, 402x 
Pass: Batch: 0.887841ms GPU, 0.52s total GPU, 0.52s total wall, 581x
Run:  [35/37] ablation_orient2d [Device=0 Method=uFP64_Packed]
Pass: Cold: 2.224732ms GPU, 2.249562ms CPU, 1.33s total GPU, 1.38s total wall, 600x 
Pass: Batch: 2.080923ms GPU, 1.25s total GPU, 1.25s total wall, 600x
Run:  [36/37] ablation_orient2d [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.690225ms GPU, 1.714447ms CPU, 0.68s total GPU, 0.71s total wall, 402x 
Pass: Batch: 1.596885ms GPU, 0.64s total GPU, 0.64s total wall, 402x
Run:  [37/37] ablation_orient2d [Device=0 Method=SoftFloat]
Pass: Cold: 1.367568ms GPU, 1.391156ms CPU, 0.58s total GPU, 0.61s total wall, 424x 
Pass: Batch: 1.358326ms GPU, 0.58s total GPU, 0.58s total wall, 424x
```

# Benchmark Results

## ablation_minimd

### [0] NVIDIA GeForce RTX 4090

| Workload |      Method       | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |    Exact    | Bit-Exact |
|----------|-------------------|-----------|---------|-----------|-------|-----------|-------|----------|-------------|-----------|
|   LJ_32k |       Native_FP64 |   3200000 |    394x | 20.332 ms | 0.09% | 19.319 ms | 0.01% | 165.639M | 32000/32000 |       yes |
|  EAM_32k |       Native_FP64 |   3200000 |    440x | 34.066 ms | 0.06% | 32.786 ms | 0.01% |  97.601M | 32000/32000 |       yes |
|   LJ_32k |             uFP64 |   3200000 |    412x | 14.644 ms | 0.21% | 13.634 ms | 0.21% | 234.715M | 32000/32000 |       yes |
|  EAM_32k |             uFP64 |   3200000 |    556x | 26.201 ms | 0.09% | 24.920 ms | 0.03% | 128.412M | 32000/32000 |       yes |
|   LJ_32k |      uFP64_Packed |   3200000 |    461x | 32.498 ms | 0.18% | 31.484 ms | 0.17% | 101.640M | 32000/32000 |       yes |
|  EAM_32k |      uFP64_Packed |   3200000 |    264x | 56.901 ms | 0.08% | 55.622 ms | 0.08% |  57.531M | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_high |   3200000 |    463x | 32.310 ms | 0.05% | 31.296 ms | 0.03% | 102.249M | 32000/32000 |       yes |
|  EAM_32k | CCCL_fp64emu_high |   3200000 |    240x | 62.423 ms | 0.04% | 61.137 ms | 0.03% |  52.341M | 32000/32000 |       yes |
|   LJ_32k |         SoftFloat |   3200000 |    383x | 39.074 ms | 0.05% | 38.063 ms | 0.01% |  84.071M | 32000/32000 |       yes |
|  EAM_32k |         SoftFloat |   3200000 |    221x | 67.841 ms | 0.04% | 66.556 ms | 0.03% |  48.080M | 32000/32000 |       yes |

## ablation_burrau

### [0] NVIDIA GeForce RTX 4090

|      Method       | TrajSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
|       Native_FP64 | 573440000 |     49x | 307.129 ms | 0.04% | 307.093 ms | 0.04% |   1.867G |     49x | 307.078 ms | 16384/16384 |       yes |
|             uFP64 | 573440000 |     59x | 256.639 ms | 0.05% | 256.605 ms | 0.05% |   2.235G |     59x | 256.884 ms | 16384/16384 |       yes |
|      uFP64_Packed | 573440000 |     30x | 509.339 ms | 0.05% | 509.299 ms | 0.05% |   1.126G |     30x | 509.439 ms | 16384/16384 |       yes |
| CCCL_fp64emu_high | 573440000 |     20x | 786.695 ms | 0.05% | 786.645 ms | 0.05% | 728.970M |     20x | 786.673 ms | 16384/16384 |       yes |
|  SoftFloat_Inline | 573440000 |     15x |    1.040 s | 0.03% |    1.040 s | 0.03% | 551.281M |     15x |    1.040 s | 16384/16384 |       yes |

## ablation_npb_ep

### [0] NVIDIA GeForce RTX 4090

|      Method       |   Pairs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Sum Err | Bit-Exact |
|-------------------|------------|---------|------------|-------|------------|-------|---------|---------|------------|---------|-----------|
|       Native_FP64 | 1073741824 |    157x |  95.673 ms | 0.07% |  95.644 ms | 0.07% | 11.226G |    157x |  95.616 ms | 4.5e-13 |       yes |
|             uFP64 | 1073741824 |    278x |  53.887 ms | 0.38% |  53.859 ms | 0.38% | 19.936G |    278x |  53.968 ms | 4.5e-13 |       yes |
|      uFP64_Packed | 1073741824 |    139x | 107.850 ms | 0.07% | 107.820 ms | 0.07% |  9.959G |    139x | 108.025 ms | 4.5e-13 |       yes |
| CCCL_fp64emu_high | 1073741824 |    105x | 142.828 ms | 0.14% | 142.799 ms | 0.14% |  7.519G |    105x | 142.786 ms | 4.5e-13 |       yes |
|         SoftFloat | 1073741824 |     86x | 176.223 ms | 0.07% | 176.191 ms | 0.07% |  6.094G |     86x | 176.130 ms | 4.5e-13 |       yes |

## ablation_stiff_ode

### [0] NVIDIA GeForce RTX 4090

|  Problem  |      Method       | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-----------|-------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| Robertson |       Native_FP64 | 65536 |    304x |  49.354 ms | 0.02% |  49.327 ms | 0.01% |   1.329M |    304x |  49.254 ms | 65536/65536 |       yes |
|        E5 |       Native_FP64 | 65536 |    115x | 130.426 ms | 0.03% | 130.394 ms | 0.03% | 502.599K |    115x | 130.391 ms | 65536/65536 |       yes |
| Robertson |             uFP64 | 65536 |    324x |  46.342 ms | 0.26% |  46.314 ms | 0.25% |   1.415M |    324x |  46.333 ms | 65536/65536 |       yes |
|        E5 |             uFP64 | 65536 |    116x | 130.083 ms | 0.10% | 130.052 ms | 0.10% | 503.922K |    116x | 130.017 ms | 65536/65536 |       yes |
| Robertson |         uFP64_AoS | 65536 |    329x |  45.603 ms | 0.21% |  45.575 ms | 0.21% |   1.438M |    328x |  45.774 ms | 65536/65536 |       yes |
|        E5 |         uFP64_AoS | 65536 |     85x | 176.983 ms | 0.17% | 176.951 ms | 0.17% | 370.363K |     85x | 176.877 ms | 65536/65536 |       yes |
| Robertson |      uFP64_Packed | 65536 |    113x | 132.878 ms | 1.69% | 132.847 ms | 1.69% | 493.320K |    113x | 132.997 ms | 65536/65536 |       yes |
|        E5 |      uFP64_Packed | 65536 |     33x | 463.252 ms | 0.84% | 463.210 ms | 0.84% | 141.482K |     33x | 462.097 ms | 65536/65536 |       yes |
| Robertson | CCCL_fp64emu_high | 65536 |    133x | 113.162 ms | 0.41% | 113.133 ms | 0.41% | 579.283K |    133x | 112.967 ms | 65536/65536 |       yes |
|        E5 | CCCL_fp64emu_high | 65536 |     50x | 304.661 ms | 0.99% | 304.625 ms | 0.99% | 215.137K |     50x | 304.408 ms | 65536/65536 |       yes |
| Robertson |         SoftFloat | 65536 |    163x |  91.980 ms | 0.02% |  91.952 ms | 0.02% | 712.723K |    163x |  92.034 ms | 65536/65536 |       yes |
|        E5 |         SoftFloat | 65536 |     40x | 377.002 ms | 2.14% | 376.965 ms | 2.14% | 173.852K |     40x | 374.187 ms | 65536/65536 |       yes |

## ablation_orient2d

### [0] NVIDIA GeForce RTX 4090

|      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------|-----------|
|       Native_FP64 |   1048576 |    376x | 804.020 us | 0.71% | 779.611 us | 0.09% |   1.345G |    672x | 774.488 us |     0 |       yes |
|             uFP64 |   1048576 |    402x | 978.496 us | 0.81% | 953.773 us | 0.39% |   1.099G |    581x | 887.841 us |     0 |       yes |
|      uFP64_Packed |   1048576 |    600x |   2.250 ms | 0.82% |   2.225 ms | 0.80% | 471.327M |    600x |   2.081 ms |     0 |       yes |
| CCCL_fp64emu_high |   1048576 |    402x |   1.714 ms | 0.29% |   1.690 ms | 0.20% | 620.377M |    402x |   1.597 ms |  2954 |        no |
|         SoftFloat |   1048576 |    424x |   1.391 ms | 0.07% |   1.368 ms | 0.05% | 766.745M |    424x |   1.358 ms |     0 |       yes |
