#!/bin/sh
# Keeps versions of the app, so "the previous one was better" costs one command.
# Usage, from the project root: versions.sh save "label" | list | back <number>
set -eu
dir=three-strangers/versions
index=$dir/index.txt
[ -d three-strangers ] || { echo "No three-strangers folder here. Run this from the project root." >&2; exit 1; }

# Everything that belongs to the app. Secrets (.env) are never copied and never touched.
files() {
  # In a git project, git knows what belongs to it: ignored files stay out.
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    git -c core.quotepath=off ls-files -co --exclude-standard | while IFS= read -r f; do
      case $f in three-strangers/*|.env*|*/.env*) ;; *) [ -f "$f" ] && printf './%s\n' "$f" ;; esac
    done | LC_ALL=C sort -u
    return
  fi
  find . \( -name node_modules -o -name .git -o -name .venv -o -name __pycache__ -o -name .next -o -path ./three-strangers \) -prune \
    -o -type f ! -name '.env*' ! -name .DS_Store -print | LC_ALL=C sort
}

save() {
  mkdir -p "$dir"
  [ -f "$dir/.gitignore" ] || echo '*' > "$dir/.gitignore"
  touch "$index"
  n=$(($(wc -l < "$index") + 1))
  files > "$dir/$n.files"
  tar -czf "$dir/$n.tgz" -T "$dir/$n.files"
  printf '%s\t%s\t%s\n' "$n" "$(date '+%Y-%m-%d %H:%M')" "$1" >> "$index"
}

case "${1:-}" in
  save)
    save "${2:-no label}"
    echo "Saved as version $n."
    kb=$(du -k "$dir/$n.tgz" | cut -f1)
    [ "$kb" -lt 51200 ] || echo "Note: this version takes $((kb / 1024)) MB. Save only when it matters." ;;
  list)
    [ -s "$index" ] && cat "$index" || echo "No versions yet." ;;
  back)
    old=${2:-}
    case $old in ''|*[!0-9]*) echo "Which version? See: versions.sh list" >&2; exit 1 ;; esac
    [ -f "$dir/$old.tgz" ] || { echo "There is no version $old." >&2; exit 1; }
    save "before going back to $old"
    # Files that version $old didn't have. They stay in version $n.
    LC_ALL=C comm -23 "$dir/$n.files" "$dir/$old.files" | while IFS= read -r f; do rm -f -- "$f"; done
    tar -xzf "$dir/$old.tgz"
    echo "Version $old is back. The one you left is version $n." ;;
  *)
    echo 'Usage: versions.sh save "label" | list | back <number>' >&2; exit 1 ;;
esac
