export PATH="/usr/local/bin:/opt/local/bin:/opt/local/sbin:$PATH"

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"

export DOTFILES="$HOME/dotfiles"
export EDITOR=nvim
export GPG_TTY=$(tty)

export ZDOTDIR="$DOTFILES/zsh"

export HISTSIZE=5000
export HISTFILE="${XDG_DATA_HOME:-$HOME/.local/share}/zsh/.zsh_history"
export SAVEHIST=$HISTSIZE

SHELL_SESSION_DIR="${XDG_STATE_HOME:-$HOME/.local/state}/zsh/sessions"
SHELL_SESSION_FILE="$SHELL_SESSION_DIR/$TERM_SESSION_ID"

[[ -d "$SHELL_SESSION_DIR/zsh" ]] || mkdir -p "$SHELL_SESSION_DIR/zsh"
