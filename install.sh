#!/usr/bin/env bash
# Installs bd-dev-skills globally (all projects) or into the current project.
# Usage:  ./install.sh            -> global (~/.claude)
#         ./install.sh --project  -> current directory's .claude
set -e
SRC="$(cd "$(dirname "$0")" && pwd)/.claude"
if [ "$1" = "--project" ]; then DEST="$PWD/.claude"; else DEST="$HOME/.claude"; fi
mkdir -p "$DEST/skills" "$DEST/commands"
cp -r "$SRC/skills/." "$DEST/skills/"
cp -r "$SRC/commands/." "$DEST/commands/"
echo "Installed to $DEST"
echo "Restart Claude Code, then try: /bn-explain or /bd-release-check"
