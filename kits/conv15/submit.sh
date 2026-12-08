#!/bin/bash
# Convergence of both codes with the paper's Eq.15 bands (12 nm unless noted). Run once from conv15/.
SB="sbatch -M granite -p granite-guest -A fengt -q granite-guest --requeue --parsable"
g() { echo "gift $* -> $($SB -J g15_$1_$2_$3$4_$5 --export=ALL,SCALE=$1,BF=$2,NT=$3,NP=$4,MESH=$5,SOLVER=$6 gift_c15.slurm)"; }
s() { echo "swift $* -> $($SB -J s15_$1_$2_m$3 --export=ALL,SCALE=$1,BF=$2,REF=$3 swift_c15.slurm)"; }
g 1e-9 b24 4 4 coarse LU;  g 1e-9 b48 4 4 coarse BICGSTAB          # bands, 128 directions
g 1e-9 b12 2 4 coarse LU;  g 1e-9 b12 4 8 coarse LU                # 64 and 256 directions
for x in 1e-9 1e-8 1e-7; do g $x b12 4 4 fine BICGSTAB; done       # mesh 115,536 cells
for x in 1e-9 1e-8 1e-7; do s $x b12 0; s $x b12 1; done            # SwiftBTE mesh 115,536 and 924,288 cells
