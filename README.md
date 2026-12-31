# Dots
My Dotfiles safe from others opinions.

## Layout
- `homebrew/Brewfile` - Homebrew bundle (agentic + CLI tools)
- `lima/docker.yaml` - Lima VM config for Docker
- `docker/docker-compose.yml` - dev container
- `bash/.bashrc`, `zsh/.zshrc` - shell configs
- `install.sh` - bootstrap

## Stow
Packages are stow-compatible: `stow -t ~ bash zsh ghostty`
