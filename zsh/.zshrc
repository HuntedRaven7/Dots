# ~/.zshrc for dots
export EDITOR=nvim
export VISUAL=nvim
export LANG=en_US.UTF-8

HISTSIZE=100000
SAVEHIST=200000
HISTFILE=~/.zsh_history
setopt SHARE_HISTORY HIST_IGNORE_DUPS HIST_IGNORE_SPACE

alias ls='eza --icons' 2>/dev/null || alias ls='ls --color=auto'
alias ll='ls -la'
alias la='ls -A'
alias grep='grep --color=auto'
alias cat='bat --paging=never' 2>/dev/null || true
alias g='git'
alias dc='docker compose'

eval "$(starship init zsh)" 2>/dev/null || true
eval "$(zoxide init zsh)" 2>/dev/null || true
eval "$(atuin init zsh)" 2>/dev/null || true
[ -f /usr/share/doc/fzf/examples/key-bindings.zsh ] && source /usr/share/doc/fzf/examples/key-bindings.zsh
[ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ] && source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ] && source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

export PATH="/opt/homebrew/bin:/home/linuxbrew/.linuxbrew/bin:$HOME/.local/bin:$HOME/bin:$PATH"

# Rust tool replacements
alias ls='eza --icons'
alias cat='bat --paging=never'
alias grep='rg'
alias find='fd'
alias ps='procs'
alias du='dust'
alias df='duf'
alias top='btm'
alias man='tldr'


# kubestellar/kubectl aliases
alias k="kubectl"
alias kx="kubectx"
alias kn="kubens"
