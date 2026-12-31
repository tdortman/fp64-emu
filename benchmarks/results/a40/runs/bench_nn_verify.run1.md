# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45221 MiB Free / 45490 MiB Total
* Global Memory Bus Peak: 696 GB/sec (384-bit DDR @7251MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 6144 KiB
* Maximum Active Blocks: 16/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Exact_TC_uFP64_Intv]
Pass: Cold: 84.345798ms GPU, 84.362741ms CPU, 15.01s total GPU, 15.02s total wall, 178x 
Run:  [2/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Exact_TC_uFP64_Intv]
Pass: Cold: 124.879297ms GPU, 124.896479ms CPU, 15.11s total GPU, 15.12s total wall, 121x 
Run:  [3/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Exact_TC_uFP64_Intv]
Pass: Cold: 9.841291ms GPU, 9.856647ms CPU, 4.57s total GPU, 4.58s total wall, 464x 
Run:  [4/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=GPUPoly_Scalar_FP64]
Warn: Current measurement timed out (15.19s) before accumulating min_samples (8 < 10)
Pass: Cold: 1898.143616ms GPU, 1898.186654ms CPU, 15.19s total GPU, 15.19s total wall, 8x 
Run:  [5/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=GPUPoly_Scalar_FP64]
Warn: Current measurement timed out (16.60s) before accumulating min_samples (7 < 10)
Pass: Cold: 2371.898647ms GPU, 2371.948956ms CPU, 16.60s total GPU, 16.60s total wall, 7x 
Run:  [6/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=GPUPoly_Scalar_FP64]
Pass: Cold: 162.957687ms GPU, 162.975096ms CPU, 15.16s total GPU, 15.16s total wall, 93x 
Run:  [7/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Rump_cuBLAS_FP64]
Pass: Cold: 1492.575218ms GPU, 1492.613659ms CPU, 16.42s total GPU, 16.42s total wall, 11x 
Run:  [8/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Rump_cuBLAS_FP64]
Warn: Current measurement timed out (15.64s) before accumulating min_samples (9 < 10)
Pass: Cold: 1737.956367ms GPU, 1737.997450ms CPU, 15.64s total GPU, 15.64s total wall, 9x 
Run:  [9/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Rump_cuBLAS_FP64]
Pass: Cold: 202.714209ms GPU, 202.732420ms CPU, 15.00s total GPU, 15.00s total wall, 74x 
Run:  [10/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=cuBLAS_FP64_Unsound]
Pass: Cold: 999.770107ms GPU, 999.800010ms CPU, 16.00s total GPU, 16.00s total wall, 16x 
Run:  [11/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=cuBLAS_FP64_Unsound]
Pass: Cold: 1171.864662ms GPU, 1171.898300ms CPU, 15.23s total GPU, 15.23s total wall, 13x 
Run:  [12/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=cuBLAS_FP64_Unsound]
Pass: Cold: 129.341017ms GPU, 129.358488ms CPU, 15.00s total GPU, 15.01s total wall, 116x 
```

# Benchmark Results

## bench_nn_verify

### [0] NVIDIA A40

|      Workload       |       Method        | Verified | Total | FalseVerif | SoundViol |   MeanGap   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |
|---------------------|---------------------|----------|-------|------------|-----------|-------------|---------|------------|-------|------------|-------|
|  MSCN_2048d_BaB2048 | Exact_TC_uFP64_Intv |     2048 |  2048 |          0 |         0 |  0.00018941 |    178x |  84.363 ms | 0.20% |  84.346 ms | 0.20% |
| MSCN_2048d_DeepPoly | Exact_TC_uFP64_Intv |        3 |     8 |          0 |         0 |     0.11819 |    121x | 124.896 ms | 0.73% | 124.879 ms | 0.73% |
|   IllCond_Soundness | Exact_TC_uFP64_Intv |      512 |   512 |          0 |         0 |  5.5955e-15 |    464x |   9.857 ms | 0.26% |   9.841 ms | 0.26% |
|  MSCN_2048d_BaB2048 | GPUPoly_Scalar_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |      8x |    1.898 s | 0.00% |    1.898 s | 0.00% |
| MSCN_2048d_DeepPoly | GPUPoly_Scalar_FP64 |        3 |     8 |          0 |         0 |     0.11819 |      7x |    2.372 s | 0.00% |    2.372 s | 0.00% |
|   IllCond_Soundness | GPUPoly_Scalar_FP64 |        0 |   512 |          0 |         0 |    0.010805 |     93x | 162.975 ms | 0.01% | 162.958 ms | 0.01% |
|  MSCN_2048d_BaB2048 |    Rump_cuBLAS_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     11x |    1.493 s | 0.00% |    1.493 s | 0.00% |
| MSCN_2048d_DeepPoly |    Rump_cuBLAS_FP64 |        3 |     8 |          0 |         0 |     0.11819 |      9x |    1.738 s | 0.00% |    1.738 s | 0.00% |
|   IllCond_Soundness |    Rump_cuBLAS_FP64 |        0 |   512 |          0 |         0 |      3.5608 |     74x | 202.732 ms | 0.00% | 202.714 ms | 0.00% |
|  MSCN_2048d_BaB2048 | cuBLAS_FP64_Unsound |     2048 |  2048 |          0 |         0 |   0.0001894 |     16x | 999.800 ms | 0.00% | 999.770 ms | 0.00% |
| MSCN_2048d_DeepPoly | cuBLAS_FP64_Unsound |        3 |     8 |          0 |         0 |     0.11819 |     13x |    1.172 s | 0.00% |    1.172 s | 0.00% |
|   IllCond_Soundness | cuBLAS_FP64_Unsound |      506 |   512 |        227 |       499 | -6.5727e-08 |    116x | 129.358 ms | 0.00% | 129.341 ms | 0.00% |
