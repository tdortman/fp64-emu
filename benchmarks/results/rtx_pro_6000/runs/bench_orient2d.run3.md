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
Run:  [1/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.451168ms GPU, 0.465930ms CPU, 0.18s total GPU, 0.21s total wall, 394x 
Pass: Batch: 0.389980ms GPU, 0.52s total GPU, 0.52s total wall, 1332x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.451799ms GPU, 0.466412ms CPU, 0.17s total GPU, 0.20s total wall, 374x 
Pass: Batch: 0.389777ms GPU, 0.52s total GPU, 0.52s total wall, 1338x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.451680ms GPU, 0.466311ms CPU, 0.16s total GPU, 0.19s total wall, 348x 
Pass: Batch: 0.389706ms GPU, 0.52s total GPU, 0.52s total wall, 1347x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.484444ms GPU, 0.499181ms CPU, 0.15s total GPU, 0.17s total wall, 306x 
Pass: Batch: 0.471521ms GPU, 0.53s total GPU, 0.53s total wall, 1114x
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.484203ms GPU, 0.498955ms CPU, 0.15s total GPU, 0.18s total wall, 314x 
Pass: Batch: 0.471489ms GPU, 0.52s total GPU, 0.52s total wall, 1101x
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.483349ms GPU, 0.498097ms CPU, 0.18s total GPU, 0.21s total wall, 370x 
Pass: Batch: 0.470318ms GPU, 0.52s total GPU, 0.52s total wall, 1110x
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.612352ms GPU, 0.627359ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.608829ms GPU, 0.52s total GPU, 0.52s total wall, 861x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.613296ms GPU, 0.627663ms CPU, 0.19s total GPU, 0.21s total wall, 302x 
Pass: Batch: 0.608909ms GPU, 0.52s total GPU, 0.52s total wall, 858x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.613205ms GPU, 0.627620ms CPU, 0.19s total GPU, 0.21s total wall, 308x 
Pass: Batch: 0.608948ms GPU, 0.52s total GPU, 0.52s total wall, 858x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.633043ms GPU, 0.647671ms CPU, 0.23s total GPU, 0.26s total wall, 362x 
Pass: Batch: 0.618514ms GPU, 0.52s total GPU, 0.52s total wall, 843x
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.633092ms GPU, 0.647714ms CPU, 0.23s total GPU, 0.26s total wall, 368x 
Pass: Batch: 0.618517ms GPU, 0.52s total GPU, 0.52s total wall, 843x
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.633081ms GPU, 0.647685ms CPU, 0.26s total GPU, 0.30s total wall, 418x 
Pass: Batch: 0.618496ms GPU, 0.52s total GPU, 0.52s total wall, 844x
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.649714ms GPU, 0.664193ms CPU, 0.22s total GPU, 0.25s total wall, 346x 
Pass: Batch: 0.585836ms GPU, 0.52s total GPU, 0.52s total wall, 888x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.647627ms GPU, 0.662170ms CPU, 0.23s total GPU, 0.26s total wall, 362x 
Pass: Batch: 0.585181ms GPU, 0.51s total GPU, 0.51s total wall, 880x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.651924ms GPU, 0.666627ms CPU, 0.24s total GPU, 0.27s total wall, 368x 
Pass: Batch: 0.589347ms GPU, 0.52s total GPU, 0.52s total wall, 881x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 0.561212ms GPU, 0.575784ms CPU, 0.17s total GPU, 0.19s total wall, 300x 
Pass: Batch: 0.544202ms GPU, 0.52s total GPU, 0.52s total wall, 950x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.559336ms GPU, 0.574005ms CPU, 0.19s total GPU, 0.22s total wall, 334x 
Pass: Batch: 0.542512ms GPU, 0.52s total GPU, 0.52s total wall, 952x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.563459ms GPU, 0.577973ms CPU, 0.17s total GPU, 0.20s total wall, 308x 
Pass: Batch: 0.547021ms GPU, 0.52s total GPU, 0.52s total wall, 948x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.172088ms GPU, 0.186535ms CPU, 0.08s total GPU, 0.12s total wall, 458x 
Pass: Batch: 0.165231ms GPU, 0.50s total GPU, 0.50s total wall, 3031x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.172032ms GPU, 0.187097ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.165246ms GPU, 0.50s total GPU, 0.50s total wall, 3038x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.171345ms GPU, 0.185857ms CPU, 0.06s total GPU, 0.10s total wall, 376x 
Pass: Batch: 0.165212ms GPU, 0.50s total GPU, 0.50s total wall, 3042x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.334100ms GPU, 0.348721ms CPU, 0.16s total GPU, 0.20s total wall, 482x 
Pass: Batch: 0.314240ms GPU, 0.52s total GPU, 0.52s total wall, 1641x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.333903ms GPU, 0.348517ms CPU, 0.13s total GPU, 0.16s total wall, 388x 
Pass: Batch: 0.314170ms GPU, 0.51s total GPU, 0.51s total wall, 1638x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.333110ms GPU, 0.347696ms CPU, 0.11s total GPU, 0.14s total wall, 330x 
Pass: Batch: 0.313910ms GPU, 0.52s total GPU, 0.52s total wall, 1649x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.055095ms GPU, 0.069722ms CPU, 0.02s total GPU, 0.05s total wall, 338x 
Pass: Batch: 0.008052ms GPU, 0.92s total GPU, 0.92s total wall, 114216x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.055024ms GPU, 0.069507ms CPU, 0.02s total GPU, 0.04s total wall, 302x 
Pass: Batch: 0.008090ms GPU, 0.93s total GPU, 0.93s total wall, 115284x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.055129ms GPU, 0.069678ms CPU, 0.02s total GPU, 0.04s total wall, 300x 
Pass: Batch: 0.008078ms GPU, 0.96s total GPU, 0.96s total wall, 119181x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.181235ms GPU, 0.195714ms CPU, 0.07s total GPU, 0.10s total wall, 364x 
Pass: Batch: 0.168083ms GPU, 0.50s total GPU, 0.50s total wall, 2997x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.181042ms GPU, 0.195525ms CPU, 0.06s total GPU, 0.09s total wall, 342x 
Pass: Batch: 0.168081ms GPU, 1.50s total GPU, 1.50s total wall, 8904x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.185540ms GPU, 0.200167ms CPU, 0.06s total GPU, 0.08s total wall, 308x 
Pass: Batch: 0.172487ms GPU, 0.50s total GPU, 0.50s total wall, 2902x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.333767ms GPU, 0.348402ms CPU, 0.12s total GPU, 0.16s total wall, 374x 
Pass: Batch: 0.312923ms GPU, 0.51s total GPU, 0.51s total wall, 1642x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.333714ms GPU, 0.348152ms CPU, 0.13s total GPU, 0.16s total wall, 384x 
Pass: Batch: 0.312843ms GPU, 0.52s total GPU, 0.52s total wall, 1651x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.333239ms GPU, 0.347804ms CPU, 0.13s total GPU, 0.16s total wall, 392x 
Pass: Batch: 0.312822ms GPU, 0.51s total GPU, 0.51s total wall, 1641x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.560733ms GPU, 0.575228ms CPU, 0.18s total GPU, 0.21s total wall, 324x 
Pass: Batch: 0.496979ms GPU, 0.52s total GPU, 0.52s total wall, 1043x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.560548ms GPU, 0.575043ms CPU, 0.26s total GPU, 0.30s total wall, 462x 
Pass: Batch: 0.496953ms GPU, 0.52s total GPU, 0.52s total wall, 1046x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.563275ms GPU, 0.577783ms CPU, 0.17s total GPU, 0.20s total wall, 306x 
Pass: Batch: 0.499781ms GPU, 0.52s total GPU, 0.52s total wall, 1037x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.537314ms GPU, 0.551775ms CPU, 0.19s total GPU, 0.22s total wall, 348x 
Pass: Batch: 0.517637ms GPU, 0.52s total GPU, 0.52s total wall, 997x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.537387ms GPU, 0.551876ms CPU, 0.17s total GPU, 0.19s total wall, 312x 
Pass: Batch: 0.517701ms GPU, 0.51s total GPU, 0.51s total wall, 993x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.538807ms GPU, 0.553326ms CPU, 0.16s total GPU, 0.19s total wall, 302x 
Pass: Batch: 0.519850ms GPU, 0.52s total GPU, 0.52s total wall, 994x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.646702ms GPU, 0.661226ms CPU, 0.25s total GPU, 0.29s total wall, 392x 
Pass: Batch: 0.585622ms GPU, 0.52s total GPU, 0.52s total wall, 888x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.646163ms GPU, 0.660645ms CPU, 0.21s total GPU, 0.24s total wall, 324x 
Pass: Batch: 0.585610ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.646178ms GPU, 0.660728ms CPU, 0.24s total GPU, 0.27s total wall, 370x 
Pass: Batch: 0.586437ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.680819ms GPU, 0.695351ms CPU, 0.23s total GPU, 0.26s total wall, 344x 
Pass: Batch: 0.656788ms GPU, 0.52s total GPU, 0.52s total wall, 794x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.681000ms GPU, 0.695542ms CPU, 0.24s total GPU, 0.27s total wall, 354x 
Pass: Batch: 0.656654ms GPU, 0.52s total GPU, 0.52s total wall, 794x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.680537ms GPU, 0.695170ms CPU, 0.23s total GPU, 0.25s total wall, 332x 
Pass: Batch: 0.656431ms GPU, 0.52s total GPU, 0.52s total wall, 799x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.736684ms GPU, 0.751195ms CPU, 0.23s total GPU, 0.26s total wall, 316x 
Pass: Batch: 0.624877ms GPU, 0.52s total GPU, 0.52s total wall, 831x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.735363ms GPU, 0.749939ms CPU, 0.30s total GPU, 0.34s total wall, 414x 
Pass: Batch: 0.623319ms GPU, 0.52s total GPU, 0.52s total wall, 835x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.729118ms GPU, 0.743688ms CPU, 0.28s total GPU, 0.31s total wall, 384x 
Pass: Batch: 0.615078ms GPU, 0.52s total GPU, 0.52s total wall, 846x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.575514ms GPU, 0.589895ms CPU, 0.18s total GPU, 0.20s total wall, 306x 
Pass: Batch: 0.559733ms GPU, 0.52s total GPU, 0.52s total wall, 926x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.573551ms GPU, 0.588078ms CPU, 0.21s total GPU, 0.24s total wall, 366x 
Pass: Batch: 0.558083ms GPU, 0.52s total GPU, 0.52s total wall, 928x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.568635ms GPU, 0.583211ms CPU, 0.21s total GPU, 0.24s total wall, 364x 
Pass: Batch: 0.553211ms GPU, 0.52s total GPU, 0.52s total wall, 936x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.465039ms GPU, 0.479615ms CPU, 0.15s total GPU, 0.20s total wall, 330x 
Pass: Batch: 0.383922ms GPU, 0.52s total GPU, 0.52s total wall, 1362x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.361926ms GPU, 0.376535ms CPU, 0.11s total GPU, 0.15s total wall, 316x 
Pass: Batch: 0.288560ms GPU, 0.51s total GPU, 0.51s total wall, 1764x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.250479ms GPU, 1.265089ms CPU, 0.67s total GPU, 0.74s total wall, 536x 
Pass: Batch: 1.214466ms GPU, 0.65s total GPU, 0.65s total wall, 536x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.107644ms GPU, 1.122172ms CPU, 0.39s total GPU, 0.42s total wall, 350x 
Pass: Batch: 0.928161ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.107388ms GPU, 1.121945ms CPU, 0.49s total GPU, 0.52s total wall, 438x 
Pass: Batch: 0.928354ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.160986ms GPU, 1.175509ms CPU, 0.47s total GPU, 0.50s total wall, 404x 
Pass: Batch: 0.985776ms GPU, 0.52s total GPU, 0.52s total wall, 530x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.973549ms GPU, 0.988028ms CPU, 0.45s total GPU, 0.48s total wall, 458x 
Pass: Batch: 0.960295ms GPU, 0.52s total GPU, 0.52s total wall, 543x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.974903ms GPU, 0.989498ms CPU, 0.30s total GPU, 0.32s total wall, 304x 
Pass: Batch: 0.961396ms GPU, 0.52s total GPU, 0.52s total wall, 543x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.047328ms GPU, 1.061835ms CPU, 0.33s total GPU, 0.35s total wall, 312x 
Pass: Batch: 1.034388ms GPU, 0.52s total GPU, 0.52s total wall, 505x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.104448ms GPU, 0.119384ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.095449ms GPU, 1.46s total GPU, 1.46s total wall, 15255x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.104445ms GPU, 0.118828ms CPU, 0.03s total GPU, 0.06s total wall, 306x 
Pass: Batch: 0.095479ms GPU, 1.48s total GPU, 1.48s total wall, 15486x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.102870ms GPU, 0.117327ms CPU, 0.06s total GPU, 0.10s total wall, 546x 
Pass: Batch: 0.094755ms GPU, 1.48s total GPU, 1.49s total wall, 15672x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.334126ms GPU, 0.348701ms CPU, 0.10s total GPU, 0.13s total wall, 304x 
Pass: Batch: 0.313532ms GPU, 0.52s total GPU, 0.52s total wall, 1655x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.333991ms GPU, 0.348496ms CPU, 0.12s total GPU, 0.15s total wall, 348x 
Pass: Batch: 0.313520ms GPU, 0.52s total GPU, 0.52s total wall, 1647x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.333806ms GPU, 0.348265ms CPU, 0.11s total GPU, 0.14s total wall, 328x 
Pass: Batch: 0.313273ms GPU, 0.52s total GPU, 0.52s total wall, 1649x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.678980ms GPU, 1.693603ms CPU, 0.57s total GPU, 0.60s total wall, 342x 
Pass: Batch: 1.537647ms GPU, 0.53s total GPU, 0.53s total wall, 342x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.612148ms GPU, 1.626817ms CPU, 0.68s total GPU, 0.72s total wall, 422x 
Pass: Batch: 1.466657ms GPU, 0.62s total GPU, 0.62s total wall, 422x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.509384ms GPU, 1.524114ms CPU, 0.51s total GPU, 0.54s total wall, 340x 
Pass: Batch: 1.402194ms GPU, 0.53s total GPU, 0.53s total wall, 376x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.156119ms GPU, 1.170625ms CPU, 0.36s total GPU, 0.38s total wall, 308x 
Pass: Batch: 1.146974ms GPU, 0.52s total GPU, 0.52s total wall, 456x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.036901ms GPU, 1.051343ms CPU, 0.31s total GPU, 0.34s total wall, 302x 
Pass: Batch: 1.028219ms GPU, 0.52s total GPU, 0.52s total wall, 508x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 0.802780ms GPU, 0.817293ms CPU, 0.25s total GPU, 0.28s total wall, 312x 
Pass: Batch: 0.792964ms GPU, 0.52s total GPU, 0.52s total wall, 657x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.551309ms GPU, 0.565761ms CPU, 0.17s total GPU, 0.20s total wall, 314x 
Pass: Batch: 0.470256ms GPU, 0.52s total GPU, 0.52s total wall, 1103x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.550694ms GPU, 0.565207ms CPU, 0.23s total GPU, 0.26s total wall, 412x 
Pass: Batch: 0.470186ms GPU, 0.52s total GPU, 0.52s total wall, 1103x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.546920ms GPU, 0.561454ms CPU, 0.18s total GPU, 0.21s total wall, 334x 
Pass: Batch: 0.467266ms GPU, 0.52s total GPU, 0.52s total wall, 1109x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.437973ms GPU, 0.452567ms CPU, 0.13s total GPU, 0.16s total wall, 302x 
Pass: Batch: 0.423078ms GPU, 0.52s total GPU, 0.52s total wall, 1231x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.437346ms GPU, 0.451843ms CPU, 0.19s total GPU, 0.23s total wall, 436x 
Pass: Batch: 0.422317ms GPU, 0.51s total GPU, 0.51s total wall, 1212x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.435633ms GPU, 0.450129ms CPU, 0.15s total GPU, 0.18s total wall, 354x 
Pass: Batch: 0.420829ms GPU, 0.52s total GPU, 0.52s total wall, 1229x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.525889ms GPU, 0.540496ms CPU, 0.16s total GPU, 0.19s total wall, 310x 
Pass: Batch: 0.456748ms GPU, 0.52s total GPU, 0.52s total wall, 1128x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.524754ms GPU, 0.539270ms CPU, 0.17s total GPU, 0.19s total wall, 318x 
Pass: Batch: 0.455337ms GPU, 0.52s total GPU, 0.52s total wall, 1135x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.529028ms GPU, 0.543510ms CPU, 0.18s total GPU, 0.21s total wall, 346x 
Pass: Batch: 0.463122ms GPU, 0.52s total GPU, 0.52s total wall, 1114x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.510207ms GPU, 0.524815ms CPU, 0.16s total GPU, 0.18s total wall, 308x 
Pass: Batch: 0.491115ms GPU, 0.52s total GPU, 0.52s total wall, 1056x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.510332ms GPU, 0.524882ms CPU, 0.21s total GPU, 0.24s total wall, 408x 
Pass: Batch: 0.490376ms GPU, 0.52s total GPU, 0.52s total wall, 1054x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.513785ms GPU, 0.528320ms CPU, 0.20s total GPU, 0.23s total wall, 392x 
Pass: Batch: 0.492446ms GPU, 0.52s total GPU, 0.52s total wall, 1046x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.295339ms GPU, 1.309775ms CPU, 0.40s total GPU, 0.43s total wall, 310x 
Pass: Batch: 1.285535ms GPU, 0.52s total GPU, 0.52s total wall, 407x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.175213ms GPU, 1.189640ms CPU, 0.39s total GPU, 0.42s total wall, 330x 
Pass: Batch: 1.165841ms GPU, 0.52s total GPU, 0.52s total wall, 449x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 0.963176ms GPU, 0.977659ms CPU, 0.31s total GPU, 0.33s total wall, 320x 
Pass: Batch: 0.951787ms GPU, 0.52s total GPU, 0.52s total wall, 549x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.186451ms GPU, 1.201041ms CPU, 0.71s total GPU, 0.76s total wall, 598x 
Pass: Batch: 1.177989ms GPU, 0.70s total GPU, 0.70s total wall, 598x
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.071660ms GPU, 1.086103ms CPU, 0.47s total GPU, 0.50s total wall, 434x 
Pass: Batch: 1.063239ms GPU, 0.52s total GPU, 0.52s total wall, 491x
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 0.885232ms GPU, 0.899914ms CPU, 0.33s total GPU, 0.36s total wall, 376x 
Pass: Batch: 0.876439ms GPU, 0.52s total GPU, 0.52s total wall, 596x
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.461776ms GPU, 0.476322ms CPU, 0.22s total GPU, 0.26s total wall, 474x 
Pass: Batch: 0.421835ms GPU, 0.52s total GPU, 0.52s total wall, 1225x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.461656ms GPU, 0.476281ms CPU, 0.15s total GPU, 0.18s total wall, 328x 
Pass: Batch: 0.421838ms GPU, 0.52s total GPU, 0.52s total wall, 1227x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.462534ms GPU, 0.477040ms CPU, 0.15s total GPU, 0.18s total wall, 332x 
Pass: Batch: 0.422974ms GPU, 0.52s total GPU, 0.52s total wall, 1225x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.686200ms GPU, 0.700870ms CPU, 0.25s total GPU, 0.28s total wall, 358x 
Pass: Batch: 0.661714ms GPU, 0.52s total GPU, 0.52s total wall, 787x
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.686156ms GPU, 0.700747ms CPU, 0.32s total GPU, 0.36s total wall, 466x 
Pass: Batch: 0.661723ms GPU, 0.52s total GPU, 0.52s total wall, 789x
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.685433ms GPU, 0.699954ms CPU, 0.27s total GPU, 0.30s total wall, 390x 
Pass: Batch: 0.661155ms GPU, 0.52s total GPU, 0.52s total wall, 786x
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.057228ms GPU, 0.074507ms CPU, 0.02s total GPU, 0.05s total wall, 320x 
Pass: Batch: 0.020473ms GPU, 1.32s total GPU, 1.32s total wall, 64581x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.055296ms GPU, 0.070105ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.016554ms GPU, 1.17s total GPU, 1.17s total wall, 70587x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.105281ms GPU, 0.122378ms CPU, 0.03s total GPU, 0.06s total wall, 312x 
Pass: Batch: 0.063521ms GPU, 1.43s total GPU, 1.43s total wall, 22539x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.255921ms GPU, 0.270356ms CPU, 0.08s total GPU, 0.12s total wall, 310x 
Pass: Batch: 0.248390ms GPU, 0.52s total GPU, 0.52s total wall, 2111x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.120749ms GPU, 0.137817ms CPU, 0.04s total GPU, 0.07s total wall, 326x 
Pass: Batch: 0.082183ms GPU, 1.43s total GPU, 1.43s total wall, 17367x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 0.506978ms GPU, 0.521571ms CPU, 0.25s total GPU, 0.32s total wall, 502x 
Pass: Batch: 0.496410ms GPU, 0.52s total GPU, 0.52s total wall, 1049x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.142789ms GPU, 0.159805ms CPU, 0.06s total GPU, 0.09s total wall, 398x 
Pass: Batch: 0.108541ms GPU, 1.49s total GPU, 1.49s total wall, 13707x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 0.543229ms GPU, 0.557917ms CPU, 0.17s total GPU, 0.21s total wall, 314x 
Pass: Batch: 0.529680ms GPU, 0.52s total GPU, 0.52s total wall, 981x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.219271ms GPU, 0.236310ms CPU, 0.08s total GPU, 0.11s total wall, 368x 
Pass: Batch: 0.185202ms GPU, 0.51s total GPU, 0.51s total wall, 2730x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 0.550496ms GPU, 0.564995ms CPU, 0.18s total GPU, 0.21s total wall, 320x 
Pass: Batch: 0.534305ms GPU, 0.52s total GPU, 0.52s total wall, 970x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 0.340326ms GPU, 0.357382ms CPU, 0.14s total GPU, 0.17s total wall, 408x 
Pass: Batch: 0.307195ms GPU, 0.52s total GPU, 0.52s total wall, 1677x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 0.556110ms GPU, 0.570633ms CPU, 0.22s total GPU, 0.26s total wall, 390x 
Pass: Batch: 0.536743ms GPU, 0.52s total GPU, 0.52s total wall, 966x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 0.629524ms GPU, 0.646543ms CPU, 0.22s total GPU, 0.26s total wall, 356x 
Pass: Batch: 0.596834ms GPU, 0.52s total GPU, 0.52s total wall, 870x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 0.554501ms GPU, 0.569051ms CPU, 0.18s total GPU, 0.20s total wall, 320x 
Pass: Batch: 0.538019ms GPU, 0.52s total GPU, 0.52s total wall, 963x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.057235ms GPU, 0.074515ms CPU, 0.02s total GPU, 0.05s total wall, 354x 
Pass: Batch: 0.020474ms GPU, 1.37s total GPU, 1.37s total wall, 66678x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.055296ms GPU, 0.070386ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.016505ms GPU, 1.18s total GPU, 1.18s total wall, 71301x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.075755ms GPU, 0.092670ms CPU, 0.02s total GPU, 0.06s total wall, 324x 
Pass: Batch: 0.034807ms GPU, 1.39s total GPU, 1.39s total wall, 39984x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.125979ms GPU, 0.140486ms CPU, 0.04s total GPU, 0.08s total wall, 304x 
Pass: Batch: 0.044705ms GPU, 0.91s total GPU, 0.91s total wall, 20271x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.081149ms GPU, 0.098283ms CPU, 0.02s total GPU, 0.06s total wall, 308x 
Pass: Batch: 0.045932ms GPU, 1.38s total GPU, 1.38s total wall, 30141x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.263046ms GPU, 0.277616ms CPU, 0.10s total GPU, 0.15s total wall, 386x 
Pass: Batch: 0.100372ms GPU, 1.25s total GPU, 1.25s total wall, 12435x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.093854ms GPU, 0.110810ms CPU, 0.04s total GPU, 0.08s total wall, 396x 
Pass: Batch: 0.063040ms GPU, 1.45s total GPU, 1.45s total wall, 22926x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.313338ms GPU, 0.328064ms CPU, 0.10s total GPU, 0.15s total wall, 334x 
Pass: Batch: 0.141216ms GPU, 1.48s total GPU, 1.48s total wall, 10458x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.136765ms GPU, 0.153744ms CPU, 0.04s total GPU, 0.08s total wall, 314x 
Pass: Batch: 0.103522ms GPU, 1.48s total GPU, 1.48s total wall, 14313x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.325442ms GPU, 0.340028ms CPU, 0.10s total GPU, 0.14s total wall, 302x 
Pass: Batch: 0.196339ms GPU, 0.53s total GPU, 0.53s total wall, 2678x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.203831ms GPU, 0.223631ms CPU, 0.07s total GPU, 0.11s total wall, 320x 
Pass: Batch: 0.169867ms GPU, 0.51s total GPU, 0.51s total wall, 3015x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.350427ms GPU, 0.365036ms CPU, 0.12s total GPU, 0.16s total wall, 338x 
Pass: Batch: 0.245541ms GPU, 0.52s total GPU, 0.52s total wall, 2115x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.338174ms GPU, 0.355214ms CPU, 0.19s total GPU, 0.26s total wall, 574x 
Pass: Batch: 0.303044ms GPU, 0.52s total GPU, 0.52s total wall, 1700x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.368632ms GPU, 0.383327ms CPU, 0.11s total GPU, 0.15s total wall, 304x 
Pass: Batch: 0.293329ms GPU, 0.52s total GPU, 0.52s total wall, 1768x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.057192ms GPU, 0.074200ms CPU, 0.03s total GPU, 0.07s total wall, 506x 
Pass: Batch: 0.020472ms GPU, 1.36s total GPU, 1.36s total wall, 66231x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.055296ms GPU, 0.069858ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.016507ms GPU, 1.22s total GPU, 1.22s total wall, 73863x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.169646ms GPU, 0.186771ms CPU, 0.06s total GPU, 0.09s total wall, 342x 
Pass: Batch: 0.128548ms GPU, 0.51s total GPU, 0.51s total wall, 3959x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.389852ms GPU, 0.404306ms CPU, 0.12s total GPU, 0.16s total wall, 316x 
Pass: Batch: 0.381970ms GPU, 0.51s total GPU, 0.51s total wall, 1348x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.200615ms GPU, 0.217792ms CPU, 0.07s total GPU, 0.10s total wall, 342x 
Pass: Batch: 0.162852ms GPU, 0.51s total GPU, 0.51s total wall, 3162x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.850876ms GPU, 0.865308ms CPU, 0.36s total GPU, 0.41s total wall, 418x 
Pass: Batch: 0.842886ms GPU, 0.52s total GPU, 0.52s total wall, 617x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.239102ms GPU, 0.256300ms CPU, 0.12s total GPU, 0.17s total wall, 514x 
Pass: Batch: 0.204105ms GPU, 0.52s total GPU, 0.52s total wall, 2528x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 0.981619ms GPU, 0.996141ms CPU, 0.36s total GPU, 0.40s total wall, 366x 
Pass: Batch: 0.973528ms GPU, 0.52s total GPU, 0.52s total wall, 537x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.395895ms GPU, 0.413075ms CPU, 0.19s total GPU, 0.23s total wall, 482x 
Pass: Batch: 0.361082ms GPU, 0.52s total GPU, 0.52s total wall, 1436x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.065814ms GPU, 1.080319ms CPU, 0.40s total GPU, 0.44s total wall, 372x 
Pass: Batch: 1.057666ms GPU, 0.52s total GPU, 0.52s total wall, 495x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.639318ms GPU, 0.656505ms CPU, 0.20s total GPU, 0.23s total wall, 310x 
Pass: Batch: 0.604418ms GPU, 0.52s total GPU, 0.52s total wall, 865x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.097318ms GPU, 1.111867ms CPU, 0.47s total GPU, 0.52s total wall, 432x 
Pass: Batch: 1.088254ms GPU, 0.52s total GPU, 0.52s total wall, 481x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.184446ms GPU, 1.201545ms CPU, 0.38s total GPU, 0.41s total wall, 320x 
Pass: Batch: 1.149121ms GPU, 0.52s total GPU, 0.52s total wall, 456x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.118208ms GPU, 1.132841ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.109625ms GPU, 0.52s total GPU, 0.52s total wall, 471x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.057254ms GPU, 0.074406ms CPU, 0.02s total GPU, 0.05s total wall, 352x 
Pass: Batch: 0.020474ms GPU, 1.25s total GPU, 1.25s total wall, 61065x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.055504ms GPU, 0.070415ms CPU, 0.04s total GPU, 0.09s total wall, 656x 
Pass: Batch: 0.018964ms GPU, 1.29s total GPU, 1.29s total wall, 67869x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.106741ms GPU, 0.123603ms CPU, 0.03s total GPU, 0.06s total wall, 308x 
Pass: Batch: 0.065530ms GPU, 1.46s total GPU, 1.46s total wall, 22305x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.333182ms GPU, 0.347618ms CPU, 0.13s total GPU, 0.18s total wall, 386x 
Pass: Batch: 0.327536ms GPU, 0.52s total GPU, 0.52s total wall, 1582x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.123025ms GPU, 0.140258ms CPU, 0.05s total GPU, 0.08s total wall, 366x 
Pass: Batch: 0.085192ms GPU, 1.49s total GPU, 1.49s total wall, 17484x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.626948ms GPU, 0.641468ms CPU, 0.19s total GPU, 0.23s total wall, 306x 
Pass: Batch: 0.617934ms GPU, 0.52s total GPU, 0.52s total wall, 848x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.162865ms GPU, 0.179934ms CPU, 0.06s total GPU, 0.09s total wall, 360x 
Pass: Batch: 0.128992ms GPU, 0.51s total GPU, 0.51s total wall, 3929x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.645609ms GPU, 0.660085ms CPU, 0.29s total GPU, 0.34s total wall, 448x 
Pass: Batch: 0.633606ms GPU, 0.52s total GPU, 0.52s total wall, 822x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.241253ms GPU, 0.258345ms CPU, 0.11s total GPU, 0.15s total wall, 442x 
Pass: Batch: 0.206779ms GPU, 0.51s total GPU, 0.51s total wall, 2475x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.651736ms GPU, 0.666244ms CPU, 0.20s total GPU, 0.23s total wall, 304x 
Pass: Batch: 0.638792ms GPU, 0.52s total GPU, 0.52s total wall, 816x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.388188ms GPU, 0.405298ms CPU, 0.13s total GPU, 0.16s total wall, 332x 
Pass: Batch: 0.354068ms GPU, 0.52s total GPU, 0.52s total wall, 1462x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 0.655023ms GPU, 0.669606ms CPU, 0.21s total GPU, 0.24s total wall, 316x 
Pass: Batch: 0.640570ms GPU, 0.52s total GPU, 0.52s total wall, 814x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.705175ms GPU, 0.722313ms CPU, 0.22s total GPU, 0.25s total wall, 316x 
Pass: Batch: 0.670631ms GPU, 0.52s total GPU, 0.52s total wall, 775x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.653507ms GPU, 0.667903ms CPU, 0.28s total GPU, 0.32s total wall, 432x 
Pass: Batch: 0.641694ms GPU, 0.52s total GPU, 0.52s total wall, 811x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.057211ms GPU, 0.074353ms CPU, 0.03s total GPU, 0.09s total wall, 596x 
Pass: Batch: 0.020473ms GPU, 1.35s total GPU, 1.35s total wall, 65787x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.055149ms GPU, 0.069660ms CPU, 0.03s total GPU, 0.06s total wall, 458x 
Pass: Batch: 0.016521ms GPU, 1.19s total GPU, 1.19s total wall, 71925x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.094098ms GPU, 0.111066ms CPU, 0.03s total GPU, 0.06s total wall, 334x 
Pass: Batch: 0.053224ms GPU, 1.48s total GPU, 1.48s total wall, 27828x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.224919ms GPU, 0.239358ms CPU, 0.07s total GPU, 0.11s total wall, 318x 
Pass: Batch: 0.218282ms GPU, 0.51s total GPU, 0.51s total wall, 2340x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.126008ms GPU, 0.143085ms CPU, 0.06s total GPU, 0.10s total wall, 450x 
Pass: Batch: 0.088111ms GPU, 0.50s total GPU, 0.50s total wall, 5726x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.554801ms GPU, 0.569356ms CPU, 0.19s total GPU, 0.24s total wall, 346x 
Pass: Batch: 0.548651ms GPU, 0.53s total GPU, 0.53s total wall, 963x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.158554ms GPU, 0.175818ms CPU, 0.09s total GPU, 0.14s total wall, 558x 
Pass: Batch: 0.122943ms GPU, 0.51s total GPU, 0.51s total wall, 4116x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.635022ms GPU, 0.649553ms CPU, 0.19s total GPU, 0.23s total wall, 304x 
Pass: Batch: 0.628661ms GPU, 0.52s total GPU, 0.52s total wall, 832x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.256017ms GPU, 0.273063ms CPU, 0.10s total GPU, 0.14s total wall, 410x 
Pass: Batch: 0.221106ms GPU, 0.52s total GPU, 0.52s total wall, 2338x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.640799ms GPU, 0.655353ms CPU, 0.23s total GPU, 0.27s total wall, 354x 
Pass: Batch: 0.633570ms GPU, 0.52s total GPU, 0.52s total wall, 821x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.417100ms GPU, 0.434247ms CPU, 0.14s total GPU, 0.17s total wall, 328x 
Pass: Batch: 0.381769ms GPU, 0.52s total GPU, 0.52s total wall, 1361x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.642043ms GPU, 0.656594ms CPU, 0.24s total GPU, 0.28s total wall, 368x 
Pass: Batch: 0.633590ms GPU, 0.52s total GPU, 0.52s total wall, 824x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.772124ms GPU, 0.789193ms CPU, 0.28s total GPU, 0.31s total wall, 364x 
Pass: Batch: 0.736051ms GPU, 0.52s total GPU, 0.52s total wall, 710x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.645059ms GPU, 0.659595ms CPU, 0.20s total GPU, 0.22s total wall, 304x 
Pass: Batch: 0.633610ms GPU, 0.52s total GPU, 0.52s total wall, 824x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.057235ms GPU, 0.074424ms CPU, 0.04s total GPU, 0.09s total wall, 614x 
Pass: Batch: 0.020474ms GPU, 1.37s total GPU, 1.37s total wall, 67038x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.054515ms GPU, 0.068998ms CPU, 0.02s total GPU, 0.04s total wall, 306x 
Pass: Batch: 0.016518ms GPU, 1.17s total GPU, 1.17s total wall, 70587x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.062300ms GPU, 0.079271ms CPU, 0.02s total GPU, 0.05s total wall, 308x 
Pass: Batch: 0.020492ms GPU, 1.38s total GPU, 1.38s total wall, 67131x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.054461ms GPU, 0.068880ms CPU, 0.02s total GPU, 0.04s total wall, 294x 
Pass: Batch: 0.016738ms GPU, 1.24s total GPU, 1.24s total wall, 73863x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.062901ms GPU, 0.080209ms CPU, 0.02s total GPU, 0.05s total wall, 334x 
Pass: Batch: 0.024579ms GPU, 1.39s total GPU, 1.39s total wall, 56520x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.054546ms GPU, 0.069002ms CPU, 0.02s total GPU, 0.04s total wall, 300x 
Pass: Batch: 0.016788ms GPU, 1.23s total GPU, 1.23s total wall, 73098x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.063730ms GPU, 0.080742ms CPU, 0.04s total GPU, 0.09s total wall, 570x 
Pass: Batch: 0.028662ms GPU, 1.42s total GPU, 1.42s total wall, 49590x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.054740ms GPU, 0.069111ms CPU, 0.02s total GPU, 0.04s total wall, 300x 
Pass: Batch: 0.016796ms GPU, 1.18s total GPU, 1.18s total wall, 69987x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.065958ms GPU, 0.083118ms CPU, 0.02s total GPU, 0.05s total wall, 342x 
Pass: Batch: 0.030738ms GPU, 1.42s total GPU, 1.42s total wall, 46200x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.054579ms GPU, 0.068862ms CPU, 0.02s total GPU, 0.05s total wall, 362x 
Pass: Batch: 0.016803ms GPU, 1.28s total GPU, 1.28s total wall, 75909x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.068664ms GPU, 0.085837ms CPU, 0.03s total GPU, 0.06s total wall, 410x 
Pass: Batch: 0.032792ms GPU, 1.36s total GPU, 1.36s total wall, 41358x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.054725ms GPU, 0.069324ms CPU, 0.02s total GPU, 0.05s total wall, 336x 
Pass: Batch: 0.016808ms GPU, 1.22s total GPU, 1.22s total wall, 72774x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.071580ms GPU, 0.088552ms CPU, 0.03s total GPU, 0.07s total wall, 454x 
Pass: Batch: 0.034843ms GPU, 1.38s total GPU, 1.38s total wall, 39471x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.054684ms GPU, 0.069281ms CPU, 0.02s total GPU, 0.05s total wall, 342x 
Pass: Batch: 0.016794ms GPU, 1.23s total GPU, 1.23s total wall, 72990x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.057224ms GPU, 0.074317ms CPU, 0.02s total GPU, 0.06s total wall, 398x 
Pass: Batch: 0.020472ms GPU, 1.27s total GPU, 1.27s total wall, 61908x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.055591ms GPU, 0.070422ms CPU, 0.02s total GPU, 0.05s total wall, 384x 
Pass: Batch: 0.018942ms GPU, 1.26s total GPU, 1.26s total wall, 66678x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.124039ms GPU, 0.141054ms CPU, 0.06s total GPU, 0.10s total wall, 492x 
Pass: Batch: 0.082068ms GPU, 1.50s total GPU, 1.50s total wall, 18273x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.481418ms GPU, 0.495881ms CPU, 0.16s total GPU, 0.20s total wall, 326x 
Pass: Batch: 0.476239ms GPU, 0.52s total GPU, 0.52s total wall, 1090x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.158125ms GPU, 0.175178ms CPU, 0.05s total GPU, 0.08s total wall, 322x 
Pass: Batch: 0.120883ms GPU, 0.51s total GPU, 0.51s total wall, 4245x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.954623ms GPU, 0.969147ms CPU, 0.33s total GPU, 0.37s total wall, 346x 
Pass: Batch: 0.948405ms GPU, 0.52s total GPU, 0.52s total wall, 553x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.211169ms GPU, 0.228266ms CPU, 0.07s total GPU, 0.10s total wall, 322x 
Pass: Batch: 0.177008ms GPU, 0.51s total GPU, 0.51s total wall, 2905x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.983040ms GPU, 0.997727ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.975192ms GPU, 0.52s total GPU, 0.52s total wall, 536x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.342704ms GPU, 0.359784ms CPU, 0.13s total GPU, 0.16s total wall, 384x 
Pass: Batch: 0.309107ms GPU, 0.52s total GPU, 0.52s total wall, 1675x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.988926ms GPU, 1.003406ms CPU, 0.31s total GPU, 0.34s total wall, 310x 
Pass: Batch: 0.978472ms GPU, 0.52s total GPU, 0.52s total wall, 534x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.568392ms GPU, 0.585465ms CPU, 0.18s total GPU, 0.21s total wall, 322x 
Pass: Batch: 0.532179ms GPU, 0.52s total GPU, 0.52s total wall, 978x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.991402ms GPU, 1.005842ms CPU, 0.30s total GPU, 0.33s total wall, 302x 
Pass: Batch: 0.979269ms GPU, 0.52s total GPU, 0.52s total wall, 533x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.074285ms GPU, 1.091397ms CPU, 0.34s total GPU, 0.37s total wall, 320x 
Pass: Batch: 1.038578ms GPU, 0.52s total GPU, 0.52s total wall, 502x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 0.993426ms GPU, 1.008011ms CPU, 0.04s total GPU, 0.04s total wall, 40x 
Pass: Batch: 0.981662ms GPU, 0.52s total GPU, 0.52s total wall, 532x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.057224ms GPU, 0.074093ms CPU, 0.02s total GPU, 0.05s total wall, 358x 
Pass: Batch: 0.020473ms GPU, 1.36s total GPU, 1.36s total wall, 66498x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.055631ms GPU, 0.070473ms CPU, 0.02s total GPU, 0.04s total wall, 310x 
Pass: Batch: 0.018965ms GPU, 1.25s total GPU, 1.25s total wall, 65787x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.151118ms GPU, 0.168104ms CPU, 0.06s total GPU, 0.10s total wall, 408x 
Pass: Batch: 0.110161ms GPU, 0.51s total GPU, 0.51s total wall, 4638x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.444341ms GPU, 0.458728ms CPU, 0.15s total GPU, 0.18s total wall, 328x 
Pass: Batch: 0.436712ms GPU, 0.52s total GPU, 0.52s total wall, 1192x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.177475ms GPU, 0.194745ms CPU, 0.07s total GPU, 0.10s total wall, 376x 
Pass: Batch: 0.139445ms GPU, 0.51s total GPU, 0.51s total wall, 3666x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.975603ms GPU, 0.990075ms CPU, 0.31s total GPU, 0.34s total wall, 314x 
Pass: Batch: 0.968437ms GPU, 0.52s total GPU, 0.52s total wall, 537x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.258237ms GPU, 0.275250ms CPU, 0.10s total GPU, 0.14s total wall, 392x 
Pass: Batch: 0.223173ms GPU, 0.51s total GPU, 0.51s total wall, 2306x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 1.117478ms GPU, 1.131901ms CPU, 0.38s total GPU, 0.42s total wall, 342x 
Pass: Batch: 1.109973ms GPU, 0.52s total GPU, 0.52s total wall, 472x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 0.403546ms GPU, 0.420617ms CPU, 0.15s total GPU, 0.19s total wall, 382x 
Pass: Batch: 0.368708ms GPU, 0.52s total GPU, 0.52s total wall, 1406x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.198926ms GPU, 1.213333ms CPU, 0.39s total GPU, 0.42s total wall, 322x 
Pass: Batch: 1.191101ms GPU, 0.52s total GPU, 0.52s total wall, 439x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 0.694652ms GPU, 0.711795ms CPU, 0.22s total GPU, 0.25s total wall, 318x 
Pass: Batch: 0.659226ms GPU, 0.52s total GPU, 0.52s total wall, 794x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 1.229228ms GPU, 1.243670ms CPU, 0.45s total GPU, 0.48s total wall, 364x 
Pass: Batch: 1.221077ms GPU, 0.52s total GPU, 0.52s total wall, 428x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.314912ms GPU, 1.331986ms CPU, 0.53s total GPU, 0.56s total wall, 402x 
Pass: Batch: 1.279486ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.251815ms GPU, 1.266301ms CPU, 0.47s total GPU, 0.50s total wall, 372x 
Pass: Batch: 1.244055ms GPU, 0.52s total GPU, 0.52s total wall, 421x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |              TF72_72b |   1048576 |    394x | 465.930 us | 0.88% | 451.168 us | 0.88% |   2.324G |   1332x | 389.980 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    374x | 466.412 us | 0.83% | 451.799 us | 0.84% |   2.321G |   1338x | 389.777 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    348x | 466.311 us | 0.83% | 451.680 us | 0.83% |   2.321G |   1347x | 389.706 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    306x | 499.181 us | 0.60% | 484.444 us | 0.59% |   2.164G |   1114x | 471.521 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    314x | 498.955 us | 0.53% | 484.203 us | 0.55% |   2.166G |   1101x | 471.489 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    370x | 498.097 us | 0.55% | 483.349 us | 0.54% |   2.169G |   1110x | 470.318 us |      931956 |    FAIL |
|            Random | inline |           Native_FP64 |   1048576 |     10x | 627.359 us | 0.12% | 612.352 us | 0.00% |   1.712G |    861x | 608.829 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |    302x | 627.663 us | 0.21% | 613.296 us | 0.21% |   1.710G |    858x | 608.909 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |    308x | 627.620 us | 0.20% | 613.205 us | 0.18% |   1.710G |    858x | 608.948 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    362x | 647.671 us | 0.20% | 633.043 us | 0.16% |   1.656G |    843x | 618.514 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    368x | 647.714 us | 0.20% | 633.092 us | 0.15% |   1.656G |    843x | 618.517 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    418x | 647.685 us | 0.16% | 633.081 us | 0.15% |   1.656G |    844x | 618.496 us |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    346x | 664.193 us | 0.83% | 649.714 us | 0.85% |   1.614G |    888x | 585.836 us |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    362x | 662.170 us | 0.80% | 647.627 us | 0.82% |   1.619G |    880x | 585.181 us |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    368x | 666.627 us | 0.76% | 651.924 us | 0.78% |   1.608G |    881x | 589.347 us |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    300x | 575.784 us | 0.18% | 561.212 us | 0.16% |   1.868G |    950x | 544.202 us |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    334x | 574.005 us | 0.24% | 559.336 us | 0.15% |   1.875G |    952x | 542.512 us |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    308x | 577.973 us | 0.18% | 563.459 us | 0.15% |   1.861G |    948x | 547.021 us |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |    458x | 186.535 us | 0.34% | 172.088 us | 0.21% |   6.093G |   3031x | 165.231 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |     10x | 187.097 us | 0.31% | 172.032 us | 0.00% |   6.095G |   3038x | 165.246 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |    376x | 185.857 us | 0.57% | 171.345 us | 0.57% |   6.120G |   3042x | 165.212 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    482x | 348.721 us | 0.48% | 334.100 us | 0.47% |   3.139G |   1641x | 314.240 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    388x | 348.517 us | 0.49% | 333.903 us | 0.45% |   3.140G |   1638x | 314.170 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    330x | 347.696 us | 0.47% | 333.110 us | 0.48% |   3.148G |   1649x | 313.910 us |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |    338x |  69.722 us | 1.11% |  55.095 us | 1.20% |  19.032G | 114216x |   8.052 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    302x |  69.507 us | 1.23% |  55.024 us | 1.35% |  19.057G | 115284x |   8.090 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    300x |  69.678 us | 1.01% |  55.129 us | 1.10% |  19.020G | 119181x |   8.078 us |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    364x | 195.714 us | 0.82% | 181.235 us | 0.81% |   5.786G |   2997x | 168.083 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    342x | 195.525 us | 0.78% | 181.042 us | 0.79% |   5.792G |   8904x | 168.081 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    308x | 200.167 us | 0.85% | 185.540 us | 0.60% |   5.651G |   2902x | 172.487 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    374x | 348.402 us | 0.49% | 333.767 us | 0.45% |   3.142G |   1642x | 312.923 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    384x | 348.152 us | 0.52% | 333.714 us | 0.53% |   3.142G |   1651x | 312.843 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    392x | 347.804 us | 0.46% | 333.239 us | 0.46% |   3.147G |   1641x | 312.822 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    324x | 575.228 us | 0.48% | 560.733 us | 0.48% |   1.870G |   1043x | 496.979 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    462x | 575.043 us | 0.59% | 560.548 us | 0.59% |   1.871G |   1046x | 496.953 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    306x | 577.783 us | 0.55% | 563.275 us | 0.56% |   1.862G |   1037x | 499.781 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    348x | 551.775 us | 0.21% | 537.314 us | 0.18% |   1.952G |    997x | 517.637 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    312x | 551.876 us | 0.22% | 537.387 us | 0.19% |   1.951G |    993x | 517.701 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    302x | 553.326 us | 0.16% | 538.807 us | 0.13% |   1.946G |    994x | 519.850 us |         442 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    392x | 661.226 us | 1.43% | 646.702 us | 1.45% |   1.621G |    888x | 585.622 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    324x | 660.645 us | 1.36% | 646.163 us | 1.39% |   1.623G |    887x | 585.610 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    370x | 660.728 us | 1.34% | 646.178 us | 1.36% |   1.623G |    887x | 586.437 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    344x | 695.351 us | 0.28% | 680.819 us | 0.26% |   1.540G |    794x | 656.788 us |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    354x | 695.542 us | 0.29% | 681.000 us | 0.29% |   1.540G |    794x | 656.654 us |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    332x | 695.170 us | 0.28% | 680.537 us | 0.27% |   1.541G |    799x | 656.431 us |      425368 |    FAIL |
|            Random | inline |                 uFP64 |   1048576 |    316x | 751.195 us | 0.73% | 736.684 us | 0.74% |   1.423G |    831x | 624.877 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    414x | 749.939 us | 0.77% | 735.363 us | 0.79% |   1.426G |    835x | 623.319 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    384x | 743.688 us | 0.82% | 729.118 us | 0.83% |   1.438G |    846x | 615.078 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    306x | 589.895 us | 0.28% | 575.514 us | 0.25% |   1.822G |    926x | 559.733 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    366x | 588.078 us | 0.17% | 573.551 us | 0.13% |   1.828G |    928x | 558.083 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    364x | 583.211 us | 0.27% | 568.635 us | 0.17% |   1.844G |    936x | 553.211 us |           0 |    PASS |
|            Random | inline |        FP32_Expansion |   1048576 |    330x | 479.615 us | 0.54% | 465.039 us | 0.55% |   2.255G |   1362x | 383.922 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    316x | 376.535 us | 0.60% | 361.926 us | 0.60% |   2.897G |   1764x | 288.560 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    536x |   1.265 ms | 0.76% |   1.250 ms | 0.76% | 838.540M |    536x |   1.214 ms |      931956 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    350x |   1.122 ms | 0.94% |   1.108 ms | 0.96% | 946.672M |    562x | 928.161 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    438x |   1.122 ms | 1.05% |   1.107 ms | 1.04% | 946.891M |    562x | 928.354 us |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    404x |   1.176 ms | 1.16% |   1.161 ms | 1.18% | 903.177M |    530x | 985.776 us |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    458x | 988.028 us | 0.12% | 973.549 us | 0.10% |   1.077G |    543x | 960.295 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    304x | 989.498 us | 0.11% | 974.903 us | 0.07% |   1.076G |    543x | 961.396 us |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    312x |   1.062 ms | 0.12% |   1.047 ms | 0.10% |   1.001G |    505x |   1.034 ms |           0 |    PASS |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |     10x | 119.384 us | 0.95% | 104.448 us | 0.00% |  10.039G |  15255x |  95.449 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    306x | 118.828 us | 0.56% | 104.445 us | 0.16% |  10.039G |  15486x |  95.479 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    546x | 117.327 us | 1.05% | 102.870 us | 0.84% |  10.193G |  15672x |  94.755 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    304x | 348.701 us | 0.47% | 334.126 us | 0.45% |   3.138G |   1655x | 313.532 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    348x | 348.496 us | 0.45% | 333.991 us | 0.44% |   3.140G |   1647x | 313.520 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    328x | 348.265 us | 0.43% | 333.806 us | 0.42% |   3.141G |   1649x | 313.273 us |      931956 |    FAIL |
|            Random | inline |      SoftFloat_Inline |   1048576 |    342x |   1.694 ms | 0.81% |   1.679 ms | 0.82% | 624.531M |    342x |   1.538 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    422x |   1.627 ms | 1.08% |   1.612 ms | 1.09% | 650.422M |    422x |   1.467 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    340x |   1.524 ms | 0.78% |   1.509 ms | 0.78% | 694.704M |    376x |   1.402 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    308x |   1.171 ms | 0.13% |   1.156 ms | 0.11% | 906.979M |    456x |   1.147 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    302x |   1.051 ms | 0.11% |   1.037 ms | 0.10% |   1.011G |    508x |   1.028 ms |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    312x | 817.293 us | 0.12% | 802.780 us | 0.10% |   1.306G |    657x | 792.964 us |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    314x | 565.761 us | 0.91% | 551.309 us | 0.93% |   1.902G |   1103x | 470.256 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    412x | 565.207 us | 0.93% | 550.694 us | 0.94% |   1.904G |   1103x | 470.186 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    334x | 561.454 us | 0.95% | 546.920 us | 0.97% |   1.917G |   1109x | 467.266 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    302x | 452.567 us | 0.40% | 437.973 us | 0.40% |   2.394G |   1231x | 423.078 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    436x | 451.843 us | 0.43% | 437.346 us | 0.42% |   2.398G |   1212x | 422.317 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    354x | 450.129 us | 0.44% | 435.633 us | 0.43% |   2.407G |   1229x | 420.829 us |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    310x | 540.496 us | 0.81% | 525.889 us | 0.82% |   1.994G |   1128x | 456.748 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    318x | 539.270 us | 0.78% | 524.754 us | 0.78% |   1.998G |   1135x | 455.337 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    346x | 543.510 us | 1.00% | 529.028 us | 1.01% |   1.982G |   1114x | 463.122 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    308x | 524.815 us | 0.30% | 510.207 us | 0.28% |   2.055G |   1056x | 491.115 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    408x | 524.882 us | 0.42% | 510.332 us | 0.41% |   2.055G |   1054x | 490.376 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    392x | 528.320 us | 0.37% | 513.785 us | 0.35% |   2.041G |   1046x | 492.446 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    310x |   1.310 ms | 0.09% |   1.295 ms | 0.08% | 809.499M |    407x |   1.286 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    330x |   1.190 ms | 0.08% |   1.175 ms | 0.07% | 892.244M |    449x |   1.166 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    320x | 977.659 us | 0.12% | 963.176 us | 0.10% |   1.089G |    549x | 951.787 us |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    598x |   1.201 ms | 0.12% |   1.186 ms | 0.08% | 883.792M |    598x |   1.178 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    434x |   1.086 ms | 0.11% |   1.072 ms | 0.09% | 978.460M |    491x |   1.063 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    376x | 899.914 us | 0.18% | 885.232 us | 0.10% |   1.185G |    596x | 876.439 us |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    474x | 476.322 us | 0.76% | 461.776 us | 0.77% |   2.271G |   1225x | 421.835 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    328x | 476.281 us | 0.70% | 461.656 us | 0.69% |   2.271G |   1227x | 421.838 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    332x | 477.040 us | 0.65% | 462.534 us | 0.66% |   2.267G |   1225x | 422.974 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    358x | 700.870 us | 0.47% | 686.200 us | 0.48% |   1.528G |    787x | 661.714 us |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    466x | 700.747 us | 0.48% | 686.156 us | 0.49% |   1.528G |    789x | 661.723 us |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    390x | 699.954 us | 0.44% | 685.433 us | 0.45% |   1.530G |    786x | 661.155 us |      204580 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|--------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |      uFP64_native |   1048576 |    320x |  74.507 us |  2.57% |  57.228 us | 0.57% |  18.323G |  64581x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |     10x |  70.105 us |  1.04% |  55.296 us | 0.00% |  18.963G |  70587x |  16.554 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    312x | 122.378 us |  1.16% | 105.281 us | 0.98% |   9.960G |  22539x |  63.521 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    310x | 270.356 us |  1.13% | 255.921 us | 1.18% |   4.097G |   2111x | 248.390 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    326x | 137.817 us |  0.78% | 120.749 us | 0.62% |   8.684G |  17367x |  82.183 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    502x | 521.571 us |  0.48% | 506.978 us | 0.48% |   2.068G |   1049x | 496.410 us |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    398x | 159.805 us |  0.73% | 142.789 us | 0.65% |   7.344G |  13707x | 108.541 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    314x | 557.917 us |  0.29% | 543.229 us | 0.28% |   1.930G |    981x | 529.680 us |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    368x | 236.310 us |  0.55% | 219.271 us | 0.43% |   4.782G |   2730x | 185.202 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    320x | 564.995 us |  0.20% | 550.496 us | 0.18% |   1.905G |    970x | 534.305 us |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    408x | 357.382 us |  0.42% | 340.326 us | 0.30% |   3.081G |   1677x | 307.195 us |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    390x | 570.633 us |  0.23% | 556.110 us | 0.21% |   1.886G |    966x | 536.743 us |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    356x | 646.543 us |  0.25% | 629.524 us | 0.22% |   1.666G |    870x | 596.834 us |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    320x | 569.051 us |  0.22% | 554.501 us | 0.19% |   1.891G |    963x | 538.019 us |       100.00% |           0 |    PASS |
|    compact |       0% |    FP32_Expansion |   1048576 |    354x |  74.515 us |  1.21% |  57.235 us | 0.60% |  18.321G |  66678x |  20.474 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |     10x |  70.386 us |  1.11% |  55.296 us | 0.00% |  18.963G |  71301x |  16.505 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    324x |  92.670 us |  1.34% |  75.755 us | 1.37% |  13.842G |  39984x |  34.807 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    304x | 140.486 us |  1.73% | 125.979 us | 1.71% |   8.323G |  20271x |  44.705 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    308x |  98.283 us |  1.45% |  81.149 us | 1.40% |  12.922G |  30141x |  45.932 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    386x | 277.616 us |  0.89% | 263.046 us | 0.92% |   3.986G |  12435x | 100.372 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    396x | 110.810 us |  1.16% |  93.854 us | 1.05% |  11.172G |  22926x |  63.040 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    334x | 328.064 us |  0.69% | 313.338 us | 0.65% |   3.346G |  10458x | 141.216 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    314x | 153.744 us |  0.95% | 136.765 us | 0.98% |   7.667G |  14313x | 103.522 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    302x | 340.028 us |  0.58% | 325.442 us | 0.58% |   3.222G |   2678x | 196.339 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    320x | 223.631 us | 22.42% | 203.831 us | 0.81% |   5.144G |   3015x | 169.867 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    338x | 365.036 us |  0.63% | 350.427 us | 0.63% |   2.992G |   2115x | 245.541 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    574x | 355.214 us |  0.73% | 338.174 us | 0.72% |   3.101G |   1700x | 303.044 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    304x | 383.327 us |  0.62% | 368.632 us | 0.59% |   2.845G |   1768x | 293.329 us |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    506x |  74.200 us |  1.49% |  57.192 us | 0.77% |  18.334G |  66231x |  20.472 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |     10x |  69.858 us |  1.07% |  55.296 us | 0.00% |  18.963G |  73863x |  16.507 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    342x | 186.771 us |  0.70% | 169.646 us | 0.59% |   6.181G |   3959x | 128.548 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    316x | 404.306 us |  1.34% | 389.852 us | 1.38% |   2.690G |   1348x | 381.970 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    342x | 217.792 us |  0.67% | 200.615 us | 0.41% |   5.227G |   3162x | 162.852 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    418x | 865.308 us |  0.59% | 850.876 us | 0.59% |   1.232G |    617x | 842.886 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    514x | 256.300 us |  0.49% | 239.102 us | 0.42% |   4.385G |   2528x | 204.105 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    366x | 996.141 us |  0.27% | 981.619 us | 0.27% |   1.068G |    537x | 973.528 us |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    482x | 413.075 us |  0.30% | 395.895 us | 0.25% |   2.649G |   1436x | 361.082 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    372x |   1.080 ms |  0.11% |   1.066 ms | 0.10% | 983.827M |    495x |   1.058 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    310x | 656.505 us |  0.18% | 639.318 us | 0.15% |   1.640G |    865x | 604.418 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    432x |   1.112 ms |  0.11% |   1.097 ms | 0.09% | 955.581M |    481x |   1.088 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    320x |   1.202 ms |  0.12% |   1.184 ms | 0.11% | 885.288M |    456x |   1.149 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |     10x |   1.133 ms |  0.04% |   1.118 ms | 0.00% | 937.729M |    471x |   1.110 ms |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    352x |  74.406 us |  1.17% |  57.254 us | 0.52% |  18.315G |  61065x |  20.474 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |    656x |  70.415 us |  1.26% |  55.504 us | 1.48% |  18.892G |  67869x |  18.964 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    308x | 123.603 us |  1.10% | 106.741 us | 0.88% |   9.824G |  22305x |  65.530 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    386x | 347.618 us |  0.88% | 333.182 us | 0.91% |   3.147G |   1582x | 327.536 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    366x | 140.258 us |  0.92% | 123.025 us | 0.67% |   8.523G |  17484x |  85.192 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    306x | 641.468 us |  0.50% | 626.948 us | 0.51% |   1.673G |    848x | 617.934 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    360x | 179.934 us |  0.73% | 162.865 us | 0.63% |   6.438G |   3929x | 128.992 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    448x | 660.085 us |  0.23% | 645.609 us | 0.17% |   1.624G |    822x | 633.606 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    442x | 258.345 us |  0.58% | 241.253 us | 0.51% |   4.346G |   2475x | 206.779 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    304x | 666.244 us |  0.25% | 651.736 us | 0.15% |   1.609G |    816x | 638.792 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    332x | 405.298 us |  0.32% | 388.188 us | 0.27% |   2.701G |   1462x | 354.068 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    316x | 669.606 us |  0.19% | 655.023 us | 0.13% |   1.601G |    814x | 640.570 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    316x | 722.313 us |  0.22% | 705.175 us | 0.20% |   1.487G |    775x | 670.631 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    432x | 667.903 us |  0.17% | 653.507 us | 0.14% |   1.605G |    811x | 641.694 us |       100.00% |           0 |    PASS |
|    compact |       0% |       Native_FP64 |   1048576 |    596x |  74.353 us |  1.20% |  57.211 us | 0.71% |  18.328G |  65787x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |    458x |  69.660 us |  1.18% |  55.149 us | 1.18% |  19.014G |  71925x |  16.521 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    334x | 111.066 us |  0.98% |  94.098 us | 0.90% |  11.143G |  27828x |  53.224 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    318x | 239.358 us |  2.12% | 224.919 us | 2.24% |   4.662G |   2340x | 218.282 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    450x | 143.085 us |  0.87% | 126.008 us | 0.81% |   8.322G |   5726x |  88.111 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    346x | 569.356 us |  0.89% | 554.801 us | 0.91% |   1.890G |    963x | 548.651 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    558x | 175.818 us |  1.18% | 158.554 us | 0.64% |   6.613G |   4116x | 122.943 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    304x | 649.553 us |  0.33% | 635.022 us | 0.33% |   1.651G |    832x | 628.661 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    410x | 273.063 us |  0.38% | 256.017 us | 0.29% |   4.096G |   2338x | 221.106 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    354x | 655.353 us |  0.19% | 640.799 us | 0.15% |   1.636G |    821x | 633.570 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    328x | 434.247 us |  0.33% | 417.100 us | 0.25% |   2.514G |   1361x | 381.769 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    368x | 656.594 us |  0.18% | 642.043 us | 0.17% |   1.633G |    824x | 633.590 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    364x | 789.193 us |  0.19% | 772.124 us | 0.16% |   1.358G |    710x | 736.051 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    304x | 659.595 us |  0.19% | 645.059 us | 0.17% |   1.626G |    824x | 633.610 us |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |    614x |  74.424 us |  1.18% |  57.235 us | 0.64% |  18.321G |  67038x |  20.474 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    306x |  68.998 us |  1.53% |  54.515 us | 1.86% |  19.235G |  70587x |  16.518 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    308x |  79.271 us |  1.64% |  62.300 us | 1.67% |  16.831G |  67131x |  20.492 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    294x |  68.880 us |  1.60% |  54.461 us | 1.86% |  19.254G |  73863x |  16.738 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    334x |  80.209 us |  2.07% |  62.901 us | 1.41% |  16.670G |  56520x |  24.579 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    300x |  69.002 us |  1.55% |  54.546 us | 1.84% |  19.224G |  73098x |  16.788 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    570x |  80.742 us |  1.39% |  63.730 us | 1.18% |  16.453G |  49590x |  28.662 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    300x |  69.111 us |  1.52% |  54.740 us | 1.75% |  19.156G |  69987x |  16.796 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    342x |  83.118 us |  1.43% |  65.958 us | 1.33% |  15.898G |  46200x |  30.738 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    362x |  68.862 us |  1.85% |  54.579 us | 1.84% |  19.212G |  75909x |  16.803 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    410x |  85.837 us |  1.50% |  68.664 us | 1.46% |  15.271G |  41358x |  32.792 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |    336x |  69.324 us |  1.92% |  54.725 us | 1.72% |  19.161G |  72774x |  16.808 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    454x |  88.552 us |  1.15% |  71.580 us | 0.85% |  14.649G |  39471x |  34.843 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    342x |  69.281 us |  1.54% |  54.684 us | 1.76% |  19.175G |  72990x |  16.794 us |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    398x |  74.317 us |  1.14% |  57.224 us | 0.60% |  18.324G |  61908x |  20.472 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |    384x |  70.422 us |  1.35% |  55.591 us | 1.46% |  18.863G |  66678x |  18.942 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    492x | 141.054 us |  0.93% | 124.039 us | 0.83% |   8.454G |  18273x |  82.068 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    326x | 495.881 us |  1.03% | 481.418 us | 1.05% |   2.178G |   1090x | 476.239 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    322x | 175.178 us |  0.66% | 158.125 us | 0.55% |   6.631G |   4245x | 120.883 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    346x | 969.147 us |  0.56% | 954.623 us | 0.56% |   1.098G |    553x | 948.405 us |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    322x | 228.266 us |  0.47% | 211.169 us | 0.35% |   4.966G |   2905x | 177.008 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |     10x | 997.727 us |  0.05% | 983.040 us | 0.00% |   1.067G |    536x | 975.192 us |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    384x | 359.784 us |  0.41% | 342.704 us | 0.29% |   3.060G |   1675x | 309.107 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    310x |   1.003 ms |  0.12% | 988.926 us | 0.09% |   1.060G |    534x | 978.472 us |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    322x | 585.465 us |  0.27% | 568.392 us | 0.24% |   1.845G |    978x | 532.179 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    302x |   1.006 ms |  0.09% | 991.402 us | 0.08% |   1.058G |    533x | 979.269 us |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    320x |   1.091 ms |  0.13% |   1.074 ms | 0.11% | 976.069M |    502x |   1.039 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |     40x |   1.008 ms |  0.07% | 993.426 us | 0.06% |   1.056G |    532x | 981.662 us |       100.00% |        9344 |    FAIL |
|    compact |       0% |  SoftFloat_Inline |   1048576 |    358x |  74.093 us |  1.52% |  57.224 us | 0.78% |  18.324G |  66498x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |    310x |  70.473 us |  1.36% |  55.631 us | 1.59% |  18.849G |  65787x |  18.965 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    408x | 168.104 us |  0.73% | 151.118 us | 0.65% |   6.939G |   4638x | 110.161 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    328x | 458.728 us |  0.84% | 444.341 us | 0.86% |   2.360G |   1192x | 436.712 us |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |    376x | 194.745 us |  0.70% | 177.475 us | 0.61% |   5.908G |   3666x | 139.445 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    314x | 990.075 us |  0.39% | 975.603 us | 0.39% |   1.075G |    537x | 968.437 us |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    392x | 275.250 us |  0.40% | 258.237 us | 0.33% |   4.061G |   2306x | 223.173 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    342x |   1.132 ms |  0.16% |   1.117 ms | 0.16% | 938.342M |    472x |   1.110 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    382x | 420.617 us |  0.31% | 403.546 us | 0.22% |   2.598G |   1406x | 368.708 us |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    322x |   1.213 ms |  0.11% |   1.199 ms | 0.10% | 874.596M |    439x |   1.191 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |    318x | 711.795 us |  0.19% | 694.652 us | 0.15% |   1.509G |    794x | 659.226 us |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    364x |   1.244 ms |  0.09% |   1.229 ms | 0.08% | 853.036M |    428x |   1.221 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    402x |   1.332 ms |  0.18% |   1.315 ms | 0.17% | 797.450M |    408x |   1.279 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    372x |   1.266 ms |  0.11% |   1.252 ms | 0.09% | 837.645M |    421x |   1.244 ms |       100.00% |           0 |    PASS |
