#!/usr/bin/env bash

set -euo pipefail

DOTFILES="$HOME/Documents/dotfiles/config"
CONFIG="$HOME/.config"
mkdir -p "$CONFIG"

ln -s $HOME/Documents/dotfiles/config/aerospace $HOME/.config
ln -s $HOME/Documents/dotfiles/config/alacritty $HOME/.config
ln -s $HOME/Documents/dotfiles/config/git $HOME/.config
ln -s $HOME/Documents/dotfiles/config/gitui $HOME/.config
ln -s $HOME/Documents/dotfiles/config/mpd $HOME/.config
ln -s $HOME/Documents/dotfiles/config/nvim $HOME/.config
ln -s $HOME/Documents/dotfiles/config/rmpc $HOME/.config
ln -s $HOME/Documents/dotfiles/config/tmux $HOME/.config
ln -s $HOME/Documents/dotfiles/config/ghostty $HOME/.config
ln -s $HOME/Documents/dotfiles/.zshrc $HOME/
ln -s $HOME/Documents/dotfiles/.zprofile $HOME/
