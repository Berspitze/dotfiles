#!/usr/bin/env bash
set -euo pipefail

# disable interactive prompts
export NONINTERACTIVE=1
export HOMEBREW_NO_ANALYTICS=1
export HOMEBREW_NO_INSTALL_CLEANUP=1

# ensure homebrew is installed
if ! command -v brew >/dev/null 2>&1; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv)"
else
    echo "Homebrew not found."
    exit 1
fi

brew update
brew upgrade

#langs + tools
brew install \
	make \
    cmake \
    ninja \
    llvm \
    gcc \
    meson \
	rust \
    rustup \
    rust-analyzer \
    typst \
    python3

# nvim deps
brew install \
    neovim \
    tree-sitter \
    tree-sitter-cli \
    ripgrep \
    fd \
    fzf \
    git \
    lazygit \

# nice utils
brew install \
    ffmpeg \
    rsync \
    tmux \
    tree \
    pandoc \
    poppler \
    ncdu \
    cloc \
    glow

# extra
brew install \
    cookcli \
    gitui \
    csvlens \
    lazydocker \
    rmpc \
    mpd


# downloading
brew install \
    yt-dlp \
    gallery-dl \
    wget \
    curl

# apps
brew install --cask \
    blender \
    # alacritty \ # disabled on macos
	ghostty \
    nikitabobko/tap/aerospace \
    firefox \
    obsidian \
    discord \
    steam \
    obs \
    font-iosevka \
    font-iosevka-nerd-font

# Initialize Rust
rustup default stable
