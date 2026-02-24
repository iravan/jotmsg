#!/bin/sh
# Generate Alternate@2x.png (120x120) and Alternate@3x.png (180x180)
# from a single source image in assets/icon/ (e.g. Alternate.png, 1024x1024).
#
# Usage: from project root:
#   ./assets/icon/generate_alternate_icons.sh Alternate
#   ./assets/icon/generate_alternate_icons.sh Alternate2
#
# Creates: assets/icon/Alternate@2x.png, assets/icon/Alternate@3x.png

set -e
NAME="$1"
if [ -z "$NAME" ]; then
  echo "Usage: $0 <icon_name>" >&2
  echo "Example: $0 Alternate   or   $0 app_icon_2.png" >&2
  echo "Expects assets/icon/<name>.png (1024x1024) to exist." >&2
  exit 1
fi

# Strip .png if user passed e.g. app_icon_2.png
case "$NAME" in
  *.png) NAME="${NAME%.png}" ;;
esac

# Script may be run from project root or from assets/icon
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ICON_DIR="$SCRIPT_DIR"
SRC="$ICON_DIR/${NAME}.png"

if [ ! -f "$SRC" ]; then
  echo "Error: $SRC not found. Create a 1024x1024 PNG first." >&2
  exit 1
fi

# Prefer ImageMagick (convert), fall back to macOS sips
if command -v convert >/dev/null 2>&1; then
  convert "$SRC" -resize 120x120 "$ICON_DIR/${NAME}@2x.png"
  convert "$SRC" -resize 180x180 "$ICON_DIR/${NAME}@3x.png"
  echo "Created ${NAME}@2x.png (120x120) and ${NAME}@3x.png (180x180)"
elif command -v sips >/dev/null 2>&1; then
  sips -z 120 120 "$SRC" --out "$ICON_DIR/${NAME}@2x.png"
  sips -z 180 180 "$SRC" --out "$ICON_DIR/${NAME}@3x.png"
  echo "Created ${NAME}@2x.png (120x120) and ${NAME}@3x.png (180x180)"
else
  echo "Error: need ImageMagick (convert) or macOS (sips). Install with: brew install imagemagick" >&2
  exit 1
fi
