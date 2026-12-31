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
Run:  [1/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.613462ms GPU, 0.628202ms CPU, 0.21s total GPU, 0.24s total wall, 350x 
Pass: Batch: 0.608939ms GPU, 0.52s total GPU, 0.52s total wall, 855x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.613301ms GPU, 0.627850ms CPU, 0.17s total GPU, 0.19s total wall, 278x 
Pass: Batch: 0.608918ms GPU, 0.52s total GPU, 0.52s total wall, 857x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.613297ms GPU, 0.627879ms CPU, 0.18s total GPU, 0.21s total wall, 300x 
Pass: Batch: 0.608918ms GPU, 0.52s total GPU, 0.52s total wall, 856x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.633176ms GPU, 0.648020ms CPU, 0.20s total GPU, 0.22s total wall, 310x 
Pass: Batch: 0.618486ms GPU, 0.52s total GPU, 0.52s total wall, 843x
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.633134ms GPU, 0.647804ms CPU, 0.27s total GPU, 0.31s total wall, 430x 
Pass: Batch: 0.618477ms GPU, 0.52s total GPU, 0.52s total wall, 843x
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.633161ms GPU, 0.647803ms CPU, 0.33s total GPU, 0.37s total wall, 516x 
Pass: Batch: 0.618513ms GPU, 0.52s total GPU, 0.52s total wall, 845x
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.720246ms GPU, 0.734945ms CPU, 0.34s total GPU, 0.38s total wall, 474x 
Pass: Batch: 0.624948ms GPU, 0.52s total GPU, 0.52s total wall, 832x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.719043ms GPU, 0.733532ms CPU, 0.24s total GPU, 0.26s total wall, 328x 
Pass: Batch: 0.623158ms GPU, 0.52s total GPU, 0.52s total wall, 838x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.711728ms GPU, 0.726249ms CPU, 0.23s total GPU, 0.26s total wall, 326x 
Pass: Batch: 0.615275ms GPU, 0.52s total GPU, 0.52s total wall, 846x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.575375ms GPU, 0.589885ms CPU, 0.19s total GPU, 0.22s total wall, 326x 
Pass: Batch: 0.559672ms GPU, 0.52s total GPU, 0.52s total wall, 925x
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.573440ms GPU, 0.588428ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.558035ms GPU, 0.52s total GPU, 0.52s total wall, 929x
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.568478ms GPU, 0.582958ms CPU, 0.17s total GPU, 0.20s total wall, 306x 
Pass: Batch: 0.553156ms GPU, 0.52s total GPU, 0.52s total wall, 936x
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.648371ms GPU, 0.662808ms CPU, 0.20s total GPU, 0.22s total wall, 304x 
Pass: Batch: 0.586476ms GPU, 0.52s total GPU, 0.52s total wall, 890x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.647806ms GPU, 0.662294ms CPU, 0.24s total GPU, 0.27s total wall, 366x 
Pass: Batch: 0.585559ms GPU, 0.53s total GPU, 0.53s total wall, 903x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.652280ms GPU, 0.666764ms CPU, 0.23s total GPU, 0.26s total wall, 352x 
Pass: Batch: 0.589457ms GPU, 0.52s total GPU, 0.52s total wall, 888x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 0.561269ms GPU, 0.575855ms CPU, 0.20s total GPU, 0.23s total wall, 350x 
Pass: Batch: 0.544261ms GPU, 0.52s total GPU, 0.52s total wall, 952x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.559354ms GPU, 0.573958ms CPU, 0.17s total GPU, 0.19s total wall, 302x 
Pass: Batch: 0.542626ms GPU, 0.52s total GPU, 0.52s total wall, 955x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.563580ms GPU, 0.578111ms CPU, 0.17s total GPU, 0.20s total wall, 302x 
Pass: Batch: 0.547076ms GPU, 0.52s total GPU, 0.52s total wall, 949x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.550708ms GPU, 0.565225ms CPU, 0.19s total GPU, 0.22s total wall, 348x 
Pass: Batch: 0.468791ms GPU, 0.52s total GPU, 0.52s total wall, 1109x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.550346ms GPU, 0.564790ms CPU, 0.18s total GPU, 0.20s total wall, 322x 
Pass: Batch: 0.468608ms GPU, 0.52s total GPU, 0.52s total wall, 1109x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.546751ms GPU, 0.561285ms CPU, 0.18s total GPU, 0.21s total wall, 328x 
Pass: Batch: 0.465749ms GPU, 0.52s total GPU, 0.52s total wall, 1114x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.435307ms GPU, 0.449870ms CPU, 0.19s total GPU, 0.23s total wall, 434x 
Pass: Batch: 0.420540ms GPU, 0.52s total GPU, 0.52s total wall, 1231x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.434735ms GPU, 0.449289ms CPU, 0.13s total GPU, 0.16s total wall, 306x 
Pass: Batch: 0.419989ms GPU, 0.52s total GPU, 0.52s total wall, 1232x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.432915ms GPU, 0.447480ms CPU, 0.14s total GPU, 0.17s total wall, 330x 
Pass: Batch: 0.418364ms GPU, 0.52s total GPU, 0.52s total wall, 1244x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.295164ms GPU, 1.309621ms CPU, 0.40s total GPU, 0.42s total wall, 306x 
Pass: Batch: 1.285522ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.175552ms GPU, 1.189927ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.165800ms GPU, 0.52s total GPU, 0.52s total wall, 449x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 0.963163ms GPU, 0.977627ms CPU, 0.34s total GPU, 0.37s total wall, 350x 
Pass: Batch: 0.951761ms GPU, 0.52s total GPU, 0.52s total wall, 550x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.185903ms GPU, 1.200541ms CPU, 0.36s total GPU, 0.38s total wall, 302x 
Pass: Batch: 1.177208ms GPU, 0.52s total GPU, 0.52s total wall, 444x
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.071244ms GPU, 1.085744ms CPU, 0.37s total GPU, 0.40s total wall, 350x 
Pass: Batch: 1.062433ms GPU, 0.52s total GPU, 0.52s total wall, 492x
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 0.884114ms GPU, 0.898597ms CPU, 0.30s total GPU, 0.33s total wall, 336x 
Pass: Batch: 0.875144ms GPU, 0.52s total GPU, 0.52s total wall, 597x
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.683444ms GPU, 1.698128ms CPU, 0.63s total GPU, 0.66s total wall, 374x 
Pass: Batch: 1.539956ms GPU, 0.58s total GPU, 0.58s total wall, 374x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.614895ms GPU, 1.629516ms CPU, 0.68s total GPU, 0.72s total wall, 424x 
Pass: Batch: 1.470696ms GPU, 0.62s total GPU, 0.62s total wall, 424x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.516836ms GPU, 1.531416ms CPU, 0.62s total GPU, 0.65s total wall, 406x 
Pass: Batch: 1.411407ms GPU, 0.57s total GPU, 0.57s total wall, 406x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.154987ms GPU, 1.169662ms CPU, 0.35s total GPU, 0.37s total wall, 300x 
Pass: Batch: 1.145603ms GPU, 0.52s total GPU, 0.52s total wall, 457x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.035575ms GPU, 1.050186ms CPU, 0.35s total GPU, 0.38s total wall, 338x 
Pass: Batch: 1.026953ms GPU, 0.52s total GPU, 0.52s total wall, 509x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 0.799353ms GPU, 0.814008ms CPU, 0.27s total GPU, 0.30s total wall, 342x 
Pass: Batch: 0.789817ms GPU, 0.52s total GPU, 0.52s total wall, 661x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.525792ms GPU, 0.540268ms CPU, 0.21s total GPU, 0.24s total wall, 392x 
Pass: Batch: 0.456736ms GPU, 0.52s total GPU, 0.52s total wall, 1131x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.524489ms GPU, 0.538974ms CPU, 0.18s total GPU, 0.21s total wall, 342x 
Pass: Batch: 0.455231ms GPU, 0.52s total GPU, 0.52s total wall, 1133x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.529215ms GPU, 0.543731ms CPU, 0.19s total GPU, 0.22s total wall, 362x 
Pass: Batch: 0.463339ms GPU, 0.52s total GPU, 0.52s total wall, 1115x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.505056ms GPU, 0.519547ms CPU, 0.15s total GPU, 0.18s total wall, 302x 
Pass: Batch: 0.484835ms GPU, 0.52s total GPU, 0.52s total wall, 1063x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.504870ms GPU, 0.519358ms CPU, 0.22s total GPU, 0.25s total wall, 428x 
Pass: Batch: 0.483353ms GPU, 0.52s total GPU, 0.52s total wall, 1067x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.510147ms GPU, 0.524621ms CPU, 0.20s total GPU, 0.23s total wall, 388x 
Pass: Batch: 0.488979ms GPU, 0.52s total GPU, 0.52s total wall, 1055x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.172032ms GPU, 0.187073ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.165224ms GPU, 0.50s total GPU, 0.50s total wall, 3030x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.172032ms GPU, 0.186615ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.165244ms GPU, 0.50s total GPU, 0.50s total wall, 3032x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.171119ms GPU, 0.185540ms CPU, 0.05s total GPU, 0.08s total wall, 308x 
Pass: Batch: 0.165210ms GPU, 0.50s total GPU, 0.50s total wall, 3034x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.333865ms GPU, 0.348379ms CPU, 0.10s total GPU, 0.13s total wall, 302x 
Pass: Batch: 0.314136ms GPU, 0.52s total GPU, 0.52s total wall, 1649x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.333756ms GPU, 0.348249ms CPU, 0.11s total GPU, 0.14s total wall, 332x 
Pass: Batch: 0.314164ms GPU, 0.52s total GPU, 0.52s total wall, 1645x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.333085ms GPU, 0.347649ms CPU, 0.12s total GPU, 0.15s total wall, 366x 
Pass: Batch: 0.313789ms GPU, 0.52s total GPU, 0.52s total wall, 1643x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.451647ms GPU, 0.466151ms CPU, 0.14s total GPU, 0.17s total wall, 310x 
Pass: Batch: 0.389066ms GPU, 0.52s total GPU, 0.52s total wall, 1349x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.451224ms GPU, 0.465730ms CPU, 0.15s total GPU, 0.17s total wall, 322x 
Pass: Batch: 0.389169ms GPU, 0.52s total GPU, 0.52s total wall, 1343x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.451111ms GPU, 0.465565ms CPU, 0.17s total GPU, 0.20s total wall, 380x 
Pass: Batch: 0.388913ms GPU, 0.52s total GPU, 0.52s total wall, 1342x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.484635ms GPU, 0.499132ms CPU, 0.15s total GPU, 0.18s total wall, 318x 
Pass: Batch: 0.471443ms GPU, 0.52s total GPU, 0.52s total wall, 1095x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.484342ms GPU, 0.498896ms CPU, 0.21s total GPU, 0.25s total wall, 438x 
Pass: Batch: 0.471304ms GPU, 0.52s total GPU, 0.52s total wall, 1105x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.483340ms GPU, 0.497849ms CPU, 0.16s total GPU, 0.19s total wall, 340x 
Pass: Batch: 0.470384ms GPU, 0.52s total GPU, 0.52s total wall, 1114x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.104448ms GPU, 0.119262ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.095398ms GPU, 1.45s total GPU, 1.45s total wall, 15195x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.104448ms GPU, 0.119284ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.095426ms GPU, 1.48s total GPU, 1.48s total wall, 15525x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.102738ms GPU, 0.117087ms CPU, 0.03s total GPU, 0.06s total wall, 308x 
Pass: Batch: 0.094707ms GPU, 1.47s total GPU, 1.47s total wall, 15543x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.330108ms GPU, 0.344528ms CPU, 0.11s total GPU, 0.13s total wall, 322x 
Pass: Batch: 0.309764ms GPU, 0.52s total GPU, 0.52s total wall, 1669x
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.330100ms GPU, 0.344580ms CPU, 0.11s total GPU, 0.13s total wall, 322x 
Pass: Batch: 0.309741ms GPU, 0.51s total GPU, 0.51s total wall, 1661x
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.329860ms GPU, 0.344411ms CPU, 0.12s total GPU, 0.15s total wall, 372x 
Pass: Batch: 0.309528ms GPU, 0.52s total GPU, 0.52s total wall, 1665x
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.179985ms GPU, 0.194524ms CPU, 0.05s total GPU, 0.08s total wall, 302x 
Pass: Batch: 0.168054ms GPU, 0.50s total GPU, 0.50s total wall, 2989x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.179682ms GPU, 0.194155ms CPU, 0.05s total GPU, 0.08s total wall, 304x 
Pass: Batch: 0.168078ms GPU, 0.50s total GPU, 0.50s total wall, 2990x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.185504ms GPU, 0.200039ms CPU, 0.08s total GPU, 0.12s total wall, 456x 
Pass: Batch: 0.172488ms GPU, 0.51s total GPU, 0.51s total wall, 2928x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.333566ms GPU, 0.348084ms CPU, 0.10s total GPU, 0.13s total wall, 310x 
Pass: Batch: 0.312814ms GPU, 0.51s total GPU, 0.51s total wall, 1641x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.333497ms GPU, 0.348027ms CPU, 0.11s total GPU, 0.14s total wall, 344x 
Pass: Batch: 0.312842ms GPU, 0.51s total GPU, 0.51s total wall, 1645x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.332945ms GPU, 0.347403ms CPU, 0.12s total GPU, 0.15s total wall, 368x 
Pass: Batch: 0.312743ms GPU, 0.51s total GPU, 0.51s total wall, 1640x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.559420ms GPU, 0.573913ms CPU, 0.18s total GPU, 0.21s total wall, 326x 
Pass: Batch: 0.497061ms GPU, 0.52s total GPU, 0.52s total wall, 1045x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.559618ms GPU, 0.574085ms CPU, 0.19s total GPU, 0.22s total wall, 336x 
Pass: Batch: 0.497061ms GPU, 0.52s total GPU, 0.52s total wall, 1041x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.561912ms GPU, 0.576442ms CPU, 0.20s total GPU, 0.23s total wall, 362x 
Pass: Batch: 0.499832ms GPU, 0.52s total GPU, 0.52s total wall, 1040x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.537492ms GPU, 0.551997ms CPU, 0.19s total GPU, 0.22s total wall, 350x 
Pass: Batch: 0.517646ms GPU, 0.52s total GPU, 0.52s total wall, 998x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.537316ms GPU, 0.551757ms CPU, 0.21s total GPU, 0.25s total wall, 396x 
Pass: Batch: 0.517676ms GPU, 0.52s total GPU, 0.52s total wall, 996x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.538624ms GPU, 0.553373ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.519860ms GPU, 0.52s total GPU, 0.52s total wall, 997x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.105891ms GPU, 1.120327ms CPU, 0.48s total GPU, 0.52s total wall, 436x 
Pass: Batch: 0.928282ms GPU, 0.52s total GPU, 0.52s total wall, 563x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.106684ms GPU, 1.121229ms CPU, 0.38s total GPU, 0.40s total wall, 340x 
Pass: Batch: 0.928551ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.160623ms GPU, 1.175136ms CPU, 0.43s total GPU, 0.47s total wall, 374x 
Pass: Batch: 0.985874ms GPU, 0.52s total GPU, 0.52s total wall, 530x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.973264ms GPU, 0.987748ms CPU, 0.30s total GPU, 0.33s total wall, 308x 
Pass: Batch: 0.959814ms GPU, 0.52s total GPU, 0.52s total wall, 544x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.974548ms GPU, 0.988949ms CPU, 0.30s total GPU, 0.33s total wall, 308x 
Pass: Batch: 0.960899ms GPU, 0.52s total GPU, 0.52s total wall, 543x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.046745ms GPU, 1.061250ms CPU, 0.48s total GPU, 0.52s total wall, 456x 
Pass: Batch: 1.033847ms GPU, 0.52s total GPU, 0.52s total wall, 506x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.461151ms GPU, 0.475638ms CPU, 0.16s total GPU, 0.19s total wall, 348x 
Pass: Batch: 0.421499ms GPU, 0.52s total GPU, 0.52s total wall, 1225x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.461411ms GPU, 0.475864ms CPU, 0.26s total GPU, 0.30s total wall, 558x 
Pass: Batch: 0.421488ms GPU, 0.52s total GPU, 0.52s total wall, 1224x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.462237ms GPU, 0.476696ms CPU, 0.16s total GPU, 0.19s total wall, 350x 
Pass: Batch: 0.422609ms GPU, 0.52s total GPU, 0.52s total wall, 1227x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.674982ms GPU, 0.689434ms CPU, 0.27s total GPU, 0.31s total wall, 406x 
Pass: Batch: 0.650700ms GPU, 0.52s total GPU, 0.52s total wall, 799x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.674922ms GPU, 0.689513ms CPU, 0.21s total GPU, 0.24s total wall, 312x 
Pass: Batch: 0.650829ms GPU, 0.52s total GPU, 0.52s total wall, 805x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.674625ms GPU, 0.689188ms CPU, 0.26s total GPU, 0.29s total wall, 378x 
Pass: Batch: 0.650240ms GPU, 0.52s total GPU, 0.52s total wall, 804x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.644828ms GPU, 0.659309ms CPU, 0.24s total GPU, 0.27s total wall, 368x 
Pass: Batch: 0.585781ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.644693ms GPU, 0.659226ms CPU, 0.33s total GPU, 0.37s total wall, 512x 
Pass: Batch: 0.585736ms GPU, 0.52s total GPU, 0.52s total wall, 889x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.644944ms GPU, 0.659438ms CPU, 0.21s total GPU, 0.24s total wall, 332x 
Pass: Batch: 0.586635ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.680769ms GPU, 0.695311ms CPU, 0.21s total GPU, 0.24s total wall, 312x 
Pass: Batch: 0.656636ms GPU, 0.52s total GPU, 0.52s total wall, 791x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.680913ms GPU, 0.695500ms CPU, 0.21s total GPU, 0.24s total wall, 312x 
Pass: Batch: 0.656685ms GPU, 0.52s total GPU, 0.52s total wall, 796x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.680590ms GPU, 0.695120ms CPU, 0.27s total GPU, 0.30s total wall, 398x 
Pass: Batch: 0.656292ms GPU, 0.52s total GPU, 0.52s total wall, 788x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.465074ms GPU, 0.479694ms CPU, 0.15s total GPU, 0.19s total wall, 322x 
Pass: Batch: 0.383839ms GPU, 0.52s total GPU, 0.52s total wall, 1349x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.361820ms GPU, 0.376372ms CPU, 0.11s total GPU, 0.15s total wall, 306x 
Pass: Batch: 0.288499ms GPU, 0.51s total GPU, 0.51s total wall, 1761x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.250646ms GPU, 1.265231ms CPU, 0.47s total GPU, 0.52s total wall, 372x 
Pass: Batch: 1.214925ms GPU, 0.53s total GPU, 0.53s total wall, 435x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.054888ms GPU, 0.069309ms CPU, 0.02s total GPU, 0.04s total wall, 314x 
Pass: Batch: 0.008055ms GPU, 0.92s total GPU, 0.92s total wall, 113691x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.054938ms GPU, 0.069415ms CPU, 0.02s total GPU, 0.05s total wall, 342x 
Pass: Batch: 0.008093ms GPU, 0.94s total GPU, 0.94s total wall, 115824x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.055016ms GPU, 0.069473ms CPU, 0.02s total GPU, 0.05s total wall, 344x 
Pass: Batch: 0.008080ms GPU, 0.99s total GPU, 0.99s total wall, 122436x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.057204ms GPU, 0.074228ms CPU, 0.02s total GPU, 0.05s total wall, 366x 
Pass: Batch: 0.020473ms GPU, 1.29s total GPU, 1.29s total wall, 62856x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.055139ms GPU, 0.069596ms CPU, 0.02s total GPU, 0.06s total wall, 408x 
Pass: Batch: 0.016515ms GPU, 1.27s total GPU, 1.27s total wall, 76737x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.094121ms GPU, 0.111113ms CPU, 0.04s total GPU, 0.09s total wall, 468x 
Pass: Batch: 0.053225ms GPU, 1.46s total GPU, 1.46s total wall, 27366x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.225925ms GPU, 0.240332ms CPU, 0.08s total GPU, 0.12s total wall, 340x 
Pass: Batch: 0.218170ms GPU, 0.53s total GPU, 0.53s total wall, 2407x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.126020ms GPU, 0.143114ms CPU, 0.04s total GPU, 0.07s total wall, 312x 
Pass: Batch: 0.088112ms GPU, 1.47s total GPU, 1.47s total wall, 16686x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.555095ms GPU, 0.569623ms CPU, 0.28s total GPU, 0.34s total wall, 498x 
Pass: Batch: 0.548462ms GPU, 0.53s total GPU, 0.53s total wall, 963x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.158499ms GPU, 0.175449ms CPU, 0.05s total GPU, 0.08s total wall, 344x 
Pass: Batch: 0.122946ms GPU, 1.50s total GPU, 1.50s total wall, 12189x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.634763ms GPU, 0.649387ms CPU, 0.21s total GPU, 0.26s total wall, 334x 
Pass: Batch: 0.628626ms GPU, 0.52s total GPU, 0.52s total wall, 832x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.256051ms GPU, 0.273006ms CPU, 0.09s total GPU, 0.12s total wall, 346x 
Pass: Batch: 0.221110ms GPU, 0.51s total GPU, 0.51s total wall, 2322x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.640819ms GPU, 0.655202ms CPU, 0.12s total GPU, 0.15s total wall, 190x 
Pass: Batch: 0.633599ms GPU, 0.52s total GPU, 0.52s total wall, 824x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.417122ms GPU, 0.434140ms CPU, 0.18s total GPU, 0.22s total wall, 434x 
Pass: Batch: 0.381744ms GPU, 0.52s total GPU, 0.52s total wall, 1360x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.641924ms GPU, 0.656423ms CPU, 0.19s total GPU, 0.23s total wall, 302x 
Pass: Batch: 0.633590ms GPU, 0.52s total GPU, 0.52s total wall, 824x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.772257ms GPU, 0.789247ms CPU, 0.34s total GPU, 0.37s total wall, 434x 
Pass: Batch: 0.736112ms GPU, 0.52s total GPU, 0.52s total wall, 709x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.645068ms GPU, 0.659595ms CPU, 0.20s total GPU, 0.23s total wall, 312x 
Pass: Batch: 0.633629ms GPU, 0.52s total GPU, 0.52s total wall, 825x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.057226ms GPU, 0.074329ms CPU, 0.02s total GPU, 0.05s total wall, 334x 
Pass: Batch: 0.020473ms GPU, 1.38s total GPU, 1.38s total wall, 67221x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.055296ms GPU, 0.070680ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018969ms GPU, 1.26s total GPU, 1.26s total wall, 66588x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.106747ms GPU, 0.123811ms CPU, 0.03s total GPU, 0.06s total wall, 324x 
Pass: Batch: 0.065521ms GPU, 0.50s total GPU, 0.50s total wall, 7678x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.333382ms GPU, 0.347835ms CPU, 0.16s total GPU, 0.22s total wall, 478x 
Pass: Batch: 0.327562ms GPU, 0.52s total GPU, 0.52s total wall, 1589x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.123096ms GPU, 0.140218ms CPU, 0.06s total GPU, 0.10s total wall, 454x 
Pass: Batch: 0.085228ms GPU, 0.51s total GPU, 0.51s total wall, 5933x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.626643ms GPU, 0.641030ms CPU, 0.20s total GPU, 0.24s total wall, 316x 
Pass: Batch: 0.617840ms GPU, 0.53s total GPU, 0.53s total wall, 851x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.163070ms GPU, 0.179937ms CPU, 0.07s total GPU, 0.11s total wall, 426x 
Pass: Batch: 0.128973ms GPU, 0.51s total GPU, 0.51s total wall, 3937x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.645481ms GPU, 0.660065ms CPU, 0.20s total GPU, 0.23s total wall, 306x 
Pass: Batch: 0.633566ms GPU, 0.52s total GPU, 0.52s total wall, 820x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.241450ms GPU, 0.258504ms CPU, 0.10s total GPU, 0.13s total wall, 410x 
Pass: Batch: 0.207057ms GPU, 0.51s total GPU, 0.51s total wall, 2478x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.653170ms GPU, 0.667693ms CPU, 0.20s total GPU, 0.23s total wall, 302x 
Pass: Batch: 0.639442ms GPU, 0.52s total GPU, 0.52s total wall, 813x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.388590ms GPU, 0.405604ms CPU, 0.16s total GPU, 0.20s total wall, 418x 
Pass: Batch: 0.354087ms GPU, 0.52s total GPU, 0.52s total wall, 1472x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 0.654881ms GPU, 0.669318ms CPU, 0.20s total GPU, 0.23s total wall, 308x 
Pass: Batch: 0.640582ms GPU, 0.52s total GPU, 0.52s total wall, 810x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.705510ms GPU, 0.722469ms CPU, 0.30s total GPU, 0.34s total wall, 426x 
Pass: Batch: 0.670700ms GPU, 0.52s total GPU, 0.52s total wall, 779x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.653312ms GPU, 0.667976ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.641683ms GPU, 0.52s total GPU, 0.52s total wall, 811x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.057219ms GPU, 0.074253ms CPU, 0.05s total GPU, 0.13s total wall, 916x 
Pass: Batch: 0.020473ms GPU, 1.34s total GPU, 1.34s total wall, 65439x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.055116ms GPU, 0.069581ms CPU, 0.02s total GPU, 0.06s total wall, 422x 
Pass: Batch: 0.016555ms GPU, 1.20s total GPU, 1.20s total wall, 72666x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.105173ms GPU, 0.122180ms CPU, 0.03s total GPU, 0.06s total wall, 302x 
Pass: Batch: 0.063522ms GPU, 1.45s total GPU, 1.45s total wall, 22821x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.256134ms GPU, 0.270658ms CPU, 0.09s total GPU, 0.13s total wall, 336x 
Pass: Batch: 0.248342ms GPU, 0.50s total GPU, 0.50s total wall, 2027x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.120832ms GPU, 0.137860ms CPU, 0.04s total GPU, 0.07s total wall, 334x 
Pass: Batch: 0.082471ms GPU, 1.50s total GPU, 1.50s total wall, 18132x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 0.507083ms GPU, 0.521507ms CPU, 0.17s total GPU, 0.21s total wall, 334x 
Pass: Batch: 0.497158ms GPU, 0.52s total GPU, 0.52s total wall, 1047x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.142753ms GPU, 0.159758ms CPU, 0.05s total GPU, 0.09s total wall, 372x 
Pass: Batch: 0.108616ms GPU, 0.51s total GPU, 0.51s total wall, 4731x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 0.544710ms GPU, 0.559195ms CPU, 0.18s total GPU, 0.21s total wall, 322x 
Pass: Batch: 0.530293ms GPU, 0.52s total GPU, 0.52s total wall, 982x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.219077ms GPU, 0.236107ms CPU, 0.11s total GPU, 0.15s total wall, 482x 
Pass: Batch: 0.185147ms GPU, 0.51s total GPU, 0.51s total wall, 2751x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 0.550421ms GPU, 0.564864ms CPU, 0.19s total GPU, 0.23s total wall, 346x 
Pass: Batch: 0.534343ms GPU, 0.52s total GPU, 0.52s total wall, 972x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 0.339904ms GPU, 0.357035ms CPU, 0.10s total GPU, 0.13s total wall, 302x 
Pass: Batch: 0.307130ms GPU, 0.52s total GPU, 0.52s total wall, 1689x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 0.555895ms GPU, 0.570439ms CPU, 0.19s total GPU, 0.23s total wall, 344x 
Pass: Batch: 0.536726ms GPU, 0.52s total GPU, 0.52s total wall, 967x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 0.629298ms GPU, 0.646265ms CPU, 0.28s total GPU, 0.32s total wall, 442x 
Pass: Batch: 0.596631ms GPU, 0.52s total GPU, 0.52s total wall, 875x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 0.554559ms GPU, 0.569050ms CPU, 0.28s total GPU, 0.32s total wall, 500x 
Pass: Batch: 0.537910ms GPU, 0.52s total GPU, 0.52s total wall, 964x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.057217ms GPU, 0.074265ms CPU, 0.02s total GPU, 0.06s total wall, 380x 
Pass: Batch: 0.020474ms GPU, 1.26s total GPU, 1.26s total wall, 61677x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.055296ms GPU, 0.070439ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.016503ms GPU, 1.19s total GPU, 1.19s total wall, 72243x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.169654ms GPU, 0.186631ms CPU, 0.10s total GPU, 0.15s total wall, 584x 
Pass: Batch: 0.128555ms GPU, 0.51s total GPU, 0.51s total wall, 3994x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.389395ms GPU, 0.403862ms CPU, 0.15s total GPU, 0.20s total wall, 384x 
Pass: Batch: 0.381624ms GPU, 0.51s total GPU, 0.51s total wall, 1341x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.200598ms GPU, 0.217673ms CPU, 0.07s total GPU, 0.10s total wall, 338x 
Pass: Batch: 0.162911ms GPU, 0.51s total GPU, 0.51s total wall, 3147x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.850904ms GPU, 0.865443ms CPU, 0.26s total GPU, 0.30s total wall, 308x 
Pass: Batch: 0.843152ms GPU, 0.52s total GPU, 0.52s total wall, 619x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.239192ms GPU, 0.256195ms CPU, 0.11s total GPU, 0.15s total wall, 456x 
Pass: Batch: 0.204120ms GPU, 0.52s total GPU, 0.52s total wall, 2530x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 0.981496ms GPU, 0.996074ms CPU, 0.41s total GPU, 0.46s total wall, 414x 
Pass: Batch: 0.973209ms GPU, 0.52s total GPU, 0.52s total wall, 539x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.395880ms GPU, 0.412927ms CPU, 0.12s total GPU, 0.15s total wall, 304x 
Pass: Batch: 0.362016ms GPU, 0.52s total GPU, 0.52s total wall, 1434x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.067210ms GPU, 1.081678ms CPU, 0.34s total GPU, 0.37s total wall, 314x 
Pass: Batch: 1.058578ms GPU, 0.52s total GPU, 0.52s total wall, 494x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.640343ms GPU, 0.657419ms CPU, 0.22s total GPU, 0.24s total wall, 336x 
Pass: Batch: 0.604499ms GPU, 0.52s total GPU, 0.52s total wall, 861x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.097207ms GPU, 1.111682ms CPU, 0.35s total GPU, 0.38s total wall, 318x 
Pass: Batch: 1.088263ms GPU, 0.52s total GPU, 0.52s total wall, 481x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.184573ms GPU, 1.201609ms CPU, 0.43s total GPU, 0.46s total wall, 360x 
Pass: Batch: 1.149161ms GPU, 0.52s total GPU, 0.52s total wall, 456x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.118208ms GPU, 1.132516ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 1.109642ms GPU, 0.52s total GPU, 0.52s total wall, 471x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.057192ms GPU, 0.074180ms CPU, 0.02s total GPU, 0.05s total wall, 334x 
Pass: Batch: 0.020472ms GPU, 1.28s total GPU, 1.28s total wall, 62535x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.055485ms GPU, 0.070329ms CPU, 0.02s total GPU, 0.06s total wall, 418x 
Pass: Batch: 0.018967ms GPU, 1.27s total GPU, 1.27s total wall, 66858x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.151745ms GPU, 0.168766ms CPU, 0.05s total GPU, 0.07s total wall, 302x 
Pass: Batch: 0.110133ms GPU, 0.51s total GPU, 0.51s total wall, 4673x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.445558ms GPU, 0.459966ms CPU, 0.14s total GPU, 0.17s total wall, 310x 
Pass: Batch: 0.436594ms GPU, 0.53s total GPU, 0.53s total wall, 1208x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.177499ms GPU, 0.194628ms CPU, 0.07s total GPU, 0.11s total wall, 408x 
Pass: Batch: 0.139462ms GPU, 0.51s total GPU, 0.51s total wall, 3650x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.976041ms GPU, 0.990498ms CPU, 0.31s total GPU, 0.35s total wall, 316x 
Pass: Batch: 0.968862ms GPU, 0.52s total GPU, 0.52s total wall, 539x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.258234ms GPU, 0.275261ms CPU, 0.10s total GPU, 0.14s total wall, 396x 
Pass: Batch: 0.223122ms GPU, 0.51s total GPU, 0.51s total wall, 2305x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 1.117609ms GPU, 1.132094ms CPU, 0.34s total GPU, 0.37s total wall, 304x 
Pass: Batch: 1.109938ms GPU, 0.52s total GPU, 0.52s total wall, 472x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 0.403717ms GPU, 0.420698ms CPU, 0.18s total GPU, 0.22s total wall, 452x 
Pass: Batch: 0.368735ms GPU, 0.52s total GPU, 0.52s total wall, 1408x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.199343ms GPU, 1.213858ms CPU, 0.36s total GPU, 0.39s total wall, 300x 
Pass: Batch: 1.191185ms GPU, 0.52s total GPU, 0.52s total wall, 439x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 0.694647ms GPU, 0.711753ms CPU, 0.30s total GPU, 0.33s total wall, 426x 
Pass: Batch: 0.659258ms GPU, 0.52s total GPU, 0.52s total wall, 788x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 1.229425ms GPU, 1.243954ms CPU, 0.39s total GPU, 0.42s total wall, 318x 
Pass: Batch: 1.220971ms GPU, 0.52s total GPU, 0.52s total wall, 429x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.315298ms GPU, 1.332349ms CPU, 0.45s total GPU, 0.48s total wall, 342x 
Pass: Batch: 1.279234ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.252005ms GPU, 1.266486ms CPU, 0.52s total GPU, 0.56s total wall, 418x 
Pass: Batch: 1.243978ms GPU, 0.52s total GPU, 0.52s total wall, 421x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.057280ms GPU, 0.074257ms CPU, 0.03s total GPU, 0.07s total wall, 498x 
Pass: Batch: 0.020473ms GPU, 1.36s total GPU, 1.36s total wall, 66318x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.055484ms GPU, 0.070234ms CPU, 0.02s total GPU, 0.06s total wall, 394x 
Pass: Batch: 0.018951ms GPU, 1.25s total GPU, 1.25s total wall, 65787x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.123958ms GPU, 0.141046ms CPU, 0.04s total GPU, 0.07s total wall, 334x 
Pass: Batch: 0.082081ms GPU, 1.48s total GPU, 1.48s total wall, 17979x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.481396ms GPU, 0.495945ms CPU, 0.17s total GPU, 0.21s total wall, 352x 
Pass: Batch: 0.476143ms GPU, 0.51s total GPU, 0.51s total wall, 1072x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.157860ms GPU, 0.174877ms CPU, 0.05s total GPU, 0.09s total wall, 348x 
Pass: Batch: 0.120884ms GPU, 0.51s total GPU, 0.51s total wall, 4248x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.954448ms GPU, 0.968909ms CPU, 0.32s total GPU, 0.36s total wall, 334x 
Pass: Batch: 0.948527ms GPU, 0.52s total GPU, 0.52s total wall, 550x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.211071ms GPU, 0.228136ms CPU, 0.07s total GPU, 0.11s total wall, 354x 
Pass: Batch: 0.177029ms GPU, 0.52s total GPU, 0.52s total wall, 2921x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.981736ms GPU, 0.996149ms CPU, 0.29s total GPU, 0.33s total wall, 300x 
Pass: Batch: 0.975119ms GPU, 0.52s total GPU, 0.52s total wall, 537x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.342566ms GPU, 0.359622ms CPU, 0.10s total GPU, 0.13s total wall, 306x 
Pass: Batch: 0.308956ms GPU, 0.52s total GPU, 0.52s total wall, 1679x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.987136ms GPU, 1.001485ms CPU, 0.04s total GPU, 0.04s total wall, 36x 
Pass: Batch: 0.977426ms GPU, 0.52s total GPU, 0.52s total wall, 535x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.567167ms GPU, 0.584223ms CPU, 0.23s total GPU, 0.26s total wall, 404x 
Pass: Batch: 0.531966ms GPU, 0.52s total GPU, 0.52s total wall, 979x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.991232ms GPU, 1.006425ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.979235ms GPU, 0.52s total GPU, 0.52s total wall, 534x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.074218ms GPU, 1.091300ms CPU, 0.33s total GPU, 0.36s total wall, 308x 
Pass: Batch: 1.038590ms GPU, 0.52s total GPU, 0.52s total wall, 503x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 0.993270ms GPU, 1.007785ms CPU, 0.31s total GPU, 0.33s total wall, 308x 
Pass: Batch: 0.981692ms GPU, 0.52s total GPU, 0.52s total wall, 531x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.057204ms GPU, 0.074161ms CPU, 0.02s total GPU, 0.05s total wall, 328x 
Pass: Batch: 0.020473ms GPU, 1.30s total GPU, 1.30s total wall, 63585x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.055154ms GPU, 0.069758ms CPU, 0.02s total GPU, 0.04s total wall, 316x 
Pass: Batch: 0.016517ms GPU, 1.30s total GPU, 1.30s total wall, 78570x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.075718ms GPU, 0.092471ms CPU, 0.03s total GPU, 0.07s total wall, 414x 
Pass: Batch: 0.034805ms GPU, 1.41s total GPU, 1.41s total wall, 40410x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.126200ms GPU, 0.140707ms CPU, 0.04s total GPU, 0.08s total wall, 306x 
Pass: Batch: 0.044712ms GPU, 0.87s total GPU, 0.87s total wall, 19518x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.081136ms GPU, 0.098310ms CPU, 0.02s total GPU, 0.06s total wall, 306x 
Pass: Batch: 0.045970ms GPU, 1.38s total GPU, 1.38s total wall, 29940x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.262976ms GPU, 0.277525ms CPU, 0.09s total GPU, 0.13s total wall, 336x 
Pass: Batch: 0.100531ms GPU, 1.26s total GPU, 1.26s total wall, 12534x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.093827ms GPU, 0.110757ms CPU, 0.04s total GPU, 0.08s total wall, 394x 
Pass: Batch: 0.063085ms GPU, 1.45s total GPU, 1.45s total wall, 22917x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.313568ms GPU, 0.328141ms CPU, 0.11s total GPU, 0.16s total wall, 356x 
Pass: Batch: 0.141260ms GPU, 1.47s total GPU, 1.47s total wall, 10440x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.136692ms GPU, 0.153589ms CPU, 0.04s total GPU, 0.08s total wall, 310x 
Pass: Batch: 0.103525ms GPU, 1.47s total GPU, 1.47s total wall, 14235x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.325692ms GPU, 0.340170ms CPU, 0.13s total GPU, 0.19s total wall, 406x 
Pass: Batch: 0.196436ms GPU, 0.52s total GPU, 0.52s total wall, 2632x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.203914ms GPU, 0.220840ms CPU, 0.07s total GPU, 0.11s total wall, 334x 
Pass: Batch: 0.170012ms GPU, 0.51s total GPU, 0.51s total wall, 2989x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.350288ms GPU, 0.364842ms CPU, 0.11s total GPU, 0.15s total wall, 306x 
Pass: Batch: 0.245567ms GPU, 0.52s total GPU, 0.52s total wall, 2115x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.338068ms GPU, 0.354947ms CPU, 0.13s total GPU, 0.18s total wall, 388x 
Pass: Batch: 0.303127ms GPU, 0.51s total GPU, 0.51s total wall, 1685x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.368426ms GPU, 0.382996ms CPU, 0.11s total GPU, 0.15s total wall, 306x 
Pass: Batch: 0.293295ms GPU, 0.52s total GPU, 0.52s total wall, 1775x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.057219ms GPU, 0.074213ms CPU, 0.02s total GPU, 0.05s total wall, 310x 
Pass: Batch: 0.020472ms GPU, 1.26s total GPU, 1.26s total wall, 61677x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.054460ms GPU, 0.068945ms CPU, 0.02s total GPU, 0.04s total wall, 302x 
Pass: Batch: 0.016512ms GPU, 1.18s total GPU, 1.18s total wall, 71301x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.062391ms GPU, 0.079421ms CPU, 0.02s total GPU, 0.05s total wall, 336x 
Pass: Batch: 0.020493ms GPU, 1.39s total GPU, 1.39s total wall, 67590x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.054577ms GPU, 0.068987ms CPU, 0.02s total GPU, 0.05s total wall, 322x 
Pass: Batch: 0.016733ms GPU, 1.18s total GPU, 1.18s total wall, 70488x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.062881ms GPU, 0.079939ms CPU, 0.02s total GPU, 0.05s total wall, 316x 
Pass: Batch: 0.024581ms GPU, 1.32s total GPU, 1.32s total wall, 53691x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.054544ms GPU, 0.069022ms CPU, 0.02s total GPU, 0.06s total wall, 422x 
Pass: Batch: 0.016786ms GPU, 1.21s total GPU, 1.21s total wall, 72243x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.063699ms GPU, 0.080758ms CPU, 0.02s total GPU, 0.05s total wall, 316x 
Pass: Batch: 0.028663ms GPU, 1.43s total GPU, 1.43s total wall, 49941x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.054530ms GPU, 0.068992ms CPU, 0.02s total GPU, 0.05s total wall, 334x 
Pass: Batch: 0.016797ms GPU, 1.21s total GPU, 1.21s total wall, 71820x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.065828ms GPU, 0.082873ms CPU, 0.02s total GPU, 0.05s total wall, 346x 
Pass: Batch: 0.030739ms GPU, 1.36s total GPU, 1.36s total wall, 44172x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.054553ms GPU, 0.068935ms CPU, 0.03s total GPU, 0.08s total wall, 544x 
Pass: Batch: 0.016803ms GPU, 1.30s total GPU, 1.30s total wall, 77580x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.068739ms GPU, 0.085824ms CPU, 0.02s total GPU, 0.05s total wall, 338x 
Pass: Batch: 0.032794ms GPU, 1.37s total GPU, 1.37s total wall, 41919x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.054572ms GPU, 0.068987ms CPU, 0.02s total GPU, 0.04s total wall, 308x 
Pass: Batch: 0.016810ms GPU, 1.24s total GPU, 1.24s total wall, 73974x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.071570ms GPU, 0.088583ms CPU, 0.03s total GPU, 0.06s total wall, 384x 
Pass: Batch: 0.034845ms GPU, 1.42s total GPU, 1.42s total wall, 40845x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.054509ms GPU, 0.068880ms CPU, 0.02s total GPU, 0.05s total wall, 334x 
Pass: Batch: 0.016790ms GPU, 1.26s total GPU, 1.26s total wall, 74874x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |           Native_FP64 |   1048576 |    350x | 628.202 us | 0.41% | 613.462 us | 0.24% |   1.709G |    855x | 608.939 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |    278x | 627.850 us | 0.21% | 613.301 us | 0.18% |   1.710G |    857x | 608.918 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |    300x | 627.879 us | 0.21% | 613.297 us | 0.21% |   1.710G |    856x | 608.918 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    310x | 648.020 us | 0.21% | 633.176 us | 0.18% |   1.656G |    843x | 618.486 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    430x | 647.804 us | 0.19% | 633.134 us | 0.16% |   1.656G |    843x | 618.477 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    516x | 647.803 us | 0.18% | 633.161 us | 0.15% |   1.656G |    845x | 618.513 us |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |    474x | 734.945 us | 0.79% | 720.246 us | 0.80% |   1.456G |    832x | 624.948 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    328x | 733.532 us | 0.70% | 719.043 us | 0.72% |   1.458G |    838x | 623.158 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    326x | 726.249 us | 0.77% | 711.728 us | 0.78% |   1.473G |    846x | 615.275 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    326x | 589.885 us | 0.15% | 575.375 us | 0.12% |   1.822G |    925x | 559.672 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |     10x | 588.428 us | 0.22% | 573.440 us | 0.00% |   1.829G |    929x | 558.035 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    306x | 582.958 us | 0.20% | 568.478 us | 0.18% |   1.845G |    936x | 553.156 us |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    304x | 662.808 us | 0.73% | 648.371 us | 0.74% |   1.617G |    890x | 586.476 us |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    366x | 662.294 us | 0.80% | 647.806 us | 0.80% |   1.619G |    903x | 585.559 us |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    352x | 666.764 us | 0.79% | 652.280 us | 0.80% |   1.608G |    888x | 589.457 us |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    350x | 575.855 us | 0.16% | 561.269 us | 0.13% |   1.868G |    952x | 544.261 us |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    302x | 573.958 us | 0.17% | 559.354 us | 0.14% |   1.875G |    955x | 542.626 us |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    302x | 578.111 us | 0.19% | 563.580 us | 0.15% |   1.861G |    949x | 547.076 us |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    348x | 565.225 us | 0.94% | 550.708 us | 0.96% |   1.904G |   1109x | 468.791 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    322x | 564.790 us | 0.87% | 550.346 us | 0.89% |   1.905G |   1109x | 468.608 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    328x | 561.285 us | 0.93% | 546.751 us | 0.91% |   1.918G |   1114x | 465.749 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    434x | 449.870 us | 0.40% | 435.307 us | 0.40% |   2.409G |   1231x | 420.540 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    306x | 449.289 us | 0.38% | 434.735 us | 0.38% |   2.412G |   1232x | 419.989 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    330x | 447.480 us | 0.44% | 432.915 us | 0.43% |   2.422G |   1244x | 418.364 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    306x |   1.310 ms | 0.09% |   1.295 ms | 0.08% | 809.609M |    408x |   1.286 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |     10x |   1.190 ms | 0.05% |   1.176 ms | 0.00% | 891.986M |    449x |   1.166 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    350x | 977.627 us | 0.11% | 963.163 us | 0.10% |   1.089G |    550x | 951.761 us |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    302x |   1.201 ms | 0.11% |   1.186 ms | 0.06% | 884.201M |    444x |   1.177 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    350x |   1.086 ms | 0.09% |   1.071 ms | 0.07% | 978.839M |    492x |   1.062 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    336x | 898.597 us | 0.13% | 884.114 us | 0.12% |   1.186G |    597x | 875.144 us |           0 |    PASS |
|            Random | inline |      SoftFloat_Inline |   1048576 |    374x |   1.698 ms | 0.99% |   1.683 ms | 1.00% | 622.876M |    374x |   1.540 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    424x |   1.630 ms | 1.13% |   1.615 ms | 1.14% | 649.315M |    424x |   1.471 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    406x |   1.531 ms | 0.84% |   1.517 ms | 0.85% | 691.291M |    406x |   1.411 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    300x |   1.170 ms | 0.12% |   1.155 ms | 0.11% | 907.868M |    457x |   1.146 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    338x |   1.050 ms | 0.12% |   1.036 ms | 0.10% |   1.013G |    509x |   1.027 ms |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    342x | 814.008 us | 0.20% | 799.353 us | 0.12% |   1.312G |    661x | 789.817 us |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    392x | 540.268 us | 0.76% | 525.792 us | 0.78% |   1.994G |   1131x | 456.736 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    342x | 538.974 us | 0.84% | 524.489 us | 0.86% |   1.999G |   1133x | 455.231 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    362x | 543.731 us | 0.96% | 529.215 us | 0.98% |   1.981G |   1115x | 463.339 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    302x | 519.547 us | 0.24% | 505.056 us | 0.21% |   2.076G |   1063x | 484.835 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    428x | 519.357 us | 0.39% | 504.870 us | 0.39% |   2.077G |   1067x | 483.353 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    388x | 524.621 us | 0.26% | 510.147 us | 0.24% |   2.055G |   1055x | 488.979 us |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |     10x | 187.073 us | 0.59% | 172.032 us | 0.00% |   6.095G |   3030x | 165.224 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |     10x | 186.615 us | 0.69% | 172.032 us | 0.00% |   6.095G |   3032x | 165.244 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |    308x | 185.540 us | 0.57% | 171.119 us | 0.60% |   6.128G |   3034x | 165.210 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    302x | 348.379 us | 0.52% | 333.865 us | 0.50% |   3.141G |   1649x | 314.136 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    332x | 348.249 us | 0.48% | 333.756 us | 0.48% |   3.142G |   1645x | 314.164 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    366x | 347.649 us | 0.50% | 333.085 us | 0.47% |   3.148G |   1643x | 313.789 us |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |    310x | 466.151 us | 0.82% | 451.647 us | 0.86% |   2.322G |   1349x | 389.066 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    322x | 465.730 us | 0.89% | 451.224 us | 0.89% |   2.324G |   1343x | 389.169 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    380x | 465.565 us | 0.84% | 451.111 us | 0.86% |   2.324G |   1342x | 388.913 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    318x | 499.132 us | 0.49% | 484.635 us | 0.51% |   2.164G |   1095x | 471.443 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    438x | 498.896 us | 0.54% | 484.342 us | 0.55% |   2.165G |   1105x | 471.304 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    340x | 497.849 us | 0.52% | 483.340 us | 0.53% |   2.169G |   1114x | 470.384 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |     10x | 119.262 us | 0.53% | 104.448 us | 0.00% |  10.039G |  15195x |  95.398 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |     10x | 119.284 us | 0.69% | 104.448 us | 0.00% |  10.039G |  15525x |  95.426 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    308x | 117.087 us | 0.82% | 102.738 us | 0.74% |  10.206G |  15543x |  94.707 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    322x | 344.528 us | 0.43% | 330.108 us | 0.41% |   3.176G |   1669x | 309.764 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    322x | 344.580 us | 0.41% | 330.100 us | 0.39% |   3.177G |   1661x | 309.741 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    372x | 344.411 us | 0.44% | 329.860 us | 0.43% |   3.179G |   1665x | 309.528 us |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    302x | 194.524 us | 1.05% | 179.985 us | 1.08% |   5.826G |   2989x | 168.054 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    304x | 194.155 us | 1.02% | 179.682 us | 1.08% |   5.836G |   2990x | 168.078 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    456x | 200.039 us | 0.64% | 185.504 us | 0.62% |   5.653G |   2928x | 172.488 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    310x | 348.084 us | 0.46% | 333.566 us | 0.44% |   3.144G |   1641x | 312.814 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    344x | 348.027 us | 0.43% | 333.497 us | 0.41% |   3.144G |   1645x | 312.842 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    368x | 347.403 us | 0.42% | 332.945 us | 0.41% |   3.149G |   1640x | 312.743 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    326x | 573.913 us | 0.61% | 559.420 us | 0.61% |   1.874G |   1045x | 497.061 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    336x | 574.085 us | 0.57% | 559.618 us | 0.57% |   1.874G |   1041x | 497.061 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    362x | 576.442 us | 0.66% | 561.912 us | 0.65% |   1.866G |   1040x | 499.832 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    350x | 551.997 us | 0.22% | 537.492 us | 0.19% |   1.951G |    998x | 517.646 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    396x | 551.757 us | 0.21% | 537.316 us | 0.19% |   1.952G |    996x | 517.676 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |     10x | 553.373 us | 0.08% | 538.624 us | 0.00% |   1.947G |    997x | 519.860 us |         442 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    436x |   1.120 ms | 1.06% |   1.106 ms | 1.07% | 948.173M |    563x | 928.282 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    340x |   1.121 ms | 1.02% |   1.107 ms | 1.04% | 947.493M |    562x | 928.551 us |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    374x |   1.175 ms | 1.11% |   1.161 ms | 1.13% | 903.460M |    530x | 985.874 us |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    308x | 987.748 us | 0.10% | 973.264 us | 0.09% |   1.077G |    544x | 959.814 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    308x | 988.949 us | 0.10% | 974.548 us | 0.08% |   1.076G |    543x | 960.899 us |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    456x |   1.061 ms | 0.08% |   1.047 ms | 0.06% |   1.002G |    506x |   1.034 ms |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    348x | 475.638 us | 0.45% | 461.151 us | 0.45% |   2.274G |   1225x | 421.499 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    558x | 475.864 us | 0.58% | 461.411 us | 0.59% |   2.273G |   1224x | 421.488 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    350x | 476.696 us | 0.44% | 462.237 us | 0.45% |   2.268G |   1227x | 422.609 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    406x | 689.434 us | 0.38% | 674.982 us | 0.38% |   1.553G |    799x | 650.700 us |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    312x | 689.513 us | 0.36% | 674.922 us | 0.35% |   1.554G |    805x | 650.829 us |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    378x | 689.188 us | 0.38% | 674.625 us | 0.39% |   1.554G |    804x | 650.240 us |      204580 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    368x | 659.309 us | 1.48% | 644.828 us | 1.51% |   1.626G |    887x | 585.781 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    512x | 659.226 us | 1.50% | 644.693 us | 1.53% |   1.626G |    889x | 585.736 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    332x | 659.438 us | 1.47% | 644.944 us | 1.49% |   1.626G |    887x | 586.635 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    312x | 695.311 us | 0.26% | 680.769 us | 0.26% |   1.540G |    791x | 656.636 us |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    312x | 695.500 us | 0.33% | 680.913 us | 0.29% |   1.540G |    796x | 656.685 us |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    398x | 695.120 us | 0.31% | 680.590 us | 0.31% |   1.541G |    788x | 656.292 us |      425368 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |    322x | 479.694 us | 0.52% | 465.074 us | 0.52% |   2.255G |   1349x | 383.839 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    306x | 376.372 us | 0.56% | 361.820 us | 0.57% |   2.898G |   1761x | 288.499 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    372x |   1.265 ms | 0.77% |   1.251 ms | 0.78% | 838.428M |    435x |   1.215 ms |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |    314x |  69.309 us | 1.31% |  54.888 us | 1.55% |  19.104G | 113691x |   8.055 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    342x |  69.415 us | 1.51% |  54.938 us | 1.53% |  19.087G | 115824x |   8.093 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    344x |  69.473 us | 1.20% |  55.016 us | 1.34% |  19.060G | 122436x |   8.080 us |      931956 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA RTX PRO 6000 Blackwell Server Edition

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |       Native_FP64 |   1048576 |    366x |  74.228 us | 1.25% |  57.204 us | 0.78% |  18.331G |  62856x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |    408x |  69.596 us | 1.39% |  55.139 us | 1.11% |  19.017G |  76737x |  16.515 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    468x | 111.113 us | 0.99% |  94.121 us | 0.95% |  11.141G |  27366x |  53.225 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    340x | 240.332 us | 2.34% | 225.925 us | 2.50% |   4.641G |   2407x | 218.170 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    312x | 143.114 us | 0.99% | 126.020 us | 0.81% |   8.321G |  16686x |  88.112 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    498x | 569.623 us | 0.93% | 555.095 us | 0.95% |   1.889G |    963x | 548.462 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    344x | 175.449 us | 0.71% | 158.499 us | 0.63% |   6.616G |  12189x | 122.946 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    334x | 649.387 us | 0.34% | 634.763 us | 0.33% |   1.652G |    832x | 628.626 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    346x | 273.006 us | 0.41% | 256.051 us | 0.32% |   4.095G |   2322x | 221.110 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    190x | 655.202 us | 0.16% | 640.819 us | 0.16% |   1.636G |    824x | 633.599 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    434x | 434.140 us | 0.30% | 417.122 us | 0.25% |   2.514G |   1360x | 381.744 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    302x | 656.423 us | 0.17% | 641.924 us | 0.16% |   1.633G |    824x | 633.590 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    434x | 789.247 us | 0.18% | 772.257 us | 0.15% |   1.358G |    709x | 736.112 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    312x | 659.595 us | 0.17% | 645.068 us | 0.14% |   1.626G |    825x | 633.629 us |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    334x |  74.329 us | 1.08% |  57.226 us | 0.69% |  18.323G |  67221x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |     10x |  70.680 us | 1.49% |  55.296 us | 0.00% |  18.963G |  66588x |  18.969 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    324x | 123.811 us | 1.02% | 106.747 us | 0.90% |   9.823G |   7678x |  65.521 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    478x | 347.835 us | 0.92% | 333.382 us | 0.93% |   3.145G |   1589x | 327.562 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    454x | 140.218 us | 0.82% | 123.096 us | 0.63% |   8.518G |   5933x |  85.228 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    316x | 641.030 us | 0.47% | 626.643 us | 0.48% |   1.673G |    851x | 617.840 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    426x | 179.937 us | 0.82% | 163.070 us | 0.59% |   6.430G |   3937x | 128.973 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    306x | 660.065 us | 0.18% | 645.481 us | 0.15% |   1.624G |    820x | 633.566 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    410x | 258.504 us | 0.40% | 241.450 us | 0.30% |   4.343G |   2478x | 207.057 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    302x | 667.693 us | 0.21% | 653.170 us | 0.18% |   1.605G |    813x | 639.442 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    418x | 405.604 us | 0.38% | 388.590 us | 0.33% |   2.698G |   1472x | 354.087 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    308x | 669.318 us | 0.17% | 654.881 us | 0.15% |   1.601G |    810x | 640.582 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    426x | 722.469 us | 0.21% | 705.510 us | 0.19% |   1.486G |    779x | 670.700 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |     10x | 667.976 us | 0.12% | 653.312 us | 0.00% |   1.605G |    811x | 641.683 us |       100.00% |           0 |    PASS |
|    compact |       0% |      uFP64_native |   1048576 |    916x |  74.253 us | 1.38% |  57.219 us | 0.68% |  18.326G |  65439x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |    422x |  69.581 us | 1.69% |  55.116 us | 2.02% |  19.025G |  72666x |  16.555 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    302x | 122.180 us | 1.00% | 105.173 us | 0.97% |   9.970G |  22821x |  63.522 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    336x | 270.658 us | 1.30% | 256.134 us | 1.32% |   4.094G |   2027x | 248.342 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    334x | 137.860 us | 0.80% | 120.832 us | 0.61% |   8.678G |  18132x |  82.471 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    334x | 521.507 us | 0.51% | 507.083 us | 0.52% |   2.068G |   1047x | 497.158 us |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    372x | 159.758 us | 0.86% | 142.753 us | 0.63% |   7.345G |   4731x | 108.616 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    322x | 559.195 us | 0.33% | 544.710 us | 0.32% |   1.925G |    982x | 530.293 us |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    482x | 236.107 us | 0.43% | 219.077 us | 0.30% |   4.786G |   2751x | 185.147 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    346x | 564.864 us | 0.21% | 550.421 us | 0.18% |   1.905G |    972x | 534.343 us |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    302x | 357.035 us | 0.30% | 339.904 us | 0.20% |   3.085G |   1689x | 307.130 us |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    344x | 570.439 us | 0.22% | 555.895 us | 0.20% |   1.886G |    967x | 536.726 us |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    442x | 646.265 us | 0.23% | 629.298 us | 0.20% |   1.666G |    875x | 596.631 us |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    500x | 569.050 us | 0.22% | 554.559 us | 0.19% |   1.891G |    964x | 537.910 us |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    380x |  74.265 us | 1.18% |  57.217 us | 0.67% |  18.326G |  61677x |  20.474 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |     10x |  70.439 us | 1.09% |  55.296 us | 0.00% |  18.963G |  72243x |  16.503 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    584x | 186.631 us | 0.71% | 169.654 us | 0.54% |   6.181G |   3994x | 128.555 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    384x | 403.862 us | 1.31% | 389.395 us | 1.35% |   2.693G |   1341x | 381.624 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    338x | 217.673 us | 0.51% | 200.598 us | 0.44% |   5.227G |   3147x | 162.911 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    308x | 865.443 us | 0.62% | 850.904 us | 0.62% |   1.232G |    619x | 843.152 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    456x | 256.195 us | 0.53% | 239.192 us | 0.43% |   4.384G |   2530x | 204.120 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    414x | 996.074 us | 0.24% | 981.496 us | 0.23% |   1.068G |    539x | 973.209 us |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    304x | 412.927 us | 0.31% | 395.880 us | 0.25% |   2.649G |   1434x | 362.016 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    314x |   1.082 ms | 0.11% |   1.067 ms | 0.10% | 982.539M |    494x |   1.059 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    336x | 657.419 us | 0.22% | 640.343 us | 0.19% |   1.638G |    861x | 604.499 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    318x |   1.112 ms | 0.10% |   1.097 ms | 0.09% | 955.678M |    481x |   1.088 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    360x |   1.202 ms | 0.12% |   1.185 ms | 0.11% | 885.193M |    456x |   1.149 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |     10x |   1.133 ms | 0.03% |   1.118 ms | 0.00% | 937.729M |    471x |   1.110 ms |       100.00% |           0 |    PASS |
|    compact |       0% |  SoftFloat_Inline |   1048576 |    334x |  74.180 us | 1.12% |  57.192 us | 0.78% |  18.334G |  62535x |  20.472 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |    418x |  70.329 us | 1.32% |  55.485 us | 1.47% |  18.898G |  66858x |  18.967 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    302x | 168.766 us | 0.70% | 151.745 us | 0.62% |   6.910G |   4673x | 110.133 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    310x | 459.966 us | 0.83% | 445.558 us | 0.84% |   2.353G |   1208x | 436.594 us |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |    408x | 194.628 us | 0.77% | 177.499 us | 0.59% |   5.907G |   3650x | 139.462 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    316x | 990.498 us | 0.39% | 976.041 us | 0.39% |   1.074G |    539x | 968.862 us |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    396x | 275.261 us | 0.42% | 258.234 us | 0.32% |   4.061G |   2305x | 223.122 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    304x |   1.132 ms | 0.16% |   1.118 ms | 0.16% | 938.232M |    472x |   1.110 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    452x | 420.698 us | 0.29% | 403.717 us | 0.24% |   2.597G |   1408x | 368.735 us |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    300x |   1.214 ms | 0.10% |   1.199 ms | 0.10% | 874.292M |    439x |   1.191 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |    426x | 711.753 us | 0.18% | 694.647 us | 0.16% |   1.510G |    788x | 659.258 us |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    318x |   1.244 ms | 0.10% |   1.229 ms | 0.09% | 852.900M |    429x |   1.221 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    342x |   1.332 ms | 0.20% |   1.315 ms | 0.19% | 797.216M |    408x |   1.279 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    418x |   1.266 ms | 0.11% |   1.252 ms | 0.10% | 837.517M |    421x |   1.244 ms |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    498x |  74.257 us | 1.41% |  57.280 us | 1.03% |  18.306G |  66318x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |    394x |  70.234 us | 1.32% |  55.484 us | 1.61% |  18.899G |  65787x |  18.951 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    334x | 141.046 us | 0.93% | 123.958 us | 0.84% |   8.459G |  17979x |  82.081 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    352x | 495.945 us | 1.08% | 481.396 us | 1.08% |   2.178G |   1072x | 476.143 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    348x | 174.877 us | 0.60% | 157.860 us | 0.48% |   6.642G |   4248x | 120.884 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    334x | 968.909 us | 0.53% | 954.448 us | 0.53% |   1.099G |    550x | 948.527 us |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    354x | 228.136 us | 0.43% | 211.071 us | 0.33% |   4.968G |   2921x | 177.029 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    300x | 996.149 us | 0.14% | 981.736 us | 0.12% |   1.068G |    537x | 975.119 us |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    306x | 359.622 us | 0.41% | 342.566 us | 0.28% |   3.061G |   1679x | 308.956 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |     36x |   1.001 ms | 0.06% | 987.136 us | 0.05% |   1.062G |    535x | 977.426 us |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    404x | 584.223 us | 0.21% | 567.167 us | 0.18% |   1.849G |    979x | 531.966 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |     10x |   1.006 ms | 0.12% | 991.232 us | 0.00% |   1.058G |    534x | 979.235 us |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    308x |   1.091 ms | 0.13% |   1.074 ms | 0.11% | 976.130M |    503x |   1.039 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    308x |   1.008 ms | 0.16% | 993.270 us | 0.05% |   1.056G |    531x | 981.692 us |       100.00% |        9344 |    FAIL |
|    compact |       0% |    FP32_Expansion |   1048576 |    328x |  74.161 us | 1.14% |  57.204 us | 0.72% |  18.331G |  63585x |  20.473 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |    316x |  69.758 us | 1.99% |  55.154 us | 1.18% |  19.012G |  78570x |  16.517 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    414x |  92.471 us | 1.68% |  75.718 us | 1.37% |  13.849G |  40410x |  34.805 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    306x | 140.707 us | 1.68% | 126.200 us | 1.81% |   8.309G |  19518x |  44.712 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    306x |  98.310 us | 1.57% |  81.136 us | 1.38% |  12.924G |  29940x |  45.970 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    336x | 277.525 us | 0.87% | 262.976 us | 0.88% |   3.987G |  12534x | 100.531 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    394x | 110.757 us | 1.29% |  93.827 us | 1.08% |  11.176G |  22917x |  63.085 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    356x | 328.141 us | 0.70% | 313.568 us | 0.67% |   3.344G |  10440x | 141.260 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    310x | 153.589 us | 1.13% | 136.692 us | 1.08% |   7.671G |  14235x | 103.525 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    406x | 340.170 us | 0.58% | 325.692 us | 0.60% |   3.220G |   2632x | 196.436 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    334x | 220.840 us | 0.97% | 203.914 us | 0.93% |   5.142G |   2989x | 170.012 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    306x | 364.842 us | 0.60% | 350.288 us | 0.62% |   2.993G |   2115x | 245.567 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    388x | 354.947 us | 0.65% | 338.068 us | 0.65% |   3.102G |   1685x | 303.127 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    306x | 382.996 us | 0.58% | 368.426 us | 0.60% |   2.846G |   1775x | 293.295 us |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |    310x |  74.213 us | 1.13% |  57.219 us | 0.73% |  18.326G |  61677x |  20.472 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    302x |  68.945 us | 1.68% |  54.460 us | 1.91% |  19.254G |  71301x |  16.512 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    336x |  79.421 us | 1.52% |  62.391 us | 1.65% |  16.807G |  67590x |  20.493 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    322x |  68.987 us | 1.48% |  54.577 us | 1.80% |  19.213G |  70488x |  16.733 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    316x |  79.939 us | 1.39% |  62.881 us | 1.44% |  16.676G |  53691x |  24.581 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    422x |  69.022 us | 2.22% |  54.544 us | 1.84% |  19.225G |  72243x |  16.786 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    316x |  80.758 us | 1.27% |  63.699 us | 1.15% |  16.461G |  49941x |  28.663 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    334x |  68.992 us | 2.16% |  54.530 us | 1.82% |  19.229G |  71820x |  16.797 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    346x |  82.873 us | 1.28% |  65.828 us | 1.24% |  15.929G |  44172x |  30.739 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    544x |  68.935 us | 1.58% |  54.553 us | 1.82% |  19.221G |  77580x |  16.803 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    338x |  85.824 us | 1.43% |  68.739 us | 1.45% |  15.254G |  41919x |  32.794 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |    308x |  68.987 us | 1.51% |  54.572 us | 1.79% |  19.214G |  73974x |  16.810 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    384x |  88.583 us | 0.96% |  71.570 us | 0.62% |  14.651G |  40845x |  34.845 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    334x |  68.880 us | 1.48% |  54.509 us | 1.85% |  19.237G |  74874x |  16.790 us |       100.00% |           0 |    PASS |
