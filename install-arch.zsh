#!/usr/bin/env zsh
set -euo pipefail

# Install oh-my-zsh if not installed
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "⬇️ Installing Oh My Zsh..."

  RUNZSH=no CHSH=no \
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

  echo "✨ Oh My Zsh installed!"
else
  echo "✅ Oh My Zsh already installed."
fi

for plugin in zsh-autosuggestions zsh-history-substring-search; do
  pluginDir="$HOME/.oh-my-zsh/custom/plugins/$plugin"
  [ -d "$pluginDir" ] || git clone --depth 1 "https://github.com/zsh-users/$plugin" "$pluginDir"
done

dotfilesDir="$(pwd)"
timestamp="$(date +%Y-%m-%d-%H%M)"

backup_or_remove() {
  local dest="$1"

  if [ -h "$dest" ]; then
    echo "🔁 Removing existing symlink: $dest"
    rm "$dest"
  elif [ -e "$dest" ]; then
    echo "🗄️ Backing up existing: $dest"
    mv "$dest" "${dest}.${timestamp}"
  fi
}

create_symlink() {
  local src="$1"
  local dest="$2"

  mkdir -p "$(dirname "$dest")"
  backup_or_remove "$dest"

  echo "🔗 Creating symlink: $dest → $src"
  ln -s "$src" "$dest"
}

link_file() {
  local relPath="$1"
  local targetPath="$2"
  create_symlink "${dotfilesDir}/${relPath}" "${HOME}/${targetPath}"
}

link_files_in_folder() {
  local relDir="$1"
  local targetDir="$2"
  local srcDir="${dotfilesDir}/${relDir}"
  local destDir="${HOME}/${targetDir}"

  if [ ! -d "$srcDir" ]; then
    echo "❌ Error: not a directory: $srcDir"
    return 1
  fi

  echo "📁 Linking files from: $srcDir"
  mkdir -p "$destDir"

  find "$srcDir" -maxdepth 1 -type f -print0 | while IFS= read -r -d '' file; do
    create_symlink "$file" "${destDir}/$(basename "$file")"
  done
}

link_folder() {
  local relDir="$1"
  local targetDir="$2"
  create_symlink "${dotfilesDir}/${relDir}" "${HOME}/${targetDir}"
}

link_folder "common/nvim" ".config/nvim"

link_file "arch/.zshrc" ".zshrc"
link_file "common/.tmux.conf" ".tmux.conf"
link_file "common/.gitconfig" ".gitconfig"
link_files_in_folder "arch/.config" ".config"
link_folder "arch/.local/share/kwin/scripts/krohnkite" ".local/share/kwin/scripts/krohnkite"
link_folder "arch/.local/share/konsole" ".local/share/konsole"
link_file "arch/.oh-my-zsh/custom/themes/tokyo.zsh-theme" ".oh-my-zsh/custom/themes/tokyo.zsh-theme"
link_folder "arch/.config/fastfetch" ".config/fastfetch"
link_folder "arch/.config/Kvantum" ".config/Kvantum"
link_folder "arch/.config/btop" ".config/btop"
link_folder "arch/.config/cava" ".config/cava"
link_folder "arch/.local/share/plasma/desktoptheme/Tokyo-Night" ".local/share/plasma/desktoptheme/Tokyo-Night"
link_folder "arch/.local/share/plasma/plasmoids/com.gus.workspaces" ".local/share/plasma/plasmoids/com.gus.workspaces"
link_folder "arch/.local/share/plasma/plasmoids/Plasma.Control.Hub" ".local/share/plasma/plasmoids/Plasma.Control.Hub"
link_folder "arch/.local/share/plasma/plasmoids/plasmusic-toolbar" ".local/share/plasma/plasmoids/plasmusic-toolbar"
link_files_in_folder "arch/.local/share/color-schemes" ".local/share/color-schemes"
link_folder "arch/.local/share/kwin/effects" ".local/share/kwin/effects"

echo "✅ All symlinks created successfully."

# Needs a running Plasma session; on a fresh install that comes after this script.
wallpaper="${dotfilesDir}/common/wallpapers/shibuya-night-vertical-3440x1440.png"
if ! { pgrep -x plasmashell >/dev/null && plasma-apply-wallpaperimage "$wallpaper"; }; then
  echo "🖼️ After logging into Plasma, run: plasma-apply-wallpaperimage $wallpaper"
fi

