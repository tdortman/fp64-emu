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
Pass: Cold: 0.581632ms GPU, 0.596155ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.577851ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.581725ms GPU, 0.596053ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.577880ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.581632ms GPU, 0.595753ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.577836ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.598016ms GPU, 0.612514ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.590358ms GPU, 0.53s total GPU, 0.53s total wall, 890x
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600213ms GPU, 0.614500ms CPU, 0.12s total GPU, 0.14s total wall, 206x 
Pass: Batch: 0.590583ms GPU, 0.52s total GPU, 0.52s total wall, 886x
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600183ms GPU, 0.614409ms CPU, 0.10s total GPU, 0.11s total wall, 172x 
Pass: Batch: 0.590405ms GPU, 0.52s total GPU, 0.52s total wall, 884x
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.666142ms GPU, 0.680355ms CPU, 0.35s total GPU, 0.38s total wall, 520x 
Pass: Batch: 0.600255ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.667038ms GPU, 0.681872ms CPU, 0.24s total GPU, 0.27s total wall, 366x 
Pass: Batch: 0.599199ms GPU, 0.52s total GPU, 0.52s total wall, 863x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.697165ms GPU, 0.711110ms CPU, 0.24s total GPU, 0.26s total wall, 346x 
Pass: Batch: 0.626316ms GPU, 0.52s total GPU, 0.52s total wall, 832x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.612814ms GPU, 0.626851ms CPU, 0.51s total GPU, 0.57s total wall, 836x 
Pass: Batch: 0.613926ms GPU, 0.52s total GPU, 0.52s total wall, 849x
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.617389ms GPU, 0.631267ms CPU, 0.32s total GPU, 0.36s total wall, 524x 
Pass: Batch: 0.613395ms GPU, 0.52s total GPU, 0.52s total wall, 854x
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.614687ms GPU, 0.628747ms CPU, 0.31s total GPU, 0.34s total wall, 498x 
Pass: Batch: 0.611837ms GPU, 0.52s total GPU, 0.52s total wall, 857x
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.615693ms GPU, 0.629438ms CPU, 0.20s total GPU, 0.22s total wall, 326x 
Pass: Batch: 0.564310ms GPU, 0.51s total GPU, 0.51s total wall, 912x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.615434ms GPU, 0.629805ms CPU, 0.23s total GPU, 0.25s total wall, 372x 
Pass: Batch: 0.563374ms GPU, 0.52s total GPU, 0.52s total wall, 922x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 0.620469ms GPU, 0.634235ms CPU, 0.22s total GPU, 0.24s total wall, 348x 
Pass: Batch: 0.567655ms GPU, 0.52s total GPU, 0.52s total wall, 922x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 0.612910ms GPU, 0.626901ms CPU, 0.29s total GPU, 0.32s total wall, 466x 
Pass: Batch: 0.608834ms GPU, 0.52s total GPU, 0.52s total wall, 861x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.611912ms GPU, 0.625652ms CPU, 0.31s total GPU, 0.34s total wall, 500x 
Pass: Batch: 0.607252ms GPU, 0.52s total GPU, 0.52s total wall, 857x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 0.609552ms GPU, 0.623359ms CPU, 0.30s total GPU, 0.33s total wall, 486x 
Pass: Batch: 0.605535ms GPU, 0.52s total GPU, 0.52s total wall, 866x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.529375ms GPU, 0.542970ms CPU, 0.16s total GPU, 0.18s total wall, 306x 
Pass: Batch: 0.455875ms GPU, 0.52s total GPU, 0.52s total wall, 1143x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.529269ms GPU, 0.543101ms CPU, 0.17s total GPU, 0.19s total wall, 328x 
Pass: Batch: 0.456213ms GPU, 0.52s total GPU, 0.52s total wall, 1148x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.557342ms GPU, 0.570899ms CPU, 0.18s total GPU, 0.20s total wall, 322x 
Pass: Batch: 0.482635ms GPU, 0.52s total GPU, 0.52s total wall, 1079x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.492281ms GPU, 0.506117ms CPU, 0.19s total GPU, 0.21s total wall, 382x 
Pass: Batch: 0.486778ms GPU, 0.52s total GPU, 0.52s total wall, 1076x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.497838ms GPU, 0.511554ms CPU, 0.17s total GPU, 0.19s total wall, 332x 
Pass: Batch: 0.487188ms GPU, 0.52s total GPU, 0.52s total wall, 1072x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.495060ms GPU, 0.508771ms CPU, 0.21s total GPU, 0.24s total wall, 428x 
Pass: Batch: 0.483421ms GPU, 0.52s total GPU, 0.52s total wall, 1076x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.250544ms GPU, 1.264025ms CPU, 0.39s total GPU, 0.40s total wall, 308x 
Pass: Batch: 1.246264ms GPU, 0.52s total GPU, 0.52s total wall, 421x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.136077ms GPU, 1.149586ms CPU, 0.34s total GPU, 0.36s total wall, 302x 
Pass: Batch: 1.130511ms GPU, 0.52s total GPU, 0.52s total wall, 463x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 0.919837ms GPU, 0.933307ms CPU, 0.29s total GPU, 0.31s total wall, 316x 
Pass: Batch: 0.919344ms GPU, 0.53s total GPU, 0.53s total wall, 575x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.156591ms GPU, 1.170378ms CPU, 0.35s total GPU, 0.37s total wall, 306x 
Pass: Batch: 1.155674ms GPU, 0.52s total GPU, 0.52s total wall, 454x
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.052764ms GPU, 1.066500ms CPU, 0.37s total GPU, 0.40s total wall, 356x 
Pass: Batch: 1.048490ms GPU, 0.52s total GPU, 0.52s total wall, 498x
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 0.861018ms GPU, 0.874750ms CPU, 0.28s total GPU, 0.30s total wall, 322x 
Pass: Batch: 0.853414ms GPU, 0.52s total GPU, 0.52s total wall, 611x
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.588003ms GPU, 1.601776ms CPU, 0.68s total GPU, 0.70s total wall, 426x 
Pass: Batch: 1.467185ms GPU, 0.63s total GPU, 0.63s total wall, 426x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.529293ms GPU, 1.543083ms CPU, 0.64s total GPU, 0.67s total wall, 418x 
Pass: Batch: 1.401741ms GPU, 0.59s total GPU, 0.59s total wall, 418x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 1.472983ms GPU, 1.486714ms CPU, 0.56s total GPU, 0.58s total wall, 378x 
Pass: Batch: 1.371687ms GPU, 0.52s total GPU, 0.52s total wall, 379x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.114944ms GPU, 1.128901ms CPU, 0.46s total GPU, 0.49s total wall, 416x 
Pass: Batch: 1.111677ms GPU, 0.52s total GPU, 0.52s total wall, 471x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 1.004324ms GPU, 1.018103ms CPU, 0.32s total GPU, 0.34s total wall, 316x 
Pass: Batch: 0.997055ms GPU, 0.52s total GPU, 0.52s total wall, 523x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 0.766371ms GPU, 0.779959ms CPU, 0.26s total GPU, 0.28s total wall, 336x 
Pass: Batch: 0.762987ms GPU, 0.53s total GPU, 0.53s total wall, 689x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.498449ms GPU, 0.512055ms CPU, 0.18s total GPU, 0.21s total wall, 366x 
Pass: Batch: 0.469945ms GPU, 0.53s total GPU, 0.53s total wall, 1123x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.502705ms GPU, 0.516472ms CPU, 0.21s total GPU, 0.24s total wall, 416x 
Pass: Batch: 0.469862ms GPU, 0.52s total GPU, 0.52s total wall, 1114x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.509081ms GPU, 0.522810ms CPU, 0.17s total GPU, 0.19s total wall, 334x 
Pass: Batch: 0.478512ms GPU, 0.52s total GPU, 0.52s total wall, 1084x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.612586ms GPU, 0.626436ms CPU, 0.30s total GPU, 0.33s total wall, 494x 
Pass: Batch: 0.606083ms GPU, 0.52s total GPU, 0.52s total wall, 859x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.610608ms GPU, 0.624900ms CPU, 0.30s total GPU, 0.33s total wall, 486x 
Pass: Batch: 0.604156ms GPU, 0.52s total GPU, 0.52s total wall, 860x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.608955ms GPU, 0.622815ms CPU, 0.34s total GPU, 0.37s total wall, 552x 
Pass: Batch: 0.602034ms GPU, 0.52s total GPU, 0.52s total wall, 868x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.169068ms GPU, 0.182849ms CPU, 0.07s total GPU, 0.10s total wall, 424x 
Pass: Batch: 0.167739ms GPU, 0.51s total GPU, 0.51s total wall, 3066x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.170437ms GPU, 0.184303ms CPU, 0.06s total GPU, 0.09s total wall, 372x 
Pass: Batch: 0.167435ms GPU, 0.51s total GPU, 0.51s total wall, 3073x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.168029ms GPU, 0.181683ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.162352ms GPU, 0.50s total GPU, 0.50s total wall, 3105x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.382791ms GPU, 0.396748ms CPU, 0.17s total GPU, 0.20s total wall, 444x 
Pass: Batch: 0.365919ms GPU, 0.52s total GPU, 0.52s total wall, 1408x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.380753ms GPU, 0.394458ms CPU, 0.24s total GPU, 0.27s total wall, 618x 
Pass: Batch: 0.365847ms GPU, 0.52s total GPU, 0.52s total wall, 1414x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.378947ms GPU, 0.392620ms CPU, 0.12s total GPU, 0.13s total wall, 304x 
Pass: Batch: 0.365784ms GPU, 0.52s total GPU, 0.52s total wall, 1416x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.417027ms GPU, 0.430747ms CPU, 0.14s total GPU, 0.16s total wall, 332x 
Pass: Batch: 0.385434ms GPU, 0.53s total GPU, 0.53s total wall, 1382x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.419062ms GPU, 0.432859ms CPU, 0.18s total GPU, 0.20s total wall, 424x 
Pass: Batch: 0.385721ms GPU, 0.53s total GPU, 0.53s total wall, 1376x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.416418ms GPU, 0.429856ms CPU, 0.15s total GPU, 0.18s total wall, 370x 
Pass: Batch: 0.382062ms GPU, 0.53s total GPU, 0.53s total wall, 1398x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.566675ms GPU, 0.580449ms CPU, 0.37s total GPU, 0.41s total wall, 654x 
Pass: Batch: 0.562671ms GPU, 0.52s total GPU, 0.52s total wall, 928x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.571301ms GPU, 0.584975ms CPU, 0.19s total GPU, 0.21s total wall, 338x 
Pass: Batch: 0.562155ms GPU, 0.52s total GPU, 0.52s total wall, 921x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.561455ms GPU, 0.575481ms CPU, 0.23s total GPU, 0.26s total wall, 408x 
Pass: Batch: 0.550002ms GPU, 0.52s total GPU, 0.52s total wall, 945x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098471ms GPU, 0.112792ms CPU, 0.03s total GPU, 0.05s total wall, 302x 
Pass: Batch: 0.096529ms GPU, 0.52s total GPU, 0.52s total wall, 5389x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098989ms GPU, 0.112721ms CPU, 0.05s total GPU, 0.08s total wall, 508x 
Pass: Batch: 0.096359ms GPU, 0.52s total GPU, 0.52s total wall, 5364x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098304ms GPU, 0.112012ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.093380ms GPU, 0.51s total GPU, 0.51s total wall, 5417x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.377139ms GPU, 0.390968ms CPU, 0.12s total GPU, 0.14s total wall, 316x 
Pass: Batch: 0.362769ms GPU, 0.52s total GPU, 0.52s total wall, 1430x
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.376749ms GPU, 0.390674ms CPU, 0.11s total GPU, 0.13s total wall, 300x 
Pass: Batch: 0.362678ms GPU, 0.52s total GPU, 0.52s total wall, 1436x
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.376465ms GPU, 0.390347ms CPU, 0.15s total GPU, 0.17s total wall, 390x 
Pass: Batch: 0.362403ms GPU, 0.52s total GPU, 0.52s total wall, 1438x
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.170077ms GPU, 0.183975ms CPU, 0.00s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.167539ms GPU, 0.52s total GPU, 0.52s total wall, 3084x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.174159ms GPU, 0.187784ms CPU, 0.02s total GPU, 0.03s total wall, 132x 
Pass: Batch: 0.168612ms GPU, 0.51s total GPU, 0.51s total wall, 3014x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.174754ms GPU, 0.188291ms CPU, 0.07s total GPU, 0.10s total wall, 412x 
Pass: Batch: 0.169450ms GPU, 0.51s total GPU, 0.51s total wall, 3008x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.381767ms GPU, 0.395711ms CPU, 0.17s total GPU, 0.20s total wall, 444x 
Pass: Batch: 0.365618ms GPU, 0.52s total GPU, 0.52s total wall, 1421x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.380753ms GPU, 0.394767ms CPU, 0.18s total GPU, 0.21s total wall, 480x 
Pass: Batch: 0.365537ms GPU, 0.52s total GPU, 0.52s total wall, 1415x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.379302ms GPU, 0.393154ms CPU, 0.26s total GPU, 0.30s total wall, 686x 
Pass: Batch: 0.365469ms GPU, 0.52s total GPU, 0.52s total wall, 1422x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.527473ms GPU, 0.540979ms CPU, 0.19s total GPU, 0.21s total wall, 364x 
Pass: Batch: 0.492221ms GPU, 0.52s total GPU, 0.52s total wall, 1063x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.532748ms GPU, 0.546318ms CPU, 0.22s total GPU, 0.24s total wall, 406x 
Pass: Batch: 0.492758ms GPU, 0.52s total GPU, 0.52s total wall, 1050x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.530039ms GPU, 0.543786ms CPU, 0.17s total GPU, 0.19s total wall, 314x 
Pass: Batch: 0.487288ms GPU, 0.52s total GPU, 0.52s total wall, 1057x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.553693ms GPU, 0.567632ms CPU, 0.24s total GPU, 0.26s total wall, 426x 
Pass: Batch: 0.548943ms GPU, 0.52s total GPU, 0.52s total wall, 955x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.550177ms GPU, 0.563925ms CPU, 0.27s total GPU, 0.30s total wall, 490x 
Pass: Batch: 0.547856ms GPU, 0.53s total GPU, 0.53s total wall, 960x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.535196ms GPU, 0.548925ms CPU, 0.18s total GPU, 0.20s total wall, 334x 
Pass: Batch: 0.530082ms GPU, 0.52s total GPU, 0.52s total wall, 983x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.021731ms GPU, 1.035439ms CPU, 0.61s total GPU, 0.64s total wall, 594x 
Pass: Batch: 0.916720ms GPU, 0.54s total GPU, 0.54s total wall, 594x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.021190ms GPU, 1.034814ms CPU, 0.34s total GPU, 0.36s total wall, 336x 
Pass: Batch: 0.916861ms GPU, 0.52s total GPU, 0.52s total wall, 567x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.071241ms GPU, 1.084850ms CPU, 0.53s total GPU, 0.56s total wall, 492x 
Pass: Batch: 0.967671ms GPU, 0.52s total GPU, 0.52s total wall, 541x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.989674ms GPU, 1.003565ms CPU, 0.43s total GPU, 0.45s total wall, 430x 
Pass: Batch: 0.987223ms GPU, 0.52s total GPU, 0.52s total wall, 529x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.991527ms GPU, 1.005186ms CPU, 0.38s total GPU, 0.41s total wall, 388x 
Pass: Batch: 0.987093ms GPU, 0.52s total GPU, 0.52s total wall, 530x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.043200ms GPU, 1.056997ms CPU, 0.34s total GPU, 0.36s total wall, 328x 
Pass: Batch: 1.034825ms GPU, 0.52s total GPU, 0.52s total wall, 504x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.450739ms GPU, 0.464168ms CPU, 0.15s total GPU, 0.17s total wall, 332x 
Pass: Batch: 0.416808ms GPU, 0.52s total GPU, 0.52s total wall, 1244x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.451527ms GPU, 0.465259ms CPU, 0.20s total GPU, 0.22s total wall, 436x 
Pass: Batch: 0.416523ms GPU, 0.52s total GPU, 0.52s total wall, 1239x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.449431ms GPU, 0.462980ms CPU, 0.18s total GPU, 0.21s total wall, 410x 
Pass: Batch: 0.411824ms GPU, 0.52s total GPU, 0.52s total wall, 1255x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.795926ms GPU, 0.810542ms CPU, 0.29s total GPU, 0.32s total wall, 366x 
Pass: Batch: 0.777380ms GPU, 0.52s total GPU, 0.52s total wall, 669x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.794896ms GPU, 0.808547ms CPU, 0.28s total GPU, 0.30s total wall, 346x 
Pass: Batch: 0.776565ms GPU, 0.52s total GPU, 0.52s total wall, 670x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.790678ms GPU, 0.804367ms CPU, 0.25s total GPU, 0.27s total wall, 314x 
Pass: Batch: 0.771684ms GPU, 0.52s total GPU, 0.52s total wall, 676x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.612701ms GPU, 0.626227ms CPU, 0.24s total GPU, 0.26s total wall, 388x 
Pass: Batch: 0.572441ms GPU, 0.52s total GPU, 0.52s total wall, 909x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.616752ms GPU, 0.630519ms CPU, 0.25s total GPU, 0.27s total wall, 404x 
Pass: Batch: 0.573441ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.615961ms GPU, 0.629595ms CPU, 0.20s total GPU, 0.22s total wall, 324x 
Pass: Batch: 0.572667ms GPU, 0.52s total GPU, 0.52s total wall, 902x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.820386ms GPU, 0.834395ms CPU, 0.28s total GPU, 0.30s total wall, 340x 
Pass: Batch: 0.805327ms GPU, 0.52s total GPU, 0.52s total wall, 648x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.820360ms GPU, 0.834432ms CPU, 0.31s total GPU, 0.33s total wall, 376x 
Pass: Batch: 0.803625ms GPU, 0.52s total GPU, 0.52s total wall, 647x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.815930ms GPU, 0.829690ms CPU, 0.28s total GPU, 0.30s total wall, 342x 
Pass: Batch: 0.798464ms GPU, 0.52s total GPU, 0.52s total wall, 649x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.498659ms GPU, 0.512455ms CPU, 0.18s total GPU, 0.21s total wall, 354x 
Pass: Batch: 0.458503ms GPU, 0.53s total GPU, 0.53s total wall, 1148x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.385817ms GPU, 0.399675ms CPU, 0.14s total GPU, 0.17s total wall, 364x 
Pass: Batch: 0.349664ms GPU, 0.52s total GPU, 0.52s total wall, 1480x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.315413ms GPU, 1.329090ms CPU, 0.43s total GPU, 0.46s total wall, 326x 
Pass: Batch: 1.308826ms GPU, 0.52s total GPU, 0.52s total wall, 398x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041183ms GPU, 0.054849ms CPU, 0.02s total GPU, 0.04s total wall, 394x 
Pass: Batch: 0.008892ms GPU, 0.66s total GPU, 0.66s total wall, 74310x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041153ms GPU, 0.054511ms CPU, 0.01s total GPU, 0.02s total wall, 220x 
Pass: Batch: 0.008982ms GPU, 0.93s total GPU, 0.93s total wall, 103659x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041274ms GPU, 0.055489ms CPU, 0.01s total GPU, 0.03s total wall, 306x 
Pass: Batch: 0.008718ms GPU, 0.84s total GPU, 0.84s total wall, 96369x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.043008ms GPU, 0.059861ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.27s total GPU, 1.27s total wall, 69009x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.040960ms GPU, 0.055140ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015550ms GPU, 1.22s total GPU, 1.22s total wall, 78318x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.076053ms GPU, 0.091977ms CPU, 0.01s total GPU, 0.01s total wall, 70x 
Pass: Batch: 0.047081ms GPU, 1.48s total GPU, 1.48s total wall, 31527x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.205151ms GPU, 0.219013ms CPU, 0.07s total GPU, 0.10s total wall, 330x 
Pass: Batch: 0.200104ms GPU, 0.51s total GPU, 0.51s total wall, 2557x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.104448ms GPU, 0.121381ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.077774ms GPU, 0.51s total GPU, 0.51s total wall, 6495x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.511117ms GPU, 0.524900ms CPU, 0.19s total GPU, 0.23s total wall, 376x 
Pass: Batch: 0.506249ms GPU, 0.52s total GPU, 0.52s total wall, 1025x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.131331ms GPU, 0.147727ms CPU, 0.06s total GPU, 0.09s total wall, 468x 
Pass: Batch: 0.106555ms GPU, 0.50s total GPU, 0.50s total wall, 4737x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.591840ms GPU, 0.605995ms CPU, 0.19s total GPU, 0.22s total wall, 322x 
Pass: Batch: 0.587334ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.239526ms GPU, 0.256405ms CPU, 0.08s total GPU, 0.10s total wall, 318x 
Pass: Batch: 0.215119ms GPU, 0.51s total GPU, 0.51s total wall, 2381x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.609708ms GPU, 0.623352ms CPU, 0.22s total GPU, 0.25s total wall, 354x 
Pass: Batch: 0.604876ms GPU, 0.52s total GPU, 0.52s total wall, 864x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.401408ms GPU, 0.419381ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.377253ms GPU, 0.52s total GPU, 0.52s total wall, 1384x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.609994ms GPU, 0.623854ms CPU, 0.20s total GPU, 0.23s total wall, 326x 
Pass: Batch: 0.605056ms GPU, 0.52s total GPU, 0.52s total wall, 866x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.727751ms GPU, 0.744446ms CPU, 0.29s total GPU, 0.31s total wall, 396x 
Pass: Batch: 0.702390ms GPU, 0.52s total GPU, 0.52s total wall, 745x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.611042ms GPU, 0.625161ms CPU, 0.19s total GPU, 0.21s total wall, 308x 
Pass: Batch: 0.605081ms GPU, 0.52s total GPU, 0.52s total wall, 865x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.043008ms GPU, 0.060580ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.22s total GPU, 1.22s total wall, 65964x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.040960ms GPU, 0.056102ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017806ms GPU, 1.15s total GPU, 1.15s total wall, 64497x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.087407ms GPU, 0.104460ms CPU, 0.03s total GPU, 0.05s total wall, 322x 
Pass: Batch: 0.057339ms GPU, 1.48s total GPU, 1.48s total wall, 25887x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.307737ms GPU, 0.321748ms CPU, 0.12s total GPU, 0.15s total wall, 378x 
Pass: Batch: 0.301555ms GPU, 0.53s total GPU, 0.53s total wall, 1748x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.102400ms GPU, 0.119546ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.075655ms GPU, 0.51s total GPU, 0.51s total wall, 6743x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.580139ms GPU, 0.594158ms CPU, 0.22s total GPU, 0.26s total wall, 386x 
Pass: Batch: 0.572271ms GPU, 0.52s total GPU, 0.52s total wall, 909x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.137720ms GPU, 0.154311ms CPU, 0.06s total GPU, 0.08s total wall, 412x 
Pass: Batch: 0.112639ms GPU, 0.51s total GPU, 0.51s total wall, 4497x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.609278ms GPU, 0.623409ms CPU, 0.20s total GPU, 0.23s total wall, 328x 
Pass: Batch: 0.600014ms GPU, 0.52s total GPU, 0.52s total wall, 872x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.234887ms GPU, 0.252094ms CPU, 0.10s total GPU, 0.13s total wall, 428x 
Pass: Batch: 0.209754ms GPU, 0.51s total GPU, 0.51s total wall, 2442x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.619784ms GPU, 0.633581ms CPU, 0.20s total GPU, 0.23s total wall, 326x 
Pass: Batch: 0.609359ms GPU, 0.52s total GPU, 0.52s total wall, 854x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.382889ms GPU, 0.399428ms CPU, 0.14s total GPU, 0.17s total wall, 374x 
Pass: Batch: 0.358661ms GPU, 0.52s total GPU, 0.52s total wall, 1457x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 0.639856ms GPU, 0.653863ms CPU, 0.25s total GPU, 0.28s total wall, 388x 
Pass: Batch: 0.634947ms GPU, 0.52s total GPU, 0.52s total wall, 824x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.712611ms GPU, 0.729271ms CPU, 0.26s total GPU, 0.28s total wall, 360x 
Pass: Batch: 0.694992ms GPU, 0.52s total GPU, 0.52s total wall, 750x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.659547ms GPU, 0.673468ms CPU, 0.30s total GPU, 0.33s total wall, 450x 
Pass: Batch: 0.657958ms GPU, 0.52s total GPU, 0.52s total wall, 790x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.043064ms GPU, 0.059259ms CPU, 0.02s total GPU, 0.04s total wall, 386x 
Pass: Batch: 0.018441ms GPU, 1.25s total GPU, 1.25s total wall, 67869x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.040960ms GPU, 0.055980ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015598ms GPU, 1.19s total GPU, 1.19s total wall, 76497x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.085682ms GPU, 0.102289ms CPU, 0.05s total GPU, 0.08s total wall, 540x 
Pass: Batch: 0.055323ms GPU, 1.46s total GPU, 1.46s total wall, 26454x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.232689ms GPU, 0.246432ms CPU, 0.10s total GPU, 0.13s total wall, 416x 
Pass: Batch: 0.225958ms GPU, 0.51s total GPU, 0.51s total wall, 2242x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.100147ms GPU, 0.117288ms CPU, 0.03s total GPU, 0.05s total wall, 304x 
Pass: Batch: 0.073471ms GPU, 0.50s total GPU, 0.50s total wall, 6873x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 0.470004ms GPU, 0.483879ms CPU, 0.16s total GPU, 0.20s total wall, 348x 
Pass: Batch: 0.460626ms GPU, 0.52s total GPU, 0.52s total wall, 1133x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.126625ms GPU, 0.143230ms CPU, 0.06s total GPU, 0.09s total wall, 466x 
Pass: Batch: 0.100993ms GPU, 0.50s total GPU, 0.50s total wall, 4975x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 0.515143ms GPU, 0.528957ms CPU, 0.21s total GPU, 0.25s total wall, 404x 
Pass: Batch: 0.504701ms GPU, 0.52s total GPU, 0.52s total wall, 1030x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.223325ms GPU, 0.240278ms CPU, 0.09s total GPU, 0.11s total wall, 388x 
Pass: Batch: 0.196862ms GPU, 0.52s total GPU, 0.52s total wall, 2635x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 0.541234ms GPU, 0.555025ms CPU, 0.19s total GPU, 0.22s total wall, 350x 
Pass: Batch: 0.535524ms GPU, 0.53s total GPU, 0.53s total wall, 984x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 0.367865ms GPU, 0.384509ms CPU, 0.16s total GPU, 0.19s total wall, 438x 
Pass: Batch: 0.346029ms GPU, 0.52s total GPU, 0.52s total wall, 1513x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 0.609024ms GPU, 0.623024ms CPU, 0.19s total GPU, 0.22s total wall, 320x 
Pass: Batch: 0.600396ms GPU, 0.52s total GPU, 0.52s total wall, 869x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 0.697483ms GPU, 0.713828ms CPU, 0.25s total GPU, 0.27s total wall, 356x 
Pass: Batch: 0.676420ms GPU, 0.52s total GPU, 0.52s total wall, 768x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 0.623196ms GPU, 0.637044ms CPU, 0.39s total GPU, 0.43s total wall, 622x 
Pass: Batch: 0.621224ms GPU, 0.52s total GPU, 0.52s total wall, 842x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.043008ms GPU, 0.060163ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.24s total GPU, 1.24s total wall, 67314x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.041068ms GPU, 0.055401ms CPU, 0.01s total GPU, 0.03s total wall, 302x 
Pass: Batch: 0.015550ms GPU, 1.11s total GPU, 1.11s total wall, 71613x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.139755ms GPU, 0.156246ms CPU, 0.06s total GPU, 0.08s total wall, 396x 
Pass: Batch: 0.110531ms GPU, 0.52s total GPU, 0.52s total wall, 4663x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.359353ms GPU, 0.373075ms CPU, 0.13s total GPU, 0.16s total wall, 358x 
Pass: Batch: 0.354035ms GPU, 0.52s total GPU, 0.52s total wall, 1475x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.166592ms GPU, 0.183059ms CPU, 0.07s total GPU, 0.10s total wall, 438x 
Pass: Batch: 0.140060ms GPU, 0.51s total GPU, 0.51s total wall, 3644x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.784956ms GPU, 0.798731ms CPU, 0.29s total GPU, 0.32s total wall, 364x 
Pass: Batch: 0.779508ms GPU, 0.52s total GPU, 0.52s total wall, 666x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.200704ms GPU, 0.217309ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.176088ms GPU, 0.51s total GPU, 0.51s total wall, 2900x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 0.918715ms GPU, 0.932497ms CPU, 0.30s total GPU, 0.33s total wall, 328x 
Pass: Batch: 0.913095ms GPU, 0.52s total GPU, 0.52s total wall, 573x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.371126ms GPU, 0.387675ms CPU, 0.21s total GPU, 0.24s total wall, 556x 
Pass: Batch: 0.347607ms GPU, 0.52s total GPU, 0.52s total wall, 1503x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.016333ms GPU, 1.030213ms CPU, 0.32s total GPU, 0.35s total wall, 316x 
Pass: Batch: 1.023308ms GPU, 0.53s total GPU, 0.53s total wall, 518x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.624194ms GPU, 0.640888ms CPU, 0.21s total GPU, 0.23s total wall, 336x 
Pass: Batch: 0.599961ms GPU, 0.52s total GPU, 0.52s total wall, 869x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.063978ms GPU, 1.077725ms CPU, 0.34s total GPU, 0.37s total wall, 324x 
Pass: Batch: 1.058371ms GPU, 0.52s total GPU, 0.52s total wall, 495x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.177680ms GPU, 1.194325ms CPU, 0.37s total GPU, 0.40s total wall, 318x 
Pass: Batch: 1.153591ms GPU, 0.52s total GPU, 0.52s total wall, 453x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.093618ms GPU, 1.107582ms CPU, 0.66s total GPU, 0.70s total wall, 606x 
Pass: Batch: 1.092126ms GPU, 0.66s total GPU, 0.66s total wall, 606x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.043008ms GPU, 0.059823ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018442ms GPU, 1.19s total GPU, 1.19s total wall, 64668x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.041013ms GPU, 0.054907ms CPU, 0.01s total GPU, 0.04s total wall, 342x 
Pass: Batch: 0.017809ms GPU, 1.19s total GPU, 1.19s total wall, 66858x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.124856ms GPU, 0.141682ms CPU, 0.07s total GPU, 0.10s total wall, 526x 
Pass: Batch: 0.094312ms GPU, 0.50s total GPU, 0.50s total wall, 5305x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.410008ms GPU, 0.423885ms CPU, 0.14s total GPU, 0.17s total wall, 350x 
Pass: Batch: 0.402477ms GPU, 0.53s total GPU, 0.53s total wall, 1307x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.147456ms GPU, 0.164284ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.120763ms GPU, 0.51s total GPU, 0.51s total wall, 4235x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.904179ms GPU, 0.918076ms CPU, 0.29s total GPU, 0.32s total wall, 322x 
Pass: Batch: 0.897233ms GPU, 0.52s total GPU, 0.52s total wall, 583x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.216565ms GPU, 0.233382ms CPU, 0.07s total GPU, 0.09s total wall, 320x 
Pass: Batch: 0.192500ms GPU, 0.51s total GPU, 0.51s total wall, 2660x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 1.055061ms GPU, 1.068724ms CPU, 0.32s total GPU, 0.35s total wall, 306x 
Pass: Batch: 1.049494ms GPU, 0.52s total GPU, 0.52s total wall, 500x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 0.395836ms GPU, 0.412511ms CPU, 0.17s total GPU, 0.19s total wall, 418x 
Pass: Batch: 0.373311ms GPU, 0.52s total GPU, 0.52s total wall, 1399x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.142463ms GPU, 1.156250ms CPU, 0.35s total GPU, 0.37s total wall, 306x 
Pass: Batch: 1.136309ms GPU, 0.52s total GPU, 0.52s total wall, 461x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 0.670667ms GPU, 0.687359ms CPU, 0.22s total GPU, 0.24s total wall, 328x 
Pass: Batch: 0.647666ms GPU, 0.52s total GPU, 0.52s total wall, 810x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 1.171959ms GPU, 1.185962ms CPU, 0.66s total GPU, 0.70s total wall, 566x 
Pass: Batch: 1.165806ms GPU, 0.66s total GPU, 0.66s total wall, 566x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.255998ms GPU, 1.272785ms CPU, 0.59s total GPU, 0.62s total wall, 472x 
Pass: Batch: 1.232581ms GPU, 0.58s total GPU, 0.58s total wall, 472x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 1.196009ms GPU, 1.209803ms CPU, 0.42s total GPU, 0.45s total wall, 354x 
Pass: Batch: 1.203620ms GPU, 0.53s total GPU, 0.53s total wall, 441x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.043008ms GPU, 0.060694ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018442ms GPU, 1.15s total GPU, 1.15s total wall, 62220x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.040960ms GPU, 0.055212ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017803ms GPU, 1.18s total GPU, 1.18s total wall, 66318x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.101420ms GPU, 0.117509ms CPU, 0.03s total GPU, 0.05s total wall, 308x 
Pass: Batch: 0.071694ms GPU, 1.49s total GPU, 1.49s total wall, 20826x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.441214ms GPU, 0.455042ms CPU, 0.17s total GPU, 0.20s total wall, 382x 
Pass: Batch: 0.436058ms GPU, 0.52s total GPU, 0.52s total wall, 1185x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.131379ms GPU, 0.148291ms CPU, 0.05s total GPU, 0.08s total wall, 398x 
Pass: Batch: 0.104418ms GPU, 0.51s total GPU, 0.51s total wall, 4873x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.885486ms GPU, 0.899309ms CPU, 0.32s total GPU, 0.35s total wall, 360x 
Pass: Batch: 0.880368ms GPU, 0.53s total GPU, 0.53s total wall, 599x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.178176ms GPU, 0.194626ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.153471ms GPU, 0.51s total GPU, 0.51s total wall, 3324x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.937739ms GPU, 0.951571ms CPU, 0.28s total GPU, 0.31s total wall, 302x 
Pass: Batch: 0.932937ms GPU, 0.52s total GPU, 0.52s total wall, 561x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.331776ms GPU, 0.348028ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.310691ms GPU, 0.53s total GPU, 0.53s total wall, 1690x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.956517ms GPU, 0.970244ms CPU, 0.48s total GPU, 0.53s total wall, 506x 
Pass: Batch: 0.952913ms GPU, 0.52s total GPU, 0.52s total wall, 549x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.567556ms GPU, 0.584133ms CPU, 0.18s total GPU, 0.20s total wall, 318x 
Pass: Batch: 0.545578ms GPU, 0.52s total GPU, 0.52s total wall, 954x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.976920ms GPU, 0.990663ms CPU, 0.42s total GPU, 0.45s total wall, 428x 
Pass: Batch: 0.972259ms GPU, 0.52s total GPU, 0.52s total wall, 536x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.067353ms GPU, 1.085677ms CPU, 0.35s total GPU, 0.37s total wall, 328x 
Pass: Batch: 1.048662ms GPU, 0.52s total GPU, 0.52s total wall, 499x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.004246ms GPU, 1.018113ms CPU, 0.39s total GPU, 0.42s total wall, 392x 
Pass: Batch: 1.003048ms GPU, 0.52s total GPU, 0.52s total wall, 521x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.043008ms GPU, 0.060037ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.27s total GPU, 1.27s total wall, 68721x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.040960ms GPU, 0.054774ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015542ms GPU, 1.14s total GPU, 1.14s total wall, 73425x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.059464ms GPU, 0.076367ms CPU, 0.02s total GPU, 0.05s total wall, 340x 
Pass: Batch: 0.030740ms GPU, 1.33s total GPU, 1.33s total wall, 43206x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.120213ms GPU, 0.134004ms CPU, 0.04s total GPU, 0.07s total wall, 318x 
Pass: Batch: 0.058277ms GPU, 1.12s total GPU, 1.12s total wall, 19236x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.068974ms GPU, 0.085236ms CPU, 0.03s total GPU, 0.07s total wall, 428x 
Pass: Batch: 0.045287ms GPU, 1.43s total GPU, 1.43s total wall, 31566x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.252419ms GPU, 0.266310ms CPU, 0.09s total GPU, 0.12s total wall, 346x 
Pass: Batch: 0.138595ms GPU, 1.38s total GPU, 1.38s total wall, 9933x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.084245ms GPU, 0.101006ms CPU, 0.04s total GPU, 0.08s total wall, 428x 
Pass: Batch: 0.063159ms GPU, 1.46s total GPU, 1.46s total wall, 23046x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.312725ms GPU, 0.326496ms CPU, 0.10s total GPU, 0.13s total wall, 324x 
Pass: Batch: 0.192772ms GPU, 0.52s total GPU, 0.52s total wall, 2680x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.132874ms GPU, 0.149862ms CPU, 0.04s total GPU, 0.08s total wall, 338x 
Pass: Batch: 0.109122ms GPU, 0.51s total GPU, 0.51s total wall, 4669x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.351171ms GPU, 0.364886ms CPU, 0.11s total GPU, 0.14s total wall, 304x 
Pass: Batch: 0.261309ms GPU, 0.53s total GPU, 0.53s total wall, 2040x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.208891ms GPU, 0.225510ms CPU, 0.08s total GPU, 0.11s total wall, 368x 
Pass: Batch: 0.184159ms GPU, 0.51s total GPU, 0.51s total wall, 2755x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.380557ms GPU, 0.394481ms CPU, 0.24s total GPU, 0.31s total wall, 642x 
Pass: Batch: 0.313038ms GPU, 0.53s total GPU, 0.53s total wall, 1681x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.367790ms GPU, 0.384531ms CPU, 0.14s total GPU, 0.17s total wall, 376x 
Pass: Batch: 0.340437ms GPU, 0.52s total GPU, 0.52s total wall, 1516x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.391331ms GPU, 0.405157ms CPU, 0.26s total GPU, 0.32s total wall, 660x 
Pass: Batch: 0.354413ms GPU, 0.52s total GPU, 0.52s total wall, 1464x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.043008ms GPU, 0.059889ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.29s total GPU, 1.29s total wall, 70086x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.040857ms GPU, 0.054792ms CPU, 0.02s total GPU, 0.05s total wall, 456x 
Pass: Batch: 0.015502ms GPU, 1.13s total GPU, 1.13s total wall, 72882x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.049312ms GPU, 0.065438ms CPU, 0.02s total GPU, 0.05s total wall, 440x 
Pass: Batch: 0.020470ms GPU, 1.40s total GPU, 1.40s total wall, 68340x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.040874ms GPU, 0.055063ms CPU, 0.02s total GPU, 0.06s total wall, 530x 
Pass: Batch: 0.015709ms GPU, 1.12s total GPU, 1.12s total wall, 71301x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.050854ms GPU, 0.067336ms CPU, 0.02s total GPU, 0.05s total wall, 418x 
Pass: Batch: 0.024417ms GPU, 1.35s total GPU, 1.35s total wall, 55191x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054602ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015757ms GPU, 1.14s total GPU, 1.14s total wall, 72348x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.051434ms GPU, 0.068865ms CPU, 0.02s total GPU, 0.04s total wall, 306x 
Pass: Batch: 0.026637ms GPU, 1.34s total GPU, 1.34s total wall, 50451x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.040911ms GPU, 0.054431ms CPU, 0.01s total GPU, 0.04s total wall, 350x 
Pass: Batch: 0.015766ms GPU, 1.12s total GPU, 1.12s total wall, 71097x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.054138ms GPU, 0.070602ms CPU, 0.02s total GPU, 0.05s total wall, 448x 
Pass: Batch: 0.030705ms GPU, 1.47s total GPU, 1.47s total wall, 47856x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.040956ms GPU, 0.054885ms CPU, 0.01s total GPU, 0.04s total wall, 322x 
Pass: Batch: 0.015797ms GPU, 1.14s total GPU, 1.14s total wall, 72030x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.057326ms GPU, 0.074371ms CPU, 0.02s total GPU, 0.04s total wall, 310x 
Pass: Batch: 0.032758ms GPU, 1.47s total GPU, 1.47s total wall, 44775x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.055067ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015775ms GPU, 1.17s total GPU, 1.17s total wall, 74085x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.060039ms GPU, 0.076222ms CPU, 0.02s total GPU, 0.04s total wall, 316x 
Pass: Batch: 0.034798ms GPU, 1.35s total GPU, 1.35s total wall, 38820x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.040870ms GPU, 0.054552ms CPU, 0.01s total GPU, 0.03s total wall, 274x 
Pass: Batch: 0.015761ms GPU, 1.14s total GPU, 1.14s total wall, 72453x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |           Native_FP64 |   1048576 |     10x | 596.155 us | 0.46% | 581.632 us | 0.00% |   1.803G |    905x | 577.851 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |     22x | 596.053 us | 0.25% | 581.725 us | 0.08% |   1.803G |    905x | 577.880 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |     10x | 595.753 us | 0.15% | 581.632 us | 0.00% |   1.803G |    905x | 577.836 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |     10x | 612.514 us | 0.17% | 598.016 us | 0.00% |   1.753G |    890x | 590.358 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    206x | 614.500 us | 0.21% | 600.213 us | 0.11% |   1.747G |    886x | 590.583 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    172x | 614.409 us | 0.20% | 600.183 us | 0.12% |   1.747G |    884x | 590.405 us |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |    520x | 680.355 us | 0.65% | 666.142 us | 0.67% |   1.574G |    863x | 600.255 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    366x | 681.872 us | 1.87% | 667.038 us | 0.49% |   1.572G |    863x | 599.199 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    346x | 711.110 us | 0.45% | 697.165 us | 0.44% |   1.504G |    832x | 626.316 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    836x | 626.851 us | 1.23% | 612.814 us | 1.28% |   1.711G |    849x | 613.926 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    524x | 631.267 us | 0.54% | 617.389 us | 0.55% |   1.698G |    854x | 613.395 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    498x | 628.747 us | 0.56% | 614.687 us | 0.57% |   1.706G |    857x | 611.837 us |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |    326x | 629.438 us | 0.88% | 615.693 us | 0.90% |   1.703G |    912x | 564.310 us |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |    372x | 629.805 us | 2.13% | 615.434 us | 0.88% |   1.704G |    922x | 563.374 us |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |    348x | 634.235 us | 0.84% | 620.469 us | 0.83% |   1.690G |    922x | 567.655 us |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |    466x | 626.901 us | 0.67% | 612.910 us | 0.65% |   1.711G |    861x | 608.834 us |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |    500x | 625.652 us | 0.64% | 611.912 us | 0.64% |   1.714G |    857x | 607.252 us |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    486x | 623.359 us | 0.61% | 609.552 us | 0.61% |   1.720G |    866x | 605.535 us |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    306x | 542.970 us | 0.29% | 529.375 us | 0.24% |   1.981G |   1143x | 455.875 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    328x | 543.101 us | 0.37% | 529.269 us | 0.31% |   1.981G |   1148x | 456.213 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    322x | 570.899 us | 0.29% | 557.342 us | 0.22% |   1.881G |   1079x | 482.635 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    382x | 506.117 us | 0.49% | 492.281 us | 0.45% |   2.130G |   1076x | 486.778 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    332x | 511.554 us | 0.50% | 497.838 us | 0.48% |   2.106G |   1072x | 487.188 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    428x | 508.771 us | 0.53% | 495.060 us | 0.52% |   2.118G |   1076x | 483.421 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    308x |   1.264 ms | 0.44% |   1.251 ms | 0.43% | 838.496M |    421x |   1.246 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    302x |   1.150 ms | 0.30% |   1.136 ms | 0.29% | 922.980M |    463x |   1.131 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    316x | 933.307 us | 0.32% | 919.837 us | 0.32% |   1.140G |    575x | 919.344 us |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    306x |   1.170 ms | 0.34% |   1.157 ms | 0.34% | 906.609M |    454x |   1.156 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    356x |   1.066 ms | 0.24% |   1.053 ms | 0.21% | 996.022M |    498x |   1.048 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    322x | 874.750 us | 0.26% | 861.018 us | 0.26% |   1.218G |    611x | 853.414 us |           0 |    PASS |
|            Random | inline |      SoftFloat_Inline |   1048576 |    426x |   1.602 ms | 0.99% |   1.588 ms | 0.99% | 660.311M |    426x |   1.467 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    418x |   1.543 ms | 1.15% |   1.529 ms | 1.16% | 685.661M |    418x |   1.402 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    378x |   1.487 ms | 1.33% |   1.473 ms | 1.34% | 711.872M |    379x |   1.372 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |    416x |   1.129 ms | 0.59% |   1.115 ms | 0.59% | 940.474M |    471x |   1.112 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    316x |   1.018 ms | 0.34% |   1.004 ms | 0.36% |   1.044G |    523x | 997.055 us |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    336x | 779.959 us | 0.41% | 766.371 us | 0.40% |   1.368G |    689x | 762.987 us |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    366x | 512.055 us | 0.97% | 498.449 us | 0.98% |   2.104G |   1123x | 469.945 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    416x | 516.472 us | 1.24% | 502.705 us | 0.93% |   2.086G |   1114x | 469.862 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    334x | 522.810 us | 1.10% | 509.081 us | 1.10% |   2.060G |   1084x | 478.512 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    494x | 626.436 us | 0.58% | 612.586 us | 0.57% |   1.712G |    859x | 606.083 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    486x | 624.900 us | 1.74% | 610.608 us | 0.60% |   1.717G |    860x | 604.156 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    552x | 622.815 us | 0.60% | 608.955 us | 0.51% |   1.722G |    868x | 602.034 us |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |    424x | 182.849 us | 0.94% | 169.068 us | 0.85% |   6.202G |   3066x | 167.739 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    372x | 184.303 us | 0.61% | 170.437 us | 0.50% |   6.152G |   3073x | 167.435 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |     22x | 181.683 us | 0.51% | 168.029 us | 0.26% |   6.240G |   3105x | 162.352 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    444x | 396.748 us | 0.67% | 382.791 us | 0.67% |   2.739G |   1408x | 365.919 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    618x | 394.458 us | 0.48% | 380.753 us | 0.43% |   2.754G |   1414x | 365.847 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    304x | 392.620 us | 0.49% | 378.947 us | 0.45% |   2.767G |   1416x | 365.784 us |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |    332x | 430.747 us | 1.21% | 417.027 us | 1.24% |   2.514G |   1382x | 385.434 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    424x | 432.859 us | 1.39% | 419.062 us | 1.39% |   2.502G |   1376x | 385.721 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    370x | 429.856 us | 1.30% | 416.418 us | 1.33% |   2.518G |   1398x | 382.062 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    654x | 580.449 us | 0.58% | 566.675 us | 0.57% |   1.850G |    928x | 562.671 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    338x | 584.975 us | 0.53% | 571.301 us | 0.51% |   1.835G |    921x | 562.155 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    408x | 575.481 us | 0.60% | 561.455 us | 0.57% |   1.868G |    945x | 550.002 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    302x | 112.792 us | 1.46% |  98.471 us | 0.55% |  10.649G |   5389x |  96.529 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    508x | 112.721 us | 1.07% |  98.989 us | 0.98% |  10.593G |   5364x |  96.359 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |     10x | 112.012 us | 0.56% |  98.304 us | 0.00% |  10.667G |   5417x |  93.380 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    316x | 390.968 us | 0.43% | 377.139 us | 0.36% |   2.780G |   1430x | 362.769 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    300x | 390.674 us | 0.49% | 376.749 us | 0.37% |   2.783G |   1436x | 362.678 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    390x | 390.347 us | 0.44% | 376.465 us | 0.37% |   2.785G |   1438x | 362.403 us |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |     22x | 183.975 us | 0.93% | 170.077 us | 0.26% |   6.165G |   3084x | 167.539 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    132x | 187.784 us | 0.44% | 174.159 us | 0.23% |   6.021G |   3014x | 168.612 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    412x | 188.291 us | 0.91% | 174.754 us | 0.67% |   6.000G |   3008x | 169.450 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    444x | 395.711 us | 0.62% | 381.767 us | 0.59% |   2.747G |   1421x | 365.618 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    480x | 394.767 us | 0.50% | 380.753 us | 0.39% |   2.754G |   1415x | 365.537 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    686x | 393.154 us | 0.72% | 379.302 us | 0.37% |   2.764G |   1422x | 365.469 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    364x | 540.979 us | 0.47% | 527.473 us | 0.51% |   1.988G |   1063x | 492.221 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    406x | 546.318 us | 0.44% | 532.748 us | 0.42% |   1.968G |   1050x | 492.758 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    314x | 543.786 us | 0.45% | 530.039 us | 0.41% |   1.978G |   1057x | 487.288 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    426x | 567.632 us | 0.50% | 553.693 us | 0.47% |   1.894G |    955x | 548.943 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    490x | 563.925 us | 0.40% | 550.177 us | 0.35% |   1.906G |    960x | 547.856 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    334x | 548.925 us | 0.58% | 535.196 us | 0.52% |   1.959G |    983x | 530.082 us |         442 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    594x |   1.035 ms | 0.62% |   1.022 ms | 0.61% |   1.026G |    594x | 916.720 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    336x |   1.035 ms | 0.64% |   1.021 ms | 0.64% |   1.027G |    567x | 916.861 us |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    492x |   1.085 ms | 0.58% |   1.071 ms | 0.58% | 978.842M |    541x | 967.671 us |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    430x |   1.004 ms | 0.49% | 989.674 us | 0.49% |   1.060G |    529x | 987.223 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    388x |   1.005 ms | 0.43% | 991.527 us | 0.42% |   1.058G |    530x | 987.093 us |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    328x |   1.057 ms | 0.28% |   1.043 ms | 0.26% |   1.005G |    504x |   1.035 ms |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    332x | 464.168 us | 0.38% | 450.739 us | 0.32% |   2.326G |   1244x | 416.808 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    436x | 465.259 us | 0.38% | 451.527 us | 0.32% |   2.322G |   1239x | 416.523 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    410x | 462.980 us | 0.44% | 449.431 us | 0.39% |   2.333G |   1255x | 411.824 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    366x | 810.542 us | 1.75% | 795.926 us | 0.40% |   1.317G |    669x | 777.380 us |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    346x | 808.547 us | 0.44% | 794.896 us | 0.42% |   1.319G |    670x | 776.565 us |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    314x | 804.367 us | 0.35% | 790.678 us | 0.34% |   1.326G |    676x | 771.684 us |      204580 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    388x | 626.227 us | 0.43% | 612.701 us | 0.40% |   1.711G |    909x | 572.441 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    404x | 630.519 us | 0.36% | 616.752 us | 0.30% |   1.700G |    905x | 573.441 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    324x | 629.595 us | 0.35% | 615.961 us | 0.31% |   1.702G |    902x | 572.667 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    340x | 834.395 us | 0.51% | 820.386 us | 0.50% |   1.278G |    648x | 805.327 us |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    376x | 834.432 us | 0.51% | 820.360 us | 0.48% |   1.278G |    647x | 803.625 us |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    342x | 829.690 us | 0.49% | 815.930 us | 0.46% |   1.285G |    649x | 798.464 us |      425368 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |    354x | 512.455 us | 0.49% | 498.659 us | 0.47% |   2.103G |   1148x | 458.503 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    364x | 399.675 us | 0.58% | 385.817 us | 0.53% |   2.718G |   1480x | 349.664 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    326x |   1.329 ms | 0.65% |   1.315 ms | 0.65% | 797.146M |    398x |   1.309 ms |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |    394x |  54.849 us | 2.05% |  41.183 us | 1.59% |  25.461G |  74310x |   8.892 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    220x |  54.511 us | 1.76% |  41.153 us | 1.47% |  25.480G | 103659x |   8.982 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    306x |  55.489 us | 2.55% |  41.274 us | 1.79% |  25.405G |  96369x |   8.718 us |      931956 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA GeForce RTX 5090

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |       Native_FP64 |   1048576 |     10x |  59.861 us | 1.39% |  43.008 us | 0.00% |  24.381G |  69009x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |     10x |  55.140 us | 2.04% |  40.960 us | 0.00% |  25.600G |  78318x |  15.550 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |     70x |  91.977 us | 1.16% |  76.053 us | 0.92% |  13.787G |  31527x |  47.081 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    330x | 219.013 us | 1.95% | 205.151 us | 2.04% |   5.111G |   2557x | 200.104 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |     10x | 121.381 us | 0.76% | 104.448 us | 0.00% |  10.039G |   6495x |  77.774 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    376x | 524.900 us | 0.86% | 511.117 us | 0.85% |   2.052G |   1025x | 506.249 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    468x | 147.727 us | 0.98% | 131.331 us | 0.55% |   7.984G |   4737x | 106.555 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    322x | 605.995 us | 0.47% | 591.840 us | 0.44% |   1.772G |    887x | 587.334 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    318x | 256.405 us | 0.54% | 239.526 us | 0.37% |   4.378G |   2381x | 215.119 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    354x | 623.352 us | 0.22% | 609.708 us | 0.15% |   1.720G |    864x | 604.876 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |     10x | 419.381 us | 0.18% | 401.408 us | 0.00% |   2.612G |   1384x | 377.253 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    326x | 623.854 us | 0.19% | 609.994 us | 0.12% |   1.719G |    866x | 605.056 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    396x | 744.446 us | 0.27% | 727.751 us | 0.20% |   1.441G |    745x | 702.390 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    308x | 625.161 us | 0.23% | 611.042 us | 0.16% |   1.716G |    865x | 605.081 us |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |     10x |  60.580 us | 1.32% |  43.008 us | 0.00% |  24.381G |  65964x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |     10x |  56.102 us | 1.99% |  40.960 us | 0.00% |  25.600G |  64497x |  17.806 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    322x | 104.460 us | 1.69% |  87.407 us | 1.09% |  11.996G |  25887x |  57.339 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    378x | 321.748 us | 0.98% | 307.737 us | 0.91% |   3.407G |   1748x | 301.555 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |     10x | 119.546 us | 0.72% | 102.400 us | 0.00% |  10.240G |   6743x |  75.655 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    386x | 594.158 us | 0.48% | 580.139 us | 0.40% |   1.807G |    909x | 572.271 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    412x | 154.311 us | 0.96% | 137.720 us | 0.65% |   7.614G |   4497x | 112.639 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    328x | 623.409 us | 0.26% | 609.278 us | 0.18% |   1.721G |    872x | 600.014 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    428x | 252.094 us | 0.64% | 234.887 us | 0.43% |   4.464G |   2442x | 209.754 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    326x | 633.581 us | 0.27% | 619.784 us | 0.22% |   1.692G |    854x | 609.359 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    374x | 399.428 us | 0.56% | 382.889 us | 0.41% |   2.739G |   1457x | 358.661 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    388x | 653.863 us | 0.34% | 639.856 us | 0.28% |   1.639G |    824x | 634.947 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    360x | 729.271 us | 0.53% | 712.611 us | 0.50% |   1.471G |    750x | 694.992 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    450x | 673.468 us | 0.82% | 659.547 us | 0.82% |   1.590G |    790x | 657.958 us |       100.00% |           0 |    PASS |
|    compact |       0% |      uFP64_native |   1048576 |    386x |  59.259 us | 1.90% |  43.064 us | 0.99% |  24.349G |  67869x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |     10x |  55.980 us | 2.19% |  40.960 us | 0.00% |  25.600G |  76497x |  15.598 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    540x | 102.289 us | 4.97% |  85.682 us | 0.86% |  12.238G |  26454x |  55.323 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |    416x | 246.432 us | 1.22% | 232.689 us | 1.22% |   4.506G |   2242x | 225.958 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    304x | 117.288 us | 1.15% | 100.147 us | 0.61% |  10.470G |   6873x |  73.471 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |    348x | 483.879 us | 0.61% | 470.004 us | 0.52% |   2.231G |   1133x | 460.626 us |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    466x | 143.230 us | 1.01% | 126.625 us | 0.72% |   8.281G |   4975x | 100.993 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |    404x | 528.957 us | 0.30% | 515.143 us | 0.24% |   2.036G |   1030x | 504.701 us |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    388x | 240.278 us | 1.83% | 223.325 us | 1.89% |   4.695G |   2635x | 196.862 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |    350x | 555.025 us | 0.39% | 541.234 us | 0.35% |   1.937G |    984x | 535.524 us |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    438x | 384.509 us | 0.71% | 367.865 us | 0.66% |   2.850G |   1513x | 346.029 us |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |    320x | 623.024 us | 0.58% | 609.024 us | 0.55% |   1.722G |    869x | 600.396 us |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    356x | 713.828 us | 0.78% | 697.483 us | 0.78% |   1.503G |    768x | 676.420 us |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    622x | 637.044 us | 0.84% | 623.196 us | 0.83% |   1.683G |    842x | 621.224 us |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |     10x |  60.163 us | 2.24% |  43.008 us | 0.00% |  24.381G |  67314x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |    302x |  55.401 us | 2.22% |  41.068 us | 1.12% |  25.533G |  71613x |  15.550 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    396x | 156.246 us | 0.95% | 139.755 us | 0.64% |   7.503G |   4663x | 110.531 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    358x | 373.075 us | 1.39% | 359.353 us | 1.37% |   2.918G |   1475x | 354.035 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    438x | 183.059 us | 0.85% | 166.592 us | 0.58% |   6.294G |   3644x | 140.060 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    364x | 798.731 us | 0.55% | 784.956 us | 0.54% |   1.336G |    666x | 779.508 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |     10x | 217.309 us | 0.41% | 200.704 us | 0.00% |   5.224G |   2900x | 176.088 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    328x | 932.497 us | 0.30% | 918.715 us | 0.29% |   1.141G |    573x | 913.095 us |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    556x | 387.675 us | 0.41% | 371.126 us | 0.27% |   2.825G |   1503x | 347.607 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    316x |   1.030 ms | 0.18% |   1.016 ms | 0.14% |   1.032G |    518x |   1.023 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    336x | 640.888 us | 0.26% | 624.194 us | 0.20% |   1.680G |    869x | 599.961 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    324x |   1.078 ms | 0.40% |   1.064 ms | 0.39% | 985.524M |    495x |   1.058 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    318x |   1.194 ms | 0.36% |   1.178 ms | 0.27% | 890.374M |    453x |   1.154 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    606x |   1.108 ms | 0.39% |   1.094 ms | 0.34% | 958.814M |    606x |   1.092 ms |       100.00% |           0 |    PASS |
|    compact |       0% |  SoftFloat_Inline |   1048576 |     10x |  59.823 us | 1.64% |  43.008 us | 0.00% |  24.381G |  64668x |  18.442 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |    342x |  54.907 us | 1.56% |  41.013 us | 0.89% |  25.567G |  66858x |  17.809 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    526x | 141.682 us | 0.86% | 124.856 us | 0.38% |   8.398G |   5305x |  94.312 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |    350x | 423.885 us | 0.86% | 410.008 us | 0.86% |   2.557G |   1307x | 402.477 us |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |     10x | 164.284 us | 0.62% | 147.456 us | 0.00% |   7.111G |   4235x | 120.763 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |    322x | 918.076 us | 0.45% | 904.179 us | 0.44% |   1.160G |    583x | 897.233 us |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    320x | 233.382 us | 0.66% | 216.565 us | 0.40% |   4.842G |   2660x | 192.500 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    306x |   1.069 ms | 0.21% |   1.055 ms | 0.18% | 993.853M |    500x |   1.049 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    418x | 412.511 us | 0.40% | 395.836 us | 0.29% |   2.649G |   1399x | 373.311 us |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    306x |   1.156 ms | 0.14% |   1.142 ms | 0.12% | 917.821M |    461x |   1.136 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |    328x | 687.359 us | 0.26% | 670.667 us | 0.21% |   1.563G |    810x | 647.666 us |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |    566x |   1.186 ms | 0.14% |   1.172 ms | 0.12% | 894.721M |    566x |   1.166 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |    472x |   1.273 ms | 0.29% |   1.256 ms | 0.28% | 834.855M |    472x |   1.233 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    354x |   1.210 ms | 0.16% |   1.196 ms | 0.14% | 876.729M |    441x |   1.204 ms |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |     10x |  60.694 us | 1.31% |  43.008 us | 0.00% |  24.381G |  62220x |  18.442 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |     10x |  55.212 us | 1.54% |  40.960 us | 0.00% |  25.600G |  66318x |  17.803 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    308x | 117.509 us | 1.25% | 101.420 us | 1.00% |  10.339G |  20826x |  71.694 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    382x | 455.042 us | 1.05% | 441.214 us | 1.04% |   2.377G |   1185x | 436.058 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    398x | 148.291 us | 0.89% | 131.379 us | 0.58% |   7.981G |   4873x | 104.418 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    360x | 899.309 us | 0.49% | 885.486 us | 0.48% |   1.184G |    599x | 880.368 us |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |     10x | 194.626 us | 0.48% | 178.176 us | 0.00% |   5.885G |   3324x | 153.471 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    302x | 951.571 us | 0.16% | 937.739 us | 0.12% |   1.118G |    561x | 932.937 us |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |     10x | 348.028 us | 0.29% | 331.776 us | 0.00% |   3.160G |   1690x | 310.691 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    506x | 970.244 us | 0.56% | 956.517 us | 0.56% |   1.096G |    549x | 952.913 us |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    318x | 584.133 us | 0.44% | 567.556 us | 0.39% |   1.848G |    954x | 545.578 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    428x | 990.663 us | 0.30% | 976.920 us | 0.28% |   1.073G |    536x | 972.259 us |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    328x |   1.086 ms | 2.72% |   1.067 ms | 0.37% | 982.408M |    499x |   1.049 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    392x |   1.018 ms | 0.44% |   1.004 ms | 0.42% |   1.044G |    521x |   1.003 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |    FP32_Expansion |   1048576 |     10x |  60.037 us | 1.27% |  43.008 us | 0.00% |  24.381G |  68721x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |     10x |  54.774 us | 1.50% |  40.960 us | 0.00% |  25.600G |  73425x |  15.542 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    340x |  76.367 us | 2.12% |  59.464 us | 1.80% |  17.634G |  43206x |  30.740 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    318x | 134.004 us | 1.30% | 120.213 us | 1.24% |   8.723G |  19236x |  58.277 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    428x |  85.236 us | 1.92% |  68.974 us | 1.75% |  15.202G |  31566x |  45.287 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    346x | 266.310 us | 0.75% | 252.419 us | 0.67% |   4.154G |   9933x | 138.595 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    428x | 101.006 us | 1.60% |  84.245 us | 1.30% |  12.447G |  23046x |  63.159 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    324x | 326.496 us | 0.62% | 312.725 us | 0.57% |   3.353G |   2680x | 192.772 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    338x | 149.862 us | 1.20% | 132.874 us | 1.10% |   7.891G |   4669x | 109.122 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    304x | 364.886 us | 0.53% | 351.171 us | 0.51% |   2.986G |   2040x | 261.309 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    368x | 225.510 us | 0.93% | 208.891 us | 0.79% |   5.020G |   2755x | 184.159 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    642x | 394.481 us | 0.54% | 380.557 us | 0.49% |   2.755G |   1681x | 313.038 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    376x | 384.531 us | 0.61% | 367.790 us | 0.55% |   2.851G |   1516x | 340.437 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    660x | 405.157 us | 0.58% | 391.331 us | 0.55% |   2.680G |   1464x | 354.413 us |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |     10x |  59.889 us | 1.63% |  43.008 us | 0.00% |  24.381G |  70086x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    456x |  54.792 us | 2.06% |  40.857 us | 1.62% |  25.665G |  72882x |  15.502 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    440x |  65.438 us | 1.86% |  49.312 us | 1.22% |  21.264G |  68340x |  20.470 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    530x |  55.063 us | 2.67% |  40.874 us | 1.53% |  25.654G |  71301x |  15.709 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    418x |  67.336 us | 2.19% |  50.854 us | 1.46% |  20.619G |  55191x |  24.417 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |     10x |  54.602 us | 1.07% |  40.960 us | 0.00% |  25.600G |  72348x |  15.757 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    306x |  68.865 us | 2.20% |  51.434 us | 1.38% |  20.387G |  50451x |  26.637 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    350x |  54.431 us | 1.30% |  40.911 us | 1.19% |  25.630G |  71097x |  15.766 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    448x |  70.602 us | 2.26% |  54.138 us | 1.92% |  19.369G |  47856x |  30.705 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    322x |  54.885 us | 1.92% |  40.956 us | 1.43% |  25.602G |  72030x |  15.797 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    310x |  74.371 us | 1.75% |  57.326 us | 0.99% |  18.292G |  44775x |  32.758 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |     10x |  55.067 us | 2.32% |  40.960 us | 0.00% |  25.600G |  74085x |  15.775 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    316x |  76.222 us | 2.14% |  60.039 us | 1.62% |  17.465G |  38820x |  34.798 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    274x |  54.552 us | 2.06% |  40.870 us | 1.41% |  25.656G |  72453x |  15.761 us |       100.00% |           0 |    PASS |
