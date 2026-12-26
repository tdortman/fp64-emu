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
Run:  [1/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 1.308610ms GPU, 1.326664ms CPU, 0.40s total GPU, 0.42s total wall, 302x 
Pass: Batch: 1.303895ms GPU, 0.52s total GPU, 0.52s total wall, 400x
Run:  [2/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 10.287694ms GPU, 10.305092ms CPU, 4.26s total GPU, 4.29s total wall, 414x 
Pass: Batch: 10.282746ms GPU, 4.26s total GPU, 4.26s total wall, 414x
Run:  [3/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Native_FP64]
Pass: Cold: 80.481750ms GPU, 80.499562ms CPU, 15.05s total GPU, 15.06s total wall, 187x 
Pass: Batch: 80.472278ms GPU, 15.05s total GPU, 15.05s total wall, 187x
Run:  [4/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 1.313263ms GPU, 1.331949ms CPU, 0.40s total GPU, 0.42s total wall, 302x 
Pass: Batch: 1.307902ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [5/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 10.293102ms GPU, 10.310032ms CPU, 4.36s total GPU, 4.39s total wall, 424x 
Pass: Batch: 10.279728ms GPU, 4.36s total GPU, 4.36s total wall, 424x
Run:  [6/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Native_FP64]
Pass: Cold: 80.755640ms GPU, 80.773796ms CPU, 15.02s total GPU, 15.03s total wall, 186x 
Pass: Batch: 80.748575ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [7/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312766ms GPU, 1.331761ms CPU, 0.39s total GPU, 0.41s total wall, 300x 
Pass: Batch: 1.307648ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [8/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 10.319208ms GPU, 10.336246ms CPU, 4.83s total GPU, 4.86s total wall, 468x 
Pass: Batch: 10.315435ms GPU, 4.83s total GPU, 4.83s total wall, 468x
Run:  [9/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Native_FP64]
Pass: Cold: 80.745857ms GPU, 80.763347ms CPU, 15.02s total GPU, 15.03s total wall, 186x 
Pass: Batch: 80.740181ms GPU, 15.02s total GPU, 15.02s total wall, 186x
Run:  [10/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312385ms GPU, 1.331583ms CPU, 0.40s total GPU, 0.42s total wall, 302x 
Pass: Batch: 1.307407ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [11/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [12/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [13/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Pass: Cold: 1.312972ms GPU, 1.331868ms CPU, 0.40s total GPU, 0.43s total wall, 308x 
Pass: Batch: 1.307484ms GPU, 0.52s total GPU, 0.52s total wall, 399x
Run:  [14/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [15/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [16/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353022ms GPU, 1.378028ms CPU, 0.46s total GPU, 0.49s total wall, 340x 
Pass: Batch: 1.330692ms GPU, 0.52s total GPU, 0.52s total wall, 393x
Run:  [17/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.441643ms GPU, 10.465103ms CPU, 3.34s total GPU, 3.37s total wall, 320x 
Pass: Batch: 10.428253ms GPU, 3.34s total GPU, 3.34s total wall, 320x
Run:  [18/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.267751ms GPU, 81.291929ms CPU, 15.03s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.233779ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [19/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353410ms GPU, 1.379000ms CPU, 0.56s total GPU, 0.59s total wall, 412x 
Pass: Batch: 1.330571ms GPU, 0.55s total GPU, 0.55s total wall, 412x
Run:  [20/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.448400ms GPU, 10.472004ms CPU, 3.57s total GPU, 3.60s total wall, 342x 
Pass: Batch: 10.429625ms GPU, 3.57s total GPU, 3.57s total wall, 342x
Run:  [21/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.266173ms GPU, 81.291526ms CPU, 15.03s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.230162ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [22/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353302ms GPU, 1.378664ms CPU, 0.41s total GPU, 0.43s total wall, 304x 
Pass: Batch: 1.330498ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [23/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 10.448919ms GPU, 10.472391ms CPU, 3.70s total GPU, 3.72s total wall, 354x 
Pass: Batch: 10.427866ms GPU, 3.69s total GPU, 3.69s total wall, 354x
Run:  [24/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 81.266942ms GPU, 81.290949ms CPU, 15.03s total GPU, 15.05s total wall, 185x 
Pass: Batch: 81.235000ms GPU, 15.03s total GPU, 15.03s total wall, 185x
Run:  [25/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353435ms GPU, 1.378188ms CPU, 0.46s total GPU, 0.49s total wall, 342x 
Pass: Batch: 1.330488ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [26/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [27/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [28/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Pass: Cold: 1.353233ms GPU, 1.378050ms CPU, 0.50s total GPU, 0.52s total wall, 366x 
Pass: Batch: 1.330683ms GPU, 0.52s total GPU, 0.52s total wall, 394x
Run:  [29/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [30/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [31/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 0.407037ms GPU, 0.460245ms CPU, 0.14s total GPU, 0.18s total wall, 354x 
Pass: Batch: 0.388329ms GPU, 0.51s total GPU, 0.52s total wall, 1326x
Run:  [32/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.487751ms GPU, 1.543214ms CPU, 0.47s total GPU, 0.50s total wall, 314x 
Pass: Batch: 1.472784ms GPU, 0.52s total GPU, 0.52s total wall, 354x
Run:  [33/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 7.326437ms GPU, 7.382248ms CPU, 3.38s total GPU, 3.44s total wall, 462x 
Pass: Batch: 7.330750ms GPU, 3.39s total GPU, 3.39s total wall, 462x
Run:  [34/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.413742ms GPU, 1.466607ms CPU, 0.43s total GPU, 0.46s total wall, 302x 
Pass: Batch: 1.392969ms GPU, 0.52s total GPU, 0.52s total wall, 373x
Run:  [35/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.244691ms GPU, 10.298468ms CPU, 3.54s total GPU, 3.58s total wall, 346x 
Pass: Batch: 10.201286ms GPU, 3.53s total GPU, 3.53s total wall, 346x
Run:  [36/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 80.863852ms GPU, 80.921472ms CPU, 15.04s total GPU, 15.06s total wall, 186x 
Pass: Batch: 80.803656ms GPU, 15.03s total GPU, 15.03s total wall, 186x
Run:  [37/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.408804ms GPU, 1.461200ms CPU, 0.52s total GPU, 0.56s total wall, 368x 
Pass: Batch: 1.387479ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [38/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 10.246282ms GPU, 10.300382ms CPU, 3.18s total GPU, 3.21s total wall, 310x 
Pass: Batch: 10.202694ms GPU, 3.16s total GPU, 3.16s total wall, 310x
Run:  [39/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 80.867981ms GPU, 80.926486ms CPU, 15.04s total GPU, 15.06s total wall, 186x 
Pass: Batch: 80.802613ms GPU, 15.03s total GPU, 15.03s total wall, 186x
Run:  [40/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.408673ms GPU, 1.461906ms CPU, 0.46s total GPU, 0.50s total wall, 330x 
Pass: Batch: 1.387678ms GPU, 0.52s total GPU, 0.52s total wall, 376x
Run:  [41/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [42/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [43/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Pass: Cold: 1.408813ms GPU, 1.461730ms CPU, 0.64s total GPU, 0.69s total wall, 456x 
Pass: Batch: 1.387729ms GPU, 0.63s total GPU, 0.63s total wall, 456x
Run:  [44/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [45/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [46/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.434804ms GPU, 0.494620ms CPU, 0.16s total GPU, 0.20s total wall, 362x 
Pass: Batch: 0.423678ms GPU, 0.52s total GPU, 0.52s total wall, 1223x
Run:  [47/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.572191ms GPU, 1.632409ms CPU, 0.48s total GPU, 0.52s total wall, 308x 
Pass: Batch: 1.555115ms GPU, 0.52s total GPU, 0.52s total wall, 336x
Run:  [48/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.839796ms GPU, 7.902697ms CPU, 3.37s total GPU, 3.42s total wall, 430x 
Pass: Batch: 7.842643ms GPU, 3.37s total GPU, 3.37s total wall, 430x
Run:  [49/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.435323ms GPU, 0.494255ms CPU, 0.13s total GPU, 0.16s total wall, 302x 
Pass: Batch: 0.423914ms GPU, 0.51s total GPU, 0.51s total wall, 1214x
Run:  [50/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.571840ms GPU, 1.632012ms CPU, 0.54s total GPU, 0.58s total wall, 346x 
Pass: Batch: 1.555607ms GPU, 0.54s total GPU, 0.54s total wall, 346x
Run:  [51/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.852492ms GPU, 7.914867ms CPU, 3.94s total GPU, 4.00s total wall, 502x 
Pass: Batch: 7.857449ms GPU, 3.94s total GPU, 3.94s total wall, 502x
Run:  [52/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 0.435125ms GPU, 0.495688ms CPU, 0.28s total GPU, 0.35s total wall, 638x 
Pass: Batch: 0.423721ms GPU, 0.51s total GPU, 0.51s total wall, 1215x
Run:  [53/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.571900ms GPU, 1.632075ms CPU, 0.51s total GPU, 0.55s total wall, 324x 
Pass: Batch: 1.555755ms GPU, 0.52s total GPU, 0.52s total wall, 336x
Run:  [54/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 7.866923ms GPU, 7.929399ms CPU, 3.59s total GPU, 3.64s total wall, 456x 
Pass: Batch: 7.873559ms GPU, 3.59s total GPU, 3.59s total wall, 456x
Run:  [55/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.441223ms GPU, 1.500374ms CPU, 0.44s total GPU, 0.47s total wall, 304x 
Pass: Batch: 1.415790ms GPU, 0.52s total GPU, 0.52s total wall, 369x
Run:  [56/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [57/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [58/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Pass: Cold: 1.441311ms GPU, 1.501217ms CPU, 0.47s total GPU, 0.51s total wall, 326x 
Pass: Batch: 1.415900ms GPU, 0.52s total GPU, 0.52s total wall, 368x
Run:  [59/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [60/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Dynamic]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [61/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.175417ms GPU, 0.203567ms CPU, 0.06s total GPU, 0.09s total wall, 362x 
Pass: Batch: 0.155205ms GPU, 1.50s total GPU, 1.50s total wall, 9633x
Run:  [62/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.750323ms GPU, 0.779949ms CPU, 0.26s total GPU, 0.29s total wall, 350x 
Pass: Batch: 0.742818ms GPU, 0.52s total GPU, 0.52s total wall, 700x
Run:  [63/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.471560ms GPU, 4.502886ms CPU, 1.72s total GPU, 1.75s total wall, 384x 
Pass: Batch: 4.528804ms GPU, 1.74s total GPU, 1.74s total wall, 384x
Run:  [64/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.173110ms GPU, 0.201431ms CPU, 0.07s total GPU, 0.10s total wall, 398x 
Pass: Batch: 0.152390ms GPU, 1.48s total GPU, 1.48s total wall, 9735x
Run:  [65/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.718921ms GPU, 0.748239ms CPU, 0.39s total GPU, 0.44s total wall, 542x 
Pass: Batch: 0.708934ms GPU, 0.52s total GPU, 0.52s total wall, 731x
Run:  [66/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 3.991896ms GPU, 4.023006ms CPU, 1.27s total GPU, 1.30s total wall, 318x 
Pass: Batch: 3.994126ms GPU, 1.27s total GPU, 1.27s total wall, 318x
Run:  [67/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.175243ms GPU, 0.204071ms CPU, 0.06s total GPU, 0.08s total wall, 314x 
Pass: Batch: 0.154956ms GPU, 1.48s total GPU, 1.48s total wall, 9570x
Run:  [68/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.743780ms GPU, 0.773212ms CPU, 0.29s total GPU, 0.33s total wall, 392x 
Pass: Batch: 0.733271ms GPU, 0.52s total GPU, 0.52s total wall, 705x
Run:  [69/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 4.314121ms GPU, 4.345357ms CPU, 1.69s total GPU, 1.73s total wall, 392x 
Pass: Batch: 4.363983ms GPU, 1.71s total GPU, 1.71s total wall, 392x
Run:  [70/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.175544ms GPU, 0.203974ms CPU, 0.10s total GPU, 0.15s total wall, 582x 
Pass: Batch: 0.155447ms GPU, 1.46s total GPU, 1.46s total wall, 9366x
Run:  [71/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [72/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [73/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Pass: Cold: 0.175283ms GPU, 0.203050ms CPU, 0.05s total GPU, 0.08s total wall, 302x 
Pass: Batch: 0.154941ms GPU, 1.50s total GPU, 1.50s total wall, 9666x
Run:  [74/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [75/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [76/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.243888ms GPU, 0.279647ms CPU, 0.10s total GPU, 0.13s total wall, 398x 
Pass: Batch: 0.221197ms GPU, 1.49s total GPU, 1.49s total wall, 6753x
Run:  [77/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.002459ms GPU, 1.038151ms CPU, 0.42s total GPU, 0.45s total wall, 414x 
Pass: Batch: 0.991388ms GPU, 0.52s total GPU, 0.52s total wall, 524x
Run:  [78/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.619780ms GPU, 5.657378ms CPU, 2.28s total GPU, 2.32s total wall, 406x 
Pass: Batch: 5.674386ms GPU, 2.30s total GPU, 2.30s total wall, 406x
Run:  [79/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.244423ms GPU, 0.278800ms CPU, 0.08s total GPU, 0.10s total wall, 314x 
Pass: Batch: 0.221417ms GPU, 1.50s total GPU, 1.50s total wall, 6756x
Run:  [80/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.005071ms GPU, 1.040538ms CPU, 0.88s total GPU, 0.96s total wall, 876x 
Pass: Batch: 0.993974ms GPU, 0.87s total GPU, 0.87s total wall, 876x
Run:  [81/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.610958ms GPU, 5.648387ms CPU, 2.51s total GPU, 2.56s total wall, 448x 
Pass: Batch: 5.656579ms GPU, 2.53s total GPU, 2.53s total wall, 448x
Run:  [82/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.244485ms GPU, 0.281309ms CPU, 0.09s total GPU, 0.12s total wall, 370x 
Pass: Batch: 0.221548ms GPU, 0.50s total GPU, 0.50s total wall, 2262x
Run:  [83/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 1.007924ms GPU, 1.043627ms CPU, 0.34s total GPU, 0.37s total wall, 340x 
Pass: Batch: 0.996032ms GPU, 0.52s total GPU, 0.52s total wall, 522x
Run:  [84/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 5.654423ms GPU, 5.691836ms CPU, 2.35s total GPU, 2.39s total wall, 416x 
Pass: Batch: 5.706071ms GPU, 2.37s total GPU, 2.37s total wall, 416x
Run:  [85/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.244759ms GPU, 0.279106ms CPU, 0.08s total GPU, 0.11s total wall, 344x 
Pass: Batch: 0.221498ms GPU, 1.49s total GPU, 1.49s total wall, 6717x
Run:  [86/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [87/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [88/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Pass: Cold: 0.244789ms GPU, 0.279778ms CPU, 0.09s total GPU, 0.12s total wall, 352x 
Pass: Batch: 0.221738ms GPU, 1.48s total GPU, 1.48s total wall, 6669x
Run:  [89/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [90/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [91/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.349083ms GPU, 0.383780ms CPU, 0.21s total GPU, 0.26s total wall, 598x 
Pass: Batch: 0.327307ms GPU, 0.51s total GPU, 0.51s total wall, 1555x
Run:  [92/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.463636ms GPU, 1.499018ms CPU, 0.61s total GPU, 0.65s total wall, 418x 
Pass: Batch: 1.453899ms GPU, 0.61s total GPU, 0.61s total wall, 418x
Run:  [93/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.422827ms GPU, 7.460353ms CPU, 2.39s total GPU, 2.42s total wall, 322x 
Pass: Batch: 7.426504ms GPU, 2.39s total GPU, 2.39s total wall, 322x
Run:  [94/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.349233ms GPU, 0.384290ms CPU, 0.29s total GPU, 0.36s total wall, 836x 
Pass: Batch: 0.327283ms GPU, 0.51s total GPU, 0.51s total wall, 1549x
Run:  [95/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.466454ms GPU, 1.501899ms CPU, 0.47s total GPU, 0.50s total wall, 322x 
Pass: Batch: 1.456925ms GPU, 0.52s total GPU, 0.52s total wall, 357x
Run:  [96/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.439152ms GPU, 7.476499ms CPU, 2.45s total GPU, 2.49s total wall, 330x 
Pass: Batch: 7.443792ms GPU, 2.46s total GPU, 2.46s total wall, 330x
Run:  [97/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.349239ms GPU, 0.384487ms CPU, 0.11s total GPU, 0.14s total wall, 316x 
Pass: Batch: 0.327909ms GPU, 0.51s total GPU, 0.51s total wall, 1561x
Run:  [98/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 1.468829ms GPU, 1.504361ms CPU, 0.77s total GPU, 0.82s total wall, 524x 
Pass: Batch: 1.459067ms GPU, 0.76s total GPU, 0.76s total wall, 524x
Run:  [99/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 7.460385ms GPU, 7.498302ms CPU, 3.27s total GPU, 3.31s total wall, 438x 
Pass: Batch: 7.465616ms GPU, 3.27s total GPU, 3.27s total wall, 438x
Run:  [100/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.349406ms GPU, 0.383471ms CPU, 0.13s total GPU, 0.16s total wall, 362x 
Pass: Batch: 0.327862ms GPU, 0.51s total GPU, 0.51s total wall, 1555x
Run:  [101/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [102/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [103/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Pass: Cold: 0.349248ms GPU, 0.383463ms CPU, 0.12s total GPU, 0.15s total wall, 344x 
Pass: Batch: 0.328056ms GPU, 0.51s total GPU, 0.51s total wall, 1547x
Run:  [104/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [105/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_FP64_Emu_Fixed72]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [106/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203086ms GPU, 0.238337ms CPU, 0.06s total GPU, 0.09s total wall, 312x 
Pass: Batch: 0.189638ms GPU, 0.51s total GPU, 0.51s total wall, 2670x
Run:  [107/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.841788ms GPU, 0.877486ms CPU, 0.29s total GPU, 0.32s total wall, 340x 
Pass: Batch: 0.833297ms GPU, 0.52s total GPU, 0.52s total wall, 626x
Run:  [108/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.973315ms GPU, 5.011227ms CPU, 2.11s total GPU, 2.15s total wall, 424x 
Pass: Batch: 5.023322ms GPU, 2.13s total GPU, 2.13s total wall, 424x
Run:  [109/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.203162ms GPU, 0.238130ms CPU, 0.07s total GPU, 0.10s total wall, 358x 
Pass: Batch: 0.189857ms GPU, 0.50s total GPU, 0.50s total wall, 2652x
Run:  [110/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.842708ms GPU, 0.879127ms CPU, 0.29s total GPU, 0.32s total wall, 342x 
Pass: Batch: 0.834504ms GPU, 0.52s total GPU, 0.52s total wall, 624x
Run:  [111/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.975500ms GPU, 5.013266ms CPU, 1.93s total GPU, 1.97s total wall, 388x 
Pass: Batch: 5.029572ms GPU, 1.95s total GPU, 1.95s total wall, 388x
Run:  [112/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202567ms GPU, 0.237510ms CPU, 0.09s total GPU, 0.12s total wall, 430x 
Pass: Batch: 0.189090ms GPU, 0.50s total GPU, 0.50s total wall, 2665x
Run:  [113/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.842606ms GPU, 0.879624ms CPU, 0.26s total GPU, 0.29s total wall, 308x 
Pass: Batch: 0.834709ms GPU, 0.52s total GPU, 0.52s total wall, 626x
Run:  [114/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 4.983129ms GPU, 5.020925ms CPU, 2.10s total GPU, 2.14s total wall, 422x 
Pass: Batch: 5.035084ms GPU, 2.12s total GPU, 2.12s total wall, 422x
Run:  [115/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202582ms GPU, 0.237609ms CPU, 0.08s total GPU, 0.11s total wall, 396x 
Pass: Batch: 0.189345ms GPU, 0.50s total GPU, 0.50s total wall, 2663x
Run:  [116/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [117/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [118/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Pass: Cold: 0.202876ms GPU, 0.238242ms CPU, 0.07s total GPU, 0.11s total wall, 368x 
Pass: Batch: 0.189396ms GPU, 0.51s total GPU, 0.51s total wall, 2692x
Run:  [119/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [120/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=cuBLAS_Bal_Emu_Fixed55]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [121/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Native_FP64]
Pass: Cold: 1.286078ms GPU, 1.302133ms CPU, 0.40s total GPU, 0.42s total wall, 310x 
Pass: Batch: 1.284375ms GPU, 0.52s total GPU, 0.52s total wall, 408x
Run:  [122/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Native_FP64]
Pass: Cold: 9.137127ms GPU, 9.153521ms CPU, 2.76s total GPU, 2.78s total wall, 302x 
Pass: Batch: 9.135626ms GPU, 2.76s total GPU, 2.76s total wall, 302x
Run:  [123/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Native_FP64]
Pass: Cold: 70.812933ms GPU, 70.829548ms CPU, 15.01s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.810884ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [124/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Native_FP64]
Pass: Cold: 1.285918ms GPU, 1.301884ms CPU, 0.40s total GPU, 0.42s total wall, 308x 
Pass: Batch: 1.284488ms GPU, 0.52s total GPU, 0.52s total wall, 407x
Run:  [125/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Native_FP64]
Pass: Cold: 9.136227ms GPU, 9.152764ms CPU, 2.98s total GPU, 3.00s total wall, 326x 
Pass: Batch: 9.135459ms GPU, 2.98s total GPU, 2.98s total wall, 326x
Run:  [126/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Native_FP64]
Pass: Cold: 70.811610ms GPU, 70.828259ms CPU, 15.01s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.815350ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [127/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 1.279958ms GPU, 1.296011ms CPU, 0.43s total GPU, 0.45s total wall, 338x 
Pass: Batch: 1.278062ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [128/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 9.129340ms GPU, 9.145643ms CPU, 3.67s total GPU, 3.69s total wall, 402x 
Pass: Batch: 9.136094ms GPU, 3.67s total GPU, 3.67s total wall, 402x
Run:  [129/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Native_FP64]
Pass: Cold: 70.801273ms GPU, 70.817970ms CPU, 15.01s total GPU, 15.02s total wall, 212x 
Pass: Batch: 70.813818ms GPU, 15.01s total GPU, 15.01s total wall, 212x
Run:  [130/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Native_FP64]
Pass: Cold: 1.279747ms GPU, 1.295880ms CPU, 0.52s total GPU, 0.54s total wall, 404x 
Pass: Batch: 1.277967ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [131/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [132/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [133/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Native_FP64]
Pass: Cold: 1.279752ms GPU, 1.295889ms CPU, 0.50s total GPU, 0.53s total wall, 392x 
Pass: Batch: 1.277882ms GPU, 0.52s total GPU, 0.52s total wall, 410x
Run:  [134/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [135/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Native_FP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [136/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64]
Pass: Cold: 1.623281ms GPU, 1.644704ms CPU, 0.82s total GPU, 0.86s total wall, 506x 
Pass: Batch: 1.617650ms GPU, 0.82s total GPU, 0.82s total wall, 506x
Run:  [137/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64]
Pass: Cold: 11.701648ms GPU, 11.723760ms CPU, 3.74s total GPU, 3.76s total wall, 320x 
Pass: Batch: 11.714446ms GPU, 3.75s total GPU, 3.75s total wall, 320x
Run:  [138/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64]
Pass: Cold: 92.299588ms GPU, 92.322362ms CPU, 15.04s total GPU, 15.06s total wall, 163x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (162 < 163)
Pass: Batch: 92.627168ms GPU, 15.01s total GPU, 15.01s total wall, 162x
Run:  [139/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64]
Pass: Cold: 1.638250ms GPU, 1.659743ms CPU, 0.79s total GPU, 0.82s total wall, 480x 
Pass: Batch: 1.630030ms GPU, 0.78s total GPU, 0.78s total wall, 480x
Run:  [140/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64]
Pass: Cold: 11.785621ms GPU, 11.807405ms CPU, 3.96s total GPU, 3.98s total wall, 336x 
Pass: Batch: 11.782950ms GPU, 3.96s total GPU, 3.96s total wall, 336x
Run:  [141/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64]
Pass: Cold: 92.934942ms GPU, 92.957501ms CPU, 15.06s total GPU, 15.07s total wall, 162x 
Warn: Current measurement timed out (15.00s) before accumulating min_samples (161 < 162)
Pass: Batch: 93.167527ms GPU, 15.00s total GPU, 15.00s total wall, 161x
Run:  [142/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64]
Pass: Cold: 1.640785ms GPU, 1.662095ms CPU, 0.76s total GPU, 0.79s total wall, 464x 
Pass: Batch: 1.632670ms GPU, 0.76s total GPU, 0.76s total wall, 464x
Run:  [143/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64]
Pass: Cold: 11.807634ms GPU, 11.829535ms CPU, 3.92s total GPU, 3.94s total wall, 332x 
Pass: Batch: 11.814950ms GPU, 3.92s total GPU, 3.92s total wall, 332x
Run:  [144/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64]
Pass: Cold: 93.187079ms GPU, 93.209785ms CPU, 15.00s total GPU, 15.01s total wall, 161x 
Pass: Batch: 93.407800ms GPU, 15.04s total GPU, 15.04s total wall, 161x
Run:  [145/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64]
Pass: Cold: 4.255965ms GPU, 4.277595ms CPU, 2.06s total GPU, 2.09s total wall, 484x 
Pass: Batch: 4.245513ms GPU, 2.05s total GPU, 2.05s total wall, 484x
Run:  [146/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [147/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [148/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64]
Pass: Cold: 4.270650ms GPU, 4.292382ms CPU, 2.05s total GPU, 2.08s total wall, 480x 
Pass: Batch: 4.261117ms GPU, 2.05s total GPU, 2.05s total wall, 480x
Run:  [149/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [150/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [151/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=uFP64_Pure]
Pass: Cold: 1.667318ms GPU, 1.688891ms CPU, 0.76s total GPU, 0.79s total wall, 454x 
Pass: Batch: 1.659341ms GPU, 0.75s total GPU, 0.75s total wall, 454x
Run:  [152/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=uFP64_Pure]
Pass: Cold: 12.014339ms GPU, 12.036013ms CPU, 4.21s total GPU, 4.23s total wall, 350x 
Pass: Batch: 12.024409ms GPU, 4.21s total GPU, 4.21s total wall, 350x
Run:  [153/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=uFP64_Pure]
Pass: Cold: 94.989264ms GPU, 95.011728ms CPU, 15.01s total GPU, 15.02s total wall, 158x 
Pass: Batch: 95.084983ms GPU, 15.02s total GPU, 15.02s total wall, 158x
Run:  [154/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=uFP64_Pure]
Pass: Cold: 1.666530ms GPU, 1.687810ms CPU, 0.78s total GPU, 0.81s total wall, 466x 
Pass: Batch: 1.658613ms GPU, 0.77s total GPU, 0.77s total wall, 466x
Run:  [155/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=uFP64_Pure]
Pass: Cold: 12.011074ms GPU, 12.033021ms CPU, 4.20s total GPU, 4.23s total wall, 350x 
Pass: Batch: 12.025366ms GPU, 4.21s total GPU, 4.21s total wall, 350x
Run:  [156/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=uFP64_Pure]
Pass: Cold: 95.088449ms GPU, 95.110951ms CPU, 15.02s total GPU, 15.03s total wall, 158x 
Pass: Batch: 95.184586ms GPU, 15.04s total GPU, 15.04s total wall, 158x
Run:  [157/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=uFP64_Pure]
Pass: Cold: 1.667218ms GPU, 1.688738ms CPU, 0.81s total GPU, 0.84s total wall, 486x 
Pass: Batch: 1.659420ms GPU, 0.81s total GPU, 0.81s total wall, 486x
Run:  [158/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=uFP64_Pure]
Pass: Cold: 12.014298ms GPU, 12.036203ms CPU, 4.23s total GPU, 4.25s total wall, 352x 
Pass: Batch: 12.022186ms GPU, 4.23s total GPU, 4.23s total wall, 352x
Run:  [159/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=uFP64_Pure]
Pass: Cold: 95.003166ms GPU, 95.027537ms CPU, 15.01s total GPU, 15.02s total wall, 158x 
Pass: Batch: 95.062983ms GPU, 15.02s total GPU, 15.02s total wall, 158x
Run:  [160/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=uFP64_Pure]
Pass: Cold: 8.079178ms GPU, 8.100697ms CPU, 3.04s total GPU, 3.06s total wall, 376x 
Pass: Batch: 8.064570ms GPU, 3.03s total GPU, 3.03s total wall, 376x
Run:  [161/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=uFP64_Pure]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [162/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=uFP64_Pure]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [163/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=uFP64_Pure]
Pass: Cold: 8.907212ms GPU, 8.928737ms CPU, 3.03s total GPU, 3.05s total wall, 340x 
Pass: Batch: 8.891008ms GPU, 3.02s total GPU, 3.02s total wall, 340x
Run:  [164/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=uFP64_Pure]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [165/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=uFP64_Pure]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [166/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 0.907173ms GPU, 0.931837ms CPU, 0.47s total GPU, 0.51s total wall, 522x 
Pass: Batch: 0.931518ms GPU, 0.51s total GPU, 0.51s total wall, 552x
Run:  [167/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 7.002729ms GPU, 7.027566ms CPU, 2.56s total GPU, 2.59s total wall, 366x 
Pass: Batch: 7.053711ms GPU, 2.58s total GPU, 2.58s total wall, 366x
Run:  [168/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=DualPipe_BitExact]
Pass: Cold: 54.460656ms GPU, 54.486216ms CPU, 15.03s total GPU, 15.05s total wall, 276x 
Warn: Current measurement timed out (15.02s) before accumulating min_samples (275 < 276)
Pass: Batch: 54.608685ms GPU, 15.02s total GPU, 15.02s total wall, 275x
Run:  [169/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 0.906628ms GPU, 0.931042ms CPU, 0.48s total GPU, 0.52s total wall, 526x 
Pass: Batch: 0.930148ms GPU, 0.51s total GPU, 0.51s total wall, 553x
Run:  [170/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 6.991918ms GPU, 7.016853ms CPU, 2.41s total GPU, 2.43s total wall, 344x 
Pass: Batch: 7.058151ms GPU, 2.43s total GPU, 2.43s total wall, 344x
Run:  [171/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=DualPipe_BitExact]
Pass: Cold: 54.477748ms GPU, 54.503253ms CPU, 14.98s total GPU, 15.00s total wall, 275x 
Pass: Batch: 54.583780ms GPU, 15.01s total GPU, 15.01s total wall, 275x
Run:  [172/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 0.907141ms GPU, 0.931483ms CPU, 0.53s total GPU, 0.57s total wall, 582x 
Pass: Batch: 0.930106ms GPU, 0.54s total GPU, 0.54s total wall, 582x
Run:  [173/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 6.983562ms GPU, 7.008485ms CPU, 2.54s total GPU, 2.57s total wall, 364x 
Pass: Batch: 7.041211ms GPU, 2.56s total GPU, 2.56s total wall, 364x
Run:  [174/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=DualPipe_BitExact]
Pass: Cold: 54.439905ms GPU, 54.465068ms CPU, 15.03s total GPU, 15.04s total wall, 276x 
Warn: Current measurement timed out (15.01s) before accumulating min_samples (275 < 276)
Pass: Batch: 54.573621ms GPU, 15.01s total GPU, 15.01s total wall, 275x
Run:  [175/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=DualPipe_BitExact]
Pass: Cold: 2.199768ms GPU, 2.224403ms CPU, 0.93s total GPU, 0.96s total wall, 422x 
Pass: Batch: 2.208177ms GPU, 0.93s total GPU, 0.93s total wall, 422x
Run:  [176/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [177/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [178/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=DualPipe_BitExact]
Pass: Cold: 2.210303ms GPU, 2.234602ms CPU, 0.92s total GPU, 0.95s total wall, 414x 
Pass: Batch: 2.217646ms GPU, 0.92s total GPU, 0.92s total wall, 414x
Run:  [179/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [180/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=DualPipe_BitExact]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [181/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 0.251449ms GPU, 0.262473ms CPU, 0.15s total GPU, 0.20s total wall, 606x 
Run:  [182/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 1.051321ms GPU, 1.062046ms CPU, 1.21s total GPU, 1.28s total wall, 1154x 
Run:  [183/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=GradeA_TC_uFP64]
Pass: Cold: 6.238640ms GPU, 6.248989ms CPU, 5.47s total GPU, 5.51s total wall, 876x 
Run:  [184/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 0.262618ms GPU, 0.273173ms CPU, 0.24s total GPU, 0.31s total wall, 924x 
Run:  [185/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 1.045317ms GPU, 1.056581ms CPU, 1.00s total GPU, 1.06s total wall, 960x 
Run:  [186/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=GradeA_TC_uFP64]
Pass: Cold: 6.258511ms GPU, 6.269057ms CPU, 7.10s total GPU, 7.16s total wall, 1134x 
Run:  [187/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 0.266847ms GPU, 0.276955ms CPU, 0.18s total GPU, 0.23s total wall, 668x 
Run:  [188/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 1.045215ms GPU, 1.056472ms CPU, 0.99s total GPU, 1.04s total wall, 944x 
Run:  [189/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=GradeA_TC_uFP64]
Pass: Cold: 6.231486ms GPU, 6.242767ms CPU, 6.03s total GPU, 6.08s total wall, 968x 
Run:  [190/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Pass: Cold: 32.184813ms GPU, 32.195499ms CPU, 15.00s total GPU, 15.03s total wall, 466x 
Run:  [191/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [192/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [193/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Pass: Cold: 33.488992ms GPU, 33.499576ms CPU, 15.00s total GPU, 15.03s total wall, 448x 
Run:  [194/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [195/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=GradeA_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [196/210] bench_dgemm [Device=0 N=1024 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 0.261801ms GPU, 0.273542ms CPU, 0.16s total GPU, 0.21s total wall, 626x 
Run:  [197/210] bench_dgemm [Device=0 N=2048 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 1.071273ms GPU, 1.083071ms CPU, 0.97s total GPU, 1.02s total wall, 906x 
Run:  [198/210] bench_dgemm [Device=0 N=4096 Dist=Uniform Method=Exact_TC_uFP64]
Pass: Cold: 6.378866ms GPU, 6.390460ms CPU, 7.48s total GPU, 7.54s total wall, 1172x 
Run:  [199/210] bench_dgemm [Device=0 N=1024 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 0.270479ms GPU, 0.281376ms CPU, 0.20s total GPU, 0.26s total wall, 754x 
Run:  [200/210] bench_dgemm [Device=0 N=2048 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 1.076679ms GPU, 1.088320ms CPU, 1.11s total GPU, 1.17s total wall, 1030x 
Run:  [201/210] bench_dgemm [Device=0 N=4096 Dist=WideRange Method=Exact_TC_uFP64]
Pass: Cold: 6.400843ms GPU, 6.412739ms CPU, 6.73s total GPU, 6.79s total wall, 1052x 
Run:  [202/210] bench_dgemm [Device=0 N=1024 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 0.262557ms GPU, 0.274247ms CPU, 0.21s total GPU, 0.28s total wall, 812x 
Run:  [203/210] bench_dgemm [Device=0 N=2048 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 1.072642ms GPU, 1.084287ms CPU, 1.09s total GPU, 1.14s total wall, 1014x 
Run:  [204/210] bench_dgemm [Device=0 N=4096 Dist=DiagScale Method=Exact_TC_uFP64]
Pass: Cold: 6.373890ms GPU, 6.385544ms CPU, 6.22s total GPU, 6.27s total wall, 976x 
Run:  [205/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2b Method=Exact_TC_uFP64]
Pass: Cold: 33.826890ms GPU, 33.837719ms CPU, 14.99s total GPU, 15.01s total wall, 443x 
Run:  [206/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [207/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2b Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [208/210] bench_dgemm [Device=0 N=1024 Dist=Demmel_2c Method=Exact_TC_uFP64]
Pass: Cold: 35.209907ms GPU, 35.221009ms CPU, 15.00s total GPU, 15.02s total wall, 426x 
Run:  [209/210] bench_dgemm [Device=0 N=2048 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
Run:  [210/210] bench_dgemm [Device=0 N=4096 Dist=Demmel_2c Method=Exact_TC_uFP64]
Skip: Demmel 2b/2c benchmarked at N=1024
```

# Benchmark Results

## bench_dgemm

### [0] NVIDIA GeForce RTX 5090

|  N   |   Dist    |         Method          | KOrderExact | ExactMatch |      ExactULP       | ExactFrobErr | GradeARatio |    FLOPs     | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  |
|------|-----------|-------------------------|-------------|------------|---------------------|--------------|-------------|--------------|---------|------------|-------|------------|-------|----------|---------|------------|
| 1024 |   Uniform |      cuBLAS_Native_FP64 |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    302x |   1.327 ms | 0.10% |   1.309 ms | 0.04% |   1.641T |    400x |   1.304 ms |
| 2048 |   Uniform |      cuBLAS_Native_FP64 |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    414x |  10.305 ms | 0.02% |  10.288 ms | 0.01% |   1.670T |    414x |  10.283 ms |
| 4096 |   Uniform |      cuBLAS_Native_FP64 |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    187x |  80.500 ms | 0.01% |  80.482 ms | 0.01% |   1.708T |    187x |  80.472 ms |
| 1024 | WideRange |      cuBLAS_Native_FP64 |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    302x |   1.332 ms | 0.21% |   1.313 ms | 0.19% |   1.635T |    399x |   1.308 ms |
| 2048 | WideRange |      cuBLAS_Native_FP64 |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    424x |  10.310 ms | 0.16% |  10.293 ms | 0.16% |   1.669T |    424x |  10.280 ms |
| 4096 | WideRange |      cuBLAS_Native_FP64 |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    186x |  80.774 ms | 0.01% |  80.756 ms | 0.01% |   1.702T |    186x |  80.749 ms |
| 1024 | DiagScale |      cuBLAS_Native_FP64 |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    300x |   1.332 ms | 0.20% |   1.313 ms | 0.15% |   1.636T |    399x |   1.308 ms |
| 2048 | DiagScale |      cuBLAS_Native_FP64 |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    468x |  10.336 ms | 0.02% |  10.319 ms | 0.02% |   1.665T |    468x |  10.315 ms |
| 4096 | DiagScale |      cuBLAS_Native_FP64 |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    186x |  80.763 ms | 0.01% |  80.746 ms | 0.01% |   1.702T |    186x |  80.740 ms |
| 1024 | Demmel_2b |      cuBLAS_Native_FP64 |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    302x |   1.332 ms | 0.16% |   1.312 ms | 0.10% |   1.636T |    399x |   1.307 ms |
| 1024 | Demmel_2c |      cuBLAS_Native_FP64 |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |    308x |   1.332 ms | 0.32% |   1.313 ms | 0.29% |   1.636T |    399x |   1.307 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Native_FP64 |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    340x |   1.378 ms | 0.17% |   1.353 ms | 0.10% |   1.587T |    393x |   1.331 ms |
| 2048 |   Uniform |  cuBLAS_Bal_Native_FP64 |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    320x |  10.465 ms | 0.03% |  10.442 ms | 0.03% |   1.645T |    320x |  10.428 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Native_FP64 |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.292 ms | 0.01% |  81.268 ms | 0.01% |   1.691T |    185x |  81.234 ms |
| 1024 | WideRange |  cuBLAS_Bal_Native_FP64 |          no |         no |             1472315 |     5.42e-16 |    8.62e-01 |   2147483648 |    412x |   1.379 ms | 1.25% |   1.353 ms | 0.10% |   1.587T |    412x |   1.331 ms |
| 2048 | WideRange |  cuBLAS_Bal_Native_FP64 |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    342x |  10.472 ms | 0.03% |  10.448 ms | 0.03% |   1.644T |    342x |  10.430 ms |
| 4096 | WideRange |  cuBLAS_Bal_Native_FP64 |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    185x |  81.292 ms | 0.02% |  81.266 ms | 0.01% |   1.691T |    185x |  81.230 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Native_FP64 |          no |         no |            17346010 |     5.42e-16 |    8.62e-01 |   2147483648 |    304x |   1.379 ms | 0.23% |   1.353 ms | 0.11% |   1.587T |    394x |   1.330 ms |
| 2048 | DiagScale |  cuBLAS_Bal_Native_FP64 |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    354x |  10.472 ms | 0.03% |  10.449 ms | 0.03% |   1.644T |    354x |  10.428 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Native_FP64 |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    185x |  81.291 ms | 0.01% |  81.267 ms | 0.01% |   1.691T |    185x |  81.235 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Native_FP64 |          no |         no |                   7 |     9.92e-17 |    4.89e+00 |   2147483648 |    342x |   1.378 ms | 0.17% |   1.353 ms | 0.12% |   1.587T |    394x |   1.330 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Native_FP64 |          no |         no |              575398 |     1.27e-16 |    1.81e+00 |   2147483648 |    366x |   1.378 ms | 0.15% |   1.353 ms | 0.10% |   1.587T |    394x |   1.331 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Dynamic |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    354x | 460.245 us | 0.87% | 407.037 us | 0.31% |   5.276T |   1326x | 388.329 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Dynamic |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    314x |   1.543 ms | 0.32% |   1.488 ms | 0.14% |  11.548T |    354x |   1.473 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Dynamic |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    462x |   7.382 ms | 0.11% |   7.326 ms | 0.09% |  18.759T |    462x |   7.331 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Dynamic |          no |         no |             8095941 |     6.22e-16 |    9.63e-01 |   2147483648 |    302x |   1.467 ms | 0.26% |   1.414 ms | 0.10% |   1.519T |    373x |   1.393 ms |
| 2048 | WideRange | cuBLAS_FP64_Emu_Dynamic |          no |         no |             5359117 |     1.34e-15 |    2.51e+00 |  17179869184 |    346x |  10.298 ms | 0.05% |  10.245 ms | 0.02% |   1.677T |    346x |  10.201 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Dynamic |          no |         no |          2570304580 |     2.08e-15 |    2.67e+00 | 137438953472 |    186x |  80.921 ms | 0.01% |  80.864 ms | 0.01% |   1.700T |    186x |  80.804 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Dynamic |          no |         no |           201202399 |     6.22e-16 |    9.21e-01 |   2147483648 |    368x |   1.461 ms | 0.28% |   1.409 ms | 0.11% |   1.524T |    376x |   1.387 ms |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Dynamic |          no |         no |            60174102 |     1.34e-15 |    2.34e+00 |  17179869184 |    310x |  10.300 ms | 0.09% |  10.246 ms | 0.02% |   1.677T |    310x |  10.203 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Dynamic |          no |         no |            95100722 |     2.08e-15 |    2.61e+00 | 137438953472 |    186x |  80.926 ms | 0.01% |  80.868 ms | 0.01% |   1.700T |    186x |  80.803 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Dynamic |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    330x |   1.462 ms | 0.27% |   1.409 ms | 0.12% |   1.524T |    376x |   1.388 ms |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Dynamic |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |    456x |   1.462 ms | 0.28% |   1.409 ms | 0.11% |   1.524T |    456x |   1.388 ms |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    362x | 494.620 us | 0.84% | 434.804 us | 0.24% |   4.939T |   1223x | 423.678 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    308x |   1.632 ms | 0.30% |   1.572 ms | 0.16% |  10.927T |    336x |   1.555 ms |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Dynamic |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    430x |   7.903 ms | 0.10% |   7.840 ms | 0.08% |  17.531T |    430x |   7.843 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Dynamic |          no |         no |                   7 |     8.12e-17 |    1.36e-01 |   2147483648 |    302x | 494.255 us | 0.82% | 435.323 us | 0.27% |   4.933T |   1214x | 423.914 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Dynamic |          no |         no |                 104 |     8.13e-17 |    1.30e-01 |  17179869184 |    346x |   1.632 ms | 0.35% |   1.572 ms | 0.14% |  10.930T |    346x |   1.556 ms |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Dynamic |          no |         no |                  42 |     8.11e-17 |    6.59e-02 | 137438953472 |    502x |   7.915 ms | 0.13% |   7.852 ms | 0.12% |  17.503T |    502x |   7.857 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    638x | 495.688 us | 0.89% | 435.125 us | 0.25% |   4.935T |   1215x | 423.721 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    324x |   1.632 ms | 0.30% |   1.572 ms | 0.15% |  10.929T |    336x |   1.556 ms |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Dynamic |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    456x |   7.929 ms | 0.16% |   7.867 ms | 0.15% |  17.470T |    456x |   7.874 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Dynamic |          no |         no |                  11 |     1.07e-16 |    6.34e+00 |   2147483648 |    304x |   1.500 ms | 0.30% |   1.441 ms | 0.07% |   1.490T |    369x |   1.416 ms |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Dynamic |          no |         no |             1771590 |     1.33e-16 |    2.47e+00 |   2147483648 |    326x |   1.501 ms | 0.28% |   1.441 ms | 0.07% |   1.490T |    368x |   1.416 ms |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    362x | 203.567 us | 1.35% | 175.417 us | 0.47% |  12.242T |   9633x | 155.205 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    350x | 779.949 us | 0.35% | 750.323 us | 0.25% |  22.897T |    700x | 742.818 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed55 |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    384x |   4.503 ms | 1.17% |   4.472 ms | 1.17% |  30.736T |    384x |   4.529 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed55 |          no |         no | 9243411288377933196 |     9.84e-01 |    9.15e+14 |   2147483648 |    398x | 201.431 us | 1.01% | 173.110 us | 0.47% |  12.405T |   9735x | 152.390 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed55 |          no |         no | 9248276354413888817 |     9.85e-01 |    6.78e+14 |  17179869184 |    542x | 748.239 us | 0.34% | 718.921 us | 0.25% |  23.897T |    731x | 708.934 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed55 |          no |         no | 9252964132471780675 |     9.84e-01 |    4.98e+14 | 137438953472 |    318x |   4.023 ms | 0.13% |   3.992 ms | 0.13% |  34.429T |    318x |   3.994 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |          no |         no | 9246187972787185227 |     5.18e-01 |    4.86e+14 |   2147483648 |    314x | 204.071 us | 1.01% | 175.243 us | 0.44% |  12.254T |   9570x | 154.956 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |          no |         no | 9252289866639139094 |     5.18e-01 |    3.79e+14 |  17179869184 |    392x | 773.212 us | 0.31% | 743.780 us | 0.24% |  23.098T |    705x | 733.271 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed55 |          no |         no | 9256933786363036165 |     5.18e-01 |    2.57e+14 | 137438953472 |    392x |   4.345 ms | 0.84% |   4.314 ms | 0.84% |  31.858T |    392x |   4.364 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed55 |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    582x | 203.974 us | 1.07% | 175.544 us | 0.48% |  12.233T |   9366x | 155.447 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed55 |          no |         no | 9299460800117310732 |     1.76e-16 |    4.47e+14 |   2147483648 |    302x | 203.050 us | 0.71% | 175.283 us | 0.53% |  12.251T |   9666x | 154.941 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    398x | 279.647 us | 0.95% | 243.888 us | 0.34% |   8.805T |   6753x | 221.197 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    414x |   1.038 ms | 0.30% |   1.002 ms | 0.20% |  17.138T |    524x | 991.388 us |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed64 |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    406x |   5.657 ms | 0.56% |   5.620 ms | 0.56% |  24.456T |    406x |   5.674 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed64 |          no |         no | 9207843187233264966 |     2.28e-02 |    3.19e+13 |   2147483648 |    314x | 278.800 us | 1.04% | 244.423 us | 0.32% |   8.786T |   6756x | 221.417 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed64 |          no |         no | 9213566989977885665 |     2.18e-02 |    2.09e+13 |  17179869184 |    876x |   1.041 ms | 0.29% |   1.005 ms | 0.19% |  17.093T |    876x | 993.974 us |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed64 |          no |         no | 9219256747677602438 |     2.21e-02 |    1.54e+13 | 137438953472 |    448x |   5.648 ms | 0.51% |   5.611 ms | 0.51% |  24.495T |    448x |   5.657 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |          no |         no | 9220303495589367425 |     6.91e-02 |    7.04e+13 |   2147483648 |    370x | 281.309 us | 1.39% | 244.485 us | 0.31% |   8.784T |   2262x | 221.548 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |          no |         no | 9227941135491469039 |     6.83e-02 |    5.93e+13 |  17179869184 |    340x |   1.044 ms | 0.32% |   1.008 ms | 0.20% |  17.045T |    522x | 996.032 us |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed64 |          no |         no | 9232785140544260605 |     6.80e-02 |    3.88e+13 | 137438953472 |    416x |   5.692 ms | 0.58% |   5.654 ms | 0.59% |  24.306T |    416x |   5.706 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed64 |          no |         no |      54512298329158 |     8.44e-17 |    4.92e+13 |   2147483648 |    344x | 279.106 us | 0.84% | 244.759 us | 0.32% |   8.774T |   6717x | 221.498 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed64 |          no |         no | 9219611030913925198 |     8.02e-17 |    6.02e+13 |   2147483648 |    352x | 279.778 us | 0.87% | 244.789 us | 0.31% |   8.773T |   6669x | 221.738 us |
| 1024 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |          no |         no |                   1 |     8.16e-17 |    1.35e-01 |   2147483648 |    598x | 383.780 us | 0.71% | 349.083 us | 0.22% |   6.152T |   1555x | 327.307 us |
| 2048 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |          no |         no |                   1 |     8.17e-17 |    1.28e-01 |  17179869184 |    418x |   1.499 ms | 0.23% |   1.464 ms | 0.16% |  11.738T |    418x |   1.454 ms |
| 4096 |   Uniform | cuBLAS_FP64_Emu_Fixed72 |          no |         no |                   1 |     8.16e-17 |    6.59e-02 | 137438953472 |    322x |   7.460 ms | 0.13% |   7.423 ms | 0.12% |  18.516T |    322x |   7.427 ms |
| 1024 | WideRange | cuBLAS_FP64_Emu_Fixed72 |          no |         no | 9128522016880350274 |     8.95e-05 |    1.15e+11 |   2147483648 |    836x | 384.290 us | 2.32% | 349.233 us | 0.21% |   6.149T |   1549x | 327.283 us |
| 2048 | WideRange | cuBLAS_FP64_Emu_Fixed72 |          no |         no | 9133181245755446377 |     8.53e-05 |    7.71e+10 |  17179869184 |    322x |   1.502 ms | 0.23% |   1.466 ms | 0.17% |  11.715T |    357x |   1.457 ms |
| 4096 | WideRange | cuBLAS_FP64_Emu_Fixed72 |          no |         no | 9141832146177546933 |     8.66e-05 |    5.82e+10 | 137438953472 |    330x |   7.476 ms | 0.14% |   7.439 ms | 0.14% |  18.475T |    330x |   7.444 ms |
| 1024 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |          no |         no | 9142838049765457330 |     2.70e-04 |    3.17e+11 |   2147483648 |    316x | 384.487 us | 0.68% | 349.239 us | 0.18% |   6.149T |   1561x | 327.909 us |
| 2048 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |          no |         no | 9150505309027748783 |     2.66e-04 |    2.30e+11 |  17179869184 |    524x |   1.504 ms | 0.24% |   1.469 ms | 0.16% |  11.696T |    524x |   1.459 ms |
| 4096 | DiagScale | cuBLAS_FP64_Emu_Fixed72 |          no |         no | 9154834301217070435 |     2.66e-04 |    1.64e+11 | 137438953472 |    438x |   7.498 ms | 0.15% |   7.460 ms | 0.14% |  18.423T |    438x |   7.466 ms |
| 1024 | Demmel_2b | cuBLAS_FP64_Emu_Fixed72 |          no |         no |        170113521696 |     8.44e-17 |    1.36e+11 |   2147483648 |    362x | 383.471 us | 0.67% | 349.406 us | 0.21% |   6.146T |   1555x | 327.862 us |
| 1024 | Demmel_2c | cuBLAS_FP64_Emu_Fixed72 |          no |         no | 9138483877735346903 |     8.01e-17 |    2.06e+11 |   2147483648 |    344x | 383.463 us | 0.67% | 349.248 us | 0.24% |   6.149T |   1547x | 328.056 us |
| 1024 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    312x | 238.337 us | 1.10% | 203.086 us | 0.48% |  10.574T |   2670x | 189.638 us |
| 2048 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    340x | 877.486 us | 0.37% | 841.788 us | 0.26% |  20.409T |    626x | 833.297 us |
| 4096 |   Uniform |  cuBLAS_Bal_Emu_Fixed55 |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    424x |   5.011 ms | 0.93% |   4.973 ms | 0.93% |  27.635T |    424x |   5.023 ms |
| 1024 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |          no |         no |                2800 |     8.12e-17 |    1.36e-01 |   2147483648 |    358x | 238.130 us | 1.06% | 203.162 us | 0.45% |  10.570T |   2652x | 189.857 us |
| 2048 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |          no |         no |                2683 |     8.13e-17 |    1.30e-01 |  17179869184 |    342x | 879.127 us | 0.44% | 842.708 us | 0.25% |  20.386T |    624x | 834.504 us |
| 4096 | WideRange |  cuBLAS_Bal_Emu_Fixed55 |          no |         no |              105009 |     8.11e-17 |    6.59e-02 | 137438953472 |    388x |   5.013 ms | 0.93% |   4.975 ms | 0.94% |  27.623T |    388x |   5.030 ms |
| 1024 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |          no |         no |                   1 |     8.11e-17 |    1.36e-01 |   2147483648 |    430x | 237.510 us | 1.05% | 202.567 us | 0.50% |  10.601T |   2665x | 189.090 us |
| 2048 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |          no |         no |                   1 |     8.14e-17 |    1.28e-01 |  17179869184 |    308x | 879.624 us | 0.44% | 842.606 us | 0.23% |  20.389T |    626x | 834.709 us |
| 4096 | DiagScale |  cuBLAS_Bal_Emu_Fixed55 |          no |         no |                   1 |     8.11e-17 |    6.60e-02 | 137438953472 |    422x |   5.021 ms | 0.96% |   4.983 ms | 0.97% |  27.581T |    422x |   5.035 ms |
| 1024 | Demmel_2b |  cuBLAS_Bal_Emu_Fixed55 |          no |         no |    2189185967831364 |     9.76e-17 |    1.20e+15 |   2147483648 |    396x | 237.609 us | 1.14% | 202.582 us | 0.50% |  10.601T |   2663x | 189.345 us |
| 1024 | Demmel_2c |  cuBLAS_Bal_Emu_Fixed55 |          no |         no | 9300941792904889573 |     2.04e-16 |    4.60e+14 |   2147483648 |    368x | 238.242 us | 0.97% | 202.876 us | 0.45% |  10.585T |   2692x | 189.396 us |
| 1024 |   Uniform |             Native_FP64 |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    310x |   1.302 ms | 0.13% |   1.286 ms | 0.09% |   1.670T |    408x |   1.284 ms |
| 2048 |   Uniform |             Native_FP64 |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    302x |   9.154 ms | 0.05% |   9.137 ms | 0.05% |   1.880T |    302x |   9.136 ms |
| 4096 |   Uniform |             Native_FP64 |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    212x |  70.830 ms | 0.01% |  70.813 ms | 0.01% |   1.941T |    212x |  70.811 ms |
| 1024 | WideRange |             Native_FP64 |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    308x |   1.302 ms | 0.15% |   1.286 ms | 0.15% |   1.670T |    407x |   1.284 ms |
| 2048 | WideRange |             Native_FP64 |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    326x |   9.153 ms | 0.08% |   9.136 ms | 0.08% |   1.880T |    326x |   9.135 ms |
| 4096 | WideRange |             Native_FP64 |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    212x |  70.828 ms | 0.04% |  70.812 ms | 0.05% |   1.941T |    212x |  70.815 ms |
| 1024 | DiagScale |             Native_FP64 |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    338x |   1.296 ms | 0.11% |   1.280 ms | 0.08% |   1.678T |    410x |   1.278 ms |
| 2048 | DiagScale |             Native_FP64 |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    402x |   9.146 ms | 0.20% |   9.129 ms | 0.20% |   1.882T |    402x |   9.136 ms |
| 4096 | DiagScale |             Native_FP64 |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    212x |  70.818 ms | 0.11% |  70.801 ms | 0.11% |   1.941T |    212x |  70.814 ms |
| 1024 | Demmel_2b |             Native_FP64 |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    404x |   1.296 ms | 0.13% |   1.280 ms | 0.10% |   1.678T |    410x |   1.278 ms |
| 1024 | Demmel_2c |             Native_FP64 |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    392x |   1.296 ms | 0.13% |   1.280 ms | 0.10% |   1.678T |    410x |   1.278 ms |
| 1024 |   Uniform |                   uFP64 |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    506x |   1.645 ms | 0.52% |   1.623 ms | 0.54% |   1.323T |    506x |   1.618 ms |
| 2048 |   Uniform |                   uFP64 |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    320x |  11.724 ms | 0.76% |  11.702 ms | 0.77% |   1.468T |    320x |  11.714 ms |
| 4096 |   Uniform |                   uFP64 |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    163x |  92.322 ms | 0.36% |  92.300 ms | 0.36% |   1.489T |    162x |  92.627 ms |
| 1024 | WideRange |                   uFP64 |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    480x |   1.660 ms | 0.45% |   1.638 ms | 0.46% |   1.311T |    480x |   1.630 ms |
| 2048 | WideRange |                   uFP64 |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    336x |  11.807 ms | 0.74% |  11.786 ms | 0.74% |   1.458T |    336x |  11.783 ms |
| 4096 | WideRange |                   uFP64 |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    162x |  92.958 ms | 0.35% |  92.935 ms | 0.35% |   1.479T |    161x |  93.168 ms |
| 1024 | DiagScale |                   uFP64 |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    464x |   1.662 ms | 0.48% |   1.641 ms | 0.48% |   1.309T |    464x |   1.633 ms |
| 2048 | DiagScale |                   uFP64 |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    332x |  11.830 ms | 0.72% |  11.808 ms | 0.72% |   1.455T |    332x |  11.815 ms |
| 4096 | DiagScale |                   uFP64 |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    161x |  93.210 ms | 0.35% |  93.187 ms | 0.35% |   1.475T |    161x |  93.408 ms |
| 1024 | Demmel_2b |                   uFP64 |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    484x |   4.278 ms | 0.26% |   4.256 ms | 0.26% | 504.582G |    484x |   4.246 ms |
| 1024 | Demmel_2c |                   uFP64 |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    480x |   4.292 ms | 0.24% |   4.271 ms | 0.23% | 502.847G |    480x |   4.261 ms |
| 1024 |   Uniform |              uFP64_Pure |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    454x |   1.689 ms | 0.52% |   1.667 ms | 0.52% |   1.288T |    454x |   1.659 ms |
| 2048 |   Uniform |              uFP64_Pure |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    350x |  12.036 ms | 0.77% |  12.014 ms | 0.77% |   1.430T |    350x |  12.024 ms |
| 4096 |   Uniform |              uFP64_Pure |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    158x |  95.012 ms | 0.33% |  94.989 ms | 0.33% |   1.447T |    158x |  95.085 ms |
| 1024 | WideRange |              uFP64_Pure |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    466x |   1.688 ms | 0.48% |   1.667 ms | 0.49% |   1.289T |    466x |   1.659 ms |
| 2048 | WideRange |              uFP64_Pure |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    350x |  12.033 ms | 0.75% |  12.011 ms | 0.76% |   1.430T |    350x |  12.025 ms |
| 4096 | WideRange |              uFP64_Pure |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    158x |  95.111 ms | 0.35% |  95.088 ms | 0.36% |   1.445T |    158x |  95.185 ms |
| 1024 | DiagScale |              uFP64_Pure |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    486x |   1.689 ms | 0.53% |   1.667 ms | 0.51% |   1.288T |    486x |   1.659 ms |
| 2048 | DiagScale |              uFP64_Pure |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    352x |  12.036 ms | 0.78% |  12.014 ms | 0.78% |   1.430T |    352x |  12.022 ms |
| 4096 | DiagScale |              uFP64_Pure |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    158x |  95.028 ms | 0.35% |  95.003 ms | 0.35% |   1.447T |    158x |  95.063 ms |
| 1024 | Demmel_2b |              uFP64_Pure |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    376x |   8.101 ms | 0.17% |   8.079 ms | 0.17% | 265.805G |    376x |   8.065 ms |
| 1024 | Demmel_2c |              uFP64_Pure |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    340x |   8.929 ms | 0.13% |   8.907 ms | 0.13% | 241.095G |    340x |   8.891 ms |
| 1024 |   Uniform |       DualPipe_BitExact |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    522x | 931.837 us | 1.63% | 907.173 us | 1.69% |   2.367T |    552x | 931.518 us |
| 2048 |   Uniform |       DualPipe_BitExact |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    366x |   7.028 ms | 1.85% |   7.003 ms | 1.86% |   2.453T |    366x |   7.054 ms |
| 4096 |   Uniform |       DualPipe_BitExact |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    276x |  54.486 ms | 0.93% |  54.461 ms | 0.93% |   2.524T |    275x |  54.609 ms |
| 1024 | WideRange |       DualPipe_BitExact |         yes |         no |             1976839 |     1.07e-15 |    2.71e+00 |   2147483648 |    526x | 931.042 us | 1.61% | 906.628 us | 1.66% |   2.369T |    553x | 930.148 us |
| 2048 | WideRange |       DualPipe_BitExact |         yes |         no |             5594309 |     1.51e-15 |    2.66e+00 |  17179869184 |    344x |   7.017 ms | 1.93% |   6.992 ms | 1.94% |   2.457T |    344x |   7.058 ms |
| 4096 | WideRange |       DualPipe_BitExact |         yes |         no |          2570304580 |     2.14e-15 |    2.67e+00 | 137438953472 |    275x |  54.503 ms | 0.93% |  54.478 ms | 0.93% |   2.523T |    275x |  54.584 ms |
| 1024 | DiagScale |       DualPipe_BitExact |         yes |         no |           125136847 |     1.07e-15 |    2.71e+00 |   2147483648 |    582x | 931.483 us | 1.64% | 907.141 us | 1.68% |   2.367T |    582x | 930.106 us |
| 2048 | DiagScale |       DualPipe_BitExact |         yes |         no |             7101512 |     1.51e-15 |    2.79e+00 |  17179869184 |    364x |   7.008 ms | 1.87% |   6.984 ms | 1.88% |   2.460T |    364x |   7.041 ms |
| 4096 | DiagScale |       DualPipe_BitExact |         yes |         no |            95100722 |     2.14e-15 |    2.61e+00 | 137438953472 |    276x |  54.465 ms | 0.98% |  54.440 ms | 0.99% |   2.525T |    275x |  54.574 ms |
| 1024 | Demmel_2b |       DualPipe_BitExact |         yes |         no |                  32 |     1.75e-16 |    1.90e+01 |   2147483648 |    422x |   2.224 ms | 1.07% |   2.200 ms | 1.09% | 976.232G |    422x |   2.208 ms |
| 1024 | Demmel_2c |       DualPipe_BitExact |         yes |         no |             2961475 |     1.75e-16 |    4.14e+00 |   2147483648 |    414x |   2.235 ms | 1.14% |   2.210 ms | 1.15% | 971.579G |    414x |   2.218 ms |
| 1024 |   Uniform |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    606x | 262.473 us | 1.14% | 251.449 us | 1.23% |   8.540T |         |            |
| 2048 |   Uniform |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1154x |   1.062 ms | 1.79% |   1.051 ms | 1.83% |  16.341T |         |            |
| 4096 |   Uniform |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    876x |   6.249 ms | 1.46% |   6.239 ms | 1.46% |  22.030T |         |            |
| 1024 | WideRange |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    924x | 273.173 us | 2.03% | 262.618 us | 2.24% |   8.177T |         |            |
| 2048 | WideRange |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    960x |   1.057 ms | 1.59% |   1.045 ms | 1.61% |  16.435T |         |            |
| 4096 | WideRange |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1134x |   6.269 ms | 1.33% |   6.259 ms | 1.33% |  21.960T |         |            |
| 1024 | DiagScale |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    668x | 276.955 us | 1.44% | 266.847 us | 1.51% |   8.048T |         |            |
| 2048 | DiagScale |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    944x |   1.056 ms | 2.39% |   1.045 ms | 2.38% |  16.437T |         |            |
| 4096 | DiagScale |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    968x |   6.243 ms | 1.43% |   6.231 ms | 1.44% |  22.056T |         |            |
| 1024 | Demmel_2b |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    466x |  32.195 ms | 0.41% |  32.185 ms | 0.41% |  66.724G |         |            |
| 1024 | Demmel_2c |         GradeA_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    448x |  33.500 ms | 0.32% |  33.489 ms | 0.32% |  64.125G |         |            |
| 1024 |   Uniform |          Exact_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    626x | 273.542 us | 1.06% | 261.801 us | 1.02% |   8.203T |         |            |
| 2048 |   Uniform |          Exact_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |    906x |   1.083 ms | 1.55% |   1.071 ms | 1.56% |  16.037T |         |            |
| 4096 |   Uniform |          Exact_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1172x |   6.390 ms | 1.30% |   6.379 ms | 1.30% |  21.546T |         |            |
| 1024 | WideRange |          Exact_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    754x | 281.376 us | 1.02% | 270.479 us | 0.96% |   7.940T |         |            |
| 2048 | WideRange |          Exact_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1030x |   1.088 ms | 1.46% |   1.077 ms | 1.46% |  15.956T |         |            |
| 4096 | WideRange |          Exact_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |   1052x |   6.413 ms | 1.37% |   6.401 ms | 1.37% |  21.472T |         |            |
| 1024 | DiagScale |          Exact_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    812x | 274.247 us | 1.31% | 262.557 us | 1.26% |   8.179T |         |            |
| 2048 | DiagScale |          Exact_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |  17179869184 |   1014x |   1.084 ms | 1.48% |   1.073 ms | 1.48% |  16.016T |         |            |
| 4096 | DiagScale |          Exact_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 | 137438953472 |    976x |   6.386 ms | 1.42% |   6.374 ms | 1.42% |  21.563T |         |            |
| 1024 | Demmel_2b |          Exact_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    443x |  33.838 ms | 0.55% |  33.827 ms | 0.55% |  63.485G |         |            |
| 1024 | Demmel_2c |          Exact_TC_uFP64 |          no |        yes |                   0 |     0.00e+00 |    0.00e+00 |   2147483648 |    426x |  35.221 ms | 0.52% |  35.210 ms | 0.52% |  60.991G |         |            |
