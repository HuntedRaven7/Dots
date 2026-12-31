# Dots
My Dotfiles safe from others opinions.

## Layout
- `homebrew/Brewfile` - Homebrew bundle (agentic + CLI tools)
- `lima/docker.yaml` - Lima VM config for Docker
- `docker/docker-compose.yml` - dev container
- `bash/.bashrc`, `zsh/.zshrc` - shell configs
- `mise/.config/mise/config.toml`, `starship/.config/starship.toml` - tool configs
- `install.sh` - bootstrap

## Stow
Packages are stow-compatible: `stow -t ~ bash zsh ghostty voxtype nvim herdr herdr-app zed btop git mise starship`

## Setup
`just setup-all` — brew bundle, stow, Lima, Flatpaks, t3code, Kiro, and GNOME keybinds.
