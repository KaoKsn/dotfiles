#!/usr/bin/env bash

# A simple script to place configuration files in their desired places.

# This script is intended to be run after you have cloned this repo.

# NOTE: This is intended to be a one off script. Run it once. Rerun only if a significant new change was introduced.

# NOTE: It is upto you that you have the required programs installed.
# zoxide, neovim, kitty, yazi, and optionally tmux.

set -euo pipefail

package_list=(zoxide neovim kitty yazi)

setup() {
	local dotfiles_dir f name target
	dotfiles_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
	echo "Checking out: $dotfiles_dir"

	mkdir -p "$HOME/.config" "$HOME/.config/env"

	# Linking helper scripts.
	for f in "$dotfiles_dir"/env/bin/*; do
		[[ -f "$f" ]] || continue
		chmod +x "$f"
		sudo ln -sf "$f" "/usr/local/bin/${f##*/}"
	done

	# Symlink kitty, nvim, tmux, yazi, etc. into ~/.config
	for f in "$dotfiles_dir"/.config/*; do
		[[ -e "$f" ]] || continue
		name=${f##*/}
		target="$HOME/.config/$name"

		if [[ -e "$target" && ! -L "$target" ]]; then
			printf 'Skipping existing config (back it up or move it first): %s\n' "$target" >&2
			continue
		fi

		ln -sfn "$f" "$target"
	done

	# env/bin/ls script expects this path
	target="$HOME/.config/env/dircolors"
	if [[ -e "$target" && ! -L "$target" ]]; then
		printf 'Skipping existing file (back it up or move it first): %s\n' "$target" >&2
	else
		ln -sfn "$dotfiles_dir/env/dircolors" "$target"
	fi
}

install_packages() {
	case "$pm" in
	apt)
		sudo apt-get update
		sudo apt-get install -y "${package_list[@]}"
		;;
	dnf)
		sudo dnf install -y "${package_list[@]}"
		;;
	pacman)
		sudo pacman -Syu --needed "${package_list[@]}"
		;;
	esac
}

# Read package manager name passed.
case "${1:-}" in
apt | dnf | pacman)
	pm=$1
	;;
*)
	printf 'Usage: %s {apt|dnf|pacman}\n' "$0" >&2
	exit 2
	;;
esac

# Ask Installation before setup.
read -r -p "Install packages with $pm? (y/N): " choice
case "$choice" in
y)
	install_packages
	;;
*)
	echo "Skipping package installation."
	;;
esac

setup
