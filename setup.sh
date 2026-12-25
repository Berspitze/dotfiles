#!/usr/bin/env bash

# manual brew installations
# - brew bundle dump can work but this helps with trimming bloat down the line
# - dependencies are included but when i stop using something, dont know what
#   i installed for it
bash ./backup/brew_install.sh
bash ./backup/symlink.sh

# apps setup
mkdir -p $HOME/Documents/Obsidian/Personal
