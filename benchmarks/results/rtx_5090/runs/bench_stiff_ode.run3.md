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
Pass: Cold: 53.569240ms GPU, 53.583751ms CPU, 15.00s total GPU, 15.02s total wall, 280x 
Pass: Batch: 53.554686ms GPU, 15.00s total GPU, 15.00s total wall, 280x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 19.272650ms GPU, 19.287146ms CPU, 8.48s total GPU, 8.51s total wall, 440x 
Pass: Batch: 19.258864ms GPU, 8.47s total GPU, 8.47s total wall, 440x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 112.293758ms GPU, 112.309110ms CPU, 15.05s total GPU, 15.06s total wall, 134x 
Pass: Batch: 112.410847ms GPU, 15.06s total GPU, 15.06s total wall, 134x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 41.316639ms GPU, 41.332695ms CPU, 15.00s total GPU, 15.03s total wall, 363x 
Pass: Batch: 41.337933ms GPU, 15.01s total GPU, 15.01s total wall, 363x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 271.738276ms GPU, 271.754871ms CPU, 15.22s total GPU, 15.22s total wall, 56x 
Pass: Batch: 271.817245ms GPU, 15.22s total GPU, 15.22s total wall, 56x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 93.111729ms GPU, 93.127997ms CPU, 14.99s total GPU, 15.00s total wall, 161x 
Pass: Batch: 93.101494ms GPU, 14.99s total GPU, 14.99s total wall, 161x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 533.024775ms GPU, 533.042233ms CPU, 15.46s total GPU, 15.46s total wall, 29x 
Pass: Batch: 533.034872ms GPU, 15.46s total GPU, 15.46s total wall, 29x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 183.628687ms GPU, 183.644714ms CPU, 15.06s total GPU, 15.06s total wall, 82x 
Pass: Batch: 183.626648ms GPU, 15.06s total GPU, 15.06s total wall, 82x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 36.565514ms GPU, 36.580934ms CPU, 14.04s total GPU, 14.07s total wall, 384x 
Pass: Batch: 36.553167ms GPU, 14.04s total GPU, 14.04s total wall, 384x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 12.134095ms GPU, 12.149795ms CPU, 3.83s total GPU, 3.86s total wall, 316x 
Pass: Batch: 12.130748ms GPU, 3.83s total GPU, 3.83s total wall, 316x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 78.889925ms GPU, 78.905746ms CPU, 14.99s total GPU, 15.00s total wall, 190x 
Pass: Batch: 79.007866ms GPU, 15.01s total GPU, 15.01s total wall, 190x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 26.675861ms GPU, 26.691274ms CPU, 14.97s total GPU, 15.01s total wall, 561x 
Pass: Batch: 26.669256ms GPU, 14.96s total GPU, 14.96s total wall, 561x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 31.558835ms GPU, 31.574482ms CPU, 14.99s total GPU, 15.03s total wall, 475x 
Pass: Batch: 31.558822ms GPU, 14.99s total GPU, 14.99s total wall, 475x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 11.893256ms GPU, 11.908499ms CPU, 4.50s total GPU, 4.52s total wall, 378x 
Pass: Batch: 11.893448ms GPU, 4.50s total GPU, 4.50s total wall, 378x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 104.189574ms GPU, 104.205525ms CPU, 15.00s total GPU, 15.01s total wall, 144x 
Pass: Batch: 104.180950ms GPU, 15.00s total GPU, 15.00s total wall, 144x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 39.012930ms GPU, 39.028507ms CPU, 14.98s total GPU, 15.01s total wall, 384x 
Pass: Batch: 39.008433ms GPU, 14.98s total GPU, 14.98s total wall, 384x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 45.235986ms GPU, 45.251516ms CPU, 15.02s total GPU, 15.04s total wall, 332x 
Pass: Batch: 45.232589ms GPU, 15.02s total GPU, 15.02s total wall, 332x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.366021ms GPU, 18.381359ms CPU, 5.69s total GPU, 5.72s total wall, 310x 
Pass: Batch: 18.353350ms GPU, 5.69s total GPU, 5.69s total wall, 310x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 98.410944ms GPU, 98.426627ms CPU, 15.06s total GPU, 15.07s total wall, 153x 
Pass: Batch: 98.498596ms GPU, 15.07s total GPU, 15.07s total wall, 153x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 39.350946ms GPU, 39.366510ms CPU, 14.99s total GPU, 15.02s total wall, 381x 
Pass: Batch: 39.333931ms GPU, 14.99s total GPU, 14.99s total wall, 381x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 31.559630ms GPU, 31.574841ms CPU, 14.96s total GPU, 15.00s total wall, 474x 
Pass: Batch: 31.558368ms GPU, 14.96s total GPU, 14.96s total wall, 474x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 11.892713ms GPU, 11.908053ms CPU, 4.35s total GPU, 4.38s total wall, 366x 
Pass: Batch: 11.890417ms GPU, 4.35s total GPU, 4.35s total wall, 366x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 73.151495ms GPU, 73.169586ms CPU, 15.00s total GPU, 15.01s total wall, 205x 
Pass: Batch: 73.306497ms GPU, 15.03s total GPU, 15.03s total wall, 205x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 39.915051ms GPU, 39.931695ms CPU, 15.01s total GPU, 15.04s total wall, 376x 
Pass: Batch: 39.897345ms GPU, 15.00s total GPU, 15.00s total wall, 376x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 106.191544ms GPU, 106.207510ms CPU, 15.08s total GPU, 15.09s total wall, 142x 
Pass: Batch: 106.172269ms GPU, 15.08s total GPU, 15.08s total wall, 142x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 37.548291ms GPU, 37.563899ms CPU, 14.49s total GPU, 14.52s total wall, 386x 
Pass: Batch: 37.508968ms GPU, 14.48s total GPU, 14.48s total wall, 386x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 236.861327ms GPU, 236.877390ms CPU, 15.16s total GPU, 15.16s total wall, 64x 
Pass: Batch: 236.854292ms GPU, 15.16s total GPU, 15.16s total wall, 64x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 85.220352ms GPU, 85.236253ms CPU, 15.00s total GPU, 15.01s total wall, 176x 
Pass: Batch: 85.113559ms GPU, 14.98s total GPU, 14.98s total wall, 176x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.580590ms GPU, 8.596156ms CPU, 2.99s total GPU, 3.01s total wall, 348x 
Pass: Batch: 8.577748ms GPU, 2.99s total GPU, 2.99s total wall, 348x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.046694ms GPU, 4.061659ms CPU, 1.46s total GPU, 1.48s total wall, 360x 
Pass: Batch: 4.043108ms GPU, 1.46s total GPU, 1.46s total wall, 360x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 18.909104ms GPU, 18.924457ms CPU, 11.35s total GPU, 11.39s total wall, 600x 
Pass: Batch: 18.950684ms GPU, 11.37s total GPU, 11.37s total wall, 600x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.735769ms GPU, 7.751187ms CPU, 2.65s total GPU, 2.67s total wall, 342x 
Pass: Batch: 7.743626ms GPU, 2.65s total GPU, 2.65s total wall, 342x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 53.914683ms GPU, 53.930159ms CPU, 14.99s total GPU, 15.01s total wall, 278x 
Pass: Batch: 53.687270ms GPU, 14.93s total GPU, 14.93s total wall, 278x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 19.987632ms GPU, 20.003076ms CPU, 6.32s total GPU, 6.34s total wall, 316x 
Pass: Batch: 19.971032ms GPU, 6.31s total GPU, 6.31s total wall, 316x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 112.925141ms GPU, 112.941118ms CPU, 15.02s total GPU, 15.03s total wall, 133x 
Pass: Batch: 112.929690ms GPU, 15.02s total GPU, 15.02s total wall, 133x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 42.002894ms GPU, 42.018496ms CPU, 15.00s total GPU, 15.02s total wall, 357x 
Pass: Batch: 42.004575ms GPU, 15.00s total GPU, 15.00s total wall, 357x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 55.180672ms GPU, 55.196359ms CPU, 15.01s total GPU, 15.03s total wall, 272x 
Pass: Batch: 55.138361ms GPU, 15.00s total GPU, 15.00s total wall, 272x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 21.751301ms GPU, 21.767091ms CPU, 7.87s total GPU, 7.90s total wall, 362x 
Pass: Batch: 21.735041ms GPU, 7.87s total GPU, 7.87s total wall, 362x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 128.233261ms GPU, 128.249113ms CPU, 15.00s total GPU, 15.01s total wall, 117x 
Pass: Batch: 128.375186ms GPU, 15.02s total GPU, 15.02s total wall, 117x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 48.654908ms GPU, 48.670427ms CPU, 14.99s total GPU, 15.01s total wall, 308x 
Pass: Batch: 48.628254ms GPU, 14.98s total GPU, 14.98s total wall, 308x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 165.044336ms GPU, 165.060345ms CPU, 15.02s total GPU, 15.03s total wall, 91x 
Pass: Batch: 164.980665ms GPU, 15.01s total GPU, 15.01s total wall, 91x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 59.547379ms GPU, 59.562711ms CPU, 15.01s total GPU, 15.03s total wall, 252x 
Pass: Batch: 59.544799ms GPU, 15.01s total GPU, 15.01s total wall, 252x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 369.202704ms GPU, 369.219613ms CPU, 15.14s total GPU, 15.14s total wall, 41x 
Pass: Batch: 369.234222ms GPU, 15.14s total GPU, 15.14s total wall, 41x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 90.453096ms GPU, 90.469807ms CPU, 15.02s total GPU, 15.03s total wall, 166x 
Pass: Batch: 90.484738ms GPU, 15.02s total GPU, 15.02s total wall, 166x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 10.463394ms GPU, 10.478467ms CPU, 4.10s total GPU, 4.13s total wall, 392x 
Pass: Batch: 10.459528ms GPU, 4.10s total GPU, 4.10s total wall, 392x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 4.804201ms GPU, 4.819392ms CPU, 1.69s total GPU, 1.72s total wall, 352x 
Pass: Batch: 4.794074ms GPU, 1.69s total GPU, 1.69s total wall, 352x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 23.031321ms GPU, 23.046537ms CPU, 14.97s total GPU, 15.02s total wall, 650x 
Pass: Batch: 23.081074ms GPU, 15.00s total GPU, 15.00s total wall, 650x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 9.463433ms GPU, 9.478551ms CPU, 3.90s total GPU, 3.93s total wall, 412x 
Pass: Batch: 9.467348ms GPU, 3.90s total GPU, 3.90s total wall, 412x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 |                 uFP64 | 16384 |    280x |  53.584 ms | 0.01% |  53.569 ms | 0.01% | 305.847K |    280x |  53.555 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    440x |  19.287 ms | 0.01% |  19.273 ms | 0.01% | 850.117K |    440x |  19.259 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |    134x | 112.309 ms | 0.26% | 112.294 ms | 0.26% | 583.612K |    134x | 112.411 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    363x |  41.333 ms | 0.37% |  41.317 ms | 0.37% |   1.586M |    363x |  41.338 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     56x | 271.755 ms | 0.46% | 271.738 ms | 0.46% |  60.293K |     56x | 271.817 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    161x |  93.128 ms | 0.01% |  93.112 ms | 0.01% | 175.961K |    161x |  93.101 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |     29x | 533.042 ms | 2.73% | 533.025 ms | 2.73% | 122.951K |     29x | 533.035 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     82x | 183.645 ms | 0.83% | 183.629 ms | 0.83% | 356.894K |     82x | 183.627 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    384x |  36.581 ms | 0.01% |  36.566 ms | 0.01% | 448.072K |    384x |  36.553 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    316x |  12.150 ms | 0.05% |  12.134 ms | 0.01% |   1.350M |    316x |  12.131 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |    190x |  78.906 ms | 0.21% |  78.890 ms | 0.21% | 830.727K |    190x |  79.008 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    561x |  26.691 ms | 0.43% |  26.676 ms | 0.43% |   2.457M |    561x |  26.669 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |           Native_FP64 | 16384 |    475x |  31.574 ms | 0.04% |  31.559 ms | 0.04% | 519.157K |    475x |  31.559 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    378x |  11.908 ms | 0.12% |  11.893 ms | 0.12% |   1.378M |    378x |  11.893 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |    144x | 104.206 ms | 0.02% | 104.190 ms | 0.02% | 629.007K |    144x | 104.181 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    384x |  39.029 ms | 0.01% |  39.013 ms | 0.01% |   1.680M |    384x |  39.008 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    332x |  45.252 ms | 0.01% |  45.236 ms | 0.01% | 362.190K |    332x |  45.233 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    310x |  18.381 ms | 0.01% |  18.366 ms | 0.01% | 892.082K |    310x |  18.353 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    153x |  98.427 ms | 0.49% |  98.411 ms | 0.49% | 665.942K |    153x |  98.499 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    381x |  39.367 ms | 0.37% |  39.351 ms | 0.37% |   1.665M |    381x |  39.334 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    474x |  31.575 ms | 0.06% |  31.560 ms | 0.06% | 519.144K |    474x |  31.558 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    366x |  11.908 ms | 0.11% |  11.893 ms | 0.11% |   1.378M |    366x |  11.890 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    205x |  73.170 ms | 0.14% |  73.151 ms | 0.14% | 895.894K |    205x |  73.306 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  66.8% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    376x |  39.932 ms | 0.45% |  39.915 ms | 0.45% |   1.642M |    376x |  39.897 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    142x | 106.208 ms | 1.54% | 106.192 ms | 1.54% | 154.287K |    142x | 106.172 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    386x |  37.564 ms | 0.01% |  37.548 ms | 0.01% | 436.345K |    386x |  37.509 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     64x | 236.877 ms | 0.43% | 236.861 ms | 0.43% | 276.685K |     64x | 236.854 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    176x |  85.236 ms | 0.24% |  85.220 ms | 0.24% | 769.018K |    176x |  85.114 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    348x |   8.596 ms | 0.07% |   8.581 ms | 0.04% |   1.909M |    348x |   8.578 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    360x |   4.062 ms | 0.04% |   4.047 ms | 0.04% |   4.049M |    360x |   4.043 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    600x |  18.924 ms | 0.34% |  18.909 ms | 0.34% |   3.466M |    600x |  18.951 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    342x |   7.751 ms | 0.08% |   7.736 ms | 0.08% |   8.472M |    342x |   7.744 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |          uFP64_native | 16384 |    278x |  53.930 ms | 0.12% |  53.915 ms | 0.12% | 303.888K |    278x |  53.687 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    316x |  20.003 ms | 0.01% |  19.988 ms | 0.01% | 819.707K |    316x |  19.971 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |    133x | 112.941 ms | 0.12% | 112.925 ms | 0.12% | 580.349K |    133x | 112.930 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    357x |  42.018 ms | 0.43% |  42.003 ms | 0.43% |   1.560M |    357x |  42.005 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    272x |  55.196 ms | 0.07% |  55.181 ms | 0.07% | 296.916K |    272x |  55.138 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    362x |  21.767 ms | 0.04% |  21.751 ms | 0.01% | 753.242K |    362x |  21.735 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |    117x | 128.249 ms | 0.35% | 128.233 ms | 0.35% | 511.069K |    117x | 128.375 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    308x |  48.670 ms | 0.25% |  48.655 ms | 0.25% |   1.347M |    308x |  48.628 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |             SoftFloat | 16384 |     91x | 165.060 ms | 0.14% | 165.044 ms | 0.14% |  99.270K |     91x | 164.981 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    252x |  59.563 ms | 0.01% |  59.547 ms | 0.01% | 275.142K |    252x |  59.545 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     41x | 369.220 ms | 0.13% | 369.203 ms | 0.13% | 177.507K |     41x | 369.234 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |    166x |  90.470 ms | 0.23% |  90.453 ms | 0.23% | 724.530K |    166x |  90.485 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    392x |  10.478 ms | 0.13% |  10.463 ms | 0.13% |   1.566M |    392x |  10.460 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    352x |   4.819 ms | 0.20% |   4.804 ms | 0.20% |   3.410M |    352x |   4.794 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    650x |  23.047 ms | 0.29% |  23.031 ms | 0.29% |   2.846M |    650x |  23.081 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    412x |   9.479 ms | 0.09% |   9.463 ms | 0.09% |   6.925M |    412x |   9.467 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
