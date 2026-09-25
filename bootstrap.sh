#!/bin/bash

configs=(nvim zathura tmux yazi)
for i in "${configs[@]}"; do
  ln -s "$DOTFILES/$i" "$HOME/.config/$i"
done
