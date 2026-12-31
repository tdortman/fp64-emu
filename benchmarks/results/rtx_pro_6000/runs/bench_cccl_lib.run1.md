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
Pass: Cold: 0.731587ms GPU, 0.746303ms CPU, 0.22s total GPU, 0.25s total wall, 300x 
Pass: Batch: 0.728021ms GPU, 0.52s total GPU, 0.52s total wall, 715x
Run:  [2/20] bench_cccl_lib_ops [Device=0 Op=mul]
Pass: Cold: 0.756294ms GPU, 0.770962ms CPU, 0.23s total GPU, 0.26s total wall, 302x 
Pass: Batch: 0.753665ms GPU, 0.52s total GPU, 0.52s total wall, 691x
Run:  [3/20] bench_cccl_lib_ops [Device=0 Op=fma]
Pass: Cold: 1.667946ms GPU, 1.682585ms CPU, 0.64s total GPU, 0.68s total wall, 382x 
Pass: Batch: 1.665625ms GPU, 0.64s total GPU, 0.64s total wall, 382x
Run:  [4/20] bench_cccl_lib_ops [Device=0 Op=div]
Pass: Cold: 0.373805ms GPU, 0.388409ms CPU, 0.15s total GPU, 0.19s total wall, 388x 
Pass: Batch: 0.370800ms GPU, 0.52s total GPU, 0.52s total wall, 1397x
Run:  [5/20] bench_cccl_lib_ops [Device=0 Op=sqrt]
Pass: Cold: 0.344970ms GPU, 0.359637ms CPU, 0.13s total GPU, 0.17s total wall, 368x 
Pass: Batch: 0.342153ms GPU, 0.52s total GPU, 0.52s total wall, 1515x
Run:  [6/20] bench_cccl_lib_ops [Device=0 Op=rsqrt]
Pass: Cold: 0.717806ms GPU, 0.732436ms CPU, 0.22s total GPU, 0.25s total wall, 302x 
Pass: Batch: 0.714788ms GPU, 0.52s total GPU, 0.52s total wall, 731x
Run:  [7/20] bench_cccl_lib_minimd [Device=0 Workload=LJ_32k]
Pass: Cold: 35.260604ms GPU, 35.834712ms CPU, 14.74s total GPU, 15.02s total wall, 418x 
Run:  [8/20] bench_cccl_lib_minimd [Device=0 Workload=EAM_32k]
Pass: Cold: 61.954323ms GPU, 62.674901ms CPU, 14.81s total GPU, 15.00s total wall, 239x 
Run:  [9/20] bench_cccl_lib_npb_ep [Device=0 Class=B]
Pass: Cold: 131.779950ms GPU, 131.795095ms CPU, 15.02s total GPU, 15.03s total wall, 114x 
Pass: Batch: 131.784767ms GPU, 15.02s total GPU, 15.02s total wall, 114x
Run:  [10/20] bench_cccl_lib_chaotic_ode [Device=0]
Pass: Cold: 750.361337ms GPU, 750.379135ms CPU, 15.01s total GPU, 15.01s total wall, 20x 
Pass: Batch: 750.519763ms GPU, 15.01s total GPU, 15.01s total wall, 20x
Run:  [11/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=16384]
Pass: Cold: 137.660707ms GPU, 137.676669ms CPU, 15.01s total GPU, 15.02s total wall, 109x 
Pass: Batch: 137.669738ms GPU, 15.01s total GPU, 15.01s total wall, 109x
Run:  [12/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=16384]
Pass: Cold: 51.645154ms GPU, 51.660389ms CPU, 14.98s total GPU, 15.01s total wall, 290x 
Pass: Batch: 51.643472ms GPU, 14.98s total GPU, 14.98s total wall, 290x
Run:  [13/20] bench_cccl_lib_stiff_ode [Device=0 Problem=E5 Cells=65536]
Pass: Cold: 326.470031ms GPU, 326.486443ms CPU, 15.02s total GPU, 15.02s total wall, 46x 
Pass: Batch: 327.158023ms GPU, 15.05s total GPU, 15.05s total wall, 46x
Run:  [14/20] bench_cccl_lib_stiff_ode [Device=0 Problem=Robertson Cells=65536]
Pass: Cold: 75.874322ms GPU, 75.889638ms CPU, 15.02s total GPU, 15.04s total wall, 198x 
Pass: Batch: 75.863794ms GPU, 15.02s total GPU, 15.02s total wall, 198x
Run:  [15/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=inline]
Pass: Cold: 1.135421ms GPU, 1.149926ms CPU, 0.30s total GPU, 0.32s total wall, 260x 
Pass: Batch: 1.129344ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [16/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=inline]
Pass: Cold: 1.137042ms GPU, 1.151519ms CPU, 0.16s total GPU, 0.17s total wall, 142x 
Pass: Batch: 1.130009ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [17/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline]
Pass: Cold: 1.210932ms GPU, 1.225338ms CPU, 0.18s total GPU, 0.19s total wall, 146x 
Pass: Batch: 1.203898ms GPU, 0.52s total GPU, 0.52s total wall, 434x
Run:  [18/20] bench_cccl_lib_orient2d [Device=0 Input=Random TwoSum=call]
Pass: Cold: 1.449533ms GPU, 1.464163ms CPU, 0.63s total GPU, 0.67s total wall, 436x 
Pass: Batch: 1.431193ms GPU, 0.62s total GPU, 0.62s total wall, 436x
Run:  [19/20] bench_cccl_lib_orient2d [Device=0 Input=NearCollinear TwoSum=call]
Pass: Cold: 1.449444ms GPU, 1.464052ms CPU, 0.82s total GPU, 0.87s total wall, 566x 
Pass: Batch: 1.430904ms GPU, 0.81s total GPU, 0.81s total wall, 566x
Run:  [20/20] bench_cccl_lib_orient2d [Device=0 Input=WideNearCollinear TwoSum=call]
Pass: Cold: 1.453744ms GPU, 1.468288ms CPU, 0.47s total GPU, 0.50s total wall, 324x 
Pass: Batch: 1.435164ms GPU, 0.52s total GPU, 0.52s total wall, 364x
```

# Benchmark Results

## bench_cccl_lib_ops

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Op   |    Ops    | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|-------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|
|   add | 293601280 |    300x | 746.303 us | 0.59% | 731.587 us | 0.24% | 401.321G |    715x | 728.021 us |
|   mul | 293601280 |    302x | 770.962 us | 0.16% | 756.294 us | 0.12% | 388.211G |    691x | 753.665 us |
|   fma | 293601280 |    382x |   1.683 ms | 0.07% |   1.668 ms | 0.06% | 176.026G |    382x |   1.666 ms |
|   div |  73400320 |    388x | 388.409 us | 0.33% | 373.805 us | 0.28% | 196.360G |   1397x | 370.800 us |
|  sqrt |  73400320 |    368x | 359.637 us | 0.36% | 344.970 us | 0.30% | 212.773G |   1515x | 342.153 us |
| rsqrt |  73400320 |    302x | 732.436 us | 0.17% | 717.806 us | 0.14% | 102.256G |    731x | 714.788 us |

## bench_cccl_lib_minimd

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Workload | Samples | CPU Time  | Noise | GPU Time  | Noise | Exact Atoms | Bit-Exact |
|----------|---------|-----------|-------|-----------|-------|-------------|-----------|
|   LJ_32k |    418x | 35.835 ms | 0.13% | 35.261 ms | 0.13% | 32000/32000 |       yes |
|  EAM_32k |    239x | 62.675 ms | 0.06% | 61.954 ms | 0.06% | 32000/32000 |       yes |

## bench_cccl_lib_npb_ep

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Class |  Randoms   | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Elem/s  | Samples | Batch GPU  | Bit-Exact |
|-------|------------|---------|------------|-------|------------|-------|---------|---------|------------|-----------|
|     B | 2147483648 |    114x | 131.795 ms | 0.01% | 131.780 ms | 0.01% | 16.296G |    114x | 131.785 ms |       yes |

## bench_cccl_lib_chaotic_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  | Bit-Exact |
|---------|------------|-------|------------|-------|---------|------------|-----------|
|     20x | 750.379 ms | 0.00% | 750.361 ms | 0.00% |     20x | 750.520 ms |       yes |

## bench_cccl_lib_stiff_ode

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|  Problem  | Cells | Samples |  CPU Time  | Noise |  GPU Time  | Noise | Samples | Batch GPU  |  Converged  | Bit-Exact |
|-----------|-------|---------|------------|-------|------------|-------|---------|------------|-------------|-----------|
|        E5 | 16384 |    109x | 137.677 ms | 0.01% | 137.661 ms | 0.01% |    109x | 137.670 ms | 16384/16384 |       yes |
| Robertson | 16384 |    290x |  51.660 ms | 0.02% |  51.645 ms | 0.02% |    290x |  51.643 ms | 16384/16384 |       yes |
|        E5 | 65536 |     46x | 326.486 ms | 1.14% | 326.470 ms | 1.14% |     46x | 327.158 ms | 65536/65536 |       yes |
| Robertson | 65536 |    198x |  75.890 ms | 0.02% |  75.874 ms | 0.02% |    198x |  75.864 ms | 65536/65536 |       yes |

## bench_cccl_lib_orient2d

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|       Input       | TwoSum | Triangles | Samples | CPU Time | Noise | GPU Time | Noise |  Elem/s  | Samples | Batch GPU | Wrong Signs | Verdict |
|-------------------|--------|-----------|---------|----------|-------|----------|-------|----------|---------|-----------|-------------|---------|
|            Random | inline |   1048576 |    260x | 1.150 ms | 0.14% | 1.135 ms | 0.12% | 923.513M |    463x |  1.129 ms |           0 |    PASS |
|     NearCollinear | inline |   1048576 |    142x | 1.152 ms | 0.14% | 1.137 ms | 0.12% | 922.196M |    463x |  1.130 ms |        2954 |    FAIL |
| WideNearCollinear | inline |   1048576 |    146x | 1.225 ms | 0.15% | 1.211 ms | 0.15% | 865.925M |    434x |  1.204 ms |           0 |    PASS |
|            Random |   call |   1048576 |    436x | 1.464 ms | 0.32% | 1.450 ms | 0.32% | 723.389M |    436x |  1.431 ms |           0 |    PASS |
|     NearCollinear |   call |   1048576 |    566x | 1.464 ms | 0.33% | 1.449 ms | 0.32% | 723.433M |    566x |  1.431 ms |        2954 |    FAIL |
| WideNearCollinear |   call |   1048576 |    324x | 1.468 ms | 0.30% | 1.454 ms | 0.30% | 721.293M |    364x |  1.435 ms |           0 |    PASS |
