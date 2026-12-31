# Devices

## [0] `NVIDIA GeForce RTX 4090`
* SM Version: 890 (PTX Version: 890)
* Number of SMs: 128
* SM Default Clock Rate: 2535 MHz
* Global Memory: 23726 MiB Free / 24125 MiB Total
* Global Memory Bus Peak: 1008 GB/sec (384-bit DDR @10501MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 73728 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=GPUPoly_Scalar_FP64]
Pass: Cold: 756.139328ms GPU, 756.168842ms CPU, 15.12s total GPU, 15.12s total wall, 20x 
Run:  [2/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=GPUPoly_Scalar_FP64]
Pass: Cold: 1001.080387ms GPU, 1001.115055ms CPU, 15.02s total GPU, 15.02s total wall, 15x 
Run:  [3/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=GPUPoly_Scalar_FP64]
Pass: Cold: 58.129932ms GPU, 58.144001ms CPU, 15.00s total GPU, 15.02s total wall, 258x 
Run:  [4/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Exact_TC_uFP64_Intv]
Pass: Cold: 40.300338ms GPU, 40.314862ms CPU, 14.99s total GPU, 15.01s total wall, 372x 
Run:  [5/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Exact_TC_uFP64_Intv]
Pass: Cold: 69.666323ms GPU, 69.681280ms CPU, 15.05s total GPU, 15.06s total wall, 216x 
Run:  [6/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Exact_TC_uFP64_Intv]
Pass: Cold: 4.411475ms GPU, 4.425493ms CPU, 4.91s total GPU, 5.00s total wall, 1112x 
Run:  [7/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Rump_cuBLAS_FP64]
Pass: Cold: 595.224473ms GPU, 595.256879ms CPU, 15.48s total GPU, 15.48s total wall, 26x 
Run:  [8/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Rump_cuBLAS_FP64]
Pass: Cold: 692.275588ms GPU, 692.309643ms CPU, 15.23s total GPU, 15.23s total wall, 22x 
Run:  [9/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Rump_cuBLAS_FP64]
Pass: Cold: 76.343277ms GPU, 76.359895ms CPU, 15.04s total GPU, 15.06s total wall, 197x 
Run:  [10/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=cuBLAS_FP64_Unsound]
Pass: Cold: 398.062355ms GPU, 398.083952ms CPU, 15.13s total GPU, 15.13s total wall, 38x 
Run:  [11/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=cuBLAS_FP64_Unsound]
Pass: Cold: 468.659733ms GPU, 468.689194ms CPU, 15.47s total GPU, 15.47s total wall, 33x 
Run:  [12/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=cuBLAS_FP64_Unsound]
Pass: Cold: 48.615723ms GPU, 48.631294ms CPU, 15.02s total GPU, 15.05s total wall, 309x 
```

# Benchmark Results

## bench_nn_verify

### [0] NVIDIA GeForce RTX 4090

|      Workload       |       Method        | Verified | Total | FalseVerif | SoundViol |   MeanGap   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |
|---------------------|---------------------|----------|-------|------------|-----------|-------------|---------|------------|-------|------------|-------|
|  MSCN_2048d_BaB2048 | GPUPoly_Scalar_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     20x | 756.169 ms | 0.00% | 756.139 ms | 0.00% |
| MSCN_2048d_DeepPoly | GPUPoly_Scalar_FP64 |        3 |     8 |          0 |         0 |     0.11819 |     15x |    1.001 s | 0.00% |    1.001 s | 0.00% |
|   IllCond_Soundness | GPUPoly_Scalar_FP64 |        0 |   512 |          0 |         0 |    0.010805 |    258x |  58.144 ms | 0.01% |  58.130 ms | 0.01% |
|  MSCN_2048d_BaB2048 | Exact_TC_uFP64_Intv |     2048 |  2048 |          0 |         0 |  0.00018941 |    372x |  40.315 ms | 0.34% |  40.300 ms | 0.34% |
| MSCN_2048d_DeepPoly | Exact_TC_uFP64_Intv |        3 |     8 |          0 |         0 |     0.11819 |    216x |  69.681 ms | 1.24% |  69.666 ms | 1.24% |
|   IllCond_Soundness | Exact_TC_uFP64_Intv |      512 |   512 |          0 |         0 |  5.5955e-15 |   1112x |   4.425 ms | 0.66% |   4.411 ms | 0.65% |
|  MSCN_2048d_BaB2048 |    Rump_cuBLAS_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     26x | 595.257 ms | 0.00% | 595.224 ms | 0.00% |
| MSCN_2048d_DeepPoly |    Rump_cuBLAS_FP64 |        3 |     8 |          0 |         0 |     0.11819 |     22x | 692.310 ms | 0.00% | 692.276 ms | 0.00% |
|   IllCond_Soundness |    Rump_cuBLAS_FP64 |        0 |   512 |          0 |         0 |      3.5608 |    197x |  76.360 ms | 0.02% |  76.343 ms | 0.01% |
|  MSCN_2048d_BaB2048 | cuBLAS_FP64_Unsound |     2048 |  2048 |          0 |         0 |   0.0001894 |     38x | 398.084 ms | 0.00% | 398.062 ms | 0.00% |
| MSCN_2048d_DeepPoly | cuBLAS_FP64_Unsound |        3 |     8 |          0 |         0 |     0.11819 |     33x | 468.689 ms | 0.00% | 468.660 ms | 0.00% |
|   IllCond_Soundness | cuBLAS_FP64_Unsound |      506 |   512 |        227 |       499 | -6.5727e-08 |    309x |  48.631 ms | 0.02% |  48.616 ms | 0.01% |
