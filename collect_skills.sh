#!/bin/bash
set -euo pipefail

SKILLS_DIR="./skills"
mkdir -p "$SKILLS_DIR"

is_valid_skill_dir() {
  [ -d "$1" ] && [ -f "$1/SKILL.md" ]
}

for path in "$@"; do
  # Resolve to absolute path
  resolved=$(realpath -e "$path" 2>/dev/null) || continue

  if [ -f "$resolved" ] && [ "$(basename "$resolved")" = "SKILL.md" ]; then
    dest=$(dirname "$resolved")
    ln -srfnv "$dest" "$SKILLS_DIR/$(basename "$dest")"
  elif is_valid_skill_dir "$resolved"; then
    ln -srfnv "$resolved" "$SKILLS_DIR/$(basename "$resolved")"
  elif [ -d "$resolved" ]; then
    for sub in "$resolved"/*/; do
      sub="${sub%/}"
      [ -d "$sub" ] || continue
      if is_valid_skill_dir "$sub"; then
        ln -srfnv "$sub" "$SKILLS_DIR/$(basename "$sub")"
      fi
    done
  fi
done
