#!/usr/bin/env bash
# One-click install of the AI video editing skills (macOS / Linux).
#   curl -fsSL https://raw.githubusercontent.com/push-on/ai-video-editing-skills/main/install.sh | bash
set -euo pipefail
REPO="push-on/ai-video-editing-skills"
BRANCH="main"
BASE="${SKILLS_HOME:-$HOME}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Downloading the skills..."
curl -fsSL "https://github.com/$REPO/archive/refs/heads/$BRANCH.tar.gz" | tar -xz -C "$TMP"
SRC="$TMP/ai-video-editing-skills-$BRANCH/skills"
STAMP="$(date +%Y%m%d-%H%M%S)"

install_to() {
  local dest="$1" backups
  backups="$(dirname "$dest")/skill-backups"
  mkdir -p "$dest"
  for s in "$SRC"/*/; do
    local n
    n="$(basename "$s")"
    if [ -d "$dest/$n" ]; then
      mkdir -p "$backups"
      mv "$dest/$n" "$backups/$n-$STAMP"
      echo "  older $n moved to $backups/$n-$STAMP"
    fi
    cp -R "$s" "$dest/$n"
    echo "  installed $n -> $dest/$n"
  done
}

install_to "$BASE/.claude/skills"
if [ -d "$BASE/.codex" ]; then install_to "$BASE/.codex/skills"; fi
if [ -d "$BASE/.gemini" ]; then install_to "$BASE/.gemini/skills"; fi
echo "Done. Restart Claude so it loads the skills."