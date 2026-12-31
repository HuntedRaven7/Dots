default:
    @just --list

stow:
    stow -t ~ bash zsh ghostty voxtype nvim herdr herdr-app zed btop git mise starship

unstow:
    stow -D -t ~ bash zsh ghostty voxtype nvim herdr herdr-app zed btop git mise starship

brew:
    brew bundle --file=homebrew/Brewfile

flatpak:
    while read -r app; do case "$app" in ""|\#*) continue;; esac; flatpak install -y flathub "$app"; done < flatpak/apps.txt
