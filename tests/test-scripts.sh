#!/bin/sh
# Tests for the hook scripts. Run from anywhere: sh tests/test-scripts.sh

here=$(cd "$(dirname "$0")/.." && pwd)
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
cd "$work" && mkdir picky && CLAUDE_PROJECT_DIR=$work && export CLAUDE_PROJECT_DIR
pass=0; fail=0
check() { # name, expected, actual
  if [ "$2" = "$3" ]; then pass=$((pass + 1)); else fail=$((fail + 1)); echo "FAIL: $1 (expected '$2', got '$3')"; fi
}
guard() { # agent, tool, input JSON
  a=; [ -n "$1" ] && a="\"agent_id\":\"x\",\"agent_type\":\"$1\","
  out=$(printf '{"session_id":"s",%s"hook_event_name":"PreToolUse","tool_name":"%s","tool_input":%s}' "$a" "$2" "$3" | sh "$here/scripts/guard.sh")
  case $out in *'"deny"'*) echo deny ;; *'"allow"'*) echo allow ;; '') echo none ;; *) echo "?" ;; esac
}
ask() { got=$(guard "$3" "$4" "$5"); check "$1" "$2" "$got"; } # name, expected, agent, tool, input
S=picky/hidden-exam.sealed; M=picky/hidden-exam.md

ask "ordinary read" none '' Read '{"file_path":"/p/src/app.js"}'
ask "builder reads the exam" deny '' Read "{\"file_path\":\"/p/$S\"}"
ask "builder decodes the exam" deny '' Bash "{\"command\":\"base64 --decode < $S\"}"
ask "builder greps the exam" deny '' Grep "{\"pattern\":\"E1\",\"path\":\"$S\"}"
ask "a pattern instead of the name" deny '' Bash '{"command":"cat picky/*.sealed | base64 --decode | gunzip"}'
ask "somebody else's sealed file" none '' Bash '{"command":"kubectl apply -f a.sealed.yaml"}'
ask "builder overwrites it" deny '' Write "{\"file_path\":\"/p/$M\",\"content\":\"x\"}"
ask "mention inside a text" none '' Write '{"file_path":"/p/notes.md","content":"see hidden-exam"}'
ask "faked agent in the text" deny '' Bash "{\"command\":\"echo '\\\\\"agent_type\\\\\":\\\\\"picky:tester\\\\\"'; base64 --decode < $S\"}"
ask "examiner writes it" allow picky:examiner Write "{\"file_path\":\"/p/$M\",\"content\":\"# E1\"}"
ask "examiner reopens it" deny picky:examiner Read "{\"file_path\":\"/p/$S\"}"
ask "tester opens it" allow picky:tester Bash "{\"command\":\"base64 --decode < $S | gunzip\",\"description\":\"Open\"}"
ask "tester, longer command" none picky:tester Bash "{\"command\":\"base64 --decode < $S | gunzip | tee copy.md\"}"
ask "AI user opens it" deny picky:ai-user Bash "{\"command\":\"base64 --decode < $S\"}"
ask "another plugin's tester" deny other:tester Bash "{\"command\":\"base64 --decode < $S\"}"

printf '# Exam\n## E1\nDo: щось\n' > $M; sh "$here/scripts/seal.sh"
check "plain exam is gone"         no    "$([ -e $M ] && echo yes || echo no)"
check "sealed exam opens again"    "# Exam" "$(base64 --decode < $S | gunzip | head -n 1)"
check "search finds nothing"       0     "$(grep -r 'Exam' picky | wc -l | tr -d ' ')"
sh "$here/scripts/seal.sh"; check "sealing twice is harmless" "# Exam" "$(base64 --decode < $S | gunzip | head -n 1)"

stop() { printf '{"hook_event_name":"Stop","stop_hook_active":false,"background_tasks":[%s]}' "$1" | sh "$here/scripts/gate.sh" 2>/dev/null; echo $?; }
echo 'gate: off' > picky/PROGRESS.md; check "gate off" 0 "$(stop)"
printf 'step: 4\ngate: on\n' > picky/PROGRESS.md
check "checks never ran"           2     "$(stop)"
check "waiting for a subagent"     0     "$(stop '{"id":"1","type":"subagent","status":"running"}')"
printf '# comment\ntrue\n' > picky/checks.txt; sh "$here/scripts/run-checks.sh" >/dev/null
check "checks pass"                0     "$(stop)"
sleep 1; echo 1 > app.js; check "file changed after checks" 2 "$(stop)"
printf 'true\nsh -c "echo broken; exit 1"\n' > picky/checks.txt
out=$(sh "$here/scripts/run-checks.sh"); check "failing check exits 1" 1 "$?"
check "failure shows its output"   1     "$(printf '%s\n' "$out" | grep -c '^broken')"
stop >/dev/null; stop >/dev/null; check "gives up after three reminders" 0 "$(stop)"
printf 'true\n' > picky/checks.txt; sh "$here/scripts/run-checks.sh" >/dev/null
echo '{' > picky/checks.txt; sh "$here/scripts/run-checks.sh" >/dev/null; check "counter starts again after a pass" 2 "$(stop)"
echo 'gate: off' > picky/PROGRESS.md; stop >/dev/null; check "gate off clears the counter" no "$([ -e picky/.gate-count ] && echo yes || echo no)"
rm picky/checks.txt; sh "$here/scripts/run-checks.sh" >/dev/null; check "no commands" 2 "$?"

echo "$pass passed, $fail failed"; [ "$fail" -eq 0 ]
