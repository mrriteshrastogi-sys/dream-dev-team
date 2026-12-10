#!/usr/bin/env bash
# Install the Dream Dev Team into a project or into your user-level Claude Code folder.
#
#   scripts/install.sh project /path/to/your/project   # team + templates for one project
#   scripts/install.sh user                            # team for all projects (~/.claude)
#
# Existing files are never overwritten; the script reports what it skipped.
set -euo pipefail

HERE="$(cd "$(dirname "$0")/.." && pwd)"
MODE="${1:-}"

copy() {  # copy src to dest unless dest exists
  local src="$1" dest="$2"
  if [ -e "$dest" ]; then echo "  skipped (exists): $dest"; return; fi
  mkdir -p "$(dirname "$dest")"; cp "$src" "$dest"; echo "  added: $dest"
}

case "$MODE" in
  project)
    TARGET="${2:?usage: install.sh project /path/to/project}"
    TARGET="$(cd "$TARGET" && pwd)"
    echo "Installing into $TARGET"
    for f in "$HERE"/agents/*.md;   do copy "$f" "$TARGET/.claude/agents/$(basename "$f")"; done
    for f in "$HERE"/commands/*.md; do copy "$f" "$TARGET/.claude/commands/$(basename "$f")"; done
    copy "$HERE/TEAM.md" "$TARGET/.claude/TEAM.md"
    copy "$HERE/templates/project/.claude/settings.json" "$TARGET/.claude/settings.json"
    copy "$HERE/templates/project/CLAUDE.md" "$TARGET/CLAUDE.md"
    copy "$HERE/templates/project/.mcp.json.example" "$TARGET/.mcp.json.example"
    echo "Next: fill in the TODOs in $TARGET/CLAUDE.md, and add .mcp.json to that project's .gitignore if you create one."
    ;;
  user)
    echo "Installing into $HOME/.claude"
    for f in "$HERE"/agents/*.md;   do copy "$f" "$HOME/.claude/agents/$(basename "$f")"; done
    for f in "$HERE"/commands/*.md; do copy "$f" "$HOME/.claude/commands/$(basename "$f")"; done
    copy "$HERE/TEAM.md" "$HOME/.claude/TEAM.md"
    echo "Tip: per-project guardrails live in templates/project/ — copy them into each project."
    ;;
  *)
    sed -n '2,7p' "$0"; exit 1 ;;
esac
echo "Done. Run /agents in Claude Code to check the team is listed."
