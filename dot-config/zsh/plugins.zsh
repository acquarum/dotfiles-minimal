source "$ZDOTDIR/functions.zsh"


# ---------- Powerlevel10k prompt ---------- #

if [ -d $ZPLUGINSDIR/powerlevel10k ] || prompt_plugin_install romkatv powerlevel10k $ZPLUGINSDIR; then
	# Covenient fix to change p10k cache folder to $ZCACHEDIR/zsh
	() {
	  local XDG_CACHE_HOME=${ZCACHEDIR:-$HOME/.cache}
	  source "$ZPLUGINSDIR/powerlevel10k/powerlevel10k.zsh-theme"
	  if [[ -f "$ZDOTDIR/.p10k.zsh" ]]; then
		source "$ZDOTDIR/.p10k.zsh"
	  fi
	}
fi


# ---------- Fish-like autosuggestions ---------- #

if [ -d $ZPLUGINSDIR/zsh-autosuggestions ] || prompt_plugin_install zsh-users zsh-autosuggestions $ZPLUGINSDIR; then
	source "$ZPLUGINSDIR/zsh-autosuggestions/zsh-autosuggestions.plugin.zsh"
fi


# ---------- Better vi mode ---------- #

if [ -d $ZPLUGINSDIR/zsh-vi-mode ] || prompt_plugin_install jeffreytse zsh-vi-mode $ZPLUGINSDIR; then
	source "$ZPLUGINSDIR/zsh-vi-mode/zsh-vi-mode.plugin.zsh"

	# Enable yanking to system clipboard and pasting with gp/gP
	ZVM_SYSTEM_CLIPBOARD_ENABLED=true
	# Always starting with insert mode for each command line
	ZVM_LINE_INIT_MODE=$ZVM_MODE_LAST

	# zsh-vi-mode resets all bindings on init, so custom bindings
	# must be registered via this hook to survive.
	zvm_after_init() {
		bindkey '^Y' autosuggest-accept
		bindkey '^W' forward-word
	}
fi


# ---------- Completion definitions for most well-known tools ---------- #

if [ -d $ZPLUGINSDIR/zsh-completions ] || prompt_plugin_install zsh-users zsh-completions $ZPLUGINSDIR; then
	fpath+="$ZPLUGINSDIR/zsh-completions/src"
fi


# ---------- Syntax highlighting ---------- #

# Has to be loaded after all other plugins
if [ -d $ZPLUGINSDIR/zsh-syntax-highlighting ] || prompt_plugin_install zsh-users zsh-syntax-highlighting $ZPLUGINSDIR; then
	source "$ZPLUGINSDIR/zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh"
fi
