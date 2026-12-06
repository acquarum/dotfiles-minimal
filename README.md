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

1. Clone the repo in your home folder
2. Install the required dependencies
3. If you plan on using git, change the values inside ```dot-config/git/config``` to reflect your github username and email
4. If you want, install the recommended font (MesloLGS Nerd Font, you can find it under resources)
5. Run ```install.sh```

The first time you run zsh or neovim you will be asked if you want to install the included plugins and treesitter parsers. Tmux plugins need to be installed manually by pressing <prefix>I inside a tmux session.

To use these dotfiles on a machine with no internet access copy over the dotfiles-minimal directory from another machine and then go through steps 2 to 5 of the installation process.
