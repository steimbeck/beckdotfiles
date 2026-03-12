#!/bin/bash
theme="$HOME/.config/rofi/tokyonight.rasi"

# Vérifier si l'historique est vide
history=$(cliphist list)
if [ -z "$history" ]; then
    echo "Historique vide" | rofi -dmenu -p "Clipboard" -theme "$theme"
    exit 0
fi

menu="  Effacer l'historique\n$history"

choice=$(echo -e "$menu" | rofi -dmenu -p " Clipboard" -theme "$theme")

[ -z "$choice" ] && exit 0

if [[ "$choice" == "  Effacer l'historique" ]]; then
    cliphist wipe
    wl-copy ""
    notify-send -t 3000 "Clipboard" "Historique effacé"
    exit 0
fi

echo "$choice" | cliphist decode | wl-copy
