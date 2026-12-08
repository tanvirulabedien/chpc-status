# CHPC status, 2026-12-08T04:40Z (Mon Dec 07 21:40 MST)

## Queue
```
CLUSTER: granite
     JOBID             NAME  ST        TIME  TIME_LIMIT NODELIST(REASON)
   2739941       ex128_1e-7  PD        0:00  1-00:00:00 (Resources)
   2739940        ex64_1e-7  PD        0:00  1-00:00:00 (Resources)
   2739939       ex128_1e-8  PD        0:00  1-00:00:00 (Resources)
   2739938        ex64_1e-8  PD        0:00  1-00:00:00 (Resources)
   2739937       ex128_1e-9  PD        0:00  1-00:00:00 (Resources)
   2739936        ex64_1e-9  PD        0:00  1-00:00:00 (Resources)
   2739935 log145_1e-7_ship  PD        0:00  1-00:00:00 (Resources)
   2739934 log145_1e-7_1e-8  PD        0:00  1-00:00:00 (Resources)
   2739933 log145_1e-8_ship  PD        0:00  1-00:00:00 (Resources)
   2739932 log145_1e-8_1e-8   R        3:28  1-00:00:00 grn056
   2739930 log145_1e-9_1e-8   R        9:08  1-00:00:00 grn052
CLUSTER: notchpeak
     JOBID             NAME  ST        TIME  TIME_LIMIT NODELIST(REASON)
  17838154      chpc-status  PD        0:00       10:00 (BeginTime)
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

### finfet_log145/log145_1e-8_1e-8_2739932.out  (12-08T04:36Z)
```
```

### finfet_log145/log145_1e-9_1e-8_2739930.out  (12-08T04:31Z)
```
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
finfet_log145/1e-8_1e-8/run.log 71 Temperature:2.05923e-05
finfet_log145/1e-9_1e-8/run.log 202 Temperature:3.71749e-07
finfet_log145/1e-9_ship/run.log 118 Temperature:9.8399e-06
```

## Inbox (last 15 entries)
```
12-08T04:40Z test_reject_1 rejected: bad id or unknown template 'no_such_template.slurm'
```
