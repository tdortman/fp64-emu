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
Run:  [1/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 307.109168ms GPU, 307.141669ms CPU, 15.05s total GPU, 15.05s total wall, 49x 
Pass: Batch: 307.076372ms GPU, 15.05s total GPU, 15.05s total wall, 49x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 256.652429ms GPU, 256.684331ms CPU, 15.14s total GPU, 15.15s total wall, 59x 
Pass: Batch: 256.911690ms GPU, 15.16s total GPU, 15.16s total wall, 59x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 257.180044ms GPU, 257.211763ms CPU, 15.17s total GPU, 15.18s total wall, 59x 
Pass: Batch: 257.411718ms GPU, 15.19s total GPU, 15.19s total wall, 59x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 157.039635ms GPU, 157.073023ms CPU, 15.08s total GPU, 15.09s total wall, 96x 
Pass: Batch: 156.865599ms GPU, 15.06s total GPU, 15.06s total wall, 96x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 1092.245300ms GPU, 1092.298688ms CPU, 15.29s total GPU, 15.29s total wall, 14x 
Pass: Batch: 1090.217861ms GPU, 15.26s total GPU, 15.26s total wall, 14x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 1040.392847ms GPU, 1040.445144ms CPU, 15.61s total GPU, 15.61s total wall, 15x 
Pass: Batch: 1040.473454ms GPU, 15.61s total GPU, 15.61s total wall, 15x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 215.001071ms GPU, 215.032185ms CPU, 15.05s total GPU, 15.06s total wall, 70x 
Pass: Batch: 215.090586ms GPU, 15.06s total GPU, 15.06s total wall, 70x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 56.079362ms GPU, 56.107580ms CPU, 14.97s total GPU, 15.00s total wall, 267x 
Pass: Batch: 56.133966ms GPU, 14.99s total GPU, 14.99s total wall, 267x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 55.425980ms GPU, 55.453320ms CPU, 15.02s total GPU, 15.05s total wall, 271x 
Pass: Batch: 55.327297ms GPU, 14.99s total GPU, 14.99s total wall, 271x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 786.910477ms GPU, 786.953983ms CPU, 15.74s total GPU, 15.74s total wall, 20x 
Pass: Batch: 786.702954ms GPU, 15.73s total GPU, 15.73s total wall, 20x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 496.665611ms GPU, 496.701178ms CPU, 15.40s total GPU, 15.40s total wall, 31x 
Pass: Batch: 496.648828ms GPU, 15.40s total GPU, 15.40s total wall, 31x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 523.330644ms GPU, 523.369492ms CPU, 15.18s total GPU, 15.18s total wall, 29x 
Pass: Batch: 523.306342ms GPU, 15.18s total GPU, 15.18s total wall, 29x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA GeForce RTX 4090

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|           Native_FP64 | 573440000 |     49x | 307.142 ms | 0.04% | 307.109 ms | 0.04% |   1.867G |     49x | 307.076 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|                 uFP64 | 573440000 |     59x | 256.684 ms | 0.06% | 256.652 ms | 0.06% |   2.234G |     59x | 256.912 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     59x | 257.212 ms | 0.10% | 257.180 ms | 0.10% |   2.230G |     59x | 257.412 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|        uFP64_DualPipe | 573440000 |     96x | 157.073 ms | 0.36% | 157.040 ms | 0.36% |   3.652G |     96x | 156.866 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|             SoftFloat | 573440000 |     14x |    1.092 s | 0.14% |    1.092 s | 0.14% | 525.010M |     14x |    1.090 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      SoftFloat_Inline | 573440000 |     15x |    1.040 s | 0.04% |    1.040 s | 0.04% | 551.176M |     15x |    1.040 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |     70x | 215.032 ms | 0.07% | 215.001 ms | 0.07% |   2.667G |     70x | 215.091 ms |  1359/16384 (8.29%) |      4040/16384 |    1.06e+02 |    4.55e-04 |        no |
|              DF64_48b | 573440000 |    267x |  56.108 ms | 1.44% |  56.079 ms | 1.44% |  10.226G |    267x |  56.134 ms | 2322/16384 (14.17%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      CCCL_fp32mp2_mid | 573440000 |    271x |  55.453 ms | 1.73% |  55.426 ms | 1.73% |  10.346G |    271x |  55.327 ms | 2355/16384 (14.37%) |      6104/16384 |    1.27e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     20x | 786.954 ms | 0.05% | 786.910 ms | 0.05% | 728.723M |     20x | 786.703 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|  CCCL_fp64emu_unp_mid | 573440000 |     31x | 496.701 ms | 0.05% | 496.666 ms | 0.05% |   1.155G |     31x | 496.649 ms |  1380/16384 (8.42%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
| CCCL_fp64emu_unp_high | 573440000 |     29x | 523.369 ms | 0.06% | 523.331 ms | 0.06% |   1.096G |     29x | 523.306 ms |  1367/16384 (8.34%) |      4042/16384 |    9.54e+01 |    4.60e-04 |        no |
