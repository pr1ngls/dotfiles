#!/bin/bash

if [[ -z "$DOTFILES" ]]; then
  echo "Please set $DOTFILES in your environment"
  exit 1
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
