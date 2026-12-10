#!/bin/bash
# Resume an interrupted DFPT (ph.x) step instead of starting it over. Run once on a CHPC login node:
#   bash resume.sh            (default: GaNv2)
# 1) installs the updated status collector (adds data/fp/<case>/diag.txt: symmetry, forces, DFPT progress,
#    frequencies at Gamma, q2r/matdyn tails) and the updated driver in each case folder;
# 2) queues a prep job that starts only if the running job fails or hits its time limit, and then resumes
#    ph.x with recover=.true. (relax and scf are skipped because they are done). If the running job finishes
#    on its own, the queued job is removed automatically. Safe to run again.
set -e
KIT=$(cd "$(dirname "$0")" && pwd)
W=/scratch/general/vast/$USER/giftbte_repro; D=$W/dft
SUB="-M granite -p granite-guest -A fengt -q granite-guest"
cp $KIT/collect_fp.py $W/.chpc_status/collect_fp.py && echo "status collector updated"
for M in ${*:-GaNv2}; do
  cd $D/$M
  cp $KIT/fp_driver2.slurm fp_driver.slurm
  if grep -q 'JOB DONE' ph.out 2>/dev/null; then echo "$M: phonons already done, nothing to resume"; continue; fi
  ids=$(squeue -M granite -h -u $USER -n fp_$M -o %i 2>/dev/null | grep -E '^ *[0-9]+ *$' | tr -d ' ' || true)
  if [ "$(echo "$ids" | grep -c .)" -gt 1 ]; then echo "$M: a resume job is already queued ($ids)"; continue; fi
  J=$(echo "$ids" | head -1); id=""
  DEP=${J:+--dependency=afternotok:$J --kill-on-invalid-dep=yes}
  for T in 3-00:00:00 2-00:00:00 1-00:00:00; do
    if id=$(sbatch --parsable $SUB $DEP --requeue -n 16 -N 1 -t $T -J fp_$M --export=ALL,STAGE=prep,SUB="$SUB" fp_driver.slurm 2>/dev/null); then
      echo "$M: resume job $id (time limit $T)${J:+, starts only if job $J fails or times out}"; break
    fi
  done
  [ -n "$id" ] || echo "$M: submission failed"
done
