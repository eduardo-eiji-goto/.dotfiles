#!/usr/bin/env bash
set -euo pipefail

# Local Bin
if [ ! -d "$HOME/.local/bin" ]; then
  mkdir -p "$HOME/.local/bin"
fi

if ! grep -qxF 'export PATH="$HOME/.local/bin:$PATH"' ~/.bashrc; then
  echo 'export PATH="$HOME/.local/bin:$PATH"' >>~/.bashrc && source ~/.bashrc
fi

# APT Packages
sudo apt update
grep -vE '^\s*(#|$)' ~/.dotfiles/packages/apt.txt | xargs sudo apt install -y

# Flathub
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

# Flatpak Packages
grep -vE '^\s*(#|$)' ~/.dotfiles/packages/flatpak.txt | xargs flatpak install -y

# Config
cp -r ~/.dotfiles/.config/* ~/.config/
cp ~/.dotfiles/.bash_aliases ~/
cp ~/.dotfiles/.gitconfig ~/

# Neovim
if ! command -v nvim >/dev/null 2>&1; then
  curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.appimage
  chmod u+x nvim-linux-x86_64.appimage
  sudo mv nvim-linux-x86_64.appimage ~/.local/bin/nvim
fi

# Claude
if ! command -v claude >/dev/null 2>&1; then
  curl -fsSL https://claude.ai/install.sh | bash
fi

# Mise
if ! command -v mise >/dev/null 2>&1; then
  curl -fsSL https://mise.run | sh
  mise install
fi
