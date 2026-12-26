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
Run:  [1/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.578816ms GPU, 0.592512ms CPU, 0.18s total GPU, 0.20s total wall, 312x 
Pass: Batch: 0.575526ms GPU, 0.52s total GPU, 0.52s total wall, 908x
Run:  [2/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.578820ms GPU, 0.592979ms CPU, 0.28s total GPU, 0.31s total wall, 488x 
Pass: Batch: 0.575494ms GPU, 0.52s total GPU, 0.52s total wall, 910x
Run:  [3/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.578627ms GPU, 0.592381ms CPU, 0.17s total GPU, 0.19s total wall, 302x 
Pass: Batch: 0.575377ms GPU, 0.52s total GPU, 0.52s total wall, 907x
Run:  [4/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.595968ms GPU, 0.610434ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.587475ms GPU, 0.53s total GPU, 0.53s total wall, 894x
Run:  [5/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.597216ms GPU, 0.613488ms CPU, 0.21s total GPU, 0.24s total wall, 358x 
Pass: Batch: 0.587517ms GPU, 0.52s total GPU, 0.52s total wall, 892x
Run:  [6/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.598016ms GPU, 0.612121ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.587339ms GPU, 0.52s total GPU, 0.52s total wall, 890x
Run:  [7/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.605389ms GPU, 0.619409ms CPU, 0.25s total GPU, 0.27s total wall, 410x 
Pass: Batch: 0.554344ms GPU, 0.51s total GPU, 0.51s total wall, 919x
Run:  [8/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.609581ms GPU, 0.623509ms CPU, 0.19s total GPU, 0.21s total wall, 310x 
Pass: Batch: 0.555335ms GPU, 0.52s total GPU, 0.52s total wall, 943x
Run:  [9/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.613894ms GPU, 0.627362ms CPU, 0.21s total GPU, 0.23s total wall, 340x 
Pass: Batch: 0.560124ms GPU, 0.52s total GPU, 0.52s total wall, 929x
Run:  [10/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.617409ms GPU, 0.631633ms CPU, 0.36s total GPU, 0.39s total wall, 578x 
Pass: Batch: 0.613972ms GPU, 0.52s total GPU, 0.52s total wall, 851x
Run:  [11/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.618168ms GPU, 0.631742ms CPU, 0.31s total GPU, 0.34s total wall, 504x 
Pass: Batch: 0.612859ms GPU, 0.52s total GPU, 0.52s total wall, 853x
Run:  [12/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.614838ms GPU, 0.628997ms CPU, 0.29s total GPU, 0.32s total wall, 466x 
Pass: Batch: 0.609421ms GPU, 0.52s total GPU, 0.52s total wall, 852x
Run:  [13/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_pure]
Pass: Cold: 0.666082ms GPU, 0.679473ms CPU, 0.24s total GPU, 0.26s total wall, 360x 
Pass: Batch: 0.599053ms GPU, 0.51s total GPU, 0.51s total wall, 855x
Run:  [14/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_pure]
Pass: Cold: 0.665301ms GPU, 0.678881ms CPU, 0.21s total GPU, 0.23s total wall, 310x 
Pass: Batch: 0.597856ms GPU, 0.52s total GPU, 0.52s total wall, 869x
Run:  [15/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_pure]
Pass: Cold: 0.695832ms GPU, 0.709225ms CPU, 0.29s total GPU, 0.32s total wall, 420x 
Pass: Batch: 0.625517ms GPU, 0.52s total GPU, 0.52s total wall, 836x
Run:  [16/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_pure]
Pass: Cold: 0.607744ms GPU, 0.621644ms CPU, 0.49s total GPU, 0.54s total wall, 802x 
Pass: Batch: 0.609307ms GPU, 0.52s total GPU, 0.52s total wall, 859x
Run:  [17/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_pure]
Pass: Cold: 0.612116ms GPU, 0.625506ms CPU, 0.31s total GPU, 0.34s total wall, 508x 
Pass: Batch: 0.607903ms GPU, 0.52s total GPU, 0.52s total wall, 855x
Run:  [18/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_pure]
Pass: Cold: 0.610507ms GPU, 0.624195ms CPU, 0.32s total GPU, 0.35s total wall, 516x 
Pass: Batch: 0.607002ms GPU, 0.52s total GPU, 0.52s total wall, 859x
Run:  [19/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.454244ms GPU, 0.467683ms CPU, 0.15s total GPU, 0.17s total wall, 338x 
Pass: Batch: 0.380955ms GPU, 0.51s total GPU, 0.51s total wall, 1346x
Run:  [20/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.453249ms GPU, 0.466722ms CPU, 0.26s total GPU, 0.30s total wall, 584x 
Pass: Batch: 0.380263ms GPU, 0.52s total GPU, 0.52s total wall, 1363x
Run:  [21/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.457126ms GPU, 0.470575ms CPU, 0.14s total GPU, 0.16s total wall, 306x 
Pass: Batch: 0.384983ms GPU, 0.52s total GPU, 0.52s total wall, 1347x
Run:  [22/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.489018ms GPU, 0.502631ms CPU, 0.16s total GPU, 0.18s total wall, 334x 
Pass: Batch: 0.480714ms GPU, 0.52s total GPU, 0.52s total wall, 1090x
Run:  [23/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.494341ms GPU, 0.507950ms CPU, 0.15s total GPU, 0.17s total wall, 310x 
Pass: Batch: 0.481480ms GPU, 0.52s total GPU, 0.52s total wall, 1083x
Run:  [24/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.490099ms GPU, 0.503611ms CPU, 0.16s total GPU, 0.18s total wall, 330x 
Pass: Batch: 0.476160ms GPU, 0.52s total GPU, 0.52s total wall, 1093x
Run:  [25/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.244171ms GPU, 1.257581ms CPU, 0.48s total GPU, 0.50s total wall, 384x 
Pass: Batch: 1.241011ms GPU, 0.52s total GPU, 0.52s total wall, 423x
Run:  [26/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.132258ms GPU, 1.145695ms CPU, 0.46s total GPU, 0.49s total wall, 408x 
Pass: Batch: 1.126086ms GPU, 0.52s total GPU, 0.52s total wall, 466x
Run:  [27/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 0.915683ms GPU, 0.929036ms CPU, 0.30s total GPU, 0.32s total wall, 324x 
Pass: Batch: 0.906488ms GPU, 0.52s total GPU, 0.52s total wall, 577x
Run:  [28/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.149859ms GPU, 1.163513ms CPU, 0.38s total GPU, 0.40s total wall, 330x 
Pass: Batch: 1.144747ms GPU, 0.52s total GPU, 0.52s total wall, 457x
Run:  [29/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.041689ms GPU, 1.055111ms CPU, 0.41s total GPU, 0.44s total wall, 394x 
Pass: Batch: 1.038550ms GPU, 0.52s total GPU, 0.52s total wall, 503x
Run:  [30/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 0.856822ms GPU, 0.870342ms CPU, 0.27s total GPU, 0.29s total wall, 316x 
Pass: Batch: 0.849248ms GPU, 0.52s total GPU, 0.52s total wall, 614x
Run:  [31/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.493075ms GPU, 0.506522ms CPU, 0.22s total GPU, 0.25s total wall, 444x 
Pass: Batch: 0.469559ms GPU, 0.53s total GPU, 0.53s total wall, 1119x
Run:  [32/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.498631ms GPU, 0.512110ms CPU, 0.18s total GPU, 0.20s total wall, 358x 
Pass: Batch: 0.469096ms GPU, 0.52s total GPU, 0.52s total wall, 1118x
Run:  [33/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.491319ms GPU, 0.504841ms CPU, 0.16s total GPU, 0.18s total wall, 326x 
Pass: Batch: 0.477755ms GPU, 0.52s total GPU, 0.52s total wall, 1086x
Run:  [34/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.606687ms GPU, 0.620403ms CPU, 0.19s total GPU, 0.21s total wall, 312x 
Pass: Batch: 0.599635ms GPU, 0.52s total GPU, 0.52s total wall, 868x
Run:  [35/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.605854ms GPU, 0.619733ms CPU, 0.20s total GPU, 0.22s total wall, 328x 
Pass: Batch: 0.598881ms GPU, 0.52s total GPU, 0.52s total wall, 874x
Run:  [36/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.604389ms GPU, 0.617907ms CPU, 0.21s total GPU, 0.23s total wall, 350x 
Pass: Batch: 0.596742ms GPU, 0.53s total GPU, 0.53s total wall, 881x
Run:  [37/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.169443ms GPU, 0.182689ms CPU, 0.06s total GPU, 0.08s total wall, 360x 
Pass: Batch: 0.166322ms GPU, 0.50s total GPU, 0.50s total wall, 3029x
Run:  [38/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.168376ms GPU, 0.181967ms CPU, 0.06s total GPU, 0.09s total wall, 378x 
Pass: Batch: 0.165871ms GPU, 0.51s total GPU, 0.51s total wall, 3103x
Run:  [39/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.167975ms GPU, 0.181645ms CPU, 0.01s total GPU, 0.01s total wall, 52x 
Pass: Batch: 0.161830ms GPU, 1.50s total GPU, 1.50s total wall, 9255x
Run:  [40/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.381903ms GPU, 0.395477ms CPU, 0.14s total GPU, 0.17s total wall, 374x 
Pass: Batch: 0.365661ms GPU, 0.52s total GPU, 0.52s total wall, 1413x
Run:  [41/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.380245ms GPU, 0.393726ms CPU, 0.12s total GPU, 0.14s total wall, 318x 
Pass: Batch: 0.365746ms GPU, 0.51s total GPU, 0.51s total wall, 1407x
Run:  [42/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.378911ms GPU, 0.392386ms CPU, 0.13s total GPU, 0.15s total wall, 338x 
Pass: Batch: 0.365526ms GPU, 0.52s total GPU, 0.52s total wall, 1429x
Run:  [43/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.415641ms GPU, 0.429090ms CPU, 0.17s total GPU, 0.20s total wall, 418x 
Pass: Batch: 0.384555ms GPU, 0.52s total GPU, 0.52s total wall, 1347x
Run:  [44/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.417707ms GPU, 0.431272ms CPU, 0.16s total GPU, 0.18s total wall, 384x 
Pass: Batch: 0.384844ms GPU, 0.53s total GPU, 0.53s total wall, 1369x
Run:  [45/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.415910ms GPU, 0.429299ms CPU, 0.15s total GPU, 0.17s total wall, 358x 
Pass: Batch: 0.382416ms GPU, 0.53s total GPU, 0.53s total wall, 1383x
Run:  [46/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.562469ms GPU, 0.576366ms CPU, 0.17s total GPU, 0.19s total wall, 308x 
Pass: Batch: 0.558127ms GPU, 0.52s total GPU, 0.52s total wall, 938x
Run:  [47/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.569173ms GPU, 0.582817ms CPU, 0.18s total GPU, 0.20s total wall, 312x 
Pass: Batch: 0.558666ms GPU, 0.52s total GPU, 0.52s total wall, 926x
Run:  [48/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.559459ms GPU, 0.573136ms CPU, 0.24s total GPU, 0.27s total wall, 432x 
Pass: Batch: 0.547370ms GPU, 0.52s total GPU, 0.52s total wall, 948x
Run:  [49/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098328ms GPU, 0.111379ms CPU, 0.01s total GPU, 0.02s total wall, 100x 
Pass: Batch: 0.096049ms GPU, 0.51s total GPU, 0.51s total wall, 5283x
Run:  [50/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.099143ms GPU, 0.112652ms CPU, 0.05s total GPU, 0.09s total wall, 534x 
Pass: Batch: 0.095883ms GPU, 0.52s total GPU, 0.52s total wall, 5406x
Run:  [51/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098303ms GPU, 0.111636ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.093040ms GPU, 0.50s total GPU, 0.50s total wall, 5403x
Run:  [52/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.376832ms GPU, 0.390627ms CPU, 0.11s total GPU, 0.13s total wall, 302x 
Pass: Batch: 0.362609ms GPU, 0.52s total GPU, 0.52s total wall, 1439x
Run:  [53/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.376787ms GPU, 0.390220ms CPU, 0.14s total GPU, 0.16s total wall, 366x 
Pass: Batch: 0.362684ms GPU, 0.52s total GPU, 0.52s total wall, 1436x
Run:  [54/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.376713ms GPU, 0.390197ms CPU, 0.12s total GPU, 0.15s total wall, 330x 
Pass: Batch: 0.362543ms GPU, 0.52s total GPU, 0.52s total wall, 1422x
Run:  [55/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.169984ms GPU, 0.183622ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.166758ms GPU, 0.51s total GPU, 0.51s total wall, 3058x
Run:  [56/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.174177ms GPU, 0.189256ms CPU, 0.01s total GPU, 0.01s total wall, 42x 
Pass: Batch: 0.167835ms GPU, 0.51s total GPU, 0.51s total wall, 3026x
Run:  [57/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.176440ms GPU, 0.189737ms CPU, 0.02s total GPU, 0.03s total wall, 118x 
Pass: Batch: 0.169010ms GPU, 0.50s total GPU, 0.50s total wall, 2964x
Run:  [58/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.381583ms GPU, 0.395166ms CPU, 0.14s total GPU, 0.16s total wall, 366x 
Pass: Batch: 0.365390ms GPU, 0.52s total GPU, 0.52s total wall, 1419x
Run:  [59/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.380454ms GPU, 0.393985ms CPU, 0.12s total GPU, 0.14s total wall, 324x 
Pass: Batch: 0.365379ms GPU, 0.52s total GPU, 0.52s total wall, 1420x
Run:  [60/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.379080ms GPU, 0.392703ms CPU, 0.23s total GPU, 0.27s total wall, 614x 
Pass: Batch: 0.365247ms GPU, 0.52s total GPU, 0.52s total wall, 1430x
Run:  [61/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.526345ms GPU, 0.539742ms CPU, 0.25s total GPU, 0.28s total wall, 476x 
Pass: Batch: 0.490335ms GPU, 0.52s total GPU, 0.52s total wall, 1059x
Run:  [62/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.531976ms GPU, 0.545827ms CPU, 0.21s total GPU, 0.23s total wall, 386x 
Pass: Batch: 0.491015ms GPU, 0.52s total GPU, 0.52s total wall, 1054x
Run:  [63/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.529959ms GPU, 0.543362ms CPU, 0.21s total GPU, 0.24s total wall, 398x 
Pass: Batch: 0.485134ms GPU, 0.52s total GPU, 0.52s total wall, 1066x
Run:  [64/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.550912ms GPU, 0.564827ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.543525ms GPU, 0.52s total GPU, 0.52s total wall, 964x
Run:  [65/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.546382ms GPU, 0.559853ms CPU, 0.24s total GPU, 0.27s total wall, 438x 
Pass: Batch: 0.544641ms GPU, 0.53s total GPU, 0.53s total wall, 967x
Run:  [66/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.536367ms GPU, 0.549913ms CPU, 0.20s total GPU, 0.23s total wall, 382x 
Pass: Batch: 0.526671ms GPU, 0.52s total GPU, 0.52s total wall, 986x
Run:  [67/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.014258ms GPU, 1.028149ms CPU, 0.46s total GPU, 0.49s total wall, 456x 
Pass: Batch: 0.913376ms GPU, 0.52s total GPU, 0.52s total wall, 569x
Run:  [68/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.013289ms GPU, 1.026817ms CPU, 0.33s total GPU, 0.35s total wall, 322x 
Pass: Batch: 0.913248ms GPU, 0.52s total GPU, 0.52s total wall, 571x
Run:  [69/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.063045ms GPU, 1.076610ms CPU, 0.44s total GPU, 0.47s total wall, 416x 
Pass: Batch: 0.963654ms GPU, 0.52s total GPU, 0.52s total wall, 540x
Run:  [70/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.983413ms GPU, 0.997003ms CPU, 0.39s total GPU, 0.42s total wall, 400x 
Pass: Batch: 0.979592ms GPU, 0.52s total GPU, 0.52s total wall, 531x
Run:  [71/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 0.984492ms GPU, 0.998055ms CPU, 0.31s total GPU, 0.33s total wall, 316x 
Pass: Batch: 0.979578ms GPU, 0.52s total GPU, 0.52s total wall, 533x
Run:  [72/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.039493ms GPU, 1.053046ms CPU, 0.35s total GPU, 0.37s total wall, 336x 
Pass: Batch: 1.031279ms GPU, 0.52s total GPU, 0.52s total wall, 507x
Run:  [73/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.447901ms GPU, 0.461149ms CPU, 0.19s total GPU, 0.21s total wall, 420x 
Pass: Batch: 0.414914ms GPU, 0.52s total GPU, 0.52s total wall, 1249x
Run:  [74/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.448400ms GPU, 0.461911ms CPU, 0.20s total GPU, 0.23s total wall, 456x 
Pass: Batch: 0.414689ms GPU, 0.52s total GPU, 0.52s total wall, 1242x
Run:  [75/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.446529ms GPU, 0.459995ms CPU, 0.16s total GPU, 0.18s total wall, 348x 
Pass: Batch: 0.410545ms GPU, 0.52s total GPU, 0.52s total wall, 1255x
Run:  [76/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.793847ms GPU, 0.807464ms CPU, 0.29s total GPU, 0.31s total wall, 364x 
Pass: Batch: 0.773228ms GPU, 0.52s total GPU, 0.52s total wall, 676x
Run:  [77/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.792819ms GPU, 0.806414ms CPU, 0.28s total GPU, 0.30s total wall, 352x 
Pass: Batch: 0.772403ms GPU, 0.51s total GPU, 0.51s total wall, 661x
Run:  [78/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.790592ms GPU, 0.804217ms CPU, 0.30s total GPU, 0.33s total wall, 384x 
Pass: Batch: 0.771548ms GPU, 0.52s total GPU, 0.52s total wall, 676x
Run:  [79/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.613079ms GPU, 0.626634ms CPU, 0.22s total GPU, 0.24s total wall, 360x 
Pass: Batch: 0.570254ms GPU, 0.52s total GPU, 0.52s total wall, 909x
Run:  [80/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.616372ms GPU, 0.630060ms CPU, 0.22s total GPU, 0.24s total wall, 356x 
Pass: Batch: 0.571357ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [81/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.616111ms GPU, 0.629466ms CPU, 0.22s total GPU, 0.25s total wall, 364x 
Pass: Batch: 0.570425ms GPU, 0.52s total GPU, 0.52s total wall, 909x
Run:  [82/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.815623ms GPU, 0.829332ms CPU, 0.27s total GPU, 0.29s total wall, 330x 
Pass: Batch: 0.800585ms GPU, 0.52s total GPU, 0.52s total wall, 648x
Run:  [83/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.816734ms GPU, 0.830271ms CPU, 0.28s total GPU, 0.30s total wall, 338x 
Pass: Batch: 0.799209ms GPU, 0.52s total GPU, 0.52s total wall, 655x
Run:  [84/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.813056ms GPU, 0.826572ms CPU, 0.28s total GPU, 0.30s total wall, 346x 
Pass: Batch: 0.794727ms GPU, 0.52s total GPU, 0.52s total wall, 656x
Run:  [85/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.498305ms GPU, 0.512002ms CPU, 0.24s total GPU, 0.29s total wall, 486x 
Pass: Batch: 0.458246ms GPU, 0.52s total GPU, 0.52s total wall, 1135x
Run:  [86/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.385077ms GPU, 0.398773ms CPU, 0.14s total GPU, 0.17s total wall, 360x 
Pass: Batch: 0.348660ms GPU, 0.52s total GPU, 0.52s total wall, 1482x
Run:  [87/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.315116ms GPU, 1.328611ms CPU, 0.61s total GPU, 0.66s total wall, 462x 
Pass: Batch: 1.308745ms GPU, 0.60s total GPU, 0.60s total wall, 462x
Run:  [88/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [89/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [90/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [91/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.056379ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.008878ms GPU, 0.89s total GPU, 0.89s total wall, 100083x
Run:  [92/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041274ms GPU, 0.055113ms CPU, 0.02s total GPU, 0.05s total wall, 424x 
Pass: Batch: 0.008939ms GPU, 0.95s total GPU, 0.95s total wall, 106110x
Run:  [93/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041227ms GPU, 0.055292ms CPU, 0.02s total GPU, 0.04s total wall, 384x 
Pass: Batch: 0.008692ms GPU, 0.88s total GPU, 0.88s total wall, 101736x
Run:  [94/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [95/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [96/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [97/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.043008ms GPU, 0.059107ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.22s total GPU, 1.22s total wall, 66141x
Run:  [98/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.040960ms GPU, 0.054601ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015497ms GPU, 1.16s total GPU, 1.16s total wall, 75102x
Run:  [99/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.072283ms GPU, 0.087636ms CPU, 0.03s total GPU, 0.05s total wall, 352x 
Pass: Batch: 0.042987ms GPU, 0.50s total GPU, 0.50s total wall, 11640x
Run:  [100/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.200910ms GPU, 0.214285ms CPU, 0.07s total GPU, 0.10s total wall, 368x 
Pass: Batch: 0.195958ms GPU, 0.51s total GPU, 0.51s total wall, 2604x
Run:  [101/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.096256ms GPU, 0.112727ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.069598ms GPU, 0.50s total GPU, 0.50s total wall, 7188x
Run:  [102/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.500544ms GPU, 0.513968ms CPU, 0.20s total GPU, 0.22s total wall, 394x 
Pass: Batch: 0.496802ms GPU, 0.52s total GPU, 0.52s total wall, 1050x
Run:  [103/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.119119ms GPU, 0.135305ms CPU, 0.04s total GPU, 0.07s total wall, 366x 
Pass: Batch: 0.094257ms GPU, 0.50s total GPU, 0.50s total wall, 5355x
Run:  [104/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.577213ms GPU, 0.590769ms CPU, 0.21s total GPU, 0.23s total wall, 356x 
Pass: Batch: 0.575378ms GPU, 0.52s total GPU, 0.52s total wall, 909x
Run:  [105/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.211142ms GPU, 0.227239ms CPU, 0.07s total GPU, 0.09s total wall, 320x 
Pass: Batch: 0.186552ms GPU, 0.52s total GPU, 0.52s total wall, 2762x
Run:  [106/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.596061ms GPU, 0.609401ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.592290ms GPU, 0.52s total GPU, 0.52s total wall, 881x
Run:  [107/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.350454ms GPU, 0.366724ms CPU, 0.11s total GPU, 0.13s total wall, 324x 
Pass: Batch: 0.325674ms GPU, 0.52s total GPU, 0.52s total wall, 1595x
Run:  [108/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.596003ms GPU, 0.609434ms CPU, 0.03s total GPU, 0.04s total wall, 58x 
Pass: Batch: 0.592352ms GPU, 0.52s total GPU, 0.52s total wall, 882x
Run:  [109/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.628545ms GPU, 0.644884ms CPU, 0.21s total GPU, 0.23s total wall, 332x 
Pass: Batch: 0.602532ms GPU, 0.52s total GPU, 0.52s total wall, 867x
Run:  [110/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.595967ms GPU, 0.609458ms CPU, 0.05s total GPU, 0.05s total wall, 80x 
Pass: Batch: 0.592343ms GPU, 0.52s total GPU, 0.52s total wall, 884x
Run:  [111/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.043019ms GPU, 0.059881ms CPU, 0.01s total GPU, 0.04s total wall, 330x 
Pass: Batch: 0.018441ms GPU, 1.29s total GPU, 1.29s total wall, 69888x
Run:  [112/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.040960ms GPU, 0.057119ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015591ms GPU, 1.11s total GPU, 1.11s total wall, 70995x
Run:  [113/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.085866ms GPU, 0.102077ms CPU, 0.04s total GPU, 0.08s total wall, 524x 
Pass: Batch: 0.055323ms GPU, 1.42s total GPU, 1.42s total wall, 25617x
Run:  [114/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.233203ms GPU, 0.246622ms CPU, 0.08s total GPU, 0.10s total wall, 324x 
Pass: Batch: 0.227238ms GPU, 0.51s total GPU, 0.51s total wall, 2224x
Run:  [115/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.100556ms GPU, 0.117197ms CPU, 0.03s total GPU, 0.05s total wall, 308x 
Pass: Batch: 0.073710ms GPU, 0.51s total GPU, 0.51s total wall, 6870x
Run:  [116/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.472976ms GPU, 0.486550ms CPU, 0.17s total GPU, 0.21s total wall, 364x 
Pass: Batch: 0.463838ms GPU, 0.52s total GPU, 0.52s total wall, 1125x
Run:  [117/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.126999ms GPU, 0.143413ms CPU, 0.05s total GPU, 0.08s total wall, 418x 
Pass: Batch: 0.101093ms GPU, 1.49s total GPU, 1.49s total wall, 14754x
Run:  [118/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.518744ms GPU, 0.532616ms CPU, 0.29s total GPU, 0.34s total wall, 560x 
Pass: Batch: 0.506777ms GPU, 0.52s total GPU, 0.52s total wall, 1023x
Run:  [119/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.222877ms GPU, 0.239352ms CPU, 0.10s total GPU, 0.13s total wall, 442x 
Pass: Batch: 0.195073ms GPU, 0.52s total GPU, 0.52s total wall, 2669x
Run:  [120/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.542227ms GPU, 0.556154ms CPU, 0.17s total GPU, 0.20s total wall, 322x 
Pass: Batch: 0.539139ms GPU, 0.53s total GPU, 0.53s total wall, 983x
Run:  [121/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.369475ms GPU, 0.385887ms CPU, 0.12s total GPU, 0.14s total wall, 330x 
Pass: Batch: 0.346132ms GPU, 0.52s total GPU, 0.52s total wall, 1507x
Run:  [122/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 0.608548ms GPU, 0.622169ms CPU, 0.22s total GPU, 0.25s total wall, 358x 
Pass: Batch: 0.598916ms GPU, 0.52s total GPU, 0.52s total wall, 875x
Run:  [123/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.696132ms GPU, 0.712637ms CPU, 0.32s total GPU, 0.35s total wall, 458x 
Pass: Batch: 0.674627ms GPU, 0.52s total GPU, 0.52s total wall, 764x
Run:  [124/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.622271ms GPU, 0.635948ms CPU, 0.42s total GPU, 0.47s total wall, 680x 
Pass: Batch: 0.620062ms GPU, 0.52s total GPU, 0.52s total wall, 843x
Run:  [125/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_pure]
Pass: Cold: 0.043036ms GPU, 0.059168ms CPU, 0.02s total GPU, 0.06s total wall, 484x 
Pass: Batch: 0.018441ms GPU, 1.22s total GPU, 1.22s total wall, 66408x
Run:  [126/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_pure]
Pass: Cold: 0.040919ms GPU, 0.054138ms CPU, 0.01s total GPU, 0.03s total wall, 300x 
Pass: Batch: 0.015581ms GPU, 1.17s total GPU, 1.17s total wall, 75330x
Run:  [127/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_pure]
Pass: Cold: 0.086719ms GPU, 0.102359ms CPU, 0.04s total GPU, 0.07s total wall, 440x 
Pass: Batch: 0.057317ms GPU, 1.48s total GPU, 1.48s total wall, 25899x
Run:  [128/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_pure]
Pass: Cold: 0.262868ms GPU, 0.276536ms CPU, 0.20s total GPU, 0.27s total wall, 760x 
Pass: Batch: 0.255943ms GPU, 0.52s total GPU, 0.52s total wall, 2032x
Run:  [129/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_pure]
Pass: Cold: 0.102194ms GPU, 0.118447ms CPU, 0.04s total GPU, 0.06s total wall, 376x 
Pass: Batch: 0.075546ms GPU, 1.50s total GPU, 1.50s total wall, 19863x
Run:  [130/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_pure]
Pass: Cold: 0.499543ms GPU, 0.513211ms CPU, 0.43s total GPU, 0.51s total wall, 862x 
Pass: Batch: 0.491111ms GPU, 0.52s total GPU, 0.52s total wall, 1064x
Run:  [131/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_pure]
Pass: Cold: 0.137191ms GPU, 0.152697ms CPU, 0.05s total GPU, 0.07s total wall, 346x 
Pass: Batch: 0.112028ms GPU, 0.51s total GPU, 0.51s total wall, 4567x
Run:  [132/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_pure]
Pass: Cold: 0.543093ms GPU, 0.557012ms CPU, 0.16s total GPU, 0.19s total wall, 302x 
Pass: Batch: 0.536403ms GPU, 0.52s total GPU, 0.52s total wall, 974x
Run:  [133/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_pure]
Pass: Cold: 0.235520ms GPU, 0.252289ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.208181ms GPU, 0.51s total GPU, 0.51s total wall, 2454x
Run:  [134/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_pure]
Pass: Cold: 0.561063ms GPU, 0.574475ms CPU, 0.24s total GPU, 0.27s total wall, 422x 
Pass: Batch: 0.560201ms GPU, 0.53s total GPU, 0.53s total wall, 945x
Run:  [135/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_pure]
Pass: Cold: 0.382575ms GPU, 0.398727ms CPU, 0.15s total GPU, 0.18s total wall, 398x 
Pass: Batch: 0.359424ms GPU, 0.52s total GPU, 0.52s total wall, 1459x
Run:  [136/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_pure]
Pass: Cold: 0.611888ms GPU, 0.625349ms CPU, 0.30s total GPU, 0.34s total wall, 494x 
Pass: Batch: 0.603274ms GPU, 0.52s total GPU, 0.52s total wall, 860x
Run:  [137/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_pure]
Pass: Cold: 0.708913ms GPU, 0.725224ms CPU, 0.25s total GPU, 0.27s total wall, 348x 
Pass: Batch: 0.687627ms GPU, 0.52s total GPU, 0.52s total wall, 758x
Run:  [138/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_pure]
Pass: Cold: 0.627162ms GPU, 0.640709ms CPU, 0.35s total GPU, 0.39s total wall, 564x 
Pass: Batch: 0.625357ms GPU, 0.53s total GPU, 0.53s total wall, 841x
Run:  [139/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.043045ms GPU, 0.059865ms CPU, 0.02s total GPU, 0.04s total wall, 352x 
Pass: Batch: 0.018441ms GPU, 1.19s total GPU, 1.19s total wall, 64752x
Run:  [140/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.041064ms GPU, 0.054356ms CPU, 0.02s total GPU, 0.04s total wall, 412x 
Pass: Batch: 0.015544ms GPU, 1.25s total GPU, 1.25s total wall, 80100x
Run:  [141/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.139652ms GPU, 0.155806ms CPU, 0.07s total GPU, 0.11s total wall, 524x 
Pass: Batch: 0.109883ms GPU, 0.51s total GPU, 0.51s total wall, 4620x
Run:  [142/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.359024ms GPU, 0.372493ms CPU, 0.14s total GPU, 0.17s total wall, 384x 
Pass: Batch: 0.353820ms GPU, 0.53s total GPU, 0.53s total wall, 1500x
Run:  [143/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.166559ms GPU, 0.182538ms CPU, 0.06s total GPU, 0.09s total wall, 390x 
Pass: Batch: 0.140000ms GPU, 0.51s total GPU, 0.51s total wall, 3658x
Run:  [144/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.784921ms GPU, 0.798847ms CPU, 0.24s total GPU, 0.27s total wall, 308x 
Pass: Batch: 0.779380ms GPU, 0.52s total GPU, 0.52s total wall, 669x
Run:  [145/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.200704ms GPU, 0.218896ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.176070ms GPU, 0.51s total GPU, 0.51s total wall, 2897x
Run:  [146/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 0.918151ms GPU, 0.931762ms CPU, 0.28s total GPU, 0.31s total wall, 310x 
Pass: Batch: 0.912767ms GPU, 0.52s total GPU, 0.52s total wall, 575x
Run:  [147/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.371029ms GPU, 0.387036ms CPU, 0.13s total GPU, 0.16s total wall, 358x 
Pass: Batch: 0.347067ms GPU, 0.52s total GPU, 0.52s total wall, 1500x
Run:  [148/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.015769ms GPU, 1.029325ms CPU, 0.33s total GPU, 0.35s total wall, 320x 
Pass: Batch: 1.018878ms GPU, 0.53s total GPU, 0.53s total wall, 520x
Run:  [149/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.621666ms GPU, 0.638048ms CPU, 0.22s total GPU, 0.25s total wall, 358x 
Pass: Batch: 0.599521ms GPU, 0.52s total GPU, 0.52s total wall, 871x
Run:  [150/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.060588ms GPU, 1.074264ms CPU, 0.33s total GPU, 0.35s total wall, 312x 
Pass: Batch: 1.058054ms GPU, 0.52s total GPU, 0.52s total wall, 496x
Run:  [151/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.177394ms GPU, 1.193669ms CPU, 0.53s total GPU, 0.56s total wall, 452x 
Pass: Batch: 1.153022ms GPU, 0.52s total GPU, 0.52s total wall, 453x
Run:  [152/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.089495ms GPU, 1.103030ms CPU, 0.34s total GPU, 0.36s total wall, 312x 
Pass: Batch: 1.089862ms GPU, 0.52s total GPU, 0.52s total wall, 481x
Run:  [153/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.043058ms GPU, 0.059290ms CPU, 0.02s total GPU, 0.04s total wall, 384x 
Pass: Batch: 0.018441ms GPU, 1.17s total GPU, 1.17s total wall, 63585x
Run:  [154/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.040456ms GPU, 0.053941ms CPU, 0.02s total GPU, 0.04s total wall, 400x 
Pass: Batch: 0.017781ms GPU, 1.15s total GPU, 1.15s total wall, 64668x
Run:  [155/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.206794ms GPU, 0.223002ms CPU, 0.08s total GPU, 0.11s total wall, 396x 
Pass: Batch: 0.079953ms GPU, 1.47s total GPU, 1.47s total wall, 18396x
Run:  [156/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.818222ms GPU, 0.831651ms CPU, 0.29s total GPU, 0.31s total wall, 354x 
Pass: Batch: 0.710384ms GPU, 0.51s total GPU, 0.51s total wall, 718x
Run:  [157/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.206605ms GPU, 0.222903ms CPU, 0.09s total GPU, 0.12s total wall, 424x 
Pass: Batch: 0.100322ms GPU, 1.49s total GPU, 1.49s total wall, 14865x
Run:  [158/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 1.071128ms GPU, 1.084612ms CPU, 0.37s total GPU, 0.39s total wall, 342x 
Pass: Batch: 0.983210ms GPU, 0.52s total GPU, 0.52s total wall, 531x
Run:  [159/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.271246ms GPU, 0.287705ms CPU, 0.12s total GPU, 0.16s total wall, 460x 
Pass: Batch: 0.151676ms GPU, 0.50s total GPU, 0.50s total wall, 3323x
Run:  [160/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 1.002513ms GPU, 1.016050ms CPU, 0.37s total GPU, 0.39s total wall, 366x 
Pass: Batch: 0.910817ms GPU, 0.52s total GPU, 0.52s total wall, 570x
Run:  [161/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.398821ms GPU, 0.415206ms CPU, 0.16s total GPU, 0.19s total wall, 406x 
Pass: Batch: 0.288844ms GPU, 0.52s total GPU, 0.52s total wall, 1811x
Run:  [162/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.997617ms GPU, 1.011102ms CPU, 0.35s total GPU, 0.37s total wall, 348x 
Pass: Batch: 0.896922ms GPU, 0.52s total GPU, 0.52s total wall, 583x
Run:  [163/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.610117ms GPU, 0.626379ms CPU, 0.28s total GPU, 0.31s total wall, 452x 
Pass: Batch: 0.501686ms GPU, 0.52s total GPU, 0.52s total wall, 1039x
Run:  [164/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 1.003503ms GPU, 1.017087ms CPU, 0.38s total GPU, 0.41s total wall, 380x 
Pass: Batch: 0.901464ms GPU, 0.52s total GPU, 0.52s total wall, 577x
Run:  [165/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.159026ms GPU, 1.175636ms CPU, 0.60s total GPU, 0.63s total wall, 514x 
Pass: Batch: 1.063907ms GPU, 0.55s total GPU, 0.55s total wall, 514x
Run:  [166/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.008396ms GPU, 1.021916ms CPU, 0.34s total GPU, 0.36s total wall, 336x 
Pass: Batch: 0.918937ms GPU, 0.52s total GPU, 0.52s total wall, 568x
Run:  [167/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.043032ms GPU, 0.058571ms CPU, 0.02s total GPU, 0.04s total wall, 352x 
Pass: Batch: 0.018441ms GPU, 0.87s total GPU, 0.87s total wall, 47127x
Run:  [168/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.040999ms GPU, 0.054612ms CPU, 0.00s total GPU, 0.01s total wall, 52x 
Pass: Batch: 0.015542ms GPU, 1.16s total GPU, 1.16s total wall, 74760x
Run:  [169/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.059555ms GPU, 0.075539ms CPU, 0.02s total GPU, 0.05s total wall, 346x 
Pass: Batch: 0.030740ms GPU, 1.39s total GPU, 1.39s total wall, 45351x
Run:  [170/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.120115ms GPU, 0.133798ms CPU, 0.05s total GPU, 0.09s total wall, 432x 
Pass: Batch: 0.058249ms GPU, 1.10s total GPU, 1.10s total wall, 18918x
Run:  [171/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.069010ms GPU, 0.084729ms CPU, 0.03s total GPU, 0.06s total wall, 400x 
Pass: Batch: 0.045274ms GPU, 1.19s total GPU, 1.19s total wall, 26271x
Run:  [172/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.252448ms GPU, 0.266063ms CPU, 0.17s total GPU, 0.23s total wall, 658x 
Pass: Batch: 0.138598ms GPU, 1.39s total GPU, 1.39s total wall, 10026x
Run:  [173/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.084489ms GPU, 0.100983ms CPU, 0.04s total GPU, 0.08s total wall, 426x 
Pass: Batch: 0.063179ms GPU, 1.49s total GPU, 1.49s total wall, 23595x
Run:  [174/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.312648ms GPU, 0.326118ms CPU, 0.11s total GPU, 0.14s total wall, 350x 
Pass: Batch: 0.192785ms GPU, 0.52s total GPU, 0.52s total wall, 2683x
Run:  [175/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.132926ms GPU, 0.149083ms CPU, 0.05s total GPU, 0.09s total wall, 404x 
Pass: Batch: 0.109147ms GPU, 0.50s total GPU, 0.50s total wall, 4582x
Run:  [176/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.351097ms GPU, 0.364915ms CPU, 0.11s total GPU, 0.14s total wall, 304x 
Pass: Batch: 0.261410ms GPU, 0.53s total GPU, 0.53s total wall, 2039x
Run:  [177/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.209136ms GPU, 0.225354ms CPU, 0.10s total GPU, 0.14s total wall, 468x 
Pass: Batch: 0.184154ms GPU, 0.52s total GPU, 0.52s total wall, 2805x
Run:  [178/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.380531ms GPU, 0.394241ms CPU, 0.12s total GPU, 0.15s total wall, 320x 
Pass: Batch: 0.313123ms GPU, 0.52s total GPU, 0.52s total wall, 1668x
Run:  [179/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.367475ms GPU, 0.383826ms CPU, 0.14s total GPU, 0.18s total wall, 386x 
Pass: Batch: 0.340474ms GPU, 0.52s total GPU, 0.52s total wall, 1525x
Run:  [180/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.391162ms GPU, 0.404892ms CPU, 0.13s total GPU, 0.16s total wall, 326x 
Pass: Batch: 0.354167ms GPU, 0.52s total GPU, 0.52s total wall, 1465x
Run:  [181/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.043025ms GPU, 0.058723ms CPU, 0.01s total GPU, 0.04s total wall, 326x 
Pass: Batch: 0.018441ms GPU, 1.11s total GPU, 1.11s total wall, 60393x
Run:  [182/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.056852ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015501ms GPU, 1.09s total GPU, 1.09s total wall, 70287x
Run:  [183/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.049320ms GPU, 0.066370ms CPU, 0.01s total GPU, 0.04s total wall, 302x 
Pass: Batch: 0.020470ms GPU, 1.41s total GPU, 1.41s total wall, 69105x
Run:  [184/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.040953ms GPU, 0.054214ms CPU, 0.01s total GPU, 0.03s total wall, 306x 
Pass: Batch: 0.015702ms GPU, 1.11s total GPU, 1.11s total wall, 70995x
Run:  [185/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.050783ms GPU, 0.067187ms CPU, 0.02s total GPU, 0.04s total wall, 364x 
Pass: Batch: 0.024404ms GPU, 1.46s total GPU, 1.46s total wall, 59808x
Run:  [186/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054497ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015751ms GPU, 1.16s total GPU, 1.16s total wall, 73644x
Run:  [187/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.051359ms GPU, 0.067533ms CPU, 0.02s total GPU, 0.04s total wall, 350x 
Pass: Batch: 0.026637ms GPU, 1.45s total GPU, 1.45s total wall, 54279x
Run:  [188/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.040916ms GPU, 0.054919ms CPU, 0.01s total GPU, 0.04s total wall, 330x 
Pass: Batch: 0.015756ms GPU, 1.13s total GPU, 1.13s total wall, 71406x
Run:  [189/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.054046ms GPU, 0.070004ms CPU, 0.02s total GPU, 0.04s total wall, 324x 
Pass: Batch: 0.030704ms GPU, 1.46s total GPU, 1.46s total wall, 47487x
Run:  [190/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.055593ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015793ms GPU, 1.14s total GPU, 1.14s total wall, 72135x
Run:  [191/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.057317ms GPU, 0.073308ms CPU, 0.02s total GPU, 0.05s total wall, 398x 
Pass: Batch: 0.032759ms GPU, 1.39s total GPU, 1.39s total wall, 42279x
Run:  [192/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054458ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015772ms GPU, 1.17s total GPU, 1.17s total wall, 74421x
Run:  [193/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.060138ms GPU, 0.075777ms CPU, 0.02s total GPU, 0.04s total wall, 302x 
Pass: Batch: 0.034799ms GPU, 1.44s total GPU, 1.44s total wall, 41253x
Run:  [194/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.040949ms GPU, 0.054501ms CPU, 0.01s total GPU, 0.04s total wall, 360x 
Pass: Batch: 0.015750ms GPU, 1.12s total GPU, 1.12s total wall, 71406x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |           Native_FP64 |   1048576 |    312x | 592.512 us | 0.27% | 578.816 us | 0.19% |   1.812G |    908x | 575.526 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |    488x | 592.979 us | 0.72% | 578.820 us | 0.18% |   1.812G |    910x | 575.494 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |    302x | 592.381 us | 0.24% | 578.627 us | 0.18% |   1.812G |    907x | 575.377 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |     10x | 610.434 us | 0.19% | 595.968 us | 0.00% |   1.759G |    894x | 587.475 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    358x | 613.488 us | 6.85% | 597.216 us | 0.17% |   1.756G |    892x | 587.517 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |     10x | 612.121 us | 0.14% | 598.016 us | 0.00% |   1.753G |    890x | 587.339 us |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |    410x | 619.409 us | 0.90% | 605.389 us | 0.89% |   1.732G |    919x | 554.344 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    310x | 623.509 us | 0.74% | 609.581 us | 0.73% |   1.720G |    943x | 555.335 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    340x | 627.362 us | 0.68% | 613.894 us | 0.65% |   1.708G |    929x | 560.124 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    578x | 631.633 us | 1.27% | 617.409 us | 0.63% |   1.698G |    851x | 613.972 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    504x | 631.742 us | 0.58% | 618.168 us | 0.57% |   1.696G |    853x | 612.859 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    466x | 628.997 us | 0.60% | 614.838 us | 0.56% |   1.705G |    852x | 609.421 us |           0 |    PASS |
|            Random | inline |            uFP64_pure |   1048576 |    360x | 679.473 us | 0.60% | 666.082 us | 0.58% |   1.574G |    855x | 599.053 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_pure |   1048576 |    310x | 678.881 us | 0.54% | 665.301 us | 0.53% |   1.576G |    869x | 597.856 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_pure |   1048576 |    420x | 709.225 us | 0.40% | 695.832 us | 0.38% |   1.507G |    836x | 625.517 us |           0 |    PASS |
|            Random |   call |            uFP64_pure |   1048576 |    802x | 621.644 us | 1.15% | 607.744 us | 1.14% |   1.725G |    859x | 609.307 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_pure |   1048576 |    508x | 625.506 us | 0.51% | 612.116 us | 0.50% |   1.713G |    855x | 607.903 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_pure |   1048576 |    516x | 624.195 us | 0.53% | 610.507 us | 0.50% |   1.718G |    859x | 607.002 us |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    338x | 467.683 us | 1.03% | 454.244 us | 1.05% |   2.308G |   1346x | 380.955 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    584x | 466.722 us | 0.95% | 453.249 us | 0.97% |   2.313G |   1363x | 380.263 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    306x | 470.575 us | 0.91% | 457.126 us | 0.92% |   2.294G |   1347x | 384.983 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    334x | 502.631 us | 0.45% | 489.018 us | 0.40% |   2.144G |   1090x | 480.714 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    310x | 507.950 us | 0.55% | 494.341 us | 0.52% |   2.121G |   1083x | 481.480 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    330x | 503.611 us | 0.59% | 490.099 us | 0.57% |   2.140G |   1093x | 476.160 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    384x |   1.258 ms | 0.44% |   1.244 ms | 0.43% | 842.791M |    423x |   1.241 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    408x |   1.146 ms | 0.14% |   1.132 ms | 0.12% | 926.093M |    466x |   1.126 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    324x | 929.036 us | 0.38% | 915.683 us | 0.35% |   1.145G |    577x | 906.488 us |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    330x |   1.164 ms | 0.36% |   1.150 ms | 0.34% | 911.917M |    457x |   1.145 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    394x |   1.055 ms | 0.17% |   1.042 ms | 0.14% |   1.007G |    503x |   1.039 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    316x | 870.342 us | 0.18% | 856.822 us | 0.13% |   1.224G |    614x | 849.248 us |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    444x | 506.522 us | 1.28% | 493.075 us | 1.29% |   2.127G |   1119x | 469.559 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    358x | 512.110 us | 1.28% | 498.631 us | 1.28% |   2.103G |   1118x | 469.096 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    326x | 504.841 us | 1.94% | 491.319 us | 1.98% |   2.134G |   1086x | 477.755 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    312x | 620.403 us | 0.61% | 606.687 us | 0.56% |   1.728G |    868x | 599.635 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    328x | 619.733 us | 0.96% | 605.854 us | 0.54% |   1.731G |    874x | 598.881 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    350x | 617.907 us | 0.52% | 604.389 us | 0.51% |   1.735G |    881x | 596.742 us |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |    360x | 182.689 us | 0.73% | 169.443 us | 0.53% |   6.188G |   3029x | 166.322 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    378x | 181.967 us | 1.59% | 168.376 us | 0.53% |   6.228G |   3103x | 165.871 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |     52x | 181.645 us | 0.54% | 167.975 us | 0.17% |   6.242G |   9255x | 161.830 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    374x | 395.477 us | 0.69% | 381.903 us | 0.64% |   2.746G |   1413x | 365.661 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    318x | 393.726 us | 0.47% | 380.245 us | 0.43% |   2.758G |   1407x | 365.746 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    338x | 392.386 us | 0.46% | 378.911 us | 0.42% |   2.767G |   1429x | 365.526 us |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |    418x | 429.090 us | 1.12% | 415.641 us | 1.12% |   2.523G |   1347x | 384.555 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    384x | 431.272 us | 1.04% | 417.707 us | 1.06% |   2.510G |   1369x | 384.844 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    358x | 429.299 us | 1.10% | 415.910 us | 1.11% |   2.521G |   1383x | 382.416 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    308x | 576.366 us | 0.47% | 562.469 us | 0.44% |   1.864G |    938x | 558.127 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    312x | 582.817 us | 0.64% | 569.173 us | 0.61% |   1.842G |    926x | 558.666 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    432x | 573.136 us | 0.62% | 559.459 us | 0.59% |   1.874G |    948x | 547.370 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    100x | 111.379 us | 0.57% |  98.328 us | 0.21% |  10.664G |   5283x |  96.049 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    534x | 112.652 us | 1.45% |  99.143 us | 1.02% |  10.576G |   5406x |  95.883 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |     22x | 111.636 us | 0.38% |  98.303 us | 0.01% |  10.667G |   5403x |  93.040 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    302x | 390.627 us | 0.44% | 376.832 us | 0.35% |   2.783G |   1439x | 362.609 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    366x | 390.220 us | 0.44% | 376.787 us | 0.36% |   2.783G |   1436x | 362.684 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    330x | 390.197 us | 0.45% | 376.713 us | 0.36% |   2.783G |   1422x | 362.543 us |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |     10x | 183.622 us | 0.32% | 169.984 us | 0.00% |   6.169G |   3058x | 166.758 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |     42x | 189.256 us | 0.61% | 174.177 us | 0.25% |   6.020G |   3026x | 167.835 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    118x | 189.737 us | 0.50% | 176.440 us | 0.42% |   5.943G |   2964x | 169.010 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    366x | 395.166 us | 0.62% | 381.583 us | 0.57% |   2.748G |   1419x | 365.390 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    324x | 393.985 us | 0.49% | 380.454 us | 0.43% |   2.756G |   1420x | 365.379 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    614x | 392.703 us | 0.48% | 379.080 us | 0.41% |   2.766G |   1430x | 365.247 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    476x | 539.742 us | 0.60% | 526.345 us | 0.61% |   1.992G |   1059x | 490.335 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    386x | 545.827 us | 0.52% | 531.976 us | 0.45% |   1.971G |   1054x | 491.015 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    398x | 543.362 us | 0.45% | 529.959 us | 0.44% |   1.979G |   1066x | 485.134 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |     10x | 564.827 us | 0.21% | 550.912 us | 0.00% |   1.903G |    964x | 543.525 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    438x | 559.853 us | 0.45% | 546.382 us | 0.38% |   1.919G |    967x | 544.641 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    382x | 549.913 us | 0.45% | 536.367 us | 0.37% |   1.955G |    986x | 526.671 us |         442 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    456x |   1.028 ms | 0.65% |   1.014 ms | 0.65% |   1.034G |    569x | 913.376 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    322x |   1.027 ms | 0.73% |   1.013 ms | 0.73% |   1.035G |    571x | 913.248 us |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    416x |   1.077 ms | 0.58% |   1.063 ms | 0.57% | 986.389M |    540x | 963.654 us |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    400x | 997.003 us | 0.30% | 983.413 us | 0.28% |   1.066G |    531x | 979.592 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    316x | 998.055 us | 0.35% | 984.492 us | 0.30% |   1.065G |    533x | 979.578 us |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    336x |   1.053 ms | 0.21% |   1.039 ms | 0.18% |   1.009G |    507x |   1.031 ms |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    420x | 461.149 us | 0.37% | 447.901 us | 0.31% |   2.341G |   1249x | 414.914 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    456x | 461.911 us | 0.45% | 448.400 us | 0.38% |   2.338G |   1242x | 414.689 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    348x | 459.995 us | 0.47% | 446.529 us | 0.42% |   2.348G |   1255x | 410.545 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    364x | 807.464 us | 0.40% | 793.847 us | 0.39% |   1.321G |    676x | 773.228 us |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    352x | 806.414 us | 0.34% | 792.819 us | 0.32% |   1.323G |    661x | 772.403 us |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    384x | 804.217 us | 0.34% | 790.592 us | 0.32% |   1.326G |    676x | 771.548 us |      204580 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    360x | 626.634 us | 0.48% | 613.079 us | 0.44% |   1.710G |    909x | 570.254 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    356x | 630.060 us | 0.42% | 616.372 us | 0.36% |   1.701G |    905x | 571.357 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    364x | 629.466 us | 0.34% | 616.111 us | 0.32% |   1.702G |    909x | 570.425 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    330x | 829.332 us | 0.47% | 815.623 us | 0.46% |   1.286G |    648x | 800.585 us |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    338x | 830.271 us | 0.49% | 816.734 us | 0.48% |   1.284G |    655x | 799.209 us |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    346x | 826.572 us | 0.51% | 813.056 us | 0.50% |   1.290G |    656x | 794.727 us |      425368 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |    486x | 512.002 us | 0.50% | 498.305 us | 0.45% |   2.104G |   1135x | 458.246 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    360x | 398.773 us | 0.63% | 385.077 us | 0.58% |   2.723G |   1482x | 348.660 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    462x |   1.329 ms | 0.67% |   1.315 ms | 0.68% | 797.326M |    462x |   1.309 ms |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |     10x |  56.379 us | 1.96% |  40.960 us | 0.00% |  25.600G | 100083x |   8.878 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    424x |  55.113 us | 2.24% |  41.274 us | 1.82% |  25.405G | 106110x |   8.939 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    384x |  55.292 us | 2.38% |  41.227 us | 1.71% |  25.434G | 101736x |   8.692 us |      931956 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA GeForce RTX 5090

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |       Native_FP64 |   1048576 |     10x |  59.107 us | 1.86% |  43.008 us | 0.00% |  24.381G |  66141x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |     10x |  54.600 us | 0.95% |  40.960 us | 0.00% |  25.600G |  75102x |  15.497 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    352x |  87.636 us | 1.41% |  72.283 us | 1.30% |  14.507G |  11640x |  42.987 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    368x | 214.285 us | 2.23% | 200.910 us | 2.34% |   5.219G |   2604x | 195.958 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |     10x | 112.727 us | 1.50% |  96.256 us | 0.00% |  10.894G |   7188x |  69.598 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    394x | 513.968 us | 0.84% | 500.544 us | 0.84% |   2.095G |   1050x | 496.802 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    366x | 135.305 us | 1.05% | 119.119 us | 0.67% |   8.803G |   5355x |  94.257 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    356x | 590.769 us | 0.48% | 577.213 us | 0.44% |   1.817G |    909x | 575.378 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    320x | 227.239 us | 0.63% | 211.142 us | 0.32% |   4.966G |   2762x | 186.552 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |     22x | 609.401 us | 0.19% | 596.061 us | 0.07% |   1.759G |    881x | 592.290 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    324x | 366.724 us | 0.41% | 350.454 us | 0.21% |   2.992G |   1595x | 325.674 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |     58x | 609.434 us | 0.18% | 596.003 us | 0.05% |   1.759G |    882x | 592.352 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    332x | 644.884 us | 0.20% | 628.545 us | 0.11% |   1.668G |    867x | 602.532 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |     80x | 609.458 us | 0.16% | 595.967 us | 0.05% |   1.759G |    884x | 592.343 us |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    330x |  59.881 us | 2.89% |  43.019 us | 0.94% |  24.375G |  69888x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |     10x |  57.119 us | 1.25% |  40.960 us | 0.00% |  25.600G |  70995x |  15.591 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    524x | 102.077 us | 1.27% |  85.866 us | 0.58% |  12.212G |  25617x |  55.323 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    324x | 246.622 us | 1.18% | 233.203 us | 1.23% |   4.496G |   2224x | 227.238 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |    308x | 117.197 us | 1.17% | 100.556 us | 0.63% |  10.428G |   6870x |  73.710 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    364x | 486.550 us | 0.48% | 472.976 us | 0.47% |   2.217G |   1125x | 463.838 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    418x | 143.413 us | 1.12% | 126.999 us | 0.65% |   8.257G |  14754x | 101.093 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    560x | 532.616 us | 0.31% | 518.744 us | 0.21% |   2.021G |   1023x | 506.777 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    442x | 239.352 us | 2.00% | 222.877 us | 2.04% |   4.705G |   2669x | 195.073 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    322x | 556.154 us | 0.94% | 542.227 us | 0.29% |   1.934G |    983x | 539.139 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    330x | 385.887 us | 0.77% | 369.475 us | 0.69% |   2.838G |   1507x | 346.132 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    358x | 622.169 us | 0.54% | 608.548 us | 0.55% |   1.723G |    875x | 598.916 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    458x | 712.637 us | 1.01% | 696.132 us | 0.98% |   1.506G |    764x | 674.627 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    680x | 635.948 us | 0.83% | 622.271 us | 0.83% |   1.685G |    843x | 620.062 us |       100.00% |           0 |    PASS |
|    compact |       0% |        uFP64_pure |   1048576 |    484x |  59.168 us | 2.13% |  43.036 us | 0.88% |  24.365G |  66408x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |        uFP64_pure |   1048576 |    300x |  54.138 us | 1.44% |  40.919 us | 0.91% |  25.626G |  75330x |  15.581 us |         0.00% |           0 |    PASS |
|    compact |       1% |        uFP64_pure |   1048576 |    440x | 102.359 us | 1.31% |  86.719 us | 1.14% |  12.092G |  25899x |  57.317 us |         1.00% |           0 |    PASS |
|      fused |       1% |        uFP64_pure |   1048576 |    760x | 276.536 us | 1.12% | 262.868 us | 1.09% |   3.989G |   2032x | 255.943 us |         1.00% |           0 |    PASS |
|    compact |       5% |        uFP64_pure |   1048576 |    376x | 118.447 us | 1.20% | 102.194 us | 0.63% |  10.261G |  19863x |  75.546 us |         5.00% |           0 |    PASS |
|      fused |       5% |        uFP64_pure |   1048576 |    862x | 513.211 us | 0.91% | 499.543 us | 0.32% |   2.099G |   1064x | 491.111 us |         5.00% |           0 |    PASS |
|    compact |      10% |        uFP64_pure |   1048576 |    346x | 152.697 us | 0.69% | 137.191 us | 0.39% |   7.643G |   4567x | 112.028 us |        10.00% |           0 |    PASS |
|      fused |      10% |        uFP64_pure |   1048576 |    302x | 557.012 us | 0.30% | 543.093 us | 0.19% |   1.931G |    974x | 536.403 us |        10.00% |           0 |    PASS |
|    compact |      25% |        uFP64_pure |   1048576 |     10x | 252.289 us | 0.37% | 235.520 us | 0.00% |   4.452G |   2454x | 208.181 us |        25.00% |           0 |    PASS |
|      fused |      25% |        uFP64_pure |   1048576 |    422x | 574.475 us | 0.19% | 561.063 us | 0.13% |   1.869G |    945x | 560.201 us |        25.00% |           0 |    PASS |
|    compact |      50% |        uFP64_pure |   1048576 |    398x | 398.727 us | 0.86% | 382.575 us | 0.87% |   2.741G |   1459x | 359.424 us |        50.00% |           0 |    PASS |
|      fused |      50% |        uFP64_pure |   1048576 |    494x | 625.349 us | 0.56% | 611.888 us | 0.56% |   1.714G |    860x | 603.274 us |        50.00% |           0 |    PASS |
|    compact |     100% |        uFP64_pure |   1048576 |    348x | 725.224 us | 0.74% | 708.913 us | 0.69% |   1.479G |    758x | 687.627 us |       100.00% |           0 |    PASS |
|      fused |     100% |        uFP64_pure |   1048576 |    564x | 640.709 us | 0.73% | 627.162 us | 0.73% |   1.672G |    841x | 625.357 us |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    352x |  59.865 us | 2.23% |  43.045 us | 1.03% |  24.360G |  64752x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |    412x |  54.356 us | 1.54% |  41.064 us | 1.10% |  25.535G |  80100x |  15.544 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    524x | 155.806 us | 0.91% | 139.652 us | 0.59% |   7.508G |   4620x | 109.883 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    384x | 372.493 us | 1.44% | 359.024 us | 1.48% |   2.921G |   1500x | 353.820 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    390x | 182.538 us | 0.85% | 166.559 us | 0.59% |   6.296G |   3658x | 140.000 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    308x | 798.847 us | 0.50% | 784.921 us | 0.49% |   1.336G |    669x | 779.380 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |     10x | 218.896 us | 0.15% | 200.704 us | 0.00% |   5.224G |   2897x | 176.070 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    310x | 931.762 us | 0.28% | 918.151 us | 0.26% |   1.142G |    575x | 912.767 us |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    358x | 387.036 us | 0.42% | 371.029 us | 0.28% |   2.826G |   1500x | 347.067 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    320x |   1.029 ms | 0.19% |   1.016 ms | 0.17% |   1.032G |    520x |   1.019 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    358x | 638.048 us | 0.26% | 621.666 us | 0.19% |   1.687G |    871x | 599.521 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    312x |   1.074 ms | 0.26% |   1.061 ms | 0.27% | 988.674M |    496x |   1.058 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    452x |   1.194 ms | 0.22% |   1.177 ms | 0.19% | 890.591M |    453x |   1.153 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    312x |   1.103 ms | 0.37% |   1.089 ms | 0.36% | 962.442M |    481x |   1.090 ms |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    384x |  59.290 us | 2.14% |  43.058 us | 0.92% |  24.353G |  63585x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |    400x |  53.941 us | 2.25% |  40.456 us | 2.22% |  25.919G |  64668x |  17.781 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    396x | 223.002 us | 0.73% | 206.794 us | 0.53% |   5.071G |  18396x |  79.953 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    354x | 831.651 us | 0.92% | 818.222 us | 0.94% |   1.282G |    718x | 710.384 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    424x | 222.903 us | 0.70% | 206.605 us | 0.50% |   5.075G |  14865x | 100.322 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    342x |   1.085 ms | 0.48% |   1.071 ms | 0.48% | 978.945M |    531x | 983.210 us |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    460x | 287.705 us | 0.89% | 271.246 us | 0.84% |   3.866G |   3323x | 151.676 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    366x |   1.016 ms | 0.74% |   1.003 ms | 0.75% |   1.046G |    570x | 910.817 us |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    406x | 415.206 us | 0.43% | 398.821 us | 0.35% |   2.629G |   1811x | 288.844 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    348x |   1.011 ms | 0.61% | 997.617 us | 0.61% |   1.051G |    583x | 896.922 us |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    452x | 626.379 us | 0.81% | 610.117 us | 0.81% |   1.719G |   1039x | 501.686 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    380x |   1.017 ms | 0.69% |   1.004 ms | 0.69% |   1.045G |    577x | 901.464 us |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    514x |   1.176 ms | 1.75% |   1.159 ms | 1.77% | 904.704M |    514x |   1.064 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    336x |   1.022 ms | 0.75% |   1.008 ms | 0.76% |   1.040G |    568x | 918.937 us |       100.00% |        9344 |    FAIL |
|    compact |       0% |    FP32_Expansion |   1048576 |    352x |  58.571 us | 1.62% |  43.032 us | 1.05% |  24.367G |  47127x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |     52x |  54.612 us | 2.58% |  40.999 us | 1.56% |  25.576G |  74760x |  15.542 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    346x |  75.539 us | 1.79% |  59.555 us | 1.83% |  17.607G |  45351x |  30.740 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    432x | 133.798 us | 1.37% | 120.115 us | 1.24% |   8.730G |  18918x |  58.249 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    400x |  84.729 us | 1.94% |  69.010 us | 1.92% |  15.195G |  26271x |  45.274 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    658x | 266.063 us | 0.73% | 252.448 us | 0.69% |   4.154G |  10026x | 138.598 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    426x | 100.983 us | 1.58% |  84.489 us | 1.27% |  12.411G |  23595x |  63.179 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    350x | 326.118 us | 0.62% | 312.648 us | 0.58% |   3.354G |   2683x | 192.785 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    404x | 149.083 us | 1.27% | 132.926 us | 1.07% |   7.888G |   4582x | 109.147 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    304x | 364.915 us | 0.55% | 351.097 us | 0.51% |   2.987G |   2039x | 261.410 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    468x | 225.354 us | 1.21% | 209.136 us | 0.78% |   5.014G |   2805x | 184.154 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    320x | 394.241 us | 0.49% | 380.531 us | 0.44% |   2.756G |   1668x | 313.123 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    386x | 383.826 us | 0.63% | 367.475 us | 0.57% |   2.853G |   1525x | 340.474 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    326x | 404.892 us | 0.58% | 391.162 us | 0.54% |   2.681G |   1465x | 354.167 us |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |    326x |  58.723 us | 1.51% |  43.025 us | 0.85% |  24.371G |  60393x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |     10x |  56.852 us | 1.81% |  40.960 us | 0.00% |  25.600G |  70287x |  15.501 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    302x |  66.370 us | 3.36% |  49.320 us | 1.21% |  21.261G |  69105x |  20.470 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    306x |  54.214 us | 1.29% |  40.953 us | 1.37% |  25.604G |  70995x |  15.702 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    364x |  67.187 us | 7.95% |  50.783 us | 1.58% |  20.648G |  59808x |  24.404 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |     10x |  54.497 us | 0.82% |  40.960 us | 0.00% |  25.600G |  73644x |  15.751 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    350x |  67.533 us | 2.02% |  51.359 us | 1.22% |  20.417G |  54279x |  26.637 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    330x |  54.919 us | 2.78% |  40.916 us | 1.38% |  25.627G |  71406x |  15.756 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    324x |  70.004 us | 1.97% |  54.046 us | 1.88% |  19.402G |  47487x |  30.704 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |     10x |  55.593 us | 2.50% |  40.960 us | 0.00% |  25.600G |  72135x |  15.793 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    398x |  73.308 us | 1.75% |  57.317 us | 1.04% |  18.294G |  42279x |  32.759 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |     10x |  54.458 us | 0.63% |  40.960 us | 0.00% |  25.600G |  74421x |  15.772 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    302x |  75.777 us | 1.64% |  60.138 us | 1.69% |  17.436G |  41253x |  34.799 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |    360x |  54.501 us | 1.78% |  40.949 us | 1.34% |  25.607G |  71406x |  15.750 us |       100.00% |           0 |    PASS |
