#!/bin/sh
# Runs every command in three-strangers/checks.txt and records the result.
# Run it from the project root.

dir=three-strangers
list=$dir/checks.txt

if [ ! -s "$list" ]; then
  echo "There are no commands in $list."
  exit 2
fi

status=PASS
count=0
while IFS= read -r cmd || [ -n "$cmd" ]; do
  case $cmd in ''|'#'*) continue ;; esac
  count=$((count + 1))
  if out=$(sh -c "$cmd" 2>&1 </dev/null); then
    echo "ok    $cmd"
  else
    echo "FAIL  $cmd"
    printf '%s\n' "$out" | tail -n 40
    status=FAIL
  fi
done < "$list"
[ "$count" -gt 0 ] || status=FAIL

echo "$status $(date '+%Y-%m-%d %H:%M:%S') $count commands" > "$dir/last-check.txt"
[ "$status" = PASS ] && rm -f "$dir/.gate-count"
echo "$status"
[ "$status" = PASS ]
