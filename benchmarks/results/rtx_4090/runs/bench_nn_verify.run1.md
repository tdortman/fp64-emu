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
Run:  [1/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Exact_TC_uFP64_Intv]
Pass: Cold: 40.440631ms GPU, 40.454609ms CPU, 15.00s total GPU, 15.03s total wall, 371x 
Run:  [2/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Exact_TC_uFP64_Intv]
Pass: Cold: 69.426369ms GPU, 69.441574ms CPU, 15.00s total GPU, 15.01s total wall, 216x 
Run:  [3/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Exact_TC_uFP64_Intv]
Pass: Cold: 4.516690ms GPU, 4.529978ms CPU, 3.62s total GPU, 3.69s total wall, 802x 
Run:  [4/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=GPUPoly_Scalar_FP64]
Pass: Cold: 756.146011ms GPU, 756.176540ms CPU, 15.12s total GPU, 15.12s total wall, 20x 
Run:  [5/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=GPUPoly_Scalar_FP64]
Pass: Cold: 1001.097046ms GPU, 1001.134613ms CPU, 15.02s total GPU, 15.02s total wall, 15x 
Run:  [6/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=GPUPoly_Scalar_FP64]
Pass: Cold: 58.131228ms GPU, 58.145467ms CPU, 15.00s total GPU, 15.02s total wall, 258x 
Run:  [7/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Rump_cuBLAS_FP64]
Pass: Cold: 593.463398ms GPU, 593.491854ms CPU, 15.43s total GPU, 15.43s total wall, 26x 
Run:  [8/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Rump_cuBLAS_FP64]
Pass: Cold: 692.276950ms GPU, 692.308568ms CPU, 15.23s total GPU, 15.23s total wall, 22x 
Run:  [9/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Rump_cuBLAS_FP64]
Pass: Cold: 76.347651ms GPU, 76.363538ms CPU, 15.04s total GPU, 15.06s total wall, 197x 
Run:  [10/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=cuBLAS_FP64_Unsound]
Pass: Cold: 398.074135ms GPU, 398.097815ms CPU, 15.13s total GPU, 15.13s total wall, 38x 
Run:  [11/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=cuBLAS_FP64_Unsound]
Pass: Cold: 468.666132ms GPU, 468.690155ms CPU, 15.47s total GPU, 15.47s total wall, 33x 
Run:  [12/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=cuBLAS_FP64_Unsound]
Pass: Cold: 48.618852ms GPU, 48.634605ms CPU, 14.97s total GPU, 15.00s total wall, 308x 
```

# Benchmark Results

## bench_nn_verify

### [0] NVIDIA GeForce RTX 4090

|      Workload       |       Method        | Verified | Total | FalseVerif | SoundViol |   MeanGap   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |
|---------------------|---------------------|----------|-------|------------|-----------|-------------|---------|------------|-------|------------|-------|
|  MSCN_2048d_BaB2048 | Exact_TC_uFP64_Intv |     2048 |  2048 |          0 |         0 |  0.00018941 |    371x |  40.455 ms | 0.48% |  40.441 ms | 0.49% |
| MSCN_2048d_DeepPoly | Exact_TC_uFP64_Intv |        3 |     8 |          0 |         0 |     0.11819 |    216x |  69.442 ms | 0.77% |  69.426 ms | 0.77% |
|   IllCond_Soundness | Exact_TC_uFP64_Intv |      512 |   512 |          0 |         0 |  5.5955e-15 |    802x |   4.530 ms | 1.55% |   4.517 ms | 1.54% |
|  MSCN_2048d_BaB2048 | GPUPoly_Scalar_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     20x | 756.177 ms | 0.00% | 756.146 ms | 0.00% |
| MSCN_2048d_DeepPoly | GPUPoly_Scalar_FP64 |        3 |     8 |          0 |         0 |     0.11819 |     15x |    1.001 s | 0.00% |    1.001 s | 0.00% |
|   IllCond_Soundness | GPUPoly_Scalar_FP64 |        0 |   512 |          0 |         0 |    0.010805 |    258x |  58.145 ms | 0.01% |  58.131 ms | 0.01% |
|  MSCN_2048d_BaB2048 |    Rump_cuBLAS_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     26x | 593.492 ms | 0.00% | 593.463 ms | 0.00% |
| MSCN_2048d_DeepPoly |    Rump_cuBLAS_FP64 |        3 |     8 |          0 |         0 |     0.11819 |     22x | 692.309 ms | 0.00% | 692.277 ms | 0.00% |
|   IllCond_Soundness |    Rump_cuBLAS_FP64 |        0 |   512 |          0 |         0 |      3.5608 |    197x |  76.364 ms | 0.01% |  76.348 ms | 0.01% |
|  MSCN_2048d_BaB2048 | cuBLAS_FP64_Unsound |     2048 |  2048 |          0 |         0 |   0.0001894 |     38x | 398.098 ms | 0.00% | 398.074 ms | 0.00% |
| MSCN_2048d_DeepPoly | cuBLAS_FP64_Unsound |        3 |     8 |          0 |         0 |     0.11819 |     33x | 468.690 ms | 0.00% | 468.666 ms | 0.00% |
|   IllCond_Soundness | cuBLAS_FP64_Unsound |      506 |   512 |        227 |       499 | -6.5727e-08 |    308x |  48.635 ms | 0.08% |  48.619 ms | 0.07% |
