#!/usr/bin/env zsh

# manual brew installations
# - brew bundle dump can work but this helps with trimming bloat down the line
# - dependencies are included but when i stop using something, dont know what
#   i installed for it
zsh ./backup/brew_install.sh
zsh ./backup/symlink.sh
zsh ./backup/firefox.sh

# apps setup
mkdir -p $HOME/Documents/Obsidian/Personal
tic -x -o ~/.terminfo ~/Documents/dotfiles/terminfo/xterm-ghostty.terminfo
