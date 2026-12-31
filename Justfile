default:
    @just --list

stow:
    stow -t ~ bash zsh ghostty voxtype nvim

unstow:
    stow -D -t ~ bash zsh ghostty voxtype nvim

brew:
    brew bundle --file=homebrew/Brewfile

flatpak:
    while read -r app; do [ -z "$app" ] && continue; flatpak install -y flathub "$app"; done < flatpak/apps.txt
