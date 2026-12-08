#!/bin/bash
#SBATCH -N 1
#SBATCH -n 16
#SBATCH --mem=120G
#SBATCH -t 48:00:00
#SBATCH -o /scratch/general/vast/u1477311/giftbte_repro/conv15/%x_%j.out
# GiftBTE convergence with the paper's Eq.15 bands (kappa 145): BF=b12|b24|b48, NT/NP (8*NT*NP directions),
# MESH=coarse (14,442 cells) | fine (115,536), SOLVER=LU|BICGSTAB, ResidualTemp 1e-8.
W=/scratch/general/vast/u1477311/giftbte_repro; E=$W/conv15
D=$E/g_${SCALE}_${BF}_th${NT}ph${NP}_${MESH}; rm -rf $D; mkdir -p $D; cp -r $W/GiftBTE/bin/examples/FinFET/$SCALE/input $D/
[ "$MESH" = fine ] && cp $W/finfet_conv/mesh_fine/FinFet_bound_1w4.mphtxt $D/input/
cp $E/$BF.dat $D/input/bands.dat; NB=$(grep -c . $E/$BF.dat)
printf 'MaterialNumber=\n1\nBandNumber=\n%s\n\nMaterialFile 1= DATABASE\ninput/bands.dat\n\nGeometryMaterialType=\n1 1\n2 1\n3 1\n\nMaterialDimension=\n3\nNtheta=\n%s\nNphi=\n%s\n' $NB $NT $NP > $D/input/PHONON
perl -0pi -e "s/ResidualTemp=\s*\n\s*\S+/ResidualTemp=\n1e-8/; s/(MatrixSolver=[^\n]*\n)\s*\S+/\${1}${SOLVER:-LU}/" $D/input/CONTROL
module purge; module load mpich/4.2.1
export UCX_TLS=self,sm UCX_MEMTYPE_CACHE=n HYDRA_LAUNCHER=fork
cd $D; echo "host $(hostname)"; grep -A1 -E 'BandNumber|Ntheta|Nphi|MatrixSolver|ResidualTemp' input/PHONON input/CONTROL | tr '\n' ' '; echo
t0=$SECONDS; mpirun -np 16 $W/GiftBTE/BTE_CPU > run.log 2>&1
echo "wall=$((SECONDS-t0)) iters=$(grep -c 'Iteration #' run.log) finished=$(grep -c 'Calculation Finished' run.log)"
$W/venv/bin/python -c "
import numpy as np
a=np.loadtxt('Temperature.dat'); b=np.loadtxt('TempLattice.dat')
print('dT_eq %.3f dT_lat %.3f' % (a[:,3].max()-300, b[:,3].max()-300))"
