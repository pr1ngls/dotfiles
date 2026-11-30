#!/bin/bash

script_dir="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
default_dotfiles="$script_dir/dotfiles"
used_default=0

if [[ -z "$DOTFILES" ]]; then
  DOTFILES="$default_dotfiles"
  echo "DOTFILES isnt set, so used default"
  used_default=1
fi

if [[ ! -e "$HOME/.config" ]]; then
  mkdir -p "$HOME/.config"
fi

configs=(nvim zathura tmux yazi)

for i in "${configs[@]}"; do
  if [[ ! -e "$DOTFILES/$i" ]]; then
    echo "skip: $DOTFILES/$i not exist" >&2
    continue
  fi
  if [[ -e "$HOME/.config/$i" && ! -L "$HOME/.config/$i" ]]; then
    echo "skip: $HOME/.config/$i exists and is not a link" >&2
    continue
  fi
  ln -sfn "$DOTFILES/$i" "$HOME/.config/$i"
done

if ((used_default)); then
  unset DOTFILES
fi
