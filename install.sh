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
