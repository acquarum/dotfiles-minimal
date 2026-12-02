# dotfiles-minimal

Minimal set of dotfiles meant to work both online and offline, after having manually installed the required dependencies listed below.

### Dependencies

#### Required

- zsh
- neovim
- nodejs
- tree-sitter-cli
- tmux
- gnu stow
- junegunn/fzf
- BurntSushi/ripgrep
- sharkdp/fd
- sharkdp/bat
- eza-community/eza
- xclip or xsel or wl-clipboard

#### Optional

- clangd
- clang-format
- lua-language-server
- stylua
- bash-language-server
- shellcheck
- shfmt

### Installation

- Clone the repo in your home folder
- Install the required dependencies
- If you plan on using git, change the values inside ```dot-config/git/config``` to reflect your github username and email
- Run ```install.sh```
- If you want, install the recommended font (MesloLGS Nerd Font, you can find it under resources)
- The first time you run zsh or neovim you will be asked if you want to install the included plugins and treesitter parsers
- Tmux plugins need to be installed manually by pressing <prefix>I inside a tmux session

