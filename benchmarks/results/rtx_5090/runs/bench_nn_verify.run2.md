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
Run:  [1/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=cuBLAS_FP64_Unsound]
Pass: Cold: 293.608052ms GPU, 293.617561ms CPU, 15.27s total GPU, 15.27s total wall, 52x 
Run:  [2/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=cuBLAS_FP64_Unsound]
Pass: Cold: 339.566094ms GPU, 339.575905ms CPU, 15.28s total GPU, 15.28s total wall, 45x 
Run:  [3/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=cuBLAS_FP64_Unsound]
Pass: Cold: 36.482328ms GPU, 36.491856ms CPU, 14.99s total GPU, 15.02s total wall, 411x 
Run:  [4/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Rump_cuBLAS_FP64]
Pass: Cold: 438.318187ms GPU, 438.328293ms CPU, 15.34s total GPU, 15.34s total wall, 35x 
Run:  [5/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Rump_cuBLAS_FP64]
Pass: Cold: 503.043921ms GPU, 503.053856ms CPU, 15.09s total GPU, 15.09s total wall, 30x 
Run:  [6/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Rump_cuBLAS_FP64]
Pass: Cold: 57.238195ms GPU, 57.247476ms CPU, 15.00s total GPU, 15.01s total wall, 262x 
Run:  [7/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=GPUPoly_Scalar_FP64]
Pass: Cold: 586.169027ms GPU, 586.179841ms CPU, 15.24s total GPU, 15.24s total wall, 26x 
Run:  [8/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=GPUPoly_Scalar_FP64]
Pass: Cold: 799.716929ms GPU, 799.727121ms CPU, 15.19s total GPU, 15.20s total wall, 19x 
Run:  [9/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=GPUPoly_Scalar_FP64]
Pass: Cold: 55.431796ms GPU, 55.441193ms CPU, 15.02s total GPU, 15.04s total wall, 271x 
Run:  [10/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Exact_TC_uFP64_Intv]
Pass: Cold: 25.189710ms GPU, 25.199321ms CPU, 14.99s total GPU, 15.02s total wall, 595x 
Run:  [11/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Exact_TC_uFP64_Intv]
Pass: Cold: 42.844559ms GPU, 42.854289ms CPU, 15.00s total GPU, 15.01s total wall, 350x 
Run:  [12/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Exact_TC_uFP64_Intv]
Pass: Cold: 2.680061ms GPU, 2.689631ms CPU, 2.92s total GPU, 2.98s total wall, 1088x 
```

# Benchmark Results

## bench_nn_verify

### [0] NVIDIA GeForce RTX 5090

|      Workload       |       Method        | Verified | Total | FalseVerif | SoundViol |  MeanGap   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |
|---------------------|---------------------|----------|-------|------------|-----------|------------|---------|------------|-------|------------|-------|
|  MSCN_2048d_BaB2048 | cuBLAS_FP64_Unsound |     2048 |  2048 |          0 |         0 |  0.0001894 |     52x | 293.618 ms | 0.01% | 293.608 ms | 0.01% |
| MSCN_2048d_DeepPoly | cuBLAS_FP64_Unsound |        3 |     8 |          0 |         0 |    0.11819 |     45x | 339.576 ms | 0.01% | 339.566 ms | 0.01% |
|   IllCond_Soundness | cuBLAS_FP64_Unsound |      504 |   512 |        213 |       511 | 4.0449e-08 |    411x |  36.492 ms | 0.01% |  36.482 ms | 0.01% |
|  MSCN_2048d_BaB2048 |    Rump_cuBLAS_FP64 |     2048 |  2048 |          0 |         0 |  0.0001894 |     35x | 438.328 ms | 0.01% | 438.318 ms | 0.01% |
| MSCN_2048d_DeepPoly |    Rump_cuBLAS_FP64 |        3 |     8 |          0 |         0 |    0.11819 |     30x | 503.054 ms | 0.01% | 503.044 ms | 0.01% |
|   IllCond_Soundness |    Rump_cuBLAS_FP64 |        0 |   512 |          0 |         0 |     3.5608 |    262x |  57.247 ms | 0.02% |  57.238 ms | 0.02% |
|  MSCN_2048d_BaB2048 | GPUPoly_Scalar_FP64 |     2048 |  2048 |          0 |         0 |  0.0001894 |     26x | 586.180 ms | 0.01% | 586.169 ms | 0.01% |
| MSCN_2048d_DeepPoly | GPUPoly_Scalar_FP64 |        3 |     8 |          0 |         0 |    0.11819 |     19x | 799.727 ms | 0.01% | 799.717 ms | 0.01% |
|   IllCond_Soundness | GPUPoly_Scalar_FP64 |        0 |   512 |          0 |         0 |   0.010805 |    271x |  55.441 ms | 0.01% |  55.432 ms | 0.01% |
|  MSCN_2048d_BaB2048 | Exact_TC_uFP64_Intv |     2048 |  2048 |          0 |         0 | 0.00018941 |    595x |  25.199 ms | 0.37% |  25.190 ms | 0.37% |
| MSCN_2048d_DeepPoly | Exact_TC_uFP64_Intv |        3 |     8 |          0 |         0 |    0.11819 |    350x |  42.854 ms | 2.14% |  42.845 ms | 2.14% |
|   IllCond_Soundness | Exact_TC_uFP64_Intv |      512 |   512 |          0 |         0 | 5.5955e-15 |   1088x |   2.690 ms | 0.30% |   2.680 ms | 0.32% |
