# Avoid duplication of PATH elements
typeset -U PATH path

# ---------- XDG base directories ---------- #
if [[ -z "$XDG_CONFIG_HOME" ]]; then; export XDG_CONFIG_HOME="$HOME/.config"; fi
if [[ -z "$XDG_DATA_HOME" ]]; then; export XDG_DATA_HOME="$HOME/.local/share"; fi
if [[ -z "$XDG_STATE_HOME" ]]; then; export XDG_STATE_HOME="$HOME/.local/state"; fi
if [[ -z "$XDG_CACHE_HOME" ]]; then; export XDG_CACHE_HOME="$HOME/.cache"; fi
if [[ -z "$XDG_BIN_HOME" ]]; then; export XDG_BIN_HOME="$HOME/.local/bin"; fi

# ---------- Zsh directories ---------- #
export ZDOTDIR="${XDG_CONFIG_HOME:-$HOME/.config}/zsh"
