# CHPC status, 2026-12-08T06:31Z (Mon Dec 07 23:31 MST)

## Queue
```
CLUSTER: granite
     JOBID             NAME  ST        TIME  TIME_LIMIT NODELIST(REASON)
CLUSTER: notchpeak
     JOBID             NAME  ST        TIME  TIME_LIMIT NODELIST(REASON)
  17843255      chpc-status   R        0:07       10:00 notch082
CLUSTER: kingspeak
     JOBID             NAME  ST        TIME  TIME_LIMIT NODELIST(REASON)
```

## Job outputs changed in the last 3 days

### finfet_conv/swift_sw_r1_1e-7_2704592.out  (12-05T07:13Z)
```
[swiftbte-unstructured] cells=924288 bands=12 (DOM 7, P1 5) dirs=128 spec.faces=27584 diff.faces=35680 unknowns=25889312 GMRES it=470 res=2.3e-09 balance=-8.4e-10 | setup 77.2s solve 26963.7s total 27095.6s
{"scale": 1e-07, "cells": 924288, "bands": 12, "dirs": 128, "precond": true, "dT_eq": 5.95896007091284, "dT_lattice": 5.989219688172044, "dT_fourier": 3.147485660381895, "iters": 470, "residual": 2.3324372831936126e-09, "balance": -8.419406495881266e-10, "timings": {"setup": 77.19527888298035, "order": 12.416796207427979, "gmres": 26963.735545635223, "total": 27095.622545719147}, "wall_s": 27095.8
  GMRES it 450 res 1.02e-08 t 25874s
```

### finfet_eq15/eq15_1e-7_1e-8_2740547.out  (12-08T05:39Z)
```
wall=1572 iters=912 finished=1
dT_eq 5.834 dT_lat 5.867
```

### finfet_eq15/eq15_1e-7_ship_2740546.out  (12-08T05:12Z)
```
wall=38 iters=13 finished=1
dT_eq 4.534 dT_lat 4.611
```

### finfet_eq15/eq15_1e-8_1e-8_2740545.out  (12-08T05:27Z)
```
wall=996 iters=564 finished=1
dT_eq 13.165 dT_lat 13.719
```

### finfet_eq15/eq15_1e-8_ship_2740544.out  (12-08T05:10Z)
```
wall=220 iters=118 finished=1
dT_eq 12.789 dT_lat 13.342
```

### finfet_eq15/eq15_1e-9_1e-8_2740543.out  (12-08T05:11Z)
```
wall=468 iters=257 finished=1
dT_eq 72.678 dT_lat 88.078
```

### finfet_eq15/eq15_1e-9_ship_2740542.out  (12-08T05:06Z)
```
wall=197 iters=104 finished=1
dT_eq 72.555 dT_lat 87.950
```

### finfet_example/ex128_1e-7_2739941.out  (12-08T05:32Z)
```
wall=40 iters=6 finished=1
dT_eq 3.703 dT_lat 3.789
```

### finfet_example/ex128_1e-8_2739939.out  (12-08T05:35Z)
```
wall=301 iters=86 finished=1
dT_eq 10.461 dT_lat 10.914
```

### finfet_example/ex128_1e-9_2739937.out  (12-08T05:29Z)
```
wall=281 iters=80 finished=1
dT_eq 56.495 dT_lat 58.708
```

### finfet_example/ex64_1e-7_2739940.out  (12-08T05:31Z)
```
wall=28 iters=6 finished=1
dT_eq 3.701 dT_lat 3.788
```

### finfet_example/ex64_1e-8_2739938.out  (12-08T05:31Z)
```
wall=187 iters=87 finished=1
dT_eq 10.458 dT_lat 10.919
```

### finfet_example/ex64_1e-9_2739936.out  (12-08T05:24Z)
```
wall=181 iters=79 finished=1
dT_eq 55.961 dT_lat 58.138
```

### finfet_log145/log145_1e-7_1e-8_2739934.out  (12-08T05:31Z)
```
wall=2482 iters=972 finished=1
dT_eq 6.307 dT_lat 6.339
```

### finfet_log145/log145_1e-7_ship_2739935.out  (12-08T05:03Z)
```
wall=60 iters=17 finished=1
dT_eq 4.950 dT_lat 5.024
```

### finfet_log145/log145_1e-8_1e-8_2739932.out  (12-08T05:03Z)
```
wall=1594 iters=645 finished=1
dT_eq 14.575 dT_lat 15.257
```

### finfet_log145/log145_1e-8_ship_2739933.out  (12-08T04:49Z)
```
wall=350 iters=130 finished=1
dT_eq 14.120 dT_lat 14.800
```

### finfet_log145/log145_1e-9_1e-8_2739930.out  (12-08T04:43Z)
```
wall=753 iters=295 finished=1
dT_eq 75.765 dT_lat 90.125
```

### finfet_log145/log145_1e-9_ship_2739931.out  (12-08T04:36Z)
```
wall=320 iters=118 finished=1
dT_eq 75.628 dT_lat 89.980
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
finfet_eq15/1e-7_1e-8/run.log 912 Temperature:9.99765e-09
finfet_eq15/1e-7_ship/run.log 13 Temperature:9.9823e-06
finfet_eq15/1e-8_1e-8/run.log 564 Temperature:9.91898e-09
finfet_eq15/1e-8_ship/run.log 118 Temperature:9.89846e-06
finfet_eq15/1e-9_1e-8/run.log 257 Temperature:9.66014e-09
finfet_eq15/1e-9_ship/run.log 104 Temperature:9.83906e-06
finfet_log145/1e-7_1e-8/run.log 972 Temperature:9.98496e-09
finfet_log145/1e-7_ship/run.log 17 Temperature:9.63555e-06
finfet_log145/1e-8_1e-8/run.log 645 Temperature:9.91299e-09
finfet_log145/1e-8_ship/run.log 130 Temperature:9.92982e-06
finfet_log145/1e-9_1e-8/run.log 295 Temperature:9.85934e-09
finfet_log145/1e-9_ship/run.log 118 Temperature:9.8399e-06
```

## Inbox (last 15 entries)
```
12-08T04:40Z test_reject_1 rejected: bad id or unknown template 'no_such_template.slurm'
```
