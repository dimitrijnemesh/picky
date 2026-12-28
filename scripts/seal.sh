#!/bin/sh
# Packs the exam right after it is written, so that nobody reads it by accident.
# Packed and not only encoded, because a model can partly read plain base64.
# Safe to run at any time.

dir="${CLAUDE_PROJECT_DIR:-.}/three-strangers"
plain="$dir/strangers-exam.md"
sealed="$dir/strangers-exam.sealed"

[ -s "$plain" ] || exit 0
gzip -c < "$plain" | base64 > "$sealed.tmp" && [ -s "$sealed.tmp" ] && mv "$sealed.tmp" "$sealed" && rm -f "$plain"
