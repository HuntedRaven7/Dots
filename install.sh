#!/usr/bin/env bash
set -euo pipefail
DOTS_DIR="$(cd "$(dirname "$0")" && pwd)"

# Homebrew bundle
if command -v brew >/dev/null 2>&1; then
  brew bundle --file="$DOTS_DIR/homebrew/Brewfile"
fi

# GNU Stow: symlink each package into $HOME
if command -v stow >/dev/null 2>&1; then
  cd "$DOTS_DIR"
  for pkg in bash zsh ghostty voxtype nvim herdr herdr-app zed btop git mise starship; do
    stow -t "$HOME" "$pkg"
  done
  cd - >/dev/null
fi

# Lima
if command -v limactl >/dev/null 2>&1; then
  limactl start --name=docker "$DOTS_DIR/lima/docker.yaml" || true
fi

# Flatpaks
if command -v flatpak >/dev/null 2>&1; then
  while read -r app; do
    case "$app" in ""|\#*) continue ;; esac
    flatpak install -y flathub "$app" || true
  done < "$DOTS_DIR/flatpak/apps.txt"
fi

bash "$DOTS_DIR/scripts/install-t3code.sh"

curl -fsSL https://cli.kiro.dev/install | bash || echo "warning: Kiro install failed" >&2

echo "Dots installed."
