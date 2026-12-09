#!/usr/bin/env bash
# Entry point for a fresh Arch install: bash is always present, zsh isn't.
set -euo pipefail
cd "$(dirname "$0")"

sudo pacman -S --needed --noconfirm git zsh curl base-devel zsh-syntax-highlighting \
  kvantum fastfetch btop cava imagemagick ttf-victor-mono-nerd papirus-icon-theme

if ! command -v yay >/dev/null; then
  tmp="$(mktemp -d)"
  git clone https://aur.archlinux.org/yay-bin.git "$tmp/yay-bin"
  (cd "$tmp/yay-bin" && makepkg -si --noconfirm)
  rm -rf "$tmp"
fi
# Rounded corners is a compiled KWin plugin: rebuild it after every Plasma update or it silently turns off.
yay -S --needed --noconfirm kwin-effect-rounded-corners-git xcursor-simp1e-tokyo-night

zsh ./install-arch.zsh
[ "$(getent passwd "$USER" | cut -d: -f7)" = /usr/bin/zsh ] || chsh -s /usr/bin/zsh
