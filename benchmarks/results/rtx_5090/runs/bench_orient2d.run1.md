# Devices

## [0] `NVIDIA GeForce RTX 5090`
* SM Version: 1200 (PTX Version: 1200)
* Number of SMs: 170
* SM Default Clock Rate: 2422 MHz
* Global Memory: 31663 MiB Free / 32171 MiB Total
* Global Memory Bus Peak: 1792 GB/sec (512-bit DDR @14001MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 98304 KiB
* Maximum Active Blocks: 24/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: No

# Log

```
Run:  [1/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.581632ms GPU, 0.596819ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.580050ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.581707ms GPU, 0.594870ms CPU, 0.08s total GPU, 0.09s total wall, 136x 
Pass: Batch: 0.577866ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.581632ms GPU, 0.595749ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.577799ms GPU, 0.52s total GPU, 0.52s total wall, 906x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.599533ms GPU, 0.612977ms CPU, 0.23s total GPU, 0.25s total wall, 378x 
Pass: Batch: 0.590579ms GPU, 0.52s total GPU, 0.52s total wall, 884x
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600245ms GPU, 0.614474ms CPU, 0.02s total GPU, 0.02s total wall, 34x 
Pass: Batch: 0.590506ms GPU, 0.52s total GPU, 0.52s total wall, 888x
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600021ms GPU, 0.613402ms CPU, 0.17s total GPU, 0.19s total wall, 286x 
Pass: Batch: 0.590376ms GPU, 0.52s total GPU, 0.52s total wall, 886x
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.667505ms GPU, 0.681334ms CPU, 0.33s total GPU, 0.36s total wall, 490x 
Pass: Batch: 0.601425ms GPU, 0.52s total GPU, 0.52s total wall, 866x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.668915ms GPU, 0.682183ms CPU, 0.28s total GPU, 0.30s total wall, 414x 
Pass: Batch: 0.600432ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.663142ms GPU, 0.676743ms CPU, 0.21s total GPU, 0.22s total wall, 310x 
Pass: Batch: 0.593217ms GPU, 0.52s total GPU, 0.52s total wall, 875x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.615287ms GPU, 0.628560ms CPU, 0.35s total GPU, 0.39s total wall, 570x 
Pass: Batch: 0.614883ms GPU, 0.53s total GPU, 0.53s total wall, 854x
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.617476ms GPU, 0.631130ms CPU, 0.32s total GPU, 0.36s total wall, 522x 
Pass: Batch: 0.613812ms GPU, 0.53s total GPU, 0.53s total wall, 857x
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.612608ms GPU, 0.625901ms CPU, 0.33s total GPU, 0.36s total wall, 536x 
Pass: Batch: 0.609122ms GPU, 0.52s total GPU, 0.52s total wall, 857x
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.613774ms GPU, 0.627234ms CPU, 0.24s total GPU, 0.26s total wall, 386x 
Pass: Batch: 0.564186ms GPU, 0.53s total GPU, 0.53s total wall, 935x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.614465ms GPU, 0.627457ms CPU, 0.21s total GPU, 0.23s total wall, 346x 
Pass: Batch: 0.563439ms GPU, 0.53s total GPU, 0.53s total wall, 935x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.619598ms GPU, 0.632823ms CPU, 0.35s total GPU, 0.38s total wall, 562x 
Pass: Batch: 0.567500ms GPU, 0.52s total GPU, 0.52s total wall, 918x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 0.612870ms GPU, 0.626517ms CPU, 0.30s total GPU, 0.33s total wall, 484x 
Pass: Batch: 0.609891ms GPU, 0.52s total GPU, 0.52s total wall, 858x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.612516ms GPU, 0.626016ms CPU, 0.30s total GPU, 0.33s total wall, 482x 
Pass: Batch: 0.608548ms GPU, 0.52s total GPU, 0.52s total wall, 856x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.610041ms GPU, 0.623305ms CPU, 0.30s total GPU, 0.33s total wall, 486x 
Pass: Batch: 0.606636ms GPU, 0.53s total GPU, 0.53s total wall, 866x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.529910ms GPU, 0.543237ms CPU, 0.16s total GPU, 0.18s total wall, 302x 
Pass: Batch: 0.456059ms GPU, 0.52s total GPU, 0.52s total wall, 1137x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.529779ms GPU, 0.542797ms CPU, 0.19s total GPU, 0.22s total wall, 364x 
Pass: Batch: 0.456458ms GPU, 0.52s total GPU, 0.52s total wall, 1142x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.525818ms GPU, 0.539170ms CPU, 0.20s total GPU, 0.22s total wall, 372x 
Pass: Batch: 0.452899ms GPU, 0.50s total GPU, 0.50s total wall, 1108x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.492758ms GPU, 0.506063ms CPU, 0.18s total GPU, 0.20s total wall, 364x 
Pass: Batch: 0.487352ms GPU, 0.52s total GPU, 0.52s total wall, 1068x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.498161ms GPU, 0.511600ms CPU, 0.21s total GPU, 0.24s total wall, 420x 
Pass: Batch: 0.487536ms GPU, 0.52s total GPU, 0.52s total wall, 1072x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.493203ms GPU, 0.506291ms CPU, 0.15s total GPU, 0.17s total wall, 314x 
Pass: Batch: 0.480621ms GPU, 0.52s total GPU, 0.52s total wall, 1076x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.251047ms GPU, 1.264586ms CPU, 0.39s total GPU, 0.41s total wall, 314x 
Pass: Batch: 1.246245ms GPU, 0.52s total GPU, 0.52s total wall, 421x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.136244ms GPU, 1.149317ms CPU, 0.34s total GPU, 0.36s total wall, 300x 
Pass: Batch: 1.130368ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 0.926632ms GPU, 0.939990ms CPU, 0.30s total GPU, 0.32s total wall, 326x 
Pass: Batch: 0.920244ms GPU, 0.52s total GPU, 0.52s total wall, 568x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.157006ms GPU, 1.170250ms CPU, 0.35s total GPU, 0.37s total wall, 304x 
Pass: Batch: 1.155719ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.051466ms GPU, 1.065362ms CPU, 0.38s total GPU, 0.40s total wall, 360x 
Pass: Batch: 1.048159ms GPU, 0.52s total GPU, 0.52s total wall, 498x
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 0.860071ms GPU, 0.873142ms CPU, 0.32s total GPU, 0.34s total wall, 368x 
Pass: Batch: 0.853449ms GPU, 0.52s total GPU, 0.52s total wall, 611x
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.589477ms GPU, 1.603099ms CPU, 0.61s total GPU, 0.63s total wall, 384x 
Pass: Batch: 1.468797ms GPU, 0.56s total GPU, 0.56s total wall, 384x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.532475ms GPU, 1.545650ms CPU, 0.64s total GPU, 0.66s total wall, 416x 
Pass: Batch: 1.405440ms GPU, 0.58s total GPU, 0.58s total wall, 416x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.473192ms GPU, 1.486724ms CPU, 0.61s total GPU, 0.64s total wall, 416x 
Pass: Batch: 1.372303ms GPU, 0.57s total GPU, 0.57s total wall, 416x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.115191ms GPU, 1.128665ms CPU, 0.45s total GPU, 0.48s total wall, 408x 
Pass: Batch: 1.111820ms GPU, 0.52s total GPU, 0.52s total wall, 470x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.003576ms GPU, 1.017092ms CPU, 0.33s total GPU, 0.35s total wall, 330x 
Pass: Batch: 0.996950ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 0.766214ms GPU, 0.779346ms CPU, 0.25s total GPU, 0.27s total wall, 328x 
Pass: Batch: 0.758803ms GPU, 0.52s total GPU, 0.52s total wall, 689x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.499319ms GPU, 0.512778ms CPU, 0.19s total GPU, 0.21s total wall, 380x 
Pass: Batch: 0.470121ms GPU, 0.53s total GPU, 0.53s total wall, 1123x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.503554ms GPU, 0.516658ms CPU, 0.17s total GPU, 0.19s total wall, 330x 
Pass: Batch: 0.469931ms GPU, 0.52s total GPU, 0.52s total wall, 1114x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.508574ms GPU, 0.522233ms CPU, 0.16s total GPU, 0.18s total wall, 310x 
Pass: Batch: 0.478660ms GPU, 0.52s total GPU, 0.52s total wall, 1094x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.612638ms GPU, 0.625867ms CPU, 0.34s total GPU, 0.37s total wall, 548x 
Pass: Batch: 0.605653ms GPU, 0.52s total GPU, 0.52s total wall, 858x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.610910ms GPU, 0.624371ms CPU, 0.34s total GPU, 0.37s total wall, 554x 
Pass: Batch: 0.604017ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.609104ms GPU, 0.622370ms CPU, 0.32s total GPU, 0.36s total wall, 532x 
Pass: Batch: 0.602429ms GPU, 0.52s total GPU, 0.52s total wall, 860x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.168844ms GPU, 0.182121ms CPU, 0.07s total GPU, 0.10s total wall, 416x 
Pass: Batch: 0.167755ms GPU, 0.52s total GPU, 0.52s total wall, 3122x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.170423ms GPU, 0.183584ms CPU, 0.04s total GPU, 0.06s total wall, 258x 
Pass: Batch: 0.167455ms GPU, 0.52s total GPU, 0.52s total wall, 3080x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.167984ms GPU, 0.181498ms CPU, 0.01s total GPU, 0.01s total wall, 42x 
Pass: Batch: 0.162292ms GPU, 0.50s total GPU, 0.50s total wall, 3086x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.382612ms GPU, 0.395743ms CPU, 0.15s total GPU, 0.18s total wall, 394x 
Pass: Batch: 0.365968ms GPU, 0.51s total GPU, 0.51s total wall, 1407x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.380732ms GPU, 0.394166ms CPU, 0.15s total GPU, 0.18s total wall, 396x 
Pass: Batch: 0.365871ms GPU, 0.52s total GPU, 0.52s total wall, 1415x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.378935ms GPU, 0.392141ms CPU, 0.13s total GPU, 0.15s total wall, 334x 
Pass: Batch: 0.365730ms GPU, 0.51s total GPU, 0.51s total wall, 1384x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.417556ms GPU, 0.430836ms CPU, 0.14s total GPU, 0.16s total wall, 332x 
Pass: Batch: 0.385166ms GPU, 0.53s total GPU, 0.53s total wall, 1383x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.421919ms GPU, 0.435011ms CPU, 0.14s total GPU, 0.16s total wall, 336x 
Pass: Batch: 0.385959ms GPU, 0.52s total GPU, 0.52s total wall, 1340x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.417339ms GPU, 0.430635ms CPU, 0.13s total GPU, 0.15s total wall, 312x 
Pass: Batch: 0.382683ms GPU, 0.53s total GPU, 0.53s total wall, 1391x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.567328ms GPU, 0.580462ms CPU, 0.32s total GPU, 0.35s total wall, 558x 
Pass: Batch: 0.563321ms GPU, 0.52s total GPU, 0.52s total wall, 926x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.571380ms GPU, 0.584633ms CPU, 0.19s total GPU, 0.21s total wall, 324x 
Pass: Batch: 0.562349ms GPU, 0.52s total GPU, 0.52s total wall, 921x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.561869ms GPU, 0.574899ms CPU, 0.23s total GPU, 0.26s total wall, 414x 
Pass: Batch: 0.550284ms GPU, 0.52s total GPU, 0.52s total wall, 936x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098449ms GPU, 0.112078ms CPU, 0.03s total GPU, 0.05s total wall, 300x 
Pass: Batch: 0.096567ms GPU, 0.52s total GPU, 0.52s total wall, 5353x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.099125ms GPU, 0.112186ms CPU, 0.05s total GPU, 0.09s total wall, 538x 
Pass: Batch: 0.096376ms GPU, 0.52s total GPU, 0.52s total wall, 5346x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098307ms GPU, 0.112119ms CPU, 0.01s total GPU, 0.01s total wall, 60x 
Pass: Batch: 0.093337ms GPU, 0.50s total GPU, 0.50s total wall, 5373x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.376953ms GPU, 0.390102ms CPU, 0.13s total GPU, 0.16s total wall, 356x 
Pass: Batch: 0.362741ms GPU, 0.52s total GPU, 0.52s total wall, 1428x
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.376719ms GPU, 0.390074ms CPU, 0.14s total GPU, 0.16s total wall, 362x 
Pass: Batch: 0.362707ms GPU, 0.52s total GPU, 0.52s total wall, 1438x
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.376499ms GPU, 0.389641ms CPU, 0.19s total GPU, 0.22s total wall, 506x 
Pass: Batch: 0.362500ms GPU, 0.52s total GPU, 0.52s total wall, 1434x
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.170077ms GPU, 0.183596ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.167474ms GPU, 0.52s total GPU, 0.52s total wall, 3078x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.174173ms GPU, 0.187445ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.168610ms GPU, 0.51s total GPU, 0.51s total wall, 3037x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.176402ms GPU, 0.189755ms CPU, 0.02s total GPU, 0.03s total wall, 120x 
Pass: Batch: 0.169813ms GPU, 0.51s total GPU, 0.51s total wall, 2980x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.381967ms GPU, 0.395579ms CPU, 0.16s total GPU, 0.18s total wall, 412x 
Pass: Batch: 0.365657ms GPU, 0.52s total GPU, 0.52s total wall, 1420x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.380519ms GPU, 0.393730ms CPU, 0.11s total GPU, 0.13s total wall, 300x 
Pass: Batch: 0.365573ms GPU, 0.52s total GPU, 0.52s total wall, 1413x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.379295ms GPU, 0.392750ms CPU, 0.13s total GPU, 0.15s total wall, 336x 
Pass: Batch: 0.365433ms GPU, 0.52s total GPU, 0.52s total wall, 1416x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.527280ms GPU, 0.540551ms CPU, 0.23s total GPU, 0.26s total wall, 434x 
Pass: Batch: 0.492390ms GPU, 0.52s total GPU, 0.52s total wall, 1058x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.532954ms GPU, 0.546073ms CPU, 0.20s total GPU, 0.22s total wall, 376x 
Pass: Batch: 0.492797ms GPU, 0.52s total GPU, 0.52s total wall, 1052x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.529697ms GPU, 0.543071ms CPU, 0.17s total GPU, 0.20s total wall, 330x 
Pass: Batch: 0.487357ms GPU, 0.52s total GPU, 0.52s total wall, 1057x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.554083ms GPU, 0.567248ms CPU, 0.28s total GPU, 0.31s total wall, 506x 
Pass: Batch: 0.548705ms GPU, 0.51s total GPU, 0.51s total wall, 930x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.554492ms GPU, 0.568045ms CPU, 0.27s total GPU, 0.30s total wall, 486x 
Pass: Batch: 0.548402ms GPU, 0.52s total GPU, 0.52s total wall, 956x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.535404ms GPU, 0.548408ms CPU, 0.18s total GPU, 0.20s total wall, 330x 
Pass: Batch: 0.530413ms GPU, 0.52s total GPU, 0.52s total wall, 986x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.022386ms GPU, 1.035687ms CPU, 0.41s total GPU, 0.43s total wall, 400x 
Pass: Batch: 0.916794ms GPU, 0.52s total GPU, 0.52s total wall, 567x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.021634ms GPU, 1.034703ms CPU, 0.33s total GPU, 0.35s total wall, 324x 
Pass: Batch: 0.917126ms GPU, 0.52s total GPU, 0.52s total wall, 569x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.071038ms GPU, 1.084355ms CPU, 0.33s total GPU, 0.35s total wall, 308x 
Pass: Batch: 0.967762ms GPU, 0.52s total GPU, 0.52s total wall, 538x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.989996ms GPU, 1.003286ms CPU, 0.44s total GPU, 0.47s total wall, 444x 
Pass: Batch: 0.987406ms GPU, 0.52s total GPU, 0.52s total wall, 527x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.992017ms GPU, 1.005433ms CPU, 0.36s total GPU, 0.38s total wall, 360x 
Pass: Batch: 0.987321ms GPU, 0.52s total GPU, 0.52s total wall, 526x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.043050ms GPU, 1.056224ms CPU, 0.33s total GPU, 0.35s total wall, 318x 
Pass: Batch: 1.035569ms GPU, 0.52s total GPU, 0.52s total wall, 503x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.450830ms GPU, 0.464195ms CPU, 0.15s total GPU, 0.17s total wall, 334x 
Pass: Batch: 0.416962ms GPU, 0.52s total GPU, 0.52s total wall, 1243x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.451788ms GPU, 0.465759ms CPU, 0.15s total GPU, 0.17s total wall, 332x 
Pass: Batch: 0.416704ms GPU, 0.52s total GPU, 0.52s total wall, 1243x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.449639ms GPU, 0.463067ms CPU, 0.15s total GPU, 0.17s total wall, 334x 
Pass: Batch: 0.411928ms GPU, 0.51s total GPU, 0.51s total wall, 1247x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.796672ms GPU, 0.809915ms CPU, 0.28s total GPU, 0.30s total wall, 348x 
Pass: Batch: 0.777416ms GPU, 0.52s total GPU, 0.52s total wall, 671x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.795252ms GPU, 0.808513ms CPU, 0.26s total GPU, 0.28s total wall, 326x 
Pass: Batch: 0.776419ms GPU, 0.52s total GPU, 0.52s total wall, 671x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.790495ms GPU, 0.803685ms CPU, 0.24s total GPU, 0.26s total wall, 306x 
Pass: Batch: 0.771812ms GPU, 0.52s total GPU, 0.52s total wall, 677x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.612261ms GPU, 0.625648ms CPU, 0.30s total GPU, 0.33s total wall, 488x 
Pass: Batch: 0.572717ms GPU, 0.52s total GPU, 0.52s total wall, 909x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.616855ms GPU, 0.629884ms CPU, 0.24s total GPU, 0.26s total wall, 388x 
Pass: Batch: 0.573426ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.616007ms GPU, 0.629501ms CPU, 0.20s total GPU, 0.22s total wall, 330x 
Pass: Batch: 0.572706ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.820483ms GPU, 0.833663ms CPU, 0.30s total GPU, 0.32s total wall, 364x 
Pass: Batch: 0.805691ms GPU, 0.52s total GPU, 0.52s total wall, 649x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.820822ms GPU, 0.834121ms CPU, 0.28s total GPU, 0.31s total wall, 346x 
Pass: Batch: 0.804011ms GPU, 0.52s total GPU, 0.52s total wall, 651x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.816118ms GPU, 0.829274ms CPU, 0.31s total GPU, 0.33s total wall, 376x 
Pass: Batch: 0.799283ms GPU, 0.52s total GPU, 0.52s total wall, 649x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.498583ms GPU, 0.511918ms CPU, 0.17s total GPU, 0.20s total wall, 332x 
Pass: Batch: 0.458729ms GPU, 0.52s total GPU, 0.52s total wall, 1143x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.385546ms GPU, 0.398612ms CPU, 0.16s total GPU, 0.20s total wall, 424x 
Pass: Batch: 0.349878ms GPU, 0.53s total GPU, 0.53s total wall, 1516x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.315148ms GPU, 1.328745ms CPU, 0.45s total GPU, 0.48s total wall, 340x 
Pass: Batch: 1.308519ms GPU, 0.52s total GPU, 0.52s total wall, 401x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041198ms GPU, 0.054293ms CPU, 0.01s total GPU, 0.04s total wall, 344x 
Pass: Batch: 0.008923ms GPU, 1.01s total GPU, 1.01s total wall, 113691x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041180ms GPU, 0.054914ms CPU, 0.01s total GPU, 0.03s total wall, 316x 
Pass: Batch: 0.008978ms GPU, 0.93s total GPU, 0.93s total wall, 103659x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054366ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.008738ms GPU, 0.92s total GPU, 0.92s total wall, 104760x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.042983ms GPU, 0.058871ms CPU, 0.02s total GPU, 0.05s total wall, 430x 
Pass: Batch: 0.018441ms GPU, 1.25s total GPU, 1.25s total wall, 67776x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.040959ms GPU, 0.054207ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.015545ms GPU, 1.13s total GPU, 1.13s total wall, 72882x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.076114ms GPU, 0.092865ms CPU, 0.03s total GPU, 0.06s total wall, 418x 
Pass: Batch: 0.047080ms GPU, 0.51s total GPU, 0.51s total wall, 10742x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.204943ms GPU, 0.218279ms CPU, 0.06s total GPU, 0.09s total wall, 316x 
Pass: Batch: 0.200110ms GPU, 1.49s total GPU, 1.49s total wall, 7431x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.104165ms GPU, 0.120125ms CPU, 0.04s total GPU, 0.07s total wall, 410x 
Pass: Batch: 0.077767ms GPU, 0.51s total GPU, 0.51s total wall, 6552x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.510790ms GPU, 0.523932ms CPU, 0.17s total GPU, 0.21s total wall, 342x 
Pass: Batch: 0.506020ms GPU, 0.52s total GPU, 0.52s total wall, 1030x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.131307ms GPU, 0.147622ms CPU, 0.04s total GPU, 0.07s total wall, 340x 
Pass: Batch: 0.106551ms GPU, 0.51s total GPU, 0.51s total wall, 4753x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.591905ms GPU, 0.605464ms CPU, 0.18s total GPU, 0.21s total wall, 306x 
Pass: Batch: 0.587340ms GPU, 0.52s total GPU, 0.52s total wall, 890x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.239561ms GPU, 0.256028ms CPU, 0.08s total GPU, 0.11s total wall, 346x 
Pass: Batch: 0.215101ms GPU, 0.52s total GPU, 0.52s total wall, 2420x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.609558ms GPU, 0.622726ms CPU, 0.22s total GPU, 0.25s total wall, 354x 
Pass: Batch: 0.604815ms GPU, 0.52s total GPU, 0.52s total wall, 865x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.401408ms GPU, 0.418420ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.377152ms GPU, 0.52s total GPU, 0.52s total wall, 1390x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.609793ms GPU, 0.623006ms CPU, 0.23s total GPU, 0.27s total wall, 382x 
Pass: Batch: 0.604961ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.727551ms GPU, 0.743758ms CPU, 0.30s total GPU, 0.33s total wall, 418x 
Pass: Batch: 0.702307ms GPU, 0.52s total GPU, 0.52s total wall, 747x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.610991ms GPU, 0.624147ms CPU, 0.19s total GPU, 0.21s total wall, 310x 
Pass: Batch: 0.604966ms GPU, 0.52s total GPU, 0.52s total wall, 864x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.043033ms GPU, 0.059078ms CPU, 0.02s total GPU, 0.06s total wall, 530x 
Pass: Batch: 0.018441ms GPU, 1.18s total GPU, 1.18s total wall, 64245x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.040960ms GPU, 0.055017ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017799ms GPU, 1.18s total GPU, 1.18s total wall, 66231x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.086633ms GPU, 0.103397ms CPU, 0.03s total GPU, 0.06s total wall, 380x 
Pass: Batch: 0.057315ms GPU, 0.50s total GPU, 0.50s total wall, 8730x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.308004ms GPU, 0.321051ms CPU, 0.17s total GPU, 0.22s total wall, 558x 
Pass: Batch: 0.301783ms GPU, 0.52s total GPU, 0.52s total wall, 1719x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.102132ms GPU, 0.118297ms CPU, 0.04s total GPU, 0.07s total wall, 426x 
Pass: Batch: 0.075215ms GPU, 1.50s total GPU, 1.50s total wall, 19878x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.580576ms GPU, 0.593855ms CPU, 0.18s total GPU, 0.21s total wall, 316x 
Pass: Batch: 0.572712ms GPU, 0.53s total GPU, 0.53s total wall, 918x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.137339ms GPU, 0.153305ms CPU, 0.05s total GPU, 0.08s total wall, 384x 
Pass: Batch: 0.112168ms GPU, 0.51s total GPU, 0.51s total wall, 4518x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.609462ms GPU, 0.622649ms CPU, 0.23s total GPU, 0.27s total wall, 384x 
Pass: Batch: 0.600511ms GPU, 0.52s total GPU, 0.52s total wall, 868x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.233743ms GPU, 0.250397ms CPU, 0.08s total GPU, 0.10s total wall, 326x 
Pass: Batch: 0.208807ms GPU, 0.51s total GPU, 0.51s total wall, 2463x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.620844ms GPU, 0.634018ms CPU, 0.25s total GPU, 0.29s total wall, 410x 
Pass: Batch: 0.607851ms GPU, 0.52s total GPU, 0.52s total wall, 854x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.380792ms GPU, 0.396856ms CPU, 0.14s total GPU, 0.16s total wall, 366x 
Pass: Batch: 0.357675ms GPU, 0.52s total GPU, 0.52s total wall, 1461x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 0.641265ms GPU, 0.654551ms CPU, 0.20s total GPU, 0.22s total wall, 314x 
Pass: Batch: 0.636230ms GPU, 0.52s total GPU, 0.52s total wall, 824x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.710811ms GPU, 0.727620ms CPU, 0.25s total GPU, 0.28s total wall, 356x 
Pass: Batch: 0.693538ms GPU, 0.52s total GPU, 0.52s total wall, 752x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.656018ms GPU, 0.669276ms CPU, 0.24s total GPU, 0.26s total wall, 366x 
Pass: Batch: 0.659178ms GPU, 0.52s total GPU, 0.52s total wall, 795x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.043101ms GPU, 0.059778ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.018441ms GPU, 1.22s total GPU, 1.22s total wall, 66141x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.040960ms GPU, 0.054771ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015593ms GPU, 1.16s total GPU, 1.16s total wall, 74421x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.085787ms GPU, 0.104209ms CPU, 0.03s total GPU, 0.05s total wall, 352x 
Pass: Batch: 0.055323ms GPU, 1.41s total GPU, 1.41s total wall, 25563x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.232599ms GPU, 0.245790ms CPU, 0.10s total GPU, 0.14s total wall, 428x 
Pass: Batch: 0.226110ms GPU, 0.52s total GPU, 0.52s total wall, 2320x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.100098ms GPU, 0.116291ms CPU, 0.04s total GPU, 0.06s total wall, 368x 
Pass: Batch: 0.073411ms GPU, 0.51s total GPU, 0.51s total wall, 6945x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 0.469785ms GPU, 0.482927ms CPU, 0.15s total GPU, 0.18s total wall, 320x 
Pass: Batch: 0.460498ms GPU, 0.52s total GPU, 0.52s total wall, 1129x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.126754ms GPU, 0.143532ms CPU, 0.04s total GPU, 0.06s total wall, 314x 
Pass: Batch: 0.101013ms GPU, 1.48s total GPU, 1.48s total wall, 14697x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 0.515414ms GPU, 0.528651ms CPU, 0.17s total GPU, 0.20s total wall, 336x 
Pass: Batch: 0.504968ms GPU, 0.52s total GPU, 0.52s total wall, 1032x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.222990ms GPU, 0.239099ms CPU, 0.11s total GPU, 0.15s total wall, 508x 
Pass: Batch: 0.196685ms GPU, 0.53s total GPU, 0.53s total wall, 2678x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 0.541751ms GPU, 0.554896ms CPU, 0.20s total GPU, 0.24s total wall, 378x 
Pass: Batch: 0.535850ms GPU, 0.52s total GPU, 0.52s total wall, 974x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 0.368271ms GPU, 0.384409ms CPU, 0.16s total GPU, 0.19s total wall, 434x 
Pass: Batch: 0.346443ms GPU, 0.53s total GPU, 0.53s total wall, 1520x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 0.610057ms GPU, 0.623351ms CPU, 0.33s total GPU, 0.37s total wall, 546x 
Pass: Batch: 0.600791ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 0.698489ms GPU, 0.714912ms CPU, 0.27s total GPU, 0.29s total wall, 384x 
Pass: Batch: 0.676665ms GPU, 0.51s total GPU, 0.51s total wall, 761x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 0.624171ms GPU, 0.637472ms CPU, 0.40s total GPU, 0.44s total wall, 642x 
Pass: Batch: 0.621586ms GPU, 0.52s total GPU, 0.52s total wall, 834x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.043008ms GPU, 0.060002ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.27s total GPU, 1.27s total wall, 68913x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.040960ms GPU, 0.055097ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015548ms GPU, 1.16s total GPU, 1.16s total wall, 74532x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.139673ms GPU, 0.155664ms CPU, 0.05s total GPU, 0.08s total wall, 384x 
Pass: Batch: 0.110541ms GPU, 0.51s total GPU, 0.51s total wall, 4646x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.359935ms GPU, 0.372996ms CPU, 0.12s total GPU, 0.14s total wall, 324x 
Pass: Batch: 0.353896ms GPU, 0.53s total GPU, 0.53s total wall, 1495x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.166758ms GPU, 0.182924ms CPU, 0.06s total GPU, 0.08s total wall, 330x 
Pass: Batch: 0.140096ms GPU, 0.51s total GPU, 0.51s total wall, 3649x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.785037ms GPU, 0.798246ms CPU, 0.34s total GPU, 0.38s total wall, 432x 
Pass: Batch: 0.779384ms GPU, 0.52s total GPU, 0.52s total wall, 673x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.200776ms GPU, 0.216866ms CPU, 0.08s total GPU, 0.11s total wall, 400x 
Pass: Batch: 0.176104ms GPU, 0.52s total GPU, 0.52s total wall, 2948x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 0.918485ms GPU, 0.931836ms CPU, 0.30s total GPU, 0.33s total wall, 332x 
Pass: Batch: 0.912716ms GPU, 0.52s total GPU, 0.52s total wall, 575x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.371047ms GPU, 0.387110ms CPU, 0.13s total GPU, 0.15s total wall, 346x 
Pass: Batch: 0.347218ms GPU, 0.52s total GPU, 0.52s total wall, 1491x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.015849ms GPU, 1.029062ms CPU, 0.33s total GPU, 0.36s total wall, 326x 
Pass: Batch: 1.013427ms GPU, 0.53s total GPU, 0.53s total wall, 519x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.621627ms GPU, 0.637668ms CPU, 0.44s total GPU, 0.49s total wall, 712x 
Pass: Batch: 0.599943ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.063845ms GPU, 1.077299ms CPU, 0.33s total GPU, 0.36s total wall, 314x 
Pass: Batch: 1.058295ms GPU, 0.52s total GPU, 0.52s total wall, 495x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.177664ms GPU, 1.194108ms CPU, 0.55s total GPU, 0.58s total wall, 464x 
Pass: Batch: 1.153340ms GPU, 0.54s total GPU, 0.54s total wall, 464x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.094711ms GPU, 1.107878ms CPU, 0.57s total GPU, 0.61s total wall, 524x 
Pass: Batch: 1.092891ms GPU, 0.57s total GPU, 0.57s total wall, 524x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.043044ms GPU, 0.059541ms CPU, 0.02s total GPU, 0.05s total wall, 466x 
Pass: Batch: 0.018441ms GPU, 1.18s total GPU, 1.18s total wall, 63831x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.041053ms GPU, 0.055082ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.017799ms GPU, 1.21s total GPU, 1.21s total wall, 67776x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.124928ms GPU, 0.141834ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.094297ms GPU, 0.51s total GPU, 0.51s total wall, 5359x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.410394ms GPU, 0.423656ms CPU, 0.14s total GPU, 0.17s total wall, 338x 
Pass: Batch: 0.402410ms GPU, 0.52s total GPU, 0.52s total wall, 1281x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.147278ms GPU, 0.163444ms CPU, 0.06s total GPU, 0.08s total wall, 376x 
Pass: Batch: 0.120747ms GPU, 0.51s total GPU, 0.51s total wall, 4197x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.903795ms GPU, 0.916889ms CPU, 0.44s total GPU, 0.48s total wall, 486x 
Pass: Batch: 0.897626ms GPU, 0.52s total GPU, 0.52s total wall, 583x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.216450ms GPU, 0.232631ms CPU, 0.08s total GPU, 0.11s total wall, 386x 
Pass: Batch: 0.192494ms GPU, 0.52s total GPU, 0.52s total wall, 2681x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 1.055374ms GPU, 1.068744ms CPU, 0.32s total GPU, 0.35s total wall, 304x 
Pass: Batch: 1.049213ms GPU, 0.52s total GPU, 0.52s total wall, 500x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 0.395754ms GPU, 0.411783ms CPU, 0.12s total GPU, 0.14s total wall, 310x 
Pass: Batch: 0.373319ms GPU, 0.52s total GPU, 0.52s total wall, 1394x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.141996ms GPU, 1.155074ms CPU, 0.35s total GPU, 0.37s total wall, 304x 
Pass: Batch: 1.136289ms GPU, 0.52s total GPU, 0.52s total wall, 461x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 0.670848ms GPU, 0.687171ms CPU, 0.27s total GPU, 0.30s total wall, 402x 
Pass: Batch: 0.647648ms GPU, 0.52s total GPU, 0.52s total wall, 809x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 1.171744ms GPU, 1.184877ms CPU, 0.36s total GPU, 0.38s total wall, 304x 
Pass: Batch: 1.165590ms GPU, 0.52s total GPU, 0.52s total wall, 450x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.256434ms GPU, 1.272703ms CPU, 0.43s total GPU, 0.45s total wall, 344x 
Pass: Batch: 1.232745ms GPU, 0.53s total GPU, 0.53s total wall, 426x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.195369ms GPU, 1.208394ms CPU, 0.38s total GPU, 0.40s total wall, 318x 
Pass: Batch: 1.203718ms GPU, 0.53s total GPU, 0.53s total wall, 441x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.043008ms GPU, 0.062353ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018442ms GPU, 1.14s total GPU, 1.14s total wall, 62064x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.040960ms GPU, 0.054691ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017803ms GPU, 1.20s total GPU, 1.20s total wall, 67314x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.101424ms GPU, 0.117687ms CPU, 0.04s total GPU, 0.06s total wall, 364x 
Pass: Batch: 0.071698ms GPU, 0.51s total GPU, 0.51s total wall, 7113x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.440956ms GPU, 0.454219ms CPU, 0.13s total GPU, 0.16s total wall, 306x 
Pass: Batch: 0.435978ms GPU, 0.52s total GPU, 0.52s total wall, 1201x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.131306ms GPU, 0.147299ms CPU, 0.04s total GPU, 0.06s total wall, 318x 
Pass: Batch: 0.104417ms GPU, 0.50s total GPU, 0.50s total wall, 4827x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.885280ms GPU, 0.898528ms CPU, 0.29s total GPU, 0.31s total wall, 324x 
Pass: Batch: 0.880155ms GPU, 0.52s total GPU, 0.52s total wall, 595x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.178176ms GPU, 0.195331ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.153473ms GPU, 0.51s total GPU, 0.51s total wall, 3338x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.937286ms GPU, 0.950420ms CPU, 0.28s total GPU, 0.31s total wall, 302x 
Pass: Batch: 0.932689ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.331929ms GPU, 0.348211ms CPU, 0.12s total GPU, 0.14s total wall, 352x 
Pass: Batch: 0.310668ms GPU, 0.52s total GPU, 0.52s total wall, 1679x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.959255ms GPU, 0.972468ms CPU, 0.30s total GPU, 0.33s total wall, 314x 
Pass: Batch: 0.952675ms GPU, 0.52s total GPU, 0.52s total wall, 545x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.567381ms GPU, 0.583550ms CPU, 0.22s total GPU, 0.25s total wall, 394x 
Pass: Batch: 0.545855ms GPU, 0.52s total GPU, 0.52s total wall, 957x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.977724ms GPU, 0.990821ms CPU, 0.40s total GPU, 0.43s total wall, 408x 
Pass: Batch: 0.973111ms GPU, 0.52s total GPU, 0.52s total wall, 536x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.069491ms GPU, 1.085693ms CPU, 0.34s total GPU, 0.36s total wall, 318x 
Pass: Batch: 1.049403ms GPU, 0.52s total GPU, 0.52s total wall, 498x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.004872ms GPU, 1.018121ms CPU, 0.39s total GPU, 0.41s total wall, 388x 
Pass: Batch: 1.003990ms GPU, 0.52s total GPU, 0.52s total wall, 518x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.043041ms GPU, 0.059228ms CPU, 0.02s total GPU, 0.04s total wall, 364x 
Pass: Batch: 0.018441ms GPU, 1.24s total GPU, 1.24s total wall, 67407x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.041007ms GPU, 0.054138ms CPU, 0.02s total GPU, 0.05s total wall, 436x 
Pass: Batch: 0.015545ms GPU, 1.23s total GPU, 1.23s total wall, 79326x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.059545ms GPU, 0.075659ms CPU, 0.02s total GPU, 0.04s total wall, 334x 
Pass: Batch: 0.030738ms GPU, 1.46s total GPU, 1.46s total wall, 47352x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.120110ms GPU, 0.133335ms CPU, 0.05s total GPU, 0.08s total wall, 400x 
Pass: Batch: 0.058243ms GPU, 1.07s total GPU, 1.07s total wall, 18390x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.068837ms GPU, 0.084580ms CPU, 0.03s total GPU, 0.07s total wall, 434x 
Pass: Batch: 0.045345ms GPU, 1.45s total GPU, 1.45s total wall, 31914x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.252398ms GPU, 0.265540ms CPU, 0.14s total GPU, 0.20s total wall, 572x 
Pass: Batch: 0.138597ms GPU, 1.39s total GPU, 1.39s total wall, 10050x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.084172ms GPU, 0.100235ms CPU, 0.04s total GPU, 0.09s total wall, 500x 
Pass: Batch: 0.063140ms GPU, 1.46s total GPU, 1.46s total wall, 23100x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.312671ms GPU, 0.325788ms CPU, 0.10s total GPU, 0.12s total wall, 304x 
Pass: Batch: 0.192762ms GPU, 0.51s total GPU, 0.51s total wall, 2666x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.132680ms GPU, 0.148703ms CPU, 0.07s total GPU, 0.12s total wall, 542x 
Pass: Batch: 0.109150ms GPU, 1.50s total GPU, 1.50s total wall, 13713x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.350983ms GPU, 0.364066ms CPU, 0.11s total GPU, 0.14s total wall, 304x 
Pass: Batch: 0.261472ms GPU, 0.54s total GPU, 0.54s total wall, 2047x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.209114ms GPU, 0.225372ms CPU, 0.08s total GPU, 0.12s total wall, 384x 
Pass: Batch: 0.184205ms GPU, 0.51s total GPU, 0.51s total wall, 2766x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.380445ms GPU, 0.393746ms CPU, 0.12s total GPU, 0.15s total wall, 320x 
Pass: Batch: 0.313093ms GPU, 0.53s total GPU, 0.53s total wall, 1683x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.367843ms GPU, 0.383912ms CPU, 0.18s total GPU, 0.22s total wall, 484x 
Pass: Batch: 0.340476ms GPU, 0.52s total GPU, 0.52s total wall, 1527x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.391627ms GPU, 0.404715ms CPU, 0.14s total GPU, 0.18s total wall, 360x 
Pass: Batch: 0.354693ms GPU, 0.52s total GPU, 0.52s total wall, 1463x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.043025ms GPU, 0.058890ms CPU, 0.01s total GPU, 0.03s total wall, 302x 
Pass: Batch: 0.018441ms GPU, 1.16s total GPU, 1.16s total wall, 62934x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.055023ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015502ms GPU, 1.15s total GPU, 1.15s total wall, 74310x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.049343ms GPU, 0.065406ms CPU, 0.02s total GPU, 0.04s total wall, 368x 
Pass: Batch: 0.020470ms GPU, 1.32s total GPU, 1.32s total wall, 64245x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.040959ms GPU, 0.054332ms CPU, 0.00s total GPU, 0.01s total wall, 48x 
Pass: Batch: 0.015707ms GPU, 1.17s total GPU, 1.17s total wall, 74196x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.050768ms GPU, 0.066941ms CPU, 0.02s total GPU, 0.04s total wall, 328x 
Pass: Batch: 0.024522ms GPU, 1.46s total GPU, 1.46s total wall, 59520x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054515ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015752ms GPU, 1.18s total GPU, 1.18s total wall, 74874x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.051411ms GPU, 0.067273ms CPU, 0.02s total GPU, 0.04s total wall, 370x 
Pass: Batch: 0.026638ms GPU, 1.42s total GPU, 1.42s total wall, 53400x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054437ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015766ms GPU, 1.14s total GPU, 1.14s total wall, 72243x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.054150ms GPU, 0.070293ms CPU, 0.02s total GPU, 0.04s total wall, 340x 
Pass: Batch: 0.030705ms GPU, 1.47s total GPU, 1.47s total wall, 47811x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.040959ms GPU, 0.054418ms CPU, 0.00s total GPU, 0.00s total wall, 40x 
Pass: Batch: 0.015795ms GPU, 1.17s total GPU, 1.17s total wall, 73863x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.057331ms GPU, 0.073403ms CPU, 0.02s total GPU, 0.04s total wall, 348x 
Pass: Batch: 0.032756ms GPU, 1.48s total GPU, 1.48s total wall, 45183x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.040912ms GPU, 0.054027ms CPU, 0.01s total GPU, 0.04s total wall, 336x 
Pass: Batch: 0.015776ms GPU, 1.17s total GPU, 1.17s total wall, 73863x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.060068ms GPU, 0.076170ms CPU, 0.02s total GPU, 0.04s total wall, 346x 
Pass: Batch: 0.034799ms GPU, 1.48s total GPU, 1.48s total wall, 42462x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.040989ms GPU, 0.054039ms CPU, 0.01s total GPU, 0.04s total wall, 348x 
Pass: Batch: 0.015755ms GPU, 1.18s total GPU, 1.18s total wall, 74760x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|--------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |           Native_FP64 |   1048576 |     10x | 596.819 us |  0.40% | 581.632 us | 0.00% |   1.803G |    905x | 580.050 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |    136x | 594.870 us |  0.11% | 581.707 us | 0.07% |   1.803G |    905x | 577.866 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |     10x | 595.749 us |  0.16% | 581.632 us | 0.00% |   1.803G |    906x | 577.799 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    378x | 612.977 us |  0.24% | 599.533 us | 0.22% |   1.749G |    884x | 590.579 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |     34x | 614.474 us |  0.20% | 600.245 us | 0.10% |   1.747G |    888x | 590.506 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    286x | 613.402 us |  0.14% | 600.021 us | 0.09% |   1.748G |    886x | 590.376 us |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |    490x | 681.334 us |  0.62% | 667.505 us | 0.63% |   1.571G |    866x | 601.425 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    414x | 682.183 us |  0.54% | 668.915 us | 0.54% |   1.568G |    862x | 600.432 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    310x | 676.743 us |  0.65% | 663.142 us | 0.65% |   1.581G |    875x | 593.217 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    570x | 628.560 us |  0.82% | 615.287 us | 0.86% |   1.704G |    854x | 614.883 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    522x | 631.130 us |  0.60% | 617.476 us | 0.62% |   1.698G |    857x | 613.812 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    536x | 625.901 us |  0.60% | 612.608 us | 0.57% |   1.712G |    857x | 609.122 us |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    386x | 627.234 us |  0.93% | 613.774 us | 0.93% |   1.708G |    935x | 564.186 us |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    346x | 627.457 us |  1.01% | 614.465 us | 1.02% |   1.706G |    935x | 563.439 us |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    562x | 632.823 us |  0.81% | 619.598 us | 0.81% |   1.692G |    918x | 567.500 us |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    484x | 626.517 us |  1.46% | 612.870 us | 0.69% |   1.711G |    858x | 609.891 us |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    482x | 626.016 us |  0.66% | 612.516 us | 0.66% |   1.712G |    856x | 608.548 us |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    486x | 623.305 us |  0.62% | 610.041 us | 0.62% |   1.719G |    866x | 606.636 us |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    302x | 543.237 us |  0.31% | 529.910 us | 0.25% |   1.979G |   1137x | 456.059 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    364x | 542.797 us |  0.32% | 529.779 us | 0.31% |   1.979G |   1142x | 456.458 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    372x | 539.170 us |  0.29% | 525.818 us | 0.25% |   1.994G |   1108x | 452.899 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    364x | 506.063 us |  0.49% | 492.758 us | 0.47% |   2.128G |   1068x | 487.352 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    420x | 511.600 us |  0.52% | 498.161 us | 0.53% |   2.105G |   1072x | 487.536 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    314x | 506.291 us |  0.58% | 493.203 us | 0.59% |   2.126G |   1076x | 480.621 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    314x |   1.265 ms |  0.31% |   1.251 ms | 0.30% | 838.159M |    421x |   1.246 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    300x |   1.149 ms |  0.31% |   1.136 ms | 0.29% | 922.844M |    463x |   1.130 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    326x | 939.990 us |  0.41% | 926.632 us | 0.40% |   1.132G |    568x | 920.244 us |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    304x |   1.170 ms |  0.17% |   1.157 ms | 0.16% | 906.284M |    454x |   1.156 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    360x |   1.065 ms |  0.44% |   1.051 ms | 0.39% | 997.251M |    498x |   1.048 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    368x | 873.142 us |  0.36% | 860.071 us | 0.36% |   1.219G |    611x | 853.449 us |           0 |    PASS |
|            Random | inline |      SoftFloat_Inline |   1048576 |    384x |   1.603 ms |  0.98% |   1.589 ms | 0.99% | 659.699M |    384x |   1.469 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    416x |   1.546 ms |  1.12% |   1.532 ms | 1.13% | 684.237M |    416x |   1.405 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    416x |   1.487 ms |  1.24% |   1.473 ms | 1.25% | 711.772M |    416x |   1.372 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    408x |   1.129 ms |  0.77% |   1.115 ms | 0.60% | 940.266M |    470x |   1.112 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    330x |   1.017 ms |  0.39% |   1.004 ms | 0.36% |   1.045G |    524x | 996.950 us |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    328x | 779.346 us |  0.36% | 766.214 us | 0.36% |   1.369G |    689x | 758.803 us |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    380x | 512.778 us |  1.02% | 499.319 us | 1.02% |   2.100G |   1123x | 470.121 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    330x | 516.658 us |  0.98% | 503.554 us | 1.00% |   2.082G |   1114x | 469.931 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    310x | 522.233 us |  1.32% | 508.574 us | 1.10% |   2.062G |   1094x | 478.660 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    548x | 625.867 us |  0.61% | 612.638 us | 0.61% |   1.712G |    858x | 605.653 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    554x | 624.371 us |  0.58% | 610.910 us | 0.59% |   1.716G |    862x | 604.017 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    532x | 622.370 us |  0.53% | 609.104 us | 0.54% |   1.722G |    860x | 602.429 us |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |    416x | 182.121 us |  0.73% | 168.844 us | 0.61% |   6.210G |   3122x | 167.755 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    258x | 183.584 us |  0.61% | 170.423 us | 0.49% |   6.153G |   3080x | 167.455 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |     42x | 181.498 us |  0.47% | 167.984 us | 0.19% |   6.242G |   3086x | 162.292 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    394x | 395.743 us |  0.65% | 382.612 us | 0.64% |   2.741G |   1407x | 365.968 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    396x | 394.166 us |  0.47% | 380.732 us | 0.43% |   2.754G |   1415x | 365.871 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    334x | 392.141 us |  0.43% | 378.935 us | 0.40% |   2.767G |   1384x | 365.730 us |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |    332x | 430.836 us |  1.23% | 417.556 us | 1.26% |   2.511G |   1383x | 385.166 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    336x | 435.011 us |  1.27% | 421.919 us | 1.31% |   2.485G |   1340x | 385.959 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    312x | 430.635 us |  1.25% | 417.339 us | 1.29% |   2.513G |   1391x | 382.683 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    558x | 580.462 us |  0.57% | 567.328 us | 0.57% |   1.848G |    926x | 563.321 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    324x | 584.633 us |  0.52% | 571.380 us | 0.51% |   1.835G |    921x | 562.349 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    414x | 574.899 us |  0.55% | 561.869 us | 0.56% |   1.866G |    936x | 550.284 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    300x | 112.078 us |  0.83% |  98.449 us | 0.52% |  10.651G |   5353x |  96.567 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    538x | 112.186 us |  1.08% |  99.125 us | 1.01% |  10.578G |   5346x |  96.376 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |     60x | 112.119 us |  1.55% |  98.307 us | 0.01% |  10.666G |   5373x |  93.337 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    356x | 390.102 us |  0.39% | 376.953 us | 0.37% |   2.782G |   1428x | 362.741 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    362x | 390.074 us |  0.39% | 376.719 us | 0.35% |   2.783G |   1438x | 362.707 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    506x | 389.641 us |  0.37% | 376.499 us | 0.36% |   2.785G |   1434x | 362.500 us |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |     22x | 183.596 us |  0.57% | 170.077 us | 0.26% |   6.165G |   3078x | 167.474 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |     22x | 187.445 us |  0.37% | 174.173 us | 0.25% |   6.020G |   3037x | 168.610 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    120x | 189.755 us |  0.51% | 176.402 us | 0.40% |   5.944G |   2980x | 169.813 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    412x | 395.579 us |  2.33% | 381.967 us | 0.62% |   2.745G |   1420x | 365.657 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    300x | 393.730 us |  0.44% | 380.519 us | 0.44% |   2.756G |   1413x | 365.573 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    336x | 392.750 us |  0.49% | 379.295 us | 0.41% |   2.765G |   1416x | 365.433 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    434x | 540.551 us |  0.51% | 527.280 us | 0.50% |   1.989G |   1058x | 492.390 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    376x | 546.073 us |  0.41% | 532.954 us | 0.40% |   1.967G |   1052x | 492.797 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    330x | 543.071 us |  0.41% | 529.697 us | 0.41% |   1.980G |   1057x | 487.357 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    506x | 567.248 us |  0.51% | 554.083 us | 0.51% |   1.892G |    930x | 548.705 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    486x | 568.045 us |  0.34% | 554.492 us | 0.31% |   1.891G |    956x | 548.402 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    330x | 548.408 us |  0.42% | 535.404 us | 0.42% |   1.958G |    986x | 530.413 us |         442 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    400x |   1.036 ms |  0.63% |   1.022 ms | 0.62% |   1.026G |    567x | 916.794 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    324x |   1.035 ms |  0.64% |   1.022 ms | 0.64% |   1.026G |    569x | 917.126 us |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    308x |   1.084 ms |  0.52% |   1.071 ms | 0.53% | 979.028M |    538x | 967.762 us |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    444x |   1.003 ms |  0.43% | 989.996 us | 0.43% |   1.059G |    527x | 987.406 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    360x |   1.005 ms |  0.43% | 992.017 us | 0.42% |   1.057G |    526x | 987.321 us |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    318x |   1.056 ms |  0.29% |   1.043 ms | 0.27% |   1.005G |    503x |   1.036 ms |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    334x | 464.195 us |  0.35% | 450.830 us | 0.33% |   2.326G |   1243x | 416.962 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    332x | 465.759 us |  3.55% | 451.788 us | 0.38% |   2.321G |   1243x | 416.704 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    334x | 463.067 us |  0.45% | 449.639 us | 0.38% |   2.332G |   1247x | 411.928 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    348x | 809.915 us |  0.43% | 796.672 us | 0.43% |   1.316G |    671x | 777.416 us |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    326x | 808.513 us |  0.43% | 795.252 us | 0.44% |   1.319G |    671x | 776.419 us |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    306x | 803.685 us |  0.32% | 790.495 us | 0.31% |   1.326G |    677x | 771.812 us |      204580 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    488x | 625.648 us |  0.44% | 612.261 us | 0.43% |   1.713G |    909x | 572.717 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    388x | 629.884 us |  0.34% | 616.855 us | 0.32% |   1.700G |    905x | 573.426 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    330x | 629.501 us |  0.41% | 616.007 us | 0.31% |   1.702G |    905x | 572.706 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    364x | 833.663 us |  0.48% | 820.483 us | 0.49% |   1.278G |    649x | 805.691 us |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    346x | 834.121 us |  0.50% | 820.822 us | 0.50% |   1.277G |    651x | 804.011 us |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    376x | 829.274 us |  0.45% | 816.118 us | 0.45% |   1.285G |    649x | 799.283 us |      425368 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |    332x | 511.918 us |  0.48% | 498.583 us | 0.46% |   2.103G |   1143x | 458.729 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    424x | 398.612 us |  0.54% | 385.546 us | 0.55% |   2.720G |   1516x | 349.878 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    340x |   1.329 ms |  0.62% |   1.315 ms | 0.63% | 797.307M |    401x |   1.309 ms |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |    344x |  54.293 us |  1.45% |  41.198 us | 1.60% |  25.452G | 113691x |   8.923 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    316x |  54.914 us | 11.84% |  41.180 us | 1.69% |  25.463G | 103659x |   8.978 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |     10x |  54.366 us |  1.40% |  40.960 us | 0.00% |  25.600G | 104760x |   8.738 us |      931956 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA GeForce RTX 5090

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |       Native_FP64 |   1048576 |    430x |  58.871 us | 1.61% |  42.983 us | 0.83% |  24.395G |  67776x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |     22x |  54.207 us | 0.74% |  40.959 us | 0.02% |  25.601G |  72882x |  15.545 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    418x |  92.865 us | 1.50% |  76.114 us | 1.04% |  13.776G |  10742x |  47.080 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    316x | 218.279 us | 2.21% | 204.943 us | 2.23% |   5.116G |   7431x | 200.110 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    410x | 120.125 us | 1.09% | 104.165 us | 0.69% |  10.066G |   6552x |  77.767 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    342x | 523.932 us | 0.85% | 510.790 us | 0.85% |   2.053G |   1030x | 506.020 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    340x | 147.622 us | 0.83% | 131.307 us | 0.54% |   7.986G |   4753x | 106.551 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    306x | 605.464 us | 0.39% | 591.905 us | 0.39% |   1.772G |    890x | 587.340 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    346x | 256.028 us | 0.48% | 239.561 us | 0.31% |   4.377G |   2420x | 215.101 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    354x | 622.726 us | 0.19% | 609.558 us | 0.16% |   1.720G |    865x | 604.815 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |     10x | 418.421 us | 0.28% | 401.408 us | 0.00% |   2.612G |   1390x | 377.152 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    382x | 623.006 us | 0.18% | 609.793 us | 0.15% |   1.720G |    863x | 604.961 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    418x | 743.758 us | 0.24% | 727.551 us | 0.22% |   1.441G |    747x | 702.307 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    310x | 624.147 us | 0.18% | 610.991 us | 0.16% |   1.716G |    864x | 604.966 us |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    530x |  59.078 us | 1.89% |  43.033 us | 0.92% |  24.367G |  64245x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |     10x |  55.017 us | 1.90% |  40.960 us | 0.00% |  25.600G |  66231x |  17.799 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    380x | 103.397 us | 1.51% |  86.633 us | 1.10% |  12.104G |   8730x |  57.315 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    558x | 321.051 us | 0.87% | 308.004 us | 0.89% |   3.404G |   1719x | 301.783 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    426x | 118.297 us | 1.01% | 102.132 us | 0.70% |  10.267G |  19878x |  75.215 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    316x | 593.855 us | 0.45% | 580.576 us | 0.42% |   1.806G |    918x | 572.712 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    384x | 153.305 us | 0.79% | 137.339 us | 0.50% |   7.635G |   4518x | 112.168 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    384x | 622.649 us | 0.21% | 609.462 us | 0.19% |   1.720G |    868x | 600.511 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    326x | 250.397 us | 0.57% | 233.743 us | 0.37% |   4.486G |   2463x | 208.807 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    410x | 634.018 us | 0.22% | 620.844 us | 0.21% |   1.689G |    854x | 607.851 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    366x | 396.856 us | 0.44% | 380.792 us | 0.37% |   2.754G |   1461x | 357.675 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    314x | 654.551 us | 0.36% | 641.265 us | 0.28% |   1.635G |    824x | 636.230 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    356x | 727.620 us | 0.82% | 710.811 us | 0.67% |   1.475G |    752x | 693.538 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    366x | 669.276 us | 0.71% | 656.018 us | 0.72% |   1.598G |    795x | 659.178 us |       100.00% |           0 |    PASS |
|    compact |       0% |      uFP64_native |   1048576 |     22x |  59.778 us | 1.88% |  43.101 us | 1.01% |  24.328G |  66141x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |     10x |  54.771 us | 1.58% |  40.960 us | 0.00% |  25.600G |  74421x |  15.593 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    352x | 104.209 us | 2.00% |  85.787 us | 0.75% |  12.223G |  25563x |  55.323 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    428x | 245.790 us | 1.20% | 232.599 us | 1.25% |   4.508G |   2320x | 226.110 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    368x | 116.291 us | 1.09% | 100.098 us | 0.69% |  10.476G |   6945x |  73.411 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    320x | 482.927 us | 0.48% | 469.785 us | 0.48% |   2.232G |   1129x | 460.498 us |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    314x | 143.532 us | 2.09% | 126.754 us | 0.60% |   8.273G |  14697x | 101.013 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    336x | 528.651 us | 0.32% | 515.414 us | 0.29% |   2.034G |   1032x | 504.968 us |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    508x | 239.099 us | 1.90% | 222.990 us | 2.00% |   4.702G |   2678x | 196.685 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    378x | 554.896 us | 0.36% | 541.751 us | 0.35% |   1.936G |    974x | 535.850 us |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    434x | 384.409 us | 0.74% | 368.271 us | 0.69% |   2.847G |   1520x | 346.443 us |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    546x | 623.351 us | 0.51% | 610.057 us | 0.51% |   1.719G |    863x | 600.791 us |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    384x | 714.912 us | 0.82% | 698.489 us | 0.82% |   1.501G |    761x | 676.665 us |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    642x | 637.472 us | 0.83% | 624.171 us | 0.81% |   1.680G |    834x | 621.586 us |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |     10x |  60.002 us | 1.57% |  43.008 us | 0.00% |  24.381G |  68913x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |     10x |  55.097 us | 1.89% |  40.960 us | 0.00% |  25.600G |  74532x |  15.548 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    384x | 155.664 us | 0.88% | 139.673 us | 0.61% |   7.507G |   4646x | 110.541 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    324x | 372.996 us | 1.30% | 359.935 us | 1.35% |   2.913G |   1495x | 353.896 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    330x | 182.924 us | 0.87% | 166.758 us | 0.61% |   6.288G |   3649x | 140.096 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    432x | 798.246 us | 0.53% | 785.037 us | 0.53% |   1.336G |    673x | 779.384 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    400x | 216.866 us | 0.79% | 200.776 us | 0.37% |   5.223G |   2948x | 176.104 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    332x | 931.836 us | 0.48% | 918.485 us | 0.26% |   1.142G |    575x | 912.716 us |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    346x | 387.110 us | 0.33% | 371.047 us | 0.27% |   2.826G |   1491x | 347.218 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    326x |   1.029 ms | 0.17% |   1.016 ms | 0.15% |   1.032G |    519x |   1.013 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    712x | 637.668 us | 0.54% | 621.627 us | 0.50% |   1.687G |    863x | 599.943 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    314x |   1.077 ms | 0.35% |   1.064 ms | 0.34% | 985.648M |    495x |   1.058 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    464x |   1.194 ms | 0.19% |   1.178 ms | 0.17% | 890.387M |    464x |   1.153 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    524x |   1.108 ms | 0.29% |   1.095 ms | 0.29% | 957.856M |    524x |   1.093 ms |       100.00% |           0 |    PASS |
|    compact |       0% |  SoftFloat_Inline |   1048576 |    466x |  59.541 us | 1.84% |  43.044 us | 1.00% |  24.361G |  63831x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |     22x |  55.082 us | 1.86% |  41.053 us | 1.06% |  25.542G |  67776x |  17.799 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |     10x | 141.834 us | 0.68% | 124.928 us | 0.00% |   8.393G |   5359x |  94.297 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    338x | 423.656 us | 0.80% | 410.394 us | 0.81% |   2.555G |   1281x | 402.410 us |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |    376x | 163.444 us | 0.86% | 147.278 us | 0.60% |   7.120G |   4197x | 120.747 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    486x | 916.889 us | 0.41% | 903.795 us | 0.41% |   1.160G |    583x | 897.626 us |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    386x | 232.631 us | 0.61% | 216.450 us | 0.43% |   4.844G |   2681x | 192.494 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    304x |   1.069 ms | 0.20% |   1.055 ms | 0.19% | 993.559M |    500x |   1.049 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    310x | 411.783 us | 0.36% | 395.754 us | 0.27% |   2.650G |   1394x | 373.319 us |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    304x |   1.155 ms | 0.12% |   1.142 ms | 0.12% | 918.196M |    461x |   1.136 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |    402x | 687.171 us | 0.27% | 670.848 us | 0.22% |   1.563G |    809x | 647.648 us |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    304x |   1.185 ms | 0.12% |   1.172 ms | 0.11% | 894.885M |    450x |   1.166 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    344x |   1.273 ms | 0.32% |   1.256 ms | 0.31% | 834.565M |    426x |   1.233 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    318x |   1.208 ms | 0.15% |   1.195 ms | 0.14% | 877.198M |    441x |   1.204 ms |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |     10x |  62.353 us | 3.54% |  43.008 us | 0.00% |  24.381G |  62064x |  18.442 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |     10x |  54.691 us | 0.92% |  40.960 us | 0.00% |  25.600G |  67314x |  17.803 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    364x | 117.687 us | 1.26% | 101.424 us | 1.02% |  10.339G |   7113x |  71.698 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    306x | 454.219 us | 1.00% | 440.956 us | 1.04% |   2.378G |   1201x | 435.978 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    318x | 147.299 us | 0.78% | 131.306 us | 0.52% |   7.986G |   4827x | 104.417 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    324x | 898.528 us | 0.50% | 885.280 us | 0.50% |   1.184G |    595x | 880.155 us |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |     10x | 195.331 us | 0.48% | 178.176 us | 0.00% |   5.885G |   3338x | 153.473 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    302x | 950.420 us | 0.15% | 937.286 us | 0.13% |   1.119G |    562x | 932.689 us |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    352x | 348.211 us | 0.36% | 331.929 us | 0.20% |   3.159G |   1679x | 310.668 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    314x | 972.468 us | 0.34% | 959.255 us | 0.34% |   1.093G |    545x | 952.675 us |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    394x | 583.550 us | 0.38% | 567.381 us | 0.35% |   1.848G |    957x | 545.855 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    408x | 990.821 us | 0.29% | 977.724 us | 0.29% |   1.072G |    536x | 973.111 us |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    318x |   1.086 ms | 0.28% |   1.069 ms | 0.25% | 980.444M |    498x |   1.049 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    388x |   1.018 ms | 0.48% |   1.005 ms | 0.48% |   1.043G |    518x |   1.004 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |    FP32_Expansion |   1048576 |    364x |  59.228 us | 2.05% |  43.041 us | 0.99% |  24.362G |  67407x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |    436x |  54.138 us | 1.19% |  41.007 us | 1.01% |  25.571G |  79326x |  15.545 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    334x |  75.659 us | 1.91% |  59.545 us | 1.73% |  17.610G |  47352x |  30.738 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    400x | 133.335 us | 1.40% | 120.110 us | 1.33% |   8.730G |  18390x |  58.243 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    434x |  84.580 us | 1.77% |  68.837 us | 1.81% |  15.233G |  31914x |  45.345 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    572x | 265.540 us | 0.72% | 252.398 us | 0.70% |   4.154G |  10050x | 138.597 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    500x | 100.235 us | 1.57% |  84.172 us | 1.36% |  12.458G |  23100x |  63.140 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    304x | 325.788 us | 0.56% | 312.671 us | 0.58% |   3.354G |   2666x | 192.762 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    542x | 148.703 us | 1.21% | 132.680 us | 1.09% |   7.903G |  13713x | 109.150 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    304x | 364.066 us | 0.54% | 350.983 us | 0.54% |   2.988G |   2047x | 261.472 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    384x | 225.372 us | 0.91% | 209.114 us | 0.82% |   5.014G |   2766x | 184.205 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    320x | 393.746 us | 0.51% | 380.445 us | 0.50% |   2.756G |   1683x | 313.093 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    484x | 383.912 us | 0.60% | 367.843 us | 0.56% |   2.851G |   1527x | 340.476 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    360x | 404.715 us | 0.55% | 391.627 us | 0.55% |   2.677G |   1463x | 354.693 us |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |    302x |  58.890 us | 2.03% |  43.025 us | 1.21% |  24.371G |  62934x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |     10x |  55.023 us | 1.84% |  40.960 us | 0.00% |  25.600G |  74310x |  15.502 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    368x |  65.406 us | 1.86% |  49.343 us | 1.32% |  21.251G |  64245x |  20.470 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |     48x |  54.332 us | 2.08% |  40.959 us | 1.46% |  25.600G |  74196x |  15.707 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    328x |  66.941 us | 1.87% |  50.768 us | 1.61% |  20.654G |  59520x |  24.522 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |     10x |  54.515 us | 1.51% |  40.960 us | 0.00% |  25.600G |  74874x |  15.752 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    370x |  67.273 us | 1.71% |  51.411 us | 1.35% |  20.396G |  53400x |  26.638 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |     10x |  54.437 us | 0.91% |  40.960 us | 0.00% |  25.600G |  72243x |  15.766 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    340x |  70.293 us | 2.14% |  54.150 us | 1.90% |  19.364G |  47811x |  30.705 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |     40x |  54.418 us | 1.26% |  40.959 us | 0.01% |  25.601G |  73863x |  15.795 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    348x |  73.403 us | 1.62% |  57.331 us | 0.95% |  18.290G |  45183x |  32.756 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |    336x |  54.027 us | 1.50% |  40.912 us | 1.39% |  25.630G |  73863x |  15.776 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    346x |  76.170 us | 1.99% |  60.068 us | 1.67% |  17.456G |  42462x |  34.799 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    348x |  54.039 us | 1.17% |  40.989 us | 1.28% |  25.582G |  74760x |  15.755 us |       100.00% |           0 |    PASS |
