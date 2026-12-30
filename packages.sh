#!/usr/bin/env bash
set -euo pipefail

if [ "$(id -u)" -eq 0 ]; then
    echo "Run this as your normal user, not root." >&2
    exit 1
fi

packages=(
    hyprland hyprlock hyprpaper hypridle waybar rofi mako
    xdg-desktop-portal-hyprland xdg-desktop-portal-gtk xdg-utils
    qt5-wayland qt6-wayland polkit-gnome
    pipewire pipewire-pulse pipewire-alsa pipewire-jack wireplumber
    pavucontrol playerctl
    bluez bluez-utils blueman networkmanager
    alacritty tmux git base-devel fzf fd bat ripgrep ripgrep-all jq
    keychain openssh trash-cli curl wget unzip
    xdg-user-dirs psmisc jdk25-openjdk
    neovim tree-sitter-cli nodejs npm python
    firefox chromium mission-center spotify-launcher galculator qalculate-gtk
    thunar gvfs thunar-archive-plugin xarchiver unrar
    grim slurp swappy tesseract tesseract-data-eng
    wl-clipboard cliphist libnotify brightnessctl
    ttf-cascadia-mono-nerd noto-fonts noto-fonts-emoji
    noto-fonts-cjk noto-fonts-extra ttf-liberation ttf-dejavu
    ttf-carlito ttf-caladea ttf-nerd-fonts-symbols
    papirus-icon-theme gtk-update-icon-cache
    mesa vulkan-intel intel-media-driver
    nvidia-open nvidia-utils nvidia-prime
)

sudo pacman -Syu --needed "${packages[@]}"
sudo systemctl enable --now NetworkManager bluetooth

if ! command -v yay >/dev/null 2>&1; then
    build_dir=$(mktemp -d)
    trap 'rm -rf "$build_dir"' EXIT
    git clone https://aur.archlinux.org/yay.git "$build_dir/yay"
    (cd "$build_dir/yay" && makepkg -si)
fi

yay -S --needed wlogout jdtls
echo "Done."
