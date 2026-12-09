#!/bin/bash
# DFT rerun kit v2. Run once on CHPC (login node):  bash install.sh
#  1) quick check, minutes to hours: rerun ShengBTE for the existing polar runs (GaAs InP SiC GaN AlN) with the
#     dielectric tensor and Born charges added to CONTROL (previous results kept in pbe_noborn/)
#  2) full rerun of all 8 materials in new folders <M>v2: LDA PseudoDojo pseudopotentials (same functional as the
#     earlier Si run that gave ~143 W/mK), 12^3 k-points, supercell SCF to 1e-12, larger 3rd-order cutoff for the
#     compounds, denser grids for wurtzite, Born charges for ShengBTE. As in Zhou et al. (IEEE TED 2026):
#     LDA except w-GaN (PBE), natural-isotope scattering, iterative ShengBTE, q-grid and smearing convergence.
set -e
KIT=$(cd "$(dirname "$0")" && pwd)
W=/scratch/general/vast/$USER/giftbte_repro; D=$W/dft; PY=$W/venv/bin/python
SUB="-M granite -p granite-guest -A fengt -q granite-guest"
cd $D
cp $KIT/fpkit2.py $D/fpkit2.py
# ---------- 1) quick ShengBTE-only rerun with Born charges
for m in $([ "${SKIP_QUICK:-0}" = 1 ] || echo GaAs InP SiC GaN AlN); do
  [ -s $D/$m/FORCE_CONSTANTS_3RD ] || { echo "$m: no FORCE_CONSTANTS_3RD, skipped"; continue; }
  ( cd $D/$m
    if ! grep -q "born(" CONTROL; then
      mkdir -p pbe_noborn; mv -f BTE.* T300K pbe_noborn/ 2>/dev/null || true; cp CONTROL pbe_noborn/
      $PY $D/fpkit2.py born spec.json ph.out
    fi
    echo "$m quick: $(sbatch --parsable $SUB --requeue -n 16 -N 1 -t 8:00:00 -J fpq_$m --export=ALL,STAGE=final fp_driver.slurm)" )
done
[ "${QUICK_ONLY:-0}" = 1 ] && { echo "quick check submitted (QUICK_ONLY=1); v2 rerun not installed"; exit 0; }
# ---------- 2) pseudopotentials (PseudoDojo NC SR LDA v0.4.1 standard, from the JuliaMolSim/PseudoLibrary mirror)
if [ ! -d $D/pseudo_dojo_pbe ]; then
  rm -rf $D/_pl && git clone -q --depth 1 --filter=blob:none --sparse https://github.com/JuliaMolSim/PseudoLibrary $D/_pl
  (cd $D/_pl && git sparse-checkout set pseudos/dojo.nc.sr.lda.v0_4_1.standard.upf pseudos/dojo.nc.sr.pbe.v0_4_1.standard.upf)
  mkdir -p $D/pseudo_dojo_lda $D/pseudo_dojo_pbe
  cp $D/_pl/pseudos/dojo.nc.sr.lda.v0_4_1.standard.upf/*.upf $D/pseudo_dojo_lda/
  cp $D/_pl/pseudos/dojo.nc.sr.pbe.v0_4_1.standard.upf/*.upf $D/pseudo_dojo_pbe/; rm -rf $D/_pl
fi
(cd $D/pseudo_dojo_lda && sha256sum -c $KIT/pseudo.sha256) && (cd $D/pseudo_dojo_pbe && sha256sum -c $KIT/pseudo_pbe.sha256) \
  || { echo "pseudopotential checksum mismatch - stopping"; exit 1; }
cp $KIT/collect_fp.py $W/.chpc_status/collect_fp.py
# ---------- folders and submission
for f in $KIT/specs/*.json; do
  m=$(basename $f .json); M=${m}v2; mkdir -p $D/$M
  cp $f $D/$M/spec.json; cp $KIT/fp_driver2.slurm $D/$M/fp_driver.slurm
  fam=$($PY -c "import json;print(json.load(open('$f')).get('pp_family','lda'))")
  for pp in $($PY -c "import json;print(' '.join(s[2] for s in json.load(open('$f'))['species']))"); do cp $D/pseudo_dojo_$fam/$pp $D/$M/; done
done
bash $D/submit_all.sh Siv2 Gev2 Cv2 GaAsv2 InPv2 SiCv2 GaNv2 AlNv2
echo "installed v2 at $(date)"
