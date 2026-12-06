source "$ZDOTDIR/functions.zsh"

# ---------- Pure prompt ---------- #
if [ -d $ZPLUGINSDIR/pure ] || prompt_plugin_install sindresorhus pure $ZPLUGINSDIR; then
	fpath+=("$ZPLUGINSDIR/pure")

	autoload -U promptinit; promptinit

	# Pure options
	PURE_GIT_UNTRACKED_DIRTY=0
	PURE_GIT_PULL=0
	zstyle :prompt:pure:git:dirty detailed yes
	zstyle :prompt:pure:environment:nix-shell show no
	zstyle :prompt:pure:git:stash show yes

	# Pure colors
	local magenta="#FF6AC1"
	local red="#FF5C57"
	zstyle :prompt:pure:prompt:success color "$magenta"
	zstyle :prompt:pure:prompt:error color "$red"
	zstyle :prompt:pure:suspended_jobs color "$red"
	zstyle :prompt:pure:git:branch:cached color "$red"

	prompt pure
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


# ---------- Syntax highlighting ---------- #

# Has to be loaded after all other plugins
if [ -d $ZPLUGINSDIR/zsh-syntax-highlighting ] || prompt_plugin_install zsh-users zsh-syntax-highlighting $ZPLUGINSDIR; then
	source "$ZPLUGINSDIR/zsh-syntax-highlighting/zsh-syntax-highlighting.plugin.zsh"
fi
