#!/usr/bin/env bash
choice=$(printf '%s\n' Bloquear Suspender Sair Reiniciar Desligar |
  rofi -dmenu -i -p energia -no-show-icons -theme ~/.config/rofi/config.rasi \
    -theme-str 'window { width: 280px; } listview { lines: 5; }')
case "$choice" in
  Bloquear)  loginctl lock-session ;;
  Suspender) systemctl suspend ;;
  Sair)      i3-msg exit ;;
  Reiniciar) systemctl reboot ;;
  Desligar)  systemctl poweroff ;;
esac
