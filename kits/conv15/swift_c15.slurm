#!/bin/bash
#SBATCH -N 1
#SBATCH -n 1
#SBATCH -c 16
#SBATCH --mem=170G
#SBATCH -t 72:00:00
#SBATCH -o /scratch/general/vast/u1477311/giftbte_repro/conv15/swift_%x_%j.out
# SwiftBTE on the paper FinFET with the paper's Eq.15 bands: BF=b12|b24|b48, REF=c (14,442 cells) | 0 (115,536) | 1 (924,288).
W=/scratch/general/vast/u1477311/giftbte_repro; S=$W/finfet_conv/swift_conv; E=$W/conv15
source $W/venv/bin/activate
export PYTHONPATH=$S NUMBA_NUM_THREADS=$SLURM_CPUS_PER_TASK NUMBA_CACHE_DIR=$W/finfet_conv/.numba MPLCONFIGDIR=$W/.mpl
if [ "$REF" = c ]; then IN=$W/GiftBTE/bin/examples/FinFET/1e-9/input; R=0; else IN=$W/finfet_conv/swift_input; R=$REF; fi
echo host $(hostname) threads $NUMBA_NUM_THREADS mesh $REF
cd $E
python $S/bench/finfet_unstructured.py --scale $SCALE --bandfile $E/$BF.dat --precond --maxiter 400 \
  --inputs $IN --refine $R -o swift_${SCALE}_${BF}_m${REF}.json
