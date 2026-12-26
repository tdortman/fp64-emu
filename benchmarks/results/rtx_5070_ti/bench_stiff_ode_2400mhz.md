# Devices

## [0] `NVIDIA GeForce RTX 5070 Ti`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 70
* SM Default Clock Rate: 2452 MHz
* Global Memory: 15547 MiB Free / 15901 MiB Total
* Global Memory Bus Peak: 896 GB/sec (256-bit DDR @14001MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 49152 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 75.858866ms GPU, 75.900506ms CPU, 15.02s total GPU, 15.05s total wall, 198x 
Pass: Batch: 75.854494ms GPU, 15.02s total GPU, 15.02s total wall, 198x
Run:  [2/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 28.457248ms GPU, 28.486212ms CPU, 14.17s total GPU, 14.23s total wall, 498x 
Pass: Batch: 28.441121ms GPU, 14.16s total GPU, 14.16s total wall, 498x
Run:  [3/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 286.685378ms GPU, 286.729617ms CPU, 15.19s total GPU, 15.20s total wall, 53x 
Pass: Batch: 286.669542ms GPU, 15.19s total GPU, 15.19s total wall, 53x
Run:  [4/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 106.869273ms GPU, 106.916384ms CPU, 15.07s total GPU, 15.09s total wall, 141x 
Pass: Batch: 106.865074ms GPU, 15.07s total GPU, 15.07s total wall, 141x
Run:  [5/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 72.406624ms GPU, 72.447243ms CPU, 14.99s total GPU, 15.02s total wall, 207x 
Pass: Batch: 72.355006ms GPU, 14.98s total GPU, 14.98s total wall, 207x
Run:  [6/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 25.742908ms GPU, 25.777292ms CPU, 14.88s total GPU, 14.95s total wall, 578x 
Pass: Batch: 25.730145ms GPU, 14.87s total GPU, 14.87s total wall, 578x
Run:  [7/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 277.891034ms GPU, 277.935003ms CPU, 15.01s total GPU, 15.01s total wall, 54x 
Pass: Batch: 277.879293ms GPU, 15.01s total GPU, 15.01s total wall, 54x
Run:  [8/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 85.164101ms GPU, 85.204775ms CPU, 14.99s total GPU, 15.01s total wall, 176x 
Pass: Batch: 85.152603ms GPU, 14.99s total GPU, 14.99s total wall, 176x
Run:  [9/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_pure]
Pass: Cold: 72.620206ms GPU, 72.651824ms CPU, 15.03s total GPU, 15.06s total wall, 207x 
Pass: Batch: 72.593535ms GPU, 15.03s total GPU, 15.03s total wall, 207x
Run:  [10/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_pure]
Pass: Cold: 27.281076ms GPU, 27.310966ms CPU, 14.95s total GPU, 15.01s total wall, 548x 
Pass: Batch: 27.289349ms GPU, 14.95s total GPU, 14.95s total wall, 548x
Run:  [11/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_pure]
Pass: Cold: 281.757070ms GPU, 281.804369ms CPU, 15.21s total GPU, 15.22s total wall, 54x 
Pass: Batch: 278.747604ms GPU, 15.05s total GPU, 15.05s total wall, 54x
Run:  [12/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_pure]
Pass: Cold: 90.857838ms GPU, 90.896239ms CPU, 14.99s total GPU, 15.01s total wall, 165x 
Pass: Batch: 90.864827ms GPU, 14.99s total GPU, 14.99s total wall, 165x
Run:  [13/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 62.759762ms GPU, 62.804092ms CPU, 15.00s total GPU, 15.03s total wall, 239x 
Pass: Batch: 62.753162ms GPU, 15.00s total GPU, 15.00s total wall, 239x
Run:  [14/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 22.784914ms GPU, 22.823214ms CPU, 11.57s total GPU, 11.63s total wall, 508x 
Pass: Batch: 22.785210ms GPU, 11.57s total GPU, 11.57s total wall, 508x
Run:  [15/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 212.462529ms GPU, 212.517558ms CPU, 15.08s total GPU, 15.09s total wall, 71x 
Pass: Batch: 212.640475ms GPU, 15.10s total GPU, 15.10s total wall, 71x
Run:  [16/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 59.861751ms GPU, 59.911257ms CPU, 15.03s total GPU, 15.06s total wall, 251x 
Pass: Batch: 59.894258ms GPU, 15.03s total GPU, 15.03s total wall, 251x
Run:  [17/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 227.926745ms GPU, 227.971542ms CPU, 15.04s total GPU, 15.05s total wall, 66x 
Pass: Batch: 227.930364ms GPU, 15.04s total GPU, 15.04s total wall, 66x
Run:  [18/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 81.754067ms GPU, 81.784007ms CPU, 15.04s total GPU, 15.06s total wall, 184x 
Pass: Batch: 81.752483ms GPU, 15.04s total GPU, 15.04s total wall, 184x
Run:  [19/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 737.004688ms GPU, 737.045616ms CPU, 15.48s total GPU, 15.48s total wall, 21x 
Pass: Batch: 737.121286ms GPU, 15.48s total GPU, 15.48s total wall, 21x
Run:  [20/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 216.464852ms GPU, 216.503407ms CPU, 15.15s total GPU, 15.16s total wall, 70x 
Pass: Batch: 216.511445ms GPU, 15.16s total GPU, 15.16s total wall, 70x
Run:  [21/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 44.825683ms GPU, 44.855727ms CPU, 14.97s total GPU, 15.01s total wall, 334x 
Pass: Batch: 44.826688ms GPU, 14.97s total GPU, 14.97s total wall, 334x
Run:  [22/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 16.148165ms GPU, 16.172203ms CPU, 5.14s total GPU, 5.17s total wall, 318x 
Pass: Batch: 16.144864ms GPU, 5.13s total GPU, 5.13s total wall, 318x
Run:  [23/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 179.104219ms GPU, 179.136919ms CPU, 15.04s total GPU, 15.05s total wall, 84x 
Pass: Batch: 179.073576ms GPU, 15.04s total GPU, 15.04s total wall, 84x
Run:  [24/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 52.756754ms GPU, 52.781117ms CPU, 14.98s total GPU, 15.01s total wall, 284x 
Pass: Batch: 52.751111ms GPU, 14.98s total GPU, 14.98s total wall, 284x
Run:  [25/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 16.743847ms GPU, 16.773504ms CPU, 7.84s total GPU, 7.89s total wall, 468x 
Pass: Batch: 16.741551ms GPU, 7.84s total GPU, 7.84s total wall, 468x
Run:  [26/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 7.107736ms GPU, 7.126925ms CPU, 3.35s total GPU, 3.40s total wall, 472x 
Pass: Batch: 7.106931ms GPU, 3.35s total GPU, 3.35s total wall, 472x
Run:  [27/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 56.161805ms GPU, 56.194600ms CPU, 15.00s total GPU, 15.02s total wall, 267x 
Pass: Batch: 56.165529ms GPU, 15.00s total GPU, 15.00s total wall, 267x
Run:  [28/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 23.227294ms GPU, 23.254198ms CPU, 14.54s total GPU, 14.60s total wall, 626x 
Pass: Batch: 23.215163ms GPU, 14.53s total GPU, 14.53s total wall, 626x
Run:  [29/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 12.867865ms GPU, 12.907886ms CPU, 7.31s total GPU, 7.38s total wall, 568x 
Pass: Batch: 12.916177ms GPU, 7.34s total GPU, 7.34s total wall, 568x
Run:  [30/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 5.649767ms GPU, 5.676494ms CPU, 2.46s total GPU, 2.51s total wall, 436x 
Pass: Batch: 5.647017ms GPU, 2.46s total GPU, 2.46s total wall, 436x
Run:  [31/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 43.543109ms GPU, 43.583979ms CPU, 14.98s total GPU, 15.02s total wall, 344x 
Pass: Batch: 43.541155ms GPU, 14.98s total GPU, 14.98s total wall, 344x
Run:  [32/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 16.756648ms GPU, 16.781821ms CPU, 7.81s total GPU, 7.85s total wall, 466x 
Pass: Batch: 16.753747ms GPU, 7.81s total GPU, 7.81s total wall, 466x
Run:  [33/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 139.852421ms GPU, 139.900958ms CPU, 15.10s total GPU, 15.12s total wall, 108x 
Pass: Batch: 139.626846ms GPU, 15.08s total GPU, 15.08s total wall, 108x
Run:  [34/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 49.624820ms GPU, 49.666632ms CPU, 14.99s total GPU, 15.03s total wall, 302x 
Pass: Batch: 49.610564ms GPU, 14.98s total GPU, 14.98s total wall, 302x
Run:  [35/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 550.848297ms GPU, 550.901522ms CPU, 15.42s total GPU, 15.43s total wall, 28x 
Pass: Batch: 550.360245ms GPU, 15.41s total GPU, 15.41s total wall, 28x
Run:  [36/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 193.935885ms GPU, 193.980720ms CPU, 15.13s total GPU, 15.14s total wall, 78x 
Pass: Batch: 193.800642ms GPU, 15.12s total GPU, 15.12s total wall, 78x
Run:  [37/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 102.798771ms GPU, 102.848555ms CPU, 15.01s total GPU, 15.03s total wall, 146x 
Pass: Batch: 102.987089ms GPU, 15.04s total GPU, 15.04s total wall, 146x
Run:  [38/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 22.794553ms GPU, 22.829958ms CPU, 8.75s total GPU, 8.80s total wall, 384x 
Pass: Batch: 22.789254ms GPU, 8.75s total GPU, 8.75s total wall, 384x
Run:  [39/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 274.901534ms GPU, 274.949636ms CPU, 15.12s total GPU, 15.13s total wall, 55x 
Pass: Batch: 274.446491ms GPU, 15.09s total GPU, 15.09s total wall, 55x
Run:  [40/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 80.029805ms GPU, 80.076676ms CPU, 15.05s total GPU, 15.07s total wall, 188x 
Pass: Batch: 80.029355ms GPU, 15.05s total GPU, 15.05s total wall, 188x
Run:  [41/44] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 127.224837ms GPU, 127.274556ms CPU, 15.01s total GPU, 15.03s total wall, 118x 
Pass: Batch: 127.268160ms GPU, 15.02s total GPU, 15.02s total wall, 118x
Run:  [42/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 28.362581ms GPU, 28.413722ms CPU, 14.95s total GPU, 15.03s total wall, 527x 
Pass: Batch: 28.361982ms GPU, 14.95s total GPU, 14.95s total wall, 527x
Run:  [43/44] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 345.997150ms GPU, 346.053353ms CPU, 15.22s total GPU, 15.23s total wall, 44x 
Pass: Batch: 345.950609ms GPU, 15.22s total GPU, 15.22s total wall, 44x
Run:  [44/44] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 112.145485ms GPU, 112.193453ms CPU, 15.03s total GPU, 15.05s total wall, 134x 
Pass: Batch: 112.076852ms GPU, 15.02s total GPU, 15.02s total wall, 134x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA GeForce RTX 5070 Ti

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Bit-Exact |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-----------|
|        E5 | 16384 |           Native_FP64 | 16384 |    198x |  75.901 ms | 0.11% |  75.859 ms | 0.10% | 215.980K |    198x |  75.854 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |           Native_FP64 | 16384 |    498x |  28.486 ms | 0.58% |  28.457 ms | 0.57% | 575.741K |    498x |  28.441 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |           Native_FP64 | 65536 |     53x | 286.730 ms | 0.10% | 286.685 ms | 0.10% | 228.599K |     53x | 286.670 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |           Native_FP64 | 65536 |    141x | 106.916 ms | 0.06% | 106.869 ms | 0.06% | 613.235K |    141x | 106.865 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |                 uFP64 | 16384 |    207x |  72.447 ms | 0.27% |  72.407 ms | 0.27% | 226.278K |    207x |  72.355 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |                 uFP64 | 16384 |    578x |  25.777 ms | 0.58% |  25.743 ms | 0.58% | 636.447K |    578x |  25.730 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |                 uFP64 | 65536 |     54x | 277.935 ms | 0.30% | 277.891 ms | 0.30% | 235.833K |     54x | 277.879 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |                 uFP64 | 65536 |    176x |  85.205 ms | 0.15% |  85.164 ms | 0.15% | 769.526K |    176x |  85.153 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |            uFP64_pure | 16384 |    207x |  72.652 ms | 0.36% |  72.620 ms | 0.36% | 225.612K |    207x |  72.594 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |            uFP64_pure | 16384 |    548x |  27.311 ms | 0.22% |  27.281 ms | 0.22% | 600.563K |    548x |  27.289 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |            uFP64_pure | 65536 |     54x | 281.804 ms | 1.56% | 281.757 ms | 1.56% | 232.598K |     54x | 278.748 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |            uFP64_pure | 65536 |    165x |  90.896 ms | 0.14% |  90.858 ms | 0.15% | 721.303K |    165x |  90.865 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    239x |  62.804 ms | 0.11% |  62.760 ms | 0.11% | 261.059K |    239x |  62.753 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    508x |  22.823 ms | 0.21% |  22.785 ms | 0.12% | 719.072K |    508x |  22.785 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |     71x | 212.518 ms | 0.21% | 212.463 ms | 0.21% | 308.459K |     71x | 212.640 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    251x |  59.911 ms | 0.51% |  59.862 ms | 0.51% |   1.095M |    251x |  59.894 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |             SoftFloat | 16384 |     66x | 227.972 ms | 0.02% | 227.927 ms | 0.02% |  71.883K |     66x | 227.930 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |             SoftFloat | 16384 |    184x |  81.784 ms | 0.06% |  81.754 ms | 0.06% | 200.406K |    184x |  81.752 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |             SoftFloat | 65536 |     21x | 737.046 ms | 0.05% | 737.005 ms | 0.05% |  88.922K |     21x | 737.121 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |             SoftFloat | 65536 |     70x | 216.503 ms | 0.11% | 216.465 ms | 0.11% | 302.756K |     70x | 216.511 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |            uFP64_fast | 16384 |    334x |  44.856 ms | 0.07% |  44.826 ms | 0.06% | 365.505K |    334x |  44.827 ms | 16384/16384 |      993.1 |    1.35e+09 |        no |
| Robertson | 16384 |            uFP64_fast | 16384 |    318x |  16.172 ms | 0.07% |  16.148 ms | 0.07% |   1.015M |    318x |  16.145 ms | 16384/16384 |      516.4 |    1.58e-06 |        no |
|        E5 | 65536 |            uFP64_fast | 65536 |     84x | 179.137 ms | 0.10% | 179.104 ms | 0.10% | 365.910K |     84x | 179.074 ms | 65536/65536 |      993.0 |    1.40e+09 |        no |
| Robertson | 65536 |            uFP64_fast | 65536 |    284x |  52.781 ms | 0.11% |  52.757 ms | 0.11% |   1.242M |    284x |  52.751 ms | 65536/65536 |      516.4 |    1.58e-06 |        no |
|        E5 | 16384 |              DF64_48b | 16384 |    468x |  16.774 ms | 0.19% |  16.744 ms | 0.15% | 978.509K |    468x |  16.742 ms |  8435/16384 |      968.0 |    4.33e+12 |        no |
| Robertson | 16384 |              DF64_48b | 16384 |    472x |   7.127 ms | 0.31% |   7.108 ms | 0.28% |   2.305M |    472x |   7.107 ms | 16384/16384 |      516.4 |    1.50e-06 |        no |
|        E5 | 65536 |              DF64_48b | 65536 |    267x |  56.195 ms | 0.13% |  56.162 ms | 0.13% |   1.167M |    267x |  56.166 ms | 33712/65536 |      967.9 |    5.11e+12 |        no |
| Robertson | 65536 |              DF64_48b | 65536 |    626x |  23.254 ms | 0.39% |  23.227 ms | 0.39% |   2.822M |    626x |  23.215 ms | 65536/65536 |      516.4 |    2.41e-06 |        no |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    568x |  12.908 ms | 2.09% |  12.868 ms | 2.08% |   1.273M |    568x |  12.916 ms | 16384/16384 |      967.7 |    5.67e+12 |        no |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    436x |   5.676 ms | 0.44% |   5.650 ms | 0.07% |   2.900M |    436x |   5.647 ms | 16384/16384 |      516.4 |    1.54e-06 |        no |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    344x |  43.584 ms | 0.13% |  43.543 ms | 0.13% |   1.505M |    344x |  43.541 ms | 65536/65536 |      967.5 |    5.67e+12 |        no |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    466x |  16.782 ms | 0.11% |  16.757 ms | 0.10% |   3.911M |    466x |  16.754 ms | 65536/65536 |      516.4 |    1.54e-06 |        no |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    108x | 139.901 ms | 0.64% | 139.852 ms | 0.64% | 117.152K |    108x | 139.627 ms | 16384/16384 |      983.8 |    0.00e+00 |       yes |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    302x |  49.667 ms | 0.05% |  49.625 ms | 0.04% | 330.157K |    302x |  49.611 ms | 16384/16384 |      516.4 |    0.00e+00 |       yes |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     28x | 550.902 ms | 0.66% | 550.848 ms | 0.66% | 118.973K |     28x | 550.360 ms | 65536/65536 |      983.6 |    0.00e+00 |       yes |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |     78x | 193.981 ms | 0.40% | 193.936 ms | 0.40% | 337.926K |     78x | 193.801 ms | 65536/65536 |      516.4 |    0.00e+00 |       yes |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    146x | 102.849 ms | 0.94% | 102.799 ms | 0.94% | 159.379K |    146x | 102.987 ms | 16384/16384 |      992.9 |    1.05e+09 |        no |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    384x |  22.830 ms | 0.09% |  22.795 ms | 0.08% | 718.768K |    384x |  22.789 ms | 16384/16384 |      516.4 |    1.58e-06 |        no |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |     55x | 274.950 ms | 0.85% | 274.902 ms | 0.85% | 238.398K |     55x | 274.446 ms | 65536/65536 |      992.8 |    1.12e+09 |        no |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    188x |  80.077 ms | 0.15% |  80.030 ms | 0.15% | 818.895K |    188x |  80.029 ms | 65536/65536 |      516.4 |    1.58e-06 |        no |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    118x | 127.275 ms | 0.17% | 127.225 ms | 0.17% | 128.780K |    118x | 127.268 ms | 16384/16384 |      992.9 |    6.93e+08 |        no |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    527x |  28.414 ms | 0.21% |  28.363 ms | 0.17% | 577.663K |    527x |  28.362 ms | 16384/16384 |      516.4 |    1.58e-06 |        no |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |     44x | 346.053 ms | 0.09% | 345.997 ms | 0.09% | 189.412K |     44x | 345.951 ms | 65536/65536 |      992.8 |    7.65e+08 |        no |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    134x | 112.193 ms | 0.22% | 112.145 ms | 0.22% | 584.384K |    134x | 112.077 ms | 65536/65536 |      516.4 |    1.58e-06 |        no |
