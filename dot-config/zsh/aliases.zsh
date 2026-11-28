### ALIASES ###

# Tmux
alias td="tmux new-session -A -s default"
alias tn="tmux new-session -A -s"

# Better ls
alias ll='eza -lagh --icons --group-directories-first'
# alias ll='ls -lAtrh --group-directories-first'

# Tree view
alias tree='eza --tree --icons'

# Core utilities
alias diff='diff --color=auto'
alias df='df -h'
alias grep='grep --color=auto'

alias watch-clang-index="tail -f ~/.local/state/nvim/lsp.log | rg --line-buffered backgroundIndexProgress | rg --line-buffered -o '\"kind\": \"b?e[a-z]*nd?\"|\"percentage\": [0-9]+' | awk '{print \$2}'"

nvim() {
    if [ $# -eq 1 ] && [ -d "$1" ]; then
        command nvim $1 --cmd "cd $1"
    else
        command nvim "$@"
    fi
}
