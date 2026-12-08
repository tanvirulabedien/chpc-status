#!/bin/bash
# Start (or restart) the first-principles chain for every material. Each stage skips what is already done.
W=/scratch/general/vast/$USER/giftbte_repro; D=$W/dft
SUB="-M granite -p granite-guest -A fengt -q granite-guest"
for m in ${*:-Si Ge GaAs InP SiC C GaN AlN}; do
  (cd $D/$m && echo "$m prep: $(sbatch --parsable $SUB --requeue -n 16 -N 1 -t 24:00:00 -J fp_$m --export=ALL,STAGE=prep,SUB="$SUB" fp_driver.slurm)")
done
