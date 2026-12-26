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
Pass: Cold: 0.581632ms GPU, 0.595893ms CPU, 0.06s total GPU, 0.07s total wall, 104x 
Pass: Batch: 0.578080ms GPU, 0.52s total GPU, 0.52s total wall, 906x
Run:  [2/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.581706ms GPU, 0.595957ms CPU, 0.02s total GPU, 0.02s total wall, 28x 
Pass: Batch: 0.578081ms GPU, 0.52s total GPU, 0.52s total wall, 904x
Run:  [3/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Native_FP64]
Pass: Cold: 0.581724ms GPU, 0.595466ms CPU, 0.01s total GPU, 0.01s total wall, 22x 
Pass: Batch: 0.577972ms GPU, 0.52s total GPU, 0.52s total wall, 905x
Run:  [4/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Native_FP64]
Pass: Cold: 0.599692ms GPU, 0.614561ms CPU, 0.23s total GPU, 0.25s total wall, 376x 
Pass: Batch: 0.590773ms GPU, 0.52s total GPU, 0.52s total wall, 886x
Run:  [5/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600209ms GPU, 0.614546ms CPU, 0.13s total GPU, 0.14s total wall, 212x 
Pass: Batch: 0.590686ms GPU, 0.52s total GPU, 0.52s total wall, 886x
Run:  [6/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Native_FP64]
Pass: Cold: 0.600188ms GPU, 0.614526ms CPU, 0.16s total GPU, 0.18s total wall, 264x 
Pass: Batch: 0.590516ms GPU, 0.52s total GPU, 0.52s total wall, 884x
Run:  [7/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64]
Pass: Cold: 0.610448ms GPU, 0.625357ms CPU, 0.22s total GPU, 0.25s total wall, 368x 
Pass: Batch: 0.566696ms GPU, 0.53s total GPU, 0.53s total wall, 929x
Run:  [8/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.618215ms GPU, 0.632378ms CPU, 0.23s total GPU, 0.26s total wall, 380x 
Pass: Batch: 0.567646ms GPU, 0.52s total GPU, 0.52s total wall, 921x
Run:  [9/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64]
Pass: Cold: 0.622957ms GPU, 0.636828ms CPU, 0.20s total GPU, 0.22s total wall, 326x 
Pass: Batch: 0.571938ms GPU, 0.52s total GPU, 0.52s total wall, 908x
Run:  [10/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64]
Pass: Cold: 0.618428ms GPU, 0.632471ms CPU, 0.31s total GPU, 0.34s total wall, 504x 
Pass: Batch: 0.614222ms GPU, 0.52s total GPU, 0.52s total wall, 852x
Run:  [11/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.616610ms GPU, 0.630885ms CPU, 0.32s total GPU, 0.35s total wall, 514x 
Pass: Batch: 0.612741ms GPU, 0.52s total GPU, 0.52s total wall, 856x
Run:  [12/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64]
Pass: Cold: 0.615480ms GPU, 0.629488ms CPU, 0.29s total GPU, 0.32s total wall, 470x 
Pass: Batch: 0.611213ms GPU, 0.53s total GPU, 0.53s total wall, 860x
Run:  [13/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_pure]
Pass: Cold: 0.671754ms GPU, 0.685810ms CPU, 0.22s total GPU, 0.24s total wall, 322x 
Pass: Batch: 0.606827ms GPU, 0.52s total GPU, 0.52s total wall, 851x
Run:  [14/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_pure]
Pass: Cold: 0.669963ms GPU, 0.683879ms CPU, 0.32s total GPU, 0.35s total wall, 484x 
Pass: Batch: 0.604950ms GPU, 0.52s total GPU, 0.52s total wall, 861x
Run:  [15/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_pure]
Pass: Cold: 0.698414ms GPU, 0.711985ms CPU, 0.22s total GPU, 0.24s total wall, 310x 
Pass: Batch: 0.626857ms GPU, 0.52s total GPU, 0.52s total wall, 825x
Run:  [16/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_pure]
Pass: Cold: 0.619983ms GPU, 0.634001ms CPU, 0.30s total GPU, 0.33s total wall, 484x 
Pass: Batch: 0.620335ms GPU, 0.53s total GPU, 0.53s total wall, 849x
Run:  [17/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_pure]
Pass: Cold: 0.621077ms GPU, 0.639006ms CPU, 0.29s total GPU, 0.32s total wall, 468x 
Pass: Batch: 0.618456ms GPU, 0.53s total GPU, 0.53s total wall, 850x
Run:  [18/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_pure]
Pass: Cold: 0.622580ms GPU, 0.636642ms CPU, 0.29s total GPU, 0.32s total wall, 470x 
Pass: Batch: 0.619879ms GPU, 0.52s total GPU, 0.52s total wall, 846x
Run:  [19/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.466920ms GPU, 0.480597ms CPU, 0.22s total GPU, 0.25s total wall, 474x 
Pass: Batch: 0.393512ms GPU, 0.51s total GPU, 0.51s total wall, 1306x
Run:  [20/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.466340ms GPU, 0.480103ms CPU, 0.15s total GPU, 0.17s total wall, 322x 
Pass: Batch: 0.393378ms GPU, 0.52s total GPU, 0.52s total wall, 1330x
Run:  [21/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_DualPipe]
Pass: Cold: 0.470157ms GPU, 0.483961ms CPU, 0.14s total GPU, 0.16s total wall, 306x 
Pass: Batch: 0.397104ms GPU, 0.52s total GPU, 0.52s total wall, 1311x
Run:  [22/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.496556ms GPU, 0.510536ms CPU, 0.35s total GPU, 0.40s total wall, 708x 
Pass: Batch: 0.491706ms GPU, 0.52s total GPU, 0.52s total wall, 1062x
Run:  [23/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.500675ms GPU, 0.514446ms CPU, 0.24s total GPU, 0.27s total wall, 480x 
Pass: Batch: 0.491379ms GPU, 0.52s total GPU, 0.52s total wall, 1055x
Run:  [24/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_DualPipe]
Pass: Cold: 0.496115ms GPU, 0.510035ms CPU, 0.15s total GPU, 0.17s total wall, 312x 
Pass: Batch: 0.485854ms GPU, 0.52s total GPU, 0.52s total wall, 1067x
Run:  [25/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.252476ms GPU, 1.266065ms CPU, 0.39s total GPU, 0.41s total wall, 314x 
Pass: Batch: 1.247725ms GPU, 0.52s total GPU, 0.52s total wall, 420x
Run:  [26/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 1.137198ms GPU, 1.150732ms CPU, 0.35s total GPU, 0.37s total wall, 308x 
Pass: Batch: 1.132117ms GPU, 0.53s total GPU, 0.53s total wall, 465x
Run:  [27/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=SoftFloat]
Pass: Cold: 0.927923ms GPU, 0.941442ms CPU, 0.28s total GPU, 0.30s total wall, 302x 
Pass: Batch: 0.920711ms GPU, 0.52s total GPU, 0.52s total wall, 569x
Run:  [28/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=SoftFloat]
Pass: Cold: 1.167092ms GPU, 1.181003ms CPU, 0.62s total GPU, 0.65s total wall, 532x 
Pass: Batch: 1.166731ms GPU, 0.62s total GPU, 0.62s total wall, 532x
Run:  [29/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 1.060216ms GPU, 1.074236ms CPU, 0.35s total GPU, 0.37s total wall, 332x 
Pass: Batch: 1.057206ms GPU, 0.52s total GPU, 0.52s total wall, 493x
Run:  [30/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=SoftFloat]
Pass: Cold: 0.866009ms GPU, 0.879949ms CPU, 0.27s total GPU, 0.29s total wall, 312x 
Pass: Batch: 0.860005ms GPU, 0.52s total GPU, 0.52s total wall, 606x
Run:  [31/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.503714ms GPU, 0.517477ms CPU, 0.16s total GPU, 0.18s total wall, 324x 
Pass: Batch: 0.476930ms GPU, 0.53s total GPU, 0.53s total wall, 1101x
Run:  [32/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.507477ms GPU, 0.521104ms CPU, 0.19s total GPU, 0.21s total wall, 374x 
Pass: Batch: 0.475791ms GPU, 0.52s total GPU, 0.52s total wall, 1099x
Run:  [33/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=uFP64_fast]
Pass: Cold: 0.500789ms GPU, 0.514421ms CPU, 0.17s total GPU, 0.19s total wall, 340x 
Pass: Batch: 0.485037ms GPU, 0.52s total GPU, 0.52s total wall, 1069x
Run:  [34/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.617627ms GPU, 0.631660ms CPU, 0.31s total GPU, 0.34s total wall, 494x 
Pass: Batch: 0.611150ms GPU, 0.52s total GPU, 0.52s total wall, 857x
Run:  [35/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.616538ms GPU, 0.630238ms CPU, 0.30s total GPU, 0.33s total wall, 482x 
Pass: Batch: 0.609396ms GPU, 0.52s total GPU, 0.52s total wall, 849x
Run:  [36/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=uFP64_fast]
Pass: Cold: 0.614404ms GPU, 0.628264ms CPU, 0.31s total GPU, 0.34s total wall, 498x 
Pass: Batch: 0.607949ms GPU, 0.52s total GPU, 0.52s total wall, 855x
Run:  [37/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.170338ms GPU, 0.183880ms CPU, 0.10s total GPU, 0.13s total wall, 576x 
Pass: Batch: 0.169878ms GPU, 0.52s total GPU, 0.52s total wall, 3055x
Run:  [38/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.171377ms GPU, 0.184864ms CPU, 0.05s total GPU, 0.07s total wall, 302x 
Pass: Batch: 0.169505ms GPU, 0.52s total GPU, 0.52s total wall, 3041x
Run:  [39/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=DF64_48b]
Pass: Cold: 0.168077ms GPU, 0.183107ms CPU, 0.01s total GPU, 0.01s total wall, 58x 
Pass: Batch: 0.163477ms GPU, 0.50s total GPU, 0.50s total wall, 3065x
Run:  [40/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=DF64_48b]
Pass: Cold: 0.384514ms GPU, 0.398440ms CPU, 0.14s total GPU, 0.17s total wall, 374x 
Pass: Batch: 0.367067ms GPU, 0.51s total GPU, 0.51s total wall, 1401x
Run:  [41/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.383526ms GPU, 0.397596ms CPU, 0.14s total GPU, 0.17s total wall, 376x 
Pass: Batch: 0.366531ms GPU, 0.52s total GPU, 0.52s total wall, 1408x
Run:  [42/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=DF64_48b]
Pass: Cold: 0.379287ms GPU, 0.393568ms CPU, 0.13s total GPU, 0.15s total wall, 336x 
Pass: Batch: 0.365701ms GPU, 0.52s total GPU, 0.52s total wall, 1415x
Run:  [43/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.418816ms GPU, 0.432631ms CPU, 0.15s total GPU, 0.17s total wall, 356x 
Pass: Batch: 0.388838ms GPU, 0.53s total GPU, 0.53s total wall, 1360x
Run:  [44/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.421838ms GPU, 0.435539ms CPU, 0.24s total GPU, 0.28s total wall, 574x 
Pass: Batch: 0.388744ms GPU, 0.53s total GPU, 0.53s total wall, 1369x
Run:  [45/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=TF72_72b]
Pass: Cold: 0.419783ms GPU, 0.433431ms CPU, 0.14s total GPU, 0.16s total wall, 330x 
Pass: Batch: 0.384864ms GPU, 0.53s total GPU, 0.53s total wall, 1366x
Run:  [46/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=TF72_72b]
Pass: Cold: 0.575445ms GPU, 0.589226ms CPU, 0.28s total GPU, 0.32s total wall, 494x 
Pass: Batch: 0.569699ms GPU, 0.52s total GPU, 0.52s total wall, 918x
Run:  [47/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.576146ms GPU, 0.589953ms CPU, 0.19s total GPU, 0.21s total wall, 330x 
Pass: Batch: 0.568387ms GPU, 0.52s total GPU, 0.52s total wall, 918x
Run:  [48/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=TF72_72b]
Pass: Cold: 0.566042ms GPU, 0.580020ms CPU, 0.21s total GPU, 0.24s total wall, 374x 
Pass: Batch: 0.555585ms GPU, 0.52s total GPU, 0.52s total wall, 940x
Run:  [49/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.099440ms GPU, 0.113221ms CPU, 0.04s total GPU, 0.06s total wall, 394x 
Pass: Batch: 0.097841ms GPU, 0.52s total GPU, 0.52s total wall, 5293x
Run:  [50/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.099255ms GPU, 0.113258ms CPU, 0.04s total GPU, 0.07s total wall, 444x 
Pass: Batch: 0.097584ms GPU, 0.53s total GPU, 0.53s total wall, 5389x
Run:  [51/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.098304ms GPU, 0.112200ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.094139ms GPU, 0.50s total GPU, 0.50s total wall, 5326x
Run:  [52/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.377334ms GPU, 0.391276ms CPU, 0.11s total GPU, 0.13s total wall, 302x 
Pass: Batch: 0.362857ms GPU, 0.52s total GPU, 0.52s total wall, 1437x
Run:  [53/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.376974ms GPU, 0.390725ms CPU, 0.14s total GPU, 0.16s total wall, 360x 
Pass: Batch: 0.362742ms GPU, 0.52s total GPU, 0.52s total wall, 1427x
Run:  [54/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.376779ms GPU, 0.390753ms CPU, 0.13s total GPU, 0.15s total wall, 350x 
Pass: Batch: 0.362773ms GPU, 0.52s total GPU, 0.52s total wall, 1429x
Run:  [55/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.170951ms GPU, 0.184713ms CPU, 0.09s total GPU, 0.12s total wall, 524x 
Pass: Batch: 0.169475ms GPU, 0.52s total GPU, 0.52s total wall, 3068x
Run:  [56/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.172920ms GPU, 0.186558ms CPU, 0.07s total GPU, 0.10s total wall, 426x 
Pass: Batch: 0.169998ms GPU, 0.52s total GPU, 0.52s total wall, 3054x
Run:  [57/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp32mp2_high]
Pass: Cold: 0.175044ms GPU, 0.188468ms CPU, 0.07s total GPU, 0.10s total wall, 406x 
Pass: Batch: 0.171055ms GPU, 0.51s total GPU, 0.51s total wall, 2993x
Run:  [58/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.383076ms GPU, 0.396823ms CPU, 0.16s total GPU, 0.19s total wall, 424x 
Pass: Batch: 0.365447ms GPU, 0.52s total GPU, 0.52s total wall, 1413x
Run:  [59/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.381359ms GPU, 0.395017ms CPU, 0.18s total GPU, 0.21s total wall, 466x 
Pass: Batch: 0.365469ms GPU, 0.52s total GPU, 0.52s total wall, 1414x
Run:  [60/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp32mp2_high]
Pass: Cold: 0.379636ms GPU, 0.393424ms CPU, 0.12s total GPU, 0.14s total wall, 314x 
Pass: Batch: 0.365396ms GPU, 0.52s total GPU, 0.52s total wall, 1425x
Run:  [61/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.530985ms GPU, 0.544685ms CPU, 0.24s total GPU, 0.27s total wall, 448x 
Pass: Batch: 0.497265ms GPU, 0.52s total GPU, 0.52s total wall, 1049x
Run:  [62/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.536766ms GPU, 0.550741ms CPU, 0.21s total GPU, 0.23s total wall, 388x 
Pass: Batch: 0.497771ms GPU, 0.52s total GPU, 0.52s total wall, 1040x
Run:  [63/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_mid]
Pass: Cold: 0.533104ms GPU, 0.546737ms CPU, 0.21s total GPU, 0.23s total wall, 394x 
Pass: Batch: 0.491433ms GPU, 0.52s total GPU, 0.52s total wall, 1050x
Run:  [64/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.560574ms GPU, 0.574751ms CPU, 0.30s total GPU, 0.33s total wall, 534x 
Pass: Batch: 0.555762ms GPU, 0.52s total GPU, 0.52s total wall, 942x
Run:  [65/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.559759ms GPU, 0.573572ms CPU, 0.29s total GPU, 0.32s total wall, 516x 
Pass: Batch: 0.554938ms GPU, 0.52s total GPU, 0.52s total wall, 946x
Run:  [66/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_mid]
Pass: Cold: 0.544768ms GPU, 0.558694ms CPU, 0.25s total GPU, 0.28s total wall, 454x 
Pass: Batch: 0.538933ms GPU, 0.52s total GPU, 0.52s total wall, 964x
Run:  [67/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.024950ms GPU, 1.038713ms CPU, 0.39s total GPU, 0.42s total wall, 384x 
Pass: Batch: 0.925439ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [68/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.024768ms GPU, 1.038341ms CPU, 0.47s total GPU, 0.50s total wall, 456x 
Pass: Batch: 0.925211ms GPU, 0.52s total GPU, 0.52s total wall, 562x
Run:  [69/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_high]
Pass: Cold: 1.075165ms GPU, 1.089029ms CPU, 0.51s total GPU, 0.54s total wall, 478x 
Pass: Batch: 0.975784ms GPU, 0.52s total GPU, 0.52s total wall, 534x
Run:  [70/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.002688ms GPU, 1.016556ms CPU, 0.32s total GPU, 0.34s total wall, 320x 
Pass: Batch: 1.000984ms GPU, 0.52s total GPU, 0.52s total wall, 522x
Run:  [71/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.005534ms GPU, 1.019301ms CPU, 0.36s total GPU, 0.38s total wall, 360x 
Pass: Batch: 1.001655ms GPU, 0.52s total GPU, 0.52s total wall, 521x
Run:  [72/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_high]
Pass: Cold: 1.052391ms GPU, 1.066135ms CPU, 0.32s total GPU, 0.34s total wall, 308x 
Pass: Batch: 1.045213ms GPU, 0.52s total GPU, 0.52s total wall, 500x
Run:  [73/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.451483ms GPU, 0.465150ms CPU, 0.15s total GPU, 0.17s total wall, 324x 
Pass: Batch: 0.420596ms GPU, 0.52s total GPU, 0.52s total wall, 1236x
Run:  [74/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.451820ms GPU, 0.466166ms CPU, 0.15s total GPU, 0.17s total wall, 338x 
Pass: Batch: 0.420322ms GPU, 0.52s total GPU, 0.52s total wall, 1230x
Run:  [75/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.449048ms GPU, 0.462765ms CPU, 0.15s total GPU, 0.17s total wall, 328x 
Pass: Batch: 0.415554ms GPU, 0.52s total GPU, 0.52s total wall, 1242x
Run:  [76/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.802953ms GPU, 0.817295ms CPU, 0.30s total GPU, 0.32s total wall, 372x 
Pass: Batch: 0.785107ms GPU, 0.52s total GPU, 0.52s total wall, 660x
Run:  [77/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.801746ms GPU, 0.815506ms CPU, 0.29s total GPU, 0.31s total wall, 360x 
Pass: Batch: 0.783825ms GPU, 0.52s total GPU, 0.52s total wall, 658x
Run:  [78/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 0.792335ms GPU, 0.806091ms CPU, 0.24s total GPU, 0.26s total wall, 306x 
Pass: Batch: 0.772138ms GPU, 0.52s total GPU, 0.52s total wall, 675x
Run:  [79/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.620016ms GPU, 0.633676ms CPU, 0.20s total GPU, 0.22s total wall, 322x 
Pass: Batch: 0.578405ms GPU, 0.52s total GPU, 0.52s total wall, 896x
Run:  [80/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.621900ms GPU, 0.635565ms CPU, 0.23s total GPU, 0.25s total wall, 364x 
Pass: Batch: 0.578192ms GPU, 0.52s total GPU, 0.52s total wall, 895x
Run:  [81/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.621532ms GPU, 0.635187ms CPU, 0.21s total GPU, 0.23s total wall, 338x 
Pass: Batch: 0.577366ms GPU, 0.52s total GPU, 0.52s total wall, 900x
Run:  [82/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.828108ms GPU, 0.842132ms CPU, 0.36s total GPU, 0.39s total wall, 432x 
Pass: Batch: 0.813318ms GPU, 0.52s total GPU, 0.52s total wall, 641x
Run:  [83/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.825910ms GPU, 0.845322ms CPU, 0.31s total GPU, 0.34s total wall, 376x 
Pass: Batch: 0.811795ms GPU, 0.52s total GPU, 0.52s total wall, 640x
Run:  [84/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=CCCL_fp64emu_unp_high]
Pass: Cold: 0.823712ms GPU, 0.837635ms CPU, 0.28s total GPU, 0.30s total wall, 340x 
Pass: Batch: 0.807688ms GPU, 0.52s total GPU, 0.52s total wall, 643x
Run:  [85/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.498820ms GPU, 0.512522ms CPU, 0.20s total GPU, 0.23s total wall, 392x 
Pass: Batch: 0.459866ms GPU, 0.52s total GPU, 0.52s total wall, 1139x
Run:  [86/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 0.387031ms GPU, 0.400983ms CPU, 0.18s total GPU, 0.22s total wall, 454x 
Pass: Batch: 0.352133ms GPU, 0.52s total GPU, 0.52s total wall, 1486x
Run:  [87/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=FP32_Expansion]
Pass: Cold: 1.315830ms GPU, 1.329625ms CPU, 0.52s total GPU, 0.56s total wall, 396x 
Pass: Batch: 1.308429ms GPU, 0.52s total GPU, 0.52s total wall, 400x
Run:  [88/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [89/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [90/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=FP32_Expansion]
Skip: algorithm has no call variant
Run:  [91/194] bench_orient2d [Device=0 Input=Random TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041211ms GPU, 0.054708ms CPU, 0.01s total GPU, 0.03s total wall, 302x 
Pass: Batch: 0.008997ms GPU, 1.01s total GPU, 1.01s total wall, 112140x
Run:  [92/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041222ms GPU, 0.054673ms CPU, 0.01s total GPU, 0.04s total wall, 328x 
Pass: Batch: 0.009055ms GPU, 1.03s total GPU, 1.03s total wall, 113952x
Run:  [93/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=inline Method=Int128_Bounded]
Pass: Cold: 0.041192ms GPU, 0.054773ms CPU, 0.02s total GPU, 0.04s total wall, 388x 
Pass: Batch: 0.008777ms GPU, 0.89s total GPU, 0.89s total wall, 101526x
Run:  [94/194] bench_orient2d [Device=0 Input=Random TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [95/194] bench_orient2d [Device=0 Input=NearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [96/194] bench_orient2d [Device=0 Input=WideNearCollinear TwoSum=call Method=Int128_Bounded]
Skip: algorithm has no call variant
Run:  [97/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Native_FP64]
Pass: Cold: 0.043008ms GPU, 0.059243ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.26s total GPU, 1.26s total wall, 68433x
Run:  [98/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Native_FP64]
Pass: Cold: 0.041001ms GPU, 0.054662ms CPU, 0.00s total GPU, 0.01s total wall, 98x 
Pass: Batch: 0.015544ms GPU, 1.15s total GPU, 1.15s total wall, 74196x
Run:  [99/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Native_FP64]
Pass: Cold: 0.076067ms GPU, 0.092438ms CPU, 0.03s total GPU, 0.05s total wall, 350x 
Pass: Batch: 0.047081ms GPU, 1.48s total GPU, 1.48s total wall, 31446x
Run:  [100/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Native_FP64]
Pass: Cold: 0.205504ms GPU, 0.219305ms CPU, 0.08s total GPU, 0.11s total wall, 390x 
Pass: Batch: 0.200251ms GPU, 0.53s total GPU, 0.53s total wall, 2637x
Run:  [101/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Native_FP64]
Pass: Cold: 0.104132ms GPU, 0.120166ms CPU, 0.03s total GPU, 0.05s total wall, 314x 
Pass: Batch: 0.077780ms GPU, 0.52s total GPU, 0.52s total wall, 6653x
Run:  [102/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Native_FP64]
Pass: Cold: 0.511348ms GPU, 0.525844ms CPU, 0.19s total GPU, 0.23s total wall, 374x 
Pass: Batch: 0.506589ms GPU, 0.52s total GPU, 0.52s total wall, 1028x
Run:  [103/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Native_FP64]
Pass: Cold: 0.131072ms GPU, 0.149264ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.106556ms GPU, 0.50s total GPU, 0.50s total wall, 4719x
Run:  [104/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Native_FP64]
Pass: Cold: 0.591930ms GPU, 0.606112ms CPU, 0.19s total GPU, 0.22s total wall, 318x 
Pass: Batch: 0.587398ms GPU, 0.53s total GPU, 0.53s total wall, 899x
Run:  [105/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Native_FP64]
Pass: Cold: 0.239733ms GPU, 0.256060ms CPU, 0.08s total GPU, 0.10s total wall, 320x 
Pass: Batch: 0.215127ms GPU, 0.52s total GPU, 0.52s total wall, 2395x
Run:  [106/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Native_FP64]
Pass: Cold: 0.609728ms GPU, 0.623428ms CPU, 0.19s total GPU, 0.22s total wall, 316x 
Pass: Batch: 0.605004ms GPU, 0.52s total GPU, 0.52s total wall, 865x
Run:  [107/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Native_FP64]
Pass: Cold: 0.402574ms GPU, 0.419228ms CPU, 0.13s total GPU, 0.15s total wall, 318x 
Pass: Batch: 0.377700ms GPU, 0.52s total GPU, 0.52s total wall, 1379x
Run:  [108/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Native_FP64]
Pass: Cold: 0.610064ms GPU, 0.623809ms CPU, 0.19s total GPU, 0.22s total wall, 314x 
Pass: Batch: 0.605108ms GPU, 0.52s total GPU, 0.52s total wall, 862x
Run:  [109/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Native_FP64]
Pass: Cold: 0.728059ms GPU, 0.744697ms CPU, 0.25s total GPU, 0.27s total wall, 342x 
Pass: Batch: 0.702359ms GPU, 0.52s total GPU, 0.52s total wall, 743x
Run:  [110/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Native_FP64]
Pass: Cold: 0.611062ms GPU, 0.625112ms CPU, 0.23s total GPU, 0.26s total wall, 378x 
Pass: Batch: 0.605148ms GPU, 0.52s total GPU, 0.52s total wall, 864x
Run:  [111/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64]
Pass: Cold: 0.043007ms GPU, 0.061155ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.018441ms GPU, 1.23s total GPU, 1.23s total wall, 66678x
Run:  [112/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64]
Pass: Cold: 0.040960ms GPU, 0.055046ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015604ms GPU, 1.17s total GPU, 1.17s total wall, 74760x
Run:  [113/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64]
Pass: Cold: 0.085818ms GPU, 0.102830ms CPU, 0.03s total GPU, 0.05s total wall, 316x 
Pass: Batch: 0.055323ms GPU, 1.44s total GPU, 1.44s total wall, 26064x
Run:  [114/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64]
Pass: Cold: 0.232912ms GPU, 0.246905ms CPU, 0.09s total GPU, 0.12s total wall, 366x 
Pass: Batch: 0.225986ms GPU, 0.52s total GPU, 0.52s total wall, 2302x
Run:  [115/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64]
Pass: Cold: 0.100352ms GPU, 0.118683ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.073467ms GPU, 0.50s total GPU, 0.50s total wall, 6847x
Run:  [116/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64]
Pass: Cold: 0.469919ms GPU, 0.483692ms CPU, 0.18s total GPU, 0.21s total wall, 378x 
Pass: Batch: 0.460766ms GPU, 0.52s total GPU, 0.52s total wall, 1123x
Run:  [117/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64]
Pass: Cold: 0.126829ms GPU, 0.143319ms CPU, 0.04s total GPU, 0.06s total wall, 328x 
Pass: Batch: 0.101096ms GPU, 1.46s total GPU, 1.46s total wall, 14472x
Run:  [118/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64]
Pass: Cold: 0.518077ms GPU, 0.532135ms CPU, 0.16s total GPU, 0.18s total wall, 302x 
Pass: Batch: 0.510224ms GPU, 0.52s total GPU, 0.52s total wall, 1024x
Run:  [119/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64]
Pass: Cold: 0.224429ms GPU, 0.241115ms CPU, 0.09s total GPU, 0.12s total wall, 418x 
Pass: Batch: 0.199260ms GPU, 0.51s total GPU, 0.51s total wall, 2556x
Run:  [120/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64]
Pass: Cold: 0.548057ms GPU, 0.561787ms CPU, 0.17s total GPU, 0.20s total wall, 312x 
Pass: Batch: 0.544235ms GPU, 0.53s total GPU, 0.53s total wall, 967x
Run:  [121/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64]
Pass: Cold: 0.370786ms GPU, 0.388099ms CPU, 0.13s total GPU, 0.15s total wall, 340x 
Pass: Batch: 0.350803ms GPU, 0.53s total GPU, 0.53s total wall, 1508x
Run:  [122/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64]
Pass: Cold: 0.615117ms GPU, 0.629241ms CPU, 0.24s total GPU, 0.27s total wall, 386x 
Pass: Batch: 0.607157ms GPU, 0.52s total GPU, 0.52s total wall, 857x
Run:  [123/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64]
Pass: Cold: 0.703934ms GPU, 0.720825ms CPU, 0.25s total GPU, 0.27s total wall, 354x 
Pass: Batch: 0.684155ms GPU, 0.52s total GPU, 0.52s total wall, 760x
Run:  [124/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64]
Pass: Cold: 0.629462ms GPU, 0.643604ms CPU, 0.30s total GPU, 0.33s total wall, 478x 
Pass: Batch: 0.626467ms GPU, 0.51s total GPU, 0.51s total wall, 821x
Run:  [125/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=uFP64_pure]
Pass: Cold: 0.043101ms GPU, 0.061079ms CPU, 0.00s total GPU, 0.00s total wall, 22x 
Pass: Batch: 0.018441ms GPU, 1.21s total GPU, 1.21s total wall, 65439x
Run:  [126/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=uFP64_pure]
Pass: Cold: 0.040960ms GPU, 0.056482ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.017803ms GPU, 1.21s total GPU, 1.21s total wall, 67869x
Run:  [127/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=uFP64_pure]
Pass: Cold: 0.087343ms GPU, 0.103726ms CPU, 0.04s total GPU, 0.06s total wall, 416x 
Pass: Batch: 0.057340ms GPU, 1.49s total GPU, 1.49s total wall, 26064x
Run:  [128/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=uFP64_pure]
Pass: Cold: 0.307859ms GPU, 0.321893ms CPU, 0.12s total GPU, 0.15s total wall, 382x 
Pass: Batch: 0.301621ms GPU, 0.53s total GPU, 0.53s total wall, 1753x
Run:  [129/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=uFP64_pure]
Pass: Cold: 0.102400ms GPU, 0.118740ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.075639ms GPU, 0.51s total GPU, 0.51s total wall, 6804x
Run:  [130/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=uFP64_pure]
Pass: Cold: 0.580280ms GPU, 0.594054ms CPU, 0.17s total GPU, 0.20s total wall, 300x 
Pass: Batch: 0.572401ms GPU, 0.52s total GPU, 0.52s total wall, 916x
Run:  [131/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=uFP64_pure]
Pass: Cold: 0.138120ms GPU, 0.154899ms CPU, 0.05s total GPU, 0.07s total wall, 362x 
Pass: Batch: 0.112665ms GPU, 0.51s total GPU, 0.51s total wall, 4511x
Run:  [132/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=uFP64_pure]
Pass: Cold: 0.609428ms GPU, 0.623196ms CPU, 0.19s total GPU, 0.22s total wall, 318x 
Pass: Batch: 0.602114ms GPU, 0.52s total GPU, 0.52s total wall, 869x
Run:  [133/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=uFP64_pure]
Pass: Cold: 0.235602ms GPU, 0.252081ms CPU, 0.08s total GPU, 0.10s total wall, 344x 
Pass: Batch: 0.210742ms GPU, 0.51s total GPU, 0.51s total wall, 2442x
Run:  [134/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=uFP64_pure]
Pass: Cold: 0.621134ms GPU, 0.634840ms CPU, 0.19s total GPU, 0.21s total wall, 302x 
Pass: Batch: 0.615401ms GPU, 0.53s total GPU, 0.53s total wall, 854x
Run:  [135/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=uFP64_pure]
Pass: Cold: 0.385881ms GPU, 0.402302ms CPU, 0.17s total GPU, 0.20s total wall, 450x 
Pass: Batch: 0.364362ms GPU, 0.52s total GPU, 0.52s total wall, 1439x
Run:  [136/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=uFP64_pure]
Pass: Cold: 0.646795ms GPU, 0.660620ms CPU, 0.26s total GPU, 0.29s total wall, 402x 
Pass: Batch: 0.641911ms GPU, 0.52s total GPU, 0.52s total wall, 815x
Run:  [137/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=uFP64_pure]
Pass: Cold: 0.721319ms GPU, 0.737828ms CPU, 0.25s total GPU, 0.27s total wall, 344x 
Pass: Batch: 0.705482ms GPU, 0.52s total GPU, 0.52s total wall, 744x
Run:  [138/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=uFP64_pure]
Pass: Cold: 0.664453ms GPU, 0.678449ms CPU, 0.36s total GPU, 0.39s total wall, 538x 
Pass: Batch: 0.660758ms GPU, 0.52s total GPU, 0.52s total wall, 786x
Run:  [139/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=SoftFloat]
Pass: Cold: 0.043008ms GPU, 0.062597ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.21s total GPU, 1.21s total wall, 65526x
Run:  [140/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=SoftFloat]
Pass: Cold: 0.041071ms GPU, 0.055749ms CPU, 0.01s total GPU, 0.01s total wall, 130x 
Pass: Batch: 0.015557ms GPU, 1.13s total GPU, 1.13s total wall, 72561x
Run:  [141/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=SoftFloat]
Pass: Cold: 0.139832ms GPU, 0.156383ms CPU, 0.05s total GPU, 0.07s total wall, 360x 
Pass: Batch: 0.110537ms GPU, 0.52s total GPU, 0.52s total wall, 4661x
Run:  [142/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=SoftFloat]
Pass: Cold: 0.360564ms GPU, 0.374400ms CPU, 0.15s total GPU, 0.18s total wall, 404x 
Pass: Batch: 0.354190ms GPU, 0.53s total GPU, 0.53s total wall, 1495x
Run:  [143/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=SoftFloat]
Pass: Cold: 0.166792ms GPU, 0.183276ms CPU, 0.06s total GPU, 0.09s total wall, 374x 
Pass: Batch: 0.140096ms GPU, 0.52s total GPU, 0.52s total wall, 3690x
Run:  [144/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=SoftFloat]
Pass: Cold: 0.785015ms GPU, 0.798865ms CPU, 0.25s total GPU, 0.28s total wall, 320x 
Pass: Batch: 0.779249ms GPU, 0.52s total GPU, 0.52s total wall, 670x
Run:  [145/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=SoftFloat]
Pass: Cold: 0.201188ms GPU, 0.217690ms CPU, 0.07s total GPU, 0.09s total wall, 328x 
Pass: Batch: 0.176181ms GPU, 0.51s total GPU, 0.51s total wall, 2901x
Run:  [146/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=SoftFloat]
Pass: Cold: 0.919093ms GPU, 0.932932ms CPU, 0.28s total GPU, 0.31s total wall, 308x 
Pass: Batch: 0.922419ms GPU, 0.53s total GPU, 0.53s total wall, 574x
Run:  [147/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=SoftFloat]
Pass: Cold: 0.372069ms GPU, 0.389018ms CPU, 0.12s total GPU, 0.15s total wall, 334x 
Pass: Batch: 0.349927ms GPU, 0.52s total GPU, 0.52s total wall, 1495x
Run:  [148/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=SoftFloat]
Pass: Cold: 1.030525ms GPU, 1.044249ms CPU, 0.32s total GPU, 0.35s total wall, 312x 
Pass: Batch: 1.024414ms GPU, 0.52s total GPU, 0.52s total wall, 509x
Run:  [149/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=SoftFloat]
Pass: Cold: 0.625472ms GPU, 0.642012ms CPU, 0.21s total GPU, 0.23s total wall, 332x 
Pass: Batch: 0.601545ms GPU, 0.52s total GPU, 0.52s total wall, 868x
Run:  [150/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=SoftFloat]
Pass: Cold: 1.065694ms GPU, 1.079471ms CPU, 0.32s total GPU, 0.34s total wall, 302x 
Pass: Batch: 1.059890ms GPU, 0.52s total GPU, 0.52s total wall, 493x
Run:  [151/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=SoftFloat]
Pass: Cold: 1.181900ms GPU, 1.198364ms CPU, 0.44s total GPU, 0.46s total wall, 372x 
Pass: Batch: 1.163378ms GPU, 0.52s total GPU, 0.52s total wall, 449x
Run:  [152/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=SoftFloat]
Pass: Cold: 1.104577ms GPU, 1.118579ms CPU, 0.50s total GPU, 0.53s total wall, 456x 
Pass: Batch: 1.102055ms GPU, 0.52s total GPU, 0.52s total wall, 474x
Run:  [153/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.043027ms GPU, 0.059557ms CPU, 0.01s total GPU, 0.04s total wall, 318x 
Pass: Batch: 0.018441ms GPU, 1.07s total GPU, 1.07s total wall, 57981x
Run:  [154/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=CCCL_fp64emu_high]
Pass: Cold: 0.040995ms GPU, 0.055063ms CPU, 0.00s total GPU, 0.01s total wall, 58x 
Pass: Batch: 0.017815ms GPU, 1.22s total GPU, 1.22s total wall, 68340x
Run:  [155/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.101736ms GPU, 0.118777ms CPU, 0.03s total GPU, 0.05s total wall, 308x 
Pass: Batch: 0.071697ms GPU, 1.49s total GPU, 1.49s total wall, 20730x
Run:  [156/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=CCCL_fp64emu_high]
Pass: Cold: 0.441158ms GPU, 0.454832ms CPU, 0.14s total GPU, 0.17s total wall, 328x 
Pass: Batch: 0.436091ms GPU, 0.53s total GPU, 0.53s total wall, 1214x
Run:  [157/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.131383ms GPU, 0.147729ms CPU, 0.06s total GPU, 0.09s total wall, 466x 
Pass: Batch: 0.104435ms GPU, 1.50s total GPU, 1.50s total wall, 14358x
Run:  [158/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=CCCL_fp64emu_high]
Pass: Cold: 0.885075ms GPU, 0.898985ms CPU, 0.27s total GPU, 0.30s total wall, 308x 
Pass: Batch: 0.880814ms GPU, 0.53s total GPU, 0.53s total wall, 599x
Run:  [159/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.178279ms GPU, 0.194362ms CPU, 0.06s total GPU, 0.08s total wall, 310x 
Pass: Batch: 0.153526ms GPU, 0.51s total GPU, 0.51s total wall, 3328x
Run:  [160/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=CCCL_fp64emu_high]
Pass: Cold: 0.937839ms GPU, 0.954365ms CPU, 0.23s total GPU, 0.25s total wall, 240x 
Pass: Batch: 0.933196ms GPU, 0.52s total GPU, 0.52s total wall, 561x
Run:  [161/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.332808ms GPU, 0.349385ms CPU, 0.13s total GPU, 0.15s total wall, 380x 
Pass: Batch: 0.312810ms GPU, 0.52s total GPU, 0.52s total wall, 1677x
Run:  [162/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=CCCL_fp64emu_high]
Pass: Cold: 0.960715ms GPU, 0.974376ms CPU, 0.29s total GPU, 0.32s total wall, 302x 
Pass: Batch: 0.953497ms GPU, 0.52s total GPU, 0.52s total wall, 549x
Run:  [163/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.570546ms GPU, 0.587340ms CPU, 0.21s total GPU, 0.23s total wall, 366x 
Pass: Batch: 0.550466ms GPU, 0.52s total GPU, 0.52s total wall, 952x
Run:  [164/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=CCCL_fp64emu_high]
Pass: Cold: 0.986301ms GPU, 1.000250ms CPU, 0.38s total GPU, 0.41s total wall, 390x 
Pass: Batch: 0.981196ms GPU, 0.52s total GPU, 0.52s total wall, 531x
Run:  [165/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.078504ms GPU, 1.095240ms CPU, 0.43s total GPU, 0.45s total wall, 396x 
Pass: Batch: 1.060849ms GPU, 0.52s total GPU, 0.52s total wall, 491x
Run:  [166/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=CCCL_fp64emu_high]
Pass: Cold: 1.020312ms GPU, 1.034141ms CPU, 0.44s total GPU, 0.47s total wall, 434x 
Pass: Batch: 1.019023ms GPU, 0.52s total GPU, 0.52s total wall, 510x
Run:  [167/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.043008ms GPU, 0.060352ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.018441ms GPU, 1.18s total GPU, 1.18s total wall, 63831x
Run:  [168/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=FP32_Expansion]
Pass: Cold: 0.041067ms GPU, 0.055322ms CPU, 0.01s total GPU, 0.04s total wall, 360x 
Pass: Batch: 0.015548ms GPU, 1.19s total GPU, 1.19s total wall, 76617x
Run:  [169/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.059514ms GPU, 0.075611ms CPU, 0.02s total GPU, 0.04s total wall, 320x 
Pass: Batch: 0.030741ms GPU, 1.40s total GPU, 1.40s total wall, 45432x
Run:  [170/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=FP32_Expansion]
Pass: Cold: 0.120085ms GPU, 0.134010ms CPU, 0.04s total GPU, 0.06s total wall, 308x 
Pass: Batch: 0.058269ms GPU, 1.10s total GPU, 1.10s total wall, 18918x
Run:  [171/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.069051ms GPU, 0.085434ms CPU, 0.03s total GPU, 0.07s total wall, 466x 
Pass: Batch: 0.045333ms GPU, 1.42s total GPU, 1.42s total wall, 31347x
Run:  [172/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=FP32_Expansion]
Pass: Cold: 0.252430ms GPU, 0.266409ms CPU, 0.08s total GPU, 0.11s total wall, 302x 
Pass: Batch: 0.138608ms GPU, 1.41s total GPU, 1.41s total wall, 10140x
Run:  [173/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.084360ms GPU, 0.101027ms CPU, 0.05s total GPU, 0.10s total wall, 564x 
Pass: Batch: 0.063164ms GPU, 1.27s total GPU, 1.27s total wall, 20139x
Run:  [174/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=FP32_Expansion]
Pass: Cold: 0.312635ms GPU, 0.326976ms CPU, 0.12s total GPU, 0.16s total wall, 390x 
Pass: Batch: 0.192751ms GPU, 0.52s total GPU, 0.52s total wall, 2678x
Run:  [175/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.133108ms GPU, 0.149330ms CPU, 0.04s total GPU, 0.07s total wall, 310x 
Pass: Batch: 0.109181ms GPU, 1.43s total GPU, 1.43s total wall, 13104x
Run:  [176/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=FP32_Expansion]
Pass: Cold: 0.351074ms GPU, 0.364688ms CPU, 0.14s total GPU, 0.17s total wall, 386x 
Pass: Batch: 0.261397ms GPU, 0.53s total GPU, 0.53s total wall, 2026x
Run:  [177/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.209577ms GPU, 0.225902ms CPU, 0.09s total GPU, 0.13s total wall, 412x 
Pass: Batch: 0.184256ms GPU, 0.51s total GPU, 0.51s total wall, 2779x
Run:  [178/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=FP32_Expansion]
Pass: Cold: 0.380368ms GPU, 0.394442ms CPU, 0.11s total GPU, 0.15s total wall, 302x 
Pass: Batch: 0.313830ms GPU, 0.53s total GPU, 0.53s total wall, 1678x
Run:  [179/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.368686ms GPU, 0.385075ms CPU, 0.13s total GPU, 0.16s total wall, 350x 
Pass: Batch: 0.340735ms GPU, 0.50s total GPU, 0.50s total wall, 1469x
Run:  [180/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=FP32_Expansion]
Pass: Cold: 0.392248ms GPU, 0.406178ms CPU, 0.14s total GPU, 0.18s total wall, 364x 
Pass: Batch: 0.357223ms GPU, 0.52s total GPU, 0.52s total wall, 1457x
Run:  [181/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.043047ms GPU, 0.060207ms CPU, 0.02s total GPU, 0.05s total wall, 412x 
Pass: Batch: 0.018441ms GPU, 1.20s total GPU, 1.20s total wall, 64923x
Run:  [182/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=0% Method=Int128_Bounded]
Pass: Cold: 0.040894ms GPU, 0.054408ms CPU, 0.01s total GPU, 0.03s total wall, 312x 
Pass: Batch: 0.015507ms GPU, 1.20s total GPU, 1.20s total wall, 77580x
Run:  [183/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.049314ms GPU, 0.065305ms CPU, 0.02s total GPU, 0.04s total wall, 350x 
Pass: Batch: 0.020470ms GPU, 1.40s total GPU, 1.40s total wall, 68529x
Run:  [184/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=1% Method=Int128_Bounded]
Pass: Cold: 0.040877ms GPU, 0.055081ms CPU, 0.02s total GPU, 0.05s total wall, 448x 
Pass: Batch: 0.015711ms GPU, 1.15s total GPU, 1.15s total wall, 73098x
Run:  [185/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.050890ms GPU, 0.067988ms CPU, 0.02s total GPU, 0.04s total wall, 322x 
Pass: Batch: 0.024512ms GPU, 1.49s total GPU, 1.49s total wall, 60615x
Run:  [186/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=5% Method=Int128_Bounded]
Pass: Cold: 0.040904ms GPU, 0.054841ms CPU, 0.03s total GPU, 0.07s total wall, 660x 
Pass: Batch: 0.015773ms GPU, 1.14s total GPU, 1.14s total wall, 72030x
Run:  [187/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.051400ms GPU, 0.068102ms CPU, 0.03s total GPU, 0.08s total wall, 650x 
Pass: Batch: 0.026638ms GPU, 1.31s total GPU, 1.31s total wall, 49242x
Run:  [188/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=10% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.055037ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015764ms GPU, 1.14s total GPU, 1.14s total wall, 72561x
Run:  [189/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.054075ms GPU, 0.070882ms CPU, 0.02s total GPU, 0.05s total wall, 452x 
Pass: Batch: 0.030705ms GPU, 1.41s total GPU, 1.41s total wall, 45897x
Run:  [190/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=25% Method=Int128_Bounded]
Pass: Cold: 0.040960ms GPU, 0.054521ms CPU, 0.00s total GPU, 0.00s total wall, 10x 
Pass: Batch: 0.015802ms GPU, 1.16s total GPU, 1.16s total wall, 73206x
Run:  [191/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.057283ms GPU, 0.073600ms CPU, 0.02s total GPU, 0.05s total wall, 382x 
Pass: Batch: 0.032758ms GPU, 1.45s total GPU, 1.45s total wall, 44133x
Run:  [192/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=50% Method=Int128_Bounded]
Pass: Cold: 0.040898ms GPU, 0.056012ms CPU, 0.01s total GPU, 0.03s total wall, 300x 
Pass: Batch: 0.015781ms GPU, 1.14s total GPU, 1.14s total wall, 72135x
Run:  [193/194] bench_orient2d_filtered [Device=0 FilterMode=compact FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.060113ms GPU, 0.076165ms CPU, 0.02s total GPU, 0.04s total wall, 310x 
Pass: Batch: 0.034799ms GPU, 1.16s total GPU, 1.16s total wall, 33249x
Run:  [194/194] bench_orient2d_filtered [Device=0 FilterMode=fused FailRate=100% Method=Int128_Bounded]
Pass: Cold: 0.041019ms GPU, 0.054889ms CPU, 0.00s total GPU, 0.01s total wall, 60x 
Pass: Batch: 0.015769ms GPU, 1.15s total GPU, 1.15s total wall, 72774x
```

# Benchmark Results

## bench_orient2d

### [0] NVIDIA GeForce RTX 5090

|       Input       | TwoSum |        Method         | Triangles | Samples |  CPU Time  | Noise  |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Wrong Signs | Verdict |
|-------------------|--------|-----------------------|-----------|---------|------------|--------|------------|-------|----------|---------|------------|-------------|---------|
|            Random | inline |           Native_FP64 |   1048576 |    104x | 595.893 us |  0.26% | 581.632 us | 0.00% |   1.803G |    906x | 578.080 us |           0 |    PASS |
|     NearCollinear | inline |           Native_FP64 |   1048576 |     28x | 595.957 us |  0.22% | 581.706 us | 0.07% |   1.803G |    904x | 578.081 us |           0 |    PASS |
| WideNearCollinear | inline |           Native_FP64 |   1048576 |     22x | 595.466 us |  0.21% | 581.724 us | 0.07% |   1.803G |    905x | 577.972 us |           0 |    PASS |
|            Random |   call |           Native_FP64 |   1048576 |    376x | 614.561 us |  0.31% | 599.692 us | 0.20% |   1.749G |    886x | 590.773 us |           0 |    PASS |
|     NearCollinear |   call |           Native_FP64 |   1048576 |    212x | 614.546 us |  0.23% | 600.209 us | 0.10% |   1.747G |    886x | 590.686 us |           0 |    PASS |
| WideNearCollinear |   call |           Native_FP64 |   1048576 |    264x | 614.526 us |  0.21% | 600.188 us | 0.11% |   1.747G |    884x | 590.516 us |           0 |    PASS |
|            Random | inline |                 uFP64 |   1048576 |    368x | 625.357 us |  1.59% | 610.448 us | 0.89% |   1.718G |    929x | 566.696 us |           0 |    PASS |
|     NearCollinear | inline |                 uFP64 |   1048576 |    380x | 632.378 us |  0.82% | 618.215 us | 0.81% |   1.696G |    921x | 567.646 us |           0 |    PASS |
| WideNearCollinear | inline |                 uFP64 |   1048576 |    326x | 636.828 us |  0.92% | 622.957 us | 0.91% |   1.683G |    908x | 571.938 us |           0 |    PASS |
|            Random |   call |                 uFP64 |   1048576 |    504x | 632.471 us |  0.75% | 618.428 us | 0.74% |   1.696G |    852x | 614.222 us |           0 |    PASS |
|     NearCollinear |   call |                 uFP64 |   1048576 |    514x | 630.885 us |  0.71% | 616.610 us | 0.71% |   1.701G |    856x | 612.741 us |           0 |    PASS |
| WideNearCollinear |   call |                 uFP64 |   1048576 |    470x | 629.488 us |  0.63% | 615.480 us | 0.64% |   1.704G |    860x | 611.213 us |           0 |    PASS |
|            Random | inline |            uFP64_pure |   1048576 |    322x | 685.810 us |  0.59% | 671.754 us | 0.58% |   1.561G |    851x | 606.827 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_pure |   1048576 |    484x | 683.879 us |  0.60% | 669.963 us | 0.57% |   1.565G |    861x | 604.950 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_pure |   1048576 |    310x | 711.985 us |  0.47% | 698.414 us | 0.45% |   1.501G |    825x | 626.857 us |           0 |    PASS |
|            Random |   call |            uFP64_pure |   1048576 |    484x | 634.001 us |  1.00% | 619.983 us | 1.00% |   1.691G |    849x | 620.335 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_pure |   1048576 |    468x | 639.006 us |  9.86% | 621.077 us | 0.70% |   1.688G |    850x | 618.456 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_pure |   1048576 |    470x | 636.642 us |  0.65% | 622.580 us | 0.64% |   1.684G |    846x | 619.879 us |           0 |    PASS |
|            Random | inline |        uFP64_DualPipe |   1048576 |    474x | 480.597 us |  1.05% | 466.920 us | 1.05% |   2.246G |   1306x | 393.512 us |           0 |    PASS |
|     NearCollinear | inline |        uFP64_DualPipe |   1048576 |    322x | 480.103 us |  1.04% | 466.340 us | 1.05% |   2.249G |   1330x | 393.378 us |           0 |    PASS |
| WideNearCollinear | inline |        uFP64_DualPipe |   1048576 |    306x | 483.961 us |  0.98% | 470.157 us | 0.99% |   2.230G |   1311x | 397.104 us |           0 |    PASS |
|            Random |   call |        uFP64_DualPipe |   1048576 |    708x | 510.536 us |  0.63% | 496.556 us | 0.59% |   2.112G |   1062x | 491.706 us |           0 |    PASS |
|     NearCollinear |   call |        uFP64_DualPipe |   1048576 |    480x | 514.446 us |  0.48% | 500.675 us | 0.45% |   2.094G |   1055x | 491.379 us |           0 |    PASS |
| WideNearCollinear |   call |        uFP64_DualPipe |   1048576 |    312x | 510.035 us |  0.54% | 496.115 us | 0.50% |   2.114G |   1067x | 485.854 us |           0 |    PASS |
|            Random | inline |             SoftFloat |   1048576 |    314x |   1.266 ms |  0.28% |   1.252 ms | 0.27% | 837.202M |    420x |   1.248 ms |           0 |    PASS |
|     NearCollinear | inline |             SoftFloat |   1048576 |    308x |   1.151 ms |  0.23% |   1.137 ms | 0.24% | 922.070M |    465x |   1.132 ms |           0 |    PASS |
| WideNearCollinear | inline |             SoftFloat |   1048576 |    302x | 941.442 us |  0.34% | 927.923 us | 0.32% |   1.130G |    569x | 920.711 us |           0 |    PASS |
|            Random |   call |             SoftFloat |   1048576 |    532x |   1.181 ms |  0.42% |   1.167 ms | 0.41% | 898.452M |    532x |   1.167 ms |           0 |    PASS |
|     NearCollinear |   call |             SoftFloat |   1048576 |    332x |   1.074 ms |  0.35% |   1.060 ms | 0.35% | 989.021M |    493x |   1.057 ms |           0 |    PASS |
| WideNearCollinear |   call |             SoftFloat |   1048576 |    312x | 879.949 us |  0.29% | 866.009 us | 0.25% |   1.211G |    606x | 860.005 us |           0 |    PASS |
|            Random | inline |            uFP64_fast |   1048576 |    324x | 517.477 us |  1.21% | 503.714 us | 1.21% |   2.082G |   1101x | 476.930 us |           0 |    PASS |
|     NearCollinear | inline |            uFP64_fast |   1048576 |    374x | 521.104 us |  0.98% | 507.477 us | 0.98% |   2.066G |   1099x | 475.791 us |           0 |    PASS |
| WideNearCollinear | inline |            uFP64_fast |   1048576 |    340x | 514.421 us |  2.07% | 500.789 us | 2.12% |   2.094G |   1069x | 485.037 us |           0 |    PASS |
|            Random |   call |            uFP64_fast |   1048576 |    494x | 631.660 us |  0.73% | 617.627 us | 0.72% |   1.698G |    857x | 611.150 us |           0 |    PASS |
|     NearCollinear |   call |            uFP64_fast |   1048576 |    482x | 630.238 us |  0.68% | 616.538 us | 0.68% |   1.701G |    849x | 609.396 us |           0 |    PASS |
| WideNearCollinear |   call |            uFP64_fast |   1048576 |    498x | 628.264 us |  0.65% | 614.404 us | 0.65% |   1.707G |    855x | 607.949 us |           0 |    PASS |
|            Random | inline |              DF64_48b |   1048576 |    576x | 183.880 us |  0.70% | 170.338 us | 0.57% |   6.156G |   3055x | 169.878 us |           0 |    PASS |
|     NearCollinear | inline |              DF64_48b |   1048576 |    302x | 184.864 us |  0.76% | 171.377 us | 0.58% |   6.119G |   3041x | 169.505 us |      581475 |    FAIL |
| WideNearCollinear | inline |              DF64_48b |   1048576 |     58x | 183.107 us |  0.97% | 168.077 us | 0.31% |   6.239G |   3065x | 163.477 us |      931956 |    FAIL |
|            Random |   call |              DF64_48b |   1048576 |    374x | 398.440 us |  0.70% | 384.514 us | 0.67% |   2.727G |   1401x | 367.067 us |           0 |    PASS |
|     NearCollinear |   call |              DF64_48b |   1048576 |    376x | 397.596 us |  1.84% | 383.526 us | 0.57% |   2.734G |   1408x | 366.531 us |      581475 |    FAIL |
| WideNearCollinear |   call |              DF64_48b |   1048576 |    336x | 393.568 us |  0.53% | 379.287 us | 0.45% |   2.765G |   1415x | 365.701 us |      931956 |    FAIL |
|            Random | inline |              TF72_72b |   1048576 |    356x | 432.631 us |  1.03% | 418.816 us | 1.03% |   2.504G |   1360x | 388.838 us |           0 |    PASS |
|     NearCollinear | inline |              TF72_72b |   1048576 |    574x | 435.539 us |  1.12% | 421.838 us | 1.14% |   2.486G |   1369x | 388.744 us |       99926 |    FAIL |
| WideNearCollinear | inline |              TF72_72b |   1048576 |    330x | 433.431 us |  1.14% | 419.783 us | 1.11% |   2.498G |   1366x | 384.864 us |      931956 |    FAIL |
|            Random |   call |              TF72_72b |   1048576 |    494x | 589.226 us |  0.57% | 575.445 us | 0.56% |   1.822G |    918x | 569.699 us |           0 |    PASS |
|     NearCollinear |   call |              TF72_72b |   1048576 |    330x | 589.953 us |  0.54% | 576.146 us | 0.53% |   1.820G |    918x | 568.387 us |       99926 |    FAIL |
| WideNearCollinear |   call |              TF72_72b |   1048576 |    374x | 580.020 us |  0.62% | 566.042 us | 0.60% |   1.852G |    940x | 555.585 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp32mp2_mid |   1048576 |    394x | 113.221 us |  1.31% |  99.440 us | 1.03% |  10.545G |   5293x |  97.841 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |    444x | 113.258 us |  1.36% |  99.255 us | 1.06% |  10.564G |   5389x |  97.584 us |      609265 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp32mp2_mid |   1048576 |     10x | 112.200 us |  0.71% |  98.304 us | 0.00% |  10.667G |   5326x |  94.139 us |      931956 |    FAIL |
|            Random |   call |      CCCL_fp32mp2_mid |   1048576 |    302x | 391.276 us |  0.46% | 377.334 us | 0.35% |   2.779G |   1437x | 362.857 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    360x | 390.725 us |  0.44% | 376.974 us | 0.35% |   2.782G |   1427x | 362.742 us |      609265 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp32mp2_mid |   1048576 |    350x | 390.753 us |  0.41% | 376.779 us | 0.35% |   2.783G |   1429x | 362.773 us |      931956 |    FAIL |
|            Random | inline |     CCCL_fp32mp2_high |   1048576 |    524x | 184.713 us |  0.88% | 170.951 us | 0.60% |   6.134G |   3068x | 169.475 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    426x | 186.558 us |  1.10% | 172.920 us | 0.79% |   6.064G |   3054x | 169.998 us |      636353 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp32mp2_high |   1048576 |    406x | 188.468 us |  0.94% | 175.044 us | 0.75% |   5.990G |   2993x | 171.055 us |      931956 |    FAIL |
|            Random |   call |     CCCL_fp32mp2_high |   1048576 |    424x | 396.823 us |  0.66% | 383.076 us | 0.61% |   2.737G |   1413x | 365.447 us |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    466x | 395.017 us |  0.50% | 381.359 us | 0.48% |   2.750G |   1414x | 365.469 us |      636353 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp32mp2_high |   1048576 |    314x | 393.424 us |  0.48% | 379.636 us | 0.41% |   2.762G |   1425x | 365.396 us |      931956 |    FAIL |
|            Random | inline |      CCCL_fp64emu_mid |   1048576 |    448x | 544.685 us |  0.58% | 530.985 us | 0.58% |   1.975G |   1049x | 497.265 us |           0 |    PASS |
|     NearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    388x | 550.741 us |  0.41% | 536.766 us | 0.34% |   1.954G |   1040x | 497.771 us |         408 |    FAIL |
| WideNearCollinear | inline |      CCCL_fp64emu_mid |   1048576 |    394x | 546.737 us |  0.39% | 533.104 us | 0.35% |   1.967G |   1050x | 491.433 us |         442 |    FAIL |
|            Random |   call |      CCCL_fp64emu_mid |   1048576 |    534x | 574.751 us |  1.20% | 560.574 us | 0.51% |   1.871G |    942x | 555.762 us |           0 |    PASS |
|     NearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    516x | 573.572 us |  0.61% | 559.759 us | 0.58% |   1.873G |    946x | 554.938 us |         408 |    FAIL |
| WideNearCollinear |   call |      CCCL_fp64emu_mid |   1048576 |    454x | 558.694 us |  0.61% | 544.768 us | 0.57% |   1.925G |    964x | 538.933 us |         442 |    FAIL |
|            Random | inline |     CCCL_fp64emu_high |   1048576 |    384x |   1.039 ms |  0.66% |   1.025 ms | 0.66% |   1.023G |    562x | 925.439 us |           0 |    PASS |
|     NearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    456x |   1.038 ms |  0.65% |   1.025 ms | 0.65% |   1.023G |    562x | 925.211 us |        2954 |    FAIL |
| WideNearCollinear | inline |     CCCL_fp64emu_high |   1048576 |    478x |   1.089 ms |  0.62% |   1.075 ms | 0.61% | 975.270M |    534x | 975.784 us |           0 |    PASS |
|            Random |   call |     CCCL_fp64emu_high |   1048576 |    320x |   1.017 ms |  0.65% |   1.003 ms | 0.65% |   1.046G |    522x |   1.001 ms |           0 |    PASS |
|     NearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    360x |   1.019 ms |  0.47% |   1.006 ms | 0.46% |   1.043G |    521x |   1.002 ms |        2954 |    FAIL |
| WideNearCollinear |   call |     CCCL_fp64emu_high |   1048576 |    308x |   1.066 ms |  0.28% |   1.052 ms | 0.26% | 996.375M |    500x |   1.045 ms |           0 |    PASS |
|            Random | inline |  CCCL_fp64emu_unp_mid |   1048576 |    324x | 465.150 us |  0.42% | 451.483 us | 0.36% |   2.323G |   1236x | 420.596 us |           0 |    PASS |
|     NearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    338x | 466.166 us |  2.94% | 451.820 us | 0.37% |   2.321G |   1230x | 420.322 us |       34452 |    FAIL |
| WideNearCollinear | inline |  CCCL_fp64emu_unp_mid |   1048576 |    328x | 462.765 us |  0.46% | 449.048 us | 0.33% |   2.335G |   1242x | 415.554 us |      204580 |    FAIL |
|            Random |   call |  CCCL_fp64emu_unp_mid |   1048576 |    372x | 817.295 us |  0.77% | 802.953 us | 0.45% |   1.306G |    660x | 785.107 us |           0 |    PASS |
|     NearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    360x | 815.506 us |  0.41% | 801.746 us | 0.39% |   1.308G |    658x | 783.825 us |       34452 |    FAIL |
| WideNearCollinear |   call |  CCCL_fp64emu_unp_mid |   1048576 |    306x | 806.091 us |  0.37% | 792.335 us | 0.36% |   1.323G |    675x | 772.138 us |      204580 |    FAIL |
|            Random | inline | CCCL_fp64emu_unp_high |   1048576 |    322x | 633.676 us |  0.36% | 620.016 us | 0.28% |   1.691G |    896x | 578.405 us |           0 |    PASS |
|     NearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    364x | 635.565 us |  0.40% | 621.900 us | 0.34% |   1.686G |    895x | 578.192 us |      137569 |    FAIL |
| WideNearCollinear | inline | CCCL_fp64emu_unp_high |   1048576 |    338x | 635.187 us |  0.36% | 621.532 us | 0.34% |   1.687G |    900x | 577.366 us |      425368 |    FAIL |
|            Random |   call | CCCL_fp64emu_unp_high |   1048576 |    432x | 842.132 us |  0.49% | 828.108 us | 0.46% |   1.266G |    641x | 813.318 us |           0 |    PASS |
|     NearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    376x | 845.322 us | 10.47% | 825.910 us | 0.52% |   1.270G |    640x | 811.795 us |      137569 |    FAIL |
| WideNearCollinear |   call | CCCL_fp64emu_unp_high |   1048576 |    340x | 837.635 us |  0.53% | 823.712 us | 0.52% |   1.273G |    643x | 807.688 us |      425368 |    FAIL |
|            Random | inline |        FP32_Expansion |   1048576 |    392x | 512.522 us |  0.57% | 498.820 us | 0.53% |   2.102G |   1139x | 459.866 us |           0 |    PASS |
|     NearCollinear | inline |        FP32_Expansion |   1048576 |    454x | 400.983 us |  0.65% | 387.031 us | 0.61% |   2.709G |   1486x | 352.133 us |           0 |    PASS |
| WideNearCollinear | inline |        FP32_Expansion |   1048576 |    396x |   1.330 ms |  0.66% |   1.316 ms | 0.66% | 796.893M |    400x |   1.308 ms |      931956 |    FAIL |
|            Random | inline |        Int128_Bounded |   1048576 |    302x |  54.708 us |  1.67% |  41.211 us | 1.63% |  25.444G | 112140x |   8.997 us |           0 |    PASS |
|     NearCollinear | inline |        Int128_Bounded |   1048576 |    328x |  54.673 us |  1.62% |  41.222 us | 1.66% |  25.437G | 113952x |   9.055 us |           0 |    PASS |
| WideNearCollinear | inline |        Int128_Bounded |   1048576 |    388x |  54.773 us |  1.80% |  41.192 us | 1.58% |  25.456G | 101526x |   8.777 us |      931956 |    FAIL |

## bench_orient2d_filtered

### [0] NVIDIA GeForce RTX 5090

| FilterMode | FailRate |      Method       | Triangles | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Actual Fail % | Wrong Signs | Verdict |
|------------|----------|-------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|---------------|-------------|---------|
|    compact |       0% |       Native_FP64 |   1048576 |     10x |  59.243 us | 2.13% |  43.008 us | 0.00% |  24.381G |  68433x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |       Native_FP64 |   1048576 |     98x |  54.662 us | 1.90% |  41.001 us | 1.01% |  25.574G |  74196x |  15.544 us |         0.00% |           0 |    PASS |
|    compact |       1% |       Native_FP64 |   1048576 |    350x |  92.438 us | 1.48% |  76.067 us | 0.97% |  13.785G |  31446x |  47.081 us |         1.00% |           0 |    PASS |
|      fused |       1% |       Native_FP64 |   1048576 |    390x | 219.305 us | 2.17% | 205.504 us | 2.30% |   5.102G |   2637x | 200.251 us |         1.00% |           0 |    PASS |
|    compact |       5% |       Native_FP64 |   1048576 |    314x | 120.166 us | 1.00% | 104.132 us | 0.71% |  10.070G |   6653x |  77.780 us |         5.00% |           0 |    PASS |
|      fused |       5% |       Native_FP64 |   1048576 |    374x | 525.844 us | 2.20% | 511.348 us | 0.81% |   2.051G |   1028x | 506.589 us |         5.00% |           0 |    PASS |
|    compact |      10% |       Native_FP64 |   1048576 |     10x | 149.264 us | 0.35% | 131.072 us | 0.00% |   8.000G |   4719x | 106.556 us |        10.00% |           0 |    PASS |
|      fused |      10% |       Native_FP64 |   1048576 |    318x | 606.112 us | 0.44% | 591.930 us | 0.40% |   1.771G |    899x | 587.398 us |        10.00% |           0 |    PASS |
|    compact |      25% |       Native_FP64 |   1048576 |    320x | 256.060 us | 0.57% | 239.733 us | 0.28% |   4.374G |   2395x | 215.127 us |        25.00% |           0 |    PASS |
|      fused |      25% |       Native_FP64 |   1048576 |    316x | 623.428 us | 0.21% | 609.728 us | 0.15% |   1.720G |    865x | 605.004 us |        25.00% |           0 |    PASS |
|    compact |      50% |       Native_FP64 |   1048576 |    318x | 419.228 us | 0.44% | 402.574 us | 0.28% |   2.605G |   1379x | 377.700 us |        50.00% |           0 |    PASS |
|      fused |      50% |       Native_FP64 |   1048576 |    314x | 623.809 us | 0.20% | 610.064 us | 0.11% |   1.719G |    862x | 605.108 us |        50.00% |           0 |    PASS |
|    compact |     100% |       Native_FP64 |   1048576 |    342x | 744.697 us | 0.26% | 728.059 us | 0.20% |   1.440G |    743x | 702.359 us |       100.00% |           0 |    PASS |
|      fused |     100% |       Native_FP64 |   1048576 |    378x | 625.112 us | 0.25% | 611.062 us | 0.16% |   1.716G |    864x | 605.148 us |       100.00% |           0 |    PASS |
|    compact |       0% |             uFP64 |   1048576 |     22x |  61.155 us | 1.85% |  43.007 us | 0.02% |  24.382G |  66678x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |             uFP64 |   1048576 |     10x |  55.046 us | 2.02% |  40.960 us | 0.00% |  25.600G |  74760x |  15.604 us |         0.00% |           0 |    PASS |
|    compact |       1% |             uFP64 |   1048576 |    316x | 102.830 us | 1.32% |  85.818 us | 0.69% |  12.219G |  26064x |  55.323 us |         1.00% |           0 |    PASS |
|      fused |       1% |             uFP64 |   1048576 |    366x | 246.905 us | 1.24% | 232.912 us | 1.23% |   4.502G |   2302x | 225.986 us |         1.00% |           0 |    PASS |
|    compact |       5% |             uFP64 |   1048576 |     10x | 118.683 us | 0.72% | 100.352 us | 0.00% |  10.449G |   6847x |  73.467 us |         5.00% |           0 |    PASS |
|      fused |       5% |             uFP64 |   1048576 |    378x | 483.692 us | 0.52% | 469.919 us | 0.48% |   2.231G |   1123x | 460.766 us |         5.00% |           0 |    PASS |
|    compact |      10% |             uFP64 |   1048576 |    328x | 143.319 us | 0.95% | 126.829 us | 0.61% |   8.268G |  14472x | 101.096 us |        10.00% |           0 |    PASS |
|      fused |      10% |             uFP64 |   1048576 |    302x | 532.135 us | 0.34% | 518.077 us | 0.26% |   2.024G |   1024x | 510.224 us |        10.00% |           0 |    PASS |
|    compact |      25% |             uFP64 |   1048576 |    418x | 241.115 us | 1.72% | 224.429 us | 1.72% |   4.672G |   2556x | 199.260 us |        25.00% |           0 |    PASS |
|      fused |      25% |             uFP64 |   1048576 |    312x | 561.787 us | 0.48% | 548.057 us | 0.41% |   1.913G |    967x | 544.235 us |        25.00% |           0 |    PASS |
|    compact |      50% |             uFP64 |   1048576 |    340x | 388.099 us | 0.70% | 370.786 us | 0.61% |   2.828G |   1508x | 350.803 us |        50.00% |           0 |    PASS |
|      fused |      50% |             uFP64 |   1048576 |    386x | 629.241 us | 0.60% | 615.117 us | 0.58% |   1.705G |    857x | 607.157 us |        50.00% |           0 |    PASS |
|    compact |     100% |             uFP64 |   1048576 |    354x | 720.825 us | 0.78% | 703.934 us | 0.77% |   1.490G |    760x | 684.155 us |       100.00% |           0 |    PASS |
|      fused |     100% |             uFP64 |   1048576 |    478x | 643.604 us | 0.87% | 629.462 us | 0.85% |   1.666G |    821x | 626.467 us |       100.00% |           0 |    PASS |
|    compact |       0% |        uFP64_pure |   1048576 |     22x |  61.079 us | 1.76% |  43.101 us | 1.01% |  24.328G |  65439x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |        uFP64_pure |   1048576 |     10x |  56.482 us | 2.01% |  40.960 us | 0.00% |  25.600G |  67869x |  17.803 us |         0.00% |           0 |    PASS |
|    compact |       1% |        uFP64_pure |   1048576 |    416x | 103.726 us | 1.38% |  87.343 us | 1.12% |  12.005G |  26064x |  57.340 us |         1.00% |           0 |    PASS |
|      fused |       1% |        uFP64_pure |   1048576 |    382x | 321.893 us | 0.96% | 307.859 us | 0.94% |   3.406G |   1753x | 301.621 us |         1.00% |           0 |    PASS |
|    compact |       5% |        uFP64_pure |   1048576 |     10x | 118.740 us | 0.79% | 102.400 us | 0.00% |  10.240G |   6804x |  75.639 us |         5.00% |           0 |    PASS |
|      fused |       5% |        uFP64_pure |   1048576 |    300x | 594.054 us | 0.39% | 580.280 us | 0.38% |   1.807G |    916x | 572.401 us |         5.00% |           0 |    PASS |
|    compact |      10% |        uFP64_pure |   1048576 |    362x | 154.899 us | 1.08% | 138.120 us | 0.74% |   7.592G |   4511x | 112.665 us |        10.00% |           0 |    PASS |
|      fused |      10% |        uFP64_pure |   1048576 |    318x | 623.196 us | 0.25% | 609.428 us | 0.18% |   1.721G |    869x | 602.114 us |        10.00% |           0 |    PASS |
|    compact |      25% |        uFP64_pure |   1048576 |    344x | 252.081 us | 0.57% | 235.602 us | 0.32% |   4.451G |   2442x | 210.742 us |        25.00% |           0 |    PASS |
|      fused |      25% |        uFP64_pure |   1048576 |    302x | 634.840 us | 0.28% | 621.134 us | 0.21% |   1.688G |    854x | 615.401 us |        25.00% |           0 |    PASS |
|    compact |      50% |        uFP64_pure |   1048576 |    450x | 402.302 us | 0.70% | 385.881 us | 0.61% |   2.717G |   1439x | 364.362 us |        50.00% |           0 |    PASS |
|      fused |      50% |        uFP64_pure |   1048576 |    402x | 660.620 us | 0.41% | 646.795 us | 0.34% |   1.621G |    815x | 641.911 us |        50.00% |           0 |    PASS |
|    compact |     100% |        uFP64_pure |   1048576 |    344x | 737.828 us | 0.56% | 721.319 us | 0.48% |   1.454G |    744x | 705.482 us |       100.00% |           0 |    PASS |
|      fused |     100% |        uFP64_pure |   1048576 |    538x | 678.449 us | 0.55% | 664.453 us | 0.53% |   1.578G |    786x | 660.758 us |       100.00% |           0 |    PASS |
|    compact |       0% |         SoftFloat |   1048576 |     10x |  62.597 us | 3.29% |  43.008 us | 0.00% |  24.381G |  65526x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |         SoftFloat |   1048576 |    130x |  55.749 us | 2.34% |  41.071 us | 1.13% |  25.531G |  72561x |  15.557 us |         0.00% |           0 |    PASS |
|    compact |       1% |         SoftFloat |   1048576 |    360x | 156.383 us | 0.98% | 139.832 us | 0.68% |   7.499G |   4661x | 110.537 us |         1.00% |           0 |    PASS |
|      fused |       1% |         SoftFloat |   1048576 |    404x | 374.400 us | 1.43% | 360.564 us | 1.46% |   2.908G |   1495x | 354.190 us |         1.00% |           0 |    PASS |
|    compact |       5% |         SoftFloat |   1048576 |    374x | 183.276 us | 0.85% | 166.792 us | 0.63% |   6.287G |   3690x | 140.096 us |         5.00% |           0 |    PASS |
|      fused |       5% |         SoftFloat |   1048576 |    320x | 798.865 us | 0.50% | 785.015 us | 0.50% |   1.336G |    670x | 779.249 us |         5.00% |           0 |    PASS |
|    compact |      10% |         SoftFloat |   1048576 |    328x | 217.690 us | 0.74% | 201.188 us | 0.46% |   5.212G |   2901x | 176.181 us |        10.00% |           0 |    PASS |
|      fused |      10% |         SoftFloat |   1048576 |    308x | 932.932 us | 0.35% | 919.093 us | 0.27% |   1.141G |    574x | 922.419 us |        10.00% |           0 |    PASS |
|    compact |      25% |         SoftFloat |   1048576 |    334x | 389.018 us | 0.47% | 372.069 us | 0.37% |   2.818G |   1495x | 349.927 us |        25.00% |           0 |    PASS |
|      fused |      25% |         SoftFloat |   1048576 |    312x |   1.044 ms | 0.35% |   1.031 ms | 0.34% |   1.018G |    509x |   1.024 ms |        25.00% |           0 |    PASS |
|    compact |      50% |         SoftFloat |   1048576 |    332x | 642.012 us | 0.39% | 625.472 us | 0.33% |   1.676G |    868x | 601.545 us |        50.00% |           0 |    PASS |
|      fused |      50% |         SoftFloat |   1048576 |    302x |   1.079 ms | 0.20% |   1.066 ms | 0.16% | 983.937M |    493x |   1.060 ms |        50.00% |           0 |    PASS |
|    compact |     100% |         SoftFloat |   1048576 |    372x |   1.198 ms | 0.18% |   1.182 ms | 0.14% | 887.195M |    449x |   1.163 ms |       100.00% |           0 |    PASS |
|      fused |     100% |         SoftFloat |   1048576 |    456x |   1.119 ms | 0.58% |   1.105 ms | 0.35% | 949.301M |    474x |   1.102 ms |       100.00% |           0 |    PASS |
|    compact |       0% | CCCL_fp64emu_high |   1048576 |    318x |  59.557 us | 2.19% |  43.027 us | 0.79% |  24.370G |  57981x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% | CCCL_fp64emu_high |   1048576 |     58x |  55.063 us | 2.03% |  40.995 us | 0.66% |  25.578G |  68340x |  17.815 us |         0.00% |           0 |    PASS |
|    compact |       1% | CCCL_fp64emu_high |   1048576 |    308x | 118.777 us | 1.28% | 101.736 us | 0.93% |  10.307G |  20730x |  71.697 us |         1.00% |         104 |    FAIL |
|      fused |       1% | CCCL_fp64emu_high |   1048576 |    328x | 454.832 us | 0.96% | 441.158 us | 0.96% |   2.377G |   1214x | 436.091 us |         1.00% |         104 |    FAIL |
|    compact |       5% | CCCL_fp64emu_high |   1048576 |    466x | 147.729 us | 0.95% | 131.383 us | 0.59% |   7.981G |  14358x | 104.435 us |         5.00% |         465 |    FAIL |
|      fused |       5% | CCCL_fp64emu_high |   1048576 |    308x | 898.985 us | 0.54% | 885.075 us | 0.52% |   1.185G |    599x | 880.814 us |         5.00% |         465 |    FAIL |
|    compact |      10% | CCCL_fp64emu_high |   1048576 |    310x | 194.362 us | 0.60% | 178.279 us | 0.32% |   5.882G |   3328x | 153.526 us |        10.00% |         930 |    FAIL |
|      fused |      10% | CCCL_fp64emu_high |   1048576 |    240x | 954.365 us | 4.40% | 937.839 us | 0.12% |   1.118G |    561x | 933.196 us |        10.00% |         930 |    FAIL |
|    compact |      25% | CCCL_fp64emu_high |   1048576 |    380x | 349.385 us | 0.49% | 332.808 us | 0.31% |   3.151G |   1677x | 312.810 us |        25.00% |        2310 |    FAIL |
|      fused |      25% | CCCL_fp64emu_high |   1048576 |    302x | 974.376 us | 0.36% | 960.715 us | 0.34% |   1.091G |    549x | 953.497 us |        25.00% |        2310 |    FAIL |
|    compact |      50% | CCCL_fp64emu_high |   1048576 |    366x | 587.340 us | 0.28% | 570.546 us | 0.19% |   1.838G |    952x | 550.466 us |        50.00% |        4706 |    FAIL |
|      fused |      50% | CCCL_fp64emu_high |   1048576 |    390x |   1.000 ms | 0.27% | 986.301 us | 0.26% |   1.063G |    531x | 981.196 us |        50.00% |        4706 |    FAIL |
|    compact |     100% | CCCL_fp64emu_high |   1048576 |    396x |   1.095 ms | 0.25% |   1.079 ms | 0.21% | 972.251M |    491x |   1.061 ms |       100.00% |        9344 |    FAIL |
|      fused |     100% | CCCL_fp64emu_high |   1048576 |    434x |   1.034 ms | 0.61% |   1.020 ms | 0.62% |   1.028G |    510x |   1.019 ms |       100.00% |        9344 |    FAIL |
|    compact |       0% |    FP32_Expansion |   1048576 |     10x |  60.352 us | 1.57% |  43.008 us | 0.00% |  24.381G |  63831x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    FP32_Expansion |   1048576 |    360x |  55.322 us | 2.55% |  41.067 us | 1.34% |  25.533G |  76617x |  15.548 us |         0.00% |           0 |    PASS |
|    compact |       1% |    FP32_Expansion |   1048576 |    320x |  75.611 us | 1.89% |  59.514 us | 1.69% |  17.619G |  45432x |  30.741 us |         1.00% |           0 |    PASS |
|      fused |       1% |    FP32_Expansion |   1048576 |    308x | 134.010 us | 1.34% | 120.085 us | 1.25% |   8.732G |  18918x |  58.269 us |         1.00% |           0 |    PASS |
|    compact |       5% |    FP32_Expansion |   1048576 |    466x |  85.434 us | 2.10% |  69.051 us | 1.86% |  15.186G |  31347x |  45.333 us |         5.00% |           0 |    PASS |
|      fused |       5% |    FP32_Expansion |   1048576 |    302x | 266.409 us | 0.74% | 252.430 us | 0.66% |   4.154G |  10140x | 138.608 us |         5.00% |           0 |    PASS |
|    compact |      10% |    FP32_Expansion |   1048576 |    564x | 101.027 us | 1.64% |  84.360 us | 1.35% |  12.430G |  20139x |  63.164 us |        10.00% |           0 |    PASS |
|      fused |      10% |    FP32_Expansion |   1048576 |    390x | 326.976 us | 0.70% | 312.635 us | 0.56% |   3.354G |   2678x | 192.751 us |        10.00% |           0 |    PASS |
|    compact |      25% |    FP32_Expansion |   1048576 |    310x | 149.330 us | 1.26% | 133.108 us | 1.14% |   7.878G |  13104x | 109.181 us |        25.00% |           0 |    PASS |
|      fused |      25% |    FP32_Expansion |   1048576 |    386x | 364.688 us | 0.56% | 351.074 us | 0.51% |   2.987G |   2026x | 261.397 us |        25.00% |           0 |    PASS |
|    compact |      50% |    FP32_Expansion |   1048576 |    412x | 225.902 us | 0.96% | 209.577 us | 0.78% |   5.003G |   2779x | 184.256 us |        50.00% |           0 |    PASS |
|      fused |      50% |    FP32_Expansion |   1048576 |    302x | 394.442 us | 0.55% | 380.368 us | 0.46% |   2.757G |   1678x | 313.830 us |        50.00% |           0 |    PASS |
|    compact |     100% |    FP32_Expansion |   1048576 |    350x | 385.075 us | 0.68% | 368.686 us | 0.65% |   2.844G |   1469x | 340.735 us |       100.00% |           0 |    PASS |
|      fused |     100% |    FP32_Expansion |   1048576 |    364x | 406.178 us | 0.56% | 392.248 us | 0.52% |   2.673G |   1457x | 357.223 us |       100.00% |           0 |    PASS |
|    compact |       0% |    Int128_Bounded |   1048576 |    412x |  60.207 us | 2.08% |  43.047 us | 1.05% |  24.359G |  64923x |  18.441 us |         0.00% |           0 |    PASS |
|      fused |       0% |    Int128_Bounded |   1048576 |    312x |  54.408 us | 2.01% |  40.894 us | 1.69% |  25.641G |  77580x |  15.507 us |         0.00% |           0 |    PASS |
|    compact |       1% |    Int128_Bounded |   1048576 |    350x |  65.305 us | 1.74% |  49.314 us | 1.21% |  21.263G |  68529x |  20.470 us |         1.00% |           0 |    PASS |
|      fused |       1% |    Int128_Bounded |   1048576 |    448x |  55.081 us | 2.28% |  40.877 us | 1.37% |  25.652G |  73098x |  15.711 us |         1.00% |           0 |    PASS |
|    compact |       5% |    Int128_Bounded |   1048576 |    322x |  67.988 us | 2.11% |  50.890 us | 1.40% |  20.605G |  60615x |  24.512 us |         5.00% |           0 |    PASS |
|      fused |       5% |    Int128_Bounded |   1048576 |    660x |  54.841 us | 2.29% |  40.904 us | 1.45% |  25.635G |  72030x |  15.773 us |         5.00% |           0 |    PASS |
|    compact |      10% |    Int128_Bounded |   1048576 |    650x |  68.102 us | 1.95% |  51.400 us | 1.32% |  20.400G |  49242x |  26.638 us |        10.00% |           0 |    PASS |
|      fused |      10% |    Int128_Bounded |   1048576 |     10x |  55.037 us | 2.18% |  40.960 us | 0.00% |  25.600G |  72561x |  15.764 us |        10.00% |           0 |    PASS |
|    compact |      25% |    Int128_Bounded |   1048576 |    452x |  70.882 us | 2.16% |  54.075 us | 1.88% |  19.391G |  45897x |  30.705 us |        25.00% |           0 |    PASS |
|      fused |      25% |    Int128_Bounded |   1048576 |     10x |  54.521 us | 1.15% |  40.960 us | 0.00% |  25.600G |  73206x |  15.802 us |        25.00% |           0 |    PASS |
|    compact |      50% |    Int128_Bounded |   1048576 |    382x |  73.600 us | 1.77% |  57.283 us | 1.04% |  18.305G |  44133x |  32.758 us |        50.00% |           0 |    PASS |
|      fused |      50% |    Int128_Bounded |   1048576 |    300x |  56.012 us | 2.18% |  40.898 us | 1.32% |  25.639G |  72135x |  15.781 us |        50.00% |           0 |    PASS |
|    compact |     100% |    Int128_Bounded |   1048576 |    310x |  76.165 us | 1.86% |  60.113 us | 1.68% |  17.443G |  33249x |  34.799 us |       100.00% |           0 |    PASS |
|      fused |     100% |    Int128_Bounded |   1048576 |     60x |  54.889 us | 2.24% |  41.019 us | 1.30% |  25.563G |  72774x |  15.769 us |       100.00% |           0 |    PASS |
