# CHPC status, 2026-12-08T21:36Z (Tue Dec 08 14:36 MST)

## Queue
```
CLUSTER: granite
     JOBID             NAME  ST        TIME  TIME_LIMIT NODELIST(REASON)
   2747856        fp_GaAs_f  PD        0:00     6:00:00 (Dependency)
   2747839         fp_InP_f  PD        0:00     6:00:00 (Dependency)
   2747717          fp_Ge_f  PD        0:00     6:00:00 (Dependency)
   2747371         fp_SiC_f  PD        0:00     6:00:00 (Dependency)
   2747349          fp_Si_f  PD        0:00     6:00:00 (Dependency)
   2747313           fp_C_f  PD        0:00     6:00:00 (Dependency)
   2747256  s15_1e-8_b12_m1  PD        0:00  3-00:00:00 (Resources)
   2747258  s15_1e-7_b12_m1  PD        0:00  3-00:00:00 (Resources)
   2747257  s15_1e-7_b12_m0  PD        0:00  3-00:00:00 (Resources)
2747716_[0          fp_Ge_d  PD        0:00    12:00:00 (Resources)
2747370_[0         fp_SiC_d  PD        0:00    12:00:00 (Resources)
2747312_[3           fp_C_d  PD        0:00    12:00:00 (Resources)
2747348_[1          fp_Si_d  PD        0:00    12:00:00 (Resources)
2747855_[0        fp_GaAs_d  PD        0:00    12:00:00 (Resources)
2747838_[0         fp_InP_d  PD        0:00    12:00:00 (Resources)
   2747255  s15_1e-8_b12_m0   R       11:41  3-00:00:00 grn056
   2747254  s15_1e-9_b12_m1   R       29:12  3-00:00:00 grn057
   2747252 g15_1e-7_b12_44_   R       43:25  2-00:00:00 grn055
   2747251 g15_1e-8_b12_44_   R       51:59  2-00:00:00 grn054
   2747250 g15_1e-9_b12_44_   R       59:13  2-00:00:00 grn054
   2747253  s15_1e-9_b12_m0   R       32:32  3-00:00:00 grn021
   2747247 g15_1e-9_b48_44_   R     1:17:59  2-00:00:00 grn060
   2747245           fp_AlN   R     1:34:17  1-00:00:00 grn034
   2747244           fp_GaN   R     1:37:46  1-00:00:00 grn059
CLUSTER: notchpeak
     JOBID             NAME  ST        TIME  TIME_LIMIT NODELIST(REASON)
  17862409      chpc-status   R        0:07       10:00 notch082
CLUSTER: kingspeak
     JOBID             NAME  ST        TIME  TIME_LIMIT NODELIST(REASON)
```

## Job outputs changed in the last 3 days

### conv15/g15_1e-7_b12_44_fine_2747252.out  (12-08T20:53Z)
```
```

### conv15/g15_1e-8_b12_44_fine_2747251.out  (12-08T20:44Z)
```
```

### conv15/g15_1e-9_b12_24_coarse_2747248.out  (12-08T20:36Z)
```
wall=292 iters=254 finished=1
dT_eq 72.291 dT_lat 87.703
```

### conv15/g15_1e-9_b12_44_fine_2747250.out  (12-08T20:37Z)
```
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

### conv15/g15_1e-9_b48_44_coarse_2747247.out  (12-08T20:18Z)
```
```

### conv15/swift_s15_1e-8_b12_m0_2747255.out  (12-08T21:35Z)
```
mesh: 115536 cells, hot spot 4224 cells, bands 8, kappa 145.00 W/mK
  if np.abs(error)/np.abs(ev[max_index]) < tol:
  GMRES it 125 res 1.94e-08 t 657s
```

### conv15/swift_s15_1e-9_b12_m0_2747253.out  (12-08T21:34Z)
```
mesh: 115536 cells, hot spot 4224 cells, bands 8, kappa 145.00 W/mK
  GMRES it 300 res 3.74e-08 t 1801s
```

### conv15/swift_s15_1e-9_b12_m1_2747254.out  (12-08T21:28Z)
```
mesh: 924288 cells, hot spot 33792 cells, bands 8, kappa 145.00 W/mK
  GMRES it 25 res 1.80e-03 t 1252s
```

### dft/AlN/fp_fp_AlN_2747245_4294967294.out  (12-08T20:02Z)
```
stage=prep start Tue Dec  8 13:02:06 MST 2026 grn034 np=16 sc=3 3 3 cutoff=-3
relaxed |a| (A): [3.12609 3.12609 5.01264] volume A^3: 42.4229
```

### dft/AlN/ph.out  (12-08T21:35Z)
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

### dft/GaAs/fp_fp_GaAs_2747240_4294967294.out  (12-08T21:06Z)
```
stage=prep start Tue Dec  8 12:49:01 MST 2026 grn057 np=16 sc=4 4 4 cutoff=-3
relaxed |a| (A): [4.04627 4.04627 4.04627] volume A^3: 46.8434
harmonic done Tue Dec  8 14:06:34 MST 2026
displacements: 144, array chunks: 8
submitted disp array 2747855;granite and final 2747856;granite
stage=prep end Tue Dec  8 14:06:53 MST 2026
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

### dft/GaN/fp_fp_GaN_2747244_4294967294.out  (12-08T19:59Z)
```
stage=prep start Tue Dec  8 12:58:39 MST 2026 grn059 np=16 sc=3 3 3 cutoff=-3
relaxed |a| (A): [3.21623 3.21623 5.23921] volume A^3: 46.9344
```

### dft/GaN/ph.out  (12-08T21:36Z)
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

### dft/Ge/fp_fp_Ge_2747239_4294967294.out  (12-08T20:52Z)
```
stage=prep start Tue Dec  8 12:48:58 MST 2026 grn055 np=16 sc=4 4 4 cutoff=-3
relaxed |a| (A): [4.07308 4.07308 4.07308] volume A^3: 47.781
harmonic done Tue Dec  8 13:52:29 MST 2026
displacements: 76, array chunks: 8
submitted disp array 2747716;granite and final 2747717;granite
stage=prep end Tue Dec  8 13:52:39 MST 2026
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

### dft/InP/fp_fp_InP_2747241_4294967294.out  (12-08T21:02Z)
```
stage=prep start Tue Dec  8 12:48:59 MST 2026 grn056 np=16 sc=4 4 4 cutoff=-3
relaxed |a| (A): [4.21575 4.21575 4.21575] volume A^3: 52.9799
harmonic done Tue Dec  8 14:02:36 MST 2026
displacements: 144, array chunks: 8
submitted disp array 2747838;granite and final 2747839;granite
stage=prep end Tue Dec  8 14:02:47 MST 2026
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

### dft/SiC/fp_fp_SiC_2747242_4294967294.out  (12-08T20:02Z)
```
stage=prep start Tue Dec  8 12:48:58 MST 2026 grn060 np=16 sc=4 4 4 cutoff=-3
relaxed |a| (A): [3.09807 3.09807 3.09807] volume A^3: 21.0261
harmonic done Tue Dec  8 13:02:47 MST 2026
displacements: 144, array chunks: 8
submitted disp array 2747370;granite and final 2747371;granite
stage=prep end Tue Dec  8 13:02:56 MST 2026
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
conv15/g_1e-7_b12_th4ph4_fine/run.log 66 Temperature:2.71985e-06
conv15/g_1e-8_b12_th4ph4_fine/run.log 70 Temperature:1.95628e-05
conv15/g_1e-9_b12_th2ph4_coarse/run.log 254 Temperature:9.61899e-09
conv15/g_1e-9_b12_th4ph4_fine/run.log 72 Temperature:4.16011e-05
conv15/g_1e-9_b12_th4ph8_coarse/run.log 248 Temperature:9.93905e-09
conv15/g_1e-9_b24_th4ph4_coarse/run.log 281 Temperature:9.81577e-09
conv15/g_1e-9_b48_th4ph4_coarse/run.log 266 Temperature:3.54995e-08
```

## First-principles materials
| material | relax | scf | phonons | dispersion | 3rd-order supercells | ShengBTE kappa (W/mK) |
|---|---|---|---|---|---|---|
| AlN | done | done |  |  |  |  |
| C | done | done | done | done | 30/76 |  |
| GaAs | done | done | done | done | 0/144 |  |
| GaN | done | done |  |  |  |  |
| Ge | done | done | done | done | 0/76 |  |
| InP | done | done | done | done | 0/144 |  |
| Si | done | done | done | done | 10/76 |  |
| SiC | done | done | done | done | 0/144 |  |

## Inbox (last 15 entries)
```
12-08T04:40Z test_reject_1 rejected: bad id or unknown template 'no_such_template.slurm'
```
