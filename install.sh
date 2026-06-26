#!/usr/bin/env bash
# Install the design-career-skills into an agent's skills directory.
# Usage:
#   ./install.sh            symlink each skill into ~/.claude/skills/
#   ./install.sh --copy     copy instead of symlink
#   SKILLS_DIR=path ./install.sh   install elsewhere (e.g. ~/.codex/skills)
set -euo pipefail

SRC="$(cd "$(dirname "$0")/skills" && pwd)"
DEST="${SKILLS_DIR:-$HOME/.claude/skills}"
MODE="${1:-symlink}"

mkdir -p "$DEST"
count=0
for dir in "$SRC"/*/; do
  name="$(basename "$dir")"
  target="$DEST/$name"
  rm -rf "$target"
  if [ "$MODE" = "--copy" ]; then
    cp -R "$dir" "$target"
  else
    ln -s "$dir" "$target"
  fi
  count=$((count + 1))
done
echo "Installed $count design-career skills into $DEST"
