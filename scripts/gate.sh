#!/bin/sh
# Stop hook. While PROGRESS.md says "gate: on", the builder can't finish with
# checks that fail, are out of date or never ran. It only reads files. It gives
# up after three reminders, so it can't trap a session.

root=${CLAUDE_PROJECT_DIR:-.}
dir=$root/three-strangers

if ! grep -q '^gate: on' "$dir/PROGRESS.md" 2>/dev/null; then
  rm -f "$dir/.gate-count"
  exit 0
fi

# Waiting for a subagent is not finishing.
input=$(cat)
case $input in *'"type":"subagent"'*|*'"type": "subagent"'*) exit 0 ;; esac

count=$(cat "$dir/.gate-count" 2>/dev/null)
count=${count:-0}
[ "$count" -ge 3 ] && exit 0

why=
if [ ! -f "$dir/last-check.txt" ]; then
  why="The checks have not run yet."
elif ! grep -q '^PASS' "$dir/last-check.txt"; then
  why="The last run of the checks failed."
else
  newer=$(find "$root" \( -name node_modules -o -name .git -o -name three-strangers -o -name dist \
    -o -name build -o -name out -o -name .next -o -name .cache -o -name coverage -o -name .venv \
    -o -name __pycache__ -o -name .playwright-mcp -o -name test-results \) -prune \
    -o -type f ! -name '*.log' -newer "$dir/last-check.txt" -print 2>/dev/null | head -n 1)
  [ -n "$newer" ] && why="A file changed after the last check: ${newer#"$root"/}."
fi
[ -n "$why" ] || exit 0

echo $((count + 1)) > "$dir/.gate-count"
echo "$why Run run-checks.sh from the three-strangers plugin and fix what fails. If something can't be fixed, or you are waiting for the user, write that into PROGRESS.md and set gate: off, and back to on when you continue." >&2
exit 2
