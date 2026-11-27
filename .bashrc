#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

HISTTIMEFORMAT="[%Y-%m-%d] [%T]  "
# Don't record commands that start with a space.
HISTCONTROL=ignoreboth
HISTIGNORE='clear'

# Core aliases
alias gcc='/usr/bin/gcc -std=c11 -pedantic -Wall -Wextra -Wundef -Wshadow -Wconversion -g -O2'
alias g++='/usr/bin/g++ -pedantic -Wall -Wextra -Wundef -Wshadow -Wconversion -g -O2'
alias grep='grep --color=auto'
# Use the custom wrapper
alias ll='/usr/local/bin/ls -lFh'
alias la='/usr/local/bin/ls -Fah'
alias lla='/usr/local/bin/ls ls -lFah'
alias curl='curl -sS'
alias ncli='nmcli'
alias ping='ping -c3 ping.archlinux.org'
alias sl=ls

if [ -f /usr/bin/zoxide ]; then
	alias cd=z
	eval "$(zoxide init bash)"
fi

if command -v nvim >/dev/null 2>&1; then
	alias vim='/usr/bin/nvim'
elif command -v vim >/dev/null 2>&1; then
	alias vi='/usr/bin/vim'
fi

# Safety aliases.
if [ -f /usr/bin/trash ]; then
	alias rm='trash -v'
else
	echo "Consider installing a recycle bin!"
	alias rm='rm -i'
fi
alias cp='cp -iv'
alias mv='mv -iv'

# Application aliases.
alias ts='/usr/bin/tailscale'
alias sqlite='/usr/bin/sqlite3'
alias pvpn=/usr/bin/protonvpn-app
alias signal='signal-desktop --password-wallet="kwallet6"'
alias st='speedtest-cli --secure'
alias valgrind='valgrind --track-origins=yes --leak-check=full -s'
alias gdb='gdb -tui'
alias lg='lazygit'
alias hss='hugo server --noHTTPCache --disableFastRender'
alias docker=podman
alias y='/usr/bin/yazi'

set -o noclobber
set -o vi

if command -v nvim >/dev/null 2>&1; then
	export EDITOR=$(command -v nvim)
fi

if [ -f "$HOME/.cargo/env" ]; then
	. "$HOME/.cargo/env"
fi

git_branch() {
	branch=$(git symbolic-ref --quiet --short HEAD 2>/dev/null) || return
	if [ -z "$branch" ]; then
		return
	else
		echo "(⦿─●─● $branch)"
	fi
}

PS1='\[\e[38;5;162m\][\u\[\e[38;5;170m\]@\[\e[38;5;213m\]\h] \[\e[38;5;219m\](\w) ($?)$(git_branch)\[\e[0m\]\n\$ '

export DOCKER_BUILDKIT=1
