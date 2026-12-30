#!/bin/sh
# Keeps versions of the app, so "the previous one was better" costs one command.
# Usage, from the project root: versions.sh save "label" | list | changed | back <number>
set -eu
dir=picky/versions
index=$dir/index.txt
[ -d picky ] || { echo "No picky folder here. Run this from the project root." >&2; exit 1; }

# Everything that belongs to the app. Secrets (.env) are never copied and never touched.
files() {
  # In a git project, git knows what belongs to it: ignored files stay out.
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    git -c core.quotepath=off ls-files -co --exclude-standard | while IFS= read -r f; do
      case $f in picky/*|.env*|*/.env*) ;; *) [ -f "$f" ] && printf './%s\n' "$f" ;; esac
    done | LC_ALL=C sort -u
    return
  fi
  find . \( -name node_modules -o -name .git -o -name .venv -o -name __pycache__ -o -name .next -o -path ./picky \) -prune \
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
  changed)
    n=$(($(wc -l < "$index" 2>/dev/null || echo 0)))
    [ "$n" -gt 0 ] || { echo "No versions yet. Save one first." >&2; exit 1; }
    # The saved version goes into a temporary folder, so that dates can't fool us.
    tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
    mkdir "$tmp/old"; tar -xzf "$dir/$n.tgz" -C "$tmp/old"
    files > "$tmp/now.files"
    LC_ALL=C comm -13 "$dir/$n.files" "$tmp/now.files" | sed 's/^/new      /'
    LC_ALL=C comm -23 "$dir/$n.files" "$tmp/now.files" | sed 's/^/deleted  /'
    LC_ALL=C comm -12 "$dir/$n.files" "$tmp/now.files" | while IFS= read -r f; do
      cmp -s "$tmp/old/$f" "$f" || printf 'changed  %s\n' "$f"
    done ;;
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
    echo 'Usage: versions.sh save "label" | list | changed | back <number>' >&2; exit 1 ;;
esac
