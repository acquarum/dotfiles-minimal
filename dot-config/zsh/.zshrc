# ---------- Zsh directories ---------- #

export ZPLUGINSDIR="$ZDOTDIR/plugins";
export ZCACHEDIR="$XDG_CACHE_HOME/zsh"
export ZSTATEDIR="$XDG_STATE_HOME/zsh"


# ---------- P10k instant prompt ---------- #

# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.config/zsh/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "$ZCACHEDIR/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "$ZCACHEDIR/p10k-instant-prompt-${(%):-%n}.zsh"
fi


# ---------- Shell options ---------- #

# History
HISTSIZE=10000
HISTFILE="$ZSTATEDIR/history"
SAVEHIST=$HISTSIZE
HIST_STAMPS="yyyy-mm-dd"
setopt append_history
setopt share_history
setopt hist_ignore_space
setopt hist_ignore_dups
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_find_no_dups

# Shell behaviour
setopt nobeep
setopt numeric_glob_sort

# Source global definitions if we are not in a login shell
if [[ ! -o login ]]; then
	if [ -f /etc/profile ]; then
		. /etc/profile
	fi
fi


# ---------- User path ---------- #

export path=($XDG_BIN_HOME $path)


# ---------- Editor ---------- #

export SUDO_EDITOR=nvim
export EDITOR=nvim
export VISUAL=nvim


# ---------- Pager ---------- #

export MANPAGER="sh -c 'sed -u -e \"s/\\x1B\[[0-9;]*m//g; s/.\\x08//g\" | bat -p -lman'"


# ---------- Fzf ---------- #

source "$ZDOTDIR/fzf.zsh"


# ---------- Aliases ---------- #

source "$ZDOTDIR/aliases.zsh"


# ---------- Plugins ---------- #

source "$ZDOTDIR/plugins.zsh"


# ---------- Completion ---------- #

# Add user defined completion definitions to zsh search path
fpath=("$ZDOTDIR/zfunctions" $fpath)

autoload -Uz compinit; compinit -d "$ZCACHEDIR/zcompdump"
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

