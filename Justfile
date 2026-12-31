default:
    @just --list

# Everything: brew bundle, stow, Lima, Flatpaks, t3code, Kiro, keybinds
setup-all: brew stow lima flatpak t3 kiro keybinds
    @echo "Dots setup complete."

stow:
    command -v stow >/dev/null 2>&1 && stow -t ~ bash zsh ghostty voxtype nvim herdr herdr-app zed btop git mise starship || echo "stow not found, skipping"

unstow:
    stow -D -t ~ bash zsh ghostty voxtype nvim herdr herdr-app zed btop git mise starship

brew:
    command -v brew >/dev/null 2>&1 && brew bundle --file=homebrew/Brewfile || echo "brew not found, skipping"

flatpak:
    command -v flatpak >/dev/null 2>&1 && while read -r app; do case "$app" in ""|\#*) continue;; esac; flatpak install -y flathub "$app" || true; done < flatpak/apps.txt || echo "flatpak not found, skipping"

lima:
    command -v limactl >/dev/null 2>&1 && limactl start --name=docker lima/docker.yaml || echo "limactl not found or Lima already running, skipping"

t3:
    bash scripts/install-t3code.sh

kiro:
    curl -fsSL https://cli.kiro.dev/install | bash || echo "warning: Kiro install failed"

keybinds:
    command -v gsettings >/dev/null 2>&1 && bash scripts/gnome-keybinds.sh || echo "gsettings not found, skipping"

validate:
    bash scripts/validate.sh
