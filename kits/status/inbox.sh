#!/bin/bash
set -f
# Job inbox: submits requests listed in repo/inbox/requests.txt.
# Each line: ID TEMPLATE [KEY=VALUE ...]. Only templates stored on CHPC in $S/templates can run;
# keys must be SCALE, TOL, NT, NP (plain numbers or "ship") or MAT (a material folder name). Nothing from the repo is executed.
W=/scratch/general/vast/u1477311/giftbte_repro; S=$W/.chpc_status; R=$S/repo
F=$R/inbox/requests.txt; DONE=$S/inbox_done.txt; LOG=$S/inbox.log
touch $DONE; [ -f "$F" ] || exit 0
n=0
while read -r id tpl rest; do
  [[ -z "$id" || "$id" == \#* ]] && continue
  grep -qxF "$id" $DONE && continue
  (( n >= 20 )) && { echo "$(date -u +%m-%dT%H:%MZ) $id skipped: over 20 requests in one pass" >> $LOG; continue; }
  if ! [[ "$id" =~ ^[A-Za-z0-9_.-]{1,40}$ && "$tpl" =~ ^[a-z0-9_]{1,40}\.slurm$ && -f "$S/templates/$tpl" ]]; then
    echo "$(date -u +%m-%dT%H:%MZ) $id rejected: bad id or unknown template '$tpl'" >> $LOG; echo "$id" >> $DONE; continue; fi
  exp="ALL"; ok=1
  for kv in $rest; do
    if [[ "$kv" =~ ^(SCALE|TOL|NT|NP)=([0-9][0-9eE.+-]{0,15}|ship)$ || "$kv" =~ ^MAT=[A-Za-z][A-Za-z0-9]{0,11}$ ]]; then exp="$exp,$kv"; else ok=0; fi
  done
  if (( ok == 0 )); then echo "$(date -u +%m-%dT%H:%MZ) $id rejected: bad parameter in '$rest'" >> $LOG; echo "$id" >> $DONE; continue; fi
  cd $S/templates
  j=$(sbatch -M granite -p granite-guest -A fengt -q granite-guest --requeue --parsable -J "$id" --export="$exp" "$tpl" </dev/null 2>&1)
  echo "$(date -u +%m-%dT%H:%MZ) $id $tpl $rest -> $j" >> $LOG; echo "$id" >> $DONE; n=$((n+1))
done < "$F"
