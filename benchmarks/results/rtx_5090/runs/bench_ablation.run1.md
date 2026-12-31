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
Run:  [1/37] ablation_minimd [Device=0 Workload=LJ_32k Method=Native_FP64]
Pass: Cold: 13.981765ms GPU, 14.556611ms CPU, 5.90s total GPU, 6.17s total wall, 422x 
Run:  [2/37] ablation_minimd [Device=0 Workload=EAM_32k Method=Native_FP64]
Pass: Cold: 23.760076ms GPU, 24.486686ms CPU, 10.36s total GPU, 10.70s total wall, 436x 
Run:  [3/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64]
Pass: Cold: 9.025164ms GPU, 9.616397ms CPU, 2.91s total GPU, 3.12s total wall, 322x 
Run:  [4/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64]
Pass: Cold: 16.381583ms GPU, 17.133969ms CPU, 6.68s total GPU, 7.02s total wall, 408x 
Run:  [5/37] ablation_minimd [Device=0 Workload=LJ_32k Method=uFP64_Packed]
Pass: Cold: 19.394731ms GPU, 19.968444ms CPU, 13.62s total GPU, 14.06s total wall, 702x 
Run:  [6/37] ablation_minimd [Device=0 Workload=EAM_32k Method=uFP64_Packed]
Pass: Cold: 33.662117ms GPU, 34.386362ms CPU, 14.68s total GPU, 15.02s total wall, 436x 
Run:  [7/37] ablation_minimd [Device=0 Workload=LJ_32k Method=CCCL_fp64emu_high]
Pass: Cold: 21.140165ms GPU, 21.735649ms CPU, 8.20s total GPU, 8.46s total wall, 388x 
Run:  [8/37] ablation_minimd [Device=0 Workload=EAM_32k Method=CCCL_fp64emu_high]
Pass: Cold: 40.534379ms GPU, 41.281211ms CPU, 14.71s total GPU, 15.01s total wall, 363x 
Run:  [9/37] ablation_minimd [Device=0 Workload=LJ_32k Method=SoftFloat]
Pass: Cold: 27.556986ms GPU, 28.128904ms CPU, 13.83s total GPU, 14.15s total wall, 502x 
Run:  [10/37] ablation_minimd [Device=0 Workload=EAM_32k Method=SoftFloat]
Pass: Cold: 43.364012ms GPU, 44.085967ms CPU, 14.74s total GPU, 15.01s total wall, 340x 
Run:  [11/37] ablation_burrau [Device=0 Method=Native_FP64]
Pass: Cold: 227.235577ms GPU, 227.250038ms CPU, 15.00s total GPU, 15.00s total wall, 66x 
Pass: Batch: 225.931062ms GPU, 14.91s total GPU, 14.91s total wall, 66x
Run:  [12/37] ablation_burrau [Device=0 Method=uFP64]
Pass: Cold: 169.349914ms GPU, 169.364065ms CPU, 15.07s total GPU, 15.08s total wall, 89x 
Pass: Batch: 169.559783ms GPU, 15.09s total GPU, 15.09s total wall, 89x
Run:  [13/37] ablation_burrau [Device=0 Method=uFP64_Packed]
Pass: Cold: 321.457438ms GPU, 321.471531ms CPU, 15.11s total GPU, 15.11s total wall, 47x 
Pass: Batch: 321.444864ms GPU, 15.11s total GPU, 15.11s total wall, 47x
Run:  [14/37] ablation_burrau [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 512.391994ms GPU, 512.407096ms CPU, 15.37s total GPU, 15.37s total wall, 30x 
Pass: Batch: 512.445789ms GPU, 15.37s total GPU, 15.37s total wall, 30x
Run:  [15/37] ablation_burrau [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 748.059454ms GPU, 748.074919ms CPU, 15.71s total GPU, 15.71s total wall, 21x 
Pass: Batch: 748.011463ms GPU, 15.71s total GPU, 15.71s total wall, 21x
Run:  [16/37] ablation_npb_ep [Device=0 Method=Native_FP64]
Pass: Cold: 74.343242ms GPU, 74.356726ms CPU, 15.02s total GPU, 15.03s total wall, 202x 
Pass: Batch: 74.335012ms GPU, 15.02s total GPU, 15.02s total wall, 202x
Run:  [17/37] ablation_npb_ep [Device=0 Method=uFP64]
Pass: Cold: 35.907083ms GPU, 35.921091ms CPU, 14.97s total GPU, 15.00s total wall, 417x 
Pass: Batch: 36.012702ms GPU, 15.02s total GPU, 15.02s total wall, 417x
Run:  [18/37] ablation_npb_ep [Device=0 Method=uFP64_Packed]
Pass: Cold: 79.733189ms GPU, 79.746715ms CPU, 14.99s total GPU, 15.00s total wall, 188x 
Pass: Batch: 79.747259ms GPU, 14.99s total GPU, 14.99s total wall, 188x
Run:  [19/37] ablation_npb_ep [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 103.228556ms GPU, 103.242289ms CPU, 15.07s total GPU, 15.08s total wall, 146x 
Pass: Batch: 103.259105ms GPU, 15.08s total GPU, 15.08s total wall, 146x
Run:  [20/37] ablation_npb_ep [Device=0 Method=SoftFloat]
Pass: Cold: 133.998744ms GPU, 134.012177ms CPU, 15.01s total GPU, 15.02s total wall, 112x 
Pass: Batch: 134.006270ms GPU, 15.01s total GPU, 15.01s total wall, 112x
Run:  [21/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=Native_FP64]
Pass: Cold: 39.223339ms GPU, 39.237145ms CPU, 14.98s total GPU, 15.01s total wall, 382x 
Pass: Batch: 39.016169ms GPU, 14.90s total GPU, 14.90s total wall, 382x
Run:  [22/37] ablation_stiff_ode [Device=0 Problem=E5 Method=Native_FP64]
Pass: Cold: 104.175128ms GPU, 104.188727ms CPU, 15.00s total GPU, 15.01s total wall, 144x 
Pass: Batch: 104.175104ms GPU, 15.00s total GPU, 15.00s total wall, 144x
Run:  [23/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64]
Pass: Cold: 41.325823ms GPU, 41.339498ms CPU, 15.00s total GPU, 15.03s total wall, 363x 
Pass: Batch: 41.355478ms GPU, 15.01s total GPU, 15.01s total wall, 363x
Run:  [24/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64]
Pass: Cold: 112.510755ms GPU, 112.525623ms CPU, 15.08s total GPU, 15.09s total wall, 134x 
Pass: Batch: 112.633576ms GPU, 15.09s total GPU, 15.09s total wall, 134x
Run:  [25/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_AoS]
Pass: Cold: 40.291192ms GPU, 40.304999ms CPU, 14.99s total GPU, 15.02s total wall, 372x 
Pass: Batch: 40.315019ms GPU, 15.00s total GPU, 15.00s total wall, 372x
Run:  [26/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_AoS]
Pass: Cold: 106.722369ms GPU, 106.736444ms CPU, 15.05s total GPU, 15.06s total wall, 141x 
Pass: Batch: 106.562843ms GPU, 15.03s total GPU, 15.03s total wall, 141x
Run:  [27/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=uFP64_Packed]
Pass: Cold: 102.381038ms GPU, 102.395394ms CPU, 15.05s total GPU, 15.06s total wall, 147x 
Pass: Batch: 102.355909ms GPU, 15.05s total GPU, 15.05s total wall, 147x
Run:  [28/37] ablation_stiff_ode [Device=0 Problem=E5 Method=uFP64_Packed]
Pass: Cold: 331.139294ms GPU, 331.154158ms CPU, 15.23s total GPU, 15.24s total wall, 46x 
Pass: Batch: 331.455654ms GPU, 15.25s total GPU, 15.25s total wall, 46x
Run:  [29/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=CCCL_fp64emu_high]
Pass: Cold: 85.228492ms GPU, 85.242312ms CPU, 15.00s total GPU, 15.01s total wall, 176x 
Pass: Batch: 85.227438ms GPU, 15.00s total GPU, 15.00s total wall, 176x
Run:  [30/37] ablation_stiff_ode [Device=0 Problem=E5 Method=CCCL_fp64emu_high]
Pass: Cold: 237.645759ms GPU, 237.660155ms CPU, 15.21s total GPU, 15.21s total wall, 64x 
Pass: Batch: 237.624055ms GPU, 15.21s total GPU, 15.21s total wall, 64x
Run:  [31/37] ablation_stiff_ode [Device=0 Problem=Robertson Method=SoftFloat]
Pass: Cold: 90.535590ms GPU, 90.549332ms CPU, 15.03s total GPU, 15.04s total wall, 166x 
Pass: Batch: 90.543633ms GPU, 15.03s total GPU, 15.03s total wall, 166x
Run:  [32/37] ablation_stiff_ode [Device=0 Problem=E5 Method=SoftFloat]
Pass: Cold: 369.835208ms GPU, 369.850008ms CPU, 15.16s total GPU, 15.17s total wall, 41x 
Pass: Batch: 369.810121ms GPU, 15.16s total GPU, 15.16s total wall, 41x
Run:  [33/37] ablation_orient2d [Device=0 Method=Native_FP64]
Pass: Cold: 0.581667ms GPU, 0.594911ms CPU, 0.03s total GPU, 0.04s total wall, 58x 
Pass: Batch: 0.578165ms GPU, 0.52s total GPU, 0.52s total wall, 902x
Run:  [34/37] ablation_orient2d [Device=0 Method=uFP64]
Pass: Cold: 0.671682ms GPU, 0.685036ms CPU, 0.26s total GPU, 0.29s total wall, 394x 
Pass: Batch: 0.600704ms GPU, 0.52s total GPU, 0.52s total wall, 866x
Run:  [35/37] ablation_orient2d [Device=0 Method=uFP64_Packed]
Pass: Cold: 1.539520ms GPU, 1.552632ms CPU, 0.54s total GPU, 0.56s total wall, 352x 
Pass: Batch: 1.344100ms GPU, 0.52s total GPU, 0.52s total wall, 388x
Run:  [36/37] ablation_orient2d [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 1.000719ms GPU, 1.014166ms CPU, 0.48s total GPU, 0.51s total wall, 476x 
Pass: Batch: 0.912030ms GPU, 0.52s total GPU, 0.52s total wall, 572x
Run:  [37/37] ablation_orient2d [Device=0 Method=SoftFloat]
Pass: Cold: 1.133729ms GPU, 1.146720ms CPU, 0.38s total GPU, 0.40s total wall, 332x 
Pass: Batch: 1.126777ms GPU, 0.52s total GPU, 0.52s total wall, 465x
```

# Benchmark Results

## ablation_minimd

### [0] NVIDIA GeForce RTX 5090

| Workload |      Method       | AtomSteps | Samples | CPU Time  | Noise | GPU Time  | Noise |  Elem/s  |    Exact    | Bit-Exact |
|----------|-------------------|-----------|---------|-----------|-------|-----------|-------|----------|-------------|-----------|
|   LJ_32k |       Native_FP64 |   3200000 |    422x | 14.557 ms | 0.17% | 13.982 ms | 0.02% | 228.870M | 32000/32000 |       yes |
|  EAM_32k |       Native_FP64 |   3200000 |    436x | 24.487 ms | 0.10% | 23.760 ms | 0.01% | 134.680M | 32000/32000 |       yes |
|   LJ_32k |             uFP64 |   3200000 |    322x |  9.616 ms | 0.29% |  9.025 ms | 0.27% | 354.564M | 32000/32000 |       yes |
|  EAM_32k |             uFP64 |   3200000 |    408x | 17.134 ms | 0.25% | 16.382 ms | 0.23% | 195.341M | 32000/32000 |       yes |
|   LJ_32k |      uFP64_Packed |   3200000 |    702x | 19.968 ms | 0.21% | 19.395 ms | 0.20% | 164.993M | 32000/32000 |       yes |
|  EAM_32k |      uFP64_Packed |   3200000 |    436x | 34.386 ms | 0.09% | 33.662 ms | 0.06% |  95.062M | 32000/32000 |       yes |
|   LJ_32k | CCCL_fp64emu_high |   3200000 |    388x | 21.736 ms | 0.11% | 21.140 ms | 0.07% | 151.371M | 32000/32000 |       yes |
|  EAM_32k | CCCL_fp64emu_high |   3200000 |    363x | 41.281 ms | 0.07% | 40.534 ms | 0.04% |  78.945M | 32000/32000 |       yes |
|   LJ_32k |         SoftFloat |   3200000 |    502x | 28.129 ms | 0.46% | 27.557 ms | 0.46% | 116.123M | 32000/32000 |       yes |
|  EAM_32k |         SoftFloat |   3200000 |    340x | 44.086 ms | 0.06% | 43.364 ms | 0.03% |  73.794M | 32000/32000 |       yes |

## ablation_burrau

### [0] NVIDIA GeForce RTX 5090

|      Method       | TrajSteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
|       Native_FP64 | 573440000 |     66x | 227.250 ms | 0.22% | 227.236 ms | 0.22% |   2.524G |     66x | 225.931 ms | 16384/16384 |       yes |
|             uFP64 | 573440000 |     89x | 169.364 ms | 0.11% | 169.350 ms | 0.11% |   3.386G |     89x | 169.560 ms | 16384/16384 |       yes |
|      uFP64_Packed | 573440000 |     47x | 321.472 ms | 0.03% | 321.457 ms | 0.03% |   1.784G |     47x | 321.445 ms | 16384/16384 |       yes |
| CCCL_fp64emu_high | 573440000 |     30x | 512.407 ms | 0.02% | 512.392 ms | 0.02% |   1.119G |     30x | 512.446 ms | 16384/16384 |       yes |
|  SoftFloat_Inline | 573440000 |     21x | 748.075 ms | 0.31% | 748.059 ms | 0.31% | 766.570M |     21x | 748.011 ms | 16384/16384 |       yes |

## ablation_npb_ep

### [0] NVIDIA GeForce RTX 5090

|      Method       |   Pairs    | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Sum Err | Bit-Exact |
|-------------------|------------|---------|------------|-------|------------|-------|---------|---------|------------|---------|-----------|
|       Native_FP64 | 1073741824 |    202x |  74.357 ms | 0.06% |  74.343 ms | 0.06% | 14.443G |    202x |  74.335 ms | 4.5e-13 |       yes |
|             uFP64 | 1073741824 |    417x |  35.921 ms | 0.33% |  35.907 ms | 0.33% | 29.903G |    417x |  36.013 ms | 4.5e-13 |       yes |
|      uFP64_Packed | 1073741824 |    188x |  79.747 ms | 0.13% |  79.733 ms | 0.13% | 13.467G |    188x |  79.747 ms | 4.5e-13 |       yes |
| CCCL_fp64emu_high | 1073741824 |    146x | 103.242 ms | 0.08% | 103.229 ms | 0.08% | 10.402G |    146x | 103.259 ms | 4.5e-13 |       yes |
|         SoftFloat | 1073741824 |    112x | 134.012 ms | 0.08% | 133.999 ms | 0.08% |  8.013G |    112x | 134.006 ms | 4.5e-13 |       yes |

## ablation_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  |      Method       | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |    Exact    | Bit-Exact |
|-----------|-------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|-----------|
| Robertson |       Native_FP64 | 65536 |    382x |  39.237 ms | 0.01% |  39.223 ms | 0.01% |   1.671M |    382x |  39.016 ms | 65536/65536 |       yes |
|        E5 |       Native_FP64 | 65536 |    144x | 104.189 ms | 0.01% | 104.175 ms | 0.01% | 629.094K |    144x | 104.175 ms | 65536/65536 |       yes |
| Robertson |             uFP64 | 65536 |    363x |  41.339 ms | 0.37% |  41.326 ms | 0.37% |   1.586M |    363x |  41.355 ms | 65536/65536 |       yes |
|        E5 |             uFP64 | 65536 |    134x | 112.526 ms | 0.24% | 112.511 ms | 0.24% | 582.487K |    134x | 112.634 ms | 65536/65536 |       yes |
| Robertson |         uFP64_AoS | 65536 |    372x |  40.305 ms | 0.40% |  40.291 ms | 0.40% |   1.627M |    372x |  40.315 ms | 65536/65536 |       yes |
|        E5 |         uFP64_AoS | 65536 |    141x | 106.736 ms | 0.48% | 106.722 ms | 0.48% | 614.079K |    141x | 106.563 ms | 65536/65536 |       yes |
| Robertson |      uFP64_Packed | 65536 |    147x | 102.395 ms | 0.58% | 102.381 ms | 0.58% | 640.119K |    147x | 102.356 ms | 65536/65536 |       yes |
|        E5 |      uFP64_Packed | 65536 |     46x | 331.154 ms | 0.30% | 331.139 ms | 0.30% | 197.911K |     46x | 331.456 ms | 65536/65536 |       yes |
| Robertson | CCCL_fp64emu_high | 65536 |    176x |  85.242 ms | 0.27% |  85.228 ms | 0.27% | 768.945K |    176x |  85.227 ms | 65536/65536 |       yes |
|        E5 | CCCL_fp64emu_high | 65536 |     64x | 237.660 ms | 0.33% | 237.646 ms | 0.33% | 275.772K |     64x | 237.624 ms | 65536/65536 |       yes |
| Robertson |         SoftFloat | 65536 |    166x |  90.549 ms | 0.24% |  90.536 ms | 0.24% | 723.870K |    166x |  90.544 ms | 65536/65536 |       yes |
|        E5 |         SoftFloat | 65536 |     41x | 369.850 ms | 0.15% | 369.835 ms | 0.15% | 177.203K |     41x | 369.810 ms | 65536/65536 |       yes |

## ablation_orient2d

### [0] NVIDIA GeForce RTX 5090

|      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong | Bit-Exact |
|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------|-----------|
|       Native_FP64 |   1048576 |     58x | 594.911 us | 0.17% | 581.667 us | 0.05% |   1.803G |    902x | 578.165 us |     0 |       yes |
|             uFP64 |   1048576 |    394x | 685.036 us | 0.85% | 671.682 us | 0.71% |   1.561G |    866x | 600.704 us |     0 |       yes |
|      uFP64_Packed |   1048576 |    352x |   1.553 ms | 0.67% |   1.540 ms | 0.67% | 681.106M |    388x |   1.344 ms |     0 |       yes |
| CCCL_fp64emu_high |   1048576 |    476x |   1.014 ms | 0.74% |   1.001 ms | 0.75% |   1.048G |    572x | 912.030 us |  2954 |        no |
|         SoftFloat |   1048576 |    332x |   1.147 ms | 0.20% |   1.134 ms | 0.19% | 924.892M |    465x |   1.127 ms |     0 |       yes |
