# Devices

## [0] `NVIDIA RTX PRO 6000 Blackwell Server Edition`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 188
* SM Default Clock Rate: 2430 MHz
* Global Memory: 96753 MiB Free / 97311 MiB Total
* Global Memory Bus Peak: 1597 GB/sec (512-bit DDR @12481MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 131072 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Exact_TC_uFP64_Intv]
Pass: Cold: 26.380219ms GPU, 26.391648ms CPU, 14.98s total GPU, 15.02s total wall, 568x 
Run:  [2/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Exact_TC_uFP64_Intv]
Pass: Cold: 44.053278ms GPU, 44.064223ms CPU, 14.98s total GPU, 15.00s total wall, 340x 
Run:  [3/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Exact_TC_uFP64_Intv]
Pass: Cold: 2.954671ms GPU, 2.965209ms CPU, 3.52s total GPU, 3.62s total wall, 1190x 
Run:  [4/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=GPUPoly_Scalar_FP64]
Pass: Cold: 618.081289ms GPU, 618.096907ms CPU, 15.45s total GPU, 15.45s total wall, 25x 
Run:  [5/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=GPUPoly_Scalar_FP64]
Pass: Cold: 834.312358ms GPU, 834.329033ms CPU, 15.02s total GPU, 15.02s total wall, 18x 
Run:  [6/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=GPUPoly_Scalar_FP64]
Pass: Cold: 50.186535ms GPU, 50.197578ms CPU, 15.01s total GPU, 15.03s total wall, 299x 
Run:  [7/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Rump_cuBLAS_FP64]
Pass: Cold: 473.778529ms GPU, 473.793970ms CPU, 15.16s total GPU, 15.16s total wall, 32x 
Run:  [8/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Rump_cuBLAS_FP64]
Pass: Cold: 540.032922ms GPU, 540.048676ms CPU, 15.12s total GPU, 15.12s total wall, 28x 
Run:  [9/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Rump_cuBLAS_FP64]
Pass: Cold: 60.815368ms GPU, 60.826537ms CPU, 15.02s total GPU, 15.04s total wall, 247x 
Run:  [10/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=cuBLAS_FP64_Unsound]
Pass: Cold: 317.197232ms GPU, 317.209792ms CPU, 15.23s total GPU, 15.23s total wall, 48x 
Run:  [11/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=cuBLAS_FP64_Unsound]
Pass: Cold: 363.955347ms GPU, 363.968801ms CPU, 15.29s total GPU, 15.29s total wall, 42x 
Run:  [12/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=cuBLAS_FP64_Unsound]
Pass: Cold: 38.773721ms GPU, 38.785180ms CPU, 15.01s total GPU, 15.04s total wall, 387x 
```

# Benchmark Results

## bench_nn_verify

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Workload       |       Method        | Verified | Total | FalseVerif | SoundViol |   MeanGap   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |
|---------------------|---------------------|----------|-------|------------|-----------|-------------|---------|------------|-------|------------|-------|
|  MSCN_2048d_BaB2048 | Exact_TC_uFP64_Intv |     2048 |  2048 |          0 |         0 |  0.00018941 |    568x |  26.392 ms | 0.62% |  26.380 ms | 0.62% |
| MSCN_2048d_DeepPoly | Exact_TC_uFP64_Intv |        3 |     8 |          0 |         0 |     0.11819 |    340x |  44.064 ms | 0.26% |  44.053 ms | 0.26% |
|   IllCond_Soundness | Exact_TC_uFP64_Intv |      512 |   512 |          0 |         0 |  5.5955e-15 |   1190x |   2.965 ms | 0.40% |   2.955 ms | 0.40% |
|  MSCN_2048d_BaB2048 | GPUPoly_Scalar_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     25x | 618.097 ms | 0.00% | 618.081 ms | 0.00% |
| MSCN_2048d_DeepPoly | GPUPoly_Scalar_FP64 |        3 |     8 |          0 |         0 |     0.11819 |     18x | 834.329 ms | 0.01% | 834.312 ms | 0.01% |
|   IllCond_Soundness | GPUPoly_Scalar_FP64 |        0 |   512 |          0 |         0 |    0.010805 |    299x |  50.198 ms | 0.01% |  50.187 ms | 0.01% |
|  MSCN_2048d_BaB2048 |    Rump_cuBLAS_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     32x | 473.794 ms | 0.00% | 473.779 ms | 0.00% |
| MSCN_2048d_DeepPoly |    Rump_cuBLAS_FP64 |        3 |     8 |          0 |         0 |     0.11819 |     28x | 540.049 ms | 0.01% | 540.033 ms | 0.01% |
|   IllCond_Soundness |    Rump_cuBLAS_FP64 |        0 |   512 |          0 |         0 |      3.5608 |    247x |  60.827 ms | 0.01% |  60.815 ms | 0.01% |
|  MSCN_2048d_BaB2048 | cuBLAS_FP64_Unsound |     2048 |  2048 |          0 |         0 |   0.0001894 |     48x | 317.210 ms | 0.00% | 317.197 ms | 0.00% |
| MSCN_2048d_DeepPoly | cuBLAS_FP64_Unsound |        3 |     8 |          0 |         0 |     0.11819 |     42x | 363.969 ms | 0.01% | 363.955 ms | 0.01% |
|   IllCond_Soundness | cuBLAS_FP64_Unsound |      516 |   512 |        230 |       525 | -2.7175e-07 |    387x |  38.785 ms | 0.01% |  38.774 ms | 0.01% |
