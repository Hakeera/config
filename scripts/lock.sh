#!/usr/bin/env bash
# Bloqueia a tela com o wallpaper (o i3lock só aceita PNG no tamanho da tela)
wall="$HOME/pics/wpp.jpg"
size=$(xrandr | grep -oP 'current \K\d+ x \d+' | tr -d ' ')
img="$HOME/.cache/lock-$size.png"
if [[ ! -f "$img" || "$wall" -nt "$img" ]]; then
  convert "$wall" -resize "$size^" -gravity center -extent "$size" "$img" || rm -f "$img"
fi
args=(--nofork --ignore-empty-password --show-failed-attempts --color=0a0a0b)
[[ -f "$img" ]] && args+=(--image="$img")
exec i3lock "${args[@]}"
