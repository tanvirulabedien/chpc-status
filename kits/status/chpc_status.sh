#!/bin/bash
# Writes STATUS.md (queue, finished-job results, progress of running jobs) and pushes it to the status repo.
# It never runs code from the repo; inbox.sh only submits CHPC-stored templates with checked parameters.
W=/scratch/general/vast/u1477311/giftbte_repro
S=$W/.chpc_status
R=$S/repo
export GIT_SSH_COMMAND="ssh -i $S/deploy_key -o IdentitiesOnly=yes -o StrictHostKeyChecking=accept-new"
cd "$R" || exit 1
git pull -q --rebase origin main 2>/dev/null || true
bash $S/inbox.sh 2>>$S/inbox.log
U=$(whoami)
{
  echo "# CHPC status, $(date -u +%Y-%m-%dT%H:%MZ) ($(TZ=America/Denver date '+%a %b %d %H:%M %Z'))"
  echo; echo "## Queue"; echo '```'
  for c in granite notchpeak kingspeak; do squeue -M $c -u $U -o '%.10i %.16j %.3t %.11M %.11l %R' 2>&1; done
  echo '```'
  echo; echo "## Job outputs changed in the last 3 days"
  find "$W" -maxdepth 3 -name '*.out' -mmin -4320 -not -path "$S/*" -not -name 'DISP.*' 2>/dev/null | sort | while read -r f; do
    echo; echo "### ${f#$W/}  ($(date -r "$f" -u +%m-%dT%H:%MZ))"; echo '```'
    grep -h -E 'wall=|dT_eq|dT_lat|cells=|balance=|Tmax|Qout|stage=|harmonic done|displacements|submitted|kappa|relaxed|[Ee]rror|Killed|CANCELLED|PREEMPT|DUE TO|oom' "$f" | tail -8 | cut -c1-400
    grep -h 'GMRES it ' "$f" | tail -1 | cut -c1-200
    echo '```'
  done
  echo; echo "## GiftBTE runs active in the last 2 hours (iterations, last residual)"; echo '```'
  find "$W" -maxdepth 3 -name run.log -mmin -120 2>/dev/null | sort | while read -r d; do
    echo "${d#$W/} $(grep -c 'Iteration #' "$d") $(grep 'Iteration #' "$d" | tail -1 | awk '{print $8}')"
  done
  echo '```'
  echo; echo "## First-principles materials"; $W/venv/bin/python $S/collect_fp.py "$R" 2>&1 | tail -3; cat data/fp/summary.md 2>/dev/null
  echo; echo "## Inbox (last 15 entries)"; echo '```'; tail -n 15 $S/inbox.log 2>/dev/null; echo '```'
} > STATUS.md
git add STATUS.md data/fp 2>/dev/null
git commit -qm "status $(date -u +%Y-%m-%dT%H:%MZ)" >/dev/null 2>&1 || true
git push -q origin HEAD:main 2>&1 | tail -2
