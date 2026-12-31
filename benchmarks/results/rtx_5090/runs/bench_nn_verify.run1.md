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
Run:  [1/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Exact_TC_uFP64_Intv]
Pass: Cold: 24.802533ms GPU, 24.812744ms CPU, 14.98s total GPU, 15.01s total wall, 604x 
Run:  [2/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Exact_TC_uFP64_Intv]
Pass: Cold: 42.426465ms GPU, 42.436918ms CPU, 15.02s total GPU, 15.04s total wall, 354x 
Run:  [3/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Exact_TC_uFP64_Intv]
Pass: Cold: 2.787735ms GPU, 2.796892ms CPU, 2.92s total GPU, 2.98s total wall, 1048x 
Run:  [4/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=GPUPoly_Scalar_FP64]
Pass: Cold: 586.195918ms GPU, 586.206872ms CPU, 15.24s total GPU, 15.24s total wall, 26x 
Run:  [5/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=GPUPoly_Scalar_FP64]
Pass: Cold: 799.886214ms GPU, 799.895984ms CPU, 15.20s total GPU, 15.20s total wall, 19x 
Run:  [6/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=GPUPoly_Scalar_FP64]
Pass: Cold: 55.438806ms GPU, 55.447634ms CPU, 15.02s total GPU, 15.04s total wall, 271x 
Run:  [7/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Rump_cuBLAS_FP64]
Pass: Cold: 438.303851ms GPU, 438.313881ms CPU, 15.34s total GPU, 15.34s total wall, 35x 
Run:  [8/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Rump_cuBLAS_FP64]
Pass: Cold: 503.014986ms GPU, 503.026085ms CPU, 15.09s total GPU, 15.09s total wall, 30x 
Run:  [9/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Rump_cuBLAS_FP64]
Pass: Cold: 57.234093ms GPU, 57.243221ms CPU, 15.00s total GPU, 15.01s total wall, 262x 
Run:  [10/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=cuBLAS_FP64_Unsound]
Pass: Cold: 293.605394ms GPU, 293.615262ms CPU, 15.27s total GPU, 15.27s total wall, 52x 
Run:  [11/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=cuBLAS_FP64_Unsound]
Pass: Cold: 339.576186ms GPU, 339.585700ms CPU, 15.28s total GPU, 15.28s total wall, 45x 
Run:  [12/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=cuBLAS_FP64_Unsound]
Pass: Cold: 36.483148ms GPU, 36.492279ms CPU, 14.99s total GPU, 15.02s total wall, 411x 
```

# Benchmark Results

## bench_nn_verify

### [0] NVIDIA GeForce RTX 5090

|      Workload       |       Method        | Verified | Total | FalseVerif | SoundViol |  MeanGap   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |
|---------------------|---------------------|----------|-------|------------|-----------|------------|---------|------------|-------|------------|-------|
|  MSCN_2048d_BaB2048 | Exact_TC_uFP64_Intv |     2048 |  2048 |          0 |         0 | 0.00018941 |    604x |  24.813 ms | 0.14% |  24.803 ms | 0.14% |
| MSCN_2048d_DeepPoly | Exact_TC_uFP64_Intv |        3 |     8 |          0 |         0 |    0.11819 |    354x |  42.437 ms | 1.31% |  42.426 ms | 1.31% |
|   IllCond_Soundness | Exact_TC_uFP64_Intv |      512 |   512 |          0 |         0 | 5.5955e-15 |   1048x |   2.797 ms | 0.23% |   2.788 ms | 0.24% |
|  MSCN_2048d_BaB2048 | GPUPoly_Scalar_FP64 |     2048 |  2048 |          0 |         0 |  0.0001894 |     26x | 586.207 ms | 0.01% | 586.196 ms | 0.01% |
| MSCN_2048d_DeepPoly | GPUPoly_Scalar_FP64 |        3 |     8 |          0 |         0 |    0.11819 |     19x | 799.896 ms | 0.01% | 799.886 ms | 0.01% |
|   IllCond_Soundness | GPUPoly_Scalar_FP64 |        0 |   512 |          0 |         0 |   0.010805 |    271x |  55.448 ms | 0.02% |  55.439 ms | 0.02% |
|  MSCN_2048d_BaB2048 |    Rump_cuBLAS_FP64 |     2048 |  2048 |          0 |         0 |  0.0001894 |     35x | 438.314 ms | 0.01% | 438.304 ms | 0.01% |
| MSCN_2048d_DeepPoly |    Rump_cuBLAS_FP64 |        3 |     8 |          0 |         0 |    0.11819 |     30x | 503.026 ms | 0.01% | 503.015 ms | 0.01% |
|   IllCond_Soundness |    Rump_cuBLAS_FP64 |        0 |   512 |          0 |         0 |     3.5608 |    262x |  57.243 ms | 0.01% |  57.234 ms | 0.01% |
|  MSCN_2048d_BaB2048 | cuBLAS_FP64_Unsound |     2048 |  2048 |          0 |         0 |  0.0001894 |     52x | 293.615 ms | 0.01% | 293.605 ms | 0.01% |
| MSCN_2048d_DeepPoly | cuBLAS_FP64_Unsound |        3 |     8 |          0 |         0 |    0.11819 |     45x | 339.586 ms | 0.01% | 339.576 ms | 0.01% |
|   IllCond_Soundness | cuBLAS_FP64_Unsound |      504 |   512 |        213 |       511 | 4.0449e-08 |    411x |  36.492 ms | 0.01% |  36.483 ms | 0.01% |
