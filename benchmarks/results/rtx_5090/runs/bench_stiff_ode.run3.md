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
Run:  [1/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 53.532597ms GPU, 53.546508ms CPU, 14.99s total GPU, 15.01s total wall, 280x 
Pass: Batch: 53.523116ms GPU, 14.99s total GPU, 14.99s total wall, 280x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 19.281316ms GPU, 19.295222ms CPU, 7.10s total GPU, 7.12s total wall, 368x 
Pass: Batch: 19.268413ms GPU, 7.09s total GPU, 7.09s total wall, 368x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 112.089012ms GPU, 112.103903ms CPU, 15.02s total GPU, 15.03s total wall, 134x 
Pass: Batch: 112.225984ms GPU, 15.04s total GPU, 15.04s total wall, 134x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 41.309398ms GPU, 41.325045ms CPU, 15.00s total GPU, 15.02s total wall, 363x 
Pass: Batch: 41.327779ms GPU, 15.00s total GPU, 15.00s total wall, 363x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 271.742372ms GPU, 271.758661ms CPU, 15.22s total GPU, 15.22s total wall, 56x 
Pass: Batch: 271.921615ms GPU, 15.23s total GPU, 15.23s total wall, 56x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 93.144814ms GPU, 93.160775ms CPU, 15.00s total GPU, 15.01s total wall, 161x 
Pass: Batch: 93.105047ms GPU, 14.99s total GPU, 14.99s total wall, 161x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 527.051284ms GPU, 527.069317ms CPU, 15.28s total GPU, 15.29s total wall, 29x 
Pass: Batch: 532.217384ms GPU, 15.43s total GPU, 15.43s total wall, 29x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 183.459066ms GPU, 183.474571ms CPU, 15.04s total GPU, 15.05s total wall, 82x 
Pass: Batch: 183.668654ms GPU, 15.06s total GPU, 15.06s total wall, 82x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 36.571628ms GPU, 36.586576ms CPU, 14.99s total GPU, 15.03s total wall, 410x 
Pass: Batch: 36.559810ms GPU, 14.99s total GPU, 14.99s total wall, 410x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 12.131650ms GPU, 12.146567ms CPU, 5.46s total GPU, 5.49s total wall, 450x 
Pass: Batch: 12.127733ms GPU, 5.46s total GPU, 5.46s total wall, 450x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 78.975769ms GPU, 78.990991ms CPU, 15.01s total GPU, 15.02s total wall, 190x 
Pass: Batch: 79.079806ms GPU, 15.03s total GPU, 15.03s total wall, 190x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 26.658326ms GPU, 26.673477ms CPU, 14.98s total GPU, 15.02s total wall, 562x 
Pass: Batch: 26.672090ms GPU, 14.99s total GPU, 14.99s total wall, 562x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 31.554458ms GPU, 31.569799ms CPU, 13.38s total GPU, 13.41s total wall, 424x 
Pass: Batch: 31.553850ms GPU, 13.38s total GPU, 13.38s total wall, 424x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 11.890883ms GPU, 11.905688ms CPU, 6.25s total GPU, 6.29s total wall, 526x 
Pass: Batch: 11.890246ms GPU, 6.25s total GPU, 6.25s total wall, 526x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 104.166711ms GPU, 104.182134ms CPU, 15.00s total GPU, 15.01s total wall, 144x 
Pass: Batch: 104.168215ms GPU, 15.00s total GPU, 15.00s total wall, 144x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 39.013680ms GPU, 39.028705ms CPU, 14.98s total GPU, 15.01s total wall, 384x 
Pass: Batch: 39.010058ms GPU, 14.98s total GPU, 14.98s total wall, 384x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 45.231049ms GPU, 45.246176ms CPU, 15.02s total GPU, 15.04s total wall, 332x 
Pass: Batch: 45.227437ms GPU, 15.02s total GPU, 15.02s total wall, 332x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.362404ms GPU, 18.376581ms CPU, 8.74s total GPU, 8.78s total wall, 476x 
Pass: Batch: 18.347488ms GPU, 8.73s total GPU, 8.73s total wall, 476x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 98.307467ms GPU, 98.321781ms CPU, 15.04s total GPU, 15.05s total wall, 153x 
Pass: Batch: 98.345275ms GPU, 15.05s total GPU, 15.05s total wall, 153x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 39.328827ms GPU, 39.343048ms CPU, 14.98s total GPU, 15.01s total wall, 381x 
Pass: Batch: 39.315758ms GPU, 14.98s total GPU, 14.98s total wall, 381x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 31.556243ms GPU, 31.570388ms CPU, 12.94s total GPU, 12.97s total wall, 410x 
Pass: Batch: 31.554972ms GPU, 12.94s total GPU, 12.94s total wall, 410x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 11.889777ms GPU, 11.903839ms CPU, 4.92s total GPU, 4.95s total wall, 414x 
Pass: Batch: 11.889422ms GPU, 4.92s total GPU, 4.92s total wall, 414x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 73.161474ms GPU, 73.178483ms CPU, 15.00s total GPU, 15.01s total wall, 205x 
Pass: Batch: 73.294931ms GPU, 15.03s total GPU, 15.03s total wall, 205x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 39.964839ms GPU, 39.980617ms CPU, 14.99s total GPU, 15.02s total wall, 375x 
Pass: Batch: 39.924277ms GPU, 14.97s total GPU, 14.97s total wall, 375x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 106.347280ms GPU, 106.361800ms CPU, 14.99s total GPU, 15.01s total wall, 141x 
Pass: Batch: 106.243294ms GPU, 14.98s total GPU, 14.98s total wall, 141x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 37.414112ms GPU, 37.428379ms CPU, 13.99s total GPU, 14.02s total wall, 374x 
Pass: Batch: 37.376564ms GPU, 13.98s total GPU, 13.98s total wall, 374x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 236.633920ms GPU, 236.649166ms CPU, 15.14s total GPU, 15.15s total wall, 64x 
Pass: Batch: 236.715414ms GPU, 15.15s total GPU, 15.15s total wall, 64x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 85.168686ms GPU, 85.183281ms CPU, 14.99s total GPU, 15.00s total wall, 176x 
Pass: Batch: 85.130634ms GPU, 14.98s total GPU, 14.98s total wall, 176x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.576199ms GPU, 8.590286ms CPU, 2.83s total GPU, 2.86s total wall, 330x 
Pass: Batch: 8.573319ms GPU, 2.83s total GPU, 2.83s total wall, 330x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.045940ms GPU, 4.059831ms CPU, 1.61s total GPU, 1.64s total wall, 398x 
Pass: Batch: 4.042716ms GPU, 1.61s total GPU, 1.61s total wall, 398x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 18.905331ms GPU, 18.919610ms CPU, 12.10s total GPU, 12.15s total wall, 640x 
Pass: Batch: 18.947272ms GPU, 12.13s total GPU, 12.13s total wall, 640x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.734677ms GPU, 7.748730ms CPU, 2.60s total GPU, 2.62s total wall, 336x 
Pass: Batch: 7.742754ms GPU, 2.60s total GPU, 2.60s total wall, 336x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 53.897356ms GPU, 53.911483ms CPU, 14.98s total GPU, 15.00s total wall, 278x 
Pass: Batch: 53.698609ms GPU, 14.93s total GPU, 14.93s total wall, 278x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 19.958145ms GPU, 19.972417ms CPU, 10.02s total GPU, 10.06s total wall, 502x 
Pass: Batch: 19.943154ms GPU, 10.01s total GPU, 10.01s total wall, 502x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 112.466043ms GPU, 112.480602ms CPU, 15.07s total GPU, 15.08s total wall, 134x 
Pass: Batch: 112.411425ms GPU, 15.06s total GPU, 15.06s total wall, 134x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 41.902850ms GPU, 41.917154ms CPU, 15.00s total GPU, 15.03s total wall, 358x 
Pass: Batch: 41.945961ms GPU, 15.02s total GPU, 15.02s total wall, 358x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 55.338218ms GPU, 55.352602ms CPU, 15.00s total GPU, 15.02s total wall, 271x 
Pass: Batch: 55.127636ms GPU, 14.94s total GPU, 14.94s total wall, 271x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 21.750516ms GPU, 21.764700ms CPU, 8.13s total GPU, 8.16s total wall, 374x 
Pass: Batch: 21.733826ms GPU, 8.13s total GPU, 8.13s total wall, 374x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 128.186030ms GPU, 128.200759ms CPU, 15.00s total GPU, 15.01s total wall, 117x 
Pass: Batch: 128.105131ms GPU, 14.99s total GPU, 14.99s total wall, 117x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 48.567651ms GPU, 48.581982ms CPU, 15.01s total GPU, 15.03s total wall, 309x 
Pass: Batch: 48.630083ms GPU, 15.03s total GPU, 15.03s total wall, 309x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 164.993925ms GPU, 165.008459ms CPU, 15.01s total GPU, 15.02s total wall, 91x 
Pass: Batch: 164.937267ms GPU, 15.01s total GPU, 15.01s total wall, 91x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 59.531760ms GPU, 59.545926ms CPU, 15.00s total GPU, 15.02s total wall, 252x 
Pass: Batch: 59.529454ms GPU, 15.00s total GPU, 15.00s total wall, 252x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 368.937209ms GPU, 368.952572ms CPU, 15.13s total GPU, 15.13s total wall, 41x 
Pass: Batch: 368.973154ms GPU, 15.13s total GPU, 15.13s total wall, 41x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 90.346305ms GPU, 90.360785ms CPU, 15.00s total GPU, 15.01s total wall, 166x 
Pass: Batch: 90.357993ms GPU, 15.00s total GPU, 15.00s total wall, 166x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 10.459336ms GPU, 10.473276ms CPU, 5.82s total GPU, 5.86s total wall, 556x 
Pass: Batch: 10.456331ms GPU, 5.81s total GPU, 5.81s total wall, 556x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 4.802642ms GPU, 4.816703ms CPU, 1.73s total GPU, 1.76s total wall, 360x 
Pass: Batch: 4.790872ms GPU, 1.72s total GPU, 1.72s total wall, 360x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 23.017096ms GPU, 23.031129ms CPU, 14.96s total GPU, 15.01s total wall, 650x 
Pass: Batch: 23.069937ms GPU, 15.00s total GPU, 15.00s total wall, 650x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 9.459049ms GPU, 9.473060ms CPU, 4.41s total GPU, 4.44s total wall, 466x 
Pass: Batch: 9.466275ms GPU, 4.41s total GPU, 4.41s total wall, 466x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 |                 uFP64 | 16384 |    280x |  53.547 ms | 0.01% |  53.533 ms | 0.02% | 306.057K |    280x |  53.523 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    368x |  19.295 ms | 0.01% |  19.281 ms | 0.01% | 849.735K |    368x |  19.268 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |    134x | 112.104 ms | 0.20% | 112.089 ms | 0.20% | 584.678K |    134x | 112.226 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    363x |  41.325 ms | 0.38% |  41.309 ms | 0.38% |   1.586M |    363x |  41.328 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     56x | 271.759 ms | 0.46% | 271.742 ms | 0.46% |  60.292K |     56x | 271.922 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    161x |  93.161 ms | 0.05% |  93.145 ms | 0.05% | 175.898K |    161x |  93.105 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |     29x | 527.069 ms | 2.95% | 527.051 ms | 2.95% | 124.345K |     29x | 532.217 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     82x | 183.475 ms | 0.78% | 183.459 ms | 0.78% | 357.224K |     82x | 183.669 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    410x |  36.587 ms | 0.01% |  36.572 ms | 0.01% | 447.998K |    410x |  36.560 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    450x |  12.147 ms | 0.01% |  12.132 ms | 0.01% |   1.351M |    450x |  12.128 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |    190x |  78.991 ms | 0.20% |  78.976 ms | 0.20% | 829.824K |    190x |  79.080 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    562x |  26.673 ms | 0.49% |  26.658 ms | 0.50% |   2.458M |    562x |  26.672 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |           Native_FP64 | 16384 |    424x |  31.570 ms | 0.05% |  31.554 ms | 0.05% | 519.229K |    424x |  31.554 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    526x |  11.906 ms | 0.12% |  11.891 ms | 0.12% |   1.378M |    526x |  11.890 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |    144x | 104.182 ms | 0.01% | 104.167 ms | 0.01% | 629.145K |    144x | 104.168 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    384x |  39.029 ms | 0.01% |  39.014 ms | 0.01% |   1.680M |    384x |  39.010 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    332x |  45.246 ms | 0.01% |  45.231 ms | 0.01% | 362.229K |    332x |  45.227 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    476x |  18.377 ms | 0.02% |  18.362 ms | 0.01% | 892.258K |    476x |  18.347 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    153x |  98.322 ms | 0.52% |  98.307 ms | 0.52% | 666.643K |    153x |  98.345 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    381x |  39.343 ms | 0.41% |  39.329 ms | 0.41% |   1.666M |    381x |  39.316 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    410x |  31.570 ms | 0.04% |  31.556 ms | 0.04% | 519.200K |    410x |  31.555 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    414x |  11.904 ms | 0.11% |  11.890 ms | 0.11% |   1.378M |    414x |  11.889 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    205x |  73.178 ms | 0.13% |  73.161 ms | 0.13% | 895.772K |    205x |  73.295 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  66.8% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    375x |  39.981 ms | 0.50% |  39.965 ms | 0.50% |   1.640M |    375x |  39.924 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    141x | 106.362 ms | 2.02% | 106.347 ms | 2.02% | 154.061K |    141x | 106.243 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    374x |  37.428 ms | 0.01% |  37.414 ms | 0.01% | 437.910K |    374x |  37.377 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     64x | 236.649 ms | 0.45% | 236.634 ms | 0.45% | 276.951K |     64x | 236.715 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    176x |  85.183 ms | 0.29% |  85.169 ms | 0.29% | 769.485K |    176x |  85.131 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    330x |   8.590 ms | 0.04% |   8.576 ms | 0.04% |   1.910M |    330x |   8.573 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    398x |   4.060 ms | 0.04% |   4.046 ms | 0.04% |   4.049M |    398x |   4.043 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    640x |  18.920 ms | 0.36% |  18.905 ms | 0.36% |   3.467M |    640x |  18.947 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    336x |   7.749 ms | 0.08% |   7.735 ms | 0.08% |   8.473M |    336x |   7.743 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |          uFP64_native | 16384 |    278x |  53.911 ms | 0.17% |  53.897 ms | 0.17% | 303.985K |    278x |  53.699 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    502x |  19.972 ms | 0.01% |  19.958 ms | 0.01% | 820.918K |    502x |  19.943 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |    134x | 112.481 ms | 0.20% | 112.466 ms | 0.20% | 582.718K |    134x | 112.411 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    358x |  41.917 ms | 0.38% |  41.903 ms | 0.38% |   1.564M |    358x |  41.946 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    271x |  55.353 ms | 0.14% |  55.338 ms | 0.14% | 296.070K |    271x |  55.128 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    374x |  21.765 ms | 0.01% |  21.751 ms | 0.01% | 753.270K |    374x |  21.734 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |    117x | 128.201 ms | 0.42% | 128.186 ms | 0.42% | 511.257K |    117x | 128.105 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    309x |  48.582 ms | 0.30% |  48.568 ms | 0.30% |   1.349M |    309x |  48.630 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |             SoftFloat | 16384 |     91x | 165.008 ms | 0.14% | 164.994 ms | 0.14% |  99.301K |     91x | 164.937 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    252x |  59.546 ms | 0.01% |  59.532 ms | 0.01% | 275.214K |    252x |  59.529 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     41x | 368.953 ms | 0.13% | 368.937 ms | 0.13% | 177.635K |     41x | 368.973 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |    166x |  90.361 ms | 0.27% |  90.346 ms | 0.27% | 725.387K |    166x |  90.358 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    556x |  10.473 ms | 0.13% |  10.459 ms | 0.13% |   1.566M |    556x |  10.456 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    360x |   4.817 ms | 0.19% |   4.803 ms | 0.19% |   3.411M |    360x |   4.791 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    650x |  23.031 ms | 0.31% |  23.017 ms | 0.31% |   2.847M |    650x |  23.070 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    466x |   9.473 ms | 0.10% |   9.459 ms | 0.10% |   6.928M |    466x |   9.466 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
