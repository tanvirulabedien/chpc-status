#!/bin/bash
#SBATCH -n 1
#SBATCH -t 0:10:00
#SBATCH -o /scratch/general/vast/u1477311/giftbte_repro/dft/inbox_%x_%j.out
# Job-inbox template: (re)start the first-principles chain for one material, MAT, from its own folder.
W=/scratch/general/vast/u1477311/giftbte_repro
[ -f "$W/dft/$MAT/spec.json" ] || { echo "unknown material $MAT"; exit 1; }
bash $W/dft/submit_all.sh "$MAT"
