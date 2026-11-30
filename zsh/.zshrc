autoload -U colors && colors
autoload -U compinit && compinit -d "${XDG_CACHE_HOME:-$HOME/.cache}/zsh/zcompdump-$ZSH_VERSION"
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

fpath+=($ZDOTDIR/prompt/pure)

typeset -U config_files
config_files=($DOTFILES/zsh/zsh/*.zsh)

for file in $config_files
do
  source $file
done

unset config_files


eval "$(fzf --zsh)"
eval "$(zoxide init zsh)"

fortune -a | cowsay -f tux
stty -ixon

# opencode
export PATH=/Users/pr1ngls/.opencode/bin:$PATH
