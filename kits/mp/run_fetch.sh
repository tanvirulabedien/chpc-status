#!/bin/bash
# Background job on the login node: install mp-api in its own venv, download MP phonons, push data/mp to the status repo.
# Needs MP_API_KEY in the environment (never written to disk by this script).
W=/scratch/general/vast/u1477311/giftbte_repro; S=$W/.chpc_status; KIT=$(cd "$(dirname "$0")" && pwd)
set -e
[ -x $W/venv_mp/bin/python ] || $W/venv/bin/python -m venv $W/venv_mp
$W/venv_mp/bin/python -c "import mp_api" 2>/dev/null || $W/venv_mp/bin/pip install -q mp-api
$W/venv_mp/bin/python $KIT/fetch_mp_phonons.py $W/mp_phonons
export GIT_SSH_COMMAND="ssh -i $S/deploy_key -o IdentitiesOnly=yes -o StrictHostKeyChecking=accept-new"
cd $S/repo && git pull -q --rebase origin main && mkdir -p data/mp && cp $W/mp_phonons/*.json data/mp/
git add data/mp && git commit -qm "Materials Project phonon data" && git push -q origin HEAD:main
echo "MP FETCH DONE $(date)"
