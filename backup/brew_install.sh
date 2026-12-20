#!/usr/bin/env bash

set -euo pipefail

# Ensure homebrew installation
if ! command -v brew >/dev/null 2>&1; then
	echo "Installing Homebrew for U"
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# configure homebrew environment
if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
else
	echo "No homebrew brother, figure it out"
    exit 1
fi

brew update

brew install
	# languages
	cmake
	ninja 
	llvm
	gcc
	meson
	rustup
	rust-analyzer
	typst
	# util
	ffmpeg 
	ripgrep
	rsync
	tmux
	tree
	fzf
	pandoc
	pdfgrep
	ncdu
	cloc
	# tools
	neovim
	cookcli
	# tui
	gitui
	csvlens
	glow
	# downloading
	yt-dlp
	gallery-dl
	wget
	# audio
	mpd
	rmpc 

brew install --cask 
    blender 
    alacritty 
    aerospace 
    firefox 
    obsidian 
	discord
	steam
	obs
	# fonts
	font-iosevka
	font-iosevka-nerd-font
