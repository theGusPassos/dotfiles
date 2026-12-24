<img src="assets/banner.jpg" alt="The zsh prompt over the Shibuya wallpaper">

My Arch and macOS setup. The install scripts symlink everything into `$HOME`, so editing a config in either place edits both.

On Arch it's Tokyo Night on KDE Plasma, tiled, with a purple accent and window animations.

<img src="assets/desktop.png" alt="Tiled desktop: cava, btop and fastfetch in Konsole">

```
gus@gus-linux
──────────────────────────────────────
os       Arch Linux
de       KDE Plasma 6, Wayland
wm       KWin, tiled by Krohnkite
theme    Tokyo Night, purple accent
widgets  Kvantum
term     Konsole, see-through when unfocused
shell    zsh, tokyo prompt
font     Victor Mono
cursor   Simp1e Tokyo Night
icons    Papirus-Dark
──────────────────────────────────────
```
<img src="assets/colors.svg" alt="Tokyo Night terminal colors">

Built on [Plasma-Tokyo-Night](https://github.com/Jayy-Dev/Plasma-Tokyo-Night), [Kvantum-Tokyo-Night](https://github.com/0xsch1zo/Kvantum-Tokyo-Night), [Krohnkite](https://github.com/anametologin/krohnkite), [Plasma Control Hub](https://github.com/zayronxio/Plasma-Control-Hub), [PlasMusic Toolbar](https://github.com/ccatterina/plasmusic-toolbar), the [Kinetic](https://github.com/gurrgur/kwin-effects-kinetic) and [Geometry Change](https://github.com/peterfajdiga/kwin4_effect_geometry_change) animations, [KDE-Rounded-Corners](https://github.com/matinlotfali/KDE-Rounded-Corners), the [Simp1e](https://gitlab.com/cursors/simp1e) cursor and [Victor Mono](https://github.com/ryanoasis/nerd-fonts). Konsole uses the [Tokyo Night](https://github.com/tokyo-night/tokyo-night-vscode-theme) palette. The wallpaper is stitched from Wikimedia Commons photos ([credits](common/wallpapers/shibuya-night-CREDITS.txt)). The workspaces widget in the panel is mine.

## Install

### Arch

On a fresh install, where only bash exists yet:

```sh
git clone git@github.com:theGusPassos/dotfiles.git ~/dotfiles
cd ~/dotfiles
./bootstrap-arch.sh
```

This installs the packages (plus `yay` for the AUR ones), Oh My Zsh and its plugins, links every config, sets the wallpaper and makes zsh your login shell. Run from a TTY, it prints the wallpaper command to run once Plasma is up.

If zsh is already installed, `zsh ./install-arch.zsh` only creates the links.

### macOS

```sh
cd ~/dotfiles
zsh ./install-mac.zsh
```

Run both install scripts from the repo root: they use `$(pwd)` as the source path.

## What gets linked

A real file already at a target is moved to `<file>.<timestamp>`; an old symlink is replaced.

<details>
<summary>Every link</summary>

| Source | Target | Arch | Mac |
| --- | --- | :-: | :-: |
| `common/nvim` | `~/.config/nvim` | ✓ | ✓ |
| `common/.tmux.conf` | `~/.tmux.conf` | ✓ | ✓ |
| `common/.gitconfig` | `~/.gitconfig` | ✓ | |
| `arch/.zshrc` | `~/.zshrc` | ✓ | |
| `arch/.config/*` (every file) | `~/.config/` | ✓ | |
| `arch/.config/{fastfetch,Kvantum,btop,cava}` | `~/.config/` | ✓ | |
| `arch/.oh-my-zsh/custom/themes/tokyo.zsh-theme` | same path in `~` | ✓ | |
| `arch/.local/share/konsole` | `~/.local/share/konsole` | ✓ | |
| `arch/.local/share/kwin/scripts/krohnkite` | `~/.local/share/kwin/scripts/krohnkite` | ✓ | |
| `arch/.local/share/kwin/effects` | `~/.local/share/kwin/effects` | ✓ | |
| `arch/.local/share/plasma/{desktoptheme/Tokyo-Night,plasmoids/{com.gus.workspaces,Plasma.Control.Hub,plasmusic-toolbar}}` | same path in `~` | ✓ | |
| `arch/.local/share/color-schemes/*` | `~/.local/share/color-schemes/` | ✓ | |
| `mac/.zshrc` | `~/.zshrc` | | ✓ |
| `mac/.aerospace.toml` | `~/.aerospace.toml` | | ✓ |

</details>

Not linked, apply by hand: the oh-my-posh theme, the wallpaper on Mac and `mac/.terminal-settings.plist`.
