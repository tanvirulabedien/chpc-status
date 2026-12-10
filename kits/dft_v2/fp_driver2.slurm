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
  # an interrupted DFPT run (time limit, preemption) resumes where it stopped instead of starting over;
  # the unfinished log is kept (it may hold the dielectric tensor and Born charges)
  if [ -f ph.out ] && ! ok ph.out && [ -d tmp/_ph0 ]; then
    mv ph.out ph.out.part$(date +%s); sed -i 's/&inputph/\&inputph\n recover=.true.,/' ph.in
    echo "resuming ph.x with recover=.true."
  fi
  ok ph.out || $MP ph.x -nk 4 -in ph.in > ph.out
  [ -s espresso.ifc2 ] || q2r.x < q2r.in > q2r.out
  # polar crystals: dielectric tensor + Born charges into the ShengBTE input (long-range dipole term)
  [ "$POL" = 1 ] && { cat $(ls ph.out.part* 2>/dev/null) ph.out > ph_all.out; $PY $K born spec.json ph_all.out; }
  [ -s disp.freq.gp ] || matdyn.x < matdyn.in > matdyn.out
  echo "harmonic done $(date)"; grep -h -A4 'Dielectric constant in cartesian' ph.out* | head -5 || true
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
  # convergence (as in the reference paper): denser q-grid, then smaller Gaussian smearing on the dense grid
  read G1 G2 G3 < <($PY -c "import json;print(*json.load(open('spec.json'))['ngrid'])")
  H1=$(( (G1*4+2)/3 )); H2=$(( (G2*4+2)/3 )); H3=$(( (G3*4+2)/3 ))
  for v in "base $G1 $G2 $G3 1.0" "qdense $H1 $H2 $H3 1.0" "smear05 $H1 $H2 $H3 0.5"; do
    set -- $v; c=conv_$1
    if [ "$1" != base ]; then
      mkdir -p $c; ln -sf ../espresso.ifc2 $c/; ln -sf ../FORCE_CONSTANTS_3RD $c/
      sed -e "s/ngrid(:)=[0-9 ]*,/ngrid(:)=$2 $3 $4,/" -e "s/scalebroad=[0-9.]*/scalebroad=$5/" CONTROL > $c/CONTROL
      ( cd $c; [ -s BTE.qpoints ] || mpirun -np $NP ShengBTE > BTE.out 2> BTE.err ) || true
      f=$c/$(cd $c && ls -d T*K 2>/dev/null | head -1)/BTE.kappa_tensor
    else
      f=$d/BTE.kappa_tensor
    fi
    [ -s "$f" ] && echo "$1 ngrid=$2x$3x$4 scalebroad=$5 kxx=$(tail -n1 $f | awk '{print $2}') kzz=$(tail -n1 $f | awk '{print $10}')"
  done > kappa_conv.txt
  cat kappa_conv.txt
fi
echo "stage=$ST end $(date)"
