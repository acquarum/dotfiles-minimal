# ---------- Install plugin to directory ---------- #
# Args:
#	- $1: github username of the plugin creator
#	- $2: name of the repository
#	- $3: Path to the parent directory where the plugin will be cloned
plugin_install () {
	local plugin_path="${3}/${2}"
	local plugin_url="https://github.com/${1}/${2}"
	mkdir -p "${3}"
	echo "Installing plugin ${plugin_url} at ${3}..."
	git clone --depth=1 "${plugin_url}" "$plugin_path" \
		|| { echo "ERROR: failed to install plugin ${plugin_url}" >&2; return 1; }
	return 0
}


# ---------- Update all plugins in directory ---------- #
# Args:
#	- $1: Path to the parent direcotory of the plugins
plugins_update () {
	local dir
	for dir in "${1}"/*/; do
		echo "Updating plugin ${dir:t}..."
		git -C "$dir" pull --ff-only \
			|| { echo "ERROR: failed to update plugin ${dir:t}" >&2; return 1; }
	done
	return 0
}


# ---------- Prompt user to install plugin to directory ---------- #
# Args:
#	- $1: github username of the plugin creator
#	- $2: name of the repository
#	- $3: Path to the directory where the plugin will be cloned
prompt_plugin_install () {
	local plugin_path="${3}/${2}"
	local plugin_url="https://github.com/${1}/${2}"
	while true; do
		echo -n "Install plugin ${plugin_url} at ${plugin_path} [y/n/c]? "
		read answer
		case $answer in
			[Yy]* )
				mkdir -p "${3}"
				echo "Installing plugin ${plugin_url} at ${3}..."
				git clone --depth=1 "${plugin_url}" "$plugin_path" \
					|| { echo "ERROR: failed to install plugin ${plugin_url}" >&2; return 1; }
				return 0
				break;;
			[Nn]* ) echo "Skip installing plugin ${plugin_url}..."; return 1;;
			[Cc]* ) echo "Quitting..."; return 1;;
			* ) echo "Please answer y (yes), n (no), or c (cancel)." ;;
		esac
	done
}


# ---------- Prompt the user to update all plugins in directory ---------- #
# Args:
#	- $1: Path to the parent direcotory of the plugins
prompt_plugins_update () {
	local dir
	for dir in "${1}"/*/; do
		while true; do
			echo -n "Update plugin ${dir:t} [y/n/c]? "
			read answer
			case $answer in
				[Yy]* )
					echo "Updating plugin ${dir:t}..."
					git -C "$dir" pull --ff-only \
						|| { echo "ERROR: failed to update plugin ${dir:t}" >&2; return 1; }
					return 0
					break;;
				[Nn]* ) echo "Skip updating plugin ${dir:t}..."; return 1;;
				[Cc]* ) echo "Quitting..."; return 1;;
				* ) echo "Please answer y (yes), n (no), or c (cancel)." ;;
			esac
		done
	done
	return 0
}

