#!/bin/bash
# One-time install, run by hand on CHPC after checking checksums: DFT kit, convergence kit, status/inbox update.
set -e
W=/scratch/general/vast/u1477311/giftbte_repro; S=$W/.chpc_status; K=$S/repo/kits
mkdir -p $W/dft/specs $W/conv15
cp $K/dft/{fpkit.py,fp_driver.slurm,setup.sh,submit_all.sh,fp_material.slurm} $W/dft/; cp $K/dft/specs/*.json $W/dft/specs/
cp $K/conv15/* $W/conv15/
cp $S/inbox.sh $S/inbox.sh.bak2; cp $S/chpc_status.sh $S/chpc_status.sh.bak2
cp $K/status/inbox.sh $K/status/chpc_status.sh $K/dft/collect_fp.py $S/
cp $K/dft/fp_material.slurm $K/conv15/gift_c15.slurm $K/conv15/swift_c15.slurm $S/templates/
md5sum $S/inbox.sh $S/chpc_status.sh $S/collect_fp.py $W/dft/fpkit.py $W/dft/fp_driver.slurm $W/conv15/*.slurm | cut -c1-12
