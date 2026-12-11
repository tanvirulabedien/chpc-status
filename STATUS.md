# CHPC status, 2026-12-11T02:09Z (Thu Dec 10 19:09 MST)

## Queue
```
squeue: error: _open_persist_conn: failed to open persistent connection to host:slurmdbd-r9.chpc.utah.edu:6819: Connection timed out
squeue: error: Sending PersistInit msg: Connection timed out
squeue: error: Sending PersistInit msg: Connection timed out
squeue: error: DBD_GET_CLUSTERS failure: Connection timed out
squeue: error: Problem talking to database
squeue: error: There is a problem talking to the database: Connection timed out.  Only local cluster communication is available, remove --cluster from your command line or contact your admin to resolve the problem.
squeue: fatal: Could not get cluster information
squeue: error: _open_persist_conn: failed to open persistent connection to host:slurmdbd-r9.chpc.utah.edu:6819: Connection timed out
squeue: error: Sending PersistInit msg: Connection timed out
squeue: error: Sending PersistInit msg: Connection timed out
squeue: error: DBD_GET_CLUSTERS failure: Connection timed out
squeue: error: Problem talking to database
squeue: error: There is a problem talking to the database: Connection timed out.  Only local cluster communication is available, remove --cluster from your command line or contact your admin to resolve the problem.
squeue: fatal: Could not get cluster information
squeue: error: _open_persist_conn: failed to open persistent connection to host:slurmdbd-r9.chpc.utah.edu:6819: Connection timed out
squeue: error: Sending PersistInit msg: Connection timed out
squeue: error: Sending PersistInit msg: Connection timed out
squeue: error: DBD_GET_CLUSTERS failure: Connection timed out
squeue: error: Problem talking to database
squeue: error: There is a problem talking to the database: Connection timed out.  Only local cluster communication is available, remove --cluster from your command line or contact your admin to resolve the problem.
squeue: fatal: Could not get cluster information
```

## Job outputs changed in the last 3 days

### conv15/g15_1e-7_b12_44_fine_2747252.out  (12-10T09:44Z)
```
wall=47003 iters=1311 finished=1
dT_eq 5.579 dT_lat 5.610
```

### conv15/g15_1e-8_b12_44_fine_2747251.out  (12-09T03:42Z)
```
wall=25099 iters=594 finished=1
dT_eq 13.021 dT_lat 13.528
```

### conv15/g15_1e-9_b12_24_coarse_2747248.out  (12-08T20:36Z)
```
wall=292 iters=254 finished=1
dT_eq 72.291 dT_lat 87.703
```

### conv15/g15_1e-9_b12_44_fine_2747250.out  (12-08T23:59Z)
```
wall=12145 iters=257 finished=1
dT_eq 73.250 dT_lat 88.721
```

### conv15/g15_1e-9_b12_48_coarse_2747249.out  (12-08T20:44Z)
```
wall=643 iters=248 finished=1
dT_eq 72.656 dT_lat 88.057
```

### conv15/g15_1e-9_b24_44_coarse_2747246.out  (12-08T20:17Z)
```
wall=882 iters=281 finished=1
dT_eq 74.232 dT_lat 88.441
```

### conv15/g15_1e-9_b48_44_coarse_2747247.out  (12-08T21:45Z)
```
wall=5215 iters=299 finished=1
dT_eq 76.259 dT_lat 90.677
```

### conv15/swift_s15_1e-7_b12_m0_2747257.out  (12-08T22:28Z)
```
mesh: 115536 cells, hot spot 4224 cells, bands 8, kappa 145.00 W/mK
  if np.abs(error)/np.abs(ev[max_index]) < tol:
[swiftbte-unstructured] cells=115536 bands=8 (DOM 3, P1 5) dirs=128 spec.faces=6896 diff.faces=8920 unknowns=2790360 GMRES it=506 res=9.9e-09 balance=-5.2e-09 | setup 9.7s solve 2705.9s total 2720.8s
{"scale": 1e-07, "cells": 115536, "bands": 8, "dirs": 128, "precond": true, "dT_eq": 5.201811671793083, "dT_lattice": 5.232344846570097, "dT_fourier": 3.1110368602126544, "iters": 506, "residual": 9.922991369926988e-09, "balance": -5.185282057829382e-09, "timings": {"setup": 9.725551128387451, "order": 2.5014286041259766, "gmres": 2705.873659133911, "total": 2720.7839012145996}, "wall_s": 2720.8, 
  GMRES it 500 res 1.58e-08 t 2674s
```

### conv15/swift_s15_1e-7_b12_m1_2747258.out  (12-09T14:56Z)
```
mesh: 924288 cells, hot spot 33792 cells, bands 8, kappa 145.00 W/mK
  if np.abs(error)/np.abs(ev[max_index]) < tol:
[swiftbte-unstructured] cells=924288 bands=8 (DOM 3, P1 5) dirs=128 spec.faces=27584 diff.faces=35680 unknowns=11623584 GMRES it=563 res=9.2e-09 balance=-4.6e-09 | setup 74.0s solve 31480.5s total 31609.9s
{"scale": 1e-07, "cells": 924288, "bands": 8, "dirs": 128, "precond": true, "dT_eq": 5.416058512659248, "dT_lattice": 5.446804077174938, "dT_fourier": 3.1094394614822423, "iters": 563, "residual": 9.186595339877568e-09, "balance": -4.632646057912992e-09, "timings": {"setup": 74.04339623451233, "order": 14.452479124069214, "gmres": 31480.510394096375, "total": 31609.86217713356}, "wall_s": 31610.0,
  GMRES it 550 res 1.57e-08 t 30796s
```

### conv15/swift_s15_1e-8_b12_m0_2747255.out  (12-08T21:41Z)
```
mesh: 115536 cells, hot spot 4224 cells, bands 8, kappa 145.00 W/mK
  if np.abs(error)/np.abs(ev[max_index]) < tol:
[swiftbte-unstructured] cells=115536 bands=8 (DOM 4, P1 4) dirs=128 spec.faces=6896 diff.faces=8920 unknowns=3681968 GMRES it=196 res=3.5e-09 balance=-2.5e-10 | setup 12.6s solve 969.5s total 986.7s
{"scale": 1e-08, "cells": 115536, "bands": 8, "dirs": 128, "precond": true, "dT_eq": 12.679980472066687, "dT_lattice": 13.185804990964346, "dT_fourier": 3.111036860212662, "iters": 196, "residual": 3.453324005076591e-09, "balance": -2.530964139358915e-10, "timings": {"setup": 12.644508361816406, "order": 4.436838388442993, "gmres": 969.4863722324371, "total": 986.6860053539276}, "wall_s": 986.7, "
  GMRES it 175 res 3.04e-10 t 877s
```

### conv15/swift_s15_1e-8_b12_m1_2747256.out  (12-09T03:06Z)
```
mesh: 924288 cells, hot spot 33792 cells, bands 8, kappa 145.00 W/mK
  if np.abs(error)/np.abs(ev[max_index]) < tol:
[swiftbte-unstructured] cells=924288 bands=8 (DOM 4, P1 4) dirs=128 spec.faces=27584 diff.faces=35680 unknowns=15190016 GMRES it=370 res=5.8e-09 balance=2.9e-11 | setup 77.5s solve 19331.7s total 19469.8s
{"scale": 1e-08, "cells": 924288, "bands": 8, "dirs": 128, "precond": true, "dT_eq": 12.904567139949465, "dT_lattice": 13.414315343889312, "dT_fourier": 3.109439461482243, "iters": 370, "residual": 5.781285515651128e-09, "balance": 2.892410062226904e-11, "timings": {"setup": 77.50477814674377, "order": 14.07760238647461, "gmres": 19331.7461707592, "total": 19469.817769765854}, "wall_s": 19470.0, "
  GMRES it 350 res 5.47e-11 t 18175s
```

### conv15/swift_s15_1e-9_b12_m0_2747253.out  (12-09T00:36Z)
```
mesh: 115536 cells, hot spot 4224 cells, bands 8, kappa 145.00 W/mK
[swiftbte-unstructured] cells=115536 bands=8 (DOM 4, P1 4) dirs=128 spec.faces=6896 diff.faces=8920 unknowns=3681968 GMRES it=930 res=8.5e-09 balance=-3.2e-11 | setup 7.7s solve 5569.8s total 5583.3s
{"scale": 1e-09, "cells": 115536, "bands": 8, "dirs": 128, "precond": true, "dT_eq": 72.46652686406847, "dT_lattice": 87.88251177017624, "dT_fourier": 3.1110368602126615, "iters": 930, "residual": 8.512866513730778e-09, "balance": -3.207087284888908e-11, "timings": {"setup": 7.652450799942017, "order": 1.666658878326416, "gmres": 5569.820942878723, "total": 5583.254564523697}, "wall_s": 5583.3, "t
  GMRES it 925 res 5.58e-12 t 5536s
```

### conv15/swift_s15_1e-9_b12_m1_2747254.out  (12-11T01:49Z)
```
mesh: 924288 cells, hot spot 33792 cells, bands 8, kappa 145.00 W/mK
  GMRES it 800 res 2.35e-08 t 75791s
```

### dft/AlN/BTE.out  (12-09T21:44Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/AlN/BTE.out matches
```

### dft/AlN/fp_fp_AlN_2747245_4294967294.out  (12-08T22:40Z)
```
stage=prep start Tue Dec  8 13:02:06 MST 2026 grn034 np=16 sc=3 3 3 cutoff=-3
relaxed |a| (A): [3.12609 3.12609 5.01264] volume A^3: 42.4229
harmonic done Tue Dec  8 15:40:20 MST 2026
displacements: 92, array chunks: 12
submitted disp array 2748738;granite and final 2748739;granite
stage=prep end Tue Dec  8 15:40:26 MST 2026
```

### dft/AlN/fp_fp_AlN_d_2748738_0.out  (12-08T23:31Z)
```
stage=disp start Tue Dec  8 16:25:28 MST 2026 grn054 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 16:31:40 MST 2026
```

### dft/AlN/fp_fp_AlN_d_2748738_10.out  (12-09T01:05Z)
```
stage=disp start Tue Dec  8 17:59:27 MST 2026 grn059 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 18:05:15 MST 2026
```

### dft/AlN/fp_fp_AlN_d_2748738_11.out  (12-09T01:11Z)
```
stage=disp start Tue Dec  8 18:03:36 MST 2026 grn021 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 18:11:44 MST 2026
```

### dft/AlN/fp_fp_AlN_d_2748738_1.out  (12-08T23:47Z)
```
stage=disp start Tue Dec  8 16:39:57 MST 2026 grn059 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 16:47:03 MST 2026
```

### dft/AlN/fp_fp_AlN_d_2748738_2.out  (12-09T00:32Z)
```
stage=disp start Tue Dec  8 17:22:13 MST 2026 grn063 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 17:32:56 MST 2026
```

### dft/AlN/fp_fp_AlN_d_2748738_3.out  (12-09T00:31Z)
```
stage=disp start Tue Dec  8 17:23:19 MST 2026 grn021 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 17:31:44 MST 2026
```

### dft/AlN/fp_fp_AlN_d_2748738_4.out  (12-09T00:45Z)
```
stage=disp start Tue Dec  8 17:36:27 MST 2026 grn021 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 17:45:45 MST 2026
```

### dft/AlN/fp_fp_AlN_d_2748738_5.out  (12-09T00:54Z)
```
stage=disp start Tue Dec  8 17:43:11 MST 2026 grn063 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 17:54:00 MST 2026
```

### dft/AlN/fp_fp_AlN_d_2748738_6.out  (12-09T00:59Z)
```
stage=disp start Tue Dec  8 17:52:27 MST 2026 grn059 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 17:59:08 MST 2026
```

### dft/AlN/fp_fp_AlN_d_2748738_7.out  (12-09T01:03Z)
```
stage=disp start Tue Dec  8 17:53:58 MST 2026 grn034 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 18:03:07 MST 2026
```

### dft/AlN/fp_fp_AlN_d_2748738_8.out  (12-09T01:01Z)
```
stage=disp start Tue Dec  8 17:56:03 MST 2026 grn058 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 18:01:43 MST 2026
```

### dft/AlN/fp_fp_AlN_d_2748738_9.out  (12-09T01:03Z)
```
stage=disp start Tue Dec  8 17:58:17 MST 2026 grn052 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 18:03:59 MST 2026
```

### dft/AlN/fp_fp_AlN_f_2748739_4294967294.out  (12-09T02:19Z)
```
stage=final start Tue Dec  8 18:11:55 MST 2026 grn021 np=16 sc=3 3 3 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Tue Dec  8 19:19:30 MST 2026
```

### dft/AlN/fp_fpq_AlN_2784425_4294967294.out  (12-09T21:44Z)
```
stage=final start Wed Dec  9 14:38:44 MST 2026 grn034 np=16 sc=3 3 3 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Wed Dec  9 14:44:44 MST 2026
```

### dft/AlN/matdyn.out  (12-08T22:40Z)
```
```

### dft/AlN/ph.out  (12-08T22:40Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/AlN/q2r.out  (12-08T22:40Z)
```
```

### dft/AlN/reap.out  (12-09T01:11Z)
```
```

### dft/AlN/relax.out  (12-08T20:02Z)
```
     Cell gradient error     =      6.8E-01 kbar
     Energy error            =      9.0E-07 Ry
     Gradient error          =      3.0E-05 Ry/Bohr
     Cell gradient error     =      1.7E-01 kbar
     Energy error            =      1.2E-08 Ry
     Gradient error          =      7.4E-06 Ry/Bohr
     Cell gradient error     =      4.3E-03 kbar
     Final scf calculation at the relaxed structure.
```

### dft/AlN/scf.out  (12-08T20:02Z)
```
```

### dft/AlN/sow.out  (12-08T22:40Z)
```
```

### dft/AlNv2/BTE.out  (12-10T06:39Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/AlNv2/BTE.out matches
```

### dft/AlNv2/fp_fp_AlNv2_2784677_4294967294.out  (12-10T05:37Z)
```
stage=prep start Wed Dec  9 15:09:39 MST 2026 grn052 np=16 sc=4 4 3 cutoff=-4
relaxed |a| (A): [3.08206 3.08206 4.93331] volume A^3: 40.5836
harmonic done Wed Dec  9 22:36:52 MST 2026
displacements: 112, array chunks: 24
submitted disp array 2788919;granite and final 2788920;granite
stage=prep end Wed Dec  9 22:37:00 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_0.out  (12-10T05:52Z)
```
stage=disp start Wed Dec  9 22:37:31 MST 2026 grn055 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 22:52:59 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_10.out  (12-10T06:09Z)
```
stage=disp start Wed Dec  9 22:53:26 MST 2026 grn055 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:09:30 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_11.out  (12-10T06:15Z)
```
stage=disp start Wed Dec  9 22:57:03 MST 2026 grn058 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:15:02 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_12.out  (12-10T06:15Z)
```
stage=disp start Wed Dec  9 22:57:03 MST 2026 grn058 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:15:32 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_13.out  (12-10T06:31Z)
```
stage=disp start Wed Dec  9 23:04:25 MST 2026 grn033 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:31:59 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_14.out  (12-10T06:31Z)
```
stage=disp start Wed Dec  9 23:04:31 MST 2026 grn062 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:31:34 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_15.out  (12-10T06:22Z)
```
stage=disp start Wed Dec  9 23:05:09 MST 2026 grn056 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:22:33 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_16.out  (12-10T06:28Z)
```
stage=disp start Wed Dec  9 23:05:42 MST 2026 grn033 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:28:47 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_17.out  (12-10T06:19Z)
```
stage=disp start Wed Dec  9 23:06:06 MST 2026 grn056 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:19:28 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_18.out  (12-10T06:19Z)
```
stage=disp start Wed Dec  9 23:06:23 MST 2026 grn054 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:19:17 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_19.out  (12-10T06:20Z)
```
stage=disp start Wed Dec  9 23:06:30 MST 2026 grn056 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:20:09 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_1.out  (12-10T06:04Z)
```
stage=disp start Wed Dec  9 22:37:32 MST 2026 grn033 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:04:08 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_20.out  (12-10T06:21Z)
```
stage=disp start Wed Dec  9 23:06:41 MST 2026 grn056 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:21:14 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_21.out  (12-10T06:23Z)
```
stage=disp start Wed Dec  9 23:07:07 MST 2026 grn054 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:23:02 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_22.out  (12-10T06:22Z)
```
stage=disp start Wed Dec  9 23:09:54 MST 2026 grn055 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:22:42 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_23.out  (12-10T06:27Z)
```
stage=disp start Wed Dec  9 23:15:42 MST 2026 grn058 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:27:45 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_2.out  (12-10T06:04Z)
```
stage=disp start Wed Dec  9 22:37:45 MST 2026 grn062 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:04:10 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_3.out  (12-10T06:05Z)
```
stage=disp start Wed Dec  9 22:38:15 MST 2026 grn033 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:05:28 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_4.out  (12-10T06:04Z)
```
stage=disp start Wed Dec  9 22:48:10 MST 2026 grn056 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:04:47 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_5.out  (12-10T06:06Z)
```
stage=disp start Wed Dec  9 22:48:10 MST 2026 grn056 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:06:25 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_6.out  (12-10T06:06Z)
```
stage=disp start Wed Dec  9 22:48:10 MST 2026 grn056 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:06:13 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_7.out  (12-10T06:05Z)
```
stage=disp start Wed Dec  9 22:48:10 MST 2026 grn056 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:05:49 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_8.out  (12-10T06:06Z)
```
stage=disp start Wed Dec  9 22:50:05 MST 2026 grn054 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:06:51 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_d_2788919_9.out  (12-10T06:05Z)
```
stage=disp start Wed Dec  9 22:50:05 MST 2026 grn054 np=16 sc=4 4 3 cutoff=-4
stage=disp end Wed Dec  9 23:05:59 MST 2026
```

### dft/AlNv2/fp_fp_AlNv2_f_2788920_4294967294.out  (12-10T07:41Z)
```
stage=final start Wed Dec  9 23:32:12 MST 2026 grn033 np=16 sc=4 4 3 cutoff=-4
kappa tensor (W/mK), RTA then converged:
stage=final end Thu Dec 10 00:41:46 MST 2026
```

### dft/AlNv2/matdyn.out  (12-10T05:36Z)
```
```

### dft/AlNv2/ph.out  (12-10T05:36Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/AlNv2/q2r.out  (12-10T05:36Z)
```
```

### dft/AlNv2/reap.out  (12-10T06:32Z)
```
```

### dft/AlNv2/relax.out  (12-09T22:10Z)
```
     Cell gradient error     =      1.3E-01 kbar
     Energy error            =      4.7E-08 Ry
     Gradient error          =      4.0E-07 Ry/Bohr
     Cell gradient error     =      4.5E-04 kbar
     Energy error            =      1.5E-12 Ry
     Gradient error          =      1.7E-07 Ry/Bohr
     Cell gradient error     =      8.4E-04 kbar
     Final scf calculation at the relaxed structure.
```

### dft/AlNv2/scf.out  (12-09T22:10Z)
```
```

### dft/AlNv2/sow.out  (12-10T05:37Z)
```
```

### dft/C/BTE.out  (12-08T23:30Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/C/BTE.out matches
```

### dft/C/fp_fp_C_2747243_4294967294.out  (12-08T19:58Z)
```
stage=prep start Tue Dec  8 12:49:03 MST 2026 grn059 np=16 sc=4 4 4 cutoff=-3
relaxed |a| (A): [2.52295 2.52295 2.52295] volume A^3: 11.3556
harmonic done Tue Dec  8 12:58:07 MST 2026
displacements: 76, array chunks: 8
submitted disp array 2747312;granite and final 2747313;granite
stage=prep end Tue Dec  8 12:58:19 MST 2026
```

### dft/C/fp_fp_C_d_2747312_0.out  (12-08T21:07Z)
```
stage=disp start Tue Dec  8 14:03:11 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 14:07:16 MST 2026
```

### dft/C/fp_fp_C_d_2747312_1.out  (12-08T21:11Z)
```
stage=disp start Tue Dec  8 14:07:38 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 14:11:35 MST 2026
```

### dft/C/fp_fp_C_d_2747312_2.out  (12-08T21:15Z)
```
stage=disp start Tue Dec  8 14:12:00 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 14:15:56 MST 2026
```

### dft/C/fp_fp_C_d_2747312_3.out  (12-08T21:49Z)
```
stage=disp start Tue Dec  8 14:45:39 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 14:49:27 MST 2026
```

### dft/C/fp_fp_C_d_2747312_4.out  (12-08T21:51Z)
```
stage=disp start Tue Dec  8 14:46:39 MST 2026 grn021 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 14:51:37 MST 2026
```

### dft/C/fp_fp_C_d_2747312_5.out  (12-08T21:53Z)
```
stage=disp start Tue Dec  8 14:49:45 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 14:53:05 MST 2026
```

### dft/C/fp_fp_C_d_2747312_6.out  (12-08T23:06Z)
```
stage=disp start Tue Dec  8 16:03:12 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:06:42 MST 2026
```

### dft/C/fp_fp_C_d_2747312_7.out  (12-08T23:24Z)
```
stage=disp start Tue Dec  8 16:20:41 MST 2026 grn059 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:24:32 MST 2026
```

### dft/C/fp_fp_C_f_2747313_4294967294.out  (12-08T23:30Z)
```
stage=final start Tue Dec  8 16:25:07 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Tue Dec  8 16:30:04 MST 2026
```

### dft/C/matdyn.out  (12-08T19:58Z)
```
```

### dft/C/ph.out  (12-08T19:58Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/C/q2r.out  (12-08T19:58Z)
```
```

### dft/C/reap.out  (12-08T23:25Z)
```
```

### dft/C/relax.out  (12-08T19:49Z)
```
     Cell gradient error     =      1.7E+01 kbar
     Energy error            =      1.2E-05 Ry
     Gradient error          =      0.0E+00 Ry/Bohr
     Cell gradient error     =      3.1E-02 kbar
     Energy error            =      3.9E-11 Ry
     Gradient error          =      0.0E+00 Ry/Bohr
     Cell gradient error     =      3.9E-02 kbar
     Final scf calculation at the relaxed structure.
```

### dft/C/scf.out  (12-08T19:49Z)
```
```

### dft/C/sow.out  (12-08T19:58Z)
```
```

### dft/Cv2/BTE.out  (12-09T23:59Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/Cv2/BTE.out matches
```

### dft/Cv2/fp_fp_Cv2_2784670_4294967294.out  (12-09T21:59Z)
```
stage=prep start Wed Dec  9 14:43:15 MST 2026 grn055 np=16 sc=4 4 4 cutoff=-3
relaxed |a| (A): [2.50131 2.50131 2.50131] volume A^3: 11.066
harmonic done Wed Dec  9 14:59:28 MST 2026
displacements: 76, array chunks: 8
submitted disp array 2785297;granite and final 2785298;granite
stage=prep end Wed Dec  9 14:59:46 MST 2026
```

### dft/Cv2/fp_fp_Cv2_d_2785297_0.out  (12-09T23:22Z)
```
stage=disp start Wed Dec  9 16:18:31 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 16:22:28 MST 2026
```

### dft/Cv2/fp_fp_Cv2_d_2785297_1.out  (12-09T23:22Z)
```
stage=disp start Wed Dec  9 16:18:47 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 16:22:53 MST 2026
```

### dft/Cv2/fp_fp_Cv2_d_2785297_2.out  (12-09T23:26Z)
```
stage=disp start Wed Dec  9 16:22:47 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 16:26:35 MST 2026
```

### dft/Cv2/fp_fp_Cv2_d_2785297_3.out  (12-09T23:27Z)
```
stage=disp start Wed Dec  9 16:23:23 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 16:27:20 MST 2026
```

### dft/Cv2/fp_fp_Cv2_d_2785297_4.out  (12-09T23:29Z)
```
stage=disp start Wed Dec  9 16:25:52 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 16:29:08 MST 2026
```

### dft/Cv2/fp_fp_Cv2_d_2785297_5.out  (12-09T23:30Z)
```
stage=disp start Wed Dec  9 16:26:54 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 16:30:13 MST 2026
```

### dft/Cv2/fp_fp_Cv2_d_2785297_6.out  (12-09T23:43Z)
```
stage=disp start Wed Dec  9 16:39:45 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 16:43:15 MST 2026
```

### dft/Cv2/fp_fp_Cv2_d_2785297_7.out  (12-09T23:49Z)
```
stage=disp start Wed Dec  9 16:45:58 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 16:49:47 MST 2026
```

### dft/Cv2/fp_fp_Cv2_f_2785298_4294967294.out  (12-10T00:31Z)
```
stage=final start Wed Dec  9 16:54:30 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Wed Dec  9 17:31:29 MST 2026
```

### dft/Cv2/matdyn.out  (12-09T21:59Z)
```
```

### dft/Cv2/ph.out  (12-09T21:59Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/Cv2/q2r.out  (12-09T21:59Z)
```
```

### dft/Cv2/reap.out  (12-09T23:54Z)
```
```

### dft/Cv2/relax.out  (12-09T21:43Z)
```
     Gradient error          =      8.2E-33 Ry/Bohr
     Cell gradient error     =      1.6E-01 kbar
     Energy error            =      1.2E-09 Ry
     Gradient error          =      3.3E-32 Ry/Bohr
     Cell gradient error     =      2.2E-01 kbar
     Energy error            =      1.2E-09 Ry
     Gradient error          =      0.0E+00 Ry/Bohr
     Cell gradient error     =      2.2E-01 kbar
```

### dft/Cv2/scf.out  (12-09T21:43Z)
```
```

### dft/Cv2/sow.out  (12-09T21:59Z)
```
```

### dft/GaAs/BTE.out  (12-09T21:39Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/GaAs/BTE.out matches
```

### dft/GaAs/fp_fp_GaAs_2747240_4294967294.out  (12-08T21:06Z)
```
stage=prep start Tue Dec  8 12:49:01 MST 2026 grn057 np=16 sc=4 4 4 cutoff=-3
relaxed |a| (A): [4.04627 4.04627 4.04627] volume A^3: 46.8434
harmonic done Tue Dec  8 14:06:34 MST 2026
displacements: 144, array chunks: 8
submitted disp array 2747855;granite and final 2747856;granite
stage=prep end Tue Dec  8 14:06:53 MST 2026
```

### dft/GaAs/fp_fp_GaAs_d_2747855_0.out  (12-08T23:47Z)
```
stage=disp start Tue Dec  8 15:28:33 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:47:34 MST 2026
```

### dft/GaAs/fp_fp_GaAs_d_2747855_1.out  (12-09T00:53Z)
```
stage=disp start Tue Dec  8 15:40:44 MST 2026 grn034 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 17:53:45 MST 2026
```

### dft/GaAs/fp_fp_GaAs_d_2747855_2.out  (12-09T00:40Z)
```
stage=disp start Tue Dec  8 16:07:47 MST 2026 grn059 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 17:40:55 MST 2026
```

### dft/GaAs/fp_fp_GaAs_d_2747855_3.out  (12-09T02:06Z)
```
stage=disp start Tue Dec  8 18:28:12 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 19:06:33 MST 2026
```

### dft/GaAs/fp_fp_GaAs_d_2747855_4.out  (12-09T01:10Z)
```
stage=disp start Tue Dec  8 16:53:14 MST 2026 grn054 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 18:10:46 MST 2026
```

### dft/GaAs/fp_fp_GaAs_d_2747855_5.out  (12-09T03:06Z)
```
stage=disp start Tue Dec  8 17:22:13 MST 2026 grn063 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 20:06:33 MST 2026
```

### dft/GaAs/fp_fp_GaAs_d_2747855_6.out  (12-09T03:15Z)
```
stage=disp start Tue Dec  8 17:33:08 MST 2026 grn063 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 20:15:36 MST 2026
```

### dft/GaAs/fp_fp_GaAs_d_2747855_7.out  (12-09T02:06Z)
```
stage=disp start Tue Dec  8 17:41:16 MST 2026 grn059 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 19:06:47 MST 2026
```

### dft/GaAs/fp_fp_GaAs_f_2747856_4294967294.out  (12-09T03:17Z)
```
stage=final start Tue Dec  8 20:15:50 MST 2026 grn063 np=16 sc=4 4 4 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Tue Dec  8 20:17:32 MST 2026
```

### dft/GaAs/fp_fpq_GaAs_2784421_4294967294.out  (12-09T21:39Z)
```
stage=final start Wed Dec  9 14:36:52 MST 2026 grn057 np=16 sc=4 4 4 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Wed Dec  9 14:39:21 MST 2026
```

### dft/GaAs/matdyn.out  (12-08T21:06Z)
```
```

### dft/GaAs/ph.out  (12-08T21:06Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/GaAs/q2r.out  (12-08T21:06Z)
```
```

### dft/GaAs/reap.out  (12-09T03:15Z)
```
```

### dft/GaAs/relax.out  (12-08T19:49Z)
```
     Cell gradient error     =      1.5E+00 kbar
     Energy error            =      3.7E-06 Ry
     Gradient error          =      0.0E+00 Ry/Bohr
     Cell gradient error     =      2.6E-02 kbar
     Energy error            =      6.1E-10 Ry
     Gradient error          =      1.6E-31 Ry/Bohr
     Cell gradient error     =      1.8E-02 kbar
     Final scf calculation at the relaxed structure.
```

### dft/GaAs/scf.out  (12-08T19:49Z)
```
```

### dft/GaAs/sow.out  (12-08T21:06Z)
```
```

### dft/GaAsv2/BTE.out  (12-10T13:10Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/GaAsv2/BTE.out matches
```

### dft/GaAsv2/fp_fp_GaAsv2_2784671_4294967294.out  (12-10T07:14Z)
```
stage=prep start Wed Dec  9 17:42:05 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-4
relaxed |a| (A): [3.96053 3.96053 3.96053] volume A^3: 43.9283
harmonic done Thu Dec 10 00:13:46 MST 2026
displacements: 164, array chunks: 16
submitted disp array 2789407;granite and final 2789408;granite
stage=prep end Thu Dec 10 00:14:06 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_0.out  (12-10T09:28Z)
```
stage=disp start Thu Dec 10 00:14:33 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 02:28:00 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_10.out  (12-10T11:04Z)
```
stage=disp start Thu Dec 10 01:04:53 MST 2026 grn034 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 04:04:16 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_11.out  (12-10T11:45Z)
```
stage=disp start Thu Dec 10 01:44:34 MST 2026 grn039 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 04:45:58 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_12.out  (12-10T11:45Z)
```
stage=disp start Thu Dec 10 01:44:34 MST 2026 grn039 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 04:45:45 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_13.out  (12-10T11:47Z)
```
stage=disp start Thu Dec 10 01:44:34 MST 2026 grn039 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 04:47:11 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_14.out  (12-10T11:45Z)
```
stage=disp start Thu Dec 10 01:44:34 MST 2026 grn039 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 04:45:24 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_15.out  (12-10T10:15Z)
```
stage=disp start Thu Dec 10 01:50:59 MST 2026 grn055 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 03:15:30 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_1.out  (12-10T10:04Z)
```
stage=disp start Thu Dec 10 00:14:44 MST 2026 grn033 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 03:04:05 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_2.out  (12-10T10:07Z)
```
stage=disp start Thu Dec 10 00:15:09 MST 2026 grn062 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 03:07:43 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_3.out  (12-10T08:50Z)
```
stage=disp start Thu Dec 10 00:15:24 MST 2026 grn055 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 01:50:40 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_4.out  (12-10T13:04Z)
```
stage=disp start Thu Dec 10 00:15:31 MST 2026 grn021 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 06:04:00 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_5.out  (12-10T10:18Z)
```
stage=disp start Thu Dec 10 00:42:01 MST 2026 grn033 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 03:18:45 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_6.out  (12-10T09:16Z)
```
stage=disp start Thu Dec 10 00:47:19 MST 2026 grn057 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 02:16:28 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_7.out  (12-10T09:16Z)
```
stage=disp start Thu Dec 10 00:50:02 MST 2026 grn057 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 02:16:45 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_8.out  (12-10T10:55Z)
```
stage=disp start Thu Dec 10 01:04:53 MST 2026 grn034 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 03:55:57 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_d_2789407_9.out  (12-10T11:00Z)
```
stage=disp start Thu Dec 10 01:04:53 MST 2026 grn034 np=16 sc=4 4 4 cutoff=-4
stage=disp end Thu Dec 10 04:00:13 MST 2026
```

### dft/GaAsv2/fp_fp_GaAsv2_f_2789408_4294967294.out  (12-10T13:28Z)
```
stage=final start Thu Dec 10 06:04:14 MST 2026 grn021 np=16 sc=4 4 4 cutoff=-4
kappa tensor (W/mK), RTA then converged:
stage=final end Thu Dec 10 06:28:01 MST 2026
```

### dft/GaAsv2/matdyn.out  (12-10T07:13Z)
```
```

### dft/GaAsv2/ph.out  (12-10T07:13Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/GaAsv2/q2r.out  (12-10T07:13Z)
```
```

### dft/GaAsv2/reap.out  (12-10T13:04Z)
```
```

### dft/GaAsv2/relax.out  (12-09T21:45Z)
```
     Cell gradient error     =      5.4E-01 kbar
     Energy error            =      4.0E-07 Ry
     Gradient error          =      1.1E-30 Ry/Bohr
     Cell gradient error     =      6.4E-03 kbar
     Energy error            =      5.4E-11 Ry
     Gradient error          =      7.9E-31 Ry/Bohr
     Cell gradient error     =      4.1E-03 kbar
     Final scf calculation at the relaxed structure.
```

### dft/GaAsv2/scf.out  (12-09T21:45Z)
```
```

### dft/GaAsv2/sow.out  (12-10T07:14Z)
```
```

### dft/GaN/BTE.out  (12-09T21:40Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/GaN/BTE.out matches
```

### dft/GaN/fp_fp_GaN_2747244_4294967294.out  (12-08T22:53Z)
```
stage=prep start Tue Dec  8 12:58:39 MST 2026 grn059 np=16 sc=3 3 3 cutoff=-3
relaxed |a| (A): [3.21623 3.21623 5.23921] volume A^3: 46.9344
harmonic done Tue Dec  8 15:52:55 MST 2026
displacements: 92, array chunks: 12
submitted disp array 2748860;granite and final 2748861;granite
stage=prep end Tue Dec  8 15:53:01 MST 2026
```

### dft/GaN/fp_fp_GaN_d_2748860_0.out  (12-08T23:39Z)
```
stage=disp start Tue Dec  8 16:27:24 MST 2026 grn059 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 16:39:36 MST 2026
```

### dft/GaN/fp_fp_GaN_d_2748860_10.out  (12-09T01:18Z)
```
stage=disp start Tue Dec  8 18:03:23 MST 2026 grn034 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 18:18:18 MST 2026
```

### dft/GaN/fp_fp_GaN_d_2748860_11.out  (12-09T01:13Z)
```
stage=disp start Tue Dec  8 18:04:21 MST 2026 grn052 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 18:13:55 MST 2026
```

### dft/GaN/fp_fp_GaN_d_2748860_1.out  (12-09T00:13Z)
```
stage=disp start Tue Dec  8 17:02:11 MST 2026 grn052 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 17:13:04 MST 2026
```

### dft/GaN/fp_fp_GaN_d_2748860_2.out  (12-09T00:42Z)
```
stage=disp start Tue Dec  8 17:22:13 MST 2026 grn063 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 17:42:58 MST 2026
```

### dft/GaN/fp_fp_GaN_d_2748860_3.out  (12-09T00:44Z)
```
stage=disp start Tue Dec  8 17:33:12 MST 2026 grn058 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 17:44:24 MST 2026
```

### dft/GaN/fp_fp_GaN_d_2748860_4.out  (12-09T00:55Z)
```
stage=disp start Tue Dec  8 17:44:40 MST 2026 grn058 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 17:55:47 MST 2026
```

### dft/GaN/fp_fp_GaN_d_2748860_5.out  (12-09T01:03Z)
```
stage=disp start Tue Dec  8 17:45:57 MST 2026 grn021 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 18:03:24 MST 2026
```

### dft/GaN/fp_fp_GaN_d_2748860_6.out  (12-09T00:57Z)
```
stage=disp start Tue Dec  8 17:47:06 MST 2026 grn060 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 17:57:39 MST 2026
```

### dft/GaN/fp_fp_GaN_d_2748860_7.out  (12-09T01:15Z)
```
stage=disp start Tue Dec  8 17:54:12 MST 2026 grn063 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 18:15:25 MST 2026
```

### dft/GaN/fp_fp_GaN_d_2748860_8.out  (12-09T01:07Z)
```
stage=disp start Tue Dec  8 17:57:55 MST 2026 grn060 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 18:07:15 MST 2026
```

### dft/GaN/fp_fp_GaN_d_2748860_9.out  (12-09T01:11Z)
```
stage=disp start Tue Dec  8 18:02:01 MST 2026 grn058 np=16 sc=3 3 3 cutoff=-3
stage=disp end Tue Dec  8 18:11:34 MST 2026
```

### dft/GaN/fp_fp_GaN_f_2748861_4294967294.out  (12-09T01:21Z)
```
stage=final start Tue Dec  8 18:18:32 MST 2026 grn034 np=16 sc=3 3 3 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Tue Dec  8 18:21:36 MST 2026
```

### dft/GaN/fp_fpq_GaN_2784424_4294967294.out  (12-09T21:40Z)
```
stage=final start Wed Dec  9 14:36:59 MST 2026 grn055 np=16 sc=3 3 3 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Wed Dec  9 14:40:01 MST 2026
```

### dft/GaN/matdyn.out  (12-08T22:52Z)
```
```

### dft/GaN/ph.out  (12-08T22:52Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/GaN/q2r.out  (12-08T22:52Z)
```
```

### dft/GaN/reap.out  (12-09T01:18Z)
```
```

### dft/GaN/relax.out  (12-08T19:59Z)
```
     Cell gradient error     =      1.3E-01 kbar
     Energy error            =      7.1E-09 Ry
     Gradient error          =      1.1E-05 Ry/Bohr
     Cell gradient error     =      1.3E-02 kbar
     Energy error            =      3.8E-10 Ry
     Gradient error          =      4.8E-06 Ry/Bohr
     Cell gradient error     =      2.8E-03 kbar
     Final scf calculation at the relaxed structure.
```

### dft/GaN/scf.out  (12-08T19:59Z)
```
```

### dft/GaN/sow.out  (12-08T22:53Z)
```
```

### dft/GaNv2/fp_fp_GaNv2_2784675_4294967294.out  (12-10T22:04Z)
```
stage=prep start Wed Dec  9 15:03:56 MST 2026 grn034 np=16 sc=4 4 3 cutoff=-4
relaxed |a| (A): [3.21927 3.21927 5.2442 ] volume A^3: 47.0678
slurmstepd: error: *** JOB 2784675 ON grn034 CANCELLED AT 2026-12-10T15:04:03 DUE TO TIME LIMIT ***
```

### dft/GaNv2/ph.out  (12-10T22:03Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/GaNv2/relax.out  (12-09T22:05Z)
```
     Gradient error          =      2.8E-05 Ry/Bohr
     Cell gradient error     =      1.6E-01 kbar
     Energy error            =      1.1E-08 Ry
     Gradient error          =      1.2E-05 Ry/Bohr
     Cell gradient error     =      1.5E-02 kbar
     Energy error            =      5.9E-10 Ry
     Gradient error          =      6.7E-06 Ry/Bohr
     Cell gradient error     =      6.2E-03 kbar
```

### dft/GaNv2/scf.out  (12-09T22:05Z)
```
```

### dft/Ge/BTE.out  (12-09T03:09Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/Ge/BTE.out matches
```

### dft/Ge/fp_fp_Ge_2747239_4294967294.out  (12-08T20:52Z)
```
stage=prep start Tue Dec  8 12:48:58 MST 2026 grn055 np=16 sc=4 4 4 cutoff=-3
relaxed |a| (A): [4.07308 4.07308 4.07308] volume A^3: 47.781
harmonic done Tue Dec  8 13:52:29 MST 2026
displacements: 76, array chunks: 8
submitted disp array 2747716;granite and final 2747717;granite
stage=prep end Tue Dec  8 13:52:39 MST 2026
```

### dft/Ge/fp_fp_Ge_d_2747716_0.out  (12-08T23:11Z)
```
stage=disp start Tue Dec  8 14:44:49 MST 2026 grn054 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:11:18 MST 2026
```

### dft/Ge/fp_fp_Ge_d_2747716_1.out  (12-08T23:24Z)
```
stage=disp start Tue Dec  8 14:57:33 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:24:32 MST 2026
```

### dft/Ge/fp_fp_Ge_d_2747716_2.out  (12-09T00:32Z)
```
stage=disp start Tue Dec  8 16:02:49 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 17:32:49 MST 2026
```

### dft/Ge/fp_fp_Ge_d_2747716_3.out  (12-09T00:46Z)
```
stage=disp start Tue Dec  8 16:21:03 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 17:46:50 MST 2026
```

### dft/Ge/fp_fp_Ge_d_2747716_4.out  (12-09T00:58Z)
```
stage=disp start Tue Dec  8 16:38:20 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 17:58:00 MST 2026
```

### dft/Ge/fp_fp_Ge_d_2747716_5.out  (12-09T01:22Z)
```
stage=disp start Tue Dec  8 16:56:01 MST 2026 grn059 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 18:22:40 MST 2026
```

### dft/Ge/fp_fp_Ge_d_2747716_6.out  (12-09T03:07Z)
```
stage=disp start Tue Dec  8 17:22:13 MST 2026 grn063 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 20:07:10 MST 2026
```

### dft/Ge/fp_fp_Ge_d_2747716_7.out  (12-09T01:47Z)
```
stage=disp start Tue Dec  8 17:25:36 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 18:47:01 MST 2026
```

### dft/Ge/fp_fp_Ge_f_2747717_4294967294.out  (12-09T03:09Z)
```
stage=final start Tue Dec  8 20:07:25 MST 2026 grn063 np=16 sc=4 4 4 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Tue Dec  8 20:09:09 MST 2026
```

### dft/Ge/matdyn.out  (12-08T20:52Z)
```
```

### dft/Ge/ph.out  (12-08T20:52Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/Ge/q2r.out  (12-08T20:52Z)
```
```

### dft/Ge/reap.out  (12-09T03:07Z)
```
```

### dft/Ge/relax.out  (12-08T19:49Z)
```
     Gradient error          =      0.0E+00 Ry/Bohr
     Cell gradient error     =      2.0E+00 kbar
     Energy error            =      9.2E-05 Ry
     Gradient error          =      0.0E+00 Ry/Bohr
     Cell gradient error     =      2.0E+00 kbar
     Energy error            =      9.2E-05 Ry
     Gradient error          =      0.0E+00 Ry/Bohr
     Cell gradient error     =      2.0E+00 kbar
```

### dft/Ge/scf.out  (12-08T19:49Z)
```
```

### dft/Ge/sow.out  (12-08T20:52Z)
```
```

### dft/Gev2/BTE.out  (12-10T03:56Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/Gev2/BTE.out matches
```

### dft/Gev2/fp_fp_Gev2_2784668_4294967294.out  (12-10T00:57Z)
```
stage=prep start Wed Dec  9 14:43:15 MST 2026 grn057 np=16 sc=4 4 4 cutoff=-3
relaxed |a| (A): [3.97362 3.97362 3.97362] volume A^3: 44.3655
harmonic done Wed Dec  9 17:57:09 MST 2026
displacements: 76, array chunks: 12
submitted disp array 2787018;granite and final 2787019;granite
stage=prep end Wed Dec  9 17:57:21 MST 2026
```

### dft/Gev2/fp_fp_Gev2_d_2787018_0.out  (12-10T02:13Z)
```
stage=disp start Wed Dec  9 17:57:44 MST 2026 grn057 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 19:13:13 MST 2026
```

### dft/Gev2/fp_fp_Gev2_d_2787018_10.out  (12-10T03:27Z)
```
stage=disp start Wed Dec  9 19:24:19 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 20:27:46 MST 2026
```

### dft/Gev2/fp_fp_Gev2_d_2787018_11.out  (12-10T03:53Z)
```
stage=disp start Wed Dec  9 19:51:00 MST 2026 grn055 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 20:53:57 MST 2026
```

### dft/Gev2/fp_fp_Gev2_d_2787018_1.out  (12-10T02:11Z)
```
stage=disp start Wed Dec  9 17:57:56 MST 2026 grn057 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 19:11:35 MST 2026
```

### dft/Gev2/fp_fp_Gev2_d_2787018_2.out  (12-10T03:40Z)
```
stage=disp start Wed Dec  9 18:14:57 MST 2026 grn033 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 20:40:08 MST 2026
```

### dft/Gev2/fp_fp_Gev2_d_2787018_3.out  (12-10T03:42Z)
```
stage=disp start Wed Dec  9 18:14:57 MST 2026 grn033 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 20:42:30 MST 2026
```

### dft/Gev2/fp_fp_Gev2_d_2787018_4.out  (12-10T02:23Z)
```
stage=disp start Wed Dec  9 18:18:06 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 19:23:32 MST 2026
```

### dft/Gev2/fp_fp_Gev2_d_2787018_5.out  (12-10T03:17Z)
```
stage=disp start Wed Dec  9 18:19:21 MST 2026 grn063 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 20:17:40 MST 2026
```

### dft/Gev2/fp_fp_Gev2_d_2787018_6.out  (12-10T03:22Z)
```
stage=disp start Wed Dec  9 18:40:33 MST 2026 grn062 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 20:22:18 MST 2026
```

### dft/Gev2/fp_fp_Gev2_d_2787018_7.out  (12-10T02:50Z)
```
stage=disp start Wed Dec  9 18:44:54 MST 2026 grn055 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 19:50:20 MST 2026
```

### dft/Gev2/fp_fp_Gev2_d_2787018_8.out  (12-10T03:17Z)
```
stage=disp start Wed Dec  9 19:12:17 MST 2026 grn057 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 20:17:49 MST 2026
```

### dft/Gev2/fp_fp_Gev2_d_2787018_9.out  (12-10T03:19Z)
```
stage=disp start Wed Dec  9 19:14:49 MST 2026 grn057 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 20:19:05 MST 2026
```

### dft/Gev2/fp_fp_Gev2_f_2787019_4294967294.out  (12-10T04:09Z)
```
stage=final start Wed Dec  9 20:54:29 MST 2026 grn055 np=16 sc=4 4 4 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Wed Dec  9 21:09:47 MST 2026
```

### dft/Gev2/matdyn.out  (12-10T00:57Z)
```
```

### dft/Gev2/ph.out  (12-10T00:57Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/Gev2/q2r.out  (12-10T00:57Z)
```
```

### dft/Gev2/reap.out  (12-10T03:54Z)
```
```

### dft/Gev2/relax.out  (12-09T21:43Z)
```
     Cell gradient error     =      9.8E-01 kbar
     Energy error            =      1.4E-06 Ry
     Gradient error          =      6.6E-31 Ry/Bohr
     Cell gradient error     =      1.5E-02 kbar
     Energy error            =      2.2E-10 Ry
     Gradient error          =      2.6E-31 Ry/Bohr
     Cell gradient error     =      1.0E-02 kbar
     Final scf calculation at the relaxed structure.
```

### dft/Gev2/scf.out  (12-09T21:43Z)
```
```

### dft/Gev2/sow.out  (12-10T00:57Z)
```
```

### dft/InP/BTE.out  (12-09T21:38Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/InP/BTE.out matches
```

### dft/InP/fp_fp_InP_2747241_4294967294.out  (12-08T21:02Z)
```
stage=prep start Tue Dec  8 12:48:59 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
relaxed |a| (A): [4.21575 4.21575 4.21575] volume A^3: 52.9799
harmonic done Tue Dec  8 14:02:36 MST 2026
displacements: 144, array chunks: 8
submitted disp array 2747838;granite and final 2747839;granite
stage=prep end Tue Dec  8 14:02:47 MST 2026
```

### dft/InP/fp_fp_InP_d_2747838_0.out  (12-09T00:09Z)
```
stage=disp start Tue Dec  8 15:04:08 MST 2026 grn021 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 17:09:31 MST 2026
```

### dft/InP/fp_fp_InP_d_2747838_1.out  (12-08T23:20Z)
```
stage=disp start Tue Dec  8 15:07:21 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:20:47 MST 2026
```

### dft/InP/fp_fp_InP_d_2747838_2.out  (12-09T00:25Z)
```
stage=disp start Tue Dec  8 16:07:00 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 17:25:17 MST 2026
```

### dft/InP/fp_fp_InP_d_2747838_3.out  (12-09T00:52Z)
```
stage=disp start Tue Dec  8 16:24:55 MST 2026 grn059 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 17:52:09 MST 2026
```

### dft/InP/fp_fp_InP_d_2747838_4.out  (12-09T02:05Z)
```
stage=disp start Tue Dec  8 18:28:12 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 19:05:31 MST 2026
```

### dft/InP/fp_fp_InP_d_2747838_5.out  (12-09T01:20Z)
```
stage=disp start Tue Dec  8 16:59:52 MST 2026 grn054 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 18:20:21 MST 2026
```

### dft/InP/fp_fp_InP_d_2747838_6.out  (12-09T01:44Z)
```
stage=disp start Tue Dec  8 17:30:11 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 18:44:46 MST 2026
```

### dft/InP/fp_fp_InP_d_2747838_7.out  (12-09T02:30Z)
```
stage=disp start Tue Dec  8 17:31:57 MST 2026 grn021 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 19:30:10 MST 2026
```

### dft/InP/fp_fp_InP_f_2747839_4294967294.out  (12-09T02:31Z)
```
stage=final start Tue Dec  8 19:30:27 MST 2026 grn021 np=16 sc=4 4 4 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Tue Dec  8 19:31:55 MST 2026
```

### dft/InP/fp_fpq_InP_2784422_4294967294.out  (12-09T21:38Z)
```
stage=final start Wed Dec  9 14:36:44 MST 2026 grn034 np=16 sc=4 4 4 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Wed Dec  9 14:38:17 MST 2026
```

### dft/InP/matdyn.out  (12-08T21:02Z)
```
```

### dft/InP/ph.out  (12-08T21:02Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/InP/q2r.out  (12-08T21:02Z)
```
```

### dft/InP/reap.out  (12-09T02:30Z)
```
```

### dft/InP/relax.out  (12-08T19:49Z)
```
     Cell gradient error     =      8.3E+00 kbar
     Energy error            =      1.3E-04 Ry
     Gradient error          =      0.0E+00 Ry/Bohr
     Cell gradient error     =      4.3E-01 kbar
     Energy error            =      3.7E-07 Ry
     Gradient error          =      1.6E-32 Ry/Bohr
     Cell gradient error     =      9.8E-03 kbar
     Final scf calculation at the relaxed structure.
```

### dft/InP/scf.out  (12-08T19:49Z)
```
```

### dft/InP/sow.out  (12-08T21:02Z)
```
```

### dft/InPv2/BTE.out  (12-10T05:28Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/InPv2/BTE.out matches
```

### dft/InPv2/fp_fp_InPv2_2784672_4294967294.out  (12-10T01:44Z)
```
stage=prep start Wed Dec  9 15:02:45 MST 2026 grn055 np=16 sc=4 4 4 cutoff=-4
relaxed |a| (A): [4.11732 4.11732 4.11732] volume A^3: 49.3547
harmonic done Wed Dec  9 18:43:58 MST 2026
displacements: 164, array chunks: 16
submitted disp array 2787270;granite and final 2787271;granite
stage=prep end Wed Dec  9 18:44:16 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_0.out  (12-10T04:15Z)
```
stage=disp start Wed Dec  9 19:54:13 MST 2026 grn053 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 21:15:56 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_10.out  (12-10T04:20Z)
```
stage=disp start Wed Dec  9 20:18:29 MST 2026 grn057 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 21:20:14 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_11.out  (12-10T04:30Z)
```
stage=disp start Wed Dec  9 20:19:41 MST 2026 grn053 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 21:30:40 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_12.out  (12-10T04:22Z)
```
stage=disp start Wed Dec  9 20:19:48 MST 2026 grn057 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 21:22:37 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_13.out  (12-10T04:33Z)
```
stage=disp start Wed Dec  9 20:20:30 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 21:33:11 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_14.out  (12-10T04:34Z)
```
stage=disp start Wed Dec  9 20:20:30 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 21:34:34 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_15.out  (12-10T04:33Z)
```
stage=disp start Wed Dec  9 20:20:30 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 21:33:22 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_1.out  (12-10T04:53Z)
```
stage=disp start Wed Dec  9 21:46:10 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 21:53:20 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_2.out  (12-10T04:47Z)
```
stage=disp start Wed Dec  9 20:27:35 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 21:47:36 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_3.out  (12-10T05:25Z)
```
stage=disp start Wed Dec  9 20:28:07 MST 2026 grn062 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 22:25:40 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_4.out  (12-10T04:52Z)
```
stage=disp start Wed Dec  9 20:34:13 MST 2026 grn021 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 21:52:00 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_5.out  (12-10T05:25Z)
```
stage=disp start Wed Dec  9 20:40:24 MST 2026 grn033 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 22:25:15 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_6.out  (12-10T05:26Z)
```
stage=disp start Wed Dec  9 20:42:47 MST 2026 grn033 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 22:26:43 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_7.out  (12-10T04:59Z)
```
stage=disp start Wed Dec  9 21:15:25 MST 2026 grn055 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 21:59:56 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_8.out  (12-10T04:45Z)
```
stage=disp start Wed Dec  9 20:18:24 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 21:45:09 MST 2026
```

### dft/InPv2/fp_fp_InPv2_d_2787270_9.out  (12-10T04:43Z)
```
stage=disp start Wed Dec  9 20:18:24 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 21:43:51 MST 2026
```

### dft/InPv2/fp_fp_InPv2_f_2787271_4294967294.out  (12-10T05:38Z)
```
stage=final start Wed Dec  9 22:26:59 MST 2026 grn033 np=16 sc=4 4 4 cutoff=-4
kappa tensor (W/mK), RTA then converged:
stage=final end Wed Dec  9 22:38:02 MST 2026
```

### dft/InPv2/matdyn.out  (12-10T01:43Z)
```
```

### dft/InPv2/ph.out  (12-10T01:43Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/InPv2/q2r.out  (12-10T01:43Z)
```
```

### dft/InPv2/reap.out  (12-10T05:27Z)
```
```

### dft/InPv2/relax.out  (12-09T22:03Z)
```
     Cell gradient error     =      3.2E-01 kbar
     Energy error            =      1.7E-07 Ry
     Gradient error          =      1.3E-31 Ry/Bohr
     Cell gradient error     =      1.6E-03 kbar
     Energy error            =      6.8E-12 Ry
     Gradient error          =      9.9E-32 Ry/Bohr
     Cell gradient error     =      1.0E-03 kbar
     Final scf calculation at the relaxed structure.
```

### dft/InPv2/scf.out  (12-09T22:03Z)
```
```

### dft/InPv2/sow.out  (12-10T01:44Z)
```
```

### dft/Si/BTE.out  (12-09T00:23Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/Si/BTE.out matches
```

### dft/SiC/BTE.out  (12-09T21:39Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/SiC/BTE.out matches
```

### dft/SiC/fp_fpq_SiC_2784423_4294967294.out  (12-09T21:39Z)
```
stage=final start Wed Dec  9 14:37:03 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Wed Dec  9 14:39:36 MST 2026
```

### dft/SiC/fp_fp_SiC_2747242_4294967294.out  (12-08T20:02Z)
```
stage=prep start Tue Dec  8 12:48:58 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-3
relaxed |a| (A): [3.09807 3.09807 3.09807] volume A^3: 21.0261
harmonic done Tue Dec  8 13:02:47 MST 2026
displacements: 144, array chunks: 8
submitted disp array 2747370;granite and final 2747371;granite
stage=prep end Tue Dec  8 13:02:56 MST 2026
```

### dft/SiC/fp_fp_SiC_d_2747370_0.out  (12-08T21:57Z)
```
stage=disp start Tue Dec  8 14:43:05 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 14:57:07 MST 2026
```

### dft/SiC/fp_fp_SiC_d_2747370_1.out  (12-08T22:07Z)
```
stage=disp start Tue Dec  8 14:53:23 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 15:07:05 MST 2026
```

### dft/SiC/fp_fp_SiC_d_2747370_2.out  (12-08T23:07Z)
```
stage=disp start Tue Dec  8 15:53:18 MST 2026 grn059 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:07:23 MST 2026
```

### dft/SiC/fp_fp_SiC_d_2747370_3.out  (12-08T23:27Z)
```
stage=disp start Tue Dec  8 16:11:29 MST 2026 grn059 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:27:04 MST 2026
```

### dft/SiC/fp_fp_SiC_d_2747370_4.out  (12-08T23:25Z)
```
stage=disp start Tue Dec  8 16:11:35 MST 2026 grn054 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:25:10 MST 2026
```

### dft/SiC/fp_fp_SiC_d_2747370_5.out  (12-08T23:45Z)
```
stage=disp start Tue Dec  8 16:31:57 MST 2026 grn054 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:45:31 MST 2026
```

### dft/SiC/fp_fp_SiC_d_2747370_6.out  (12-09T00:01Z)
```
stage=disp start Tue Dec  8 16:47:56 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 17:01:50 MST 2026
```

### dft/SiC/fp_fp_SiC_d_2747370_7.out  (12-09T00:27Z)
```
stage=disp start Tue Dec  8 17:13:25 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 17:27:31 MST 2026
```

### dft/SiC/fp_fp_SiC_f_2747371_4294967294.out  (12-09T00:29Z)
```
stage=final start Tue Dec  8 17:27:50 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Tue Dec  8 17:29:48 MST 2026
```

### dft/SiC/matdyn.out  (12-08T20:02Z)
```
```

### dft/SiC/ph.out  (12-08T20:02Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/SiC/q2r.out  (12-08T20:02Z)
```
```

### dft/SiC/reap.out  (12-09T00:27Z)
```
```

### dft/SiC/relax.out  (12-08T19:49Z)
```
     Cell gradient error     =      7.3E+00 kbar
     Energy error            =      1.2E-05 Ry
     Gradient error          =      2.3E-32 Ry/Bohr
     Cell gradient error     =      6.2E-01 kbar
     Energy error            =      8.7E-08 Ry
     Gradient error          =      6.6E-32 Ry/Bohr
     Cell gradient error     =      3.0E-03 kbar
     Final scf calculation at the relaxed structure.
```

### dft/SiC/scf.out  (12-08T19:49Z)
```
```

### dft/SiC/sow.out  (12-08T20:02Z)
```
```

### dft/SiCv2/BTE.out  (12-10T03:38Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/SiCv2/BTE.out matches
```

### dft/SiCv2/fp_fp_SiCv2_2784673_4294967294.out  (12-10T01:19Z)
```
stage=prep start Wed Dec  9 17:41:54 MST 2026 grn063 np=16 sc=4 4 4 cutoff=-4
relaxed |a| (A): [3.05865 3.05865 3.05865] volume A^3: 20.2336
harmonic done Wed Dec  9 18:19:03 MST 2026
displacements: 164, array chunks: 16
submitted disp array 2787174;granite and final 2787175;granite
stage=prep end Wed Dec  9 18:19:09 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_0.out  (12-10T03:04Z)
```
stage=disp start Wed Dec  9 19:52:05 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:04:45 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_10.out  (12-10T03:20Z)
```
stage=disp start Wed Dec  9 20:08:32 MST 2026 grn054 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:20:03 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_11.out  (12-10T03:24Z)
```
stage=disp start Wed Dec  9 20:12:49 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:24:31 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_12.out  (12-10T03:24Z)
```
stage=disp start Wed Dec  9 20:12:49 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:24:42 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_13.out  (12-10T03:32Z)
```
stage=disp start Wed Dec  9 20:16:33 MST 2026 grn021 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:32:12 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_14.out  (12-10T03:30Z)
```
stage=disp start Wed Dec  9 20:18:24 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:30:48 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_15.out  (12-10T03:30Z)
```
stage=disp start Wed Dec  9 20:18:24 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:30:48 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_1.out  (12-10T03:05Z)
```
stage=disp start Wed Dec  9 19:52:22 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:05:10 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_2.out  (12-10T03:07Z)
```
stage=disp start Wed Dec  9 19:54:13 MST 2026 grn053 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:07:04 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_3.out  (12-10T03:07Z)
```
stage=disp start Wed Dec  9 19:55:36 MST 2026 grn054 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:07:56 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_4.out  (12-10T03:11Z)
```
stage=disp start Wed Dec  9 19:59:13 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:11:22 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_5.out  (12-10T03:11Z)
```
stage=disp start Wed Dec  9 19:59:13 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:11:35 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_6.out  (12-10T03:11Z)
```
stage=disp start Wed Dec  9 19:59:13 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:11:35 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_7.out  (12-10T03:11Z)
```
stage=disp start Wed Dec  9 19:59:13 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:11:22 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_8.out  (12-10T03:35Z)
```
stage=disp start Wed Dec  9 20:33:56 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:35:14 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_d_2787174_9.out  (12-10T03:19Z)
```
stage=disp start Wed Dec  9 20:07:30 MST 2026 grn053 np=16 sc=4 4 4 cutoff=-4
stage=disp end Wed Dec  9 20:19:03 MST 2026
```

### dft/SiCv2/fp_fp_SiCv2_f_2787175_4294967294.out  (12-10T03:53Z)
```
stage=final start Wed Dec  9 20:35:39 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-4
kappa tensor (W/mK), RTA then converged:
stage=final end Wed Dec  9 20:53:50 MST 2026
```

### dft/SiCv2/matdyn.out  (12-10T01:19Z)
```
```

### dft/SiCv2/ph.out  (12-10T01:19Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/SiCv2/q2r.out  (12-10T01:19Z)
```
```

### dft/SiCv2/reap.out  (12-10T03:35Z)
```
```

### dft/SiCv2/relax.out  (12-09T22:03Z)
```
     Cell gradient error     =      3.2E+00 kbar
     Energy error            =      2.0E-06 Ry
     Gradient error          =      4.1E-33 Ry/Bohr
     Cell gradient error     =      4.2E-02 kbar
     Energy error            =      3.5E-10 Ry
     Gradient error          =      0.0E+00 Ry/Bohr
     Cell gradient error     =      6.9E-03 kbar
     Final scf calculation at the relaxed structure.
```

### dft/SiCv2/scf.out  (12-09T22:03Z)
```
```

### dft/SiCv2/sow.out  (12-10T01:19Z)
```
```

### dft/Si/fp_fp_Si_2747238_4294967294.out  (12-08T20:01Z)
```
stage=prep start Tue Dec  8 12:49:00 MST 2026 grn034 np=16 sc=4 4 4 cutoff=-3
relaxed |a| (A): [3.873 3.873 3.873] volume A^3: 41.0796
harmonic done Tue Dec  8 13:01:34 MST 2026
displacements: 76, array chunks: 8
submitted disp array 2747348;granite and final 2747349;granite
stage=prep end Tue Dec  8 13:01:48 MST 2026
```

### dft/Si/fp_fp_Si_d_2747348_0.out  (12-08T21:24Z)
```
stage=disp start Tue Dec  8 14:16:18 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 14:24:24 MST 2026
```

### dft/Si/fp_fp_Si_d_2747348_1.out  (12-08T22:03Z)
```
stage=disp start Tue Dec  8 14:51:51 MST 2026 grn021 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 15:03:55 MST 2026
```

### dft/Si/fp_fp_Si_d_2747348_2.out  (12-08T23:02Z)
```
stage=disp start Tue Dec  8 15:50:49 MST 2026 grn021 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:02:55 MST 2026
```

### dft/Si/fp_fp_Si_d_2747348_3.out  (12-08T23:20Z)
```
stage=disp start Tue Dec  8 16:11:12 MST 2026 grn059 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:20:23 MST 2026
```

### dft/Si/fp_fp_Si_d_2747348_4.out  (12-08T23:37Z)
```
stage=disp start Tue Dec  8 16:30:32 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:37:51 MST 2026
```

### dft/Si/fp_fp_Si_d_2747348_5.out  (12-08T23:52Z)
```
stage=disp start Tue Dec  8 16:45:51 MST 2026 grn054 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:52:56 MST 2026
```

### dft/Si/fp_fp_Si_d_2747348_6.out  (12-08T23:55Z)
```
stage=disp start Tue Dec  8 16:47:21 MST 2026 grn059 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 16:55:43 MST 2026
```

### dft/Si/fp_fp_Si_d_2747348_7.out  (12-09T00:19Z)
```
stage=disp start Tue Dec  8 17:09:42 MST 2026 grn021 np=16 sc=4 4 4 cutoff=-3
stage=disp end Tue Dec  8 17:19:48 MST 2026
```

### dft/Si/fp_fp_Si_f_2747349_4294967294.out  (12-09T00:23Z)
```
stage=final start Tue Dec  8 17:20:00 MST 2026 grn021 np=16 sc=4 4 4 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Tue Dec  8 17:23:06 MST 2026
```

### dft/Si/matdyn.out  (12-08T20:01Z)
```
```

### dft/Si/ph.out  (12-08T20:01Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/Si/q2r.out  (12-08T20:01Z)
```
```

### dft/Si/reap.out  (12-09T00:20Z)
```
```

### dft/Si/relax.out  (12-08T19:49Z)
```
     Cell gradient error     =      2.9E+00 kbar
     Energy error            =      8.7E-06 Ry
     Gradient error          =      2.7E-32 Ry/Bohr
     Cell gradient error     =      2.6E-01 kbar
     Energy error            =      7.2E-08 Ry
     Gradient error          =      1.2E-32 Ry/Bohr
     Cell gradient error     =      1.3E-03 kbar
     Final scf calculation at the relaxed structure.
```

### dft/Si/scf.out  (12-08T19:49Z)
```
```

### dft/Si/sow.out  (12-08T20:01Z)
```
```

### dft/Siv2/BTE.out  (12-10T00:41Z)
```
Binary file /scratch/general/vast/u1477311/giftbte_repro/dft/Siv2/BTE.out matches
```

### dft/Siv2/fp_fp_Siv2_2784667_4294967294.out  (12-09T22:09Z)
```
stage=prep start Wed Dec  9 14:43:16 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
relaxed |a| (A): [3.8142 3.8142 3.8142] volume A^3: 39.2371
harmonic done Wed Dec  9 15:09:06 MST 2026
displacements: 76, array chunks: 8
submitted disp array 2785660;granite and final 2785661;granite
stage=prep end Wed Dec  9 15:09:21 MST 2026
```

### dft/Siv2/fp_fp_Siv2_d_2785660_0.out  (12-09T23:40Z)
```
stage=disp start Wed Dec  9 16:30:34 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 16:40:06 MST 2026
```

### dft/Siv2/fp_fp_Siv2_d_2785660_1.out  (12-09T23:54Z)
```
stage=disp start Wed Dec  9 16:43:55 MST 2026 grn052 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 16:54:02 MST 2026
```

### dft/Siv2/fp_fp_Siv2_d_2785660_2.out  (12-10T00:22Z)
```
stage=disp start Wed Dec  9 17:11:29 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 17:22:27 MST 2026
```

### dft/Siv2/fp_fp_Siv2_d_2785660_3.out  (12-10T00:30Z)
```
stage=disp start Wed Dec  9 17:20:39 MST 2026 grn058 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 17:30:22 MST 2026
```

### dft/Siv2/fp_fp_Siv2_d_2785660_4.out  (12-10T00:29Z)
```
stage=disp start Wed Dec  9 17:20:49 MST 2026 grn053 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 17:29:12 MST 2026
```

### dft/Siv2/fp_fp_Siv2_d_2785660_5.out  (12-10T00:31Z)
```
stage=disp start Wed Dec  9 17:23:11 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 17:31:45 MST 2026
```

### dft/Siv2/fp_fp_Siv2_d_2785660_6.out  (12-10T00:38Z)
```
stage=disp start Wed Dec  9 17:24:57 MST 2026 grn063 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 17:38:43 MST 2026
```

### dft/Siv2/fp_fp_Siv2_d_2785660_7.out  (12-10T00:39Z)
```
stage=disp start Wed Dec  9 17:24:57 MST 2026 grn063 np=16 sc=4 4 4 cutoff=-3
stage=disp end Wed Dec  9 17:39:26 MST 2026
```

### dft/Siv2/fp_fp_Siv2_f_2785661_4294967294.out  (12-10T00:54Z)
```
stage=final start Wed Dec  9 17:39:39 MST 2026 grn063 np=16 sc=4 4 4 cutoff=-3
kappa tensor (W/mK), RTA then converged:
stage=final end Wed Dec  9 17:54:09 MST 2026
```

### dft/Siv2/matdyn.out  (12-09T22:09Z)
```
```

### dft/Siv2/ph.out  (12-09T22:09Z)
```
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
     Atomic displacements:
```

### dft/Siv2/q2r.out  (12-09T22:09Z)
```
```

### dft/Siv2/reap.out  (12-10T00:39Z)
```
```

### dft/Siv2/relax.out  (12-09T21:43Z)
```
     Cell gradient error     =      9.6E-01 kbar
     Energy error            =      8.6E-07 Ry
     Gradient error          =      0.0E+00 Ry/Bohr
     Cell gradient error     =      1.9E-03 kbar
     Energy error            =      3.4E-12 Ry
     Gradient error          =      4.1E-33 Ry/Bohr
     Cell gradient error     =      9.6E-04 kbar
     Final scf calculation at the relaxed structure.
```

### dft/Siv2/scf.out  (12-09T21:43Z)
```
```

### dft/Siv2/sow.out  (12-09T22:09Z)
```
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

## GiftBTE runs active in the last 2 hours (iterations, last residual)
```
```

## First-principles materials
| material | relax | scf | phonons | dispersion | 3rd-order supercells | ShengBTE kappa (W/mK) |
|---|---|---|---|---|---|---|
| AlN | done | done | done | done | 92/92 | 0.2691730239E+03 |
| AlNv2 | done | done | done | done | 112/112 | 0.3048184993E+03 |
| C | done | done | done | done | 76/76 | 0.2417034176E+04 |
| Cv2 | done | done | done | done | 76/76 | 0.2708676812E+04 |
| GaAs | done | done | done | done | 144/144 | 0.4012062874E+02 |
| GaAsv2 | done | done | done | done | 164/164 | 0.4426278530E+02 |
| GaN | done | done | done | done | 92/92 | 0.2230265626E+03 |
| GaNv2 | done | done |  |  |  |  |
| Ge | done | done | done | done | 76/76 | 0.5217915087E+02 |
| Gev2 | done | done | done | done | 76/76 | 0.5227790802E+02 |
| InP | done | done | done | done | 144/144 | 0.3919572656E+02 |
| InPv2 | done | done | done | done | 164/164 | 0.8735270428E+02 |
| Si | done | done | done | done | 76/76 | 0.1112709799E+03 |
| SiC | done | done | done | done | 144/144 | 0.9523331859E+02 |
| SiCv2 | done | done | done | done | 164/164 | 0.4643071218E+03 |
| Siv2 | done | done | done | done | 76/76 | 0.1392170838E+03 |

## Inbox (last 15 entries)
```
12-08T04:40Z test_reject_1 rejected: bad id or unknown template 'no_such_template.slurm'
```
