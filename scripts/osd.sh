#!/usr/bin/env bash
# Ajusta volume/microfone/brilho e mostra um aviso: osd.sh <volume|mic|brightness> <up|down|mute>
show() { # show <tag> <texto> [valor]
  dunstify -a osd -t 1200 -h "string:x-dunst-stack-tag:$1" ${3:+-h "int:value:$3"} "$2"
}
volume() { LC_ALL=C pactl get-sink-volume @DEFAULT_SINK@ | grep -oP '\d+(?=%)' | head -1; }

case "$1:$2" in
  volume:up)
    pactl set-sink-volume @DEFAULT_SINK@ +10%
    (($(volume) > 100)) && pactl set-sink-volume @DEFAULT_SINK@ 100% ;;
  volume:down)     pactl set-sink-volume @DEFAULT_SINK@ -10% ;;
  volume:mute)     pactl set-sink-mute @DEFAULT_SINK@ toggle ;;
  mic:mute)        pactl set-source-mute @DEFAULT_SOURCE@ toggle ;;
  brightness:up)   brightnessctl -q set +5% ;;
  brightness:down) brightnessctl -q set 5%- ;;
  *) echo "uso: osd.sh <volume|mic|brightness> <up|down|mute>" >&2; exit 1 ;;
esac

case "$1" in
  volume)
    if LC_ALL=C pactl get-sink-mute @DEFAULT_SINK@ | grep -q yes; then show osd "Volume: mudo"
    else v=$(volume); show osd "Volume: $v%" "$v"; fi ;;
  mic)
    if LC_ALL=C pactl get-source-mute @DEFAULT_SOURCE@ | grep -q yes; then show osd "Microfone: mudo"
    else show osd "Microfone: ligado"; fi ;;
  brightness)
    b=$(brightnessctl -m | cut -d, -f4 | tr -d %); show osd "Brilho: $b%" "$b" ;;
esac
