#!/usr/bin/env bash
set -euo pipefail
mkdir -p "$HOME/Applications"
# Always fetch latest release
if command -v gh >/dev/null 2>&1; then
  rm -f "$HOME"/Applications/t3code*.AppImage
  gh release download --repo pingdotgg/t3code --pattern '*.AppImage' --dir "$HOME/Applications" || true
fi
chmod +x "$HOME"/Applications/*.AppImage 2>/dev/null || true
echo "t3code (latest) installed."
