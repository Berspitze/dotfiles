#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="$HOME/.config"

mkdir -p "$CONFIG"

link_config() {
    local name="$1"
    local source="$DOTFILES/$name"
    local target="$CONFIG/$name"

    if [[ -L "$target" && "$(readlink "$target")" == "$source" ]]; then
        echo "  [skip] $name"
        return
    fi

    if [[ -e "$target" || -L "$target" ]]; then
        echo "  [backup] $target"
        mv "$target" "$target.bak"
    fi

    ln -s "$source" "$target"
    echo "  [link] $name"
}

echo "Linking .config files..."

for name in aerospace alacritty git gitui mpd nvim rmpc tmux; do
    link_config "$name"
done
