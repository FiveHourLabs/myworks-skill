#!/bin/sh
set -eu

REPOSITORY="https://codeload.github.com/FiveHourLabs/myworks-skill/tar.gz/refs/heads/main"
AGENT="codex"
ASSUME_YES=0

usage() {
  cat <<'EOF'
MyWorks Skill installer

Usage:
  sh install.sh [--agent codex|claude-code] [--yes]

This installer uses curl and tar only. It does not require Node.js, npm, npx or Git.
EOF
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --agent)
      [ "$#" -ge 2 ] || { echo "Missing value for --agent" >&2; exit 2; }
      AGENT="$2"
      shift 2
      ;;
    --yes|-y)
      ASSUME_YES=1
      shift
      ;;
    --help|-h)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage >&2
      exit 2
      ;;
  esac
done

case "$AGENT" in
  codex)
    TARGET="$HOME/.agents/skills/myworks"
    ;;
  claude|claude-code)
    TARGET="$HOME/.claude/skills/myworks"
    ;;
  *)
    echo "Unsupported agent '$AGENT'. Use codex or claude-code." >&2
    exit 2
    ;;
esac

command -v curl >/dev/null 2>&1 || { echo "curl is required." >&2; exit 1; }
command -v tar >/dev/null 2>&1 || { echo "tar is required." >&2; exit 1; }

TEMP_ROOT=$(mktemp -d "${TMPDIR:-/tmp}/myworks-install.XXXXXX")
cleanup() {
  rm -rf "$TEMP_ROOT"
}
trap cleanup EXIT INT TERM

ARCHIVE="$TEMP_ROOT/myworks.tar.gz"
echo "Downloading MyWorks Skill from FiveHourLabs/myworks-skill"
curl --fail --location --proto '=https' --tlsv1.2 --silent --show-error "$REPOSITORY" -o "$ARCHIVE"
tar -xzf "$ARCHIVE" -C "$TEMP_ROOT"

SOURCE=$(find "$TEMP_ROOT" -mindepth 1 -maxdepth 1 -type d -name 'myworks-skill-*' -print -quit)
[ -n "$SOURCE" ] || { echo "The downloaded archive has an unexpected layout." >&2; exit 1; }
SOURCE="$SOURCE/skills/myworks"
[ -f "$SOURCE/SKILL.md" ] || { echo "The downloaded archive does not contain skills/myworks/SKILL.md." >&2; exit 1; }

if [ -e "$TARGET" ] || [ -L "$TARGET" ]; then
  if [ "$ASSUME_YES" -ne 1 ]; then
    if [ ! -t 0 ]; then
      echo "MyWorks is already installed at $TARGET. Re-run with --yes to replace it." >&2
      exit 2
    fi
    printf "Replace the existing MyWorks Skill at %s? [y/N] " "$TARGET"
    read -r ANSWER
    case "$ANSWER" in
      y|Y|yes|YES) ;;
      *) echo "Installation cancelled."; exit 0 ;;
    esac
  fi
fi

mkdir -p "$(dirname "$TARGET")"
STAGING="$TEMP_ROOT/staging"
mkdir -p "$STAGING"
cp -R "$SOURCE/." "$STAGING/"

if [ -e "$TARGET" ] || [ -L "$TARGET" ]; then
  BACKUP="$TARGET.backup.$(date +%Y%m%d%H%M%S)"
  mv "$TARGET" "$BACKUP"
  echo "Previous installation backed up to $BACKUP"
fi
mv "$STAGING" "$TARGET"

echo "Installed MyWorks Skill for $AGENT at $TARGET"
echo 'Restart the client, then use $myworks in Codex or /myworks in Claude Code.'
