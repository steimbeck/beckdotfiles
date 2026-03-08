#!/bin/bash

theme="$HOME/.config/rofi/tokyonight.rasi"

# Liste les sorties audio
outputs=$(wpctl status | grep -A50 "Sinks:" | sed '1d' | grep -E "^[[:space:]]*[0-9]+")

# Menu Rofi
choice=$(echo "$outputs" | rofi -dmenu -p "Sortie audio" -theme "$theme")

# Si rien choisi → quitter
[ -z "$choice" ] && exit

# Récupère l'ID de la sortie
id=$(echo "$choice" | awk '{print $1}')

# Change la sortie par défaut
wpctl set-default "$id"

