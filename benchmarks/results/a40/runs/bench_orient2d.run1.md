# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45219 MiB Free / 45490 MiB Total
* Global Memory Bus Peak: 696 GB/sec (384-bit DDR @7251MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 6144 KiB
* Maximum Active Blocks: 16/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.890903ms GPU, 1.919280ms CPU, 0.73s total GPU, 0.75s total wall, 388x 
Pass: Batch: 1.888197ms GPU, 0.73s total GPU, 0.73s total wall, 388x
Run:  [2/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.890929ms GPU, 1.919113ms CPU, 0.67s total GPU, 0.68s total wall, 352x 
Pass: Batch: 1.887973ms GPU, 0.66s total GPU, 0.66s total wall, 352x
Run:  [3/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 1.891432ms GPU, 1.919279ms CPU, 1.01s total GPU, 1.03s total wall, 532x 
Pass: Batch: 1.887924ms GPU, 1.00s total GPU, 1.00s total wall, 532x
Run:  [4/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 1.915057ms GPU, 1.943268ms CPU, 0.71s total GPU, 0.73s total wall, 372x 
Pass: Batch: 1.912182ms GPU, 0.71s total GPU, 0.71s total wall, 372x
Run:  [5/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 1.915088ms GPU, 1.943374ms CPU, 0.81s total GPU, 0.83s total wall, 424x 
Pass: Batch: 1.912238ms GPU, 0.81s total GPU, 0.81s total wall, 424x
Run:  [6/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 1.914912ms GPU, 1.942725ms CPU, 0.70s total GPU, 0.72s total wall, 368x 
Pass: Batch: 1.912075ms GPU, 0.70s total GPU, 0.70s total wall, 368x
Run:  [7/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 2.174213ms GPU, 2.202901ms CPU, 2.66s total GPU, 2.72s total wall, 1224x 
Pass: Batch: 2.142440ms GPU, 2.62s total GPU, 2.62s total wall, 1224x
Run:  [8/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 2.178784ms GPU, 2.207436ms CPU, 1.69s total GPU, 1.73s total wall, 776x 
Pass: Batch: 2.128162ms GPU, 1.65s total GPU, 1.65s total wall, 776x
Run:  [9/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 2.166022ms GPU, 2.195045ms CPU, 1.60s total GPU, 1.64s total wall, 740x 
Pass: Batch: 2.123909ms GPU, 1.57s total GPU, 1.57s total wall, 740x
Run:  [10/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 2.391550ms GPU, 2.421076ms CPU, 1.90s total GPU, 1.94s total wall, 794x 
Pass: Batch: 2.399287ms GPU, 1.91s total GPU, 1.91s total wall, 794x
Run:  [11/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 2.381356ms GPU, 2.410748ms CPU, 2.10s total GPU, 2.15s total wall, 882x 
Pass: Batch: 2.391128ms GPU, 2.11s total GPU, 2.11s total wall, 882x
Run:  [12/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 2.359075ms GPU, 2.388555ms CPU, 1.62s total GPU, 1.66s total wall, 688x 
Pass: Batch: 2.368151ms GPU, 1.63s total GPU, 1.63s total wall, 688x
Run:  [13/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_native]
Pass: Cold: 2.072389ms GPU, 2.101158ms CPU, 2.59s total GPU, 2.65s total wall, 1248x 
Pass: Batch: 2.132900ms GPU, 2.66s total GPU, 2.66s total wall, 1248x
Run:  [14/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 2.069685ms GPU, 2.098714ms CPU, 2.50s total GPU, 2.56s total wall, 1210x 
Pass: Batch: 2.126071ms GPU, 2.57s total GPU, 2.57s total wall, 1210x
Run:  [15/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_native]
Pass: Cold: 2.076718ms GPU, 2.105585ms CPU, 2.20s total GPU, 2.25s total wall, 1060x 
Pass: Batch: 2.142035ms GPU, 2.27s total GPU, 2.27s total wall, 1060x
Run:  [16/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_native]
Pass: Cold: 2.362447ms GPU, 2.392188ms CPU, 2.56s total GPU, 2.62s total wall, 1084x 
Pass: Batch: 2.352930ms GPU, 2.55s total GPU, 2.55s total wall, 1084x
Run:  [17/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 2.357217ms GPU, 2.386867ms CPU, 2.66s total GPU, 2.72s total wall, 1128x 
Pass: Batch: 2.350565ms GPU, 2.65s total GPU, 2.65s total wall, 1128x
Run:  [18/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_native]
Pass: Cold: 2.350942ms GPU, 2.380293ms CPU, 1.87s total GPU, 1.92s total wall, 796x 
Pass: Batch: 2.350887ms GPU, 1.87s total GPU, 1.87s total wall, 796x
Run:  [19/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 1.660045ms GPU, 1.688489ms CPU, 1.80s total GPU, 1.85s total wall, 1084x 
Pass: Batch: 1.549930ms GPU, 1.68s total GPU, 1.68s total wall, 1084x
Run:  [20/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 1.643800ms GPU, 1.671994ms CPU, 1.54s total GPU, 1.58s total wall, 934x 
Pass: Batch: 1.538630ms GPU, 1.44s total GPU, 1.44s total wall, 934x
Run:  [21/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 1.626564ms GPU, 1.655085ms CPU, 1.33s total GPU, 1.37s total wall, 818x 
Pass: Batch: 1.524758ms GPU, 1.25s total GPU, 1.25s total wall, 818x
Run:  [22/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 1.576970ms GPU, 1.606264ms CPU, 1.69s total GPU, 1.75s total wall, 1074x 
Pass: Batch: 1.571705ms GPU, 1.69s total GPU, 1.69s total wall, 1074x
Run:  [23/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 1.581873ms GPU, 1.611372ms CPU, 1.66s total GPU, 1.72s total wall, 1048x 
Pass: Batch: 1.576182ms GPU, 1.65s total GPU, 1.65s total wall, 1048x
Run:  [24/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 1.589333ms GPU, 1.618723ms CPU, 1.51s total GPU, 1.56s total wall, 950x 
Pass: Batch: 1.583792ms GPU, 1.50s total GPU, 1.50s total wall, 950x
Run:  [25/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 3.786815ms GPU, 3.815546ms CPU, 3.05s total GPU, 3.09s total wall, 806x 
Pass: Batch: 3.787230ms GPU, 3.05s total GPU, 3.05s total wall, 806x
Run:  [26/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 3.364516ms GPU, 3.393383ms CPU, 2.38s total GPU, 2.41s total wall, 706x 
Pass: Batch: 3.367536ms GPU, 2.38s total GPU, 2.38s total wall, 706x
Run:  [27/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 2.650923ms GPU, 2.679639ms CPU, 1.88s total GPU, 1.91s total wall, 708x 
Pass: Batch: 2.652534ms GPU, 1.88s total GPU, 1.88s total wall, 708x
Run:  [28/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 3.949814ms GPU, 3.978765ms CPU, 2.46s total GPU, 2.50s total wall, 624x 
Pass: Batch: 3.956261ms GPU, 2.47s total GPU, 2.47s total wall, 624x
Run:  [29/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 3.527090ms GPU, 3.556298ms CPU, 2.23s total GPU, 2.26s total wall, 632x 
Pass: Batch: 3.535445ms GPU, 2.23s total GPU, 2.23s total wall, 632x
Run:  [30/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 2.789547ms GPU, 2.818518ms CPU, 1.35s total GPU, 1.38s total wall, 484x 
Pass: Batch: 2.794670ms GPU, 1.35s total GPU, 1.35s total wall, 484x
Run:  [31/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 7.116035ms GPU, 7.145189ms CPU, 4.71s total GPU, 4.74s total wall, 662x 
Pass: Batch: 6.829172ms GPU, 4.52s total GPU, 4.52s total wall, 662x
Run:  [32/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 6.801908ms GPU, 6.830843ms CPU, 4.00s total GPU, 4.03s total wall, 588x 
Pass: Batch: 6.518236ms GPU, 3.83s total GPU, 3.83s total wall, 588x
Run:  [33/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat_Inline]
Pass: Cold: 6.242281ms GPU, 6.270879ms CPU, 4.68s total GPU, 4.72s total wall, 750x 
Pass: Batch: 6.005936ms GPU, 4.50s total GPU, 4.50s total wall, 750x
Run:  [34/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 3.755862ms GPU, 3.785076ms CPU, 3.78s total GPU, 3.83s total wall, 1006x 
Pass: Batch: 3.774017ms GPU, 3.80s total GPU, 3.80s total wall, 1006x
Run:  [35/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 3.336727ms GPU, 3.365620ms CPU, 3.16s total GPU, 3.21s total wall, 946x 
Pass: Batch: 3.351566ms GPU, 3.17s total GPU, 3.17s total wall, 946x
Run:  [36/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat_Inline]
Pass: Cold: 2.557794ms GPU, 2.586742ms CPU, 1.91s total GPU, 1.95s total wall, 748x 
Pass: Batch: 2.567980ms GPU, 1.92s total GPU, 1.92s total wall, 748x
Run:  [37/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 2.228991ms GPU, 2.257310ms CPU, 1.61s total GPU, 1.64s total wall, 722x 
Pass: Batch: 2.238340ms GPU, 1.62s total GPU, 1.62s total wall, 722x
Run:  [38/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 2.221034ms GPU, 2.250023ms CPU, 1.84s total GPU, 1.88s total wall, 828x 
Pass: Batch: 2.227933ms GPU, 1.84s total GPU, 1.84s total wall, 828x
Run:  [39/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 2.262990ms GPU, 2.292180ms CPU, 1.96s total GPU, 2.01s total wall, 868x 
Pass: Batch: 2.258378ms GPU, 1.96s total GPU, 1.96s total wall, 868x
Run:  [40/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 2.499676ms GPU, 2.528964ms CPU, 1.87s total GPU, 1.92s total wall, 750x 
Pass: Batch: 2.506931ms GPU, 1.88s total GPU, 1.88s total wall, 750x
Run:  [41/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 2.481009ms GPU, 2.510351ms CPU, 1.63s total GPU, 1.66s total wall, 656x 
Pass: Batch: 2.501749ms GPU, 1.64s total GPU, 1.64s total wall, 656x
Run:  [42/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 2.498349ms GPU, 2.527927ms CPU, 1.25s total GPU, 1.28s total wall, 500x 
Pass: Batch: 2.512964ms GPU, 1.26s total GPU, 1.26s total wall, 500x
Run:  [43/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.561088ms GPU, 0.589491ms CPU, 0.25s total GPU, 0.27s total wall, 450x 
Pass: Batch: 0.564117ms GPU, 0.52s total GPU, 0.52s total wall, 930x
Run:  [44/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.556548ms GPU, 0.585188ms CPU, 0.24s total GPU, 0.26s total wall, 430x 
Pass: Batch: 0.561600ms GPU, 0.53s total GPU, 0.53s total wall, 938x
Run:  [45/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.544066ms GPU, 0.571954ms CPU, 0.21s total GPU, 0.23s total wall, 386x 
Pass: Batch: 0.542801ms GPU, 0.52s total GPU, 0.52s total wall, 966x
Run:  [46/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 1.264257ms GPU, 1.293325ms CPU, 1.27s total GPU, 1.32s total wall, 1002x 
Pass: Batch: 1.263732ms GPU, 1.27s total GPU, 1.27s total wall, 1002x
Run:  [47/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 1.263780ms GPU, 1.292831ms CPU, 1.30s total GPU, 1.36s total wall, 1032x 
Pass: Batch: 1.263680ms GPU, 1.30s total GPU, 1.30s total wall, 1032x
Run:  [48/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 1.262278ms GPU, 1.291198ms CPU, 1.15s total GPU, 1.20s total wall, 912x 
Pass: Batch: 1.261467ms GPU, 1.15s total GPU, 1.15s total wall, 912x
Run:  [49/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.312126ms GPU, 1.340951ms CPU, 1.65s total GPU, 1.71s total wall, 1254x 
Pass: Batch: 1.352546ms GPU, 1.70s total GPU, 1.70s total wall, 1254x
Run:  [50/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.310618ms GPU, 1.339234ms CPU, 1.61s total GPU, 1.67s total wall, 1228x 
Pass: Batch: 1.346757ms GPU, 1.65s total GPU, 1.65s total wall, 1228x
Run:  [51/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 1.296417ms GPU, 1.324838ms CPU, 1.56s total GPU, 1.62s total wall, 1204x 
Pass: Batch: 1.332973ms GPU, 1.60s total GPU, 1.61s total wall, 1204x
Run:  [52/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 2.329167ms GPU, 2.358242ms CPU, 2.45s total GPU, 2.51s total wall, 1054x 
Pass: Batch: 2.325949ms GPU, 2.45s total GPU, 2.45s total wall, 1054x
Run:  [53/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 2.329596ms GPU, 2.358695ms CPU, 2.07s total GPU, 2.12s total wall, 888x 
Pass: Batch: 2.326298ms GPU, 2.07s total GPU, 2.07s total wall, 888x
Run:  [54/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 2.328940ms GPU, 2.357944ms CPU, 2.45s total GPU, 2.51s total wall, 1054x 
Pass: Batch: 2.325712ms GPU, 2.45s total GPU, 2.45s total wall, 1054x
Run:  [55/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.329305ms GPU, 0.357147ms CPU, 0.19s total GPU, 0.21s total wall, 568x 
Pass: Batch: 0.336082ms GPU, 0.53s total GPU, 0.53s total wall, 1567x
Run:  [56/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.332638ms GPU, 0.360842ms CPU, 0.27s total GPU, 0.31s total wall, 802x 
Pass: Batch: 0.333461ms GPU, 0.52s total GPU, 0.52s total wall, 1562x
Run:  [57/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.325534ms GPU, 0.353138ms CPU, 0.17s total GPU, 0.20s total wall, 526x 
Pass: Batch: 0.324890ms GPU, 0.52s total GPU, 0.52s total wall, 1610x
Run:  [58/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.338281ms GPU, 1.367170ms CPU, 1.10s total GPU, 1.14s total wall, 820x 
Pass: Batch: 1.336462ms GPU, 1.10s total GPU, 1.10s total wall, 820x
Run:  [59/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.337949ms GPU, 1.366579ms CPU, 1.34s total GPU, 1.39s total wall, 998x 
Pass: Batch: 1.336420ms GPU, 1.33s total GPU, 1.33s total wall, 998x
Run:  [60/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 1.337529ms GPU, 1.366111ms CPU, 1.21s total GPU, 1.26s total wall, 908x 
Pass: Batch: 1.335948ms GPU, 1.21s total GPU, 1.21s total wall, 908x
Run:  [61/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.566620ms GPU, 0.595188ms CPU, 0.41s total GPU, 0.44s total wall, 720x 
Pass: Batch: 0.570716ms GPU, 1.49s total GPU, 1.49s total wall, 2619x
Run:  [62/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.565782ms GPU, 0.594274ms CPU, 0.28s total GPU, 0.30s total wall, 492x 
Pass: Batch: 0.568708ms GPU, 0.52s total GPU, 0.52s total wall, 922x
Run:  [63/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.569523ms GPU, 0.597789ms CPU, 0.50s total GPU, 0.55s total wall, 884x 
Pass: Batch: 0.569246ms GPU, 1.48s total GPU, 1.48s total wall, 2592x
Run:  [64/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 1.350376ms GPU, 1.379144ms CPU, 1.37s total GPU, 1.42s total wall, 1012x 
Pass: Batch: 1.348912ms GPU, 1.37s total GPU, 1.37s total wall, 1012x
Run:  [65/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 1.350362ms GPU, 1.379178ms CPU, 1.21s total GPU, 1.26s total wall, 896x 
Pass: Batch: 1.349196ms GPU, 1.21s total GPU, 1.21s total wall, 896x
Run:  [66/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 1.347975ms GPU, 1.377117ms CPU, 1.27s total GPU, 1.32s total wall, 942x 
Pass: Batch: 1.345443ms GPU, 1.27s total GPU, 1.27s total wall, 942x
Run:  [67/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 2.104091ms GPU, 2.132430ms CPU, 1.23s total GPU, 1.26s total wall, 584x 
Pass: Batch: 2.096788ms GPU, 1.22s total GPU, 1.22s total wall, 584x
Run:  [68/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 2.105075ms GPU, 2.134086ms CPU, 1.58s total GPU, 1.62s total wall, 750x 
Pass: Batch: 2.099100ms GPU, 1.57s total GPU, 1.57s total wall, 750x
Run:  [69/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 2.077573ms GPU, 2.106294ms CPU, 1.49s total GPU, 1.53s total wall, 718x 
Pass: Batch: 2.068425ms GPU, 1.49s total GPU, 1.49s total wall, 718x
Run:  [70/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 2.365163ms GPU, 2.394268ms CPU, 1.32s total GPU, 1.35s total wall, 560x 
Pass: Batch: 2.367395ms GPU, 1.33s total GPU, 1.33s total wall, 560x
Run:  [71/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 2.357496ms GPU, 2.386402ms CPU, 1.16s total GPU, 1.18s total wall, 490x 
Pass: Batch: 2.366979ms GPU, 1.16s total GPU, 1.16s total wall, 490x
Run:  [72/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 2.307476ms GPU, 2.336510ms CPU, 1.43s total GPU, 1.46s total wall, 618x 
Pass: Batch: 2.315401ms GPU, 1.43s total GPU, 1.43s total wall, 618x
Run:  [73/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 3.990663ms GPU, 4.019679ms CPU, 3.34s total GPU, 3.39s total wall, 838x 
Pass: Batch: 3.863830ms GPU, 3.24s total GPU, 3.24s total wall, 838x
Run:  [74/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 3.989372ms GPU, 4.018274ms CPU, 2.55s total GPU, 2.58s total wall, 640x 
Pass: Batch: 3.862492ms GPU, 2.47s total GPU, 2.47s total wall, 640x
Run:  [75/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 4.175081ms GPU, 4.204079ms CPU, 2.49s total GPU, 2.52s total wall, 596x 
Pass: Batch: 4.053424ms GPU, 2.42s total GPU, 2.42s total wall, 596x
Run:  [76/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 3.926834ms GPU, 3.956159ms CPU, 2.21s total GPU, 2.25s total wall, 564x 
Pass: Batch: 3.928016ms GPU, 2.22s total GPU, 2.22s total wall, 564x
Run:  [77/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 3.925607ms GPU, 3.955065ms CPU, 2.64s total GPU, 2.67s total wall, 672x 
Pass: Batch: 3.930603ms GPU, 2.64s total GPU, 2.64s total wall, 672x
Run:  [78/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 4.116393ms GPU, 4.145650ms CPU, 2.43s total GPU, 2.46s total wall, 590x 
Pass: Batch: 4.120987ms GPU, 2.43s total GPU, 2.43s total wall, 590x
Run:  [79/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.845159ms GPU, 1.873588ms CPU, 0.74s total GPU, 0.76s total wall, 400x 
Pass: Batch: 1.797460ms GPU, 0.72s total GPU, 0.72s total wall, 400x
Run:  [80/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.843215ms GPU, 1.872135ms CPU, 0.87s total GPU, 0.89s total wall, 470x 
Pass: Batch: 1.794623ms GPU, 0.84s total GPU, 0.84s total wall, 470x
Run:  [81/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 1.827509ms GPU, 1.856134ms CPU, 0.77s total GPU, 0.79s total wall, 422x 
Pass: Batch: 1.781169ms GPU, 0.75s total GPU, 0.75s total wall, 422x
Run:  [82/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 4.619367ms GPU, 4.648219ms CPU, 4.67s total GPU, 4.73s total wall, 1012x 
Pass: Batch: 4.618690ms GPU, 4.67s total GPU, 4.67s total wall, 1012x
Run:  [83/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 4.618736ms GPU, 4.647710ms CPU, 5.05s total GPU, 5.11s total wall, 1094x 
Pass: Batch: 4.618182ms GPU, 5.05s total GPU, 5.05s total wall, 1094x
Run:  [84/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 4.615816ms GPU, 4.644620ms CPU, 4.78s total GPU, 4.84s total wall, 1036x 
Pass: Batch: 4.615684ms GPU, 4.78s total GPU, 4.78s total wall, 1036x
Run:  [85/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.452180ms GPU, 2.481131ms CPU, 2.00s total GPU, 2.04s total wall, 814x 
Pass: Batch: 2.394094ms GPU, 1.95s total GPU, 1.95s total wall, 814x
Run:  [86/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.451746ms GPU, 2.480587ms CPU, 2.05s total GPU, 2.09s total wall, 836x 
Pass: Batch: 2.392607ms GPU, 2.00s total GPU, 2.00s total wall, 836x
Run:  [87/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 2.449150ms GPU, 2.478017ms CPU, 1.90s total GPU, 1.94s total wall, 776x 
Pass: Batch: 2.390821ms GPU, 1.86s total GPU, 1.86s total wall, 776x
Run:  [88/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 4.642942ms GPU, 4.672136ms CPU, 5.23s total GPU, 5.29s total wall, 1126x 
Pass: Batch: 4.642483ms GPU, 5.23s total GPU, 5.23s total wall, 1126x
Run:  [89/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 4.642643ms GPU, 4.671641ms CPU, 4.54s total GPU, 4.59s total wall, 978x 
Pass: Batch: 4.642182ms GPU, 4.54s total GPU, 4.54s total wall, 978x
Run:  [90/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 4.641891ms GPU, 4.670876ms CPU, 5.15s total GPU, 5.21s total wall, 1110x 
Pass: Batch: 4.642291ms GPU, 5.15s total GPU, 5.15s total wall, 1110x
Run:  [91/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 3.190371ms GPU, 3.219092ms CPU, 4.43s total GPU, 4.51s total wall, 1390x 
Pass: Batch: 3.189690ms GPU, 4.43s total GPU, 4.43s total wall, 1390x
Run:  [92/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 2.483700ms GPU, 2.512757ms CPU, 3.68s total GPU, 3.76s total wall, 1480x 
Pass: Batch: 2.484007ms GPU, 3.68s total GPU, 3.68s total wall, 1480x
Run:  [93/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 6.690473ms GPU, 6.719762ms CPU, 9.38s total GPU, 9.46s total wall, 1402x 
Pass: Batch: 6.691214ms GPU, 9.38s total GPU, 9.38s total wall, 1402x
Run:  [94/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [95/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [96/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [97/214] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.100589ms GPU, 0.127665ms CPU, 0.04s total GPU, 0.05s total wall, 348x 
Pass: Batch: 0.092777ms GPU, 1.47s total GPU, 1.47s total wall, 15885x
Run:  [98/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.100651ms GPU, 0.127549ms CPU, 0.03s total GPU, 0.05s total wall, 318x 
Pass: Batch: 0.092876ms GPU, 1.48s total GPU, 1.48s total wall, 15963x
Run:  [99/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.100624ms GPU, 0.127540ms CPU, 0.04s total GPU, 0.06s total wall, 386x 
Pass: Batch: 0.092835ms GPU, 1.47s total GPU, 1.47s total wall, 15855x
Run:  [100/214] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [101/214] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [102/214] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [103/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.108169ms GPU, 0.139110ms CPU, 0.05s total GPU, 0.07s total wall, 432x 
Pass: Batch: 0.099500ms GPU, 1.45s total GPU, 1.45s total wall, 14574x
Run:  [104/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.102315ms GPU, 0.129355ms CPU, 0.05s total GPU, 0.07s total wall, 484x 
Pass: Batch: 0.094429ms GPU, 1.47s total GPU, 1.47s total wall, 15549x
Run:  [105/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.186593ms GPU, 0.217566ms CPU, 0.09s total GPU, 0.11s total wall, 458x 
Pass: Batch: 0.182110ms GPU, 0.50s total GPU, 0.50s total wall, 2761x
Run:  [106/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.616290ms GPU, 0.644266ms CPU, 0.61s total GPU, 0.66s total wall, 982x 
Pass: Batch: 0.613412ms GPU, 0.60s total GPU, 0.60s total wall, 982x
Run:  [107/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.271911ms GPU, 0.305153ms CPU, 0.16s total GPU, 0.19s total wall, 576x 
Pass: Batch: 0.271535ms GPU, 0.51s total GPU, 0.51s total wall, 1881x
Run:  [108/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 1.637197ms GPU, 1.665782ms CPU, 1.64s total GPU, 1.69s total wall, 1002x 
Pass: Batch: 1.635681ms GPU, 1.64s total GPU, 1.64s total wall, 1002x
Run:  [109/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.355917ms GPU, 0.386972ms CPU, 0.19s total GPU, 0.22s total wall, 532x 
Pass: Batch: 0.355611ms GPU, 0.51s total GPU, 0.51s total wall, 1443x
Run:  [110/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 1.926376ms GPU, 1.955557ms CPU, 1.73s total GPU, 1.78s total wall, 900x 
Pass: Batch: 1.925062ms GPU, 1.73s total GPU, 1.73s total wall, 900x
Run:  [111/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.662010ms GPU, 0.693108ms CPU, 0.39s total GPU, 0.43s total wall, 592x 
Pass: Batch: 0.660892ms GPU, 0.52s total GPU, 0.52s total wall, 780x
Run:  [112/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 1.959169ms GPU, 1.987438ms CPU, 0.69s total GPU, 0.71s total wall, 354x 
Pass: Batch: 1.958854ms GPU, 0.69s total GPU, 0.69s total wall, 354x
Run:  [113/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 1.126838ms GPU, 1.158862ms CPU, 0.64s total GPU, 0.67s total wall, 564x 
Pass: Batch: 1.124953ms GPU, 0.63s total GPU, 0.63s total wall, 564x
Run:  [114/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 1.960039ms GPU, 1.988460ms CPU, 0.92s total GPU, 0.95s total wall, 470x 
Pass: Batch: 1.960227ms GPU, 0.92s total GPU, 0.92s total wall, 470x
Run:  [115/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 2.061005ms GPU, 2.093304ms CPU, 1.08s total GPU, 1.11s total wall, 526x 
Pass: Batch: 2.057261ms GPU, 1.08s total GPU, 1.08s total wall, 526x
Run:  [116/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 1.958966ms GPU, 1.987081ms CPU, 0.72s total GPU, 0.74s total wall, 366x 
Pass: Batch: 1.955941ms GPU, 0.72s total GPU, 0.72s total wall, 366x
Run:  [117/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.107577ms GPU, 0.137641ms CPU, 0.05s total GPU, 0.07s total wall, 432x 
Pass: Batch: 0.099641ms GPU, 1.46s total GPU, 1.46s total wall, 14679x
Run:  [118/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.099115ms GPU, 0.126032ms CPU, 0.04s total GPU, 0.06s total wall, 392x 
Pass: Batch: 0.089637ms GPU, 1.46s total GPU, 1.46s total wall, 16332x
Run:  [119/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.202279ms GPU, 0.233051ms CPU, 0.08s total GPU, 0.11s total wall, 412x 
Pass: Batch: 0.198299ms GPU, 0.51s total GPU, 0.51s total wall, 2560x
Run:  [120/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.775648ms GPU, 0.803905ms CPU, 0.97s total GPU, 1.04s total wall, 1250x 
Pass: Batch: 0.780094ms GPU, 0.98s total GPU, 0.98s total wall, 1250x
Run:  [121/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.253668ms GPU, 0.285096ms CPU, 0.16s total GPU, 0.19s total wall, 612x 
Pass: Batch: 0.258313ms GPU, 0.52s total GPU, 0.52s total wall, 2007x
Run:  [122/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 1.860713ms GPU, 1.889738ms CPU, 2.41s total GPU, 2.48s total wall, 1294x 
Pass: Batch: 1.865601ms GPU, 2.41s total GPU, 2.41s total wall, 1294x
Run:  [123/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.362579ms GPU, 0.394030ms CPU, 0.24s total GPU, 0.28s total wall, 660x 
Pass: Batch: 0.369131ms GPU, 0.52s total GPU, 0.52s total wall, 1411x
Run:  [124/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 2.161130ms GPU, 2.190711ms CPU, 2.26s total GPU, 2.32s total wall, 1048x 
Pass: Batch: 2.169718ms GPU, 2.27s total GPU, 2.27s total wall, 1048x
Run:  [125/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.736279ms GPU, 0.769271ms CPU, 0.72s total GPU, 0.78s total wall, 976x 
Pass: Batch: 0.743573ms GPU, 1.48s total GPU, 1.48s total wall, 1986x
Run:  [126/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 2.545207ms GPU, 2.574636ms CPU, 2.97s total GPU, 3.04s total wall, 1166x 
Pass: Batch: 2.544661ms GPU, 2.97s total GPU, 2.97s total wall, 1166x
Run:  [127/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 1.377903ms GPU, 1.410421ms CPU, 1.22s total GPU, 1.28s total wall, 888x 
Pass: Batch: 1.387290ms GPU, 1.23s total GPU, 1.23s total wall, 888x
Run:  [128/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 2.747221ms GPU, 2.776815ms CPU, 3.23s total GPU, 3.29s total wall, 1174x 
Pass: Batch: 2.746523ms GPU, 3.22s total GPU, 3.22s total wall, 1174x
Run:  [129/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 2.572195ms GPU, 2.605050ms CPU, 2.56s total GPU, 2.62s total wall, 996x 
Pass: Batch: 2.590590ms GPU, 2.58s total GPU, 2.58s total wall, 996x
Run:  [130/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 2.382767ms GPU, 2.412539ms CPU, 1.50s total GPU, 1.54s total wall, 630x 
Pass: Batch: 2.391875ms GPU, 1.51s total GPU, 1.51s total wall, 630x
Run:  [131/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_native]
Pass: Cold: 0.108184ms GPU, 0.138945ms CPU, 0.06s total GPU, 0.09s total wall, 584x 
Pass: Batch: 0.099710ms GPU, 1.46s total GPU, 1.46s total wall, 14676x
Run:  [132/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_native]
Pass: Cold: 0.099342ms GPU, 0.126322ms CPU, 0.04s total GPU, 0.07s total wall, 448x 
Pass: Batch: 0.092311ms GPU, 1.46s total GPU, 1.46s total wall, 15798x
Run:  [133/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_native]
Pass: Cold: 0.201307ms GPU, 0.231784ms CPU, 0.10s total GPU, 0.12s total wall, 476x 
Pass: Batch: 0.197778ms GPU, 0.51s total GPU, 0.51s total wall, 2554x
Run:  [134/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_native]
Pass: Cold: 0.740263ms GPU, 0.768624ms CPU, 0.76s total GPU, 0.82s total wall, 1030x 
Pass: Batch: 0.743860ms GPU, 0.77s total GPU, 0.77s total wall, 1030x
Run:  [135/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_native]
Pass: Cold: 0.251675ms GPU, 0.283715ms CPU, 0.15s total GPU, 0.19s total wall, 602x 
Pass: Batch: 0.257693ms GPU, 0.52s total GPU, 0.52s total wall, 2019x
Run:  [136/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_native]
Pass: Cold: 1.792294ms GPU, 1.821703ms CPU, 2.00s total GPU, 2.07s total wall, 1118x 
Pass: Batch: 1.795080ms GPU, 2.01s total GPU, 2.01s total wall, 1118x
Run:  [137/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_native]
Pass: Cold: 0.363645ms GPU, 0.395192ms CPU, 0.28s total GPU, 0.33s total wall, 782x 
Pass: Batch: 0.368539ms GPU, 0.52s total GPU, 0.52s total wall, 1415x
Run:  [138/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_native]
Pass: Cold: 2.376879ms GPU, 2.405884ms CPU, 3.12s total GPU, 3.20s total wall, 1314x 
Pass: Batch: 2.377785ms GPU, 3.12s total GPU, 3.12s total wall, 1314x
Run:  [139/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_native]
Pass: Cold: 0.731923ms GPU, 0.764276ms CPU, 0.53s total GPU, 0.58s total wall, 728x 
Pass: Batch: 0.738825ms GPU, 0.54s total GPU, 0.54s total wall, 728x
Run:  [140/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_native]
Pass: Cold: 3.256030ms GPU, 3.285322ms CPU, 3.85s total GPU, 3.92s total wall, 1182x 
Pass: Batch: 3.257921ms GPU, 3.85s total GPU, 3.85s total wall, 1182x
Run:  [141/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_native]
Pass: Cold: 1.376910ms GPU, 1.409763ms CPU, 1.33s total GPU, 1.39s total wall, 968x 
Pass: Batch: 1.385144ms GPU, 1.34s total GPU, 1.34s total wall, 968x
Run:  [142/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_native]
Pass: Cold: 3.527492ms GPU, 3.556984ms CPU, 4.15s total GPU, 4.22s total wall, 1176x 
Pass: Batch: 3.528893ms GPU, 4.15s total GPU, 4.15s total wall, 1176x
Run:  [143/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_native]
Pass: Cold: 2.539884ms GPU, 2.573289ms CPU, 1.93s total GPU, 1.98s total wall, 760x 
Pass: Batch: 2.557721ms GPU, 1.94s total GPU, 1.94s total wall, 760x
Run:  [144/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_native]
Pass: Cold: 2.529801ms GPU, 2.559698ms CPU, 2.42s total GPU, 2.48s total wall, 958x 
Pass: Batch: 2.526329ms GPU, 2.42s total GPU, 2.42s total wall, 958x
Run:  [145/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.108096ms GPU, 0.138920ms CPU, 0.05s total GPU, 0.08s total wall, 492x 
Pass: Batch: 0.099667ms GPU, 1.46s total GPU, 1.46s total wall, 14649x
Run:  [146/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.100242ms GPU, 0.127222ms CPU, 0.03s total GPU, 0.05s total wall, 338x 
Pass: Batch: 0.093385ms GPU, 1.48s total GPU, 1.48s total wall, 15804x
Run:  [147/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.284636ms GPU, 0.315477ms CPU, 0.13s total GPU, 0.15s total wall, 446x 
Pass: Batch: 0.279341ms GPU, 0.51s total GPU, 0.51s total wall, 1820x
Run:  [148/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.976101ms GPU, 1.004833ms CPU, 1.05s total GPU, 1.11s total wall, 1074x 
Pass: Batch: 0.972589ms GPU, 1.04s total GPU, 1.04s total wall, 1074x
Run:  [149/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.413748ms GPU, 0.445264ms CPU, 0.23s total GPU, 0.27s total wall, 566x 
Pass: Batch: 0.413720ms GPU, 0.52s total GPU, 0.52s total wall, 1245x
Run:  [150/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 2.343219ms GPU, 2.372202ms CPU, 2.81s total GPU, 2.88s total wall, 1200x 
Pass: Batch: 2.352501ms GPU, 2.82s total GPU, 2.82s total wall, 1200x
Run:  [151/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.504712ms GPU, 0.536812ms CPU, 0.25s total GPU, 0.28s total wall, 490x 
Pass: Batch: 0.515156ms GPU, 0.53s total GPU, 0.53s total wall, 1021x
Run:  [152/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 2.925711ms GPU, 2.954703ms CPU, 2.81s total GPU, 2.86s total wall, 960x 
Pass: Batch: 2.934454ms GPU, 2.82s total GPU, 2.82s total wall, 960x
Run:  [153/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 1.064634ms GPU, 1.096302ms CPU, 0.55s total GPU, 0.58s total wall, 516x 
Pass: Batch: 1.071206ms GPU, 0.55s total GPU, 0.55s total wall, 516x
Run:  [154/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 3.347222ms GPU, 3.376803ms CPU, 2.80s total GPU, 2.85s total wall, 836x 
Pass: Batch: 3.354415ms GPU, 2.80s total GPU, 2.80s total wall, 836x
Run:  [155/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 2.054185ms GPU, 2.086674ms CPU, 1.38s total GPU, 1.42s total wall, 670x 
Pass: Batch: 2.062869ms GPU, 1.38s total GPU, 1.38s total wall, 670x
Run:  [156/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 3.535899ms GPU, 3.565111ms CPU, 1.92s total GPU, 1.95s total wall, 542x 
Pass: Batch: 3.545757ms GPU, 1.92s total GPU, 1.92s total wall, 542x
Run:  [157/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 3.886406ms GPU, 3.919158ms CPU, 3.96s total GPU, 4.02s total wall, 1020x 
Pass: Batch: 3.893570ms GPU, 3.97s total GPU, 3.97s total wall, 1020x
Run:  [158/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 3.610138ms GPU, 3.639325ms CPU, 2.90s total GPU, 2.95s total wall, 804x 
Pass: Batch: 3.620271ms GPU, 2.91s total GPU, 2.91s total wall, 804x
Run:  [159/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.107952ms GPU, 0.138232ms CPU, 0.05s total GPU, 0.07s total wall, 438x 
Pass: Batch: 0.099858ms GPU, 1.46s total GPU, 1.46s total wall, 14571x
Run:  [160/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat_Inline]
Pass: Cold: 0.094438ms GPU, 0.122124ms CPU, 0.03s total GPU, 0.05s total wall, 342x 
Pass: Batch: 0.086313ms GPU, 1.46s total GPU, 1.46s total wall, 16950x
Run:  [161/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 0.264238ms GPU, 0.296086ms CPU, 0.14s total GPU, 0.17s total wall, 522x 
Pass: Batch: 0.259094ms GPU, 0.51s total GPU, 0.51s total wall, 1957x
Run:  [162/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat_Inline]
Pass: Cold: 1.192400ms GPU, 1.220948ms CPU, 1.27s total GPU, 1.32s total wall, 1062x 
Pass: Batch: 1.187260ms GPU, 1.26s total GPU, 1.26s total wall, 1062x
Run:  [163/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 0.369553ms GPU, 0.401009ms CPU, 0.17s total GPU, 0.20s total wall, 472x 
Pass: Batch: 0.368810ms GPU, 0.51s total GPU, 0.51s total wall, 1382x
Run:  [164/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat_Inline]
Pass: Cold: 2.805569ms GPU, 2.834546ms CPU, 2.92s total GPU, 2.98s total wall, 1042x 
Pass: Batch: 2.803274ms GPU, 2.92s total GPU, 2.92s total wall, 1042x
Run:  [165/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 0.514961ms GPU, 0.546035ms CPU, 0.29s total GPU, 0.32s total wall, 560x 
Pass: Batch: 0.519452ms GPU, 0.52s total GPU, 0.52s total wall, 1007x
Run:  [166/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat_Inline]
Pass: Cold: 3.254481ms GPU, 3.283322ms CPU, 3.07s total GPU, 3.12s total wall, 942x 
Pass: Batch: 3.250116ms GPU, 3.06s total GPU, 3.06s total wall, 942x
Run:  [167/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 1.103620ms GPU, 1.135701ms CPU, 0.66s total GPU, 0.70s total wall, 600x 
Pass: Batch: 1.110841ms GPU, 0.67s total GPU, 0.67s total wall, 600x
Run:  [168/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat_Inline]
Pass: Cold: 3.541583ms GPU, 3.570522ms CPU, 3.02s total GPU, 3.07s total wall, 852x 
Pass: Batch: 3.543452ms GPU, 3.02s total GPU, 3.02s total wall, 852x
Run:  [169/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 2.135162ms GPU, 2.167794ms CPU, 2.22s total GPU, 2.29s total wall, 1042x 
Pass: Batch: 2.140566ms GPU, 2.23s total GPU, 2.23s total wall, 1042x
Run:  [170/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat_Inline]
Pass: Cold: 3.690777ms GPU, 3.719853ms CPU, 3.72s total GPU, 3.78s total wall, 1008x 
Pass: Batch: 3.697087ms GPU, 3.73s total GPU, 3.73s total wall, 1008x
Run:  [171/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 4.074045ms GPU, 4.106734ms CPU, 5.52s total GPU, 5.59s total wall, 1354x 
Pass: Batch: 4.081793ms GPU, 5.53s total GPU, 5.53s total wall, 1354x
Run:  [172/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat_Inline]
Pass: Cold: 3.795371ms GPU, 3.824947ms CPU, 2.45s total GPU, 2.49s total wall, 646x 
Pass: Batch: 3.800667ms GPU, 2.46s total GPU, 2.46s total wall, 646x
Run:  [173/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.107760ms GPU, 0.138412ms CPU, 0.05s total GPU, 0.07s total wall, 464x 
Pass: Batch: 0.099721ms GPU, 1.44s total GPU, 1.44s total wall, 14478x
Run:  [174/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.098804ms GPU, 0.125645ms CPU, 0.04s total GPU, 0.05s total wall, 372x 
Pass: Batch: 0.089611ms GPU, 1.47s total GPU, 1.47s total wall, 16425x
Run:  [175/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.270820ms GPU, 0.301730ms CPU, 0.10s total GPU, 0.13s total wall, 386x 
Pass: Batch: 0.265099ms GPU, 0.51s total GPU, 0.51s total wall, 1918x
Run:  [176/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 1.362567ms GPU, 1.391344ms CPU, 1.49s total GPU, 1.54s total wall, 1090x 
Pass: Batch: 1.359307ms GPU, 1.48s total GPU, 1.48s total wall, 1090x
Run:  [177/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.351486ms GPU, 0.382772ms CPU, 0.19s total GPU, 0.22s total wall, 532x 
Pass: Batch: 0.355179ms GPU, 0.52s total GPU, 0.52s total wall, 1455x
Run:  [178/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 3.234487ms GPU, 3.263614ms CPU, 3.40s total GPU, 3.45s total wall, 1050x 
Pass: Batch: 3.227128ms GPU, 3.39s total GPU, 3.39s total wall, 1050x
Run:  [179/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.510309ms GPU, 0.541838ms CPU, 0.24s total GPU, 0.27s total wall, 474x 
Pass: Batch: 0.519225ms GPU, 0.52s total GPU, 0.52s total wall, 1010x
Run:  [180/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 3.682766ms GPU, 3.711908ms CPU, 3.79s total GPU, 3.85s total wall, 1030x 
Pass: Batch: 3.685911ms GPU, 3.80s total GPU, 3.80s total wall, 1030x
Run:  [181/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 1.138126ms GPU, 1.170487ms CPU, 0.64s total GPU, 0.67s total wall, 560x 
Pass: Batch: 1.146846ms GPU, 0.64s total GPU, 0.64s total wall, 560x
Run:  [182/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 3.828986ms GPU, 3.858372ms CPU, 1.80s total GPU, 1.83s total wall, 470x 
Pass: Batch: 3.834441ms GPU, 1.80s total GPU, 1.80s total wall, 470x
Run:  [183/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 2.185201ms GPU, 2.217843ms CPU, 1.47s total GPU, 1.51s total wall, 672x 
Pass: Batch: 2.191017ms GPU, 1.47s total GPU, 1.47s total wall, 672x
Run:  [184/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 3.932640ms GPU, 3.961516ms CPU, 2.67s total GPU, 2.71s total wall, 680x 
Pass: Batch: 3.934652ms GPU, 2.68s total GPU, 2.68s total wall, 680x
Run:  [185/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 4.130531ms GPU, 4.163299ms CPU, 3.44s total GPU, 3.49s total wall, 834x 
Pass: Batch: 4.135986ms GPU, 3.45s total GPU, 3.45s total wall, 834x
Run:  [186/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 3.971572ms GPU, 4.000716ms CPU, 2.22s total GPU, 2.25s total wall, 560x 
Pass: Batch: 3.974990ms GPU, 2.23s total GPU, 2.23s total wall, 560x
Run:  [187/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.107633ms GPU, 0.138218ms CPU, 0.05s total GPU, 0.08s total wall, 506x 
Pass: Batch: 0.099659ms GPU, 1.45s total GPU, 1.45s total wall, 14541x
Run:  [188/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.102322ms GPU, 0.129264ms CPU, 0.04s total GPU, 0.06s total wall, 426x 
Pass: Batch: 0.094440ms GPU, 1.47s total GPU, 1.47s total wall, 15543x
Run:  [189/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.133194ms GPU, 0.163535ms CPU, 0.07s total GPU, 0.10s total wall, 542x 
Pass: Batch: 0.131151ms GPU, 1.49s total GPU, 1.49s total wall, 11355x
Run:  [190/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.274197ms GPU, 0.301979ms CPU, 0.19s total GPU, 0.22s total wall, 680x 
Pass: Batch: 0.271540ms GPU, 0.53s total GPU, 0.53s total wall, 1946x
Run:  [191/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.193735ms GPU, 0.224588ms CPU, 0.13s total GPU, 0.17s total wall, 688x 
Pass: Batch: 0.192943ms GPU, 0.51s total GPU, 0.51s total wall, 2625x
Run:  [192/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.902063ms GPU, 0.930750ms CPU, 0.95s total GPU, 1.00s total wall, 1048x 
Pass: Batch: 0.899840ms GPU, 0.94s total GPU, 0.94s total wall, 1048x
Run:  [193/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.349757ms GPU, 0.381232ms CPU, 0.25s total GPU, 0.29s total wall, 714x 
Pass: Batch: 0.348082ms GPU, 0.51s total GPU, 0.51s total wall, 1473x
Run:  [194/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 1.348546ms GPU, 1.377072ms CPU, 1.48s total GPU, 1.54s total wall, 1098x 
Pass: Batch: 1.346309ms GPU, 1.48s total GPU, 1.48s total wall, 1098x
Run:  [195/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.678974ms GPU, 0.710524ms CPU, 0.60s total GPU, 0.65s total wall, 886x 
Pass: Batch: 0.678703ms GPU, 0.60s total GPU, 0.60s total wall, 886x
Run:  [196/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 2.054133ms GPU, 2.083100ms CPU, 2.43s total GPU, 2.50s total wall, 1184x 
Pass: Batch: 2.052308ms GPU, 2.43s total GPU, 2.43s total wall, 1184x
Run:  [197/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 1.204482ms GPU, 1.236467ms CPU, 1.22s total GPU, 1.28s total wall, 1014x 
Pass: Batch: 1.203569ms GPU, 1.22s total GPU, 1.22s total wall, 1014x
Run:  [198/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 2.515647ms GPU, 2.544307ms CPU, 3.45s total GPU, 3.52s total wall, 1370x 
Pass: Batch: 2.514997ms GPU, 3.45s total GPU, 3.45s total wall, 1370x
Run:  [199/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 2.266266ms GPU, 2.298749ms CPU, 3.01s total GPU, 3.08s total wall, 1326x 
Pass: Batch: 2.266223ms GPU, 3.01s total GPU, 3.01s total wall, 1326x
Run:  [200/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 2.476614ms GPU, 2.505215ms CPU, 3.10s total GPU, 3.17s total wall, 1250x 
Pass: Batch: 2.476720ms GPU, 3.10s total GPU, 3.10s total wall, 1250x
Run:  [201/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.107736ms GPU, 0.138005ms CPU, 0.05s total GPU, 0.07s total wall, 452x 
Pass: Batch: 0.099541ms GPU, 1.45s total GPU, 1.45s total wall, 14598x
Run:  [202/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.102380ms GPU, 0.129242ms CPU, 0.04s total GPU, 0.05s total wall, 368x 
Pass: Batch: 0.094459ms GPU, 1.47s total GPU, 1.47s total wall, 15579x
Run:  [203/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.109711ms GPU, 0.140373ms CPU, 0.05s total GPU, 0.07s total wall, 434x 
Pass: Batch: 0.103959ms GPU, 1.46s total GPU, 1.46s total wall, 14079x
Run:  [204/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.102422ms GPU, 0.129406ms CPU, 0.04s total GPU, 0.06s total wall, 432x 
Pass: Batch: 0.094542ms GPU, 1.48s total GPU, 1.48s total wall, 15642x
Run:  [205/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.119839ms GPU, 0.150038ms CPU, 0.06s total GPU, 0.08s total wall, 464x 
Pass: Batch: 0.115298ms GPU, 1.48s total GPU, 1.48s total wall, 12867x
Run:  [206/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.102213ms GPU, 0.129310ms CPU, 0.04s total GPU, 0.06s total wall, 416x 
Pass: Batch: 0.094419ms GPU, 1.48s total GPU, 1.48s total wall, 15639x
Run:  [207/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.130001ms GPU, 0.160588ms CPU, 0.07s total GPU, 0.10s total wall, 530x 
Pass: Batch: 0.125288ms GPU, 1.40s total GPU, 1.40s total wall, 11175x
Run:  [208/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.102129ms GPU, 0.128939ms CPU, 0.05s total GPU, 0.07s total wall, 496x 
Pass: Batch: 0.094372ms GPU, 1.47s total GPU, 1.47s total wall, 15582x
Run:  [209/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.150975ms GPU, 0.181485ms CPU, 0.07s total GPU, 0.10s total wall, 476x 
Pass: Batch: 0.145120ms GPU, 1.46s total GPU, 1.46s total wall, 10080x
Run:  [210/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.102119ms GPU, 0.128980ms CPU, 0.04s total GPU, 0.06s total wall, 380x 
Pass: Batch: 0.094410ms GPU, 1.47s total GPU, 1.47s total wall, 15555x
Run:  [211/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.176411ms GPU, 0.207110ms CPU, 0.11s total GPU, 0.15s total wall, 638x 
Pass: Batch: 0.169307ms GPU, 0.50s total GPU, 0.50s total wall, 2964x
Run:  [212/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.102126ms GPU, 0.129194ms CPU, 0.04s total GPU, 0.05s total wall, 368x 
Pass: Batch: 0.094452ms GPU, 1.47s total GPU, 1.47s total wall, 15594x
Run:  [213/214] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.209998ms GPU, 0.240328ms CPU, 0.11s total GPU, 0.13s total wall, 514x 
Pass: Batch: 0.201144ms GPU, 0.51s total GPU, 0.51s total wall, 2515x
Run:  [214/214] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.102128ms GPU, 0.129211ms CPU, 0.04s total GPU, 0.06s total wall, 426x 
Pass: Batch: 0.094453ms GPU, 1.48s total GPU, 1.48s total wall, 15708x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA A40

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |           Native_FP64 |   1048576 |    388x |   1.919 ms | 0.61% |   1.891 ms | 0.26% | 554.537M |    388x |   1.888 ms |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |    352x |   1.919 ms | 0.33% |   1.891 ms | 0.31% | 554.530M |    352x |   1.888 ms |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |    532x |   1.919 ms | 0.59% |   1.891 ms | 0.58% | 554.382M |    532x |   1.888 ms |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    372x |   1.943 ms | 0.24% |   1.915 ms | 0.22% | 547.543M |    372x |   1.912 ms |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    424x |   1.943 ms | 0.31% |   1.915 ms | 0.28% | 547.534M |    424x |   1.912 ms |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    368x |   1.943 ms | 0.14% |   1.915 ms | 0.10% | 547.585M |    368x |   1.912 ms |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |   1224x |   2.203 ms | 0.96% |   2.174 ms | 0.92% | 482.279M |   1224x |   2.142 ms |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    776x |   2.207 ms | 0.67% |   2.179 ms | 0.58% | 481.267M |    776x |   2.128 ms |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    740x |   2.195 ms | 0.68% |   2.166 ms | 0.59% | 484.102M |    740x |   2.124 ms |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    794x |   2.421 ms | 1.25% |   2.392 ms | 1.23% | 438.450M |    794x |   2.399 ms |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    882x |   2.411 ms | 0.79% |   2.381 ms | 0.79% | 440.327M |    882x |   2.391 ms |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    688x |   2.389 ms | 0.78% |   2.359 ms | 0.78% | 444.486M |    688x |   2.368 ms |           0 |    PASS |
|            Random | inline |          uFP64_native |   1048576 |   1248x |   2.101 ms | 1.40% |   2.072 ms | 1.41% | 505.975M |   1248x |   2.133 ms |           0 |    PASS |
|     NearCollinear | inline |          uFP64_native |   1048576 |   1210x |   2.099 ms | 0.96% |   2.070 ms | 0.91% | 506.636M |   1210x |   2.126 ms |           0 |    PASS |
| WideNearCollinear | inline |          uFP64_native |   1048576 |   1060x |   2.106 ms | 1.06% |   2.077 ms | 1.03% | 504.920M |   1060x |   2.142 ms |           0 |    PASS |
|            Random |   call |          uFP64_native |   1048576 |   1084x |   2.392 ms | 0.66% |   2.362 ms | 0.62% | 443.852M |   1084x |   2.353 ms |           0 |    PASS |
|     NearCollinear |   call |          uFP64_native |   1048576 |   1128x |   2.387 ms | 0.72% |   2.357 ms | 0.70% | 444.836M |   1128x |   2.351 ms |           0 |    PASS |
| WideNearCollinear |   call |          uFP64_native |   1048576 |    796x |   2.380 ms | 0.71% |   2.351 ms | 0.72% | 446.024M |    796x |   2.351 ms |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |   1084x |   1.688 ms | 1.66% |   1.660 ms | 1.65% | 631.655M |   1084x |   1.550 ms |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    934x |   1.672 ms | 0.96% |   1.644 ms | 0.97% | 637.898M |    934x |   1.539 ms |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    818x |   1.655 ms | 1.04% |   1.627 ms | 0.92% | 644.657M |    818x |   1.525 ms |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |   1074x |   1.606 ms | 0.57% |   1.577 ms | 0.56% | 664.931M |   1074x |   1.572 ms |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |   1048x |   1.611 ms | 0.56% |   1.582 ms | 0.55% | 662.870M |   1048x |   1.576 ms |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    950x |   1.619 ms | 0.73% |   1.589 ms | 0.72% | 659.759M |    950x |   1.584 ms |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    806x |   3.816 ms | 0.98% |   3.787 ms | 0.98% | 276.902M |    806x |   3.787 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    706x |   3.393 ms | 0.50% |   3.365 ms | 0.50% | 311.657M |    706x |   3.368 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    708x |   2.680 ms | 0.51% |   2.651 ms | 0.50% | 395.551M |    708x |   2.653 ms |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    624x |   3.979 ms | 0.86% |   3.950 ms | 0.87% | 265.475M |    624x |   3.956 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    632x |   3.556 ms | 0.68% |   3.527 ms | 0.67% | 297.292M |    632x |   3.535 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    484x |   2.819 ms | 0.58% |   2.790 ms | 0.48% | 375.895M |    484x |   2.795 ms |           0 |    PASS |
|            Random | inline |      SoftFloat_Inline |   1048576 |    662x |   7.145 ms | 0.43% |   7.116 ms | 0.42% | 147.354M |    662x |   6.829 ms |           0 |    PASS |
|     NearCollinear | inline |      SoftFloat_Inline |   1048576 |    588x |   6.831 ms | 0.10% |   6.802 ms | 0.10% | 154.159M |    588x |   6.518 ms |           0 |    PASS |
| WideNearCollinear | inline |      SoftFloat_Inline |   1048576 |    750x |   6.271 ms | 0.11% |   6.242 ms | 0.11% | 167.980M |    750x |   6.006 ms |           0 |    PASS |
|            Random |   call |      SoftFloat_Inline |   1048576 |   1006x |   3.785 ms | 1.22% |   3.756 ms | 1.20% | 279.184M |   1006x |   3.774 ms |           0 |    PASS |
|     NearCollinear |   call |      SoftFloat_Inline |   1048576 |    946x |   3.366 ms | 0.58% |   3.337 ms | 0.58% | 314.253M |    946x |   3.352 ms |           0 |    PASS |
| WideNearCollinear |   call |      SoftFloat_Inline |   1048576 |    748x |   2.587 ms | 0.50% |   2.558 ms | 0.48% | 409.953M |    748x |   2.568 ms |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    722x |   2.257 ms | 0.54% |   2.229 ms | 0.51% | 470.426M |    722x |   2.238 ms |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    828x |   2.250 ms | 0.57% |   2.221 ms | 0.46% | 472.112M |    828x |   2.228 ms |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    868x |   2.292 ms | 1.37% |   2.263 ms | 1.30% | 463.359M |    868x |   2.258 ms |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    750x |   2.529 ms | 1.13% |   2.500 ms | 1.13% | 419.485M |    750x |   2.507 ms |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    656x |   2.510 ms | 0.82% |   2.481 ms | 0.81% | 422.641M |    656x |   2.502 ms |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    500x |   2.528 ms | 0.93% |   2.498 ms | 0.88% | 419.708M |    500x |   2.513 ms |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |    450x | 589.491 us | 1.14% | 561.088 us | 1.07% |   1.869G |    930x | 564.117 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    430x | 585.188 us | 1.69% | 556.548 us | 0.57% |   1.884G |    938x | 561.600 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |    386x | 571.954 us | 1.23% | 544.066 us | 1.18% |   1.927G |    966x | 542.801 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |   1002x |   1.293 ms | 0.97% |   1.264 ms | 0.74% | 829.401M |   1002x |   1.264 ms |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |   1032x |   1.293 ms | 0.81% |   1.264 ms | 0.65% | 829.714M |   1032x |   1.264 ms |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    912x |   1.291 ms | 1.09% |   1.262 ms | 0.96% | 830.701M |    912x |   1.261 ms |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |   1254x |   1.341 ms | 1.18% |   1.312 ms | 1.10% | 799.143M |   1254x |   1.353 ms |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |   1228x |   1.339 ms | 1.06% |   1.311 ms | 1.04% | 800.063M |   1228x |   1.347 ms |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |   1204x |   1.325 ms | 1.13% |   1.296 ms | 1.12% | 808.826M |   1204x |   1.333 ms |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |   1054x |   2.358 ms | 0.37% |   2.329 ms | 0.36% | 450.194M |   1054x |   2.326 ms |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    888x |   2.359 ms | 0.54% |   2.330 ms | 0.45% | 450.111M |    888x |   2.326 ms |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |   1054x |   2.358 ms | 0.44% |   2.329 ms | 0.33% | 450.237M |   1054x |   2.326 ms |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    568x | 357.147 us | 2.65% | 329.305 us | 1.38% |   3.184G |   1567x | 336.082 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    802x | 360.842 us | 1.76% | 332.638 us | 1.72% |   3.152G |   1562x | 333.461 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    526x | 353.138 us | 1.70% | 325.534 us | 1.64% |   3.221G |   1610x | 324.890 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    820x |   1.367 ms | 0.95% |   1.338 ms | 0.59% | 783.524M |    820x |   1.336 ms |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    998x |   1.367 ms | 0.85% |   1.338 ms | 0.69% | 783.719M |    998x |   1.336 ms |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    908x |   1.366 ms | 0.73% |   1.338 ms | 0.71% | 783.965M |    908x |   1.336 ms |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    720x | 595.188 us | 2.30% | 566.620 us | 1.96% |   1.851G |   2619x | 570.716 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    492x | 594.274 us | 1.21% | 565.782 us | 1.14% |   1.853G |    922x | 568.708 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    884x | 597.789 us | 1.43% | 569.523 us | 1.44% |   1.841G |   2592x | 569.246 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |   1012x |   1.379 ms | 0.48% |   1.350 ms | 0.45% | 776.507M |   1012x |   1.349 ms |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    896x |   1.379 ms | 0.59% |   1.350 ms | 0.58% | 776.515M |    896x |   1.349 ms |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    942x |   1.377 ms | 1.16% |   1.348 ms | 0.88% | 777.890M |    942x |   1.345 ms |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    584x |   2.132 ms | 0.52% |   2.104 ms | 0.51% | 498.351M |    584x |   2.097 ms |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    750x |   2.134 ms | 0.78% |   2.105 ms | 0.71% | 498.118M |    750x |   2.099 ms |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    718x |   2.106 ms | 0.66% |   2.078 ms | 0.54% | 504.712M |    718x |   2.068 ms |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    560x |   2.394 ms | 1.21% |   2.365 ms | 1.17% | 443.342M |    560x |   2.367 ms |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    490x |   2.386 ms | 0.85% |   2.357 ms | 0.85% | 444.784M |    490x |   2.367 ms |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    618x |   2.337 ms | 0.76% |   2.307 ms | 0.74% | 454.426M |    618x |   2.315 ms |         442 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    838x |   4.020 ms | 0.52% |   3.991 ms | 0.51% | 262.757M |    838x |   3.864 ms |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    640x |   4.018 ms | 0.35% |   3.989 ms | 0.28% | 262.842M |    640x |   3.862 ms |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    596x |   4.204 ms | 0.33% |   4.175 ms | 0.27% | 251.151M |    596x |   4.053 ms |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    564x |   3.956 ms | 0.94% |   3.927 ms | 0.90% | 267.028M |    564x |   3.928 ms |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    672x |   3.955 ms | 0.67% |   3.926 ms | 0.64% | 267.112M |    672x |   3.931 ms |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    590x |   4.146 ms | 0.52% |   4.116 ms | 0.52% | 254.732M |    590x |   4.121 ms |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    400x |   1.874 ms | 0.56% |   1.845 ms | 0.55% | 568.285M |    400x |   1.797 ms |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    470x |   1.872 ms | 0.50% |   1.843 ms | 0.15% | 568.884M |    470x |   1.795 ms |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    422x |   1.856 ms | 0.52% |   1.828 ms | 0.51% | 573.773M |    422x |   1.781 ms |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |   1012x |   4.648 ms | 0.24% |   4.619 ms | 0.24% | 226.996M |   1012x |   4.619 ms |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |   1094x |   4.648 ms | 0.19% |   4.619 ms | 0.18% | 227.027M |   1094x |   4.618 ms |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |   1036x |   4.645 ms | 0.27% |   4.616 ms | 0.23% | 227.170M |   1036x |   4.616 ms |      204580 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    814x |   2.481 ms | 0.55% |   2.452 ms | 0.47% | 427.610M |    814x |   2.394 ms |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    836x |   2.481 ms | 0.56% |   2.452 ms | 0.54% | 427.685M |    836x |   2.393 ms |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    776x |   2.478 ms | 0.53% |   2.449 ms | 0.41% | 428.139M |    776x |   2.391 ms |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |   1126x |   4.672 ms | 0.27% |   4.643 ms | 0.26% | 225.843M |   1126x |   4.642 ms |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    978x |   4.672 ms | 0.25% |   4.643 ms | 0.24% | 225.858M |    978x |   4.642 ms |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |   1110x |   4.671 ms | 0.21% |   4.642 ms | 0.20% | 225.894M |   1110x |   4.642 ms |      425368 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |   1390x |   3.219 ms | 0.90% |   3.190 ms | 0.91% | 328.669M |   1390x |   3.190 ms |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |   1480x |   2.513 ms | 1.57% |   2.484 ms | 1.57% | 422.183M |   1480x |   2.484 ms |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |   1402x |   6.720 ms | 0.34% |   6.690 ms | 0.33% | 156.727M |   1402x |   6.691 ms |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |    348x | 127.665 us | 1.75% | 100.589 us | 0.20% |  10.424G |  15885x |  92.777 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    318x | 127.549 us | 1.37% | 100.651 us | 0.15% |  10.418G |  15963x |  92.876 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    386x | 127.540 us | 1.11% | 100.624 us | 0.16% |  10.421G |  15855x |  92.835 us |      931956 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA A40

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |       Native_FP64 |   1048576 |    432x | 139.110 us | 7.65% | 108.169 us | 9.01% |   9.694G |  14574x |  99.500 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |    484x | 129.355 us | 1.85% | 102.315 us | 0.80% |  10.249G |  15549x |  94.429 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    458x | 217.566 us | 2.78% | 186.593 us | 3.17% |   5.620G |   2761x | 182.110 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    982x | 644.266 us | 1.93% | 616.290 us | 1.62% |   1.701G |    982x | 613.412 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    576x | 305.153 us | 4.68% | 271.911 us | 3.72% |   3.856G |   1881x | 271.535 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |   1002x |   1.666 ms | 0.60% |   1.637 ms | 0.58% | 640.470M |   1002x |   1.636 ms |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    532x | 386.972 us | 3.50% | 355.917 us | 2.97% |   2.946G |   1443x | 355.611 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    900x |   1.956 ms | 0.53% |   1.926 ms | 0.40% | 544.326M |    900x |   1.925 ms |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    592x | 693.108 us | 1.04% | 662.010 us | 1.05% |   1.584G |    780x | 660.892 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    354x |   1.987 ms | 0.18% |   1.959 ms | 0.14% | 535.215M |    354x |   1.959 ms |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    564x |   1.159 ms | 0.82% |   1.127 ms | 0.49% | 930.547M |    564x |   1.125 ms |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    470x |   1.988 ms | 0.31% |   1.960 ms | 0.27% | 534.977M |    470x |   1.960 ms |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    526x |   2.093 ms | 0.57% |   2.061 ms | 0.40% | 508.769M |    526x |   2.057 ms |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    366x |   1.987 ms | 0.43% |   1.959 ms | 0.43% | 535.270M |    366x |   1.956 ms |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    432x | 137.641 us | 1.99% | 107.577 us | 0.47% |   9.747G |  14679x |  99.641 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |    392x | 126.032 us | 6.28% |  99.115 us | 7.51% |  10.579G |  16332x |  89.637 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    412x | 233.051 us | 4.99% | 202.279 us | 5.69% |   5.184G |   2560x | 198.299 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |   1250x | 803.905 us | 1.13% | 775.648 us | 1.14% |   1.352G |   1250x | 780.094 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    612x | 285.096 us | 2.89% | 253.668 us | 2.97% |   4.134G |   2007x | 258.313 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |   1294x |   1.890 ms | 0.76% |   1.861 ms | 0.76% | 563.535M |   1294x |   1.866 ms |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    660x | 394.030 us | 2.95% | 362.579 us | 3.09% |   2.892G |   1411x | 369.131 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |   1048x |   2.191 ms | 0.86% |   2.161 ms | 0.75% | 485.198M |   1048x |   2.170 ms |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    976x | 769.271 us | 1.28% | 736.279 us | 1.23% |   1.424G |   1986x | 743.573 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |   1166x |   2.575 ms | 0.43% |   2.545 ms | 0.43% | 411.981M |   1166x |   2.545 ms |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    888x |   1.410 ms | 1.03% |   1.378 ms | 1.03% | 760.994M |    888x |   1.387 ms |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |   1174x |   2.777 ms | 0.48% |   2.747 ms | 0.42% | 381.686M |   1174x |   2.747 ms |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    996x |   2.605 ms | 0.88% |   2.572 ms | 0.87% | 407.658M |    996x |   2.591 ms |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    630x |   2.413 ms | 1.01% |   2.383 ms | 1.00% | 440.067M |    630x |   2.392 ms |       100.00% |           0 |    PASS |
|    compact |       0% |      uFP64_native |   1048576 |    584x | 138.945 us | 2.10% | 108.184 us | 1.37% |   9.692G |  14676x |  99.710 us |         0.00% |           0 |    PASS |
|      fused |       0% |      uFP64_native |   1048576 |    448x | 126.322 us | 1.26% |  99.342 us | 0.29% |  10.555G |  15798x |  92.311 us |         0.00% |           0 |    PASS |
|    compact |       1% |      uFP64_native |   1048576 |    476x | 231.784 us | 3.02% | 201.307 us | 3.30% |   5.209G |   2554x | 197.778 us |         1.00% |           0 |    PASS |
|      fused |       1% |      uFP64_native |   1048576 |   1030x | 768.624 us | 1.39% | 740.263 us | 1.39% |   1.416G |   1030x | 743.860 us |         1.00% |           0 |    PASS |
|    compact |       5% |      uFP64_native |   1048576 |    602x | 283.715 us | 3.94% | 251.675 us | 3.11% |   4.166G |   2019x | 257.693 us |         5.00% |           0 |    PASS |
|      fused |       5% |      uFP64_native |   1048576 |   1118x |   1.822 ms | 0.96% |   1.792 ms | 0.83% | 585.047M |   1118x |   1.795 ms |         5.00% |           0 |    PASS |
|    compact |      10% |      uFP64_native |   1048576 |    782x | 395.192 us | 3.03% | 363.645 us | 2.52% |   2.884G |   1415x | 368.539 us |        10.00% |           0 |    PASS |
|      fused |      10% |      uFP64_native |   1048576 |   1314x |   2.406 ms | 0.61% |   2.377 ms | 0.60% | 441.157M |   1314x |   2.378 ms |        10.00% |           0 |    PASS |
|    compact |      25% |      uFP64_native |   1048576 |    728x | 764.276 us | 1.38% | 731.923 us | 1.38% |   1.433G |    728x | 738.825 us |        25.00% |           0 |    PASS |
|      fused |      25% |      uFP64_native |   1048576 |   1182x |   3.285 ms | 0.39% |   3.256 ms | 0.35% | 322.041M |   1182x |   3.258 ms |        25.00% |           0 |    PASS |
|    compact |      50% |      uFP64_native |   1048576 |    968x |   1.410 ms | 1.45% |   1.377 ms | 1.48% | 761.543M |    968x |   1.385 ms |        50.00% |           0 |    PASS |
|      fused |      50% |      uFP64_native |   1048576 |   1176x |   3.557 ms | 0.40% |   3.527 ms | 0.37% | 297.258M |   1176x |   3.529 ms |        50.00% |           0 |    PASS |
|    compact |     100% |      uFP64_native |   1048576 |    760x |   2.573 ms | 1.04% |   2.540 ms | 1.04% | 412.844M |    760x |   2.558 ms |       100.00% |           0 |    PASS |
|      fused |     100% |      uFP64_native |   1048576 |    958x |   2.560 ms | 0.42% |   2.530 ms | 0.30% | 414.490M |    958x |   2.526 ms |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    492x | 138.920 us | 2.23% | 108.096 us | 0.62% |   9.700G |  14649x |  99.667 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |    338x | 127.222 us | 1.82% | 100.242 us | 0.30% |  10.460G |  15804x |  93.385 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    446x | 315.477 us | 2.20% | 284.636 us | 2.31% |   3.684G |   1820x | 279.341 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |   1074x |   1.005 ms | 1.65% | 976.101 us | 1.27% |   1.074G |   1074x | 972.589 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    566x | 445.264 us | 2.08% | 413.748 us | 0.63% |   2.534G |   1245x | 413.720 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |   1200x |   2.372 ms | 0.55% |   2.343 ms | 0.49% | 447.494M |   1200x |   2.353 ms |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    490x | 536.812 us | 2.78% | 504.712 us | 2.21% |   2.078G |   1021x | 515.156 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    960x |   2.955 ms | 0.46% |   2.926 ms | 0.46% | 358.400M |    960x |   2.934 ms |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    516x |   1.096 ms | 1.27% |   1.065 ms | 1.27% | 984.917M |    516x |   1.071 ms |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    836x |   3.377 ms | 0.60% |   3.347 ms | 0.54% | 313.268M |    836x |   3.354 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    670x |   2.087 ms | 0.75% |   2.054 ms | 0.66% | 510.458M |    670x |   2.063 ms |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    542x |   3.565 ms | 0.70% |   3.536 ms | 0.70% | 296.551M |    542x |   3.546 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |   1020x |   3.919 ms | 0.65% |   3.886 ms | 0.64% | 269.806M |   1020x |   3.894 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    804x |   3.639 ms | 0.85% |   3.610 ms | 0.83% | 290.453M |    804x |   3.620 ms |       100.00% |           0 |    PASS |
|    compact |       0% |  SoftFloat_Inline |   1048576 |    438x | 138.232 us | 1.38% | 107.952 us | 0.50% |   9.713G |  14571x |  99.858 us |         0.00% |           0 |    PASS |
|      fused |       0% |  SoftFloat_Inline |   1048576 |    342x | 122.124 us | 3.08% |  94.438 us | 0.21% |  11.103G |  16950x |  86.313 us |         0.00% |           0 |    PASS |
|    compact |       1% |  SoftFloat_Inline |   1048576 |    522x | 296.086 us | 3.99% | 264.238 us | 3.16% |   3.968G |   1957x | 259.094 us |         1.00% |           0 |    PASS |
|      fused |       1% |  SoftFloat_Inline |   1048576 |   1062x |   1.221 ms | 0.86% |   1.192 ms | 0.86% | 879.383M |   1062x |   1.187 ms |         1.00% |           0 |    PASS |
|    compact |       5% |  SoftFloat_Inline |   1048576 |    472x | 401.009 us | 2.61% | 369.553 us | 2.69% |   2.837G |   1382x | 368.810 us |         5.00% |           0 |    PASS |
|      fused |       5% |  SoftFloat_Inline |   1048576 |   1042x |   2.835 ms | 0.47% |   2.806 ms | 0.41% | 373.748M |   1042x |   2.803 ms |         5.00% |           0 |    PASS |
|    compact |      10% |  SoftFloat_Inline |   1048576 |    560x | 546.035 us | 2.33% | 514.961 us | 2.40% |   2.036G |   1007x | 519.452 us |        10.00% |           0 |    PASS |
|      fused |      10% |  SoftFloat_Inline |   1048576 |    942x |   3.283 ms | 0.33% |   3.254 ms | 0.33% | 322.195M |    942x |   3.250 ms |        10.00% |           0 |    PASS |
|    compact |      25% |  SoftFloat_Inline |   1048576 |    600x |   1.136 ms | 0.87% |   1.104 ms | 0.83% | 950.124M |    600x |   1.111 ms |        25.00% |           0 |    PASS |
|      fused |      25% |  SoftFloat_Inline |   1048576 |    852x |   3.571 ms | 0.47% |   3.542 ms | 0.46% | 296.076M |    852x |   3.543 ms |        25.00% |           0 |    PASS |
|    compact |      50% |  SoftFloat_Inline |   1048576 |   1042x |   2.168 ms | 0.82% |   2.135 ms | 0.77% | 491.099M |   1042x |   2.141 ms |        50.00% |           0 |    PASS |
|      fused |      50% |  SoftFloat_Inline |   1048576 |   1008x |   3.720 ms | 0.48% |   3.691 ms | 0.44% | 284.107M |   1008x |   3.697 ms |        50.00% |           0 |    PASS |
|    compact |     100% |  SoftFloat_Inline |   1048576 |   1354x |   4.107 ms | 0.54% |   4.074 ms | 0.53% | 257.380M |   1354x |   4.082 ms |       100.00% |           0 |    PASS |
|      fused |     100% |  SoftFloat_Inline |   1048576 |    646x |   3.825 ms | 0.41% |   3.795 ms | 0.30% | 276.278M |    646x |   3.801 ms |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    464x | 138.412 us | 1.82% | 107.760 us | 0.55% |   9.731G |  14478x |  99.721 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |    372x | 125.645 us | 2.35% |  98.804 us | 2.37% |  10.613G |  16425x |  89.611 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    386x | 301.730 us | 4.25% | 270.820 us | 4.65% |   3.872G |   1918x | 265.099 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |   1090x |   1.391 ms | 1.07% |   1.363 ms | 1.03% | 769.559M |   1090x |   1.359 ms |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    532x | 382.772 us | 2.24% | 351.486 us | 2.28% |   2.983G |   1455x | 355.179 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |   1050x |   3.264 ms | 0.53% |   3.234 ms | 0.53% | 324.186M |   1050x |   3.227 ms |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    474x | 541.838 us | 1.83% | 510.309 us | 1.87% |   2.055G |   1010x | 519.225 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |   1030x |   3.712 ms | 0.69% |   3.683 ms | 0.69% | 284.725M |   1030x |   3.686 ms |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    560x |   1.170 ms | 0.96% |   1.138 ms | 0.93% | 921.318M |    560x |   1.147 ms |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    470x |   3.858 ms | 0.46% |   3.829 ms | 0.39% | 273.852M |    470x |   3.834 ms |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    672x |   2.218 ms | 0.63% |   2.185 ms | 0.62% | 479.853M |    672x |   2.191 ms |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    680x |   3.962 ms | 0.47% |   3.933 ms | 0.47% | 266.634M |    680x |   3.935 ms |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    834x |   4.163 ms | 0.63% |   4.131 ms | 0.64% | 253.860M |    834x |   4.136 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    560x |   4.001 ms | 0.60% |   3.972 ms | 0.59% | 264.020M |    560x |   3.975 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |    FP32_Expansion |   1048576 |    506x | 138.218 us | 1.80% | 107.633 us | 0.47% |   9.742G |  14541x |  99.659 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |    426x | 129.264 us | 1.38% | 102.322 us | 0.31% |  10.248G |  15543x |  94.440 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    542x | 163.535 us | 5.43% | 133.194 us | 6.34% |   7.873G |  11355x | 131.151 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    680x | 301.979 us | 4.21% | 274.197 us | 4.43% |   3.824G |   1946x | 271.540 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    688x | 224.588 us | 3.15% | 193.735 us | 3.58% |   5.412G |   2625x | 192.943 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |   1048x | 930.750 us | 1.43% | 902.063 us | 1.31% |   1.162G |   1048x | 899.840 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    714x | 381.232 us | 2.85% | 349.757 us | 3.03% |   2.998G |   1473x | 348.082 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |   1098x |   1.377 ms | 1.08% |   1.349 ms | 1.01% | 777.560M |   1098x |   1.346 ms |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    886x | 710.524 us | 1.44% | 678.974 us | 1.45% |   1.544G |    886x | 678.703 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |   1184x |   2.083 ms | 0.84% |   2.054 ms | 0.79% | 510.471M |   1184x |   2.052 ms |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |   1014x |   1.236 ms | 1.13% |   1.204 ms | 1.14% | 870.562M |   1014x |   1.204 ms |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |   1370x |   2.544 ms | 0.63% |   2.516 ms | 0.63% | 416.822M |   1370x |   2.515 ms |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |   1326x |   2.299 ms | 0.88% |   2.266 ms | 0.88% | 462.689M |   1326x |   2.266 ms |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |   1250x |   2.505 ms | 0.70% |   2.477 ms | 0.70% | 423.391M |   1250x |   2.477 ms |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |    452x | 138.005 us | 3.60% | 107.736 us | 4.03% |   9.733G |  14598x |  99.541 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    368x | 129.242 us | 1.40% | 102.380 us | 0.29% |  10.242G |  15579x |  94.459 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    434x | 140.373 us | 2.63% | 109.711 us | 1.49% |   9.558G |  14079x | 103.959 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    432x | 129.406 us | 1.61% | 102.422 us | 0.30% |  10.238G |  15642x |  94.542 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    464x | 150.038 us | 1.69% | 119.839 us | 0.73% |   8.750G |  12867x | 115.298 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    416x | 129.310 us | 2.64% | 102.213 us | 0.39% |  10.259G |  15639x |  94.419 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    530x | 160.588 us | 1.79% | 130.001 us | 0.65% |   8.066G |  11175x | 125.288 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    496x | 128.939 us | 2.06% | 102.129 us | 0.34% |  10.267G |  15582x |  94.372 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    476x | 181.485 us | 1.37% | 150.975 us | 0.60% |   6.945G |  10080x | 145.120 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |    380x | 128.980 us | 1.58% | 102.119 us | 0.31% |  10.268G |  15555x |  94.410 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    638x | 207.110 us | 3.34% | 176.411 us | 3.68% |   5.944G |   2964x | 169.307 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |    368x | 129.194 us | 2.43% | 102.126 us | 0.31% |  10.267G |  15594x |  94.452 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    514x | 240.328 us | 3.83% | 209.998 us | 4.10% |   4.993G |   2515x | 201.144 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    426x | 129.211 us | 1.71% | 102.128 us | 0.33% |  10.267G |  15708x |  94.453 us |       100.00% |           0 |    PASS |
