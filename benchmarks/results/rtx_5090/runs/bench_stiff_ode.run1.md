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
Run:  [1/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=Native_FP64]
Pass: Cold: 31.555541ms GPU, 31.569869ms CPU, 13.38s total GPU, 13.41s total wall, 424x 
Pass: Batch: 31.555156ms GPU, 13.38s total GPU, 13.38s total wall, 424x
Run:  [2/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=Native_FP64]
Pass: Cold: 11.886553ms GPU, 11.900944ms CPU, 5.66s total GPU, 5.69s total wall, 476x 
Pass: Batch: 11.890240ms GPU, 5.66s total GPU, 5.66s total wall, 476x
Run:  [3/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=Native_FP64]
Pass: Cold: 104.178552ms GPU, 104.193756ms CPU, 15.00s total GPU, 15.01s total wall, 144x 
Pass: Batch: 104.175169ms GPU, 15.00s total GPU, 15.00s total wall, 144x
Run:  [4/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=Native_FP64]
Pass: Cold: 39.013707ms GPU, 39.029670ms CPU, 13.03s total GPU, 13.06s total wall, 334x 
Pass: Batch: 39.008976ms GPU, 13.03s total GPU, 13.03s total wall, 334x
Run:  [5/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64]
Pass: Cold: 53.475799ms GPU, 53.491352ms CPU, 15.03s total GPU, 15.05s total wall, 281x 
Pass: Batch: 53.448767ms GPU, 15.02s total GPU, 15.02s total wall, 281x
Run:  [6/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64]
Pass: Cold: 19.279422ms GPU, 19.295046ms CPU, 6.05s total GPU, 6.08s total wall, 314x 
Pass: Batch: 19.262983ms GPU, 6.05s total GPU, 6.05s total wall, 314x
Run:  [7/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64]
Pass: Cold: 112.210710ms GPU, 112.226418ms CPU, 15.04s total GPU, 15.05s total wall, 134x 
Pass: Batch: 112.385699ms GPU, 15.06s total GPU, 15.06s total wall, 134x
Run:  [8/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64]
Pass: Cold: 41.315787ms GPU, 41.331406ms CPU, 15.00s total GPU, 15.03s total wall, 363x 
Pass: Batch: 41.362052ms GPU, 15.01s total GPU, 15.01s total wall, 363x
Run:  [9/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_native]
Pass: Cold: 53.810366ms GPU, 53.825905ms CPU, 15.01s total GPU, 15.03s total wall, 279x 
Pass: Batch: 53.782574ms GPU, 15.01s total GPU, 15.01s total wall, 279x
Run:  [10/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_native]
Pass: Cold: 20.015738ms GPU, 20.031096ms CPU, 6.24s total GPU, 6.27s total wall, 312x 
Pass: Batch: 20.000049ms GPU, 6.24s total GPU, 6.24s total wall, 312x
Run:  [11/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_native]
Pass: Cold: 112.453716ms GPU, 112.469657ms CPU, 15.07s total GPU, 15.08s total wall, 134x 
Pass: Batch: 112.390786ms GPU, 15.06s total GPU, 15.06s total wall, 134x
Run:  [12/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_native]
Pass: Cold: 41.976778ms GPU, 41.992501ms CPU, 14.99s total GPU, 15.01s total wall, 357x 
Pass: Batch: 41.969620ms GPU, 14.98s total GPU, 14.98s total wall, 357x
Run:  [13/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 31.555905ms GPU, 31.571267ms CPU, 14.99s total GPU, 15.03s total wall, 475x 
Pass: Batch: 31.556634ms GPU, 14.99s total GPU, 14.99s total wall, 475x
Run:  [14/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_DualPipe]
Pass: Cold: 11.891626ms GPU, 11.906964ms CPU, 5.23s total GPU, 5.27s total wall, 440x 
Pass: Batch: 11.890784ms GPU, 5.23s total GPU, 5.23s total wall, 440x
Run:  [15/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 73.207573ms GPU, 73.225838ms CPU, 15.01s total GPU, 15.02s total wall, 205x 
Pass: Batch: 73.328007ms GPU, 15.03s total GPU, 15.03s total wall, 205x
Run:  [16/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_DualPipe]
Pass: Cold: 39.928171ms GPU, 39.944645ms CPU, 14.97s total GPU, 15.00s total wall, 375x 
Pass: Batch: 39.963881ms GPU, 14.99s total GPU, 14.99s total wall, 375x
Run:  [17/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat]
Pass: Cold: 164.981603ms GPU, 164.997585ms CPU, 15.01s total GPU, 15.02s total wall, 91x 
Pass: Batch: 164.976179ms GPU, 15.01s total GPU, 15.01s total wall, 91x
Run:  [18/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat]
Pass: Cold: 59.548932ms GPU, 59.564424ms CPU, 15.01s total GPU, 15.03s total wall, 252x 
Pass: Batch: 59.545834ms GPU, 15.01s total GPU, 15.01s total wall, 252x
Run:  [19/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat]
Pass: Cold: 369.149954ms GPU, 369.166549ms CPU, 15.14s total GPU, 15.14s total wall, 41x 
Pass: Batch: 369.380293ms GPU, 15.14s total GPU, 15.14s total wall, 41x
Run:  [20/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat]
Pass: Cold: 90.423586ms GPU, 90.439569ms CPU, 15.01s total GPU, 15.02s total wall, 166x 
Pass: Batch: 90.448286ms GPU, 15.01s total GPU, 15.01s total wall, 166x
Run:  [21/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 271.882586ms GPU, 271.899260ms CPU, 15.23s total GPU, 15.23s total wall, 56x 
Pass: Batch: 272.132435ms GPU, 15.24s total GPU, 15.24s total wall, 56x
Run:  [22/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=SoftFloat_Inline]
Pass: Cold: 92.981810ms GPU, 92.997709ms CPU, 15.06s total GPU, 15.08s total wall, 162x 
Pass: Batch: 92.848620ms GPU, 15.04s total GPU, 15.04s total wall, 162x
Run:  [23/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 524.107106ms GPU, 524.124053ms CPU, 15.20s total GPU, 15.20s total wall, 29x 
Pass: Batch: 524.821116ms GPU, 15.22s total GPU, 15.22s total wall, 29x
Run:  [24/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=SoftFloat_Inline]
Pass: Cold: 184.091055ms GPU, 184.107316ms CPU, 15.10s total GPU, 15.10s total wall, 82x 
Pass: Batch: 184.067439ms GPU, 15.09s total GPU, 15.09s total wall, 82x
Run:  [25/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=uFP64_fast]
Pass: Cold: 36.483996ms GPU, 36.499450ms CPU, 11.67s total GPU, 11.70s total wall, 320x 
Pass: Batch: 36.481947ms GPU, 11.67s total GPU, 11.67s total wall, 320x
Run:  [26/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=uFP64_fast]
Pass: Cold: 12.134620ms GPU, 12.150101ms CPU, 4.61s total GPU, 4.64s total wall, 380x 
Pass: Batch: 12.130264ms GPU, 4.61s total GPU, 4.61s total wall, 380x
Run:  [27/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=uFP64_fast]
Pass: Cold: 78.644481ms GPU, 78.660491ms CPU, 15.02s total GPU, 15.04s total wall, 191x 
Pass: Batch: 78.737607ms GPU, 15.04s total GPU, 15.04s total wall, 191x
Run:  [28/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=uFP64_fast]
Pass: Cold: 26.685376ms GPU, 26.700662ms CPU, 14.97s total GPU, 15.01s total wall, 561x 
Pass: Batch: 26.675891ms GPU, 14.97s total GPU, 14.97s total wall, 561x
Run:  [29/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=DF64_48b]
Pass: Cold: 10.476187ms GPU, 10.491433ms CPU, 4.00s total GPU, 4.03s total wall, 382x 
Pass: Batch: 10.457978ms GPU, 3.99s total GPU, 4.00s total wall, 382x
Run:  [30/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=DF64_48b]
Pass: Cold: 4.791593ms GPU, 4.806551ms CPU, 1.92s total GPU, 1.95s total wall, 400x 
Pass: Batch: 4.791867ms GPU, 1.92s total GPU, 1.92s total wall, 400x
Run:  [31/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=DF64_48b]
Pass: Cold: 23.028522ms GPU, 23.043806ms CPU, 14.97s total GPU, 15.02s total wall, 650x 
Pass: Batch: 23.079054ms GPU, 15.00s total GPU, 15.00s total wall, 650x
Run:  [32/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=DF64_48b]
Pass: Cold: 9.463036ms GPU, 9.478479ms CPU, 4.24s total GPU, 4.27s total wall, 448x 
Pass: Batch: 9.467061ms GPU, 4.24s total GPU, 4.24s total wall, 448x
Run:  [33/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 8.578981ms GPU, 8.594019ms CPU, 3.11s total GPU, 3.13s total wall, 362x 
Pass: Batch: 8.575553ms GPU, 3.10s total GPU, 3.10s total wall, 362x
Run:  [34/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp32mp2_mid]
Pass: Cold: 4.046516ms GPU, 4.061633ms CPU, 1.77s total GPU, 1.81s total wall, 438x 
Pass: Batch: 4.042665ms GPU, 1.77s total GPU, 1.77s total wall, 438x
Run:  [35/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 18.953763ms GPU, 18.969056ms CPU, 11.14s total GPU, 11.19s total wall, 588x 
Pass: Batch: 18.986287ms GPU, 11.16s total GPU, 11.16s total wall, 588x
Run:  [36/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp32mp2_mid]
Pass: Cold: 7.744506ms GPU, 7.759757ms CPU, 2.79s total GPU, 2.82s total wall, 360x 
Pass: Batch: 7.751708ms GPU, 2.79s total GPU, 2.79s total wall, 360x
Run:  [37/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 106.786489ms GPU, 106.802154ms CPU, 15.06s total GPU, 15.07s total wall, 141x 
Pass: Batch: 106.277558ms GPU, 14.99s total GPU, 14.99s total wall, 141x
Run:  [38/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_high]
Pass: Cold: 37.430306ms GPU, 37.445852ms CPU, 14.30s total GPU, 14.33s total wall, 382x 
Pass: Batch: 37.392667ms GPU, 14.28s total GPU, 14.28s total wall, 382x
Run:  [39/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 237.212368ms GPU, 237.228940ms CPU, 15.18s total GPU, 15.19s total wall, 64x 
Pass: Batch: 237.217200ms GPU, 15.18s total GPU, 15.18s total wall, 64x
Run:  [40/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_high]
Pass: Cold: 85.096145ms GPU, 85.111897ms CPU, 15.06s total GPU, 15.08s total wall, 177x 
Pass: Batch: 85.062138ms GPU, 15.06s total GPU, 15.06s total wall, 177x
Run:  [41/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 45.460573ms GPU, 45.475899ms CPU, 15.00s total GPU, 15.03s total wall, 330x 
Pass: Batch: 45.397977ms GPU, 14.98s total GPU, 14.98s total wall, 330x
Run:  [42/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 18.322461ms GPU, 18.337653ms CPU, 6.41s total GPU, 6.44s total wall, 350x 
Pass: Batch: 18.310948ms GPU, 6.41s total GPU, 6.41s total wall, 350x
Run:  [43/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 98.507288ms GPU, 98.523218ms CPU, 15.07s total GPU, 15.08s total wall, 153x 
Pass: Batch: 98.522541ms GPU, 15.07s total GPU, 15.07s total wall, 153x
Run:  [44/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 39.315903ms GPU, 39.331324ms CPU, 14.98s total GPU, 15.01s total wall, 381x 
Pass: Batch: 39.298337ms GPU, 14.97s total GPU, 14.97s total wall, 381x
Run:  [45/48] bench_stiff_ode [Device=0 Problem=E5 Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 55.531258ms GPU, 55.546695ms CPU, 14.99s total GPU, 15.01s total wall, 270x 
Pass: Batch: 55.335512ms GPU, 14.94s total GPU, 14.94s total wall, 270x
Run:  [46/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=16384 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 21.767621ms GPU, 21.782866ms CPU, 7.79s total GPU, 7.82s total wall, 358x 
Pass: Batch: 21.748804ms GPU, 7.79s total GPU, 7.79s total wall, 358x
Run:  [47/48] bench_stiff_ode [Device=0 Problem=E5 Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 128.469332ms GPU, 128.485145ms CPU, 15.03s total GPU, 15.04s total wall, 117x 
Pass: Batch: 128.487283ms GPU, 15.03s total GPU, 15.03s total wall, 117x
Run:  [48/48] bench_stiff_ode [Device=0 Problem=Robertson Cells=65536 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 48.638019ms GPU, 48.653649ms CPU, 14.98s total GPU, 15.00s total wall, 308x 
Pass: Batch: 48.666469ms GPU, 14.99s total GPU, 14.99s total wall, 308x
```

# Benchmark Results

## bench_stiff_ode

### [0] NVIDIA GeForce RTX 5090

|  Problem  | Cells |        Method         | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |  Converged  | Mean Steps | Max Rel Err | Max Tol Err | Bit-Exact |      Native Share      |
|-----------|-------|-----------------------|-------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|------------|-------------|-------------|-----------|------------------------|
|        E5 | 16384 |           Native_FP64 | 16384 |    424x |  31.570 ms | 0.04% |  31.556 ms | 0.04% | 519.212K |    424x |  31.555 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 16384 |           Native_FP64 | 16384 |    476x |  11.901 ms | 0.12% |  11.887 ms | 0.12% |   1.378M |    476x |  11.890 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 65536 |           Native_FP64 | 65536 |    144x | 104.194 ms | 0.02% | 104.179 ms | 0.02% | 629.074K |    144x | 104.175 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
| Robertson | 65536 |           Native_FP64 | 65536 |    334x |  39.030 ms | 0.03% |  39.014 ms | 0.01% |   1.680M |    334x |  39.009 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                   100% |
|        E5 | 16384 |                 uFP64 | 16384 |    281x |  53.491 ms | 0.01% |  53.476 ms | 0.01% | 306.382K |    281x |  53.449 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |                 uFP64 | 16384 |    314x |  19.295 ms | 0.01% |  19.279 ms | 0.01% | 849.818K |    314x |  19.263 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |                 uFP64 | 65536 |    134x | 112.226 ms | 0.31% | 112.211 ms | 0.31% | 584.044K |    134x | 112.386 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |                 uFP64 | 65536 |    363x |  41.331 ms | 0.37% |  41.316 ms | 0.37% |   1.586M |    363x |  41.362 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |          uFP64_native | 16384 |    279x |  53.826 ms | 0.01% |  53.810 ms | 0.01% | 304.477K |    279x |  53.783 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 16384 |          uFP64_native | 16384 |    312x |  20.031 ms | 0.01% |  20.016 ms | 0.01% | 818.556K |    312x |  20.000 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 65536 |          uFP64_native | 65536 |    134x | 112.470 ms | 0.16% | 112.454 ms | 0.16% | 582.782K |    134x | 112.391 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
| Robertson | 65536 |          uFP64_native | 65536 |    357x |  41.993 ms | 0.40% |  41.977 ms | 0.40% |   1.561M |    357x |  41.970 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |               fallback |
|        E5 | 16384 |        uFP64_DualPipe | 16384 |    475x |  31.571 ms | 0.04% |  31.556 ms | 0.04% | 519.206K |    475x |  31.557 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
| Robertson | 16384 |        uFP64_DualPipe | 16384 |    440x |  11.907 ms | 0.12% |  11.892 ms | 0.11% |   1.378M |    440x |  11.891 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |     100% (native-only) |
|        E5 | 65536 |        uFP64_DualPipe | 65536 |    205x |  73.226 ms | 0.14% |  73.208 ms | 0.14% | 895.208K |    205x |  73.328 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                  66.8% |
| Robertson | 65536 |        uFP64_DualPipe | 65536 |    375x |  39.945 ms | 0.48% |  39.928 ms | 0.48% |   1.641M |    375x |  39.964 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes | 33.3% (1:2 warp split) |
|        E5 | 16384 |             SoftFloat | 16384 |     91x | 164.998 ms | 0.00% | 164.982 ms | 0.00% |  99.308K |     91x | 164.976 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |             SoftFloat | 16384 |    252x |  59.564 ms | 0.01% |  59.549 ms | 0.01% | 275.135K |    252x |  59.546 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |             SoftFloat | 65536 |     41x | 369.167 ms | 0.13% | 369.150 ms | 0.13% | 177.532K |     41x | 369.380 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |             SoftFloat | 65536 |    166x |  90.440 ms | 0.26% |  90.424 ms | 0.26% | 724.767K |    166x |  90.448 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |      SoftFloat_Inline | 16384 |     56x | 271.899 ms | 0.58% | 271.883 ms | 0.58% |  60.261K |     56x | 272.132 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |      SoftFloat_Inline | 16384 |    162x |  92.998 ms | 0.04% |  92.982 ms | 0.04% | 176.207K |    162x |  92.849 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |      SoftFloat_Inline | 65536 |     29x | 524.124 ms | 2.59% | 524.107 ms | 2.59% | 125.043K |     29x | 524.821 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |      SoftFloat_Inline | 65536 |     82x | 184.107 ms | 0.81% | 184.091 ms | 0.81% | 355.998K |     82x | 184.067 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |            uFP64_fast | 16384 |    320x |  36.499 ms | 0.01% |  36.484 ms | 0.01% | 449.074K |    320x |  36.482 ms | 16384/16384 |      993.1 |    1.30e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |            uFP64_fast | 16384 |    380x |  12.150 ms | 0.03% |  12.135 ms | 0.01% |   1.350M |    380x |  12.130 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |            uFP64_fast | 65536 |    191x |  78.660 ms | 0.21% |  78.644 ms | 0.21% | 833.320K |    191x |  78.738 ms | 65536/65536 |      993.0 |    1.37e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |            uFP64_fast | 65536 |    561x |  26.701 ms | 0.46% |  26.685 ms | 0.46% |   2.456M |    561x |  26.676 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 |              DF64_48b | 16384 |    382x |  10.491 ms | 0.16% |  10.476 ms | 0.16% |   1.564M |    382x |  10.458 ms |  8435/16384 |      968.0 |    4.33e+12 |    4.33e+06 |        no |                     0% |
| Robertson | 16384 |              DF64_48b | 16384 |    400x |   4.807 ms | 0.29% |   4.792 ms | 0.29% |   3.419M |    400x |   4.792 ms | 16384/16384 |      516.4 |    1.50e-06 |    3.68e-03 |        no |                     0% |
|        E5 | 65536 |              DF64_48b | 65536 |    650x |  23.044 ms | 0.30% |  23.029 ms | 0.31% |   2.846M |    650x |  23.079 ms | 33712/65536 |      967.9 |    5.11e+12 |    5.11e+06 |        no |                     0% |
| Robertson | 65536 |              DF64_48b | 65536 |    448x |   9.478 ms | 0.10% |   9.463 ms | 0.10% |   6.925M |    448x |   9.467 ms | 65536/65536 |      516.4 |    2.41e-06 |    3.92e-03 |        no |                     0% |
|        E5 | 16384 |      CCCL_fp32mp2_mid | 16384 |    362x |   8.594 ms | 0.15% |   8.579 ms | 0.14% |   1.910M |    362x |   8.576 ms | 16384/16384 |      967.7 |    5.67e+12 |    5.93e+06 |        no |                     0% |
| Robertson | 16384 |      CCCL_fp32mp2_mid | 16384 |    438x |   4.062 ms | 0.05% |   4.047 ms | 0.04% |   4.049M |    438x |   4.043 ms | 16384/16384 |      516.4 |    1.54e-06 |    3.77e-03 |        no |                     0% |
|        E5 | 65536 |      CCCL_fp32mp2_mid | 65536 |    588x |  18.969 ms | 0.31% |  18.954 ms | 0.31% |   3.458M |    588x |  18.986 ms | 65536/65536 |      967.5 |    5.67e+12 |    6.35e+06 |        no |                     0% |
| Robertson | 65536 |      CCCL_fp32mp2_mid | 65536 |    360x |   7.760 ms | 0.08% |   7.745 ms | 0.08% |   8.462M |    360x |   7.752 ms | 65536/65536 |      516.4 |    1.54e-06 |    4.56e-03 |        no |                     0% |
|        E5 | 16384 |     CCCL_fp64emu_high | 16384 |    141x | 106.802 ms | 2.26% | 106.786 ms | 2.26% | 153.428K |    141x | 106.278 ms | 16384/16384 |      983.8 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 16384 |     CCCL_fp64emu_high | 16384 |    382x |  37.446 ms | 0.01% |  37.430 ms | 0.01% | 437.720K |    382x |  37.393 ms | 16384/16384 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 65536 |     CCCL_fp64emu_high | 65536 |     64x | 237.229 ms | 0.37% | 237.212 ms | 0.37% | 276.276K |     64x | 237.217 ms | 65536/65536 |      983.6 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
| Robertson | 65536 |     CCCL_fp64emu_high | 65536 |    177x |  85.112 ms | 0.29% |  85.096 ms | 0.29% | 770.141K |    177x |  85.062 ms | 65536/65536 |      516.4 |    0.00e+00 |    0.00e+00 |       yes |                     0% |
|        E5 | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    330x |  45.476 ms | 0.15% |  45.461 ms | 0.15% | 360.400K |    330x |  45.398 ms | 16384/16384 |      992.9 |    1.05e+09 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 |  CCCL_fp64emu_unp_mid | 16384 |    350x |  18.338 ms | 0.01% |  18.322 ms | 0.01% | 894.203K |    350x |  18.311 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    153x |  98.523 ms | 0.38% |  98.507 ms | 0.38% | 665.291K |    153x |  98.523 ms | 65536/65536 |      992.8 |    1.12e+09 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 |  CCCL_fp64emu_unp_mid | 65536 |    381x |  39.331 ms | 0.39% |  39.316 ms | 0.39% |   1.667M |    381x |  39.298 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 16384 | CCCL_fp64emu_unp_high | 16384 |    270x |  55.547 ms | 0.01% |  55.531 ms | 0.01% | 295.041K |    270x |  55.336 ms | 16384/16384 |      992.9 |    6.93e+08 |    1.83e+05 |        no |                     0% |
| Robertson | 16384 | CCCL_fp64emu_unp_high | 16384 |    358x |  21.783 ms | 0.01% |  21.768 ms | 0.01% | 752.678K |    358x |  21.749 ms | 16384/16384 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
|        E5 | 65536 | CCCL_fp64emu_unp_high | 65536 |    117x | 128.485 ms | 0.37% | 128.469 ms | 0.37% | 510.130K |    117x | 128.487 ms | 65536/65536 |      992.8 |    7.65e+08 |    1.96e+05 |        no |                     0% |
| Robertson | 65536 | CCCL_fp64emu_unp_high | 65536 |    308x |  48.654 ms | 0.32% |  48.638 ms | 0.32% |   1.347M |    308x |  48.666 ms | 65536/65536 |      516.4 |    1.58e-06 |    3.45e-03 |        no |                     0% |
