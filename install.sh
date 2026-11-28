#!/usr/bin/env bash

set -o errexit
set -o nounset
set -o pipefail
if [[ "${TRACE-0}" == "1" ]]; then
	set -o xtrace
fi

dot_dir=$(realpath "$(dirname "$0")")

cd "$dot_dir"

# Create xdg base directories if they don't exist yet
mkdir -p "$HOME/.config"
mkdir -p "$HOME/.local/share"
mkdir -p "$HOME/.local/state"
mkdir -p "$HOME/.cache"
mkdir -p "$HOME/.local/bin"

# Create directories needed by zsh
mkdir -p "$HOME/.local/state/zsh"
mkdir -p "$HOME/.cache/zsh"

# Create directories needed by neovim
mkdir -p "$HOME/.local/share/nvim/site/pack/core"
mkdir -p "./dot-local/share/nvim/site/pack/core/opt"

# Install dotfiles
stow --dotfiles .
