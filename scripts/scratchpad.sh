#!/usr/bin/env bash
# Mostra/esconde o terminal flutuante; abre um se ainda não existir
if i3-msg -t get_tree | grep -q '"class":"scratchpad"'; then
  i3-msg '[class="^scratchpad$"] scratchpad show'
else
  exec kitty --class scratchpad
fi
