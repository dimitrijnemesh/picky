#!/bin/sh
# Run from the repository root: sh tests/test-versions.sh [shell]
v="$PWD/scripts/versions.sh"; s=${1:-sh}; t=$(mktemp -d); cd "$t" || exit 1; pass=0; fail=0
ok() { if eval "$2"; then pass=$((pass + 1)); else fail=$((fail + 1)); echo "FAIL: $1"; fi; }
ok "refuses outside a project" '! $s "$v" save x 2>/dev/null'
mkdir -p picky node_modules/x "my photos"; echo exam > picky/hidden-exam.sealed
echo one > app.js; echo dep > node_modules/x/i.js; echo KEY=1 > .env; echo pic > "my photos/a b.png"
ok "saves" '[ "$($s "$v" save "перша версія")" = "Saved as version 1." ]'
ok "keeps the label" '$s "$v" list | grep -q "перша версія"'
ok "leaves out dependencies, secrets and the exam" '! tar -tzf picky/versions/1.tgz | grep -qE "node_modules|\.env|hidden-exam"'
ok "git ignores the versions" '[ "$(cat picky/versions/.gitignore)" = "*" ]'
echo two > app.js; echo new > extra.js; rm "my photos/a b.png"; echo KEY=2 > .env
ok "goes back" '$s "$v" back 1 | grep -q "The one you left is version 2"'
ok "restores a changed file" '[ "$(cat app.js)" = one ]'
ok "restores a deleted file with spaces" '[ "$(cat "my photos/a b.png")" = pic ]'
ok "removes a file that came later" '[ ! -e extra.js ]'
ok "doesn't touch secrets" '[ "$(cat .env)" = KEY=2 ]'
ok "doesn't touch dependencies or the exam" '[ -f node_modules/x/i.js ] && [ -f picky/hidden-exam.sealed ]'
ok "can return to the version you left" '$s "$v" back 2 >/dev/null && [ "$(cat app.js)" = two ] && [ "$(cat extra.js)" = new ]'
ok "refuses an unknown version" '! $s "$v" back 99 2>/dev/null'
ok "refuses a version that isn't a number" '! $s "$v" back ../1 2>/dev/null'
ok "an unknown version changes nothing" '[ "$(cat app.js)" = two ] && [ "$($s "$v" list | wc -l | tr -d " ")" = 3 ]'
mkdir "$t/c"; cd "$t/c"; mkdir picky; echo one > a.js; echo two > "b c.js"; echo three > d.js
ok "changed: asks for a version first" '! $s "$v" changed 2>/dev/null'
$s "$v" save start >/dev/null; sleep 1
ok "changed: says nothing when nothing changed" 'touch a.js; [ -z "$($s "$v" changed)" ]'
echo TWO > "b c.js"; rm d.js; echo new > e.js; echo S=1 > .env
ok "changed: lists new, changed and deleted files" '[ "$($s "$v" changed | sort | tr "\n" "|")" = "changed  ./b c.js|deleted  ./d.js|new      ./e.js|" ]'
ok "changed: notices a change under an old date" 'echo ONE > a.js; touch -t 202001010000 a.js; $s "$v" changed | grep -qx "changed  ./a.js"'
ok "changed: changes nothing itself" '[ "$($s "$v" list | wc -l | tr -d " ")" = 1 ] && [ "$(ls picky/versions | tr "\n" " ")" = "1.files 1.tgz index.txt " ]'
mkdir "$t/g"; cd "$t/g"; git init -q .; mkdir picky; echo big > big.bin; echo big.bin > .gitignore; echo one > a.js; git add -A; echo S=1 > .env
ok "git project: saves" '$s "$v" save start >/dev/null'
ok "git project: ignored files and secrets stay out" '! tar -tzf picky/versions/1.tgz | grep -qE "big.bin|\.env"'
echo two > a.js; echo n > new.js
ok "git project: goes back" '$s "$v" back 1 >/dev/null && [ "$(cat a.js)" = one ] && [ ! -e new.js ] && [ -f big.bin ] && [ -f .env ]'
ok "git project: a deleted tracked file comes back" 'rm a.js; $s "$v" back 1 >/dev/null && [ "$(cat a.js)" = one ]'
ok "git project: the index is untouched" '[ -z "$(git diff --name-only)" ]'
cd /; rm -rf "$t"; echo "$pass passed, $fail failed"; [ "$fail" = 0 ]
