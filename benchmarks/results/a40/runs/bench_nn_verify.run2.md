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
Run:  [1/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=cuBLAS_FP64_Unsound]
Pass: Cold: 999.765694ms GPU, 999.794170ms CPU, 16.00s total GPU, 16.00s total wall, 16x 
Run:  [2/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=cuBLAS_FP64_Unsound]
Pass: Cold: 1171.850239ms GPU, 1171.882930ms CPU, 15.23s total GPU, 15.23s total wall, 13x 
Run:  [3/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=cuBLAS_FP64_Unsound]
Pass: Cold: 129.340020ms GPU, 129.356500ms CPU, 15.00s total GPU, 15.01s total wall, 116x 
Run:  [4/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Rump_cuBLAS_FP64]
Pass: Cold: 1492.567427ms GPU, 1492.603899ms CPU, 16.42s total GPU, 16.42s total wall, 11x 
Run:  [5/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Rump_cuBLAS_FP64]
Warn: Current measurement timed out (15.64s) before accumulating min_samples (9 < 10)
Pass: Cold: 1737.944851ms GPU, 1737.985454ms CPU, 15.64s total GPU, 15.64s total wall, 9x 
Run:  [6/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Rump_cuBLAS_FP64]
Pass: Cold: 202.713032ms GPU, 202.730699ms CPU, 15.00s total GPU, 15.00s total wall, 74x 
Run:  [7/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=GPUPoly_Scalar_FP64]
Warn: Current measurement timed out (15.19s) before accumulating min_samples (8 < 10)
Pass: Cold: 1898.177917ms GPU, 1898.220064ms CPU, 15.19s total GPU, 15.19s total wall, 8x 
Run:  [8/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=GPUPoly_Scalar_FP64]
Warn: Current measurement timed out (16.60s) before accumulating min_samples (7 < 10)
Pass: Cold: 2371.934047ms GPU, 2371.983109ms CPU, 16.60s total GPU, 16.60s total wall, 7x 
Run:  [9/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=GPUPoly_Scalar_FP64]
Pass: Cold: 162.953426ms GPU, 162.970398ms CPU, 15.15s total GPU, 15.16s total wall, 93x 
Run:  [10/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Exact_TC_uFP64_Intv]
Pass: Cold: 84.421167ms GPU, 84.437720ms CPU, 15.03s total GPU, 15.03s total wall, 178x 
Run:  [11/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Exact_TC_uFP64_Intv]
Pass: Cold: 123.209259ms GPU, 123.226141ms CPU, 15.03s total GPU, 15.04s total wall, 122x 
Run:  [12/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Exact_TC_uFP64_Intv]
Pass: Cold: 9.817214ms GPU, 9.832411ms CPU, 5.05s total GPU, 5.06s total wall, 514x 
```

# Benchmark Results

## bench_nn_verify

### [0] NVIDIA A40

|      Workload       |       Method        | Verified | Total | FalseVerif | SoundViol |   MeanGap   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |
|---------------------|---------------------|----------|-------|------------|-----------|-------------|---------|------------|-------|------------|-------|
|  MSCN_2048d_BaB2048 | cuBLAS_FP64_Unsound |     2048 |  2048 |          0 |         0 |   0.0001894 |     16x | 999.794 ms | 0.00% | 999.766 ms | 0.00% |
| MSCN_2048d_DeepPoly | cuBLAS_FP64_Unsound |        3 |     8 |          0 |         0 |     0.11819 |     13x |    1.172 s | 0.00% |    1.172 s | 0.00% |
|   IllCond_Soundness | cuBLAS_FP64_Unsound |      506 |   512 |        227 |       499 | -6.5727e-08 |    116x | 129.356 ms | 0.00% | 129.340 ms | 0.00% |
|  MSCN_2048d_BaB2048 |    Rump_cuBLAS_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     11x |    1.493 s | 0.00% |    1.493 s | 0.00% |
| MSCN_2048d_DeepPoly |    Rump_cuBLAS_FP64 |        3 |     8 |          0 |         0 |     0.11819 |      9x |    1.738 s | 0.00% |    1.738 s | 0.00% |
|   IllCond_Soundness |    Rump_cuBLAS_FP64 |        0 |   512 |          0 |         0 |      3.5608 |     74x | 202.731 ms | 0.00% | 202.713 ms | 0.00% |
|  MSCN_2048d_BaB2048 | GPUPoly_Scalar_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |      8x |    1.898 s | 0.00% |    1.898 s | 0.00% |
| MSCN_2048d_DeepPoly | GPUPoly_Scalar_FP64 |        3 |     8 |          0 |         0 |     0.11819 |      7x |    2.372 s | 0.00% |    2.372 s | 0.00% |
|   IllCond_Soundness | GPUPoly_Scalar_FP64 |        0 |   512 |          0 |         0 |    0.010805 |     93x | 162.970 ms | 0.01% | 162.953 ms | 0.01% |
|  MSCN_2048d_BaB2048 | Exact_TC_uFP64_Intv |     2048 |  2048 |          0 |         0 |  0.00018941 |    178x |  84.438 ms | 0.54% |  84.421 ms | 0.54% |
| MSCN_2048d_DeepPoly | Exact_TC_uFP64_Intv |        3 |     8 |          0 |         0 |     0.11819 |    122x | 123.226 ms | 0.08% | 123.209 ms | 0.08% |
|   IllCond_Soundness | Exact_TC_uFP64_Intv |      512 |   512 |          0 |         0 |  5.5955e-15 |    514x |   9.832 ms | 0.14% |   9.817 ms | 0.14% |
