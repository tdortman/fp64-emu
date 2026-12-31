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
Run:  [1/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=cuBLAS_FP64_Unsound]
Pass: Cold: 317.196538ms GPU, 317.210726ms CPU, 15.23s total GPU, 15.23s total wall, 48x 
Run:  [2/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=cuBLAS_FP64_Unsound]
Pass: Cold: 363.927323ms GPU, 363.940896ms CPU, 15.28s total GPU, 15.29s total wall, 42x 
Run:  [3/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=cuBLAS_FP64_Unsound]
Pass: Cold: 38.772746ms GPU, 38.784065ms CPU, 15.01s total GPU, 15.04s total wall, 387x 
Run:  [4/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Rump_cuBLAS_FP64]
Pass: Cold: 473.768943ms GPU, 473.783339ms CPU, 15.16s total GPU, 15.16s total wall, 32x 
Run:  [5/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Rump_cuBLAS_FP64]
Pass: Cold: 540.013218ms GPU, 540.028301ms CPU, 15.12s total GPU, 15.12s total wall, 28x 
Run:  [6/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Rump_cuBLAS_FP64]
Pass: Cold: 60.817035ms GPU, 60.828842ms CPU, 15.02s total GPU, 15.04s total wall, 247x 
Run:  [7/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=GPUPoly_Scalar_FP64]
Pass: Cold: 618.083975ms GPU, 618.098805ms CPU, 15.45s total GPU, 15.45s total wall, 25x 
Run:  [8/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=GPUPoly_Scalar_FP64]
Pass: Cold: 834.321845ms GPU, 834.338744ms CPU, 15.02s total GPU, 15.02s total wall, 18x 
Run:  [9/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=GPUPoly_Scalar_FP64]
Pass: Cold: 50.186012ms GPU, 50.197340ms CPU, 15.01s total GPU, 15.03s total wall, 299x 
Run:  [10/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Exact_TC_uFP64_Intv]
Pass: Cold: 26.103367ms GPU, 26.114838ms CPU, 14.98s total GPU, 15.02s total wall, 574x 
Run:  [11/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Exact_TC_uFP64_Intv]
Pass: Cold: 42.217061ms GPU, 42.227483ms CPU, 14.99s total GPU, 15.01s total wall, 355x 
Run:  [12/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Exact_TC_uFP64_Intv]
Pass: Cold: 2.802536ms GPU, 2.813926ms CPU, 3.53s total GPU, 3.64s total wall, 1260x 
```

# Benchmark Results

## bench_nn_verify

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Workload       |       Method        | Verified | Total | FalseVerif | SoundViol |   MeanGap   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |
|---------------------|---------------------|----------|-------|------------|-----------|-------------|---------|------------|-------|------------|-------|
|  MSCN_2048d_BaB2048 | cuBLAS_FP64_Unsound |     2048 |  2048 |          0 |         0 |   0.0001894 |     48x | 317.211 ms | 0.00% | 317.197 ms | 0.00% |
| MSCN_2048d_DeepPoly | cuBLAS_FP64_Unsound |        3 |     8 |          0 |         0 |     0.11819 |     42x | 363.941 ms | 0.01% | 363.927 ms | 0.01% |
|   IllCond_Soundness | cuBLAS_FP64_Unsound |      516 |   512 |        230 |       525 | -2.7175e-07 |    387x |  38.784 ms | 0.01% |  38.773 ms | 0.01% |
|  MSCN_2048d_BaB2048 |    Rump_cuBLAS_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     32x | 473.783 ms | 0.00% | 473.769 ms | 0.00% |
| MSCN_2048d_DeepPoly |    Rump_cuBLAS_FP64 |        3 |     8 |          0 |         0 |     0.11819 |     28x | 540.028 ms | 0.01% | 540.013 ms | 0.01% |
|   IllCond_Soundness |    Rump_cuBLAS_FP64 |        0 |   512 |          0 |         0 |      3.5608 |    247x |  60.829 ms | 0.01% |  60.817 ms | 0.01% |
|  MSCN_2048d_BaB2048 | GPUPoly_Scalar_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     25x | 618.099 ms | 0.00% | 618.084 ms | 0.00% |
| MSCN_2048d_DeepPoly | GPUPoly_Scalar_FP64 |        3 |     8 |          0 |         0 |     0.11819 |     18x | 834.339 ms | 0.00% | 834.322 ms | 0.00% |
|   IllCond_Soundness | GPUPoly_Scalar_FP64 |        0 |   512 |          0 |         0 |    0.010805 |    299x |  50.197 ms | 0.01% |  50.186 ms | 0.01% |
|  MSCN_2048d_BaB2048 | Exact_TC_uFP64_Intv |     2048 |  2048 |          0 |         0 |  0.00018941 |    574x |  26.115 ms | 0.57% |  26.103 ms | 0.57% |
| MSCN_2048d_DeepPoly | Exact_TC_uFP64_Intv |        3 |     8 |          0 |         0 |     0.11819 |    355x |  42.227 ms | 0.56% |  42.217 ms | 0.56% |
|   IllCond_Soundness | Exact_TC_uFP64_Intv |      512 |   512 |          0 |         0 |  5.5955e-15 |   1260x |   2.814 ms | 0.44% |   2.803 ms | 0.46% |
