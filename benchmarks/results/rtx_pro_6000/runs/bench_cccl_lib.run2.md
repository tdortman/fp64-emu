# Devices

## [0] `NVIDIA RTX PRO 6000 Blackwell Server Edition`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 188
* SM Default Clock Rate: 2430 MHz
* Global Memory: 96751 MiB Free / 97311 MiB Total
* Global Memory Bus Peak: 1597 GB/sec (512-bit DDR @12481MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 131072 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/20] bench_cccl_lib_ops [Device=0 Op=add]
Pass: Cold: 0.731393ms GPU, 0.745964ms CPU, 0.22s total GPU, 0.25s total wall, 302x 
Pass: Batch: 0.728070ms GPU, 0.52s total GPU, 0.52s total wall, 716x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 0.756263ms GPU, 0.770891ms CPU, 0.29s total GPU, 0.33s total wall, 382x 
Pass: Batch: 0.753652ms GPU, 0.52s total GPU, 0.52s total wall, 691x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 1.667872ms GPU, 1.682478ms CPU, 1.17s total GPU, 1.25s total wall, 704x 
Pass: Batch: 1.665126ms GPU, 1.17s total GPU, 1.17s total wall, 704x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.373670ms GPU, 0.388440ms CPU, 0.11s total GPU, 0.14s total wall, 302x 
Pass: Batch: 0.370802ms GPU, 0.52s total GPU, 0.52s total wall, 1398x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.344910ms GPU, 0.359654ms CPU, 0.10s total GPU, 0.13s total wall, 300x 
Pass: Batch: 0.342156ms GPU, 0.52s total GPU, 0.52s total wall, 1509x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.717671ms GPU, 0.732306ms CPU, 0.22s total GPU, 0.25s total wall, 310x 
Pass: Batch: 0.714801ms GPU, 0.52s total GPU, 0.52s total wall, 731x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 35.258508ms GPU, 35.839329ms CPU, 14.74s total GPU, 15.02s total wall, 418x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 61.897830ms GPU, 62.629110ms CPU, 14.86s total GPU, 15.05s total wall, 240x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 131.779818ms GPU, 131.795951ms CPU, 15.02s total GPU, 15.03s total wall, 114x 
Pass: Batch: 131.779757ms GPU, 15.02s total GPU, 15.02s total wall, 114x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 750.357654ms GPU, 750.376088ms CPU, 15.01s total GPU, 15.01s total wall, 20x 
Pass: Batch: 750.622205ms GPU, 15.01s total GPU, 15.01s total wall, 20x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 137.664475ms GPU, 137.680795ms CPU, 15.01s total GPU, 15.02s total wall, 109x 
Pass: Batch: 137.660075ms GPU, 15.00s total GPU, 15.01s total wall, 109x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 51.645516ms GPU, 51.660631ms CPU, 14.98s total GPU, 15.01s total wall, 290x 
Pass: Batch: 51.643636ms GPU, 14.98s total GPU, 14.98s total wall, 290x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 326.011593ms GPU, 326.028209ms CPU, 15.00s total GPU, 15.00s total wall, 46x 
Pass: Batch: 327.218617ms GPU, 15.05s total GPU, 15.05s total wall, 46x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 75.867038ms GPU, 75.882569ms CPU, 15.02s total GPU, 15.04s total wall, 198x 
Pass: Batch: 75.858273ms GPU, 15.02s total GPU, 15.02s total wall, 198x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.135438ms GPU, 1.150097ms CPU, 0.38s total GPU, 0.41s total wall, 334x 
Pass: Batch: 1.129326ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.136546ms GPU, 1.151093ms CPU, 0.35s total GPU, 0.37s total wall, 306x 
Pass: Batch: 1.130009ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.210872ms GPU, 1.225423ms CPU, 0.16s total GPU, 0.17s total wall, 134x 
Pass: Batch: 1.203898ms GPU, 0.52s total GPU, 0.52s total wall, 434x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 1.449343ms GPU, 1.464107ms CPU, 0.47s total GPU, 0.50s total wall, 324x 
Pass: Batch: 1.431312ms GPU, 0.53s total GPU, 0.53s total wall, 367x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 1.449653ms GPU, 1.464407ms CPU, 0.46s total GPU, 0.49s total wall, 318x 
Pass: Batch: 1.432054ms GPU, 0.53s total GPU, 0.53s total wall, 367x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 1.453771ms GPU, 1.468410ms CPU, 0.50s total GPU, 0.53s total wall, 342x 
Pass: Batch: 1.435440ms GPU, 0.52s total GPU, 0.52s total wall, 365x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    302x | 745.964 us | 0.25% | 731.393 us | 0.22% | 401.428G |    716x | 728.070 us |
|   mul | 293601280 |    382x | 770.891 us | 0.15% | 756.263 us | 0.13% | 388.226G |    691x | 753.652 us |
|   fma | 293601280 |    704x |   1.682 ms | 0.07% |   1.668 ms | 0.06% | 176.033G |    704x |   1.665 ms |
|   div |  73400320 |    302x | 388.440 us | 0.35% | 373.670 us | 0.27% | 196.431G |   1398x | 370.802 us |
|  sqrt |  73400320 |    300x | 359.654 us | 0.39% | 344.910 us | 0.29% | 212.810G |   1509x | 342.156 us |
| rsqrt |  73400320 |    310x | 732.306 us | 0.17% | 717.671 us | 0.14% | 102.276G |    731x | 714.801 us |

## bench_cccl_lib_minimd

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    418x | 35.839 ms | 0.13% | 35.259 ms | 0.14% | 32000/32000 |       yes |
|  EAM_32k |    240x | 62.629 ms | 0.06% | 61.898 ms | 0.06% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |    114x | 131.796 ms | 0.01% | 131.780 ms | 0.01% | 16.296G |    114x | 131.780 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     20x | 750.376 ms | 0.00% | 750.358 ms | 0.00% |     20x | 750.622 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    109x | 137.681 ms | 0.01% | 137.664 ms | 0.01% |    109x | 137.660 ms | 16384/16384 |       yes |
| Robertson | 16384 |    290x |  51.661 ms | 0.02% |  51.646 ms | 0.02% |    290x |  51.644 ms | 16384/16384 |       yes |
|        E5 | 65536 |     46x | 326.028 ms | 1.59% | 326.012 ms | 1.59% |     46x | 327.219 ms | 65536/65536 |       yes |
| Robertson | 65536 |    198x |  75.883 ms | 0.02% |  75.867 ms | 0.02% |    198x |  75.858 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    334x | 1.150 ms | 0.12% | 1.135 ms | 0.10% | 923.499M |    463x |  1.129 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    306x | 1.151 ms | 0.10% | 1.137 ms | 0.08% | 922.599M |    463x |  1.130 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    134x | 1.225 ms | 0.12% | 1.211 ms | 0.12% | 865.967M |    434x |  1.204 ms |           0 |    PASS |
|            Random |   call |   1048576 |    324x | 1.464 ms | 0.36% | 1.449 ms | 0.36% | 723.484M |    367x |  1.431 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    318x | 1.464 ms | 0.32% | 1.450 ms | 0.32% | 723.329M |    367x |  1.432 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    342x | 1.468 ms | 0.31% | 1.454 ms | 0.31% | 721.280M |    365x |  1.435 ms |           0 |    PASS |
