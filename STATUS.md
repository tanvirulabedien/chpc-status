# CHPC status, 2026-12-08T00:29Z (Mon Dec 07 17:29 MST)

## Queue
```
CLUSTER: granite
     JOBID             NAME  ST        TIME  TIME_LIMIT NODELIST(REASON)
CLUSTER: notchpeak
     JOBID             NAME  ST        TIME  TIME_LIMIT NODELIST(REASON)
  17819324      chpc-status   R        0:06       10:00 notch081
CLUSTER: kingspeak
     JOBID             NAME  ST        TIME  TIME_LIMIT NODELIST(REASON)
```

## Job outputs changed in the last 3 days

### finfet_conv/d128_1e-8_2704594.out  (12-05T01:47Z)
```
wall=4370 iters=648 finished=1
dT_eq 14.661 dT_lat 15.340
```

### finfet_conv/d128_1e-9_2704593.out  (12-05T00:41Z)
```
wall=2035 iters=297 finished=1
dT_eq 75.875 dT_lat 90.188
```

### finfet_conv/swift_sw_r1_1e-7_2704592.out  (12-05T07:13Z)
```
[swiftbte-unstructured] cells=924288 bands=12 (DOM 7, P1 5) dirs=128 spec.faces=27584 diff.faces=35680 unknowns=25889312 GMRES it=470 res=2.3e-09 balance=-8.4e-10 | setup 77.2s solve 26963.7s total 27095.6s
{"scale": 1e-07, "cells": 924288, "bands": 12, "dirs": 128, "precond": true, "dT_eq": 5.95896007091284, "dT_lattice": 5.989219688172044, "dT_fourier": 3.147485660381895, "iters": 470, "residual": 2.3324372831936126e-09, "balance": -8.419406495881266e-10, "timings": {"setup": 77.19527888298035, "order": 12.416796207427979, "gmres": 26963.735545635223, "total": 27095.622545719147}, "wall_s": 27095.8
  GMRES it 450 res 1.02e-08 t 25874s
```

### finfet_paperbands/lin12db_1e-7_2735170.out  (12-08T00:06Z)
```
wall=1296 iters=901 finished=1
dT_eq 4.341 dT_lat 4.343
```

### finfet_paperbands/lin12db_1e-8_2735169.out  (12-07T23:49Z)
```
wall=402 iters=259 finished=1
dT_eq 8.216 dT_lat 8.229
```

### finfet_paperbands/lin12db_1e-9_2735168.out  (12-07T23:42Z)
```
wall=278 iters=165 finished=1
dT_eq 52.993 dT_lat 52.864
```

## GiftBTE runs active in the last 2 hours (iterations, last residual)
```
finfet_paperbands/lin12db_1e-7/run.log 901 Temperature:9.98845e-09
finfet_paperbands/lin12db_1e-8/run.log 259 Temperature:9.81013e-09
finfet_paperbands/lin12db_1e-9/run.log 165 Temperature:9.38961e-09
```
