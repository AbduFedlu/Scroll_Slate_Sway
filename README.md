# Scroll Slate

A minimal, slate-toned study rice built around [Scroll](https://github.com/dawsers/scroll) (a Sway-compatible scrolling Wayland compositor).

## Screenshots

### Main view (`vibepanel`, `awww`, `vicinae`)

![Main desktop view with vertical right-side vibepanel and slate wallpaper](Preview/20260809-151842.png)

![Secondary desktop layout view](Preview/20260809-151854.png)

### Neovim & Yazi

![Neovim and Yazi side by side in Kitty](Preview/20260809-151907.png)

### Study workflow (`Readest`, `Okular`, `Obsidian`, `Errands`, `Solanum`)

![Study apps layout view 1](Preview/20260809-152033.png)

![Study apps layout view 2](Preview/20260809-152323.png)

![Study apps layout view 3](Preview/20260809-152540.png)

### Music (`kew`, `rptui`)

![Terminal music players kew and rptui](Preview/20260809-152404.png)

## Color Palette

| Role | Hex | Used in |
| --- | --- | --- |
| Background | `#121212` | Kitty, Vibepanel, Swaylock |
| Surface / Inactive ring | `#404552` | Scroll borders, Swaylock |
| Slate Accent | `#718096` | Scroll focused border, Vibepanel, Swaylock |
| Foreground | `#f7fafc` / `#c0c0c0` | Scroll title text, Swaylock, Kitty |
| Muted Cyan / Teal | `#7a9aaa` / `#b3c7cc` | Kitty, Swaylock verifying, Starship |
| Warm Stone | `#9b8d7f` | Kitty, Swaylock clear, Starship git branch |
| Muted Red | `#c45555` / `#653738` | Kitty, Swaylock error, Starship git status |

## Dependencies (Arch / AUR)

- **Compositor & session**: `scroll`, `swayidle`, `swaylock`, `xdg-desktop-portal-gtk`, `polkit-gnome`, `fcitx5`
- **Bar, launcher & wallpaper**: `vibepanel`, `vicinae`, `awww`
- **Screenshots & utilities**: `grim`, `slurp`, `swappy`, `wl-clipboard`, `brightnessctl`, `playerctl`, `pulseaudio` / `pipewire-pulse`
- **Terminal & shell**: `kitty`, `fish`, `starship`, `zoxide`, `pfetch`, `eza`, `fd`, `fzf`, `skim`, `yazi`, `btop`, `neovim`
- **Study & media**: `thunar`, `obsidian`, `okular`, `zaread`, `kew`, `rptui`, `errands`, `solanum`, `koreader`
- **Theming & fonts**: `adw-gtk-theme` (`adw-gtk3-dark`), `qt6ct`, `ttf-jetbrains-mono-nerd`, `Adwaita Sans`

### Optional KOReader plugins

Plugins are not vendored in this repo. Install them via KOReader's App Store plugin if desired:

- `Euphoriyy/appearance.koplugin`
- `doctorhetfield-cmd/simpleui.koplugin`
- `ZHA30/metadata.koplugin`
- `readest/readest` (`readest.koplugin`)

## Installation

Clone the repository, preview what will be changed, and run [`install.sh`](install.sh):

```sh
git clone https://github.com/AbduFedlu/Scroll_Slate_Sway.git
cd Scroll_Slate_Sway
./install.sh --dry-run
./install.sh
```

What `install.sh` does:

1. Symlinks configs from `Config-folder/*` into `${XDG_CONFIG_HOME:-$HOME/.config}/`.
2. Copies `Config-folder/vicinae/settings.json` with `~/Pictures/Wallpapers` expanded to your `$HOME` (since Vicinae rewrites this file from its GUI).
3. Symlinks `Misc/zaread.desktop` into `${XDG_DATA_HOME:-$HOME/.local/share}/applications/`.
4. Creates `~/Pictures/Screenshots`, `~/Pictures/Wallpapers`, and `~/Music` if they do not exist.
5. Backs up any existing conflicting files to `~/.config-backup-<timestamp>/`.
6. Warns if `adw-gtk3-dark` GTK 4 assets are missing.

<details>
<summary>View full <code>install.sh</code> script</summary>

```bash
#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC="$REPO_DIR/Config-folder"
CONFIG_DEST="${XDG_CONFIG_HOME:-$HOME/.config}"
DATA_DEST="${XDG_DATA_HOME:-$HOME/.local/share}"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"
DRY_RUN=0

if [[ "${1:-}" == "--dry-run" || "${1:-}" == "-n" ]]; then
    DRY_RUN=1
    echo "[dry-run] No files will be modified."
elif [[ -n "${1:-}" ]]; then
    echo "Usage: $0 [--dry-run|-n]" >&2
    exit 1
fi

run() {
    if (( DRY_RUN )); then
        echo "[dry-run] $*"
    else
        "$@"
    fi
}

backup_if_needed() {
    local target="$1"
    if [[ -e "$target" || -L "$target" ]]; then
        run mkdir -p "$BACKUP_DIR"
        echo "Backing up $target -> $BACKUP_DIR/"
        run mv "$target" "$BACKUP_DIR/"
    fi
}

link_item() {
    local src="$1"
    local dst="$2"

    if [[ -L "$dst" && "$(readlink -f "$dst")" == "$(readlink -f "$src")" ]]; then
        echo "Already linked: $dst"
        return
    fi

    backup_if_needed "$dst"
    echo "Linking $dst -> $src"
    run ln -s "$src" "$dst"
}

run mkdir -p "$CONFIG_DEST" "$DATA_DEST/applications" \
    "$HOME/Pictures/Screenshots" "$HOME/Pictures/Wallpapers" "$HOME/Music"

for entry in "$CONFIG_SRC"/*; do
    name="$(basename "$entry")"
    dst="$CONFIG_DEST/$name"

    if [[ "$name" == "vicinae" ]]; then
        # Vicinae rewrites settings.json from the GUI and expects an absolute wallpaperPath.
        run mkdir -p "$dst"
        vicinae_dst="$dst/settings.json"
        if [[ -f "$vicinae_dst" ]]; then
            backup_if_needed "$vicinae_dst"
        fi
        echo "Installing $vicinae_dst (with wallpaperPath set to $HOME/Pictures/Wallpapers)"
        if (( ! DRY_RUN )); then
            sed "s|~/Pictures/Wallpapers|$HOME/Pictures/Wallpapers|g" "$entry/settings.json" > "$vicinae_dst"
        fi
        continue
    fi

    link_item "$entry" "$dst"
done

# Install zaread desktop entry
desktop_src="$REPO_DIR/Misc/zaread.desktop"
if [[ -f "$desktop_src" ]]; then
    link_item "$desktop_src" "$DATA_DEST/applications/zaread.desktop"
fi

# Check for adw-gtk3 assets referenced by gtk-4.0/assets
if [[ ! -d "/usr/share/themes/adw-gtk3-dark/gtk-4.0/assets" ]]; then
    echo "Warning: /usr/share/themes/adw-gtk3-dark/gtk-4.0/assets not found."
    echo "         Install adw-gtk-theme (adw-gtk3) so GTK 4 assets resolve properly."
fi

echo "Done! Reload Scroll (\$mod+Shift+c) or restart your session."
if (( ! DRY_RUN )) && [[ -d "$BACKUP_DIR" ]]; then
    echo "Previous configs were backed up to: $BACKUP_DIR"
fi
```

</details>

### Post-install notes

- **Wallpapers**: Place images in `~/Pictures/Wallpapers` for the Vicinae `awww-switcher` provider.
- **Music**: Place music in `~/Music` for `kew`.
- **KOReader / Readest**: Sign in to Readest again inside KOReader (sync tokens are intentionally excluded from this repo).
- **Input method (`fcitx5`)**: Group cycling uses `Ctrl+Alt+Space` / `Ctrl+Alt+Shift+Space` to avoid conflicting with Scroll's `$mod+Shift+Space` media binding.

## Scroll Layout

`Config-folder/scroll/config` holds variables, autostart entries, and outputs, and loads modular files from `Config-folder/scroll/config.d/`:

- `10-appearance.conf` — gaps, borders, slate colors, window rules, layout defaults, animations
- `20-input-idle.conf` — touchpad, `swayidle` + `swaylock`, touchpad gestures
- `30-keybinds.conf` — core bindings, screenshots, focus/move, workspaces, sizing, media
- `40-modes.conf` — modal bindings (`wssplit`, `spaces`, `jump`, `filter`, `modifiers`, `resize`, `floating`, `fit_size`, `trailmark`, `trail`)

## Keybindings Cheatsheet

`$mod` is `Super`.

| Keybind | Action |
| --- | --- |
| `$mod+t` | Open terminal (`kitty`) |
| `$mod+d` | Toggle launcher (`vicinae`) |
| `$mod+v` | Clipboard history (`vicinae`) |
| `$mod+s` | Open browser (`google-chrome-stable`) |
| `$mod+e` / `$mod+Shift+e` | Thunar / Yazi |
| `$mod+c` | Neovim in Kitty |
| `$mod+o` | Obsidian |
| `$mod+Shift+k` / `$mod+Shift+p` | `kew` / `rptui` |
| `Ctrl+Shift+p` | `btop` |
| `Print` / `$mod+Print` / `$mod+Shift+Print` | Region / fullscreen / annotate screenshot |
| `$mod+q` | Kill focused window |
| `$mod+f` / `$mod+a` | Fullscreen / floating toggle |
| `$mod+Arrows` / `$mod+Ctrl+Arrows` | Focus / move window |
| `$mod+Tab` / `$mod+Shift+Tab` | Workspace overview / all workspaces overview |
| `$mod+minus` / `$mod+equal` | Cycle column width |
| `$mod+Shift+Space` | Media play/pause |
| `$mod+Shift+c` / `$mod+Shift+x` | Reload Scroll / exit session |

## Credits

- Starship and Yazi palettes are based on [Symphony by vyrx](https://github.com/vyrx-dev).
