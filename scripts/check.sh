#!/bin/bash
# Checks the repo is consistent: every skill in a profile has a source, every source row is well formed.
set -euo pipefail
cd "$(dirname "$0")/.."
bad=0
for f in profiles/*.txt global.txt; do
  for s in $(grep -v '^#' "$f"); do
    grep -q "^$s	" sources.tsv || { echo "no source for '$s' (in $f)"; bad=1; }
  done
done
while IFS=$'\t' read -r n r p; do
  case "$n" in \#*|"") continue;; esac
  [ -n "$r" ] && [ -n "$p" ] || { echo "bad row: $n"; bad=1; }
  [ "$r" != self ] || [ -f "$p/SKILL.md" ] || { echo "own skill missing: $p"; bad=1; }
done < sources.tsv
[ $bad = 0 ] && echo "ok: $(grep -vc '^#' sources.tsv) skills, $(ls profiles | wc -l | tr -d ' ') profiles"
exit $bad
