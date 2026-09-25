alias lman='man -M "$HOME/.local/share/man"'

# movement
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

alias -g ...='../..'
alias -g ....='../../..'
alias -g .....='../../../..'
alias -g ......='../../../../..'

alias -- -='cd -'
alias 1='cd -1'
alias 2='cd -2'
alias 3='cd -3'
alias 4='cd -4'
alias 5='cd -5'
alias 6='cd -6'
alias 7='cd -7'
alias 8='cd -8'
alias 9='cd -9'

# basics
alias md="mkdir"
alias l='ls -l'
alias md='mkdir -p'
alias tra='tree -a -I ".git"'
alias cr='cd $(mktemp -d)'

# applications
alias zt='zathura'
alias nv='nvim'
alias fetch='fastfetch'
alias y='yazi'
alias zshrc='nvim ~/.zshrc'
alias dotf='cd $DOTFILES'

alias nvin='nvim --clean'
alias nvimdiff='nvim -d'

alias vimf='nvim "$(fzf)"'
alias nf='fzf --bind '\''enter:become(nvim {})'\'' --preview="bat -n --color=always {}" ${FZF_LAYOUT_BOTTOM[@]}'

