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
# Fonts: per-user install, no admin. Skips fonts that are already installed.
FONT_SRC="$TMP/ai-video-editing-skills-$BRANCH/fonts"
if [ -d "$FONT_SRC" ]; then
  if [ -n "${FONTS_HOME:-}" ]; then FONT_DEST="$FONTS_HOME"
  elif [ "$(uname)" = "Darwin" ]; then FONT_DEST="$HOME/Library/Fonts"
  else FONT_DEST="$HOME/.local/share/fonts/ai-video-editing"; fi
  mkdir -p "$FONT_DEST"
  added=0; skipped=0
  while IFS= read -r -d '' f; do
    n="$(basename "$f")"
    if [ -e "$FONT_DEST/$n" ] || [ -e "$HOME/Library/Fonts/$n" ] || [ -e "/Library/Fonts/$n" ] || [ -e "$HOME/.local/share/fonts/$n" ]; then
      skipped=$((skipped+1)); continue
    fi
    cp "$f" "$FONT_DEST/$n"; added=$((added+1))
  done < <(find "$FONT_SRC" -type f \( -name '*.ttf' -o -name '*.otf' \) -print0)
  if command -v fc-cache >/dev/null 2>&1 && [ -z "${FONTS_HOME:-}" ]; then fc-cache -f "$FONT_DEST" >/dev/null 2>&1 || true; fi
  echo "  fonts: $added installed, $skipped already there"
fi
echo "Done. Restart Claude so it loads the skills and fonts."