# dotfiles-minimal

Minimal set of Linux dotfiles meant to work both online and offline, after having manually installed the required dependencies listed below.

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
- A clipboard utility, for example xclip or xsel if you're on X, or wl-clipboard if you're on wayland

#### Optional

- clangd
- clang-format
- lua-language-server
- stylua
- bash-language-server
- shellcheck
- shfmt

### Installation

#### Online

1. Clone the repo in your home folder
2. Install the required dependencies
3. Change the values inside ```dot-config/git/config``` to reflect your github username and email
4. Optionally, install the recommended font (MesloLGS Nerd Font, you can find it under resources)
5. Make sure there are no old ```nvim```, ```zsh``` or ```tmux``` directories in your ```~/.config``` folder, and no ```nvim``` directory in ```~/.local/share``` (delete them or move them elsewhere if you have to)
6. Run ```install.sh```
7. Plugins: the first time you run zsh or neovim you will be asked if you want to install the included plugins and treesitter parsers. Tmux plugins need to be installed manually by pressing ```<prefix>I``` inside a tmux session. All plugins and treesitter parsers are installed under the dotfiles-minimal directory

#### Offline

1. Complete the whole online installation process on a machine with internet access (make sure to install all included plugins and treesitter parsers)
2. Copy over the entire ```dotfiles-minimal``` directory to the offline machine
3. Install the required dependencies on the offline machine. Most likely you'll need to download the packages elsewhere and transfer them to the offline machine like you did for the dotfiles-minimal directory
4. Go through steps 4, 5 and 6 of the online installation process

Zsh, tmux and neovim will automatically pick up the installed plugins and treesitter parsers without the need for user interaction or internet access.


