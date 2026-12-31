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
Run:  [1/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 496.487563ms GPU, 496.525168ms CPU, 15.39s total GPU, 15.39s total wall, 31x 
Pass: Batch: 496.608192ms GPU, 15.39s total GPU, 15.40s total wall, 31x
Run:  [2/12] bench_chaotic_ode [Device=0 Method=uFP64]
Pass: Cold: 256.951155ms GPU, 256.985412ms CPU, 15.16s total GPU, 15.17s total wall, 59x 
Pass: Batch: 257.102856ms GPU, 15.17s total GPU, 15.17s total wall, 59x
Run:  [3/12] bench_chaotic_ode [Device=0 Method=uFP64_fast]
Pass: Cold: 215.175673ms GPU, 215.209057ms CPU, 15.06s total GPU, 15.07s total wall, 70x 
Pass: Batch: 215.316726ms GPU, 15.07s total GPU, 15.07s total wall, 70x
Run:  [4/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_high]
Pass: Cold: 786.694962ms GPU, 786.742107ms CPU, 15.73s total GPU, 15.74s total wall, 20x 
Pass: Batch: 786.699725ms GPU, 15.73s total GPU, 15.73s total wall, 20x
Run:  [5/12] bench_chaotic_ode [Device=0 Method=Native_FP64]
Pass: Cold: 307.074985ms GPU, 307.106996ms CPU, 15.05s total GPU, 15.05s total wall, 49x 
Pass: Batch: 306.937788ms GPU, 15.04s total GPU, 15.04s total wall, 49x
Run:  [6/12] bench_chaotic_ode [Device=0 Method=CCCL_fp64emu_unp_high]
Pass: Cold: 522.911455ms GPU, 522.952663ms CPU, 15.16s total GPU, 15.17s total wall, 29x 
Pass: Batch: 523.178254ms GPU, 15.17s total GPU, 15.17s total wall, 29x
Run:  [7/12] bench_chaotic_ode [Device=0 Method=SoftFloat]
Pass: Cold: 1090.141619ms GPU, 1090.194836ms CPU, 15.26s total GPU, 15.26s total wall, 14x 
Pass: Batch: 1090.079616ms GPU, 15.26s total GPU, 15.26s total wall, 14x
Run:  [8/12] bench_chaotic_ode [Device=0 Method=CCCL_fp32mp2_mid]
Pass: Cold: 55.116217ms GPU, 55.143730ms CPU, 14.99s total GPU, 15.02s total wall, 272x 
Pass: Batch: 55.111383ms GPU, 14.99s total GPU, 14.99s total wall, 272x
Run:  [9/12] bench_chaotic_ode [Device=0 Method=uFP64_DualPipe]
Pass: Cold: 157.046525ms GPU, 157.080308ms CPU, 15.08s total GPU, 15.09s total wall, 96x 
Pass: Batch: 157.263298ms GPU, 15.10s total GPU, 15.10s total wall, 96x
Run:  [10/12] bench_chaotic_ode [Device=0 Method=uFP64_native]
Pass: Cold: 257.773853ms GPU, 257.809623ms CPU, 15.21s total GPU, 15.22s total wall, 59x 
Pass: Batch: 257.683670ms GPU, 15.20s total GPU, 15.20s total wall, 59x
Run:  [11/12] bench_chaotic_ode [Device=0 Method=DF64_48b]
Pass: Cold: 56.307359ms GPU, 56.333939ms CPU, 14.98s total GPU, 15.01s total wall, 266x 
Pass: Batch: 56.274624ms GPU, 14.97s total GPU, 14.97s total wall, 266x
Run:  [12/12] bench_chaotic_ode [Device=0 Method=SoftFloat_Inline]
Pass: Cold: 1041.458732ms GPU, 1041.520251ms CPU, 15.62s total GPU, 15.62s total wall, 15x 
Pass: Batch: 1040.184285ms GPU, 15.60s total GPU, 15.60s total wall, 15x
```

# Benchmark Results

## bench_chaotic_ode

### [0] NVIDIA GeForce RTX 4090

|        Method         | BodySteps | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |       Flipped       | Diverged (>0.1) | Max Pos Err | Max |dE/E0| | Bit-Exact |
|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------------|-----------------|-------------|-------------|-----------|
|  CCCL_fp64emu_unp_mid | 573440000 |     31x | 496.525 ms | 0.06% | 496.488 ms | 0.06% |   1.155G |     31x | 496.608 ms |  1380/16384 (8.42%) |      4041/16384 |    8.43e+01 |    4.55e-04 |        no |
|                 uFP64 | 573440000 |     59x | 256.985 ms | 0.08% | 256.951 ms | 0.08% |   2.232G |     59x | 257.103 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|            uFP64_fast | 573440000 |     70x | 215.209 ms | 0.11% | 215.176 ms | 0.11% |   2.665G |     70x | 215.317 ms |  1359/16384 (8.29%) |      4040/16384 |    1.06e+02 |    4.55e-04 |        no |
|     CCCL_fp64emu_high | 573440000 |     20x | 786.742 ms | 0.05% | 786.695 ms | 0.05% | 728.923M |     20x | 786.700 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|           Native_FP64 | 573440000 |     49x | 307.107 ms | 0.00% | 307.075 ms | 0.00% |   1.867G |     49x | 306.938 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
| CCCL_fp64emu_unp_high | 573440000 |     29x | 522.953 ms | 0.04% | 522.911 ms | 0.04% |   1.097G |     29x | 523.178 ms |  1367/16384 (8.34%) |      4042/16384 |    9.54e+01 |    4.60e-04 |        no |
|             SoftFloat | 573440000 |     14x |    1.090 s | 0.01% |    1.090 s | 0.01% | 526.023M |     14x |    1.090 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|      CCCL_fp32mp2_mid | 573440000 |    272x |  55.144 ms | 1.56% |  55.116 ms | 1.56% |  10.404G |    272x |  55.111 ms | 2355/16384 (14.37%) |      6104/16384 |    1.27e+02 |    4.55e-04 |        no |
|        uFP64_DualPipe | 573440000 |     96x | 157.080 ms | 0.26% | 157.047 ms | 0.26% |   3.651G |     96x | 157.263 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|          uFP64_native | 573440000 |     59x | 257.810 ms | 0.15% | 257.774 ms | 0.15% |   2.225G |     59x | 257.684 ms |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
|              DF64_48b | 573440000 |    266x |  56.334 ms | 1.44% |  56.307 ms | 1.44% |  10.184G |    266x |  56.275 ms | 2322/16384 (14.17%) |      6112/16384 |    1.03e+02 |    4.55e-04 |        no |
|      SoftFloat_Inline | 573440000 |     15x |    1.042 s | 0.14% |    1.041 s | 0.14% | 550.612M |     15x |    1.040 s |     0/16384 (0.00%) |         0/16384 |    0.00e+00 |    4.55e-04 |       yes |
