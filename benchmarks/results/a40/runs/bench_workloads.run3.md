# Devices

## [0] `NVIDIA A40`
* SM Version: 860 (PTX Version: 860)
* Number of SMs: 84
* SM Default Clock Rate: 1740 MHz
* Global Memory: 45221 MiB Free / 45490 MiB Total
* Global Memory Bus Peak: 696 GB/sec (384-bit DDR @7251MHz)
* Max Shared Memory: 100 KiB/SM, 48 KiB/Block
* L2 Cache Size: 6144 KiB
* Maximum Active Blocks: 16/SM
* Maximum Active Threads: 1536/SM, 1024/Block
* Available Registers: 65536/SM, 65536/Block
* ECC Enabled: Yes

# Log

```
Run:  [1/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.705536ms GPU, 0.729583ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.739671ms GPU, 0.54s total GPU, 0.54s total wall, 735x
Run:  [2/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.734714ms GPU, 0.759376ms CPU, 0.26s total GPU, 0.28s total wall, 358x 
Pass: Batch: 0.754918ms GPU, 0.53s total GPU, 0.53s total wall, 707x
Run:  [3/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.740559ms GPU, 0.765338ms CPU, 0.26s total GPU, 0.27s total wall, 346x 
Pass: Batch: 0.750308ms GPU, 0.53s total GPU, 0.53s total wall, 700x
Run:  [4/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 0.740739ms GPU, 0.765442ms CPU, 0.23s total GPU, 0.25s total wall, 312x 
Pass: Batch: 0.749479ms GPU, 0.52s total GPU, 0.52s total wall, 700x
Run:  [5/148] bench_poly15 [Device=0 Input=Uniform Method=TF72_Kouya26_72b]
Pass: Cold: 2.786785ms GPU, 2.811694ms CPU, 1.37s total GPU, 1.39s total wall, 492x 
Pass: Batch: 2.793699ms GPU, 1.37s total GPU, 1.37s total wall, 492x
Run:  [6/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 2.784541ms GPU, 2.809305ms CPU, 1.69s total GPU, 1.72s total wall, 608x 
Pass: Batch: 2.800098ms GPU, 1.70s total GPU, 1.70s total wall, 608x
Run:  [7/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 2.793009ms GPU, 2.817863ms CPU, 1.45s total GPU, 1.48s total wall, 520x 
Pass: Batch: 2.809695ms GPU, 1.46s total GPU, 1.46s total wall, 520x
Run:  [8/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 2.786314ms GPU, 2.811095ms CPU, 0.86s total GPU, 0.87s total wall, 308x 
Pass: Batch: 2.809663ms GPU, 0.87s total GPU, 0.87s total wall, 308x
Run:  [9/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_PS]
Pass: Cold: 2.553386ms GPU, 2.577552ms CPU, 1.24s total GPU, 1.26s total wall, 486x 
Pass: Batch: 2.541511ms GPU, 1.24s total GPU, 1.24s total wall, 486x
Run:  [10/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_PS]
Pass: Cold: 2.543324ms GPU, 2.567444ms CPU, 0.79s total GPU, 0.81s total wall, 312x 
Pass: Batch: 2.540679ms GPU, 0.79s total GPU, 0.79s total wall, 312x
Run:  [11/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_PS]
Pass: Cold: 2.542343ms GPU, 2.566372ms CPU, 0.76s total GPU, 0.78s total wall, 300x 
Pass: Batch: 2.540670ms GPU, 0.76s total GPU, 0.76s total wall, 300x
Run:  [12/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_PS]
Pass: Cold: 2.542592ms GPU, 2.566763ms CPU, 0.03s total GPU, 0.03s total wall, 10x 
Pass: Batch: 2.540673ms GPU, 0.52s total GPU, 0.52s total wall, 206x
Run:  [13/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 0.479081ms GPU, 0.503215ms CPU, 0.23s total GPU, 0.25s total wall, 476x 
Pass: Batch: 0.489264ms GPU, 0.53s total GPU, 0.53s total wall, 1077x
Run:  [14/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 0.933909ms GPU, 0.957977ms CPU, 0.49s total GPU, 0.52s total wall, 528x 
Pass: Batch: 0.928574ms GPU, 1.49s total GPU, 1.49s total wall, 1602x
Run:  [15/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 2.122256ms GPU, 2.146336ms CPU, 1.20s total GPU, 1.22s total wall, 564x 
Pass: Batch: 2.121550ms GPU, 1.20s total GPU, 1.20s total wall, 564x
Run:  [16/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 3.088987ms GPU, 3.113128ms CPU, 2.05s total GPU, 2.08s total wall, 664x 
Pass: Batch: 3.104595ms GPU, 2.06s total GPU, 2.06s total wall, 664x
Run:  [17/148] bench_poly15 [Device=0 Input=Uniform Method=DF64_Opt_48b]
Pass: Cold: 1.474191ms GPU, 1.498247ms CPU, 0.75s total GPU, 0.77s total wall, 510x 
Pass: Batch: 1.467444ms GPU, 0.75s total GPU, 0.75s total wall, 510x
Run:  [18/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b]
Pass: Cold: 1.469092ms GPU, 1.493115ms CPU, 0.61s total GPU, 0.62s total wall, 412x 
Pass: Batch: 1.467449ms GPU, 0.60s total GPU, 0.60s total wall, 412x
Run:  [19/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b]
Pass: Cold: 1.469142ms GPU, 1.493190ms CPU, 0.68s total GPU, 0.70s total wall, 460x 
Pass: Batch: 1.467459ms GPU, 0.68s total GPU, 0.68s total wall, 460x
Run:  [20/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b]
Pass: Cold: 1.469201ms GPU, 1.493236ms CPU, 0.44s total GPU, 0.45s total wall, 300x 
Pass: Batch: 1.467533ms GPU, 0.52s total GPU, 0.52s total wall, 356x
Run:  [21/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.495636ms GPU, 1.520069ms CPU, 0.46s total GPU, 0.47s total wall, 306x 
Pass: Batch: 1.513612ms GPU, 0.53s total GPU, 0.53s total wall, 351x
Run:  [22/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.501894ms GPU, 1.526357ms CPU, 0.45s total GPU, 0.46s total wall, 300x 
Pass: Batch: 1.512769ms GPU, 0.53s total GPU, 0.53s total wall, 348x
Run:  [23/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.504049ms GPU, 1.528481ms CPU, 0.48s total GPU, 0.49s total wall, 316x 
Pass: Batch: 1.519817ms GPU, 0.53s total GPU, 0.53s total wall, 347x
Run:  [24/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner_DualPipe]
Pass: Cold: 1.510563ms GPU, 1.535021ms CPU, 0.46s total GPU, 0.47s total wall, 302x 
Pass: Batch: 1.522778ms GPU, 0.52s total GPU, 0.52s total wall, 340x
Run:  [25/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.384635ms GPU, 7.408919ms CPU, 3.84s total GPU, 3.86s total wall, 520x 
Pass: Batch: 7.399111ms GPU, 3.85s total GPU, 3.85s total wall, 520x
Run:  [26/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.395089ms GPU, 7.419466ms CPU, 4.08s total GPU, 4.11s total wall, 552x 
Pass: Batch: 7.407931ms GPU, 4.09s total GPU, 4.09s total wall, 552x
Run:  [27/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.416912ms GPU, 7.441162ms CPU, 3.78s total GPU, 3.81s total wall, 510x 
Pass: Batch: 7.434196ms GPU, 3.79s total GPU, 3.79s total wall, 510x
Run:  [28/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_high]
Pass: Cold: 7.454123ms GPU, 7.478506ms CPU, 4.34s total GPU, 4.36s total wall, 582x 
Pass: Batch: 7.462409ms GPU, 4.34s total GPU, 4.34s total wall, 582x
Run:  [29/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_Horner_58b]
Pass: Cold: 0.617004ms GPU, 0.641227ms CPU, 0.25s total GPU, 0.26s total wall, 398x 
Pass: Batch: 0.622812ms GPU, 0.52s total GPU, 0.52s total wall, 841x
Run:  [30/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Horner_58b]
Pass: Cold: 1.080888ms GPU, 1.104937ms CPU, 0.56s total GPU, 0.58s total wall, 518x 
Pass: Batch: 1.072984ms GPU, 0.56s total GPU, 0.56s total wall, 518x
Run:  [31/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_Horner_58b]
Pass: Cold: 2.431674ms GPU, 2.455800ms CPU, 1.36s total GPU, 1.39s total wall, 560x 
Pass: Batch: 2.434072ms GPU, 1.36s total GPU, 1.36s total wall, 560x
Run:  [32/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_Horner_58b]
Pass: Cold: 3.625435ms GPU, 3.649734ms CPU, 2.12s total GPU, 2.14s total wall, 584x 
Pass: Batch: 3.633413ms GPU, 2.12s total GPU, 2.12s total wall, 584x
Run:  [33/148] bench_poly15 [Device=0 Input=Uniform Method=Native_FP64_Horner]
Pass: Cold: 2.339190ms GPU, 2.363242ms CPU, 1.35s total GPU, 1.38s total wall, 578x 
Pass: Batch: 2.332684ms GPU, 1.35s total GPU, 1.35s total wall, 578x
Run:  [34/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Horner]
Pass: Cold: 2.334022ms GPU, 2.358056ms CPU, 0.99s total GPU, 1.01s total wall, 424x 
Pass: Batch: 2.332773ms GPU, 0.99s total GPU, 0.99s total wall, 424x
Run:  [35/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Horner]
Pass: Cold: 2.334177ms GPU, 2.358157ms CPU, 1.07s total GPU, 1.09s total wall, 458x 
Pass: Batch: 2.332044ms GPU, 1.07s total GPU, 1.07s total wall, 458x
Run:  [36/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Horner]
Pass: Cold: 2.333257ms GPU, 2.357316ms CPU, 0.72s total GPU, 0.73s total wall, 308x 
Pass: Batch: 2.331618ms GPU, 0.72s total GPU, 0.72s total wall, 308x
Run:  [37/148] bench_poly15 [Device=0 Input=Uniform Method=uFP64_Horner]
Pass: Cold: 2.797280ms GPU, 2.821639ms CPU, 1.87s total GPU, 1.90s total wall, 668x 
Pass: Batch: 2.821379ms GPU, 1.88s total GPU, 1.88s total wall, 668x
Run:  [38/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_Horner]
Pass: Cold: 2.814416ms GPU, 2.838833ms CPU, 0.71s total GPU, 0.73s total wall, 254x 
Pass: Batch: 2.835831ms GPU, 0.72s total GPU, 0.72s total wall, 254x
Run:  [39/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=uFP64_Horner]
Pass: Cold: 2.819132ms GPU, 2.843552ms CPU, 0.58s total GPU, 0.59s total wall, 206x 
Pass: Batch: 2.846805ms GPU, 0.59s total GPU, 0.59s total wall, 206x
Run:  [40/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=uFP64_Horner]
Pass: Cold: 2.829820ms GPU, 2.854153ms CPU, 0.75s total GPU, 0.76s total wall, 266x 
Pass: Batch: 2.851647ms GPU, 0.76s total GPU, 0.76s total wall, 266x
Run:  [41/148] bench_poly15 [Device=0 Input=Uniform Method=BFP64_PS_58b]
Pass: Cold: 0.539648ms GPU, 0.564142ms CPU, 0.01s total GPU, 0.01s total wall, 10x 
Pass: Batch: 0.548113ms GPU, 0.53s total GPU, 0.53s total wall, 967x
Run:  [42/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_PS_58b]
Pass: Cold: 1.012455ms GPU, 1.036553ms CPU, 0.53s total GPU, 0.56s total wall, 528x 
Pass: Batch: 1.005237ms GPU, 1.48s total GPU, 1.48s total wall, 1470x
Run:  [43/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=BFP64_PS_58b]
Pass: Cold: 2.399650ms GPU, 2.423715ms CPU, 1.28s total GPU, 1.31s total wall, 534x 
Pass: Batch: 2.401213ms GPU, 1.28s total GPU, 1.28s total wall, 534x
Run:  [44/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=BFP64_PS_58b]
Pass: Cold: 3.615979ms GPU, 3.640317ms CPU, 2.33s total GPU, 2.36s total wall, 644x 
Pass: Batch: 3.624558ms GPU, 2.33s total GPU, 2.33s total wall, 644x
Run:  [45/148] bench_poly15 [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.100364ms GPU, 3.124607ms CPU, 0.95s total GPU, 0.96s total wall, 306x 
Pass: Batch: 3.102128ms GPU, 0.95s total GPU, 0.95s total wall, 306x
Run:  [46/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.099526ms GPU, 3.123816ms CPU, 0.94s total GPU, 0.95s total wall, 302x 
Pass: Batch: 3.105012ms GPU, 0.94s total GPU, 0.94s total wall, 302x
Run:  [47/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.099944ms GPU, 3.124122ms CPU, 0.94s total GPU, 0.96s total wall, 304x 
Pass: Batch: 3.107230ms GPU, 0.94s total GPU, 0.94s total wall, 304x
Run:  [48/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 3.099005ms GPU, 3.123244ms CPU, 0.97s total GPU, 0.99s total wall, 314x 
Pass: Batch: 3.106549ms GPU, 0.98s total GPU, 0.98s total wall, 314x
Run:  [49/148] bench_poly15 [Device=0 Input=Uniform Method=TC_FP64_32lane]
Pass: Cold: 1.245345ms GPU, 1.269970ms CPU, 0.37s total GPU, 0.39s total wall, 300x 
Pass: Batch: 1.259684ms GPU, 0.53s total GPU, 0.53s total wall, 418x
Run:  [50/148] bench_poly15 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [51/148] bench_poly15 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [52/148] bench_poly15 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_32lane]
Skip: TC-FP64 uses fixed exponent range (no runtime check)
Run:  [53/148] bench_stencil27 [Device=0 Input=Smooth Method=Native_FP64_ZStream]
Pass: Cold: 1.878433ms GPU, 1.902791ms CPU, 0.65s total GPU, 0.67s total wall, 346x 
Pass: Batch: 1.873470ms GPU, 0.65s total GPU, 0.65s total wall, 346x
Run:  [54/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_ZStream]
Pass: Cold: 1.875591ms GPU, 1.899833ms CPU, 0.63s total GPU, 0.64s total wall, 334x 
Pass: Batch: 1.874052ms GPU, 0.63s total GPU, 0.63s total wall, 334x
Run:  [55/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=Native_FP64_ZStream]
Pass: Cold: 1.875792ms GPU, 1.900118ms CPU, 0.68s total GPU, 0.69s total wall, 360x 
Pass: Batch: 1.873587ms GPU, 0.67s total GPU, 0.67s total wall, 360x
Run:  [56/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=Native_FP64_ZStream]
Pass: Cold: 1.875459ms GPU, 1.899620ms CPU, 0.59s total GPU, 0.60s total wall, 312x 
Pass: Batch: 1.873510ms GPU, 0.58s total GPU, 0.58s total wall, 312x
Run:  [57/148] bench_stencil27 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.844066ms GPU, 2.869051ms CPU, 0.86s total GPU, 0.88s total wall, 304x 
Pass: Batch: 2.878723ms GPU, 0.88s total GPU, 0.88s total wall, 304x
Run:  [58/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.845097ms GPU, 2.870058ms CPU, 0.87s total GPU, 0.88s total wall, 306x 
Pass: Batch: 2.893913ms GPU, 1.49s total GPU, 1.49s total wall, 516x
Run:  [59/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.847898ms GPU, 2.872954ms CPU, 0.87s total GPU, 0.89s total wall, 306x 
Pass: Batch: 2.886405ms GPU, 0.88s total GPU, 0.88s total wall, 306x
Run:  [60/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 2.848949ms GPU, 2.873897ms CPU, 0.87s total GPU, 0.89s total wall, 306x 
Pass: Batch: 2.889266ms GPU, 1.50s total GPU, 1.50s total wall, 519x
Run:  [61/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.812309ms GPU, 1.837450ms CPU, 0.87s total GPU, 0.89s total wall, 480x 
Pass: Batch: 1.848493ms GPU, 0.89s total GPU, 0.89s total wall, 480x
Run:  [62/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.811652ms GPU, 1.836631ms CPU, 0.62s total GPU, 0.64s total wall, 344x 
Pass: Batch: 1.854404ms GPU, 0.64s total GPU, 0.64s total wall, 344x
Run:  [63/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.816145ms GPU, 1.841254ms CPU, 0.85s total GPU, 0.87s total wall, 468x 
Pass: Batch: 1.852550ms GPU, 1.48s total GPU, 1.48s total wall, 801x
Run:  [64/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream_DualPipe]
Pass: Cold: 1.812417ms GPU, 1.837453ms CPU, 0.85s total GPU, 0.87s total wall, 470x 
Pass: Batch: 1.852399ms GPU, 0.87s total GPU, 0.87s total wall, 470x
Run:  [65/148] bench_stencil27 [Device=0 Input=Smooth Method=uFP64_ZStream]
Pass: Cold: 3.091898ms GPU, 3.116929ms CPU, 2.76s total GPU, 2.80s total wall, 892x 
Pass: Batch: 3.118079ms GPU, 2.78s total GPU, 2.78s total wall, 892x
Run:  [66/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_ZStream]
Pass: Cold: 3.094362ms GPU, 3.119570ms CPU, 2.68s total GPU, 2.72s total wall, 866x 
Pass: Batch: 3.122609ms GPU, 2.70s total GPU, 2.70s total wall, 866x
Run:  [67/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=uFP64_ZStream]
Pass: Cold: 3.085276ms GPU, 3.110348ms CPU, 0.97s total GPU, 0.98s total wall, 314x 
Pass: Batch: 3.114910ms GPU, 0.98s total GPU, 0.98s total wall, 314x
Run:  [68/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=uFP64_ZStream]
Pass: Cold: 3.087137ms GPU, 3.112429ms CPU, 2.72s total GPU, 2.76s total wall, 880x 
Pass: Batch: 3.111427ms GPU, 2.74s total GPU, 2.74s total wall, 880x
Run:  [69/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_ZStream_58b]
Pass: Cold: 0.706853ms GPU, 0.731784ms CPU, 0.26s total GPU, 0.27s total wall, 364x 
Pass: Batch: 0.727939ms GPU, 0.53s total GPU, 0.53s total wall, 728x
Run:  [70/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_ZStream_58b]
Pass: Cold: 4.332203ms GPU, 4.357573ms CPU, 3.04s total GPU, 3.07s total wall, 702x 
Pass: Batch: 4.354792ms GPU, 3.06s total GPU, 3.06s total wall, 702x
Run:  [71/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_ZStream_58b]
Pass: Cold: 4.708826ms GPU, 4.734154ms CPU, 3.18s total GPU, 3.21s total wall, 676x 
Pass: Batch: 4.727269ms GPU, 3.20s total GPU, 3.20s total wall, 676x
Run:  [72/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_ZStream_58b]
Pass: Cold: 4.708054ms GPU, 4.733292ms CPU, 2.30s total GPU, 2.32s total wall, 488x 
Pass: Batch: 4.726668ms GPU, 2.31s total GPU, 2.31s total wall, 488x
Run:  [73/148] bench_stencil27 [Device=0 Input=Smooth Method=TC_FP64_ZStream]
Pass: Cold: 0.854346ms GPU, 0.879512ms CPU, 0.33s total GPU, 0.34s total wall, 382x 
Pass: Batch: 0.885064ms GPU, 0.54s total GPU, 0.54s total wall, 608x
Run:  [74/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [75/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [76/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_ZStream]
Skip: TC-FP64 uses fixed exponent range
Run:  [77/148] bench_stencil27 [Device=0 Input=Smooth Method=BFP64_DualPipe]
Pass: Cold: 0.660981ms GPU, 0.686317ms CPU, 0.54s total GPU, 0.58s total wall, 818x 
Pass: Batch: 0.685015ms GPU, 0.56s total GPU, 0.56s total wall, 818x
Run:  [78/148] bench_stencil27 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 3.747160ms GPU, 3.772248ms CPU, 2.05s total GPU, 2.08s total wall, 548x 
Pass: Batch: 3.768572ms GPU, 2.07s total GPU, 2.07s total wall, 548x
Run:  [79/148] bench_stencil27 [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 4.019366ms GPU, 4.044582ms CPU, 3.42s total GPU, 3.46s total wall, 852x 
Pass: Batch: 4.034310ms GPU, 3.44s total GPU, 3.44s total wall, 852x
Run:  [80/148] bench_stencil27 [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 4.017882ms GPU, 4.043020ms CPU, 3.44s total GPU, 3.48s total wall, 856x 
Pass: Batch: 4.036222ms GPU, 3.46s total GPU, 3.46s total wall, 856x
Run:  [81/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_Cubic_58b]
Pass: Cold: 3.540390ms GPU, 3.566566ms CPU, 2.79s total GPU, 2.83s total wall, 788x 
Pass: Batch: 3.558516ms GPU, 2.80s total GPU, 2.80s total wall, 788x
Run:  [82/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_Cubic_58b]
Pass: Cold: 6.898468ms GPU, 6.924446ms CPU, 6.29s total GPU, 6.33s total wall, 912x 
Pass: Batch: 6.898259ms GPU, 6.29s total GPU, 6.29s total wall, 912x
Run:  [83/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_Cubic_58b]
Pass: Cold: 14.726278ms GPU, 14.752694ms CPU, 13.93s total GPU, 13.97s total wall, 946x 
Pass: Batch: 14.739653ms GPU, 13.94s total GPU, 13.94s total wall, 946x
Run:  [84/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_Cubic_58b]
Pass: Cold: 16.882484ms GPU, 16.909053ms CPU, 7.36s total GPU, 7.38s total wall, 436x 
Pass: Batch: 16.895081ms GPU, 7.37s total GPU, 7.37s total wall, 436x
Run:  [85/148] bench_nbody [Device=0 Input=Uniform Method=BFP64_DualPipe]
Pass: Cold: 3.588656ms GPU, 3.615007ms CPU, 1.82s total GPU, 1.85s total wall, 508x 
Pass: Batch: 3.592061ms GPU, 1.82s total GPU, 1.82s total wall, 508x
Run:  [86/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=BFP64_DualPipe]
Pass: Cold: 6.958275ms GPU, 6.984155ms CPU, 6.26s total GPU, 6.30s total wall, 900x 
Pass: Batch: 6.965315ms GPU, 6.27s total GPU, 6.27s total wall, 900x
Run:  [87/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=BFP64_DualPipe]
Pass: Cold: 15.050368ms GPU, 15.076604ms CPU, 12.67s total GPU, 12.71s total wall, 842x 
Pass: Batch: 15.060704ms GPU, 12.68s total GPU, 12.68s total wall, 842x
Run:  [88/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=BFP64_DualPipe]
Pass: Cold: 16.508458ms GPU, 16.534760ms CPU, 9.64s total GPU, 9.67s total wall, 584x 
Pass: Batch: 16.515329ms GPU, 9.64s total GPU, 9.65s total wall, 584x
Run:  [89/148] bench_nbody [Device=0 Input=Uniform Method=uFP64_SplitK]
Pass: Cold: 16.685261ms GPU, 16.711752ms CPU, 7.27s total GPU, 7.30s total wall, 436x 
Pass: Batch: 16.695016ms GPU, 7.28s total GPU, 7.28s total wall, 436x
Run:  [90/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=uFP64_SplitK]
Pass: Cold: 16.689584ms GPU, 16.716031ms CPU, 12.78s total GPU, 12.82s total wall, 766x 
Pass: Batch: 16.701383ms GPU, 12.79s total GPU, 12.79s total wall, 766x
Run:  [91/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=uFP64_SplitK]
Pass: Cold: 16.698956ms GPU, 16.725562ms CPU, 6.78s total GPU, 6.80s total wall, 406x 
Pass: Batch: 16.705064ms GPU, 6.78s total GPU, 6.78s total wall, 406x
Run:  [92/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=uFP64_SplitK]
Pass: Cold: 16.708546ms GPU, 16.734972ms CPU, 7.75s total GPU, 7.77s total wall, 464x 
Pass: Batch: 16.718005ms GPU, 7.76s total GPU, 7.76s total wall, 464x
Run:  [93/148] bench_nbody [Device=0 Input=Uniform Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.085316ms GPU, 4.109433ms CPU, 1.90s total GPU, 1.92s total wall, 464x 
Pass: Batch: 4.086874ms GPU, 1.90s total GPU, 1.90s total wall, 464x
Run:  [94/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.083233ms GPU, 4.107368ms CPU, 1.41s total GPU, 1.43s total wall, 346x 
Pass: Batch: 4.088850ms GPU, 1.41s total GPU, 1.41s total wall, 346x
Run:  [95/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.083651ms GPU, 4.107740ms CPU, 2.79s total GPU, 2.82s total wall, 684x 
Pass: Batch: 4.089190ms GPU, 2.80s total GPU, 2.80s total wall, 684x
Run:  [96/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=DF64_Opt_48b_Tiled]
Pass: Cold: 4.087279ms GPU, 4.111417ms CPU, 1.68s total GPU, 1.70s total wall, 412x 
Pass: Batch: 4.087239ms GPU, 1.68s total GPU, 1.68s total wall, 412x
Run:  [97/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Tiled]
Pass: Cold: 23.045504ms GPU, 23.069897ms CPU, 11.25s total GPU, 11.27s total wall, 488x 
Pass: Batch: 23.034511ms GPU, 11.24s total GPU, 11.24s total wall, 488x
Run:  [98/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Tiled]
Pass: Cold: 23.033064ms GPU, 23.057377ms CPU, 6.91s total GPU, 6.92s total wall, 300x 
Pass: Batch: 23.029743ms GPU, 6.91s total GPU, 6.91s total wall, 300x
Run:  [99/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Tiled]
Pass: Cold: 23.033578ms GPU, 23.058062ms CPU, 7.92s total GPU, 7.94s total wall, 344x 
Pass: Batch: 23.029905ms GPU, 7.92s total GPU, 7.92s total wall, 344x
Run:  [100/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Tiled]
Pass: Cold: 23.033208ms GPU, 23.057681ms CPU, 6.96s total GPU, 6.97s total wall, 302x 
Pass: Batch: 23.029824ms GPU, 6.96s total GPU, 6.96s total wall, 302x
Run:  [101/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.858734ms GPU, 3.882804ms CPU, 1.84s total GPU, 1.86s total wall, 476x 
Pass: Batch: 3.894552ms GPU, 1.85s total GPU, 1.85s total wall, 476x
Run:  [102/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.896101ms GPU, 3.920323ms CPU, 1.18s total GPU, 1.20s total wall, 304x 
Pass: Batch: 3.903131ms GPU, 1.19s total GPU, 1.19s total wall, 304x
Run:  [103/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.904282ms GPU, 3.928336ms CPU, 3.22s total GPU, 3.26s total wall, 826x 
Pass: Batch: 3.915864ms GPU, 3.23s total GPU, 3.23s total wall, 826x
Run:  [104/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp32mp2_mid]
Pass: Cold: 3.915918ms GPU, 3.940168ms CPU, 2.37s total GPU, 2.39s total wall, 604x 
Pass: Batch: 3.939089ms GPU, 2.38s total GPU, 2.38s total wall, 604x
Run:  [105/148] bench_nbody [Device=0 Input=Uniform Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.836494ms GPU, 30.861167ms CPU, 9.25s total GPU, 9.26s total wall, 300x 
Pass: Batch: 30.825058ms GPU, 9.25s total GPU, 9.25s total wall, 300x
Run:  [106/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.827962ms GPU, 30.852610ms CPU, 11.22s total GPU, 11.24s total wall, 364x 
Pass: Batch: 30.824988ms GPU, 11.22s total GPU, 11.22s total wall, 364x
Run:  [107/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.827748ms GPU, 30.852437ms CPU, 9.56s total GPU, 9.57s total wall, 310x 
Pass: Batch: 30.825014ms GPU, 9.56s total GPU, 9.56s total wall, 310x
Run:  [108/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 30.828137ms GPU, 30.852766ms CPU, 12.45s total GPU, 12.47s total wall, 404x 
Pass: Batch: 30.824894ms GPU, 12.45s total GPU, 12.45s total wall, 404x
Run:  [109/148] bench_nbody [Device=0 Input=Uniform Method=Native_FP64_Cubic]
Pass: Cold: 17.266443ms GPU, 17.292569ms CPU, 5.42s total GPU, 5.44s total wall, 314x 
Pass: Batch: 17.262025ms GPU, 5.42s total GPU, 5.42s total wall, 314x
Run:  [110/148] bench_nbody [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64_Cubic]
Pass: Cold: 17.265935ms GPU, 17.292196ms CPU, 6.56s total GPU, 6.58s total wall, 380x 
Pass: Batch: 17.262029ms GPU, 6.56s total GPU, 6.56s total wall, 380x
Run:  [111/148] bench_nbody [Device=0 Input=RandomOutliers_1% Method=Native_FP64_Cubic]
Pass: Cold: 17.265818ms GPU, 17.291996ms CPU, 7.91s total GPU, 7.93s total wall, 458x 
Pass: Batch: 17.261950ms GPU, 7.91s total GPU, 7.91s total wall, 458x
Run:  [112/148] bench_nbody [Device=0 Input=RandomOutliers_5% Method=Native_FP64_Cubic]
Pass: Cold: 17.266075ms GPU, 17.292298ms CPU, 5.63s total GPU, 5.64s total wall, 326x 
Pass: Batch: 17.261976ms GPU, 5.63s total GPU, 5.63s total wall, 326x
Run:  [113/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64]
Pass: Cold: 5.601404ms GPU, 5.626092ms CPU, 3.89s total GPU, 3.92s total wall, 694x 
Pass: Batch: 5.640598ms GPU, 3.91s total GPU, 3.91s total wall, 694x
Run:  [114/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64]
Pass: Cold: 5.667746ms GPU, 5.692584ms CPU, 2.97s total GPU, 2.99s total wall, 524x 
Pass: Batch: 5.694319ms GPU, 2.98s total GPU, 2.98s total wall, 524x
Run:  [115/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64]
Pass: Cold: 5.775171ms GPU, 5.799920ms CPU, 5.07s total GPU, 5.11s total wall, 878x 
Pass: Batch: 5.802789ms GPU, 5.09s total GPU, 5.09s total wall, 878x
Run:  [116/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64]
Pass: Cold: 5.967788ms GPU, 5.992570ms CPU, 3.00s total GPU, 3.02s total wall, 502x 
Pass: Batch: 5.999092ms GPU, 3.01s total GPU, 3.01s total wall, 502x
Run:  [117/148] bench_fir64 [Device=0 Input=Smooth Method=DualPipe_TC_Nat]
Pass: Cold: 0.659799ms GPU, 0.684718ms CPU, 0.29s total GPU, 0.31s total wall, 442x 
Pass: Batch: 0.678624ms GPU, 0.53s total GPU, 0.53s total wall, 783x
Run:  [118/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [119/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [120/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=DualPipe_TC_Nat]
Skip: fixed exponent range
Run:  [121/148] bench_fir64 [Device=0 Input=Smooth Method=Native_FP64]
Pass: Cold: 4.389987ms GPU, 4.414162ms CPU, 1.36s total GPU, 1.37s total wall, 310x 
Pass: Batch: 4.383830ms GPU, 1.36s total GPU, 1.36s total wall, 310x
Run:  [122/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Native_FP64]
Pass: Cold: 4.385687ms GPU, 4.409858ms CPU, 0.77s total GPU, 0.78s total wall, 176x 
Pass: Batch: 4.383895ms GPU, 0.77s total GPU, 0.77s total wall, 176x
Run:  [123/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Native_FP64]
Pass: Cold: 4.384858ms GPU, 4.408903ms CPU, 1.35s total GPU, 1.36s total wall, 308x 
Pass: Batch: 4.383438ms GPU, 1.35s total GPU, 1.35s total wall, 308x
Run:  [124/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Native_FP64]
Pass: Cold: 4.385205ms GPU, 4.409344ms CPU, 1.32s total GPU, 1.33s total wall, 300x 
Pass: Batch: 4.383529ms GPU, 1.32s total GPU, 1.32s total wall, 300x
Run:  [125/148] bench_fir64 [Device=0 Input=Smooth Method=TC_FP64_MMA_S8]
Pass: Cold: 0.673268ms GPU, 0.698216ms CPU, 0.28s total GPU, 0.30s total wall, 414x 
Pass: Batch: 0.697680ms GPU, 0.53s total GPU, 0.53s total wall, 765x
Run:  [126/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [127/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [128/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TC_FP64_MMA_S8]
Skip: fixed exponent range
Run:  [129/148] bench_fir64 [Device=0 Input=Smooth Method=TF72_Kouya26_72b]
Pass: Cold: 58.193440ms GPU, 58.219043ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.188648ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Run:  [130/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=TF72_Kouya26_72b]
Pass: Cold: 58.191642ms GPU, 58.217167ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.190067ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Run:  [131/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=TF72_Kouya26_72b]
Pass: Cold: 58.192274ms GPU, 58.217795ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.190431ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_1%) failed with max_hybrid=1.31e-12
Run:  [132/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=TF72_Kouya26_72b]
Pass: Cold: 58.192107ms GPU, 58.217611ms CPU, 15.01s total GPU, 15.03s total wall, 258x 
Pass: Batch: 58.190655ms GPU, 15.01s total GPU, 15.01s total wall, 258x
Fail: Unexpected error: fir64 TF72_Kouya26_72b (RandomOutliers_5%) failed with max_hybrid=6.20e-12
Run:  [133/148] bench_fir64 [Device=0 Input=Smooth Method=uFP64_DualPipe]
Pass: Cold: 3.068923ms GPU, 3.093762ms CPU, 1.80s total GPU, 1.83s total wall, 588x 
Pass: Batch: 3.102764ms GPU, 1.82s total GPU, 1.82s total wall, 588x
Run:  [134/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=uFP64_DualPipe]
Pass: Cold: 3.090026ms GPU, 3.114922ms CPU, 0.98s total GPU, 1.00s total wall, 318x 
Pass: Batch: 3.130384ms GPU, 1.00s total GPU, 1.00s total wall, 318x
Run:  [135/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=uFP64_DualPipe]
Pass: Cold: 3.152125ms GPU, 3.177067ms CPU, 2.03s total GPU, 2.06s total wall, 644x 
Pass: Batch: 3.173955ms GPU, 2.04s total GPU, 2.04s total wall, 644x
Run:  [136/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=uFP64_DualPipe]
Pass: Cold: 3.256110ms GPU, 3.281046ms CPU, 2.01s total GPU, 2.04s total wall, 618x 
Pass: Batch: 3.279156ms GPU, 2.03s total GPU, 2.03s total wall, 618x
Run:  [137/148] bench_fir64 [Device=0 Input=Smooth Method=Ozaki2_CRT_S8]
Pass: Cold: 0.717624ms GPU, 0.742777ms CPU, 0.29s total GPU, 0.31s total wall, 404x 
Pass: Batch: 0.741184ms GPU, 0.53s total GPU, 0.53s total wall, 714x
Run:  [138/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [139/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [140/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=Ozaki2_CRT_S8]
Skip: fixed exponent range
Run:  [141/148] bench_fir64 [Device=0 Input=Smooth Method=BFP64_58b]
Pass: Cold: 1.076369ms GPU, 1.101212ms CPU, 0.36s total GPU, 0.37s total wall, 332x 
Pass: Batch: 1.089879ms GPU, 0.52s total GPU, 0.52s total wall, 481x
Run:  [142/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=BFP64_58b]
Pass: Cold: 6.554119ms GPU, 6.578526ms CPU, 3.87s total GPU, 3.89s total wall, 590x 
Pass: Batch: 6.596539ms GPU, 3.89s total GPU, 3.89s total wall, 590x
Run:  [143/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=BFP64_58b]
Pass: Cold: 9.231986ms GPU, 9.256479ms CPU, 3.64s total GPU, 3.66s total wall, 394x 
Pass: Batch: 9.267239ms GPU, 3.65s total GPU, 3.65s total wall, 394x
Run:  [144/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=BFP64_58b]
Pass: Cold: 9.221454ms GPU, 9.245935ms CPU, 3.65s total GPU, 3.67s total wall, 396x 
Pass: Batch: 9.242340ms GPU, 3.66s total GPU, 3.66s total wall, 396x
Fail: Unexpected error: fir64 BFP64_58b (RandomOutliers_5%) failed with max_hybrid=1.05e-11
Run:  [145/148] bench_fir64 [Device=0 Input=Smooth Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.135587ms GPU, 6.160131ms CPU, 0.63s total GPU, 0.63s total wall, 102x 
Pass: Batch: 6.240557ms GPU, 0.64s total GPU, 0.64s total wall, 102x
Run:  [146/148] bench_fir64 [Device=0 Input=RandomOutliers_0.1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.131155ms GPU, 6.155643ms CPU, 0.55s total GPU, 0.56s total wall, 90x 
Pass: Batch: 6.234396ms GPU, 0.56s total GPU, 0.56s total wall, 90x
Run:  [147/148] bench_fir64 [Device=0 Input=RandomOutliers_1% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.137864ms GPU, 6.162403ms CPU, 0.76s total GPU, 0.77s total wall, 124x 
Pass: Batch: 6.235384ms GPU, 0.77s total GPU, 0.77s total wall, 124x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_1%) failed with max_hybrid=1.30e-12
Run:  [148/148] bench_fir64 [Device=0 Input=RandomOutliers_5% Method=CCCL_fp64emu_unp_mid]
Pass: Cold: 6.199117ms GPU, 6.223578ms CPU, 3.66s total GPU, 3.68s total wall, 590x 
Pass: Batch: 6.221600ms GPU, 3.67s total GPU, 3.67s total wall, 590x
Fail: Unexpected error: fir64 CCCL_fp64emu_unp_mid (RandomOutliers_5%) failed with max_hybrid=6.16e-12
```

# Benchmark Results

## bench_poly15

### [0] NVIDIA A40

|        Input        |        Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|-----------------------|-----------|---------|------------|-------|------------|-------|----------|---------|------------|----------------|-------------|---------|
|             Uniform |      CCCL_fp32mp2_mid | 503316480 |     10x | 729.583 us | 0.13% | 705.536 us | 0.00% | 713.382G |    735x | 739.671 us |       9.52e-15 |    9.52e-15 |    PASS |
| RandomOutliers_0.1% |      CCCL_fp32mp2_mid | 503316480 |    358x | 759.376 us | 1.06% | 734.714 us | 1.08% | 685.051G |    707x | 754.918 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_1% |      CCCL_fp32mp2_mid | 503316480 |    346x | 765.338 us | 1.11% | 740.559 us | 1.12% | 679.644G |    700x | 750.308 us |       9.52e-15 |    9.52e-15 |    PASS |
|   RandomOutliers_5% |      CCCL_fp32mp2_mid | 503316480 |    312x | 765.442 us | 1.20% | 740.739 us | 1.22% | 679.478G |    700x | 749.479 us |       9.52e-15 |    9.52e-15 |    PASS |
|             Uniform |      TF72_Kouya26_72b | 503316480 |    492x |   2.812 ms | 0.69% |   2.787 ms | 0.70% | 180.608G |    492x |   2.794 ms |       1.09e-15 |    1.09e-15 |    PASS |
| RandomOutliers_0.1% |      TF72_Kouya26_72b | 503316480 |    608x |   2.809 ms | 0.90% |   2.785 ms | 0.91% | 180.754G |    608x |   2.800 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_1% |      TF72_Kouya26_72b | 503316480 |    520x |   2.818 ms | 0.91% |   2.793 ms | 0.92% | 180.206G |    520x |   2.810 ms |       1.09e-15 |    1.09e-15 |    PASS |
|   RandomOutliers_5% |      TF72_Kouya26_72b | 503316480 |    308x |   2.811 ms | 0.95% |   2.786 ms | 0.96% | 180.639G |    308x |   2.810 ms |       1.09e-15 |    1.09e-15 |    PASS |
|             Uniform |        Native_FP64_PS | 503316480 |    486x |   2.578 ms | 1.00% |   2.553 ms | 1.00% | 197.117G |    486x |   2.542 ms |       7.06e-16 |    7.06e-16 |    PASS |
| RandomOutliers_0.1% |        Native_FP64_PS | 503316480 |    312x |   2.567 ms | 0.07% |   2.543 ms | 0.07% | 197.897G |    312x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_1% |        Native_FP64_PS | 503316480 |    300x |   2.566 ms | 0.05% |   2.542 ms | 0.02% | 197.973G |    300x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
|   RandomOutliers_5% |        Native_FP64_PS | 503316480 |     10x |   2.567 ms | 0.02% |   2.543 ms | 0.00% | 197.954G |    206x |   2.541 ms |       7.06e-16 |    7.06e-16 |    PASS |
|             Uniform |        BFP64_DualPipe | 503316480 |    476x | 503.215 us | 0.95% | 479.081 us | 0.98% |   1.051T |   1077x | 489.264 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |        BFP64_DualPipe | 503316480 |    528x | 957.977 us | 3.16% | 933.909 us | 3.24% | 538.935G |   1602x | 928.574 us |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |        BFP64_DualPipe | 503316480 |    564x |   2.146 ms | 1.60% |   2.122 ms | 1.61% | 237.161G |    564x |   2.122 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |        BFP64_DualPipe | 503316480 |    664x |   3.113 ms | 0.76% |   3.089 ms | 0.77% | 162.939G |    664x |   3.105 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |          DF64_Opt_48b | 503316480 |    510x |   1.498 ms | 0.45% |   1.474 ms | 0.46% | 341.419G |    510x |   1.467 ms |       9.18e-15 |    9.18e-15 |    PASS |
| RandomOutliers_0.1% |          DF64_Opt_48b | 503316480 |    412x |   1.493 ms | 0.05% |   1.469 ms | 0.04% | 342.604G |    412x |   1.467 ms |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_1% |          DF64_Opt_48b | 503316480 |    460x |   1.493 ms | 0.05% |   1.469 ms | 0.04% | 342.592G |    460x |   1.467 ms |       9.18e-15 |    9.18e-15 |    PASS |
|   RandomOutliers_5% |          DF64_Opt_48b | 503316480 |    300x |   1.493 ms | 0.05% |   1.469 ms | 0.04% | 342.578G |    356x |   1.468 ms |       9.18e-15 |    9.18e-15 |    PASS |
|             Uniform | uFP64_Horner_DualPipe | 503316480 |    306x |   1.520 ms | 1.33% |   1.496 ms | 1.35% | 336.523G |    351x |   1.514 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_Horner_DualPipe | 503316480 |    300x |   1.526 ms | 0.88% |   1.502 ms | 0.90% | 335.121G |    348x |   1.513 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_Horner_DualPipe | 503316480 |    316x |   1.528 ms | 0.82% |   1.504 ms | 0.83% | 334.641G |    347x |   1.520 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_Horner_DualPipe | 503316480 |    302x |   1.535 ms | 0.97% |   1.511 ms | 0.98% | 333.198G |    340x |   1.523 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform | CCCL_fp64emu_unp_high | 503316480 |    520x |   7.409 ms | 0.66% |   7.385 ms | 0.66% |  68.157G |    520x |   7.399 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_high | 503316480 |    552x |   7.419 ms | 0.64% |   7.395 ms | 0.65% |  68.061G |    552x |   7.408 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_high | 503316480 |    510x |   7.441 ms | 0.71% |   7.417 ms | 0.71% |  67.861G |    510x |   7.434 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_high | 503316480 |    582x |   7.479 ms | 0.64% |   7.454 ms | 0.64% |  67.522G |    582x |   7.462 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |      BFP64_Horner_58b | 503316480 |    398x | 641.227 us | 0.93% | 617.004 us | 0.94% | 815.743G |    841x | 622.812 us |       9.82e-16 |    9.82e-16 |    PASS |
| RandomOutliers_0.1% |      BFP64_Horner_58b | 503316480 |    518x |   1.105 ms | 2.68% |   1.081 ms | 2.73% | 465.651G |    518x |   1.073 ms |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_1% |      BFP64_Horner_58b | 503316480 |    560x |   2.456 ms | 1.22% |   2.432 ms | 1.23% | 206.984G |    560x |   2.434 ms |       9.82e-16 |    9.82e-16 |    PASS |
|   RandomOutliers_5% |      BFP64_Horner_58b | 503316480 |    584x |   3.650 ms | 0.72% |   3.625 ms | 0.72% | 138.829G |    584x |   3.633 ms |       7.25e-16 |    7.25e-16 |    PASS |
|             Uniform |    Native_FP64_Horner | 503316480 |    578x |   2.363 ms | 0.48% |   2.339 ms | 0.49% | 215.167G |    578x |   2.333 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Horner | 503316480 |    424x |   2.358 ms | 0.06% |   2.334 ms | 0.06% | 215.643G |    424x |   2.333 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Horner | 503316480 |    458x |   2.358 ms | 0.05% |   2.334 ms | 0.05% | 215.629G |    458x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Horner | 503316480 |    308x |   2.357 ms | 0.03% |   2.333 ms | 0.02% | 215.714G |    308x |   2.332 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          uFP64_Horner | 503316480 |    668x |   2.822 ms | 0.89% |   2.797 ms | 0.90% | 179.931G |    668x |   2.821 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_Horner | 503316480 |    254x |   2.839 ms | 0.56% |   2.814 ms | 0.57% | 178.835G |    254x |   2.836 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_Horner | 503316480 |    206x |   2.844 ms | 0.57% |   2.819 ms | 0.57% | 178.536G |    206x |   2.847 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_Horner | 503316480 |    266x |   2.854 ms | 0.42% |   2.830 ms | 0.42% | 177.862G |    266x |   2.852 ms |       0.00e+00 |    0.00e+00 |    PASS |
|             Uniform |          BFP64_PS_58b | 503316480 |     10x | 564.142 us | 0.14% | 539.648 us | 0.00% | 932.676G |    967x | 548.113 us |       1.06e-15 |    1.06e-15 |    PASS |
| RandomOutliers_0.1% |          BFP64_PS_58b | 503316480 |    528x |   1.037 ms | 2.76% |   1.012 ms | 2.83% | 497.125G |   1470x |   1.005 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_1% |          BFP64_PS_58b | 503316480 |    534x |   2.424 ms | 1.29% |   2.400 ms | 1.30% | 209.746G |    534x |   2.401 ms |       1.06e-15 |    1.06e-15 |    PASS |
|   RandomOutliers_5% |          BFP64_PS_58b | 503316480 |    644x |   3.640 ms | 0.65% |   3.616 ms | 0.66% | 139.192G |    644x |   3.625 ms |       8.70e-16 |    8.70e-16 |    PASS |
|             Uniform |  CCCL_fp64emu_unp_mid | 503316480 |    306x |   3.125 ms | 0.23% |   3.100 ms | 0.23% | 162.341G |    306x |   3.102 ms |       9.24e-16 |    9.24e-16 |    PASS |
| RandomOutliers_0.1% |  CCCL_fp64emu_unp_mid | 503316480 |    302x |   3.124 ms | 0.21% |   3.100 ms | 0.21% | 162.385G |    302x |   3.105 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_1% |  CCCL_fp64emu_unp_mid | 503316480 |    304x |   3.124 ms | 0.17% |   3.100 ms | 0.18% | 162.363G |    304x |   3.107 ms |       9.24e-16 |    9.24e-16 |    PASS |
|   RandomOutliers_5% |  CCCL_fp64emu_unp_mid | 503316480 |    314x |   3.123 ms | 0.24% |   3.099 ms | 0.24% | 162.412G |    314x |   3.107 ms |       9.24e-16 |    9.24e-16 |    PASS |
|             Uniform |        TC_FP64_32lane | 503316480 |    300x |   1.270 ms | 1.52% |   1.245 ms | 1.54% | 404.158G |    418x |   1.260 ms |       1.06e-15 |    1.06e-15 |    PASS |

## bench_stencil27

### [0] NVIDIA A40

|        Input        |         Method         | FP64_FMAs | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Verdict |
|---------------------|------------------------|-----------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|---------|
|              Smooth |    Native_FP64_ZStream | 452984832 |    346x |   1.903 ms | 0.39% |   1.878 ms | 0.39% | 241.150G | 144.592 GB/s | 20.77% |    346x |   1.873 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_ZStream | 452984832 |    334x |   1.900 ms | 0.10% |   1.876 ms | 0.09% | 241.516G | 144.811 GB/s | 20.80% |    334x |   1.874 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_ZStream | 452984832 |    360x |   1.900 ms | 0.11% |   1.876 ms | 0.11% | 241.490G | 144.795 GB/s | 20.80% |    360x |   1.874 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_ZStream | 452984832 |    312x |   1.900 ms | 0.08% |   1.875 ms | 0.08% | 241.533G | 144.821 GB/s | 20.80% |    312x |   1.874 ms |       0.00e+00 |    PASS |
|              Smooth |   CCCL_fp64emu_unp_mid | 452984832 |    304x |   2.869 ms | 1.68% |   2.844 ms | 1.69% | 159.274G |  95.499 GB/s | 13.72% |    304x |   2.879 ms |       3.89e-16 |    PASS |
| RandomOutliers_0.1% |   CCCL_fp64emu_unp_mid | 452984832 |    306x |   2.870 ms | 1.55% |   2.845 ms | 1.56% | 159.216G |  95.465 GB/s | 13.71% |    516x |   2.894 ms |       8.73e-16 |    PASS |
|   RandomOutliers_1% |   CCCL_fp64emu_unp_mid | 452984832 |    306x |   2.873 ms | 1.55% |   2.848 ms | 1.56% | 159.059G |  95.371 GB/s | 13.70% |    306x |   2.886 ms |       9.52e-16 |    PASS |
|   RandomOutliers_5% |   CCCL_fp64emu_unp_mid | 452984832 |    306x |   2.874 ms | 1.83% |   2.849 ms | 1.84% | 159.001G |  95.335 GB/s | 13.70% |    519x |   2.889 ms |       1.10e-15 |    PASS |
|              Smooth | uFP64_ZStream_DualPipe | 452984832 |    480x |   1.837 ms | 1.45% |   1.812 ms | 1.47% | 249.949G | 149.867 GB/s | 21.53% |    480x |   1.848 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% | uFP64_ZStream_DualPipe | 452984832 |    344x |   1.837 ms | 1.75% |   1.812 ms | 1.77% | 250.040G | 149.922 GB/s | 21.54% |    344x |   1.854 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% | uFP64_ZStream_DualPipe | 452984832 |    468x |   1.841 ms | 1.86% |   1.816 ms | 1.88% | 249.421G | 149.551 GB/s | 21.48% |    801x |   1.853 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% | uFP64_ZStream_DualPipe | 452984832 |    470x |   1.837 ms | 1.57% |   1.812 ms | 1.59% | 249.934G | 149.858 GB/s | 21.53% |    470x |   1.852 ms |       0.00e+00 |    PASS |
|              Smooth |          uFP64_ZStream | 452984832 |    892x |   3.117 ms | 2.08% |   3.092 ms | 2.10% | 146.507G |  87.844 GB/s | 12.62% |    892x |   3.118 ms |       0.00e+00 |    PASS |
| RandomOutliers_0.1% |          uFP64_ZStream | 452984832 |    866x |   3.120 ms | 1.83% |   3.094 ms | 1.84% | 146.390G |  87.774 GB/s | 12.61% |    866x |   3.123 ms |       0.00e+00 |    PASS |
|   RandomOutliers_1% |          uFP64_ZStream | 452984832 |    314x |   3.110 ms | 2.59% |   3.085 ms | 2.61% | 146.821G |  88.033 GB/s | 12.65% |    314x |   3.115 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |          uFP64_ZStream | 452984832 |    880x |   3.112 ms | 1.72% |   3.087 ms | 1.73% | 146.733G |  87.980 GB/s | 12.64% |    880x |   3.111 ms |       0.00e+00 |    PASS |
|              Smooth |      BFP64_ZStream_58b | 452984832 |    364x | 731.784 us | 3.42% | 706.853 us | 3.51% | 640.848G | 384.247 GB/s | 55.20% |    728x | 727.939 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |      BFP64_ZStream_58b | 452984832 |    702x |   4.358 ms | 1.79% |   4.332 ms | 1.80% | 104.562G |  62.695 GB/s |  9.01% |    702x |   4.355 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |      BFP64_ZStream_58b | 452984832 |    676x |   4.734 ms | 1.52% |   4.709 ms | 1.53% |  96.199G |  57.680 GB/s |  8.29% |    676x |   4.727 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |      BFP64_ZStream_58b | 452984832 |    488x |   4.733 ms | 1.59% |   4.708 ms | 1.60% |  96.215G |  57.690 GB/s |  8.29% |    488x |   4.727 ms |       0.00e+00 |    PASS |
|              Smooth |        TC_FP64_ZStream | 452984832 |    382x | 879.512 us | 2.43% | 854.346 us | 2.48% | 530.213G | 317.911 GB/s | 45.67% |    608x | 885.064 us |       9.09e-16 |    PASS |
|              Smooth |         BFP64_DualPipe | 452984832 |    818x | 686.317 us | 2.21% | 660.981 us | 2.25% | 685.322G | 410.913 GB/s | 59.03% |    818x | 685.015 us |       1.67e-15 |    PASS |
| RandomOutliers_0.1% |         BFP64_DualPipe | 452984832 |    548x |   3.772 ms | 1.88% |   3.747 ms | 1.90% | 120.888G |  72.483 GB/s | 10.41% |    548x |   3.769 ms |       1.67e-15 |    PASS |
|   RandomOutliers_1% |         BFP64_DualPipe | 452984832 |    852x |   4.045 ms | 1.36% |   4.019 ms | 1.37% | 112.701G |  67.574 GB/s |  9.71% |    852x |   4.034 ms |       0.00e+00 |    PASS |
|   RandomOutliers_5% |         BFP64_DualPipe | 452984832 |    856x |   4.043 ms | 1.52% |   4.018 ms | 1.52% | 112.742G |  67.599 GB/s |  9.71% |    856x |   4.036 ms |       0.00e+00 |    PASS |

## bench_nbody

### [0] NVIDIA A40

|        Input        |        Method        | Interactions | Samples | CPU Time  | Noise | GPU Time  | Noise | Elem/s  | Samples | Batch GPU | Max Bw (eps64) | Max Rel Err | Verdict |
|---------------------|----------------------|--------------|---------|-----------|-------|-----------|-------|---------|---------|-----------|----------------|-------------|---------|
|             Uniform |      BFP64_Cubic_58b |    268435456 |    788x |  3.567 ms | 1.02% |  3.540 ms | 1.03% | 75.821G |    788x |  3.559 ms |       8.58e+00 |    4.10e-11 |    PASS |
| RandomOutliers_0.1% |      BFP64_Cubic_58b |    268435456 |    912x |  6.924 ms | 2.63% |  6.898 ms | 2.64% | 38.912G |    912x |  6.898 ms |       8.73e+00 |    1.84e-12 |    PASS |
|   RandomOutliers_1% |      BFP64_Cubic_58b |    268435456 |    946x | 14.753 ms | 1.02% | 14.726 ms | 1.02% | 18.228G |    946x | 14.740 ms |       8.53e+00 |    4.12e-12 |    PASS |
|   RandomOutliers_5% |      BFP64_Cubic_58b |    268435456 |    436x | 16.909 ms | 0.41% | 16.882 ms | 0.41% | 15.900G |    436x | 16.895 ms |       6.40e+00 |    1.19e-11 |    PASS |
|             Uniform |       BFP64_DualPipe |    268435456 |    508x |  3.615 ms | 0.24% |  3.589 ms | 0.24% | 74.801G |    508x |  3.592 ms |       8.87e+00 |    1.59e-11 |    PASS |
| RandomOutliers_0.1% |       BFP64_DualPipe |    268435456 |    900x |  6.984 ms | 1.70% |  6.958 ms | 1.70% | 38.578G |    900x |  6.965 ms |       7.86e+00 |    2.17e-12 |    PASS |
|   RandomOutliers_1% |       BFP64_DualPipe |    268435456 |    842x | 15.077 ms | 0.62% | 15.050 ms | 0.62% | 17.836G |    842x | 15.061 ms |       7.19e+00 |    3.40e-11 |    PASS |
|   RandomOutliers_5% |       BFP64_DualPipe |    268435456 |    584x | 16.535 ms | 0.39% | 16.508 ms | 0.39% | 16.260G |    584x | 16.515 ms |       7.02e+00 |    1.36e-11 |    PASS |
|             Uniform |         uFP64_SplitK |    268435456 |    436x | 16.712 ms | 0.39% | 16.685 ms | 0.40% | 16.088G |    436x | 16.695 ms |       7.14e+00 |    3.29e-11 |    PASS |
| RandomOutliers_0.1% |         uFP64_SplitK |    268435456 |    766x | 16.716 ms | 0.39% | 16.690 ms | 0.39% | 16.084G |    766x | 16.701 ms |       1.36e+01 |    1.80e-12 |    PASS |
|   RandomOutliers_1% |         uFP64_SplitK |    268435456 |    406x | 16.726 ms | 0.42% | 16.699 ms | 0.42% | 16.075G |    406x | 16.705 ms |       6.53e+00 |    1.55e-11 |    PASS |
|   RandomOutliers_5% |         uFP64_SplitK |    268435456 |    464x | 16.735 ms | 0.40% | 16.709 ms | 0.40% | 16.066G |    464x | 16.718 ms |       6.15e+00 |    9.83e-12 |    PASS |
|             Uniform |   DF64_Opt_48b_Tiled |    268435456 |    464x |  4.109 ms | 0.31% |  4.085 ms | 0.31% | 65.707G |    464x |  4.087 ms |       1.97e+05 |    7.21e-09 |    FAIL |
| RandomOutliers_0.1% |   DF64_Opt_48b_Tiled |    268435456 |    346x |  4.107 ms | 0.40% |  4.083 ms | 0.40% | 65.741G |    346x |  4.089 ms |       2.41e+05 |    6.99e-09 |    FAIL |
|   RandomOutliers_1% |   DF64_Opt_48b_Tiled |    268435456 |    684x |  4.108 ms | 0.34% |  4.084 ms | 0.34% | 65.734G |    684x |  4.089 ms |       2.57e+05 |    1.64e-08 |    FAIL |
|   RandomOutliers_5% |   DF64_Opt_48b_Tiled |    268435456 |    412x |  4.111 ms | 0.26% |  4.087 ms | 0.26% | 65.676G |    412x |  4.087 ms |       1.59e+06 |    3.02e-08 |    FAIL |
|             Uniform |    Native_FP64_Tiled |    268435456 |    488x | 23.070 ms | 0.18% | 23.046 ms | 0.18% | 11.648G |    488x | 23.035 ms |       9.51e+01 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Tiled |    268435456 |    300x | 23.057 ms | 0.00% | 23.033 ms | 0.00% | 11.654G |    300x | 23.030 ms |       9.52e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Tiled |    268435456 |    344x | 23.058 ms | 0.01% | 23.034 ms | 0.01% | 11.654G |    344x | 23.030 ms |       9.81e+01 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Tiled |    268435456 |    302x | 23.058 ms | 0.00% | 23.033 ms | 0.00% | 11.654G |    302x | 23.030 ms |       8.28e+01 |    0.00e+00 |    PASS |
|             Uniform |     CCCL_fp32mp2_mid |    268435456 |    476x |  3.883 ms | 0.66% |  3.859 ms | 0.67% | 69.566G |    476x |  3.895 ms |       2.13e+03 |    6.45e-10 |    FAIL |
| RandomOutliers_0.1% |     CCCL_fp32mp2_mid |    268435456 |    304x |  3.920 ms | 0.10% |  3.896 ms | 0.10% | 68.898G |    304x |  3.903 ms |       3.43e+03 |    9.80e-11 |    FAIL |
|   RandomOutliers_1% |     CCCL_fp32mp2_mid |    268435456 |    826x |  3.928 ms | 0.36% |  3.904 ms | 0.36% | 68.754G |    826x |  3.916 ms |       2.06e+03 |    8.78e-10 |    FAIL |
|   RandomOutliers_5% |     CCCL_fp32mp2_mid |    268435456 |    604x |  3.940 ms | 0.51% |  3.916 ms | 0.51% | 68.550G |    604x |  3.939 ms |       2.43e+03 |    2.21e-10 |    FAIL |
|             Uniform | CCCL_fp64emu_unp_mid |    268435456 |    300x | 30.861 ms | 0.15% | 30.836 ms | 0.15% |  8.705G |    300x | 30.825 ms |       1.59e+01 |    1.09e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid |    268435456 |    364x | 30.853 ms | 0.00% | 30.828 ms | 0.00% |  8.708G |    364x | 30.825 ms |       2.17e+01 |    1.67e-12 |    PASS |
|   RandomOutliers_1% | CCCL_fp64emu_unp_mid |    268435456 |    310x | 30.852 ms | 0.00% | 30.828 ms | 0.00% |  8.708G |    310x | 30.825 ms |       1.61e+01 |    1.98e-11 |    PASS |
|   RandomOutliers_5% | CCCL_fp64emu_unp_mid |    268435456 |    404x | 30.853 ms | 0.00% | 30.828 ms | 0.00% |  8.707G |    404x | 30.825 ms |       1.92e+01 |    1.68e-11 |    PASS |
|             Uniform |    Native_FP64_Cubic |    268435456 |    314x | 17.293 ms | 0.02% | 17.266 ms | 0.02% | 15.547G |    314x | 17.262 ms |       7.14e+00 |    3.27e-11 |    PASS |
| RandomOutliers_0.1% |    Native_FP64_Cubic |    268435456 |    380x | 17.292 ms | 0.00% | 17.266 ms | 0.00% | 15.547G |    380x | 17.262 ms |       1.63e+01 |    1.46e-12 |    PASS |
|   RandomOutliers_1% |    Native_FP64_Cubic |    268435456 |    458x | 17.292 ms | 0.00% | 17.266 ms | 0.00% | 15.547G |    458x | 17.262 ms |       6.16e+00 |    1.44e-11 |    PASS |
|   RandomOutliers_5% |    Native_FP64_Cubic |    268435456 |    326x | 17.292 ms | 0.01% | 17.266 ms | 0.00% | 15.547G |    326x | 17.262 ms |       6.14e+00 |    9.68e-12 |    PASS |

## bench_fir64

### [0] NVIDIA A40

|        Input        |        Method        | FP64_FMAs  | Samples |  CPU Time  | Noise |  GPU Time  | Noise |  Elem/s  | GlobalMem BW | BWUtil | Samples | Batch GPU  | Max Hybrid Err | Max Rel Err | Verdict |
|---------------------|----------------------|------------|---------|------------|-------|------------|-------|----------|--------------|--------|---------|------------|----------------|-------------|---------|
|              Smooth |                uFP64 | 1073741824 |    694x |   5.626 ms | 1.26% |   5.601 ms | 1.27% | 191.692G |  47.923 GB/s |  6.88% |    694x |   5.641 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |                uFP64 | 1073741824 |    524x |   5.693 ms | 1.33% |   5.668 ms | 1.33% | 189.448G |  47.362 GB/s |  6.80% |    524x |   5.694 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |                uFP64 | 1073741824 |    878x |   5.800 ms | 1.06% |   5.775 ms | 1.06% | 185.924G |  46.481 GB/s |  6.68% |    878x |   5.803 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |                uFP64 | 1073741824 |    502x |   5.993 ms | 1.09% |   5.968 ms | 1.09% | 179.923G |  44.981 GB/s |  6.46% |    502x |   5.999 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |      DualPipe_TC_Nat | 1073741824 |    442x | 684.718 us | 3.41% | 659.799 us | 3.50% |   1.627T | 406.845 GB/s | 58.45% |    783x | 678.624 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |          Native_FP64 | 1073741824 |    310x |   4.414 ms | 0.28% |   4.390 ms | 0.28% | 244.589G |  61.147 GB/s |  8.78% |    310x |   4.384 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |          Native_FP64 | 1073741824 |    176x |   4.410 ms | 0.04% |   4.386 ms | 0.04% | 244.829G |  61.207 GB/s |  8.79% |    176x |   4.384 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |          Native_FP64 | 1073741824 |    308x |   4.409 ms | 0.02% |   4.385 ms | 0.01% | 244.875G |  61.219 GB/s |  8.79% |    308x |   4.383 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |          Native_FP64 | 1073741824 |    300x |   4.409 ms | 0.03% |   4.385 ms | 0.03% | 244.856G |  61.214 GB/s |  8.79% |    300x |   4.384 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |       TC_FP64_MMA_S8 | 1073741824 |    414x | 698.216 us | 3.69% | 673.268 us | 3.79% |   1.595T | 398.706 GB/s | 57.28% |    765x | 697.680 us |       8.88e-16 |    4.52e-10 |    PASS |
|              Smooth |     TF72_Kouya26_72b | 1073741824 |    258x |  58.219 ms | 0.06% |  58.193 ms | 0.06% |  18.451G |   4.613 GB/s |  0.66% |    258x |  58.189 ms |       8.88e-16 |    4.06e-11 |    PASS |
| RandomOutliers_0.1% |     TF72_Kouya26_72b | 1073741824 |    258x |  58.217 ms | 0.00% |  58.192 ms | 0.00% |  18.452G |   4.613 GB/s |  0.66% |    258x |  58.190 ms |       6.69e-14 |    4.06e-11 |    PASS |
|              Smooth |       uFP64_DualPipe | 1073741824 |    588x |   3.094 ms | 1.34% |   3.069 ms | 1.35% | 349.876G |  87.469 GB/s | 12.57% |    588x |   3.103 ms |       0.00e+00 |    0.00e+00 |    PASS |
| RandomOutliers_0.1% |       uFP64_DualPipe | 1073741824 |    318x |   3.115 ms | 2.05% |   3.090 ms | 2.06% | 347.486G |  86.872 GB/s | 12.48% |    318x |   3.130 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_1% |       uFP64_DualPipe | 1073741824 |    644x |   3.177 ms | 1.58% |   3.152 ms | 1.59% | 340.641G |  85.160 GB/s | 12.23% |    644x |   3.174 ms |       0.00e+00 |    0.00e+00 |    PASS |
|   RandomOutliers_5% |       uFP64_DualPipe | 1073741824 |    618x |   3.281 ms | 1.67% |   3.256 ms | 1.68% | 329.762G |  82.441 GB/s | 11.84% |    618x |   3.279 ms |       0.00e+00 |    0.00e+00 |    PASS |
|              Smooth |        Ozaki2_CRT_S8 | 1073741824 |    404x | 742.777 us | 4.01% | 717.624 us | 4.10% |   1.496T | 374.062 GB/s | 53.74% |    714x | 741.184 us |       8.88e-16 |    6.40e-11 |    PASS |
|              Smooth |            BFP64_58b | 1073741824 |    332x |   1.101 ms | 2.90% |   1.076 ms | 2.95% | 997.559G | 249.390 GB/s | 35.83% |    481x |   1.090 ms |       1.11e-15 |    2.69e-09 |    PASS |
| RandomOutliers_0.1% |            BFP64_58b | 1073741824 |    590x |   6.579 ms | 0.88% |   6.554 ms | 0.89% | 163.827G |  40.957 GB/s |  5.88% |    590x |   6.597 ms |       1.11e-15 |    2.69e-09 |    PASS |
|   RandomOutliers_1% |            BFP64_58b | 1073741824 |    394x |   9.256 ms | 0.70% |   9.232 ms | 0.70% | 116.307G |  29.077 GB/s |  4.18% |    394x |   9.267 ms |       5.55e-16 |    1.41e-13 |    PASS |
|              Smooth | CCCL_fp64emu_unp_mid | 1073741824 |    102x |   6.160 ms | 0.59% |   6.136 ms | 0.59% | 175.002G |  43.751 GB/s |  6.29% |    102x |   6.241 ms |       8.88e-16 |    4.05e-11 |    PASS |
| RandomOutliers_0.1% | CCCL_fp64emu_unp_mid | 1073741824 |     90x |   6.156 ms | 0.86% |   6.131 ms | 0.87% | 175.129G |  43.782 GB/s |  6.29% |     90x |   6.234 ms |       6.68e-14 |    4.05e-11 |    PASS |
