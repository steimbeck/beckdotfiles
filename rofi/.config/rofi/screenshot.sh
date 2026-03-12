#!/bin/bash
theme="$HOME/.config/rofi/catppuccin.rasi"
dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"
file="$dir/screenshot_$(date +%Y-%m-%d_%H-%M-%S).png"

options="  Capture complète\n  Capture d'une zone\n  Copier une zone\n  Ouvrir Screenshots"

choice=$(echo -e "$options" | rofi -dmenu -p " Screenshot" -theme "$theme")

case "$choice" in
    *"Capture complète")
        sleep 0.5
        grim "$file"
        notify-send -t 3000 "Screenshot" "Enregistré : $(basename $file)"
        ;;
    *"Capture d'une zone")
        sleep 0.5
        slurp | grim -g - "$file"
        notify-send -t 3000 "Screenshot" "Zone enregistrée : $(basename $file)"
        ;;
    *"Copier une zone")
        sleep 0.5
        slurp | grim -g - - | wl-copy
        notify-send -t 3000 "Screenshot" "Zone copiée dans le presse-papier"
        ;;
    *"Ouvrir Screenshots")
        nautilus "$dir"
        ;;
esac
