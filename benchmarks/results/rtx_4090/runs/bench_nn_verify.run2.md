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
Run:  [1/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=cuBLAS_FP64_Unsound]
Pass: Cold: 398.069946ms GPU, 398.092591ms CPU, 15.13s total GPU, 15.13s total wall, 38x 
Run:  [2/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=cuBLAS_FP64_Unsound]
Pass: Cold: 468.692350ms GPU, 468.716342ms CPU, 15.00s total GPU, 15.00s total wall, 32x 
Run:  [3/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=cuBLAS_FP64_Unsound]
Pass: Cold: 48.616867ms GPU, 48.631220ms CPU, 15.02s total GPU, 15.05s total wall, 309x 
Run:  [4/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Rump_cuBLAS_FP64]
Pass: Cold: 593.375061ms GPU, 593.405366ms CPU, 15.43s total GPU, 15.43s total wall, 26x 
Run:  [5/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Rump_cuBLAS_FP64]
Pass: Cold: 692.318870ms GPU, 692.351117ms CPU, 15.23s total GPU, 15.23s total wall, 22x 
Run:  [6/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Rump_cuBLAS_FP64]
Pass: Cold: 76.349704ms GPU, 76.364492ms CPU, 15.04s total GPU, 15.06s total wall, 197x 
Run:  [7/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=GPUPoly_Scalar_FP64]
Pass: Cold: 755.808371ms GPU, 755.844879ms CPU, 15.12s total GPU, 15.12s total wall, 20x 
Run:  [8/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=GPUPoly_Scalar_FP64]
Pass: Cold: 1001.085787ms GPU, 1001.122209ms CPU, 15.02s total GPU, 15.02s total wall, 15x 
Run:  [9/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=GPUPoly_Scalar_FP64]
Pass: Cold: 58.128941ms GPU, 58.144214ms CPU, 15.00s total GPU, 15.02s total wall, 258x 
Run:  [10/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Exact_TC_uFP64_Intv]
Pass: Cold: 40.310751ms GPU, 40.325811ms CPU, 15.00s total GPU, 15.02s total wall, 372x 
Run:  [11/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Exact_TC_uFP64_Intv]
Pass: Cold: 69.711604ms GPU, 69.727091ms CPU, 14.99s total GPU, 15.00s total wall, 215x 
Run:  [12/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Exact_TC_uFP64_Intv]
Pass: Cold: 4.418356ms GPU, 4.432065ms CPU, 3.53s total GPU, 3.60s total wall, 800x 
```

# Benchmark Results

## bench_nn_verify

### [0] NVIDIA GeForce RTX 4090

|      Workload       |       Method        | Verified | Total | FalseVerif | SoundViol |   MeanGap   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |
|---------------------|---------------------|----------|-------|------------|-----------|-------------|---------|------------|-------|------------|-------|
|  MSCN_2048d_BaB2048 | cuBLAS_FP64_Unsound |     2048 |  2048 |          0 |         0 |   0.0001894 |     38x | 398.093 ms | 0.00% | 398.070 ms | 0.00% |
| MSCN_2048d_DeepPoly | cuBLAS_FP64_Unsound |        3 |     8 |          0 |         0 |     0.11819 |     32x | 468.716 ms | 0.00% | 468.692 ms | 0.00% |
|   IllCond_Soundness | cuBLAS_FP64_Unsound |      506 |   512 |        227 |       499 | -6.5727e-08 |    309x |  48.631 ms | 0.01% |  48.617 ms | 0.01% |
|  MSCN_2048d_BaB2048 |    Rump_cuBLAS_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     26x | 593.405 ms | 0.00% | 593.375 ms | 0.00% |
| MSCN_2048d_DeepPoly |    Rump_cuBLAS_FP64 |        3 |     8 |          0 |         0 |     0.11819 |     22x | 692.351 ms | 0.00% | 692.319 ms | 0.00% |
|   IllCond_Soundness |    Rump_cuBLAS_FP64 |        0 |   512 |          0 |         0 |      3.5608 |    197x |  76.364 ms | 0.01% |  76.350 ms | 0.01% |
|  MSCN_2048d_BaB2048 | GPUPoly_Scalar_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     20x | 755.845 ms | 0.12% | 755.808 ms | 0.12% |
| MSCN_2048d_DeepPoly | GPUPoly_Scalar_FP64 |        3 |     8 |          0 |         0 |     0.11819 |     15x |    1.001 s | 0.00% |    1.001 s | 0.00% |
|   IllCond_Soundness | GPUPoly_Scalar_FP64 |        0 |   512 |          0 |         0 |    0.010805 |    258x |  58.144 ms | 0.01% |  58.129 ms | 0.01% |
|  MSCN_2048d_BaB2048 | Exact_TC_uFP64_Intv |     2048 |  2048 |          0 |         0 |  0.00018941 |    372x |  40.326 ms | 0.56% |  40.311 ms | 0.56% |
| MSCN_2048d_DeepPoly | Exact_TC_uFP64_Intv |        3 |     8 |          0 |         0 |     0.11819 |    215x |  69.727 ms | 0.90% |  69.712 ms | 0.90% |
|   IllCond_Soundness | Exact_TC_uFP64_Intv |      512 |   512 |          0 |         0 |  5.5955e-15 |    800x |   4.432 ms | 1.25% |   4.418 ms | 1.25% |
