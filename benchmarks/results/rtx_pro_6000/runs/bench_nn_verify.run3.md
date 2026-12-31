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
Run:  [1/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=GPUPoly_Scalar_FP64]
Pass: Cold: 618.071975ms GPU, 618.089761ms CPU, 15.45s total GPU, 15.45s total wall, 25x 
Run:  [2/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=GPUPoly_Scalar_FP64]
Pass: Cold: 834.316410ms GPU, 834.334999ms CPU, 15.02s total GPU, 15.02s total wall, 18x 
Run:  [3/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=GPUPoly_Scalar_FP64]
Pass: Cold: 50.184680ms GPU, 50.196426ms CPU, 15.01s total GPU, 15.03s total wall, 299x 
Run:  [4/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Exact_TC_uFP64_Intv]
Pass: Cold: 26.135741ms GPU, 26.147562ms CPU, 14.98s total GPU, 15.01s total wall, 573x 
Run:  [5/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Exact_TC_uFP64_Intv]
Pass: Cold: 43.185430ms GPU, 43.196067ms CPU, 14.99s total GPU, 15.01s total wall, 347x 
Run:  [6/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Exact_TC_uFP64_Intv]
Pass: Cold: 2.909219ms GPU, 2.921048ms CPU, 3.94s total GPU, 4.05s total wall, 1354x 
Run:  [7/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=Rump_cuBLAS_FP64]
Pass: Cold: 473.757297ms GPU, 473.772610ms CPU, 15.16s total GPU, 15.16s total wall, 32x 
Run:  [8/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=Rump_cuBLAS_FP64]
Pass: Cold: 539.984789ms GPU, 540.000665ms CPU, 15.12s total GPU, 15.12s total wall, 28x 
Run:  [9/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=Rump_cuBLAS_FP64]
Pass: Cold: 60.815184ms GPU, 60.826251ms CPU, 15.02s total GPU, 15.04s total wall, 247x 
Run:  [10/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_BaB2048 Method=cuBLAS_FP64_Unsound]
Pass: Cold: 317.188539ms GPU, 317.201842ms CPU, 15.23s total GPU, 15.23s total wall, 48x 
Run:  [11/12] bench_nn_verify [Device=0 Workload=MSCN_2048d_DeepPoly Method=cuBLAS_FP64_Unsound]
Pass: Cold: 363.910702ms GPU, 363.924157ms CPU, 15.28s total GPU, 15.29s total wall, 42x 
Run:  [12/12] bench_nn_verify [Device=0 Workload=IllCond_Soundness Method=cuBLAS_FP64_Unsound]
Pass: Cold: 38.771493ms GPU, 38.782493ms CPU, 15.00s total GPU, 15.04s total wall, 387x 
```

# Benchmark Results

## bench_nn_verify

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|      Workload       |       Method        | Verified | Total | FalseVerif | SoundViol |   MeanGap   | Samples |  CPU Time  | Noise |  GPU Time  | Noise |
|---------------------|---------------------|----------|-------|------------|-----------|-------------|---------|------------|-------|------------|-------|
|  MSCN_2048d_BaB2048 | GPUPoly_Scalar_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     25x | 618.090 ms | 0.00% | 618.072 ms | 0.00% |
| MSCN_2048d_DeepPoly | GPUPoly_Scalar_FP64 |        3 |     8 |          0 |         0 |     0.11819 |     18x | 834.335 ms | 0.01% | 834.316 ms | 0.01% |
|   IllCond_Soundness | GPUPoly_Scalar_FP64 |        0 |   512 |          0 |         0 |    0.010805 |    299x |  50.196 ms | 0.01% |  50.185 ms | 0.01% |
|  MSCN_2048d_BaB2048 | Exact_TC_uFP64_Intv |     2048 |  2048 |          0 |         0 |  0.00018941 |    573x |  26.148 ms | 0.57% |  26.136 ms | 0.57% |
| MSCN_2048d_DeepPoly | Exact_TC_uFP64_Intv |        3 |     8 |          0 |         0 |     0.11819 |    347x |  43.196 ms | 1.67% |  43.185 ms | 1.67% |
|   IllCond_Soundness | Exact_TC_uFP64_Intv |      512 |   512 |          0 |         0 |  5.5955e-15 |   1354x |   2.921 ms | 2.06% |   2.909 ms | 2.08% |
|  MSCN_2048d_BaB2048 |    Rump_cuBLAS_FP64 |     2048 |  2048 |          0 |         0 |   0.0001894 |     32x | 473.773 ms | 0.00% | 473.757 ms | 0.00% |
| MSCN_2048d_DeepPoly |    Rump_cuBLAS_FP64 |        3 |     8 |          0 |         0 |     0.11819 |     28x | 540.001 ms | 0.01% | 539.985 ms | 0.01% |
|   IllCond_Soundness |    Rump_cuBLAS_FP64 |        0 |   512 |          0 |         0 |      3.5608 |    247x |  60.826 ms | 0.01% |  60.815 ms | 0.01% |
|  MSCN_2048d_BaB2048 | cuBLAS_FP64_Unsound |     2048 |  2048 |          0 |         0 |   0.0001894 |     48x | 317.202 ms | 0.00% | 317.189 ms | 0.00% |
| MSCN_2048d_DeepPoly | cuBLAS_FP64_Unsound |        3 |     8 |          0 |         0 |     0.11819 |     42x | 363.924 ms | 0.01% | 363.911 ms | 0.01% |
|   IllCond_Soundness | cuBLAS_FP64_Unsound |      516 |   512 |        230 |       525 | -2.7175e-07 |    387x |  38.782 ms | 0.01% |  38.771 ms | 0.01% |
