#!/bin/bash
# One-time set-up of the DFT material runs (run from $W/dft): SG15 ONCV PBE pseudopotentials and one folder per
# material with its spec.json (pseudopotential names filled in), pseudopotential files and the stage driver.
set -e
W=/scratch/general/vast/$USER/giftbte_repro; D=$W/dft; cd $D
if [ ! -d pseudo ]; then
  mkdir -p pseudo; (cd pseudo && wget -q http://www.quantum-simulation.org/potentials/sg15_oncv/sg15_oncv_upf_2020-02-06.tar.gz -O sg15.tgz && tar xzf sg15.tgz && rm sg15.tgz)
fi
$W/venv/bin/python - <<'PY'
import glob, json, os, re, shutil
for f in sorted(glob.glob("specs/*.json")):
    s = json.load(open(f)); m = s["name"]; os.makedirs(m, exist_ok=True)
    for sp in s["species"]:
        c = glob.glob(f"pseudo/**/{sp[0]}_ONCV_PBE-*.upf", recursive=True)
        c = sorted(c, key=lambda p: tuple(int(x) for x in re.search(r"-(\d+)\.(\d+)\.upf$", p).groups()))
        if not c:
            raise SystemExit(f"no SG15 pseudopotential for {sp[0]}")
        shutil.copy(c[-1], m); sp[2] = os.path.basename(c[-1])
    json.dump(s, open(f"{m}/spec.json", "w"), indent=1)
    shutil.copy("fp_driver.slurm", m)
    print(f"{m:5s}", " ".join(sp[2] for sp in s["species"]))
PY
