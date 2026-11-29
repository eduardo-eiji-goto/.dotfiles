#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
mkdir -p "$BIN_DIR"

# Verifica dependências básicas
for cmd in git wget curl; do
  command -v "$cmd" >/dev/null || echo "AVISO: '$cmd' não está instalado."
done

# Pacotes APT
sudo apt update
grep -vE '^\s*(#|$)' "$DOTFILES_DIR/packages/apt.txt" | xargs sudo apt install -y flatpak

# Flathub
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

# Pacotes Flatpak
if command -v flatpak >/dev/null && [ -f "$DOTFILES_DIR/packages/flatpak.txt" ]; then
  grep -vE '^\s*(#|$)' "$DOTFILES_DIR/packages/flatpak.txt" | xargs flatpak install -y --noninteractive flathub
fi

# Mise en Place
command -v mise >/dev/null || curl -fsSL https://mise.run | sh
grep -q 'mise activate bash' "$HOME/.bashrc" || echo 'eval "$(~/.local/bin/mise activate bash)"' >> "$HOME/.bashrc"
"$BIN_DIR/mise" install

# Claude
curl -fsSL https://claude.ai/install.sh | bash

# Neovim
wget -qO "$BIN_DIR/nvim" https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.appimage
chmod +x "$BIN_DIR/nvim"
