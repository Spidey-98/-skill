#!/usr/bin/env bash
# Install yangzai-skill into a local agent skills directory.
#   curl -fsSL .../install.sh | bash
#   ./install.sh --dir ~/.claude/skills
set -euo pipefail

REPO="Spidey-98/yangzai-skill"
BRANCH="main"
TARGET_DIR="${HOME}/.dsh/skills"

while [ $# -gt 0 ]; do
  case "$1" in
    --dir) TARGET_DIR="$2"; shift 2 ;;
    --dir=*) TARGET_DIR="${1#*=}"; shift ;;
    -h|--help) echo "usage: install.sh [--dir <skills-dir>]"; exit 0 ;;
    *) echo "unknown arg: $1"; exit 2 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || true)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if [ -n "${SCRIPT_DIR:-}" ] && [ -f "$SCRIPT_DIR/skills/yangzai-skill/SKILL.md" ]; then
  SRC="$SCRIPT_DIR/skills/yangzai-skill"
else
  echo "downloading $REPO@$BRANCH ..."
  curl -fsSL "https://codeload.github.com/${REPO}/tar.gz/refs/heads/${BRANCH}" -o "$TMP/repo.tar.gz"
  tar -xzf "$TMP/repo.tar.gz" -C "$TMP"
  SRC="$(find "$TMP" -maxdepth 3 -type d -path '*/skills/yangzai-skill' | head -1)"
  [ -n "$SRC" ] || { echo "could not find skills/yangzai-skill in archive"; exit 1; }
fi

mkdir -p "$TARGET_DIR"
rm -rf "$TARGET_DIR/yangzai-skill"
cp -R "$SRC" "$TARGET_DIR/yangzai-skill"

echo "installed -> $TARGET_DIR/yangzai-skill"
echo "next: open references/01-profile.md and fill in your own profile."
