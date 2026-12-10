#!/bin/bash
# Build and check everything, one module at a time (each kernel check needs 1-2 GB).
# Logs: certs_times.txt (compile = kernel check), arcbounds_output.txt (#print axioms),
# checker_log.txt (leanchecker re-check).
set -u
cd "$(dirname "$0")"
source ./env.sh
python gen_data.py
LEAN_PATH="$HERE" lean -o ArcCheck.olean ArcCheck.lean || exit 1
LEAN_PATH="$HERE" lean -o ArcData.olean ArcData.lean || exit 1
: > certs_times.txt
for f in $(ls Certs/Cert_*.lean | awk -F_ '{print $2, $0}' | sort -n | cut -d' ' -f2); do
  b="$(basename "$f" .lean)"; s=$(date +%s)
  if LEAN_PATH="$HERE" lean -o "Certs/$b.olean" "$f" > "Certs/$b.log" 2>&1; then st=OK; else st=FAIL; fi
  echo "$b $st $(( $(date +%s) - s ))s" >> certs_times.txt
done
LEAN_PATH="$HERE$MATHLIB_PATH" lean -o ArcSound.olean ArcSound.lean || exit 1
python gen_bounds.py
LEAN_PATH="$HERE$MATHLIB_PATH" lean -o ArcBounds.olean ArcBounds.lean > arcbounds_output.txt 2>&1 || exit 1
# leanchecker: certificates with --fresh (replay everything from an empty environment, Init included),
# ArcSound and ArcBounds on top of the Mathlib oleans. Always name one module at a time.
: > checker_log.txt
for f in $(ls Certs/Cert_*.lean | awk -F_ '{print $2, $0}' | sort -n | cut -d' ' -f2); do
  m="Certs.$(basename "$f" .lean)"; s=$(date +%s)
  if LEAN_PATH="$HERE" "$LEANCHECKER" --fresh "$m"; then st=OK; else st=FAIL; fi
  echo "$m --fresh $st $(( $(date +%s) - s ))s" >> checker_log.txt
done
for m in ArcSound ArcBounds; do
  s=$(date +%s)
  if LEAN_PATH="$HERE$MATHLIB_PATH" "$LEANCHECKER" "$m"; then st=OK; else st=FAIL; fi
  echo "$m replay $st $(( $(date +%s) - s ))s" >> checker_log.txt
done
echo "ALL DONE" >> checker_log.txt
