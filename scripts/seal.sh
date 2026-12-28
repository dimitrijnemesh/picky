#!/bin/sh
# Encodes the exam right after it is written, so that a search through the
# project can't show it by accident. Safe to run at any time.

dir="${CLAUDE_PROJECT_DIR:-.}/three-strangers"
plain="$dir/strangers-exam.md"
sealed="$dir/strangers-exam.sealed"

[ -s "$plain" ] || exit 0
base64 < "$plain" > "$sealed.tmp" && mv "$sealed.tmp" "$sealed" && rm -f "$plain"
