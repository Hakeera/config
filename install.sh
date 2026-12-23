#!/usr/bin/env bash
# Restaura o ambiente em Kali/Debian. Pode ser executado várias vezes.
#   ./install.sh           pacotes + configs
#   ./install.sh --no-apt  só configs (não usa sudo)
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/.config-backup/$(date +%Y%m%d-%H%M%S)"

PACKAGES=(
  # i3 e o que a config dele chama
  i3 i3lock xss-lock dex network-manager-applet psmisc pulseaudio-utils
  brightnessctl kitty rofi polybar picom feh redshift dunst
  unclutter-xfixes flameshot thunar pavucontrol
  # fontes
  fonts-firacode fonts-font-awesome
  # tela de bloqueio (redimensiona o wallpaper)
  imagemagick
  # terminal e desenvolvimento
  starship eza bat fzf zoxide btop fastfetch
  zsh zsh-autosuggestions zsh-syntax-highlighting git curl neovim golang-go docker.io docker-compose
)

link() { # link <arquivo no repo> <destino>
  local src="$REPO/$1" dst="$2"
  if [[ "$(readlink -f "$dst" 2>/dev/null)" == "$src" ]]; then
    echo "ok      $dst"; return
  fi
  if [[ -e "$dst" || -L "$dst" ]]; then
    local bak="$BACKUP/${dst#"$HOME"/}"
    mkdir -p "$(dirname "$bak")"
    mv "$dst" "$bak"
    echo "backup  $bak"
  fi
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  echo "link    $dst"
}

if [[ "${1:-}" != "--no-apt" ]]; then
  sudo apt-get update
  sudo apt-get install -y "${PACKAGES[@]}"
  command -v brave-browser >/dev/null ||
    echo "AVISO: instale o Brave (Alt+b): https://brave.com/linux/"
fi

if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi

mkdir -p "$HOME/Pictures/screenshots"

link zsh                "$HOME/.zshrc"
link i3/config          "$HOME/.config/i3/config"
link polybar/config.ini "$HOME/.config/polybar/config.ini"
link polybar/launch.sh  "$HOME/.config/polybar/launch.sh"
link picom/picom.conf   "$HOME/.config/picom/picom.conf"
link rofi/config.rasi   "$HOME/.config/rofi/config.rasi"
link kitty/kitty.conf   "$HOME/.config/kitty/kitty.conf"
link dunst/dunstrc      "$HOME/.config/dunst/dunstrc"
link gtk-3.0/settings.ini "$HOME/.config/gtk-3.0/settings.ini"
link starship/starship.toml "$HOME/.config/starship.toml"
link fastfetch/config.jsonc "$HOME/.config/fastfetch/config.jsonc"
link fastfetch/dragon.txt "$HOME/.config/fastfetch/dragon.txt"
link btop/themes/kali.theme "$HOME/.config/btop/themes/kali.theme"
link scripts            "$HOME/.config/scripts"

if [[ ! -f "$HOME/pics/wpp.jpg" ]]; then
  mkdir -p "$HOME/pics"
  cp "$REPO/pics/wpp.jpg" "$HOME/pics/wpp.jpg"
fi
# Cópia, não link: o btop regrava este arquivo ao sair
[[ -f "$HOME/.config/btop/btop.conf" ]] ||
  cp "$REPO/btop/btop.conf" "$HOME/.config/btop/btop.conf"
echo "Pronto. Saia da sessão e entre de novo no i3."
