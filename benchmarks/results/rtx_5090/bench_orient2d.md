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
Pass: Cold: 0.583930ms GPU, 0.598051ms CPU, 0.27s total GPU, 0.29s total wall, 454x 
Pass: Batch: 0.580953ms GPU, 0.52s total GPU, 0.52s total wall, 899x
Run:  [2/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.583972ms GPU, 0.598039ms CPU, 0.03s total GPU, 0.04s total wall, 56x 
Pass: Batch: 0.580975ms GPU, 0.52s total GPU, 0.52s total wall, 899x
Run:  [3/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.583871ms GPU, 0.597688ms CPU, 0.04s total GPU, 0.04s total wall, 64x 
Pass: Batch: 0.580902ms GPU, 0.52s total GPU, 0.52s total wall, 898x
Run:  [4/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600340ms GPU, 0.615764ms CPU, 0.03s total GPU, 0.03s total wall, 52x 
Pass: Batch: 0.590770ms GPU, 0.52s total GPU, 0.52s total wall, 887x
Run:  [5/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600225ms GPU, 0.614782ms CPU, 0.14s total GPU, 0.16s total wall, 240x 
Pass: Batch: 0.590707ms GPU, 0.52s total GPU, 0.52s total wall, 886x
Run:  [6/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600136ms GPU, 0.614439ms CPU, 0.14s total GPU, 0.15s total wall, 226x 
Pass: Batch: 0.590526ms GPU, 0.52s total GPU, 0.52s total wall, 886x
Run:  [7/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.613177ms GPU, 0.627281ms CPU, 0.23s total GPU, 0.26s total wall, 382x 
Pass: Batch: 0.569118ms GPU, 0.52s total GPU, 0.52s total wall, 915x
Run:  [8/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.620906ms GPU, 0.635312ms CPU, 0.20s total GPU, 0.22s total wall, 328x 
Pass: Batch: 0.569597ms GPU, 0.52s total GPU, 0.52s total wall, 913x
Run:  [9/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.625032ms GPU, 0.638727ms CPU, 0.26s total GPU, 0.28s total wall, 408x 
Pass: Batch: 0.574256ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [10/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.620841ms GPU, 0.635244ms CPU, 0.31s total GPU, 0.35s total wall, 506x 
Pass: Batch: 0.616114ms GPU, 0.53s total GPU, 0.53s total wall, 853x
Run:  [11/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.618895ms GPU, 0.633021ms CPU, 0.33s total GPU, 0.36s total wall, 526x 
Pass: Batch: 0.613785ms GPU, 0.52s total GPU, 0.52s total wall, 854x
Run:  [12/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.616322ms GPU, 0.630492ms CPU, 0.32s total GPU, 0.35s total wall, 512x 
Pass: Batch: 0.611982ms GPU, 0.52s total GPU, 0.52s total wall, 857x
Run:  [13/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_pure]
Pass: Cold: 0.672122ms GPU, 0.685910ms CPU, 0.23s total GPU, 0.25s total wall, 336x 
Pass: Batch: 0.608234ms GPU, 0.52s total GPU, 0.52s total wall, 854x
Run:  [14/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_pure]
Pass: Cold: 0.670981ms GPU, 0.685128ms CPU, 0.21s total GPU, 0.23s total wall, 314x 
Pass: Batch: 0.606381ms GPU, 0.52s total GPU, 0.52s total wall, 859x
Run:  [15/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_pure]
Pass: Cold: 0.699147ms GPU, 0.712791ms CPU, 0.22s total GPU, 0.24s total wall, 320x 
Pass: Batch: 0.628447ms GPU, 0.52s total GPU, 0.52s total wall, 829x
Run:  [16/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_pure]
Pass: Cold: 0.622163ms GPU, 0.636157ms CPU, 0.29s total GPU, 0.32s total wall, 470x 
Pass: Batch: 0.621503ms GPU, 0.53s total GPU, 0.53s total wall, 850x
Run:  [17/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_pure]
Pass: Cold: 0.623771ms GPU, 0.637496ms CPU, 0.28s total GPU, 0.31s total wall, 444x 
Pass: Batch: 0.620266ms GPU, 0.53s total GPU, 0.53s total wall, 851x
Run:  [18/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_pure]
Pass: Cold: 0.624242ms GPU, 0.638272ms CPU, 0.30s total GPU, 0.34s total wall, 488x 
Pass: Batch: 0.621580ms GPU, 0.52s total GPU, 0.52s total wall, 842x
Run:  [19/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.467296ms GPU, 0.481028ms CPU, 0.19s total GPU, 0.22s total wall, 414x 
Pass: Batch: 0.393614ms GPU, 0.52s total GPU, 0.52s total wall, 1313x
Run:  [20/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.468261ms GPU, 0.482031ms CPU, 0.14s total GPU, 0.16s total wall, 308x 
Pass: Batch: 0.393306ms GPU, 0.51s total GPU, 0.51s total wall, 1299x
Run:  [21/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.469982ms GPU, 0.483715ms CPU, 0.14s total GPU, 0.16s total wall, 306x 
Pass: Batch: 0.397196ms GPU, 0.52s total GPU, 0.52s total wall, 1320x
Run:  [22/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.495824ms GPU, 0.509632ms CPU, 0.21s total GPU, 0.24s total wall, 432x 
Pass: Batch: 0.492646ms GPU, 0.52s total GPU, 0.52s total wall, 1054x
Run:  [23/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.500931ms GPU, 0.514545ms CPU, 0.15s total GPU, 0.17s total wall, 306x 
Pass: Batch: 0.492418ms GPU, 0.51s total GPU, 0.51s total wall, 1036x
Run:  [24/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.496753ms GPU, 0.510617ms CPU, 0.16s total GPU, 0.18s total wall, 326x 
Pass: Batch: 0.486985ms GPU, 0.52s total GPU, 0.52s total wall, 1072x
Run:  [25/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.252896ms GPU, 1.266393ms CPU, 0.38s total GPU, 0.40s total wall, 304x 
Pass: Batch: 1.247434ms GPU, 0.52s total GPU, 0.52s total wall, 420x
Run:  [26/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.137394ms GPU, 1.151096ms CPU, 0.35s total GPU, 0.36s total wall, 304x 
Pass: Batch: 1.131636ms GPU, 0.52s total GPU, 0.52s total wall, 459x
Run:  [27/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 0.928293ms GPU, 0.941868ms CPU, 0.28s total GPU, 0.30s total wall, 306x 
Pass: Batch: 0.920702ms GPU, 0.52s total GPU, 0.52s total wall, 567x
Run:  [28/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.169194ms GPU, 1.183048ms CPU, 0.63s total GPU, 0.67s total wall, 540x 
Pass: Batch: 1.168981ms GPU, 0.63s total GPU, 0.63s total wall, 540x
Run:  [29/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.062552ms GPU, 1.076301ms CPU, 0.34s total GPU, 0.36s total wall, 320x 
Pass: Batch: 1.059026ms GPU, 0.52s total GPU, 0.52s total wall, 493x
Run:  [30/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 0.867505ms GPU, 0.881538ms CPU, 0.26s total GPU, 0.28s total wall, 304x 
Pass: Batch: 0.861301ms GPU, 0.52s total GPU, 0.52s total wall, 605x
Run:  [31/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.505108ms GPU, 0.518724ms CPU, 0.17s total GPU, 0.19s total wall, 334x 
Pass: Batch: 0.477929ms GPU, 0.52s total GPU, 0.52s total wall, 1094x
Run:  [32/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.508569ms GPU, 0.522443ms CPU, 0.27s total GPU, 0.30s total wall, 530x 
Pass: Batch: 0.476674ms GPU, 0.52s total GPU, 0.52s total wall, 1097x
Run:  [33/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.503290ms GPU, 0.516938ms CPU, 0.17s total GPU, 0.19s total wall, 328x 
Pass: Batch: 0.485757ms GPU, 0.52s total GPU, 0.52s total wall, 1071x
Run:  [34/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.618475ms GPU, 0.632370ms CPU, 0.28s total GPU, 0.31s total wall, 460x 
Pass: Batch: 0.611865ms GPU, 0.53s total GPU, 0.53s total wall, 860x
Run:  [35/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.617478ms GPU, 0.631422ms CPU, 0.29s total GPU, 0.32s total wall, 476x 
Pass: Batch: 0.610833ms GPU, 0.52s total GPU, 0.52s total wall, 854x
Run:  [36/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.614813ms GPU, 0.628792ms CPU, 0.28s total GPU, 0.31s total wall, 456x 
Pass: Batch: 0.608196ms GPU, 0.52s total GPU, 0.52s total wall, 859x
Run:  [37/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.171744ms GPU, 0.185576ms CPU, 0.05s total GPU, 0.07s total wall, 314x 
Pass: Batch: 0.170306ms GPU, 0.52s total GPU, 0.52s total wall, 3027x
Run:  [38/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.172075ms GPU, 0.185595ms CPU, 0.01s total GPU, 0.01s total wall, 54x 
Pass: Batch: 0.169814ms GPU, 0.51s total GPU, 0.51s total wall, 3029x
Run:  [39/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.167421ms GPU, 0.181339ms CPU, 0.06s total GPU, 0.09s total wall, 370x 
Pass: Batch: 0.163450ms GPU, 0.51s total GPU, 0.51s total wall, 3115x
Run:  [40/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.384416ms GPU, 0.398371ms CPU, 0.15s total GPU, 0.17s total wall, 388x 
Pass: Batch: 0.367589ms GPU, 0.52s total GPU, 0.52s total wall, 1413x
Run:  [41/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.384162ms GPU, 0.398039ms CPU, 0.15s total GPU, 0.18s total wall, 392x 
Pass: Batch: 0.366793ms GPU, 0.51s total GPU, 0.51s total wall, 1401x
Run:  [42/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.379482ms GPU, 0.393306ms CPU, 0.13s total GPU, 0.15s total wall, 330x 
Pass: Batch: 0.365628ms GPU, 0.52s total GPU, 0.52s total wall, 1416x
Run:  [43/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.421535ms GPU, 0.435106ms CPU, 0.14s total GPU, 0.16s total wall, 330x 
Pass: Batch: 0.389023ms GPU, 0.53s total GPU, 0.53s total wall, 1362x
Run:  [44/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.424817ms GPU, 0.438547ms CPU, 0.24s total GPU, 0.27s total wall, 562x 
Pass: Batch: 0.389855ms GPU, 0.53s total GPU, 0.53s total wall, 1353x
Run:  [45/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.420325ms GPU, 0.434102ms CPU, 0.15s total GPU, 0.17s total wall, 346x 
Pass: Batch: 0.384514ms GPU, 0.53s total GPU, 0.53s total wall, 1377x
Run:  [46/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.576021ms GPU, 0.589971ms CPU, 0.23s total GPU, 0.26s total wall, 402x 
Pass: Batch: 0.570166ms GPU, 0.52s total GPU, 0.52s total wall, 916x
Run:  [47/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.576458ms GPU, 0.590193ms CPU, 0.22s total GPU, 0.24s total wall, 378x 
Pass: Batch: 0.569352ms GPU, 0.52s total GPU, 0.52s total wall, 918x
Run:  [48/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.566525ms GPU, 0.580528ms CPU, 0.20s total GPU, 0.22s total wall, 348x 
Pass: Batch: 0.556102ms GPU, 0.51s total GPU, 0.51s total wall, 922x
Run:  [49/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.099268ms GPU, 0.113126ms CPU, 0.04s total GPU, 0.07s total wall, 432x 
Pass: Batch: 0.097953ms GPU, 0.52s total GPU, 0.52s total wall, 5298x
Run:  [50/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.099207ms GPU, 0.113051ms CPU, 0.05s total GPU, 0.07s total wall, 456x 
Pass: Batch: 0.097712ms GPU, 0.53s total GPU, 0.53s total wall, 5389x
Run:  [51/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098304ms GPU, 0.111904ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.094210ms GPU, 0.51s total GPU, 0.51s total wall, 5394x
Run:  [52/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.377266ms GPU, 0.391139ms CPU, 0.12s total GPU, 0.14s total wall, 326x 
Pass: Batch: 0.362893ms GPU, 0.52s total GPU, 0.52s total wall, 1430x
Run:  [53/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.377058ms GPU, 0.390657ms CPU, 0.12s total GPU, 0.14s total wall, 308x 
Pass: Batch: 0.362833ms GPU, 0.52s total GPU, 0.52s total wall, 1430x
Run:  [54/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.377009ms GPU, 0.390925ms CPU, 0.11s total GPU, 0.13s total wall, 302x 
Pass: Batch: 0.362824ms GPU, 0.52s total GPU, 0.52s total wall, 1427x
Run:  [55/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.171193ms GPU, 0.184487ms CPU, 0.05s total GPU, 0.07s total wall, 308x 
Pass: Batch: 0.169488ms GPU, 0.52s total GPU, 0.52s total wall, 3052x
Run:  [56/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.173783ms GPU, 0.187351ms CPU, 0.06s total GPU, 0.08s total wall, 344x 
Pass: Batch: 0.170135ms GPU, 0.52s total GPU, 0.52s total wall, 3035x
Run:  [57/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.176520ms GPU, 0.190015ms CPU, 0.06s total GPU, 0.08s total wall, 324x 
Pass: Batch: 0.171194ms GPU, 0.51s total GPU, 0.51s total wall, 2962x
Run:  [58/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.383480ms GPU, 0.397420ms CPU, 0.15s total GPU, 0.18s total wall, 402x 
Pass: Batch: 0.365355ms GPU, 0.52s total GPU, 0.52s total wall, 1416x
Run:  [59/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.381508ms GPU, 0.395297ms CPU, 0.14s total GPU, 0.17s total wall, 374x 
Pass: Batch: 0.365328ms GPU, 0.52s total GPU, 0.52s total wall, 1423x
Run:  [60/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.379310ms GPU, 0.393439ms CPU, 0.13s total GPU, 0.15s total wall, 338x 
Pass: Batch: 0.365261ms GPU, 0.52s total GPU, 0.52s total wall, 1424x
Run:  [61/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.530819ms GPU, 0.544689ms CPU, 0.20s total GPU, 0.22s total wall, 370x 
Pass: Batch: 0.497379ms GPU, 0.52s total GPU, 0.52s total wall, 1045x
Run:  [62/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.536642ms GPU, 0.550485ms CPU, 0.17s total GPU, 0.19s total wall, 310x 
Pass: Batch: 0.498133ms GPU, 0.52s total GPU, 0.52s total wall, 1041x
Run:  [63/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.533188ms GPU, 0.546813ms CPU, 0.20s total GPU, 0.22s total wall, 370x 
Pass: Batch: 0.491585ms GPU, 0.51s total GPU, 0.51s total wall, 1046x
Run:  [64/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.560987ms GPU, 0.574929ms CPU, 0.29s total GPU, 0.32s total wall, 516x 
Pass: Batch: 0.556015ms GPU, 0.52s total GPU, 0.52s total wall, 943x
Run:  [65/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.560517ms GPU, 0.574256ms CPU, 0.29s total GPU, 0.32s total wall, 518x 
Pass: Batch: 0.555318ms GPU, 0.52s total GPU, 0.52s total wall, 940x
Run:  [66/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.545317ms GPU, 0.559016ms CPU, 0.26s total GPU, 0.29s total wall, 474x 
Pass: Batch: 0.539361ms GPU, 0.52s total GPU, 0.52s total wall, 963x
Run:  [67/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.025885ms GPU, 1.039556ms CPU, 0.32s total GPU, 0.34s total wall, 314x 
Pass: Batch: 0.925694ms GPU, 0.52s total GPU, 0.52s total wall, 561x
Run:  [68/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.025380ms GPU, 1.039171ms CPU, 0.42s total GPU, 0.44s total wall, 408x 
Pass: Batch: 0.925875ms GPU, 0.52s total GPU, 0.52s total wall, 559x
Run:  [69/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.075811ms GPU, 1.089458ms CPU, 0.36s total GPU, 0.38s total wall, 332x 
Pass: Batch: 0.976183ms GPU, 0.52s total GPU, 0.52s total wall, 533x
Run:  [70/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.004440ms GPU, 1.018227ms CPU, 0.41s total GPU, 0.43s total wall, 404x 
Pass: Batch: 1.001899ms GPU, 0.52s total GPU, 0.52s total wall, 521x
Run:  [71/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.006135ms GPU, 1.019915ms CPU, 0.36s total GPU, 0.38s total wall, 358x 
Pass: Batch: 1.001741ms GPU, 0.52s total GPU, 0.52s total wall, 521x
Run:  [72/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.052450ms GPU, 1.066362ms CPU, 0.33s total GPU, 0.35s total wall, 314x 
Pass: Batch: 1.045814ms GPU, 0.52s total GPU, 0.52s total wall, 499x
Run:  [73/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.451907ms GPU, 0.465657ms CPU, 0.15s total GPU, 0.17s total wall, 322x 
Pass: Batch: 0.420697ms GPU, 0.52s total GPU, 0.52s total wall, 1236x
Run:  [74/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.452252ms GPU, 0.465936ms CPU, 0.19s total GPU, 0.22s total wall, 426x 
Pass: Batch: 0.420386ms GPU, 0.52s total GPU, 0.52s total wall, 1238x
Run:  [75/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.449169ms GPU, 0.462900ms CPU, 0.15s total GPU, 0.17s total wall, 324x 
Pass: Batch: 0.415734ms GPU, 0.52s total GPU, 0.52s total wall, 1247x
Run:  [76/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.803336ms GPU, 0.817384ms CPU, 0.30s total GPU, 0.32s total wall, 372x 
Pass: Batch: 0.785465ms GPU, 0.52s total GPU, 0.52s total wall, 664x
Run:  [77/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.802242ms GPU, 0.816175ms CPU, 0.29s total GPU, 0.32s total wall, 364x 
Pass: Batch: 0.784267ms GPU, 0.52s total GPU, 0.52s total wall, 658x
Run:  [78/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.792943ms GPU, 0.806767ms CPU, 0.27s total GPU, 0.30s total wall, 346x 
Pass: Batch: 0.772598ms GPU, 0.52s total GPU, 0.52s total wall, 669x
Run:  [79/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.620038ms GPU, 0.633590ms CPU, 0.31s total GPU, 0.34s total wall, 492x 
Pass: Batch: 0.578722ms GPU, 0.52s total GPU, 0.52s total wall, 895x
Run:  [80/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.622079ms GPU, 0.635999ms CPU, 0.23s total GPU, 0.25s total wall, 368x 
Pass: Batch: 0.578535ms GPU, 0.52s total GPU, 0.52s total wall, 896x
Run:  [81/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.621632ms GPU, 0.635368ms CPU, 0.24s total GPU, 0.26s total wall, 384x 
Pass: Batch: 0.577603ms GPU, 0.52s total GPU, 0.52s total wall, 896x
Run:  [82/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.827672ms GPU, 0.841559ms CPU, 0.25s total GPU, 0.27s total wall, 306x 
Pass: Batch: 0.813867ms GPU, 0.52s total GPU, 0.52s total wall, 639x
Run:  [83/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.828053ms GPU, 0.841865ms CPU, 0.26s total GPU, 0.28s total wall, 310x 
Pass: Batch: 0.813358ms GPU, 0.52s total GPU, 0.52s total wall, 640x
Run:  [84/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.824406ms GPU, 0.838300ms CPU, 0.32s total GPU, 0.35s total wall, 390x 
Pass: Batch: 0.808023ms GPU, 0.51s total GPU, 0.51s total wall, 637x
Run:  [85/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.498605ms GPU, 0.512486ms CPU, 0.22s total GPU, 0.26s total wall, 446x 
Pass: Batch: 0.459822ms GPU, 0.52s total GPU, 0.52s total wall, 1132x
Run:  [86/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.387244ms GPU, 0.401173ms CPU, 0.13s total GPU, 0.16s total wall, 340x 
Pass: Batch: 0.352454ms GPU, 0.52s total GPU, 0.52s total wall, 1478x
Run:  [87/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.314869ms GPU, 1.328608ms CPU, 0.45s total GPU, 0.49s total wall, 346x 
Pass: Batch: 1.309057ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [88/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [89/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [90/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [91/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041250ms GPU, 0.055057ms CPU, 0.00s total GPU, 0.01s total wall, 106x 
Pass: Batch: 0.008995ms GPU, 0.93s total GPU, 0.93s total wall, 103224x
Run:  [92/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041214ms GPU, 0.055783ms CPU, 0.01s total GPU, 0.03s total wall, 304x 
Pass: Batch: 0.009052ms GPU, 0.89s total GPU, 0.89s total wall, 97899x
Run:  [93/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.056726ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.008800ms GPU, 0.91s total GPU, 0.91s total wall, 103440x
Run:  [94/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [95/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [96/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [97/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.043038ms GPU, 0.058885ms CPU, 0.02s total GPU, 0.05s total wall, 396x 
Pass: Batch: 0.018441ms GPU, 1.18s total GPU, 1.18s total wall, 63747x
Run:  [98/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.040960ms GPU, 0.054998ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015512ms GPU, 1.14s total GPU, 1.14s total wall, 73425x
Run:  [99/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.072292ms GPU, 0.088434ms CPU, 0.02s total GPU, 0.04s total wall, 320x 
Pass: Batch: 0.042987ms GPU, 0.51s total GPU, 0.51s total wall, 11798x
Run:  [100/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.200742ms GPU, 0.214521ms CPU, 0.10s total GPU, 0.13s total wall, 482x 
Pass: Batch: 0.197016ms GPU, 0.51s total GPU, 0.51s total wall, 2599x
Run:  [101/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.096256ms GPU, 0.113082ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.069604ms GPU, 0.51s total GPU, 0.51s total wall, 7385x
Run:  [102/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.503137ms GPU, 0.516817ms CPU, 0.16s total GPU, 0.18s total wall, 314x 
Pass: Batch: 0.499772ms GPU, 0.52s total GPU, 0.52s total wall, 1050x
Run:  [103/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.119687ms GPU, 0.135734ms CPU, 0.04s total GPU, 0.06s total wall, 336x 
Pass: Batch: 0.094644ms GPU, 0.51s total GPU, 0.51s total wall, 5413x
Run:  [104/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.580614ms GPU, 0.594521ms CPU, 0.19s total GPU, 0.21s total wall, 322x 
Pass: Batch: 0.578787ms GPU, 0.52s total GPU, 0.52s total wall, 904x
Run:  [105/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.212182ms GPU, 0.228791ms CPU, 0.08s total GPU, 0.11s total wall, 400x 
Pass: Batch: 0.188329ms GPU, 0.51s total GPU, 0.51s total wall, 2712x
Run:  [106/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.598814ms GPU, 0.612354ms CPU, 0.22s total GPU, 0.24s total wall, 362x 
Pass: Batch: 0.595569ms GPU, 0.52s total GPU, 0.52s total wall, 878x
Run:  [107/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.351588ms GPU, 0.368161ms CPU, 0.19s total GPU, 0.22s total wall, 528x 
Pass: Batch: 0.327570ms GPU, 0.52s total GPU, 0.52s total wall, 1587x
Run:  [108/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.598975ms GPU, 0.612491ms CPU, 0.24s total GPU, 0.27s total wall, 406x 
Pass: Batch: 0.595605ms GPU, 0.52s total GPU, 0.52s total wall, 877x
Run:  [109/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.628610ms GPU, 0.645177ms CPU, 0.33s total GPU, 0.36s total wall, 524x 
Pass: Batch: 0.602834ms GPU, 0.52s total GPU, 0.52s total wall, 868x
Run:  [110/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.596126ms GPU, 0.609596ms CPU, 0.02s total GPU, 0.02s total wall, 26x 
Pass: Batch: 0.592545ms GPU, 0.52s total GPU, 0.52s total wall, 884x
Run:  [111/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.043040ms GPU, 0.059837ms CPU, 0.02s total GPU, 0.05s total wall, 420x 
Pass: Batch: 0.018441ms GPU, 1.18s total GPU, 1.18s total wall, 64161x
Run:  [112/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.040960ms GPU, 0.055369ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015603ms GPU, 1.15s total GPU, 1.15s total wall, 73644x
Run:  [113/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.085785ms GPU, 0.103147ms CPU, 0.03s total GPU, 0.05s total wall, 350x 
Pass: Batch: 0.055323ms GPU, 1.47s total GPU, 1.47s total wall, 26511x
Run:  [114/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.232876ms GPU, 0.246668ms CPU, 0.07s total GPU, 0.10s total wall, 306x 
Pass: Batch: 0.225994ms GPU, 0.51s total GPU, 0.51s total wall, 2274x
Run:  [115/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.100352ms GPU, 0.117341ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.073542ms GPU, 0.50s total GPU, 0.50s total wall, 6824x
Run:  [116/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.470511ms GPU, 0.484444ms CPU, 0.15s total GPU, 0.17s total wall, 310x 
Pass: Batch: 0.460923ms GPU, 0.51s total GPU, 0.51s total wall, 1109x
Run:  [117/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.126938ms GPU, 0.143818ms CPU, 0.04s total GPU, 0.06s total wall, 330x 
Pass: Batch: 0.101059ms GPU, 1.50s total GPU, 1.50s total wall, 14838x
Run:  [118/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.517501ms GPU, 0.531298ms CPU, 0.16s total GPU, 0.19s total wall, 306x 
Pass: Batch: 0.510144ms GPU, 0.52s total GPU, 0.52s total wall, 1023x
Run:  [119/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.224051ms GPU, 0.240582ms CPU, 0.09s total GPU, 0.11s total wall, 384x 
Pass: Batch: 0.198187ms GPU, 0.53s total GPU, 0.53s total wall, 2672x
Run:  [120/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.549056ms GPU, 0.563032ms CPU, 0.21s total GPU, 0.24s total wall, 374x 
Pass: Batch: 0.544294ms GPU, 0.52s total GPU, 0.52s total wall, 958x
Run:  [121/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.370848ms GPU, 0.387336ms CPU, 0.12s total GPU, 0.14s total wall, 314x 
Pass: Batch: 0.350863ms GPU, 0.52s total GPU, 0.52s total wall, 1491x
Run:  [122/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 0.615554ms GPU, 0.629590ms CPU, 0.31s total GPU, 0.35s total wall, 508x 
Pass: Batch: 0.607233ms GPU, 0.52s total GPU, 0.52s total wall, 860x
Run:  [123/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.704270ms GPU, 0.721013ms CPU, 0.36s total GPU, 0.40s total wall, 514x 
Pass: Batch: 0.684151ms GPU, 0.52s total GPU, 0.52s total wall, 763x
Run:  [124/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.629048ms GPU, 0.642980ms CPU, 0.30s total GPU, 0.33s total wall, 482x 
Pass: Batch: 0.626935ms GPU, 0.52s total GPU, 0.52s total wall, 836x
Run:  [125/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_pure]
Pass: Cold: 0.043044ms GPU, 0.058985ms CPU, 0.01s total GPU, 0.04s total wall, 334x 
Pass: Batch: 0.018441ms GPU, 1.20s total GPU, 1.20s total wall, 65007x
Run:  [126/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_pure]
Pass: Cold: 0.041049ms GPU, 0.054684ms CPU, 0.01s total GPU, 0.03s total wall, 300x 
Pass: Batch: 0.017805ms GPU, 1.20s total GPU, 1.20s total wall, 67497x
Run:  [127/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_pure]
Pass: Cold: 0.087410ms GPU, 0.104477ms CPU, 0.03s total GPU, 0.05s total wall, 310x 
Pass: Batch: 0.057340ms GPU, 1.46s total GPU, 1.46s total wall, 25473x
Run:  [128/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_pure]
Pass: Cold: 0.307836ms GPU, 0.321680ms CPU, 0.20s total GPU, 0.26s total wall, 654x 
Pass: Batch: 0.301552ms GPU, 0.52s total GPU, 0.52s total wall, 1718x
Run:  [129/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_pure]
Pass: Cold: 0.102354ms GPU, 0.119187ms CPU, 0.04s total GPU, 0.06s total wall, 348x 
Pass: Batch: 0.075658ms GPU, 0.51s total GPU, 0.51s total wall, 6774x
Run:  [130/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_pure]
Pass: Cold: 0.580258ms GPU, 0.594101ms CPU, 0.18s total GPU, 0.21s total wall, 316x 
Pass: Batch: 0.572410ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [131/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_pure]
Pass: Cold: 0.138095ms GPU, 0.154806ms CPU, 0.04s total GPU, 0.06s total wall, 314x 
Pass: Batch: 0.112651ms GPU, 0.51s total GPU, 0.51s total wall, 4496x
Run:  [132/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_pure]
Pass: Cold: 0.610462ms GPU, 0.624682ms CPU, 0.02s total GPU, 0.02s total wall, 26x 
Pass: Batch: 0.602002ms GPU, 0.52s total GPU, 0.52s total wall, 869x
Run:  [133/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_pure]
Pass: Cold: 0.235566ms GPU, 0.252264ms CPU, 0.13s total GPU, 0.16s total wall, 532x 
Pass: Batch: 0.210647ms GPU, 0.51s total GPU, 0.51s total wall, 2444x
Run:  [134/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_pure]
Pass: Cold: 0.621270ms GPU, 0.635025ms CPU, 0.16s total GPU, 0.18s total wall, 254x 
Pass: Batch: 0.615485ms GPU, 0.52s total GPU, 0.52s total wall, 851x
Run:  [135/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_pure]
Pass: Cold: 0.385978ms GPU, 0.402555ms CPU, 0.13s total GPU, 0.16s total wall, 348x 
Pass: Batch: 0.366483ms GPU, 0.52s total GPU, 0.52s total wall, 1431x
Run:  [136/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_pure]
Pass: Cold: 0.646771ms GPU, 0.660498ms CPU, 0.25s total GPU, 0.28s total wall, 392x 
Pass: Batch: 0.641697ms GPU, 0.52s total GPU, 0.52s total wall, 813x
Run:  [137/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_pure]
Pass: Cold: 0.721371ms GPU, 0.737770ms CPU, 0.23s total GPU, 0.25s total wall, 320x 
Pass: Batch: 0.705315ms GPU, 0.52s total GPU, 0.52s total wall, 742x
Run:  [138/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_pure]
Pass: Cold: 0.663933ms GPU, 0.677967ms CPU, 0.33s total GPU, 0.36s total wall, 496x 
Pass: Batch: 0.664637ms GPU, 0.52s total GPU, 0.52s total wall, 787x
Run:  [139/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.043060ms GPU, 0.060618ms CPU, 0.01s total GPU, 0.02s total wall, 172x 
Pass: Batch: 0.018441ms GPU, 1.23s total GPU, 1.23s total wall, 66948x
Run:  [140/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.040960ms GPU, 0.054758ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015555ms GPU, 1.16s total GPU, 1.16s total wall, 74760x
Run:  [141/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.139688ms GPU, 0.156220ms CPU, 0.05s total GPU, 0.07s total wall, 352x 
Pass: Batch: 0.110537ms GPU, 0.52s total GPU, 0.52s total wall, 4673x
Run:  [142/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.359380ms GPU, 0.373361ms CPU, 0.12s total GPU, 0.15s total wall, 334x 
Pass: Batch: 0.354261ms GPU, 0.51s total GPU, 0.51s total wall, 1444x
Run:  [143/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.166831ms GPU, 0.183521ms CPU, 0.07s total GPU, 0.09s total wall, 402x 
Pass: Batch: 0.140068ms GPU, 0.51s total GPU, 0.51s total wall, 3664x
Run:  [144/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.785859ms GPU, 0.799579ms CPU, 0.29s total GPU, 0.33s total wall, 374x 
Pass: Batch: 0.779536ms GPU, 0.52s total GPU, 0.52s total wall, 673x
Run:  [145/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.201143ms GPU, 0.217692ms CPU, 0.09s total GPU, 0.12s total wall, 452x 
Pass: Batch: 0.177110ms GPU, 0.51s total GPU, 0.51s total wall, 2905x
Run:  [146/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 0.928481ms GPU, 0.942210ms CPU, 0.59s total GPU, 0.65s total wall, 636x 
Pass: Batch: 0.914962ms GPU, 0.58s total GPU, 0.58s total wall, 636x
Run:  [147/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.371788ms GPU, 0.388341ms CPU, 0.12s total GPU, 0.15s total wall, 332x 
Pass: Batch: 0.349020ms GPU, 0.52s total GPU, 0.52s total wall, 1494x
Run:  [148/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.030117ms GPU, 1.043913ms CPU, 0.31s total GPU, 0.34s total wall, 304x 
Pass: Batch: 1.024311ms GPU, 0.52s total GPU, 0.52s total wall, 510x
Run:  [149/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.625719ms GPU, 0.642420ms CPU, 0.22s total GPU, 0.24s total wall, 352x 
Pass: Batch: 0.601395ms GPU, 0.52s total GPU, 0.52s total wall, 867x
Run:  [150/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.064667ms GPU, 1.078494ms CPU, 0.33s total GPU, 0.35s total wall, 308x 
Pass: Batch: 1.059533ms GPU, 0.52s total GPU, 0.52s total wall, 493x
Run:  [151/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.180744ms GPU, 1.197148ms CPU, 0.38s total GPU, 0.40s total wall, 318x 
Pass: Batch: 1.162851ms GPU, 0.52s total GPU, 0.52s total wall, 449x
Run:  [152/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.104169ms GPU, 1.118138ms CPU, 0.47s total GPU, 0.50s total wall, 430x 
Pass: Batch: 1.101975ms GPU, 0.52s total GPU, 0.52s total wall, 474x
Run:  [153/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.043061ms GPU, 0.059773ms CPU, 0.02s total GPU, 0.06s total wall, 484x 
Pass: Batch: 0.018441ms GPU, 1.11s total GPU, 1.11s total wall, 60099x
Run:  [154/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.040530ms GPU, 0.054326ms CPU, 0.01s total GPU, 0.04s total wall, 338x 
Pass: Batch: 0.017791ms GPU, 1.16s total GPU, 1.16s total wall, 64923x
Run:  [155/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.207127ms GPU, 0.223883ms CPU, 0.09s total GPU, 0.11s total wall, 412x 
Pass: Batch: 0.080274ms GPU, 1.49s total GPU, 1.49s total wall, 18576x
Run:  [156/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.820364ms GPU, 0.834594ms CPU, 0.29s total GPU, 0.31s total wall, 352x 
Pass: Batch: 0.712224ms GPU, 0.52s total GPU, 0.52s total wall, 726x
Run:  [157/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.207089ms GPU, 0.223581ms CPU, 0.07s total GPU, 0.09s total wall, 332x 
Pass: Batch: 0.100335ms GPU, 0.51s total GPU, 0.51s total wall, 5059x
Run:  [158/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 1.071543ms GPU, 1.085302ms CPU, 0.35s total GPU, 0.37s total wall, 322x 
Pass: Batch: 0.983551ms GPU, 0.52s total GPU, 0.52s total wall, 533x
Run:  [159/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.273431ms GPU, 0.290139ms CPU, 0.09s total GPU, 0.11s total wall, 338x 
Pass: Batch: 0.151776ms GPU, 0.50s total GPU, 0.50s total wall, 3321x
Run:  [160/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 1.003726ms GPU, 1.017341ms CPU, 0.34s total GPU, 0.36s total wall, 338x 
Pass: Batch: 0.912208ms GPU, 0.53s total GPU, 0.53s total wall, 577x
Run:  [161/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.399333ms GPU, 0.415884ms CPU, 0.14s total GPU, 0.17s total wall, 362x 
Pass: Batch: 0.290634ms GPU, 0.52s total GPU, 0.52s total wall, 1802x
Run:  [162/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 1.001403ms GPU, 1.015030ms CPU, 0.36s total GPU, 0.38s total wall, 358x 
Pass: Batch: 0.899992ms GPU, 0.52s total GPU, 0.52s total wall, 581x
Run:  [163/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.613928ms GPU, 0.630895ms CPU, 0.26s total GPU, 0.29s total wall, 430x 
Pass: Batch: 0.506371ms GPU, 1.50s total GPU, 1.50s total wall, 2958x
Run:  [164/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 1.004229ms GPU, 1.017933ms CPU, 0.40s total GPU, 0.42s total wall, 396x 
Pass: Batch: 0.905645ms GPU, 0.52s total GPU, 0.52s total wall, 577x
Run:  [165/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.163700ms GPU, 1.180586ms CPU, 0.46s total GPU, 0.49s total wall, 396x 
Pass: Batch: 1.065595ms GPU, 0.52s total GPU, 0.52s total wall, 490x
Run:  [166/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.020063ms GPU, 1.033869ms CPU, 0.60s total GPU, 0.64s total wall, 588x 
Pass: Batch: 0.929000ms GPU, 0.55s total GPU, 0.55s total wall, 588x
Run:  [167/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.043042ms GPU, 0.059896ms CPU, 0.02s total GPU, 0.05s total wall, 444x 
Pass: Batch: 0.018441ms GPU, 1.26s total GPU, 1.26s total wall, 68340x
Run:  [168/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.041041ms GPU, 0.056864ms CPU, 0.00s total GPU, 0.01s total wall, 76x 
Pass: Batch: 0.015547ms GPU, 1.18s total GPU, 1.18s total wall, 76026x
Run:  [169/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.059532ms GPU, 0.076615ms CPU, 0.02s total GPU, 0.05s total wall, 382x 
Pass: Batch: 0.030741ms GPU, 1.39s total GPU, 1.39s total wall, 45102x
Run:  [170/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.120180ms GPU, 0.134065ms CPU, 0.06s total GPU, 0.10s total wall, 490x 
Pass: Batch: 0.058250ms GPU, 1.12s total GPU, 1.12s total wall, 19167x
Run:  [171/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.068943ms GPU, 0.085419ms CPU, 0.02s total GPU, 0.05s total wall, 342x 
Pass: Batch: 0.045360ms GPU, 1.44s total GPU, 1.44s total wall, 31731x
Run:  [172/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.252403ms GPU, 0.266482ms CPU, 0.08s total GPU, 0.11s total wall, 320x 
Pass: Batch: 0.138612ms GPU, 1.38s total GPU, 1.38s total wall, 9936x
Run:  [173/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.084362ms GPU, 0.101497ms CPU, 0.04s total GPU, 0.08s total wall, 436x 
Pass: Batch: 0.063170ms GPU, 1.47s total GPU, 1.47s total wall, 23262x
Run:  [174/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.312560ms GPU, 0.326337ms CPU, 0.13s total GPU, 0.17s total wall, 412x 
Pass: Batch: 0.192768ms GPU, 0.51s total GPU, 0.51s total wall, 2659x
Run:  [175/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.132937ms GPU, 0.149469ms CPU, 0.06s total GPU, 0.11s total wall, 462x 
Pass: Batch: 0.109097ms GPU, 1.49s total GPU, 1.49s total wall, 13641x
Run:  [176/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.351056ms GPU, 0.365066ms CPU, 0.12s total GPU, 0.15s total wall, 338x 
Pass: Batch: 0.261370ms GPU, 0.53s total GPU, 0.53s total wall, 2030x
Run:  [177/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.209702ms GPU, 0.226283ms CPU, 0.07s total GPU, 0.09s total wall, 310x 
Pass: Batch: 0.184255ms GPU, 0.51s total GPU, 0.51s total wall, 2755x
Run:  [178/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.380587ms GPU, 0.394616ms CPU, 0.12s total GPU, 0.15s total wall, 308x 
Pass: Batch: 0.313899ms GPU, 0.53s total GPU, 0.53s total wall, 1679x
Run:  [179/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.368570ms GPU, 0.385387ms CPU, 0.17s total GPU, 0.22s total wall, 472x 
Pass: Batch: 0.340902ms GPU, 0.51s total GPU, 0.51s total wall, 1510x
Run:  [180/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.391964ms GPU, 0.405948ms CPU, 0.13s total GPU, 0.16s total wall, 324x 
Pass: Batch: 0.357172ms GPU, 0.52s total GPU, 0.52s total wall, 1448x
Run:  [181/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.042998ms GPU, 0.058802ms CPU, 0.01s total GPU, 0.03s total wall, 302x 
Pass: Batch: 0.018441ms GPU, 1.19s total GPU, 1.19s total wall, 64329x
Run:  [182/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.040909ms GPU, 0.055505ms CPU, 0.00s total GPU, 0.00s total wall, 40x 
Pass: Batch: 0.015509ms GPU, 1.21s total GPU, 1.21s total wall, 77826x
Run:  [183/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.049304ms GPU, 0.065158ms CPU, 0.02s total GPU, 0.04s total wall, 314x 
Pass: Batch: 0.020470ms GPU, 1.40s total GPU, 1.40s total wall, 68340x
Run:  [184/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054683ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015717ms GPU, 1.14s total GPU, 1.14s total wall, 72243x
Run:  [185/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.050872ms GPU, 0.066963ms CPU, 0.02s total GPU, 0.05s total wall, 464x 
Pass: Batch: 0.024479ms GPU, 1.37s total GPU, 1.37s total wall, 55941x
Run:  [186/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.055020ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015759ms GPU, 1.14s total GPU, 1.14s total wall, 72030x
Run:  [187/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.051372ms GPU, 0.067501ms CPU, 0.02s total GPU, 0.04s total wall, 334x 
Pass: Batch: 0.026638ms GPU, 1.37s total GPU, 1.37s total wall, 51291x
Run:  [188/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.040919ms GPU, 0.054274ms CPU, 0.01s total GPU, 0.03s total wall, 304x 
Pass: Batch: 0.015780ms GPU, 1.15s total GPU, 1.15s total wall, 73098x
Run:  [189/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.054041ms GPU, 0.070080ms CPU, 0.02s total GPU, 0.05s total wall, 382x 
Pass: Batch: 0.030705ms GPU, 1.45s total GPU, 1.45s total wall, 47127x
Run:  [190/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.056784ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015801ms GPU, 0.96s total GPU, 0.96s total wall, 60540x
Run:  [191/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.057365ms GPU, 0.073900ms CPU, 0.02s total GPU, 0.04s total wall, 354x 
Pass: Batch: 0.032757ms GPU, 1.37s total GPU, 1.37s total wall, 41673x
Run:  [192/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.055133ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015779ms GPU, 1.12s total GPU, 1.12s total wall, 70893x
Run:  [193/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.060173ms GPU, 0.077611ms CPU, 0.02s total GPU, 0.05s total wall, 402x 
Pass: Batch: 0.034799ms GPU, 1.38s total GPU, 1.38s total wall, 39792x
Run:  [194/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.056734ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015765ms GPU, 1.10s total GPU, 1.10s total wall, 69888x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |           Native_FP64 |   1048576 |    454x | 598.051 us | 0.25% | 583.930 us | 0.12% |   1.796G |    899x | 580.953 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |     56x | 598.039 us | 0.21% | 583.972 us | 0.12% |   1.796G |    899x | 580.975 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |     64x | 597.688 us | 0.21% | 583.871 us | 0.10% |   1.796G |    898x | 580.902 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |     52x | 615.764 us | 0.23% | 600.340 us | 0.12% |   1.747G |    887x | 590.770 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    240x | 614.782 us | 0.28% | 600.225 us | 0.11% |   1.747G |    886x | 590.707 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    226x | 614.439 us | 0.21% | 600.136 us | 0.09% |   1.747G |    886x | 590.526 us |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |    382x | 627.281 us | 0.96% | 613.177 us | 0.98% |   1.710G |    915x | 569.118 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    328x | 635.312 us | 0.84% | 620.906 us | 0.82% |   1.689G |    913x | 569.597 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    408x | 638.727 us | 0.76% | 625.032 us | 0.79% |   1.678G |    905x | 574.256 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    506x | 635.244 us | 1.33% | 620.841 us | 0.72% |   1.689G |    853x | 616.114 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    526x | 633.021 us | 0.68% | 618.895 us | 0.69% |   1.694G |    854x | 613.785 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    512x | 630.492 us | 0.67% | 616.322 us | 0.69% |   1.701G |    857x | 611.982 us |           0 |    PASS |
|            Random | inline |            uFP64_pure |   1048576 |    336x | 685.910 us | 0.68% | 672.122 us | 0.68% |   1.560G |    854x | 608.234 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_pure |   1048576 |    314x | 685.128 us | 0.58% | 670.981 us | 0.57% |   1.563G |    859x | 606.381 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_pure |   1048576 |    320x | 712.791 us | 0.47% | 699.147 us | 0.45% |   1.500G |    829x | 628.447 us |           0 |    PASS |
|            Random |   call |            uFP64_pure |   1048576 |    470x | 636.157 us | 0.96% | 622.163 us | 0.96% |   1.685G |    850x | 621.503 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_pure |   1048576 |    444x | 637.496 us | 0.65% | 623.771 us | 0.65% |   1.681G |    851x | 620.266 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_pure |   1048576 |    488x | 638.272 us | 0.76% | 624.242 us | 0.75% |   1.680G |    842x | 621.580 us |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    414x | 481.028 us | 1.19% | 467.296 us | 1.22% |   2.244G |   1313x | 393.614 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    308x | 482.031 us | 1.06% | 468.261 us | 1.07% |   2.239G |   1299x | 393.306 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    306x | 483.715 us | 0.99% | 469.982 us | 1.00% |   2.231G |   1320x | 397.196 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    432x | 509.632 us | 0.54% | 495.824 us | 0.54% |   2.115G |   1054x | 492.646 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    306x | 514.545 us | 0.50% | 500.931 us | 0.48% |   2.093G |   1036x | 492.418 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    326x | 510.617 us | 0.52% | 496.753 us | 0.47% |   2.111G |   1072x | 486.985 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    304x |   1.266 ms | 0.19% |   1.253 ms | 0.19% | 836.922M |    420x |   1.247 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    304x |   1.151 ms | 0.27% |   1.137 ms | 0.25% | 921.911M |    459x |   1.132 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    306x | 941.868 us | 0.29% | 928.293 us | 0.26% |   1.130G |    567x | 920.702 us |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    540x |   1.183 ms | 0.47% |   1.169 ms | 0.46% | 896.837M |    540x |   1.169 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    320x |   1.076 ms | 0.30% |   1.063 ms | 0.30% | 986.846M |    493x |   1.059 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    304x | 881.538 us | 0.33% | 867.505 us | 0.19% |   1.209G |    605x | 861.301 us |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    334x | 518.724 us | 1.16% | 505.108 us | 1.17% |   2.076G |   1094x | 477.929 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    530x | 522.443 us | 1.07% | 508.569 us | 1.07% |   2.062G |   1097x | 476.674 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    328x | 516.938 us | 2.02% | 503.290 us | 2.05% |   2.083G |   1071x | 485.757 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    460x | 632.370 us | 0.69% | 618.475 us | 0.69% |   1.695G |    860x | 611.865 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    476x | 631.422 us | 0.80% | 617.478 us | 0.67% |   1.698G |    854x | 610.833 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    456x | 628.792 us | 0.66% | 614.813 us | 0.67% |   1.706G |    859x | 608.196 us |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |    314x | 185.576 us | 0.76% | 171.744 us | 0.44% |   6.105G |   3027x | 170.306 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |     54x | 185.595 us | 0.49% | 172.075 us | 0.28% |   6.094G |   3029x | 169.814 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |    370x | 181.339 us | 0.60% | 167.421 us | 0.55% |   6.263G |   3115x | 163.450 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    388x | 398.371 us | 0.68% | 384.416 us | 0.65% |   2.728G |   1413x | 367.589 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    392x | 398.039 us | 0.68% | 384.162 us | 0.63% |   2.730G |   1401x | 366.793 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    330x | 393.306 us | 0.53% | 379.482 us | 0.46% |   2.763G |   1416x | 365.628 us |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |    330x | 435.106 us | 1.04% | 421.535 us | 1.07% |   2.488G |   1362x | 389.023 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    562x | 438.547 us | 1.00% | 424.817 us | 0.98% |   2.468G |   1353x | 389.855 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    346x | 434.102 us | 1.11% | 420.325 us | 1.11% |   2.495G |   1377x | 384.514 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    402x | 589.971 us | 0.59% | 576.021 us | 0.56% |   1.820G |    916x | 570.166 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    378x | 590.193 us | 0.52% | 576.458 us | 0.50% |   1.819G |    918x | 569.352 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    348x | 580.528 us | 0.56% | 566.525 us | 0.54% |   1.851G |    922x | 556.102 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    432x | 113.126 us | 1.38% |  99.268 us | 1.04% |  10.563G |   5298x |  97.953 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    456x | 113.051 us | 1.30% |  99.207 us | 1.04% |  10.570G |   5389x |  97.712 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |     10x | 111.904 us | 0.65% |  98.304 us | 0.00% |  10.667G |   5394x |  94.210 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    326x | 391.139 us | 0.45% | 377.266 us | 0.38% |   2.779G |   1430x | 362.893 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    308x | 390.657 us | 0.42% | 377.058 us | 0.37% |   2.781G |   1430x | 362.833 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    302x | 390.925 us | 0.44% | 377.009 us | 0.37% |   2.781G |   1427x | 362.824 us |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    308x | 184.487 us | 0.65% | 171.193 us | 0.59% |   6.125G |   3052x | 169.488 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    344x | 187.351 us | 0.83% | 173.783 us | 0.64% |   6.034G |   3035x | 170.135 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    324x | 190.015 us | 0.78% | 176.520 us | 0.46% |   5.940G |   2962x | 171.194 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    402x | 397.420 us | 0.77% | 383.480 us | 0.62% |   2.734G |   1416x | 365.355 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    374x | 395.297 us | 0.58% | 381.508 us | 0.50% |   2.749G |   1423x | 365.328 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    338x | 393.439 us | 0.48% | 379.310 us | 0.39% |   2.764G |   1424x | 365.261 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    370x | 544.689 us | 1.05% | 530.819 us | 0.55% |   1.975G |   1045x | 497.379 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    310x | 550.485 us | 0.44% | 536.642 us | 0.41% |   1.954G |   1041x | 498.133 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    370x | 546.813 us | 0.43% | 533.188 us | 0.35% |   1.967G |   1046x | 491.585 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    516x | 574.929 us | 0.55% | 560.987 us | 0.54% |   1.869G |    943x | 556.015 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    518x | 574.256 us | 0.52% | 560.517 us | 0.50% |   1.871G |    940x | 555.318 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    474x | 559.016 us | 0.54% | 545.317 us | 0.50% |   1.923G |    963x | 539.361 us |         442 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    314x |   1.040 ms | 0.63% |   1.026 ms | 0.63% |   1.022G |    561x | 925.694 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    408x |   1.039 ms | 0.63% |   1.025 ms | 0.62% |   1.023G |    559x | 925.875 us |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    332x |   1.089 ms | 0.58% |   1.076 ms | 0.58% | 974.684M |    533x | 976.183 us |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    404x |   1.018 ms | 0.58% |   1.004 ms | 0.58% |   1.044G |    521x |   1.002 ms |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    358x |   1.020 ms | 0.46% |   1.006 ms | 0.45% |   1.042G |    521x |   1.002 ms |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    314x |   1.066 ms | 0.34% |   1.052 ms | 0.31% | 996.319M |    499x |   1.046 ms |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    322x | 465.657 us | 0.45% | 451.907 us | 0.37% |   2.320G |   1236x | 420.697 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    426x | 465.936 us | 0.36% | 452.252 us | 0.28% |   2.319G |   1238x | 420.386 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    324x | 462.900 us | 0.45% | 449.169 us | 0.37% |   2.334G |   1247x | 415.734 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    372x | 817.384 us | 0.40% | 803.336 us | 0.38% |   1.305G |    664x | 785.465 us |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    364x | 816.175 us | 0.50% | 802.242 us | 0.45% |   1.307G |    658x | 784.267 us |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    346x | 806.767 us | 0.44% | 792.943 us | 0.43% |   1.322G |    669x | 772.598 us |      204580 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    492x | 633.590 us | 0.44% | 620.038 us | 0.44% |   1.691G |    895x | 578.722 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    368x | 635.999 us | 0.42% | 622.079 us | 0.34% |   1.686G |    896x | 578.535 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    384x | 635.368 us | 0.38% | 621.632 us | 0.34% |   1.687G |    896x | 577.603 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    306x | 841.559 us | 0.44% | 827.672 us | 0.43% |   1.267G |    639x | 813.867 us |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    310x | 841.865 us | 0.52% | 828.053 us | 0.50% |   1.266G |    640x | 813.358 us |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    390x | 838.300 us | 0.50% | 824.406 us | 0.50% |   1.272G |    637x | 808.023 us |      425368 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |    446x | 512.486 us | 0.53% | 498.605 us | 0.49% |   2.103G |   1132x | 459.822 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    340x | 401.173 us | 0.70% | 387.244 us | 0.66% |   2.708G |   1478x | 352.454 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    346x |   1.329 ms | 0.65% |   1.315 ms | 0.66% | 797.475M |    399x |   1.309 ms |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |    106x |  55.057 us | 1.97% |  41.250 us | 1.74% |  25.420G | 103224x |   8.995 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    304x |  55.783 us | 2.57% |  41.214 us | 1.65% |  25.442G |  97899x |   9.052 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |     10x |  56.726 us | 1.68% |  40.960 us | 0.00% |  25.600G | 103440x |   8.800 us |      931956 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA GeForce RTX 5090

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|--------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |       Native_FP64 |   1048576 |    396x |  58.885 us |  1.72% |  43.038 us | 0.88% |  24.364G |  63747x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |     10x |  54.998 us |  0.98% |  40.960 us | 0.00% |  25.600G |  73425x |  15.512 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    320x |  88.434 us |  1.65% |  72.292 us | 1.31% |  14.505G |  11798x |  42.987 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    482x | 214.521 us |  2.18% | 200.742 us | 2.29% |   5.223G |   2599x | 197.016 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |     10x | 113.082 us |  0.73% |  96.256 us | 0.00% |  10.894G |   7385x |  69.604 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    314x | 516.817 us |  0.83% | 503.137 us | 0.84% |   2.084G |   1050x | 499.772 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |    336x | 135.734 us |  1.05% | 119.687 us | 0.85% |   8.761G |   5413x |  94.644 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    322x | 594.521 us |  0.49% | 580.614 us | 0.45% |   1.806G |    904x | 578.787 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    400x | 228.791 us |  0.59% | 212.182 us | 0.47% |   4.942G |   2712x | 188.329 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    362x | 612.354 us |  0.23% | 598.814 us | 0.17% |   1.751G |    878x | 595.569 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    528x | 368.161 us |  0.43% | 351.588 us | 0.31% |   2.982G |   1587x | 327.570 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    406x | 612.491 us |  0.22% | 598.975 us | 0.17% |   1.751G |    877x | 595.605 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    524x | 645.177 us |  0.21% | 628.610 us | 0.11% |   1.668G |    868x | 602.834 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |     26x | 609.596 us |  0.15% | 596.126 us | 0.09% |   1.759G |    884x | 592.545 us |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |    420x |  59.837 us |  2.24% |  43.040 us | 1.01% |  24.363G |  64161x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |     10x |  55.369 us |  1.97% |  40.960 us | 0.00% |  25.600G |  73644x |  15.603 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    350x | 103.147 us |  1.29% |  85.785 us | 0.76% |  12.223G |  26511x |  55.323 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    306x | 246.668 us |  1.23% | 232.876 us | 1.20% |   4.503G |   2274x | 225.994 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |     10x | 117.341 us |  0.94% | 100.352 us | 0.00% |  10.449G |   6824x |  73.542 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    310x | 484.444 us |  0.51% | 470.511 us | 0.47% |   2.229G |   1109x | 460.923 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    330x | 143.818 us |  0.94% | 126.938 us | 0.60% |   8.261G |  14838x | 101.059 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    306x | 531.298 us |  0.28% | 517.501 us | 0.23% |   2.026G |   1023x | 510.144 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    384x | 240.582 us |  1.75% | 224.051 us | 1.81% |   4.680G |   2672x | 198.187 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    374x | 563.032 us |  0.46% | 549.056 us | 0.39% |   1.910G |    958x | 544.294 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    314x | 387.336 us |  0.68% | 370.848 us | 0.66% |   2.828G |   1491x | 350.863 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    508x | 629.590 us |  0.62% | 615.554 us | 0.58% |   1.703G |    860x | 607.233 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    514x | 721.013 us |  0.83% | 704.270 us | 0.78% |   1.489G |    763x | 684.151 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    482x | 642.980 us |  0.83% | 629.048 us | 0.83% |   1.667G |    836x | 626.935 us |       100.00% |           0 |    PASS |
|    compact |       0% |        uFP64_pure |   1048576 |    334x |  58.985 us |  1.79% |  43.044 us | 0.98% |  24.361G |  65007x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |        uFP64_pure |   1048576 |    300x |  54.684 us |  1.55% |  41.049 us | 1.10% |  25.545G |  67497x |  17.805 us |         0.00% |           0 |    PASS |
|    compact |       1% |        uFP64_pure |   1048576 |    310x | 104.477 us |  1.55% |  87.410 us | 1.08% |  11.996G |  25473x |  57.340 us |         1.00% |           0 |    PASS |
|      fused |       1% |        uFP64_pure |   1048576 |    654x | 321.680 us |  0.91% | 307.836 us | 0.91% |   3.406G |   1718x | 301.552 us |         1.00% |           0 |    PASS |
|    compact |       5% |        uFP64_pure |   1048576 |    348x | 119.187 us |  1.10% | 102.354 us | 0.40% |  10.245G |   6774x |  75.658 us |         5.00% |           0 |    PASS |
|      fused |       5% |        uFP64_pure |   1048576 |    316x | 594.101 us |  0.43% | 580.258 us | 0.41% |   1.807G |    905x | 572.410 us |         5.00% |           0 |    PASS |
|    compact |      10% |        uFP64_pure |   1048576 |    314x | 154.806 us |  1.11% | 138.095 us | 0.74% |   7.593G |   4496x | 112.651 us |        10.00% |           0 |    PASS |
|      fused |      10% |        uFP64_pure |   1048576 |     26x | 624.682 us |  0.17% | 610.462 us | 0.09% |   1.718G |    869x | 602.002 us |        10.00% |           0 |    PASS |
|    compact |      25% |        uFP64_pure |   1048576 |    532x | 252.264 us |  0.62% | 235.566 us | 0.32% |   4.451G |   2444x | 210.647 us |        25.00% |           0 |    PASS |
|      fused |      25% |        uFP64_pure |   1048576 |    254x | 635.025 us |  0.25% | 621.270 us | 0.19% |   1.688G |    851x | 615.485 us |        25.00% |           0 |    PASS |
|    compact |      50% |        uFP64_pure |   1048576 |    348x | 402.555 us |  0.60% | 385.978 us | 0.54% |   2.717G |   1431x | 366.483 us |        50.00% |           0 |    PASS |
|      fused |      50% |        uFP64_pure |   1048576 |    392x | 660.498 us |  0.47% | 646.771 us | 0.45% |   1.621G |    813x | 641.697 us |        50.00% |           0 |    PASS |
|    compact |     100% |        uFP64_pure |   1048576 |    320x | 737.770 us |  0.50% | 721.371 us | 0.50% |   1.454G |    742x | 705.315 us |       100.00% |           0 |    PASS |
|      fused |     100% |        uFP64_pure |   1048576 |    496x | 677.967 us |  0.93% | 663.933 us | 0.54% |   1.579G |    787x | 664.637 us |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |    172x |  60.618 us |  1.46% |  43.060 us | 0.81% |  24.352G |  66948x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |     10x |  54.758 us |  2.37% |  40.960 us | 0.00% |  25.600G |  74760x |  15.555 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    352x | 156.220 us |  0.97% | 139.688 us | 0.60% |   7.507G |   4673x | 110.537 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    334x | 373.361 us |  1.32% | 359.380 us | 1.34% |   2.918G |   1444x | 354.261 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    402x | 183.521 us |  0.89% | 166.831 us | 0.63% |   6.285G |   3664x | 140.068 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    374x | 799.579 us |  0.53% | 785.859 us | 0.54% |   1.334G |    673x | 779.536 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    452x | 217.692 us |  0.75% | 201.143 us | 0.43% |   5.213G |   2905x | 177.110 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    636x | 942.210 us |  0.27% | 928.481 us | 0.25% |   1.129G |    636x | 914.962 us |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    332x | 388.341 us |  0.41% | 371.788 us | 0.30% |   2.820G |   1494x | 349.020 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    304x |   1.044 ms |  0.33% |   1.030 ms | 0.32% |   1.018G |    510x |   1.024 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    352x | 642.420 us |  0.28% | 625.719 us | 0.20% |   1.676G |    867x | 601.395 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    308x |   1.078 ms |  0.34% |   1.065 ms | 0.32% | 984.886M |    493x |   1.060 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    318x |   1.197 ms |  0.33% |   1.181 ms | 0.31% | 888.063M |    449x |   1.163 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    430x |   1.118 ms |  0.37% |   1.104 ms | 0.36% | 949.651M |    474x |   1.102 ms |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    484x |  59.773 us |  2.12% |  43.061 us | 0.97% |  24.351G |  60099x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |    338x |  54.326 us |  2.08% |  40.530 us | 2.06% |  25.872G |  64923x |  17.791 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    412x | 223.883 us |  0.79% | 207.127 us | 0.57% |   5.062G |  18576x |  80.274 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    352x | 834.594 us |  1.50% | 820.364 us | 0.94% |   1.278G |    726x | 712.224 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    332x | 223.581 us |  0.70% | 207.089 us | 0.54% |   5.063G |   5059x | 100.335 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    322x |   1.085 ms |  0.47% |   1.072 ms | 0.48% | 978.566M |    533x | 983.551 us |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    338x | 290.139 us |  0.77% | 273.431 us | 0.66% |   3.835G |   3321x | 151.776 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    338x |   1.017 ms |  0.75% |   1.004 ms | 0.75% |   1.045G |    577x | 912.208 us |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    362x | 415.884 us |  0.37% | 399.333 us | 0.28% |   2.626G |   1802x | 290.634 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    358x |   1.015 ms |  0.66% |   1.001 ms | 0.67% |   1.047G |    581x | 899.992 us |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    430x | 630.895 us |  0.75% | 613.928 us | 0.75% |   1.708G |   2958x | 506.371 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    396x |   1.018 ms |  0.63% |   1.004 ms | 0.63% |   1.044G |    577x | 905.645 us |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    396x |   1.181 ms |  1.82% |   1.164 ms | 1.86% | 901.071M |    490x |   1.066 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    588x |   1.034 ms |  0.83% |   1.020 ms | 0.84% |   1.028G |    588x | 929.000 us |       100.00% |        9344 |    FAIL |
|    compact |       0% |    FP32_Expansion |   1048576 |    444x |  59.896 us |  2.49% |  43.042 us | 0.87% |  24.361G |  68340x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |     76x |  56.864 us |  1.55% |  41.041 us | 0.98% |  25.550G |  76026x |  15.547 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    382x |  76.615 us |  2.10% |  59.532 us | 1.80% |  17.614G |  45102x |  30.741 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    490x | 134.065 us |  1.37% | 120.180 us | 1.27% |   8.725G |  19167x |  58.250 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    342x |  85.419 us |  1.86% |  68.943 us | 1.77% |  15.209G |  31731x |  45.360 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    320x | 266.482 us |  0.82% | 252.403 us | 0.71% |   4.154G |   9936x | 138.612 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    436x | 101.497 us |  1.53% |  84.362 us | 1.30% |  12.430G |  23262x |  63.170 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    412x | 326.337 us |  0.62% | 312.560 us | 0.56% |   3.355G |   2659x | 192.768 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    462x | 149.469 us |  1.30% | 132.937 us | 1.05% |   7.888G |  13641x | 109.097 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    338x | 365.066 us |  0.56% | 351.056 us | 0.51% |   2.987G |   2030x | 261.370 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    310x | 226.283 us |  1.07% | 209.702 us | 0.83% |   5.000G |   2755x | 184.255 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    308x | 394.616 us |  0.59% | 380.587 us | 0.45% |   2.755G |   1679x | 313.899 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    472x | 385.387 us |  1.51% | 368.570 us | 0.59% |   2.845G |   1510x | 340.902 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    324x | 405.948 us |  0.61% | 391.964 us | 0.56% |   2.675G |   1448x | 357.172 us |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |    302x |  58.802 us |  1.62% |  42.998 us | 0.81% |  24.387G |  64329x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |     40x |  55.505 us | 11.64% |  40.909 us | 0.79% |  25.632G |  77826x |  15.509 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    314x |  65.158 us |  1.76% |  49.304 us | 1.19% |  21.268G |  68340x |  20.470 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |     10x |  54.683 us |  0.99% |  40.960 us | 0.00% |  25.600G |  72243x |  15.717 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    464x |  66.963 us |  2.06% |  50.872 us | 1.43% |  20.612G |  55941x |  24.479 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |     10x |  55.020 us |  2.01% |  40.960 us | 0.00% |  25.600G |  72030x |  15.759 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    334x |  67.501 us |  1.79% |  51.372 us | 1.23% |  20.412G |  51291x |  26.638 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |    304x |  54.274 us |  1.37% |  40.919 us | 1.07% |  25.626G |  73098x |  15.780 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    382x |  70.080 us |  2.06% |  54.041 us | 1.88% |  19.403G |  47127x |  30.705 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |     10x |  56.784 us |  1.49% |  40.960 us | 0.00% |  25.600G |  60540x |  15.801 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    354x |  73.900 us |  1.69% |  57.365 us | 0.90% |  18.279G |  41673x |  32.757 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |     10x |  55.133 us |  1.92% |  40.960 us | 0.00% |  25.600G |  70893x |  15.779 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    402x |  77.611 us | 15.09% |  60.173 us | 1.71% |  17.426G |  39792x |  34.799 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |     10x |  56.734 us |  1.91% |  40.960 us | 0.00% |  25.600G |  69888x |  15.765 us |       100.00% |           0 |    PASS |
