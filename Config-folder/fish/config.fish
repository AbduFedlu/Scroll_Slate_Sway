if status is-interactive


pfetch
starship init fish | source
    # Commands to run in interactive sessions can go here
end

zoxide init fish | source


# Aliases 

source /home/study/.config/fish/aliases.fish

#########################################################################################


set -gx EDITOR nvim

set -U fish_greeting ""

# Wayland backends
set -gx QT_QPA_PLATFORM "wayland;xcb"
set -gx GDK_BACKEND "wayland,x11"
set -gx SDL_VIDEODRIVER wayland
set -gx CLUTTER_BACKEND wayland
set -gx GTK_IM_MODULE simple

set -gx GTK_IM_MODULE fcitx
set -gx QT_IM_MODULE fcitx
set -gx XMODIFIERS "@im=fcitx"
set -gx SDL_IM_MODULE fcitx


# Wayland backends
set -gx QT_QPA_PLATFORM "wayland;xcb"
set -gx GDK_BACKEND "wayland,x11"
set -gx SDL_VIDEODRIVER wayland
set -gx CLUTTER_BACKEND wayland
set -gx GTK_IM_MODULE simple

# XDG desktop variables
set -gx XDG_CURRENT_DESKTOP scroll
set -gx XDG_SESSION_TYPE wayland
set -gx XDG_SESSION_DESKTOP scroll

# Electron
set -gx ELECTRON_OZONE_PLATFORM_HINT wayland

# Qt
set -gx QT_WAYLAND_DISABLE_WINDOWDECORATION 1
set -gx QT_QPA_PLATFORMTHEME qt6ct
set -gx QT_SCALE_FACTOR_ROUNDING_POLICY RoundPreferFloor


set -gx XCURSOR_THEME Adwaita
set -gx XCURSOR_SIZE 24

set -gx WLR_RENDERER vulkan

# Created by `pipx` on 2026-08-08 19:29:42
set PATH $PATH /home/study/.local/bin
