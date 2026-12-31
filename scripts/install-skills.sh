#!/usr/bin/env bash
# Install or package the kickoff skills.
#   ./scripts/install-skills.sh personal   -> copy to ~/.agents/skills, ~/.claude/skills and ~/.cursor/skills (all projects)
#   ./scripts/install-skills.sh zip        -> dist/<skill>.zip for upload to claude.ai (Settings > Capabilities > Skills)
# Inside a fork, nothing to install: Cursor reads .agents/skills/ and Claude Code reads the .claude/skills symlink.
set -euo pipefail
cd "$(dirname "$0")/.."
SKILLS_DIR=.agents/skills
case "${1:-}" in
  personal)
    for dest in "$HOME/.agents/skills" "$HOME/.claude/skills" "$HOME/.cursor/skills"; do
      mkdir -p "$dest"
      for s in "$SKILLS_DIR"/*/; do
        name=$(basename "$s")
        rm -rf "${dest:?}/$name"
        cp -R "$s" "$dest/$name"
        echo "installed $name -> $dest"
      done
    done
    ;;
  zip)
    mkdir -p dist
    for s in "$SKILLS_DIR"/*/; do
      name=$(basename "$s")
      (cd "$SKILLS_DIR" && zip -qr "../../dist/$name.zip" "$name")
      echo "dist/$name.zip"
    done
    ;;
  *)
    echo "usage: $0 personal|zip" >&2; exit 1 ;;
esac
