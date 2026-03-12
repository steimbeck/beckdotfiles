#!/bin/bash
theme="$HOME/.config/rofi/powermenu.rasi"

options="  Power Off\n  Reboot\n  Suspend\n  Lock\n  Logout"

chosen=$(echo -e "$options" | rofi -dmenu -i -p " Power" -theme "$theme")

confirm() {
    echo -e "  Oui\n  Non" | rofi -dmenu -p "$1 ?" -theme "$theme"
}

case "$chosen" in
    "  Power Off")
        [ "$(confirm 'Power Off')" = "  Oui" ] && systemctl poweroff
        ;;
    "  Reboot")
        [ "$(confirm 'Reboot')" = "  Oui" ] && systemctl reboot
        ;;
    "  Suspend")
        notify-send -t 2000 "Système" "Suspension..." && systemctl suspend
        ;;
    "  Lock")
        hyprlock
        ;;
    "  Logout")
        [ "$(confirm 'Logout')" = "  Oui" ] && hyprctl dispatch exit
        ;;
esac

