#!/usr/bin/env bash
# Install the design-career-skills into an agent's skills directory.
# Usage:
#   ./install.sh            symlink each skill into ~/.claude/skills/
#   ./install.sh --copy     copy instead of symlink
#   ./install.sh --force    overwrite a same-named skill that isn't ours (default: skip + warn)
#   SKILLS_DIR=path ./install.sh   install elsewhere (e.g. ~/.codex/skills)
#
# Safety: this script NEVER deletes an existing skill directory that it did not
# create. It only refreshes its own symlinks. A real directory or a foreign
# symlink with the same name is skipped with a warning unless you pass --force.
set -euo pipefail

SRC="$(cd "$(dirname "$0")/skills" && pwd)"
DEST="${SKILLS_DIR:-$HOME/.claude/skills}"

MODE="symlink"
FORCE=0
for arg in "$@"; do
  case "$arg" in
    --copy) MODE="copy" ;;
    --force) FORCE=1 ;;
    -h|--help) sed -n '2,9p' "$0"; exit 0 ;;
    *) echo "unknown option: $arg" >&2; exit 2 ;;
  esac
done

mkdir -p "$DEST"
installed=0
skipped=0
for dir in "$SRC"/*/; do
  name="$(basename "$dir")"
  target="$DEST/$name"

  if [ -L "$target" ]; then
    # Existing symlink — refresh only if it already points back into our repo.
    link="$(readlink "$target")"
    case "$link" in
      "$SRC"/*) rm -f "$target" ;;
      *)
        if [ "$FORCE" = "1" ]; then rm -f "$target"
        else echo "skip $name: symlink points elsewhere ($link) — use --force"; skipped=$((skipped+1)); continue; fi ;;
    esac
  elif [ -e "$target" ]; then
    # A real file/directory lives here (likely someone else's skill). Never delete it silently.
    if [ "$FORCE" = "1" ]; then rm -rf "$target"
    else echo "skip $name: a skill already exists at $target — use --force to overwrite"; skipped=$((skipped+1)); continue; fi
  fi

  if [ "$MODE" = "copy" ]; then cp -R "$dir" "$target"; else ln -s "$dir" "$target"; fi
  installed=$((installed + 1))
done

msg="Installed $installed design-career skills into $DEST"
[ "$skipped" -gt 0 ] && msg="$msg (skipped $skipped)"
echo "$msg"
