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
yay -S --needed --noconfirm kwin-effect-rounded-corners-git xcursor-simp1e-tokyo-night pixie-sddm-git

# Copied, not linked: the greeter runs as the sddm user, which can't read $HOME.
pixie=/usr/share/sddm/themes/pixie
sudo install -Dm644 arch/sddm/10-wayland.conf /etc/sddm.conf.d/10-wayland.conf
sudo install -Dm644 arch/sddm/pixie/theme.conf.user "$pixie/theme.conf.user"
sudo install -Dm644 arch/sddm/pixie/newbackground.jpg "$pixie/assets/newbackground.jpg"
printf '[Theme]\nCurrent=pixie\n' | sudo tee /etc/sddm.conf >/dev/null

zsh ./install-arch.zsh
[ "$(getent passwd "$USER" | cut -d: -f7)" = /usr/bin/zsh ] || chsh -s /usr/bin/zsh
