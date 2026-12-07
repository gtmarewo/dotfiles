# common aliases

alias st='git status'
alias sw='git switch'
alias ad='git add'
alias ci='git commit'
alias pl='git pull'
alias ph='git push'
alias bc='git branch'
alias sy='git acp'

alias bat='bat --color=always --plain'
alias cat='bat'

if [[ "$(which brew)" == *"brew" ]]; then
	alias bd='brew update'
	alias bG='brew upgrade'
	alias bi='brew install'
	alias br='brew remove'
	alias bs='brew search'
fi

[[ -f "$(which eza)" ]] && alias ls="eza --icons=always" && alias la="ls -la"

if [[ -f "$(which fzf)" && -f "$(which nvim)" ]]; then
  alias invim="fzf -m --preview='bat --color=always {}' | xargs nvim"
fi

[[ -f "$(which bat)" ]] && alias bat='bat --color=always --plain'

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias man=m

# OS specific aliases

if [[ "$OSTYPE" == "linux-gnu"* ]]; then
	[[ -f /opt/visit3_4_2/bin/visit ]] && alias visit='/opt/visit3_4_2/bin/visit' 

	# Linux distribution specific aliases

	[[ -f /usr/bin/lsb_release ]] && export LSB_DISTRIBUTOR=$(lsb_release -i)
	[[ -f /etc/fedora-release ]] && export LSB_DISTRIBUTOR=$(cat /etc/fedora-release)

	if [[ "$LSB_DISTRIBUTOR" == *"Fedora"* ]]; then
		alias dc="dnf check-update"
		alias dU="sudo dnf upgrade"
		alias di="sudo dnf install"
		alias dr="sudo dnf remove"
		alias ds="dnf search"
	elif [[ "$LSB_DISTRIBUTOR" == *"Ubuntu"* ]]; then
		alias aD="sudo apt update"
		alias au="sudo apt upgrade"
		alias ai="sudo apt install"
		alias ar="sudo apt remove"
		alias as="apt search"
	fi
elif [[ "$OSTYPE" == "darwin"* ]]; then
	[[ -d "/Applications/VisIt.app" ]] && alias visit="/Applications/VisIt.app/Contents/Resources/bin/visit"
	[[ -d "/Applications/ParaView-6.1.0.app" ]] && \
	alias paraview="/Applications/ParaView-6.1.0.app/Contents/MacOS/paraview"
	[[ -d "/Applications/Visual Studio Code.app" ]] && \
	alias code='/Applications/Visual\ Studio\ Code.app/Contents/MacOS/Code'
fi
