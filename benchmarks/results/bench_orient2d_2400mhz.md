# Devices

## [0] `NVIDIA GeForce RTX 5070 Ti`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 70
* SM Default Clock Rate: 2452 MHz
* Global Memory: 15592 MiB Free / 15901 MiB Total
* Global Memory Bus Peak: 896 GB/sec (256-bit DDR @14001MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 49152 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/44] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.655172ms GPU, 1.673046ms CPU, 0.59s total GPU, 0.61s total wall, 354x 
Pass: Batch: 1.652201ms GPU, 0.58s total GPU, 0.58s total wall, 354x
Run:  [2/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.655283ms GPU, 1.675364ms CPU, 0.52s total GPU, 0.54s total wall, 312x 
Pass: Batch: 1.652167ms GPU, 0.52s total GPU, 0.52s total wall, 317x
Run:  [3/44] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 1.682421ms GPU, 1.701036ms CPU, 0.64s total GPU, 0.67s total wall, 380x 
Pass: Batch: 1.678145ms GPU, 0.64s total GPU, 0.64s total wall, 380x
Run:  [4/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 1.682359ms GPU, 1.700934ms CPU, 0.59s total GPU, 0.62s total wall, 352x 
Pass: Batch: 1.678086ms GPU, 0.59s total GPU, 0.59s total wall, 352x
Run:  [5/44] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 2.894596ms GPU, 2.912597ms CPU, 0.89s total GPU, 0.91s total wall, 308x 
Pass: Batch: 2.720638ms GPU, 0.84s total GPU, 0.84s total wall, 308x
Run:  [6/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 2.893441ms GPU, 2.911476ms CPU, 0.90s total GPU, 0.92s total wall, 310x 
Pass: Batch: 2.719648ms GPU, 0.84s total GPU, 0.84s total wall, 310x
Run:  [7/44] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 1.424276ms GPU, 1.443956ms CPU, 0.43s total GPU, 0.45s total wall, 300x 
Pass: Batch: 1.415536ms GPU, 0.52s total GPU, 0.52s total wall, 367x
Run:  [8/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 1.420362ms GPU, 1.437475ms CPU, 0.43s total GPU, 0.45s total wall, 302x 
Pass: Batch: 1.411930ms GPU, 0.52s total GPU, 0.52s total wall, 369x
Run:  [9/44] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 1.235635ms GPU, 1.253999ms CPU, 0.65s total GPU, 0.69s total wall, 530x 
Pass: Batch: 1.228842ms GPU, 0.65s total GPU, 0.65s total wall, 530x
Run:  [10/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 1.231963ms GPU, 1.249481ms CPU, 0.50s total GPU, 0.52s total wall, 404x 
Pass: Batch: 1.224904ms GPU, 1.46s total GPU, 1.46s total wall, 1188x
Run:  [11/44] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 1.296056ms GPU, 1.315898ms CPU, 0.39s total GPU, 0.41s total wall, 300x 
Pass: Batch: 1.286023ms GPU, 0.52s total GPU, 0.52s total wall, 405x
Run:  [12/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 1.292456ms GPU, 1.309741ms CPU, 0.43s total GPU, 0.45s total wall, 330x 
Pass: Batch: 1.282330ms GPU, 0.52s total GPU, 0.52s total wall, 406x
Run:  [13/44] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.447331ms GPU, 0.469073ms CPU, 0.10s total GPU, 0.12s total wall, 222x 
Pass: Batch: 0.444013ms GPU, 0.51s total GPU, 0.51s total wall, 1156x
Run:  [14/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.447331ms GPU, 0.464590ms CPU, 0.14s total GPU, 0.16s total wall, 304x 
Pass: Batch: 0.443920ms GPU, 0.51s total GPU, 0.51s total wall, 1153x
Run:  [15/44] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.819562ms GPU, 0.836505ms CPU, 0.25s total GPU, 0.27s total wall, 306x 
Pass: Batch: 0.811771ms GPU, 0.52s total GPU, 0.52s total wall, 643x
Run:  [16/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.819530ms GPU, 0.838902ms CPU, 0.35s total GPU, 0.38s total wall, 424x 
Pass: Batch: 0.811676ms GPU, 0.52s total GPU, 0.52s total wall, 644x
Run:  [17/44] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.116785ms GPU, 1.136991ms CPU, 0.38s total GPU, 0.41s total wall, 344x 
Pass: Batch: 1.127766ms GPU, 0.52s total GPU, 0.52s total wall, 464x
Run:  [18/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.116941ms GPU, 1.138275ms CPU, 0.40s total GPU, 0.43s total wall, 362x 
Pass: Batch: 1.129986ms GPU, 0.52s total GPU, 0.52s total wall, 462x
Run:  [19/44] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 1.186901ms GPU, 1.207038ms CPU, 0.38s total GPU, 0.40s total wall, 316x 
Pass: Batch: 1.180939ms GPU, 0.52s total GPU, 0.52s total wall, 441x
Run:  [20/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 1.186966ms GPU, 1.208928ms CPU, 0.37s total GPU, 0.40s total wall, 314x 
Pass: Batch: 1.180977ms GPU, 0.52s total GPU, 0.52s total wall, 440x
Run:  [21/44] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.260534ms GPU, 0.278667ms CPU, 0.08s total GPU, 0.10s total wall, 304x 
Pass: Batch: 0.256025ms GPU, 1.49s total GPU, 1.49s total wall, 5823x
Run:  [22/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.260578ms GPU, 0.277086ms CPU, 0.08s total GPU, 0.10s total wall, 310x 
Pass: Batch: 0.256154ms GPU, 0.51s total GPU, 0.51s total wall, 1976x
Run:  [23/44] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.817730ms GPU, 0.834585ms CPU, 0.25s total GPU, 0.27s total wall, 308x 
Pass: Batch: 0.810062ms GPU, 0.52s total GPU, 0.52s total wall, 645x
Run:  [24/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.817782ms GPU, 0.834441ms CPU, 0.25s total GPU, 0.27s total wall, 302x 
Pass: Batch: 0.810029ms GPU, 0.52s total GPU, 0.52s total wall, 644x
Run:  [25/44] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.457393ms GPU, 0.476350ms CPU, 0.14s total GPU, 0.16s total wall, 312x 
Pass: Batch: 0.453292ms GPU, 0.52s total GPU, 0.52s total wall, 1141x
Run:  [26/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.457382ms GPU, 0.476023ms CPU, 0.17s total GPU, 0.20s total wall, 376x 
Pass: Batch: 0.453269ms GPU, 0.51s total GPU, 0.51s total wall, 1135x
Run:  [27/44] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.820159ms GPU, 0.837420ms CPU, 0.28s total GPU, 0.31s total wall, 346x 
Pass: Batch: 0.812334ms GPU, 0.52s total GPU, 0.52s total wall, 641x
Run:  [28/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.820366ms GPU, 0.842183ms CPU, 0.52s total GPU, 0.57s total wall, 634x 
Pass: Batch: 0.812452ms GPU, 0.52s total GPU, 0.52s total wall, 642x
Run:  [29/44] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 1.375232ms GPU, 1.395474ms CPU, 0.35s total GPU, 0.37s total wall, 256x 
Pass: Batch: 1.337400ms GPU, 0.52s total GPU, 0.52s total wall, 387x
Run:  [30/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 1.375093ms GPU, 1.393025ms CPU, 0.28s total GPU, 0.30s total wall, 206x 
Pass: Batch: 1.338462ms GPU, 0.52s total GPU, 0.52s total wall, 391x
Run:  [31/44] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 1.403698ms GPU, 1.429464ms CPU, 0.61s total GPU, 0.65s total wall, 438x 
Pass: Batch: 1.394854ms GPU, 0.61s total GPU, 0.61s total wall, 438x
Run:  [32/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 1.403506ms GPU, 1.420331ms CPU, 0.48s total GPU, 0.50s total wall, 340x 
Pass: Batch: 1.394754ms GPU, 0.52s total GPU, 0.52s total wall, 374x
Run:  [33/44] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 2.524298ms GPU, 2.545256ms CPU, 1.28s total GPU, 1.31s total wall, 506x 
Pass: Batch: 2.486869ms GPU, 1.26s total GPU, 1.26s total wall, 506x
Run:  [34/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 2.530654ms GPU, 2.548521ms CPU, 1.15s total GPU, 1.18s total wall, 456x 
Pass: Batch: 2.495578ms GPU, 1.14s total GPU, 1.14s total wall, 456x
Run:  [35/44] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 2.611081ms GPU, 2.632606ms CPU, 0.98s total GPU, 1.00s total wall, 374x 
Pass: Batch: 2.606299ms GPU, 0.97s total GPU, 0.97s total wall, 374x
Run:  [36/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 2.613731ms GPU, 2.636642ms CPU, 0.82s total GPU, 0.84s total wall, 312x 
Pass: Batch: 2.609014ms GPU, 0.81s total GPU, 0.81s total wall, 312x
Run:  [37/44] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.169184ms GPU, 1.186842ms CPU, 0.35s total GPU, 0.37s total wall, 302x 
Pass: Batch: 1.151139ms GPU, 0.52s total GPU, 0.52s total wall, 452x
Run:  [38/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.169209ms GPU, 1.187861ms CPU, 0.48s total GPU, 0.50s total wall, 408x 
Pass: Batch: 1.151085ms GPU, 0.52s total GPU, 0.52s total wall, 453x
Run:  [39/44] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.732264ms GPU, 1.751100ms CPU, 0.55s total GPU, 0.57s total wall, 318x 
Pass: Batch: 1.719847ms GPU, 0.55s total GPU, 0.55s total wall, 318x
Run:  [40/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.731843ms GPU, 1.750848ms CPU, 0.60s total GPU, 0.63s total wall, 348x 
Pass: Batch: 1.719296ms GPU, 0.60s total GPU, 0.60s total wall, 348x
Run:  [41/44] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.606790ms GPU, 1.624362ms CPU, 0.57s total GPU, 0.59s total wall, 352x 
Pass: Batch: 1.574647ms GPU, 0.55s total GPU, 0.55s total wall, 352x
Run:  [42/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.606848ms GPU, 1.628215ms CPU, 0.50s total GPU, 0.52s total wall, 310x 
Pass: Batch: 1.574409ms GPU, 0.52s total GPU, 0.52s total wall, 332x
Run:  [43/44] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.764245ms GPU, 1.788346ms CPU, 0.54s total GPU, 0.57s total wall, 308x 
Pass: Batch: 1.752147ms GPU, 0.54s total GPU, 0.54s total wall, 308x
Run:  [44/44] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 1.764252ms GPU, 1.783312ms CPU, 0.72s total GPU, 0.75s total wall, 410x 
Pass: Batch: 1.752391ms GPU, 0.72s total GPU, 0.72s total wall, 410x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 5070 Ti

|     Input     | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|---------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|        Random | inline |           Native_FP64 |   1048576 |    354x |   1.673 ms | 0.18% |   1.655 ms | 0.10% | 633.515M |    354x |   1.652 ms |           0 |    PASS |
| NearCollinear | inline |           Native_FP64 |   1048576 |    312x |   1.675 ms | 0.55% |   1.655 ms | 0.09% | 633.472M |    317x |   1.652 ms |           0 |    PASS |
|        Random |   call |           Native_FP64 |   1048576 |    380x |   1.701 ms | 0.21% |   1.682 ms | 0.11% | 623.254M |    380x |   1.678 ms |           0 |    PASS |
| NearCollinear |   call |           Native_FP64 |   1048576 |    352x |   1.701 ms | 0.24% |   1.682 ms | 0.11% | 623.277M |    352x |   1.678 ms |           0 |    PASS |
|        Random | inline |                 uFP64 |   1048576 |    308x |   2.913 ms | 0.10% |   2.895 ms | 0.07% | 362.253M |    308x |   2.721 ms |           0 |    PASS |
| NearCollinear | inline |                 uFP64 |   1048576 |    310x |   2.911 ms | 0.11% |   2.893 ms | 0.08% | 362.398M |    310x |   2.720 ms |           0 |    PASS |
|        Random |   call |                 uFP64 |   1048576 |    300x |   1.444 ms | 0.38% |   1.424 ms | 0.13% | 736.217M |    367x |   1.416 ms |           0 |    PASS |
| NearCollinear |   call |                 uFP64 |   1048576 |    302x |   1.437 ms | 0.24% |   1.420 ms | 0.13% | 738.245M |    369x |   1.412 ms |           0 |    PASS |
|        Random | inline |            uFP64_fast |   1048576 |    530x |   1.254 ms | 0.84% |   1.236 ms | 0.16% | 848.613M |    530x |   1.229 ms |           0 |    PASS |
| NearCollinear | inline |            uFP64_fast |   1048576 |    404x |   1.249 ms | 0.21% |   1.232 ms | 0.16% | 851.142M |   1188x |   1.225 ms |           0 |    PASS |
|        Random |   call |            uFP64_fast |   1048576 |    300x |   1.316 ms | 1.32% |   1.296 ms | 0.13% | 809.051M |    405x |   1.286 ms |           0 |    PASS |
| NearCollinear |   call |            uFP64_fast |   1048576 |    330x |   1.310 ms | 0.18% |   1.292 ms | 0.12% | 811.305M |    406x |   1.282 ms |           0 |    PASS |
|        Random | inline |              DF64_48b |   1048576 |    222x | 469.073 us | 5.41% | 447.331 us | 0.29% |   2.344G |   1156x | 444.013 us |           0 |    PASS |
| NearCollinear | inline |              DF64_48b |   1048576 |    304x | 464.590 us | 0.71% | 447.331 us | 0.33% |   2.344G |   1153x | 443.920 us |      581475 |    FAIL |
|        Random |   call |              DF64_48b |   1048576 |    306x | 836.505 us | 0.32% | 819.562 us | 0.24% |   1.279G |    643x | 811.771 us |           0 |    PASS |
| NearCollinear |   call |              DF64_48b |   1048576 |    424x | 838.902 us | 0.82% | 819.530 us | 0.24% |   1.279G |    644x | 811.676 us |      581475 |    FAIL |
|        Random | inline |              TF72_72b |   1048576 |    344x |   1.137 ms | 1.31% |   1.117 ms | 1.05% | 938.924M |    464x |   1.128 ms |           0 |    PASS |
| NearCollinear | inline |              TF72_72b |   1048576 |    362x |   1.138 ms | 1.72% |   1.117 ms | 1.09% | 938.793M |    462x |   1.130 ms |       99926 |    FAIL |
|        Random |   call |              TF72_72b |   1048576 |    316x |   1.207 ms | 2.17% |   1.187 ms | 0.25% | 883.457M |    441x |   1.181 ms |           0 |    PASS |
| NearCollinear |   call |              TF72_72b |   1048576 |    314x |   1.209 ms | 1.84% |   1.187 ms | 0.26% | 883.408M |    440x |   1.181 ms |       99926 |    FAIL |
|        Random | inline |      CCCL_fp32mp2_mid |   1048576 |    304x | 278.667 us | 2.56% | 260.534 us | 0.39% |   4.025G |   5823x | 256.025 us |           0 |    PASS |
| NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    310x | 277.086 us | 0.87% | 260.578 us | 0.41% |   4.024G |   1976x | 256.154 us |      634731 |    FAIL |
|        Random |   call |      CCCL_fp32mp2_mid |   1048576 |    308x | 834.585 us | 0.31% | 817.730 us | 0.21% |   1.282G |    645x | 810.062 us |           0 |    PASS |
| NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    302x | 834.441 us | 0.33% | 817.782 us | 0.22% |   1.282G |    644x | 810.029 us |      634731 |    FAIL |
|        Random | inline |     CCCL_fp32mp2_high |   1048576 |    312x | 476.350 us | 1.06% | 457.393 us | 0.30% |   2.293G |   1141x | 453.292 us |           0 |    PASS |
| NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    376x | 476.023 us | 0.88% | 457.382 us | 0.29% |   2.293G |   1135x | 453.269 us |      638205 |    FAIL |
|        Random |   call |     CCCL_fp32mp2_high |   1048576 |    346x | 837.420 us | 0.35% | 820.159 us | 0.25% |   1.279G |    641x | 812.334 us |           0 |    PASS |
| NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    634x | 842.183 us | 2.62% | 820.366 us | 0.27% |   1.278G |    642x | 812.452 us |      638205 |    FAIL |
|        Random | inline |      CCCL_fp64emu_mid |   1048576 |    256x |   1.395 ms | 0.62% |   1.375 ms | 0.11% | 762.472M |    387x |   1.337 ms |           0 |    PASS |
| NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    206x |   1.393 ms | 0.24% |   1.375 ms | 0.10% | 762.549M |    391x |   1.338 ms |         408 |    FAIL |
|        Random |   call |      CCCL_fp64emu_mid |   1048576 |    438x |   1.429 ms | 2.92% |   1.404 ms | 0.16% | 747.010M |    438x |   1.395 ms |           0 |    PASS |
| NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    340x |   1.420 ms | 0.21% |   1.404 ms | 0.16% | 747.112M |    374x |   1.395 ms |         408 |    FAIL |
|        Random | inline |     CCCL_fp64emu_high |   1048576 |    506x |   2.545 ms | 1.44% |   2.524 ms | 1.06% | 415.393M |    506x |   2.487 ms |           0 |    PASS |
| NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    456x |   2.549 ms | 1.02% |   2.531 ms | 1.02% | 414.350M |    456x |   2.496 ms |        2954 |    FAIL |
|        Random |   call |     CCCL_fp64emu_high |   1048576 |    374x |   2.633 ms | 0.26% |   2.611 ms | 0.09% | 401.587M |    374x |   2.606 ms |           0 |    PASS |
| NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    312x |   2.637 ms | 0.76% |   2.614 ms | 0.10% | 401.180M |    312x |   2.609 ms |        2954 |    FAIL |
|        Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    302x |   1.187 ms | 0.24% |   1.169 ms | 0.11% | 896.844M |    452x |   1.151 ms |           0 |    PASS |
| NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    408x |   1.188 ms | 0.33% |   1.169 ms | 0.09% | 896.825M |    453x |   1.151 ms |       34452 |    FAIL |
|        Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    318x |   1.751 ms | 0.30% |   1.732 ms | 0.24% | 605.321M |    318x |   1.720 ms |           0 |    PASS |
| NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    348x |   1.751 ms | 0.36% |   1.732 ms | 0.24% | 605.468M |    348x |   1.719 ms |       34452 |    FAIL |
|        Random | inline | CCCL_fp64emu_unp_high |   1048576 |    352x |   1.624 ms | 0.16% |   1.607 ms | 0.10% | 652.591M |    352x |   1.575 ms |           0 |    PASS |
| NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    310x |   1.628 ms | 1.04% |   1.607 ms | 0.10% | 652.567M |    332x |   1.574 ms |      137569 |    FAIL |
|        Random |   call | CCCL_fp64emu_unp_high |   1048576 |    308x |   1.788 ms | 1.84% |   1.764 ms | 0.13% | 594.348M |    308x |   1.752 ms |           0 |    PASS |
| NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    410x |   1.783 ms | 0.35% |   1.764 ms | 0.13% | 594.346M |    410x |   1.752 ms |      137569 |    FAIL |
