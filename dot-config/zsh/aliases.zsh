# ---------- Tmux ---------- #

alias td="tmux new-session -A -s default"
alias tn="tmux new-session -A -s"


# ---------- Ls ---------- #

alias ll='eza -lagh --icons --group-directories-first'
# alias ll='ls -lAtrh --group-directories-first'


# ---------- Tree ---------- #

alias tree='eza --tree --icons'


# ---------- Utilities ---------- #

alias diff='diff --color=auto'
alias df='df -h'
alias grep='grep --color=auto'


# ---------- Watch progress of clangd background indexing ---------- #

alias watch-clang-index="tail -f ~/.local/state/nvim/lsp.log | rg --line-buffered backgroundIndexProgress | rg --line-buffered -o '\"kind\": \"b?e[a-z]*nd?\"|\"percentage\": [0-9]+' | awk '{print \$2}'"


# ---------- Cd to directory when starting neovim ---------- #

nvim() {
    if [ $# -eq 1 ] && [ -d "$1" ]; then
        command nvim $1 --cmd "cd $1"
    else
        command nvim "$@"
    fi
}

