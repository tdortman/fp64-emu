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
Run:  [1/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=GPUPoly_Scalar_FP64]
Pass: Cold: 588.439268ms GPU, 588.449761ms CPU, 15.30s total GPU, 15.30s total wall, 26x 
Run:  [2/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=GPUPoly_Scalar_FP64]
Pass: Cold: 802.859687ms GPU, 802.872079ms CPU, 15.25s total GPU, 15.26s total wall, 19x 
Run:  [3/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=GPUPoly_Scalar_FP64]
Pass: Cold: 55.434585ms GPU, 55.443860ms CPU, 15.02s total GPU, 15.04s total wall, 271x 
Run:  [4/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Exact_TC_uFP64_Intv]
Pass: Cold: 24.925152ms GPU, 24.935040ms CPU, 14.98s total GPU, 15.01s total wall, 601x 
Run:  [5/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Exact_TC_uFP64_Intv]
Pass: Cold: 41.921985ms GPU, 41.931933ms CPU, 15.01s total GPU, 15.03s total wall, 358x 
Run:  [6/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Exact_TC_uFP64_Intv]
Pass: Cold: 2.685504ms GPU, 2.694706ms CPU, 2.87s total GPU, 2.94s total wall, 1070x 
Run:  [7/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Rump_cuBLAS_FP64]
Pass: Cold: 440.110545ms GPU, 440.121427ms CPU, 15.40s total GPU, 15.41s total wall, 35x 
Run:  [8/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Rump_cuBLAS_FP64]
Pass: Cold: 505.046739ms GPU, 505.057351ms CPU, 15.15s total GPU, 15.15s total wall, 30x 
Run:  [9/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Rump_cuBLAS_FP64]
Pass: Cold: 57.224194ms GPU, 57.233567ms CPU, 14.99s total GPU, 15.01s total wall, 262x 
Run:  [10/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=cuBLAS_FP64_Unsound]
Pass: Cold: 293.534206ms GPU, 293.544704ms CPU, 15.26s total GPU, 15.27s total wall, 52x 
Run:  [11/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=cuBLAS_FP64_Unsound]
Pass: Cold: 339.604335ms GPU, 339.614104ms CPU, 15.28s total GPU, 15.28s total wall, 45x 
Run:  [12/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=cuBLAS_FP64_Unsound]
Pass: Cold: 36.479504ms GPU, 36.488776ms CPU, 14.99s total GPU, 15.02s total wall, 411x 
```

# Benchmark Results

## bench_nn_verify

### [0] NVIDIA GeForce RTX 5090

|      Workload       |       Method        | Verified | Total | FalseVerif | SoundViol |  MeanGap   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |
|---------------------|---------------------|----------|-------|------------|-----------|------------|---------|------------|-------|------------|-------|
|  MSCN_2048d_BaB2048 | GPUPoly_Scalar_FP64 |     2048 |  2048 |          0 |         0 |  0.0001894 |     26x | 588.450 ms | 0.01% | 588.439 ms | 0.01% |
| MSCN_2048d_DeepPoly | GPUPoly_Scalar_FP64 |        3 |     8 |          0 |         0 |    0.11819 |     19x | 802.872 ms | 0.02% | 802.860 ms | 0.02% |
|   IllCond_Soundness | GPUPoly_Scalar_FP64 |        0 |   512 |          0 |         0 |   0.010805 |    271x |  55.444 ms | 0.01% |  55.435 ms | 0.01% |
|  MSCN_2048d_BaB2048 | Exact_TC_uFP64_Intv |     2048 |  2048 |          0 |         0 | 0.00018941 |    601x |  24.935 ms | 0.17% |  24.925 ms | 0.17% |
| MSCN_2048d_DeepPoly | Exact_TC_uFP64_Intv |        3 |     8 |          0 |         0 |    0.11819 |    358x |  41.932 ms | 0.39% |  41.922 ms | 0.39% |
|   IllCond_Soundness | Exact_TC_uFP64_Intv |      512 |   512 |          0 |         0 | 5.5955e-15 |   1070x |   2.695 ms | 0.41% |   2.686 ms | 0.42% |
|  MSCN_2048d_BaB2048 |    Rump_cuBLAS_FP64 |     2048 |  2048 |          0 |         0 |  0.0001894 |     35x | 440.121 ms | 0.00% | 440.111 ms | 0.00% |
| MSCN_2048d_DeepPoly |    Rump_cuBLAS_FP64 |        3 |     8 |          0 |         0 |    0.11819 |     30x | 505.057 ms | 0.01% | 505.047 ms | 0.01% |
|   IllCond_Soundness |    Rump_cuBLAS_FP64 |        0 |   512 |          0 |         0 |     3.5608 |    262x |  57.234 ms | 0.01% |  57.224 ms | 0.01% |
|  MSCN_2048d_BaB2048 | cuBLAS_FP64_Unsound |     2048 |  2048 |          0 |         0 |  0.0001894 |     52x | 293.545 ms | 0.01% | 293.534 ms | 0.01% |
| MSCN_2048d_DeepPoly | cuBLAS_FP64_Unsound |        3 |     8 |          0 |         0 |    0.11819 |     45x | 339.614 ms | 0.01% | 339.604 ms | 0.01% |
|   IllCond_Soundness | cuBLAS_FP64_Unsound |      504 |   512 |        213 |       511 | 4.0449e-08 |    411x |  36.489 ms | 0.01% |  36.480 ms | 0.01% |
