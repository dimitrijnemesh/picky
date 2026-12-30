#!/bin/sh
# PreToolUse hook. Keeps the hidden exam hidden from everyone except the
# examiner, who writes it, and the tester, who runs it.
# This stops an honest agent from peeking. It is not a safe.

input=$(cat)

# Nearly every call has nothing to do with the exam. Leave at once.
# The ending counts too, so that `cat picky/*.sealed` doesn't slip through.
case $input in
  *hidden-exam*|*picky*.sealed*) ;;
  *) exit 0 ;;
esac

flat=$(printf '%s' "$input" | tr '\n' ' ')
field() {
  printf '%s' "$flat" | sed -n 's/.*"'"$1"'"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p'
}
decide() {
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"%s","permissionDecisionReason":"%s"}}\n' "$1" "$2"
  exit 0
}

tool=$(field tool_name)
agent=$(field agent_type)

# For file tools only the path counts, not a mention inside the text.
case $tool in
  Read|Write|Edit)
    case $(field file_path) in *hidden-exam*) ;; *) exit 0 ;; esac ;;
esac

case $agent in
  picky:examiner)
    [ "$tool" = Write ] && decide allow "The examiner writes the exam."
    decide deny "The exam is sealed. Write it once, then reply." ;;
  picky:tester)
    if [ "$tool" = Bash ]; then
      case $(field command) in
        "base64 --decode < picky/hidden-exam.sealed | gunzip")
          decide allow "The tester opens the exam." ;;
      esac
    fi
    exit 0 ;;
esac

decide deny "The exam is hidden from the builder. Go on without it, and send picky:tester to run it."
