#!/usr/bin/env bash
# Installs the PromptCraft skill for Claude Code by symlinking it into ~/.claude/skills.
# Edits in this repo take effect immediately: no reinstall needed.
set -euo pipefail

SRC="$(cd "$(dirname "$0")" && pwd)/skill/promptcraft"
DEST_DIR="$HOME/.claude/skills"
DEST="$DEST_DIR/promptcraft"

mkdir -p "$DEST_DIR"

if [ -e "$DEST" ] && [ ! -L "$DEST" ]; then
  echo "Error: $DEST exists and is not a symlink. Move it away first." >&2
  exit 1
fi

ln -sfn "$SRC" "$DEST"
echo "Installed: $DEST -> $SRC"
echo "Start a new Claude Code session and type: /promptcraft <what you want>"
