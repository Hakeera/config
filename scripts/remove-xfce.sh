#!/usr/bin/env bash
# Remove o XFCE e acessórios, mantendo o que o i3 usa e as ferramentas do Kali.
#   remove-xfce.sh --simular   mostra o que sairia, sem sudo e sem alterar nada
#   remove-xfce.sh             remove (o apt mostra a lista e pede confirmação)
set -euo pipefail
export LC_ALL=C

installed() {
  dpkg-query -W -f '${db:Status-Abbrev} ${Package}\n' "$@" 2>/dev/null | awk '$1=="ii"{print $2}' | sort -u
}

REMOVE=(
  kali-desktop-xfce 'xfce4*' xfwm4 xfdesktop4 xfdesktop4-data
  kali-undercover   # disfarce de Windows, só funciona no XFCE
  catfish parole mate-calc gnome-system-tools
  onboard orca      # teclado virtual e leitor de tela
  xautoresize xcape lightdm-gtk-greeter-settings
)
# Vieram como dependência do XFCE: marcados como manuais para não saírem junto
KEEP=(
  # sessão: login, rede, bluetooth, áudio, senha de administrador
  i3 lightdm lightdm-gtk-greeter network-manager-applet nm-connection-editor blueman
  pipewire-pulse wireplumber libspa-0.2-bluetooth mate-polkit pavucontrol
  # VPNs
  network-manager-openvpn-gnome network-manager-openconnect-gnome
  network-manager-l2tp-gnome network-manager-pptp-gnome network-manager-vpnc-gnome
  # tema e base do Kali
  kali-desktop-core kali-themes fonts-firacode fonts-cantarell qt5ct qt6ct
  # arquivos, imagens, PDF, texto, discos
  thunar thunar-archive-plugin thunar-volman tumbler gvfs-backends gvfs-fuse
  engrampa ristretto atril mousepad gnome-disk-utility
  # utilitários e ferramentas
  libnotify-bin libglib2.0-bin dconf-cli xdotool xclip qterminal inetsim kali-linux-default
)

mapfile -t rm_list < <(installed "${REMOVE[@]}")
mapfile -t keep_list < <(installed "${KEEP[@]}")
((${#rm_list[@]})) || { echo "Nada a remover."; exit 0; }

args=(--purge --autoremove --no-upgrade install "${keep_list[@]}" "${rm_list[@]/%/-}")
if [[ "${1:-}" == "--simular" ]]; then
  apt-get -s "${args[@]}"
else
  list="$HOME/.config-backup/pacotes-$(date +%Y%m%d-%H%M%S).txt"
  mkdir -p "${list%/*}"; apt-mark showmanual >"$list"
  echo "Lista de pacotes atual salva em $list"
  sudo apt-get "${args[@]}"
fi
