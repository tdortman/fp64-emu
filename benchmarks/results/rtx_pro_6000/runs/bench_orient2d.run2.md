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
Run:  [1/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.054992ms GPU, 0.069532ms CPU, 0.02s total GPU, 0.04s total wall, 310x 
Pass: Batch: 0.008055ms GPU, 0.88s total GPU, 0.88s total wall, 109404x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.055296ms GPU, 0.070222ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.008092ms GPU, 0.95s total GPU, 0.95s total wall, 116922x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.055296ms GPU, 0.070446ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.008080ms GPU, 0.97s total GPU, 0.97s total wall, 119760x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.464919ms GPU, 0.479689ms CPU, 0.17s total GPU, 0.21s total wall, 358x 
Pass: Batch: 0.383993ms GPU, 0.52s total GPU, 0.52s total wall, 1355x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.362173ms GPU, 0.376906ms CPU, 0.13s total GPU, 0.18s total wall, 368x 
Pass: Batch: 0.288513ms GPU, 0.52s total GPU, 0.52s total wall, 1788x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.250455ms GPU, 1.265267ms CPU, 0.43s total GPU, 0.47s total wall, 340x 
Pass: Batch: 1.212841ms GPU, 0.53s total GPU, 0.53s total wall, 436x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.644439ms GPU, 0.659104ms CPU, 0.20s total GPU, 0.22s total wall, 308x 
Pass: Batch: 0.585674ms GPU, 0.52s total GPU, 0.52s total wall, 890x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.644719ms GPU, 0.659127ms CPU, 0.20s total GPU, 0.23s total wall, 316x 
Pass: Batch: 0.585672ms GPU, 0.52s total GPU, 0.52s total wall, 889x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.644676ms GPU, 0.659123ms CPU, 0.24s total GPU, 0.27s total wall, 370x 
Pass: Batch: 0.586508ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.691711ms GPU, 0.706323ms CPU, 0.24s total GPU, 0.27s total wall, 346x 
Pass: Batch: 0.667665ms GPU, 0.52s total GPU, 0.52s total wall, 782x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.691849ms GPU, 0.706408ms CPU, 0.24s total GPU, 0.27s total wall, 346x 
Pass: Batch: 0.667489ms GPU, 0.52s total GPU, 0.52s total wall, 777x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.691652ms GPU, 0.706240ms CPU, 0.33s total GPU, 0.37s total wall, 474x 
Pass: Batch: 0.667258ms GPU, 0.52s total GPU, 0.52s total wall, 780x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.461316ms GPU, 0.475742ms CPU, 0.37s total GPU, 0.43s total wall, 792x 
Pass: Batch: 0.421778ms GPU, 0.52s total GPU, 0.52s total wall, 1232x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.461196ms GPU, 0.475675ms CPU, 0.24s total GPU, 0.28s total wall, 518x 
Pass: Batch: 0.421785ms GPU, 0.52s total GPU, 0.52s total wall, 1229x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.462182ms GPU, 0.476738ms CPU, 0.19s total GPU, 0.23s total wall, 418x 
Pass: Batch: 0.423004ms GPU, 0.52s total GPU, 0.52s total wall, 1225x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.686064ms GPU, 0.700654ms CPU, 0.22s total GPU, 0.25s total wall, 322x 
Pass: Batch: 0.661775ms GPU, 0.52s total GPU, 0.52s total wall, 789x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.686203ms GPU, 0.700766ms CPU, 0.23s total GPU, 0.25s total wall, 328x 
Pass: Batch: 0.661764ms GPU, 0.52s total GPU, 0.52s total wall, 788x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.685441ms GPU, 0.699983ms CPU, 0.27s total GPU, 0.30s total wall, 396x 
Pass: Batch: 0.661172ms GPU, 0.52s total GPU, 0.52s total wall, 787x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.109736ms GPU, 1.124192ms CPU, 0.43s total GPU, 0.46s total wall, 388x 
Pass: Batch: 0.928139ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.111675ms GPU, 1.126084ms CPU, 0.46s total GPU, 0.50s total wall, 418x 
Pass: Batch: 0.928500ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.165014ms GPU, 1.179474ms CPU, 0.50s total GPU, 0.54s total wall, 432x 
Pass: Batch: 0.985712ms GPU, 0.52s total GPU, 0.52s total wall, 530x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.973657ms GPU, 0.988249ms CPU, 0.31s total GPU, 0.33s total wall, 316x 
Pass: Batch: 0.960261ms GPU, 0.52s total GPU, 0.52s total wall, 543x
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.974932ms GPU, 0.989449ms CPU, 0.40s total GPU, 0.44s total wall, 412x 
Pass: Batch: 0.961398ms GPU, 0.52s total GPU, 0.52s total wall, 542x
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.047024ms GPU, 1.061419ms CPU, 0.35s total GPU, 0.38s total wall, 336x 
Pass: Batch: 1.034360ms GPU, 0.52s total GPU, 0.52s total wall, 505x
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.564670ms GPU, 0.579152ms CPU, 0.26s total GPU, 0.29s total wall, 452x 
Pass: Batch: 0.497056ms GPU, 0.52s total GPU, 0.52s total wall, 1042x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.564670ms GPU, 0.579135ms CPU, 0.20s total GPU, 0.23s total wall, 356x 
Pass: Batch: 0.497043ms GPU, 0.52s total GPU, 0.52s total wall, 1042x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.567129ms GPU, 0.581650ms CPU, 0.20s total GPU, 0.22s total wall, 344x 
Pass: Batch: 0.499816ms GPU, 0.52s total GPU, 0.52s total wall, 1038x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.537938ms GPU, 0.552419ms CPU, 0.17s total GPU, 0.20s total wall, 322x 
Pass: Batch: 0.517958ms GPU, 0.52s total GPU, 0.52s total wall, 998x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.537836ms GPU, 0.552342ms CPU, 0.29s total GPU, 0.34s total wall, 546x 
Pass: Batch: 0.517823ms GPU, 0.52s total GPU, 0.52s total wall, 996x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.539171ms GPU, 0.553818ms CPU, 0.16s total GPU, 0.19s total wall, 302x 
Pass: Batch: 0.519952ms GPU, 0.52s total GPU, 0.52s total wall, 997x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.180967ms GPU, 0.195432ms CPU, 0.06s total GPU, 0.08s total wall, 308x 
Pass: Batch: 0.168095ms GPU, 0.50s total GPU, 0.50s total wall, 2993x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.180846ms GPU, 0.195337ms CPU, 0.05s total GPU, 0.08s total wall, 302x 
Pass: Batch: 0.168081ms GPU, 1.50s total GPU, 1.50s total wall, 8910x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.185500ms GPU, 0.199917ms CPU, 0.08s total GPU, 0.11s total wall, 408x 
Pass: Batch: 0.172491ms GPU, 0.51s total GPU, 0.51s total wall, 2935x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.337800ms GPU, 0.352307ms CPU, 0.10s total GPU, 0.13s total wall, 306x 
Pass: Batch: 0.316813ms GPU, 0.52s total GPU, 0.52s total wall, 1639x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.337700ms GPU, 0.352353ms CPU, 0.16s total GPU, 0.20s total wall, 470x 
Pass: Batch: 0.316818ms GPU, 0.51s total GPU, 0.51s total wall, 1619x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.337114ms GPU, 0.351560ms CPU, 0.12s total GPU, 0.15s total wall, 354x 
Pass: Batch: 0.316495ms GPU, 0.52s total GPU, 0.52s total wall, 1643x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.104448ms GPU, 0.119112ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.095463ms GPU, 1.48s total GPU, 1.48s total wall, 15501x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.104448ms GPU, 0.119300ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.095476ms GPU, 1.46s total GPU, 1.46s total wall, 15327x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.102857ms GPU, 0.117158ms CPU, 0.03s total GPU, 0.06s total wall, 304x 
Pass: Batch: 0.094752ms GPU, 1.48s total GPU, 1.48s total wall, 15573x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.334035ms GPU, 0.348505ms CPU, 0.10s total GPU, 0.13s total wall, 308x 
Pass: Batch: 0.313501ms GPU, 0.52s total GPU, 0.52s total wall, 1653x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.333957ms GPU, 0.348522ms CPU, 0.14s total GPU, 0.17s total wall, 412x 
Pass: Batch: 0.313444ms GPU, 0.51s total GPU, 0.51s total wall, 1642x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.333915ms GPU, 0.348471ms CPU, 0.23s total GPU, 0.29s total wall, 690x 
Pass: Batch: 0.313331ms GPU, 0.52s total GPU, 0.52s total wall, 1653x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.451130ms GPU, 0.465591ms CPU, 0.16s total GPU, 0.19s total wall, 354x 
Pass: Batch: 0.388972ms GPU, 0.52s total GPU, 0.52s total wall, 1340x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.450944ms GPU, 0.465385ms CPU, 0.14s total GPU, 0.17s total wall, 320x 
Pass: Batch: 0.389209ms GPU, 0.52s total GPU, 0.52s total wall, 1348x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.451417ms GPU, 0.465872ms CPU, 0.16s total GPU, 0.19s total wall, 356x 
Pass: Batch: 0.388679ms GPU, 0.52s total GPU, 0.52s total wall, 1332x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.493374ms GPU, 0.507809ms CPU, 0.18s total GPU, 0.21s total wall, 372x 
Pass: Batch: 0.480584ms GPU, 0.52s total GPU, 0.52s total wall, 1077x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.493286ms GPU, 0.507827ms CPU, 0.15s total GPU, 0.18s total wall, 306x 
Pass: Batch: 0.480591ms GPU, 0.52s total GPU, 0.52s total wall, 1082x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.492272ms GPU, 0.506839ms CPU, 0.16s total GPU, 0.19s total wall, 328x 
Pass: Batch: 0.479428ms GPU, 0.52s total GPU, 0.52s total wall, 1087x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.172190ms GPU, 0.186652ms CPU, 0.04s total GPU, 0.05s total wall, 212x 
Pass: Batch: 0.165237ms GPU, 1.50s total GPU, 1.50s total wall, 9069x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.172165ms GPU, 0.186631ms CPU, 0.05s total GPU, 0.08s total wall, 302x 
Pass: Batch: 0.165248ms GPU, 0.50s total GPU, 0.50s total wall, 3042x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.171681ms GPU, 0.186169ms CPU, 0.07s total GPU, 0.11s total wall, 436x 
Pass: Batch: 0.165216ms GPU, 0.51s total GPU, 0.51s total wall, 3067x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.337883ms GPU, 0.352326ms CPU, 0.13s total GPU, 0.16s total wall, 374x 
Pass: Batch: 0.318894ms GPU, 0.51s total GPU, 0.51s total wall, 1609x
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.337944ms GPU, 0.352338ms CPU, 0.14s total GPU, 0.17s total wall, 414x 
Pass: Batch: 0.318876ms GPU, 0.52s total GPU, 0.52s total wall, 1617x
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.336991ms GPU, 0.351466ms CPU, 0.12s total GPU, 0.14s total wall, 344x 
Pass: Batch: 0.318374ms GPU, 0.52s total GPU, 0.52s total wall, 1625x
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.525884ms GPU, 0.540438ms CPU, 0.16s total GPU, 0.19s total wall, 306x 
Pass: Batch: 0.456795ms GPU, 0.52s total GPU, 0.52s total wall, 1132x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.524426ms GPU, 0.538912ms CPU, 0.17s total GPU, 0.20s total wall, 332x 
Pass: Batch: 0.455292ms GPU, 0.52s total GPU, 0.52s total wall, 1133x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.529505ms GPU, 0.543958ms CPU, 0.21s total GPU, 0.24s total wall, 396x 
Pass: Batch: 0.463330ms GPU, 0.52s total GPU, 0.52s total wall, 1114x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.510669ms GPU, 0.525113ms CPU, 0.17s total GPU, 0.20s total wall, 328x 
Pass: Batch: 0.491443ms GPU, 0.52s total GPU, 0.52s total wall, 1054x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.511004ms GPU, 0.525541ms CPU, 0.19s total GPU, 0.22s total wall, 364x 
Pass: Batch: 0.490557ms GPU, 0.52s total GPU, 0.52s total wall, 1054x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.513791ms GPU, 0.528393ms CPU, 0.21s total GPU, 0.24s total wall, 408x 
Pass: Batch: 0.492506ms GPU, 0.51s total GPU, 0.51s total wall, 1042x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.680616ms GPU, 1.695225ms CPU, 0.80s total GPU, 0.84s total wall, 474x 
Pass: Batch: 1.539163ms GPU, 0.73s total GPU, 0.73s total wall, 474x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.612862ms GPU, 1.627466ms CPU, 0.68s total GPU, 0.72s total wall, 424x 
Pass: Batch: 1.470483ms GPU, 0.62s total GPU, 0.62s total wall, 424x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.513394ms GPU, 1.528012ms CPU, 0.70s total GPU, 0.74s total wall, 460x 
Pass: Batch: 1.405206ms GPU, 0.65s total GPU, 0.65s total wall, 460x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.156335ms GPU, 1.170865ms CPU, 0.41s total GPU, 0.44s total wall, 356x 
Pass: Batch: 1.146938ms GPU, 0.52s total GPU, 0.52s total wall, 456x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.037576ms GPU, 1.052041ms CPU, 0.54s total GPU, 0.58s total wall, 518x 
Pass: Batch: 1.028252ms GPU, 0.53s total GPU, 0.53s total wall, 518x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 0.802633ms GPU, 0.817185ms CPU, 0.32s total GPU, 0.35s total wall, 398x 
Pass: Batch: 0.793030ms GPU, 0.52s total GPU, 0.52s total wall, 659x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.295272ms GPU, 1.309662ms CPU, 0.47s total GPU, 0.50s total wall, 364x 
Pass: Batch: 1.285491ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.175227ms GPU, 1.189646ms CPU, 0.46s total GPU, 0.49s total wall, 388x 
Pass: Batch: 1.165809ms GPU, 0.52s total GPU, 0.52s total wall, 449x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 0.963183ms GPU, 0.977676ms CPU, 0.47s total GPU, 0.51s total wall, 490x 
Pass: Batch: 0.951783ms GPU, 0.52s total GPU, 0.52s total wall, 549x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.186452ms GPU, 1.200839ms CPU, 0.36s total GPU, 0.38s total wall, 300x 
Pass: Batch: 1.177960ms GPU, 0.52s total GPU, 0.52s total wall, 444x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.071670ms GPU, 1.086089ms CPU, 0.41s total GPU, 0.44s total wall, 378x 
Pass: Batch: 1.063233ms GPU, 0.52s total GPU, 0.52s total wall, 492x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 0.885041ms GPU, 0.899519ms CPU, 0.51s total GPU, 0.56s total wall, 574x 
Pass: Batch: 0.876403ms GPU, 0.52s total GPU, 0.52s total wall, 596x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.551898ms GPU, 0.566317ms CPU, 0.19s total GPU, 0.22s total wall, 352x 
Pass: Batch: 0.469180ms GPU, 0.52s total GPU, 0.52s total wall, 1103x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.551176ms GPU, 0.565665ms CPU, 0.20s total GPU, 0.23s total wall, 364x 
Pass: Batch: 0.469463ms GPU, 0.52s total GPU, 0.52s total wall, 1104x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.547124ms GPU, 0.561620ms CPU, 0.23s total GPU, 0.27s total wall, 422x 
Pass: Batch: 0.466297ms GPU, 0.52s total GPU, 0.52s total wall, 1114x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.437510ms GPU, 0.451982ms CPU, 0.15s total GPU, 0.18s total wall, 348x 
Pass: Batch: 0.422952ms GPU, 0.52s total GPU, 0.52s total wall, 1225x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.436941ms GPU, 0.451423ms CPU, 0.19s total GPU, 0.22s total wall, 428x 
Pass: Batch: 0.422334ms GPU, 0.52s total GPU, 0.52s total wall, 1225x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.435454ms GPU, 0.449963ms CPU, 0.13s total GPU, 0.16s total wall, 304x 
Pass: Batch: 0.420699ms GPU, 0.52s total GPU, 0.52s total wall, 1226x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.647418ms GPU, 0.661861ms CPU, 0.20s total GPU, 0.23s total wall, 308x 
Pass: Batch: 0.586270ms GPU, 0.52s total GPU, 0.52s total wall, 884x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.647026ms GPU, 0.661472ms CPU, 0.21s total GPU, 0.23s total wall, 320x 
Pass: Batch: 0.585304ms GPU, 0.52s total GPU, 0.52s total wall, 892x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.651537ms GPU, 0.666040ms CPU, 0.23s total GPU, 0.26s total wall, 352x 
Pass: Batch: 0.589471ms GPU, 0.52s total GPU, 0.52s total wall, 884x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 0.564598ms GPU, 0.579125ms CPU, 0.20s total GPU, 0.23s total wall, 358x 
Pass: Batch: 0.546975ms GPU, 0.52s total GPU, 0.52s total wall, 946x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.562650ms GPU, 0.577154ms CPU, 0.21s total GPU, 0.24s total wall, 370x 
Pass: Batch: 0.545255ms GPU, 0.52s total GPU, 0.52s total wall, 949x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.566775ms GPU, 0.581187ms CPU, 0.18s total GPU, 0.21s total wall, 320x 
Pass: Batch: 0.549784ms GPU, 0.52s total GPU, 0.52s total wall, 941x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.719136ms GPU, 0.733567ms CPU, 0.26s total GPU, 0.29s total wall, 360x 
Pass: Batch: 0.625275ms GPU, 0.52s total GPU, 0.52s total wall, 834x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.718990ms GPU, 0.733494ms CPU, 0.26s total GPU, 0.29s total wall, 362x 
Pass: Batch: 0.623542ms GPU, 0.52s total GPU, 0.52s total wall, 835x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.711982ms GPU, 0.726481ms CPU, 0.26s total GPU, 0.29s total wall, 370x 
Pass: Batch: 0.615658ms GPU, 0.52s total GPU, 0.52s total wall, 846x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.579483ms GPU, 0.594033ms CPU, 0.27s total GPU, 0.31s total wall, 470x 
Pass: Batch: 0.563373ms GPU, 0.52s total GPU, 0.52s total wall, 919x
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.577619ms GPU, 0.592070ms CPU, 0.19s total GPU, 0.22s total wall, 336x 
Pass: Batch: 0.561668ms GPU, 0.52s total GPU, 0.52s total wall, 922x
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.572593ms GPU, 0.587094ms CPU, 0.22s total GPU, 0.26s total wall, 392x 
Pass: Batch: 0.556876ms GPU, 0.52s total GPU, 0.52s total wall, 929x
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.612643ms GPU, 0.627046ms CPU, 0.21s total GPU, 0.24s total wall, 346x 
Pass: Batch: 0.608456ms GPU, 0.52s total GPU, 0.52s total wall, 860x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.613343ms GPU, 0.627761ms CPU, 0.19s total GPU, 0.21s total wall, 302x 
Pass: Batch: 0.608881ms GPU, 0.52s total GPU, 0.52s total wall, 857x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.613513ms GPU, 0.627873ms CPU, 0.22s total GPU, 0.26s total wall, 366x 
Pass: Batch: 0.608885ms GPU, 0.52s total GPU, 0.52s total wall, 857x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.633794ms GPU, 0.648282ms CPU, 0.19s total GPU, 0.22s total wall, 300x 
Pass: Batch: 0.618497ms GPU, 0.52s total GPU, 0.52s total wall, 842x
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.633769ms GPU, 0.648300ms CPU, 0.19s total GPU, 0.22s total wall, 302x 
Pass: Batch: 0.618490ms GPU, 0.52s total GPU, 0.52s total wall, 843x
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.633634ms GPU, 0.648105ms CPU, 0.21s total GPU, 0.23s total wall, 326x 
Pass: Batch: 0.618500ms GPU, 0.52s total GPU, 0.52s total wall, 844x
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.057185ms GPU, 0.074395ms CPU, 0.02s total GPU, 0.05s total wall, 348x 
Pass: Batch: 0.020474ms GPU, 1.20s total GPU, 1.20s total wall, 58809x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.054441ms GPU, 0.068863ms CPU, 0.02s total GPU, 0.06s total wall, 456x 
Pass: Batch: 0.016519ms GPU, 1.19s total GPU, 1.19s total wall, 72243x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.062449ms GPU, 0.079439ms CPU, 0.02s total GPU, 0.05s total wall, 348x 
Pass: Batch: 0.020493ms GPU, 1.21s total GPU, 1.21s total wall, 59163x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.054554ms GPU, 0.068932ms CPU, 0.02s total GPU, 0.05s total wall, 388x 
Pass: Batch: 0.016737ms GPU, 1.18s total GPU, 1.18s total wall, 70791x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.062921ms GPU, 0.079740ms CPU, 0.03s total GPU, 0.07s total wall, 462x 
Pass: Batch: 0.024578ms GPU, 1.26s total GPU, 1.26s total wall, 51450x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.054583ms GPU, 0.069086ms CPU, 0.02s total GPU, 0.04s total wall, 314x 
Pass: Batch: 0.016789ms GPU, 1.25s total GPU, 1.25s total wall, 74532x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.063738ms GPU, 0.080777ms CPU, 0.03s total GPU, 0.08s total wall, 524x 
Pass: Batch: 0.028661ms GPU, 1.37s total GPU, 1.37s total wall, 47718x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.054659ms GPU, 0.069195ms CPU, 0.02s total GPU, 0.04s total wall, 306x 
Pass: Batch: 0.016794ms GPU, 1.21s total GPU, 1.21s total wall, 72135x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.065850ms GPU, 0.082888ms CPU, 0.02s total GPU, 0.06s total wall, 372x 
Pass: Batch: 0.030737ms GPU, 1.40s total GPU, 1.40s total wall, 45687x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.054527ms GPU, 0.068904ms CPU, 0.02s total GPU, 0.06s total wall, 412x 
Pass: Batch: 0.016800ms GPU, 1.20s total GPU, 1.20s total wall, 71301x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.068724ms GPU, 0.085655ms CPU, 0.02s total GPU, 0.05s total wall, 354x 
Pass: Batch: 0.032791ms GPU, 1.35s total GPU, 1.35s total wall, 41151x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.054548ms GPU, 0.068931ms CPU, 0.02s total GPU, 0.06s total wall, 390x 
Pass: Batch: 0.016805ms GPU, 1.19s total GPU, 1.19s total wall, 70893x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.071578ms GPU, 0.088564ms CPU, 0.02s total GPU, 0.05s total wall, 308x 
Pass: Batch: 0.034844ms GPU, 1.37s total GPU, 1.37s total wall, 39315x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.054622ms GPU, 0.069079ms CPU, 0.02s total GPU, 0.05s total wall, 360x 
Pass: Batch: 0.016794ms GPU, 1.23s total GPU, 1.23s total wall, 73098x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.057239ms GPU, 0.074187ms CPU, 0.03s total GPU, 0.07s total wall, 506x 
Pass: Batch: 0.020473ms GPU, 1.39s total GPU, 1.39s total wall, 67776x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.055208ms GPU, 0.069592ms CPU, 0.00s total GPU, 0.01s total wall, 54x 
Pass: Batch: 0.016518ms GPU, 1.21s total GPU, 1.21s total wall, 73314x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.075686ms GPU, 0.092493ms CPU, 0.03s total GPU, 0.07s total wall, 392x 
Pass: Batch: 0.034806ms GPU, 1.44s total GPU, 1.44s total wall, 41289x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.126234ms GPU, 0.140700ms CPU, 0.04s total GPU, 0.08s total wall, 320x 
Pass: Batch: 0.044703ms GPU, 0.89s total GPU, 0.89s total wall, 19869x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.080881ms GPU, 0.097789ms CPU, 0.02s total GPU, 0.06s total wall, 306x 
Pass: Batch: 0.045975ms GPU, 1.40s total GPU, 1.40s total wall, 30438x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.263060ms GPU, 0.277644ms CPU, 0.10s total GPU, 0.15s total wall, 382x 
Pass: Batch: 0.100515ms GPU, 1.25s total GPU, 1.25s total wall, 12471x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.093947ms GPU, 0.110849ms CPU, 0.03s total GPU, 0.07s total wall, 312x 
Pass: Batch: 0.063072ms GPU, 1.45s total GPU, 1.45s total wall, 22917x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.313585ms GPU, 0.328285ms CPU, 0.10s total GPU, 0.14s total wall, 322x 
Pass: Batch: 0.141228ms GPU, 1.46s total GPU, 1.46s total wall, 10344x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.136653ms GPU, 0.153442ms CPU, 0.07s total GPU, 0.13s total wall, 484x 
Pass: Batch: 0.103469ms GPU, 1.48s total GPU, 1.48s total wall, 14346x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.325712ms GPU, 0.340523ms CPU, 0.12s total GPU, 0.16s total wall, 356x 
Pass: Batch: 0.196453ms GPU, 0.52s total GPU, 0.52s total wall, 2655x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.203841ms GPU, 0.220839ms CPU, 0.09s total GPU, 0.14s total wall, 436x 
Pass: Batch: 0.169882ms GPU, 0.51s total GPU, 0.51s total wall, 2989x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.350507ms GPU, 0.365017ms CPU, 0.11s total GPU, 0.15s total wall, 318x 
Pass: Batch: 0.245550ms GPU, 0.52s total GPU, 0.52s total wall, 2125x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.337800ms GPU, 0.354836ms CPU, 0.12s total GPU, 0.16s total wall, 346x 
Pass: Batch: 0.302833ms GPU, 0.51s total GPU, 0.51s total wall, 1697x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.368492ms GPU, 0.383209ms CPU, 0.12s total GPU, 0.17s total wall, 332x 
Pass: Batch: 0.293307ms GPU, 0.52s total GPU, 0.52s total wall, 1776x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.057227ms GPU, 0.074065ms CPU, 0.02s total GPU, 0.06s total wall, 396x 
Pass: Batch: 0.020473ms GPU, 1.23s total GPU, 1.23s total wall, 60099x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.055461ms GPU, 0.070226ms CPU, 0.02s total GPU, 0.05s total wall, 336x 
Pass: Batch: 0.018946ms GPU, 1.27s total GPU, 1.27s total wall, 66858x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.124134ms GPU, 0.141283ms CPU, 0.04s total GPU, 0.07s total wall, 344x 
Pass: Batch: 0.082068ms GPU, 0.50s total GPU, 0.50s total wall, 6102x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.481110ms GPU, 0.495525ms CPU, 0.18s total GPU, 0.23s total wall, 380x 
Pass: Batch: 0.476284ms GPU, 0.53s total GPU, 0.53s total wall, 1114x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.157755ms GPU, 0.174620ms CPU, 0.05s total GPU, 0.08s total wall, 308x 
Pass: Batch: 0.120899ms GPU, 0.50s total GPU, 0.50s total wall, 4150x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.954178ms GPU, 0.968683ms CPU, 0.32s total GPU, 0.36s total wall, 334x 
Pass: Batch: 0.948477ms GPU, 0.53s total GPU, 0.53s total wall, 555x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.211013ms GPU, 0.228177ms CPU, 0.08s total GPU, 0.11s total wall, 372x 
Pass: Batch: 0.176948ms GPU, 0.52s total GPU, 0.52s total wall, 2911x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.981636ms GPU, 0.996040ms CPU, 0.30s total GPU, 0.33s total wall, 302x 
Pass: Batch: 0.975126ms GPU, 0.52s total GPU, 0.52s total wall, 537x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.342747ms GPU, 0.359726ms CPU, 0.11s total GPU, 0.14s total wall, 328x 
Pass: Batch: 0.308454ms GPU, 0.52s total GPU, 0.52s total wall, 1676x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.987136ms GPU, 1.001624ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.977427ms GPU, 0.52s total GPU, 0.52s total wall, 534x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.567182ms GPU, 0.584260ms CPU, 0.19s total GPU, 0.21s total wall, 328x 
Pass: Batch: 0.532089ms GPU, 0.52s total GPU, 0.52s total wall, 979x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.991325ms GPU, 1.005921ms CPU, 0.02s total GPU, 0.02s total wall, 22x 
Pass: Batch: 0.979266ms GPU, 0.52s total GPU, 0.52s total wall, 534x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.074197ms GPU, 1.091282ms CPU, 0.33s total GPU, 0.35s total wall, 304x 
Pass: Batch: 1.038496ms GPU, 0.52s total GPU, 0.52s total wall, 503x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 0.993334ms GPU, 1.007899ms CPU, 0.47s total GPU, 0.51s total wall, 476x 
Pass: Batch: 0.981639ms GPU, 0.52s total GPU, 0.52s total wall, 532x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.057257ms GPU, 0.074331ms CPU, 0.02s total GPU, 0.05s total wall, 352x 
Pass: Batch: 0.020473ms GPU, 1.40s total GPU, 1.40s total wall, 68244x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.055550ms GPU, 0.070468ms CPU, 0.02s total GPU, 0.06s total wall, 426x 
Pass: Batch: 0.018947ms GPU, 1.23s total GPU, 1.23s total wall, 64923x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.151483ms GPU, 0.168538ms CPU, 0.06s total GPU, 0.10s total wall, 412x 
Pass: Batch: 0.110194ms GPU, 0.50s total GPU, 0.50s total wall, 4558x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.444957ms GPU, 0.459474ms CPU, 0.17s total GPU, 0.22s total wall, 386x 
Pass: Batch: 0.436404ms GPU, 0.51s total GPU, 0.51s total wall, 1164x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.177544ms GPU, 0.194623ms CPU, 0.08s total GPU, 0.11s total wall, 432x 
Pass: Batch: 0.139447ms GPU, 0.51s total GPU, 0.51s total wall, 3647x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.975545ms GPU, 0.990059ms CPU, 0.42s total GPU, 0.47s total wall, 432x 
Pass: Batch: 0.968272ms GPU, 0.53s total GPU, 0.53s total wall, 543x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.258276ms GPU, 0.275280ms CPU, 0.08s total GPU, 0.11s total wall, 320x 
Pass: Batch: 0.223162ms GPU, 0.52s total GPU, 0.52s total wall, 2318x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 1.117354ms GPU, 1.131827ms CPU, 0.34s total GPU, 0.37s total wall, 302x 
Pass: Batch: 1.109894ms GPU, 0.52s total GPU, 0.52s total wall, 471x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 0.403605ms GPU, 0.420862ms CPU, 0.12s total GPU, 0.15s total wall, 304x 
Pass: Batch: 0.368708ms GPU, 0.52s total GPU, 0.52s total wall, 1404x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.199314ms GPU, 1.213819ms CPU, 0.36s total GPU, 0.40s total wall, 302x 
Pass: Batch: 1.191121ms GPU, 0.52s total GPU, 0.52s total wall, 440x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 0.694596ms GPU, 0.711769ms CPU, 0.27s total GPU, 0.30s total wall, 388x 
Pass: Batch: 0.659196ms GPU, 0.52s total GPU, 0.52s total wall, 788x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 1.229278ms GPU, 1.243829ms CPU, 0.44s total GPU, 0.47s total wall, 356x 
Pass: Batch: 1.220909ms GPU, 0.52s total GPU, 0.52s total wall, 429x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.314726ms GPU, 1.331980ms CPU, 0.56s total GPU, 0.60s total wall, 426x 
Pass: Batch: 1.279298ms GPU, 0.54s total GPU, 0.55s total wall, 426x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.251765ms GPU, 1.266211ms CPU, 0.39s total GPU, 0.41s total wall, 308x 
Pass: Batch: 1.244038ms GPU, 0.52s total GPU, 0.52s total wall, 421x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.057169ms GPU, 0.074189ms CPU, 0.02s total GPU, 0.06s total wall, 390x 
Pass: Batch: 0.020473ms GPU, 1.30s total GPU, 1.30s total wall, 63501x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.055230ms GPU, 0.069725ms CPU, 0.01s total GPU, 0.01s total wall, 98x 
Pass: Batch: 0.016505ms GPU, 1.20s total GPU, 1.20s total wall, 72882x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.169582ms GPU, 0.186627ms CPU, 0.07s total GPU, 0.11s total wall, 424x 
Pass: Batch: 0.128529ms GPU, 0.51s total GPU, 0.51s total wall, 3971x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.389015ms GPU, 0.403479ms CPU, 0.12s total GPU, 0.16s total wall, 312x 
Pass: Batch: 0.381714ms GPU, 0.51s total GPU, 0.51s total wall, 1349x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.200691ms GPU, 0.217668ms CPU, 0.08s total GPU, 0.11s total wall, 380x 
Pass: Batch: 0.162889ms GPU, 0.51s total GPU, 0.51s total wall, 3122x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.851026ms GPU, 0.865576ms CPU, 0.28s total GPU, 0.32s total wall, 326x 
Pass: Batch: 0.843216ms GPU, 0.53s total GPU, 0.53s total wall, 624x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.239064ms GPU, 0.256111ms CPU, 0.11s total GPU, 0.15s total wall, 468x 
Pass: Batch: 0.204152ms GPU, 0.52s total GPU, 0.52s total wall, 2535x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 0.981402ms GPU, 0.995948ms CPU, 0.30s total GPU, 0.34s total wall, 310x 
Pass: Batch: 0.973386ms GPU, 0.52s total GPU, 0.52s total wall, 538x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.395966ms GPU, 0.413031ms CPU, 0.15s total GPU, 0.18s total wall, 382x 
Pass: Batch: 0.361984ms GPU, 0.52s total GPU, 0.52s total wall, 1430x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.067269ms GPU, 1.081766ms CPU, 0.33s total GPU, 0.36s total wall, 306x 
Pass: Batch: 1.058428ms GPU, 0.52s total GPU, 0.52s total wall, 494x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.640308ms GPU, 0.657460ms CPU, 0.24s total GPU, 0.27s total wall, 374x 
Pass: Batch: 0.604546ms GPU, 0.52s total GPU, 0.52s total wall, 859x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.097728ms GPU, 1.112354ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.088237ms GPU, 0.52s total GPU, 0.52s total wall, 481x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.184454ms GPU, 1.201603ms CPU, 0.41s total GPU, 0.45s total wall, 350x 
Pass: Batch: 1.149177ms GPU, 0.52s total GPU, 0.52s total wall, 456x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.117849ms GPU, 1.132283ms CPU, 0.26s total GPU, 0.28s total wall, 230x 
Pass: Batch: 1.109525ms GPU, 0.52s total GPU, 0.52s total wall, 471x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.057222ms GPU, 0.074302ms CPU, 0.02s total GPU, 0.05s total wall, 356x 
Pass: Batch: 0.020473ms GPU, 1.41s total GPU, 1.41s total wall, 69105x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.055296ms GPU, 0.069929ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.016557ms GPU, 1.21s total GPU, 1.21s total wall, 73098x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.105236ms GPU, 0.122204ms CPU, 0.04s total GPU, 0.07s total wall, 388x 
Pass: Batch: 0.063521ms GPU, 1.45s total GPU, 1.45s total wall, 22854x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.256346ms GPU, 0.270856ms CPU, 0.08s total GPU, 0.12s total wall, 302x 
Pass: Batch: 0.248328ms GPU, 0.52s total GPU, 0.52s total wall, 2092x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.120822ms GPU, 0.137862ms CPU, 0.04s total GPU, 0.07s total wall, 322x 
Pass: Batch: 0.082337ms GPU, 1.49s total GPU, 1.49s total wall, 18120x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 0.506973ms GPU, 0.521542ms CPU, 0.20s total GPU, 0.25s total wall, 396x 
Pass: Batch: 0.497004ms GPU, 0.52s total GPU, 0.52s total wall, 1051x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.142775ms GPU, 0.159850ms CPU, 0.04s total GPU, 0.07s total wall, 306x 
Pass: Batch: 0.108601ms GPU, 0.50s total GPU, 0.50s total wall, 4631x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 0.544603ms GPU, 0.559211ms CPU, 0.22s total GPU, 0.27s total wall, 410x 
Pass: Batch: 0.530275ms GPU, 0.52s total GPU, 0.52s total wall, 978x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.219073ms GPU, 0.236074ms CPU, 0.08s total GPU, 0.11s total wall, 344x 
Pass: Batch: 0.185152ms GPU, 0.51s total GPU, 0.51s total wall, 2753x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 0.550425ms GPU, 0.564912ms CPU, 0.31s total GPU, 0.38s total wall, 570x 
Pass: Batch: 0.534318ms GPU, 0.52s total GPU, 0.52s total wall, 971x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 0.339928ms GPU, 0.356948ms CPU, 0.14s total GPU, 0.17s total wall, 398x 
Pass: Batch: 0.307097ms GPU, 0.52s total GPU, 0.52s total wall, 1686x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 0.555869ms GPU, 0.570464ms CPU, 0.17s total GPU, 0.20s total wall, 302x 
Pass: Batch: 0.536656ms GPU, 0.52s total GPU, 0.52s total wall, 964x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 0.629298ms GPU, 0.646335ms CPU, 0.20s total GPU, 0.22s total wall, 310x 
Pass: Batch: 0.596617ms GPU, 0.52s total GPU, 0.52s total wall, 875x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 0.554565ms GPU, 0.569161ms CPU, 0.20s total GPU, 0.24s total wall, 368x 
Pass: Batch: 0.537873ms GPU, 0.52s total GPU, 0.52s total wall, 961x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.057219ms GPU, 0.074281ms CPU, 0.02s total GPU, 0.05s total wall, 332x 
Pass: Batch: 0.020474ms GPU, 1.35s total GPU, 1.35s total wall, 66051x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.055296ms GPU, 0.070355ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018931ms GPU, 1.24s total GPU, 1.24s total wall, 65439x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.106711ms GPU, 0.123825ms CPU, 0.04s total GPU, 0.07s total wall, 366x 
Pass: Batch: 0.065535ms GPU, 1.49s total GPU, 1.49s total wall, 22665x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.333483ms GPU, 0.348051ms CPU, 0.11s total GPU, 0.15s total wall, 324x 
Pass: Batch: 0.327783ms GPU, 0.52s total GPU, 0.52s total wall, 1579x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.123017ms GPU, 0.140116ms CPU, 0.07s total GPU, 0.12s total wall, 566x 
Pass: Batch: 0.085130ms GPU, 0.51s total GPU, 0.51s total wall, 5950x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.626954ms GPU, 0.641553ms CPU, 0.20s total GPU, 0.24s total wall, 316x 
Pass: Batch: 0.617610ms GPU, 0.52s total GPU, 0.52s total wall, 846x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.162688ms GPU, 0.179701ms CPU, 0.05s total GPU, 0.08s total wall, 332x 
Pass: Batch: 0.128974ms GPU, 0.51s total GPU, 0.51s total wall, 3926x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.645552ms GPU, 0.659962ms CPU, 0.20s total GPU, 0.24s total wall, 308x 
Pass: Batch: 0.633558ms GPU, 0.52s total GPU, 0.52s total wall, 821x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.241278ms GPU, 0.258316ms CPU, 0.10s total GPU, 0.13s total wall, 396x 
Pass: Batch: 0.206823ms GPU, 0.51s total GPU, 0.51s total wall, 2481x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.651580ms GPU, 0.666156ms CPU, 0.16s total GPU, 0.18s total wall, 240x 
Pass: Batch: 0.638669ms GPU, 0.52s total GPU, 0.52s total wall, 817x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.388211ms GPU, 0.405241ms CPU, 0.12s total GPU, 0.15s total wall, 312x 
Pass: Batch: 0.354038ms GPU, 0.52s total GPU, 0.52s total wall, 1462x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 0.654873ms GPU, 0.669364ms CPU, 0.22s total GPU, 0.26s total wall, 340x 
Pass: Batch: 0.640582ms GPU, 0.52s total GPU, 0.52s total wall, 814x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.705129ms GPU, 0.722138ms CPU, 0.28s total GPU, 0.32s total wall, 398x 
Pass: Batch: 0.670653ms GPU, 0.52s total GPU, 0.52s total wall, 778x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.653544ms GPU, 0.668176ms CPU, 0.25s total GPU, 0.28s total wall, 376x 
Pass: Batch: 0.641615ms GPU, 0.52s total GPU, 0.52s total wall, 813x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.057222ms GPU, 0.074239ms CPU, 0.02s total GPU, 0.05s total wall, 370x 
Pass: Batch: 0.020473ms GPU, 1.31s total GPU, 1.31s total wall, 63912x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.055180ms GPU, 0.069709ms CPU, 0.02s total GPU, 0.06s total wall, 398x 
Pass: Batch: 0.016516ms GPU, 1.26s total GPU, 1.26s total wall, 76497x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.094107ms GPU, 0.111145ms CPU, 0.04s total GPU, 0.07s total wall, 396x 
Pass: Batch: 0.053228ms GPU, 0.50s total GPU, 0.50s total wall, 9463x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.225284ms GPU, 0.239731ms CPU, 0.08s total GPU, 0.12s total wall, 336x 
Pass: Batch: 0.218463ms GPU, 1.49s total GPU, 1.49s total wall, 6819x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.126078ms GPU, 0.143214ms CPU, 0.04s total GPU, 0.07s total wall, 352x 
Pass: Batch: 0.088111ms GPU, 1.49s total GPU, 1.49s total wall, 16965x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.554759ms GPU, 0.569231ms CPU, 0.19s total GPU, 0.24s total wall, 346x 
Pass: Batch: 0.548393ms GPU, 0.52s total GPU, 0.52s total wall, 950x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.158567ms GPU, 0.175498ms CPU, 0.06s total GPU, 0.09s total wall, 374x 
Pass: Batch: 0.122943ms GPU, 0.50s total GPU, 0.50s total wall, 4103x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.634894ms GPU, 0.649405ms CPU, 0.20s total GPU, 0.24s total wall, 308x 
Pass: Batch: 0.628498ms GPU, 0.52s total GPU, 0.52s total wall, 833x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.256004ms GPU, 0.273268ms CPU, 0.10s total GPU, 0.13s total wall, 380x 
Pass: Batch: 0.221112ms GPU, 0.52s total GPU, 0.52s total wall, 2341x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.640837ms GPU, 0.655363ms CPU, 0.19s total GPU, 0.23s total wall, 302x 
Pass: Batch: 0.633596ms GPU, 0.52s total GPU, 0.52s total wall, 824x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.417103ms GPU, 0.434152ms CPU, 0.13s total GPU, 0.16s total wall, 322x 
Pass: Batch: 0.381738ms GPU, 0.52s total GPU, 0.52s total wall, 1357x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.642035ms GPU, 0.656546ms CPU, 0.19s total GPU, 0.23s total wall, 302x 
Pass: Batch: 0.633574ms GPU, 0.52s total GPU, 0.52s total wall, 822x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.772111ms GPU, 0.789094ms CPU, 0.31s total GPU, 0.34s total wall, 400x 
Pass: Batch: 0.736017ms GPU, 0.52s total GPU, 0.52s total wall, 710x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.644973ms GPU, 0.659423ms CPU, 0.20s total GPU, 0.22s total wall, 306x 
Pass: Batch: 0.633591ms GPU, 0.52s total GPU, 0.52s total wall, 824x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |        Int128_Bounded |   1048576 |    310x |  69.532 us | 1.66% |  54.992 us | 1.41% |  19.068G | 109404x |   8.055 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |     10x |  70.222 us | 1.37% |  55.296 us | 0.00% |  18.963G | 116922x |   8.092 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |     10x |  70.446 us | 1.28% |  55.296 us | 0.00% |  18.963G | 119760x |   8.080 us |      931956 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |    358x | 479.689 us | 0.54% | 464.919 us | 0.55% |   2.255G |   1355x | 383.993 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    368x | 376.906 us | 0.62% | 362.173 us | 0.62% |   2.895G |   1788x | 288.513 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    340x |   1.265 ms | 0.75% |   1.250 ms | 0.77% | 838.556M |    436x |   1.213 ms |      931956 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    308x | 659.104 us | 1.45% | 644.439 us | 1.47% |   1.627G |    890x | 585.674 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    316x | 659.127 us | 1.44% | 644.719 us | 1.47% |   1.626G |    889x | 585.672 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    370x | 659.123 us | 1.47% | 644.676 us | 1.50% |   1.627G |    887x | 586.508 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    346x | 706.323 us | 0.37% | 691.711 us | 0.37% |   1.516G |    782x | 667.665 us |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    346x | 706.408 us | 0.38% | 691.849 us | 0.38% |   1.516G |    777x | 667.489 us |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    474x | 706.240 us | 0.38% | 691.652 us | 0.37% |   1.516G |    780x | 667.258 us |      425368 |    FAIL |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    792x | 475.742 us | 0.59% | 461.316 us | 0.59% |   2.273G |   1232x | 421.778 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    518x | 475.675 us | 0.59% | 461.196 us | 0.58% |   2.274G |   1229x | 421.785 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    418x | 476.738 us | 0.52% | 462.182 us | 0.53% |   2.269G |   1225x | 423.004 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    322x | 700.654 us | 0.44% | 686.064 us | 0.45% |   1.528G |    789x | 661.775 us |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    328x | 700.766 us | 0.46% | 686.203 us | 0.47% |   1.528G |    788x | 661.764 us |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    396x | 699.983 us | 0.44% | 685.441 us | 0.45% |   1.530G |    787x | 661.172 us |      204580 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    388x |   1.124 ms | 1.10% |   1.110 ms | 1.11% | 944.888M |    562x | 928.139 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    418x |   1.126 ms | 1.04% |   1.112 ms | 1.06% | 943.240M |    562x | 928.500 us |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    432x |   1.179 ms | 1.18% |   1.165 ms | 1.20% | 900.054M |    530x | 985.712 us |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    316x | 988.249 us | 0.12% | 973.657 us | 0.10% |   1.077G |    543x | 960.261 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    412x | 989.449 us | 0.07% | 974.932 us | 0.05% |   1.076G |    542x | 961.398 us |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    336x |   1.061 ms | 0.10% |   1.047 ms | 0.08% |   1.001G |    505x |   1.034 ms |           0 |    PASS |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    452x | 579.152 us | 0.44% | 564.670 us | 0.45% |   1.857G |   1042x | 497.056 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    356x | 579.135 us | 0.50% | 564.670 us | 0.52% |   1.857G |   1042x | 497.043 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    344x | 581.650 us | 0.56% | 567.129 us | 0.57% |   1.849G |   1038x | 499.816 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    322x | 552.419 us | 0.23% | 537.938 us | 0.19% |   1.949G |    998x | 517.958 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    546x | 552.342 us | 0.21% | 537.836 us | 0.19% |   1.950G |    996x | 517.823 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    302x | 553.818 us | 0.27% | 539.171 us | 0.17% |   1.945G |    997x | 519.952 us |         442 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    308x | 195.432 us | 0.80% | 180.967 us | 0.82% |   5.794G |   2993x | 168.095 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    302x | 195.337 us | 0.88% | 180.846 us | 0.82% |   5.798G |   8910x | 168.081 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    408x | 199.917 us | 0.62% | 185.500 us | 0.59% |   5.653G |   2935x | 172.491 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    306x | 352.307 us | 0.49% | 337.800 us | 0.47% |   3.104G |   1639x | 316.813 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    470x | 352.353 us | 0.50% | 337.700 us | 0.46% |   3.105G |   1619x | 316.818 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    354x | 351.560 us | 0.47% | 337.114 us | 0.47% |   3.110G |   1643x | 316.495 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |     10x | 119.112 us | 0.40% | 104.448 us | 0.00% |  10.039G |  15501x |  95.463 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |     10x | 119.300 us | 0.77% | 104.448 us | 0.00% |  10.039G |  15327x |  95.476 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    304x | 117.158 us | 0.93% | 102.857 us | 0.85% |  10.194G |  15573x |  94.752 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    308x | 348.505 us | 0.44% | 334.035 us | 0.42% |   3.139G |   1653x | 313.501 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    412x | 348.522 us | 0.64% | 333.957 us | 0.42% |   3.140G |   1642x | 313.444 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    690x | 348.471 us | 0.50% | 333.915 us | 0.45% |   3.140G |   1653x | 313.331 us |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |    354x | 465.591 us | 0.84% | 451.130 us | 0.86% |   2.324G |   1340x | 388.972 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    320x | 465.385 us | 0.91% | 450.944 us | 0.93% |   2.325G |   1348x | 389.209 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    356x | 465.872 us | 0.82% | 451.417 us | 0.84% |   2.323G |   1332x | 388.679 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    372x | 507.809 us | 0.52% | 493.374 us | 0.51% |   2.125G |   1077x | 480.584 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    306x | 507.827 us | 0.50% | 493.286 us | 0.51% |   2.126G |   1082x | 480.591 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    328x | 506.839 us | 0.50% | 492.272 us | 0.49% |   2.130G |   1087x | 479.428 us |      931956 |    FAIL |
|            Random | inline |              DF64_48b |   1048576 |    212x | 186.652 us | 0.48% | 172.190 us | 0.33% |   6.090G |   9069x | 165.237 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    302x | 186.631 us | 0.42% | 172.165 us | 0.30% |   6.091G |   3042x | 165.248 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |    436x | 186.169 us | 0.51% | 171.681 us | 0.47% |   6.108G |   3067x | 165.216 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    374x | 352.326 us | 0.51% | 337.883 us | 0.50% |   3.103G |   1609x | 318.894 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    414x | 352.338 us | 0.50% | 337.944 us | 0.49% |   3.103G |   1617x | 318.876 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    344x | 351.466 us | 0.49% | 336.991 us | 0.47% |   3.112G |   1625x | 318.374 us |      931956 |    FAIL |
|            Random | inline |            uFP64_fast |   1048576 |    306x | 540.438 us | 0.78% | 525.884 us | 0.80% |   1.994G |   1132x | 456.795 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    332x | 538.912 us | 0.78% | 524.426 us | 0.79% |   1.999G |   1133x | 455.292 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    396x | 543.958 us | 0.98% | 529.505 us | 1.01% |   1.980G |   1114x | 463.330 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    328x | 525.113 us | 0.32% | 510.669 us | 0.30% |   2.053G |   1054x | 491.443 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    364x | 525.541 us | 0.44% | 511.004 us | 0.43% |   2.052G |   1054x | 490.557 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    408x | 528.393 us | 0.36% | 513.791 us | 0.34% |   2.041G |   1042x | 492.506 us |           0 |    PASS |
|            Random | inline |      SoftFloat_Inline |   1048576 |    474x |   1.695 ms | 0.89% |   1.681 ms | 0.90% | 623.923M |    474x |   1.539 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    424x |   1.627 ms | 1.12% |   1.613 ms | 1.13% | 650.134M |    424x |   1.470 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    460x |   1.528 ms | 0.78% |   1.513 ms | 0.78% | 692.864M |    460x |   1.405 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    356x |   1.171 ms | 0.11% |   1.156 ms | 0.10% | 906.810M |    456x |   1.147 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    518x |   1.052 ms | 0.12% |   1.038 ms | 0.12% |   1.011G |    518x |   1.028 ms |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    398x | 817.185 us | 0.12% | 802.633 us | 0.11% |   1.306G |    659x | 793.030 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    364x |   1.310 ms | 0.08% |   1.295 ms | 0.08% | 809.541M |    408x |   1.285 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    388x |   1.190 ms | 0.09% |   1.175 ms | 0.07% | 892.232M |    449x |   1.166 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    490x | 977.676 us | 0.11% | 963.183 us | 0.10% |   1.089G |    549x | 951.783 us |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    300x |   1.201 ms | 0.09% |   1.186 ms | 0.08% | 883.791M |    444x |   1.178 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    378x |   1.086 ms | 0.10% |   1.072 ms | 0.09% | 978.451M |    492x |   1.063 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    574x | 899.519 us | 0.11% | 885.041 us | 0.09% |   1.185G |    596x | 876.403 us |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    352x | 566.317 us | 0.94% | 551.898 us | 0.95% |   1.900G |   1103x | 469.180 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    364x | 565.665 us | 0.93% | 551.176 us | 0.95% |   1.902G |   1104x | 469.463 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    422x | 561.620 us | 0.86% | 547.124 us | 0.88% |   1.917G |   1114x | 466.297 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    348x | 451.982 us | 0.45% | 437.510 us | 0.43% |   2.397G |   1225x | 422.952 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    428x | 451.423 us | 0.44% | 436.941 us | 0.43% |   2.400G |   1225x | 422.334 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    304x | 449.963 us | 0.43% | 435.454 us | 0.43% |   2.408G |   1226x | 420.699 us |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    308x | 661.861 us | 0.79% | 647.418 us | 0.80% |   1.620G |    884x | 586.270 us |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    320x | 661.472 us | 0.81% | 647.026 us | 0.82% |   1.621G |    892x | 585.304 us |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    352x | 666.040 us | 0.84% | 651.537 us | 0.86% |   1.609G |    884x | 589.471 us |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    358x | 579.125 us | 0.26% | 564.598 us | 0.19% |   1.857G |    946x | 546.975 us |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    370x | 577.154 us | 0.21% | 562.650 us | 0.19% |   1.864G |    949x | 545.255 us |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    320x | 581.187 us | 0.20% | 566.775 us | 0.18% |   1.850G |    941x | 549.784 us |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |    360x | 733.567 us | 0.78% | 719.136 us | 0.79% |   1.458G |    834x | 625.275 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    362x | 733.494 us | 0.86% | 718.990 us | 0.87% |   1.458G |    835x | 623.542 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    370x | 726.481 us | 0.77% | 711.982 us | 0.78% |   1.473G |    846x | 615.658 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    470x | 594.033 us | 0.18% | 579.483 us | 0.14% |   1.810G |    919x | 563.373 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    336x | 592.070 us | 0.16% | 577.619 us | 0.13% |   1.815G |    922x | 561.668 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    392x | 587.094 us | 0.20% | 572.593 us | 0.18% |   1.831G |    929x | 556.876 us |           0 |    PASS |
|            Random | inline |           Native_FP64 |   1048576 |    346x | 627.046 us | 0.23% | 612.643 us | 0.21% |   1.712G |    860x | 608.456 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |    302x | 627.761 us | 0.21% | 613.343 us | 0.20% |   1.710G |    857x | 608.881 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |    366x | 627.873 us | 0.28% | 613.513 us | 0.28% |   1.709G |    857x | 608.885 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    300x | 648.282 us | 0.18% | 633.794 us | 0.18% |   1.654G |    842x | 618.497 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    302x | 648.300 us | 0.18% | 633.769 us | 0.17% |   1.655G |    843x | 618.490 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    326x | 648.105 us | 0.18% | 633.634 us | 0.16% |   1.655G |    844x | 618.500 us |           0 |    PASS |

## bench_orient2d_filtered

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |    Int128_Bounded |   1048576 |    348x |  74.395 us | 3.36% |  57.185 us | 0.81% |  18.337G |  58809x |  20.474 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    456x |  68.863 us | 1.50% |  54.441 us | 1.86% |  19.261G |  72243x |  16.519 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    348x |  79.439 us | 1.84% |  62.449 us | 1.65% |  16.791G |  59163x |  20.493 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    388x |  68.932 us | 1.53% |  54.554 us | 1.84% |  19.221G |  70791x |  16.737 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    462x |  79.740 us | 1.68% |  62.921 us | 1.42% |  16.665G |  51450x |  24.578 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    314x |  69.086 us | 1.64% |  54.583 us | 1.80% |  19.211G |  74532x |  16.789 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    524x |  80.777 us | 1.27% |  63.738 us | 1.22% |  16.451G |  47718x |  28.661 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    306x |  69.195 us | 1.62% |  54.659 us | 1.77% |  19.184G |  72135x |  16.794 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    372x |  82.888 us | 2.31% |  65.850 us | 1.25% |  15.924G |  45687x |  30.737 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    412x |  68.904 us | 1.58% |  54.527 us | 1.81% |  19.230G |  71301x |  16.800 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    354x |  85.655 us | 1.36% |  68.724 us | 1.46% |  15.258G |  41151x |  32.791 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |    390x |  68.931 us | 1.55% |  54.548 us | 1.84% |  19.223G |  70893x |  16.805 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    308x |  88.564 us | 0.99% |  71.578 us | 0.69% |  14.649G |  39315x |  34.844 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    360x |  69.079 us | 1.43% |  54.622 us | 1.81% |  19.197G |  73098x |  16.794 us |       100.00% |           0 |    PASS |
|    compact |       0% |    FP32_Expansion |   1048576 |    506x |  74.187 us | 1.19% |  57.239 us | 0.64% |  18.319G |  67776x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |     54x |  69.592 us | 0.98% |  55.208 us | 1.09% |  18.993G |  73314x |  16.518 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    392x |  92.493 us | 1.27% |  75.686 us | 1.34% |  13.854G |  41289x |  34.806 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    320x | 140.700 us | 1.68% | 126.234 us | 1.86% |   8.307G |  19869x |  44.703 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    306x |  97.789 us | 1.58% |  80.881 us | 1.44% |  12.964G |  30438x |  45.975 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    382x | 277.644 us | 0.88% | 263.060 us | 0.90% |   3.986G |  12471x | 100.515 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    312x | 110.849 us | 1.40% |  93.947 us | 1.07% |  11.161G |  22917x |  63.072 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    322x | 328.285 us | 0.66% | 313.585 us | 0.65% |   3.344G |  10344x | 141.228 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    484x | 153.442 us | 1.34% | 136.653 us | 1.31% |   7.673G |  14346x | 103.469 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    356x | 340.523 us | 0.89% | 325.712 us | 0.64% |   3.219G |   2655x | 196.453 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    436x | 220.839 us | 0.87% | 203.841 us | 0.86% |   5.144G |   2989x | 169.882 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    318x | 365.017 us | 0.67% | 350.507 us | 0.66% |   2.992G |   2125x | 245.550 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    346x | 354.836 us | 0.69% | 337.800 us | 0.68% |   3.104G |   1697x | 302.833 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    332x | 383.209 us | 0.71% | 368.492 us | 0.65% |   2.846G |   1776x | 293.307 us |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    396x |  74.065 us | 1.34% |  57.227 us | 0.66% |  18.323G |  60099x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |    336x |  70.226 us | 1.32% |  55.461 us | 1.51% |  18.907G |  66858x |  18.946 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    344x | 141.283 us | 0.88% | 124.134 us | 0.79% |   8.447G |   6102x |  82.068 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    380x | 495.525 us | 1.08% | 481.110 us | 1.11% |   2.179G |   1114x | 476.284 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    308x | 174.620 us | 0.54% | 157.755 us | 0.39% |   6.647G |   4150x | 120.899 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    334x | 968.683 us | 0.51% | 954.178 us | 0.52% |   1.099G |    555x | 948.477 us |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    372x | 228.177 us | 0.57% | 211.013 us | 0.30% |   4.969G |   2911x | 176.948 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    302x | 996.040 us | 0.13% | 981.636 us | 0.12% |   1.068G |    537x | 975.126 us |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    328x | 359.726 us | 0.37% | 342.747 us | 0.29% |   3.059G |   1676x | 308.454 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |     10x |   1.002 ms | 0.04% | 987.136 us | 0.00% |   1.062G |    534x | 977.427 us |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    328x | 584.260 us | 0.21% | 567.182 us | 0.17% |   1.849G |    979x | 532.089 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |     22x |   1.006 ms | 0.11% | 991.325 us | 0.04% |   1.058G |    534x | 979.266 us |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    304x |   1.091 ms | 0.13% |   1.074 ms | 0.11% | 976.149M |    503x |   1.038 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    476x |   1.008 ms | 0.07% | 993.334 us | 0.05% |   1.056G |    532x | 981.639 us |       100.00% |        9344 |    FAIL |
|    compact |       0% |  SoftFloat_Inline |   1048576 |    352x |  74.331 us | 1.12% |  57.257 us | 0.52% |  18.314G |  68244x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |    426x |  70.468 us | 1.24% |  55.550 us | 1.36% |  18.876G |  64923x |  18.947 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    412x | 168.538 us | 0.94% | 151.483 us | 0.58% |   6.922G |   4558x | 110.194 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    386x | 459.474 us | 0.82% | 444.957 us | 0.85% |   2.357G |   1164x | 436.404 us |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |    432x | 194.623 us | 0.60% | 177.544 us | 0.57% |   5.906G |   3647x | 139.447 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    432x | 990.059 us | 0.38% | 975.545 us | 0.38% |   1.075G |    543x | 968.272 us |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    320x | 275.280 us | 0.41% | 258.276 us | 0.34% |   4.060G |   2318x | 223.162 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    302x |   1.132 ms | 0.16% |   1.117 ms | 0.15% | 938.446M |    471x |   1.110 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    304x | 420.862 us | 0.34% | 403.605 us | 0.23% |   2.598G |   1404x | 368.708 us |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    302x |   1.214 ms | 0.13% |   1.199 ms | 0.10% | 874.313M |    440x |   1.191 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |    388x | 711.769 us | 0.18% | 694.596 us | 0.14% |   1.510G |    788x | 659.196 us |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    356x |   1.244 ms | 0.08% |   1.229 ms | 0.08% | 853.002M |    429x |   1.221 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    426x |   1.332 ms | 0.19% |   1.315 ms | 0.17% | 797.563M |    426x |   1.279 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    308x |   1.266 ms | 0.09% |   1.252 ms | 0.08% | 837.678M |    421x |   1.244 ms |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    390x |  74.189 us | 1.15% |  57.169 us | 0.87% |  18.342G |  63501x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |     98x |  69.725 us | 0.86% |  55.230 us | 0.83% |  18.985G |  72882x |  16.505 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    424x | 186.627 us | 0.70% | 169.582 us | 0.58% |   6.183G |   3971x | 128.529 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    312x | 403.479 us | 1.36% | 389.015 us | 1.41% |   2.695G |   1349x | 381.714 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    380x | 217.668 us | 0.55% | 200.691 us | 0.44% |   5.225G |   3122x | 162.889 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    326x | 865.576 us | 0.60% | 851.026 us | 0.60% |   1.232G |    624x | 843.216 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    468x | 256.111 us | 0.51% | 239.064 us | 0.46% |   4.386G |   2535x | 204.152 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    310x | 995.948 us | 0.25% | 981.402 us | 0.23% |   1.068G |    538x | 973.386 us |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    382x | 413.031 us | 0.35% | 395.966 us | 0.27% |   2.648G |   1430x | 361.984 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    306x |   1.082 ms | 0.11% |   1.067 ms | 0.10% | 982.485M |    494x |   1.058 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    374x | 657.460 us | 0.23% | 640.308 us | 0.18% |   1.638G |    859x | 604.546 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |     10x |   1.112 ms | 0.04% |   1.098 ms | 0.00% | 955.224M |    481x |   1.088 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    350x |   1.202 ms | 0.12% |   1.184 ms | 0.11% | 885.282M |    456x |   1.149 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    230x |   1.132 ms | 0.09% |   1.118 ms | 0.08% | 938.030M |    471x |   1.110 ms |       100.00% |           0 |    PASS |
|    compact |       0% |      uFP64_native |   1048576 |    356x |  74.302 us | 1.13% |  57.222 us | 0.62% |  18.325G |  69105x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |     10x |  69.929 us | 0.65% |  55.296 us | 0.00% |  18.963G |  73098x |  16.557 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    388x | 122.204 us | 1.24% | 105.236 us | 1.01% |   9.964G |  22854x |  63.521 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    302x | 270.856 us | 1.19% | 256.346 us | 1.25% |   4.090G |   2092x | 248.328 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    322x | 137.862 us | 0.77% | 120.822 us | 0.62% |   8.679G |  18120x |  82.337 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    396x | 521.542 us | 0.49% | 506.973 us | 0.50% |   2.068G |   1051x | 497.004 us |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    306x | 159.850 us | 0.96% | 142.775 us | 0.64% |   7.344G |   4631x | 108.601 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    410x | 559.211 us | 0.30% | 544.603 us | 0.30% |   1.925G |    978x | 530.275 us |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    344x | 236.074 us | 0.46% | 219.073 us | 0.32% |   4.786G |   2753x | 185.152 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    570x | 564.912 us | 0.21% | 550.425 us | 0.19% |   1.905G |    971x | 534.318 us |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    398x | 356.948 us | 0.34% | 339.928 us | 0.24% |   3.085G |   1686x | 307.097 us |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    302x | 570.464 us | 0.20% | 555.869 us | 0.19% |   1.886G |    964x | 536.656 us |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    310x | 646.335 us | 0.25% | 629.298 us | 0.21% |   1.666G |    875x | 596.617 us |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    368x | 569.161 us | 0.29% | 554.565 us | 0.20% |   1.891G |    961x | 537.873 us |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    332x |  74.281 us | 1.10% |  57.219 us | 0.66% |  18.326G |  66051x |  20.474 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |     10x |  70.355 us | 0.99% |  55.296 us | 0.00% |  18.963G |  65439x |  18.931 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    366x | 123.825 us | 1.44% | 106.711 us | 0.79% |   9.826G |  22665x |  65.535 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    324x | 348.051 us | 0.92% | 333.483 us | 0.92% |   3.144G |   1579x | 327.783 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    566x | 140.116 us | 0.95% | 123.017 us | 0.68% |   8.524G |   5950x |  85.130 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    316x | 641.553 us | 0.52% | 626.954 us | 0.49% |   1.672G |    846x | 617.610 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    332x | 179.701 us | 1.00% | 162.688 us | 0.62% |   6.445G |   3926x | 128.974 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    308x | 659.962 us | 0.17% | 645.552 us | 0.16% |   1.624G |    821x | 633.558 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    396x | 258.316 us | 0.42% | 241.278 us | 0.35% |   4.346G |   2481x | 206.823 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    240x | 666.156 us | 0.16% | 651.580 us | 0.13% |   1.609G |    817x | 638.669 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    312x | 405.241 us | 0.31% | 388.211 us | 0.27% |   2.701G |   1462x | 354.038 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    340x | 669.364 us | 0.16% | 654.873 us | 0.16% |   1.601G |    814x | 640.582 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    398x | 722.138 us | 0.21% | 705.129 us | 0.19% |   1.487G |    778x | 670.653 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    376x | 668.176 us | 0.15% | 653.544 us | 0.13% |   1.604G |    813x | 641.615 us |       100.00% |           0 |    PASS |
|    compact |       0% |       Native_FP64 |   1048576 |    370x |  74.239 us | 1.16% |  57.222 us | 0.68% |  18.325G |  63912x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |    398x |  69.709 us | 1.14% |  55.180 us | 1.31% |  19.003G |  76497x |  16.516 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    396x | 111.145 us | 1.00% |  94.107 us | 0.90% |  11.142G |   9463x |  53.228 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    336x | 239.731 us | 2.09% | 225.284 us | 2.22% |   4.654G |   6819x | 218.463 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    352x | 143.214 us | 0.90% | 126.078 us | 0.80% |   8.317G |  16965x |  88.111 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    346x | 569.231 us | 0.80% | 554.759 us | 0.82% |   1.890G |    950x | 548.393 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    374x | 175.498 us | 0.76% | 158.567 us | 0.64% |   6.613G |   4103x | 122.943 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    308x | 649.405 us | 0.32% | 634.894 us | 0.32% |   1.652G |    833x | 628.498 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    380x | 273.268 us | 0.42% | 256.004 us | 0.33% |   4.096G |   2341x | 221.112 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    302x | 655.363 us | 0.18% | 640.837 us | 0.16% |   1.636G |    824x | 633.596 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    322x | 434.152 us | 0.32% | 417.103 us | 0.26% |   2.514G |   1357x | 381.738 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    302x | 656.546 us | 0.18% | 642.035 us | 0.17% |   1.633G |    822x | 633.574 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    400x | 789.094 us | 0.19% | 772.111 us | 0.17% |   1.358G |    710x | 736.017 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    306x | 659.423 us | 0.17% | 644.973 us | 0.15% |   1.626G |    824x | 633.591 us |       100.00% |           0 |    PASS |
