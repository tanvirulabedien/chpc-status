#!/bin/bash -l
#SBATCH -N 1
#SBATCH --mem-per-cpu=3G
#SBATCH -o fp_%x_%A_%a.out
# Generic first-principles phonon chain (v2: LDA PseudoDojo, tight supercell SCF, Born charges for ShengBTE). STAGE=prep (relax, scf, ph, q2r, sow, then submits the rest)
# | disp (array task: a share of the displaced supercells) | final (reap + ShengBTE). Restartable.
# Needs in the case folder: spec.json + pseudopotentials. SUB="-p .. -A .. -q .." for follow-up jobs.
set -eo pipefail
cd "$SLURM_SUBMIT_DIR"; NP=$SLURM_NTASKS; ST=${STAGE:-prep}
W=/scratch/general/vast/$USER/giftbte_repro; PY="$W/venv/bin/python"; K="$W/dft/fpkit2.py"
ok() { [ -f "$1" ] && grep -q 'JOB DONE' "$1"; }
qe() { module purge; module load openmpi/5.0.3-nol; module load quantum-espresso/7.4; }
read S1 S2 S3 CUT NCH DTS POL < <($PY -c "import json;s=json.load(open('spec.json'));print(*s['sc'],s['cutoff'],s.get('nchunk',8),s.get('disp_time','12:00:00'),int(bool(s.get('polar'))))")
SA="$S1 $S2 $S3"
echo "stage=$ST start $(date) $(hostname) np=$NP sc=$SA cutoff=$CUT"
if [ "$ST" = prep ]; then
  qe; MP="mpirun -np $NP"
  $PY $K relax spec.json; ok relax.out || $MP pw.x -nk 4 -in relax.in > relax.out
  $PY $K unit spec.json relax.out
  ok scf.out || $MP pw.x -nk 4 -in unit.in > scf.out
  ok ph.out || $MP ph.x -nk 4 -in ph.in > ph.out
  [ -s espresso.ifc2 ] || q2r.x < q2r.in > q2r.out
  # polar crystals: dielectric tensor + Born charges into the ShengBTE input (long-range dipole term)
  [ "$POL" = 1 ] && $PY $K born spec.json ph.out
  [ -s disp.freq.gp ] || matdyn.x < matdyn.in > matdyn.out
  echo "harmonic done $(date)"; grep -A4 'Dielectric constant in cartesian' ph.out | head -5 || true
  module load thirdorder/2020-11-17-6050beb_py38
  [ -n "$(ls DISP.sc.in.* 2>/dev/null)" ] || thirdorder_espresso.py unit.in sow $SA $CUT sc.in > sow.out
  N=$(ls DISP.sc.in.* | grep -vc out); echo "displacements: $N, array chunks: $NCH"
  A=$(sbatch --parsable $SUB --requeue -n $NP -N 1 -t ${DT:-$DTS} --array=0-$((NCH-1)) -J ${SLURM_JOB_NAME}_d --export=ALL,STAGE=disp fp_driver.slurm)
  F=$(sbatch --parsable $SUB --requeue -n $NP -N 1 -t 6:00:00 --dependency=afterok:${A%%;*} -J ${SLURM_JOB_NAME}_f --export=ALL,STAGE=final fp_driver.slurm)
  echo "submitted disp array $A and final $F"
elif [ "$ST" = disp ]; then
  qe; MP="mpirun -np $NP"; i=0; T=${SLURM_ARRAY_TASK_ID:-0}
  for f in $(ls DISP.sc.in.* | grep -v '\.out$' | sort -V); do
    if [ $((i % NCH)) -eq "$T" ]; then ok $f.out || $MP pw.x -nk 1 -in $f > $f.out; n=${f##*.}; rm -rf tmp/sc$n.save tmp/sc$((10#$n)).save; fi
    i=$((i+1))
  done
  echo "chunk $T done $(date)"
else
  module purge; module load thirdorder/2020-11-17-6050beb_py38
  for f in $(ls DISP.sc.in.* | grep -v '\.out$'); do ok $f.out || { echo "missing $f.out"; exit 1; }; done
  [ -s FORCE_CONSTANTS_3RD ] || ls DISP.sc.in.*.out | sort -V | thirdorder_espresso.py unit.in reap $SA $CUT > reap.out
  module purge; module load openmpi/4.1.6; module load ShengBTE/1.5.0
  [ -s BTE.qpoints ] || mpirun -np $NP ShengBTE > BTE.out 2> BTE.err
  echo "kappa tensor (W/mK), RTA then converged:"; d=$(ls -d T*K | head -1); head -n 1 $d/BTE.kappa_tensor 2>/dev/null || true
  tail -n 1 $d/BTE.kappa_tensor 2>/dev/null || true; tail -n 1 $d/BTE.kappa_scalar 2>/dev/null || true
fi
echo "stage=$ST end $(date)"
