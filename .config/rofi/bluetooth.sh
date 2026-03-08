#!/bin/bash
theme="$HOME/.config/rofi/catppuccin.rasi"

if ! command -v bluetoothctl &> /dev/null; then
    echo "bluetoothctl non installé" | rofi -dmenu -theme "$theme"
    exit 1
fi

power_state=$(bluetoothctl show | grep "Powered" | awk '{print $2}')

menu=""
if [ "$power_state" = "yes" ]; then
    menu+="󰂲  Désactiver Bluetooth\n"
    menu+="󰂰  Scanner les appareils\n"
    menu+="󰑓  Rafraîchir\n"

    # Appareils appairés avec statut connexion
    while IFS= read -r line; do
        mac=$(echo "$line" | awk '{print $1}')
        name=$(echo "$line" | cut -d' ' -f2-)
        connected=$(bluetoothctl info "$mac" | grep -c "Connected: yes")
        if [ "$connected" -gt 0 ]; then
            menu+="󰂱  $name [$mac] ✓\n"
        else
            menu+="󰂯  $name [$mac]\n"
        fi
    done <<< "$(bluetoothctl devices Paired | sed 's/Device //')"
else
    menu+="󰂯  Activer Bluetooth\n"
fi

choice=$(echo -e "$menu" | rofi -dmenu -p "󰂯 Bluetooth" -theme "$theme")

[ -z "$choice" ] && exit

case "$choice" in
    *"Activer Bluetooth")
        bluetoothctl power on
        notify-send "Bluetooth" "Activé" -i bluetooth
        ;;
    *"Désactiver Bluetooth")
        bluetoothctl power off
        notify-send "Bluetooth" "Désactivé" -i bluetooth
        ;;
  
    *"Scanner les appareils")
        notify-send -t 10000 "Bluetooth" "Scan en cours (10s)..."
        (bluetoothctl scan on & sleep 10 && bluetoothctl scan off) &
        sleep 1
        exec "$0"
        ;;
   *"Rafraîchir")
        exec "$0"
        ;;
    *)
        mac=$(echo "$choice" | grep -oP '([0-9A-F]{2}:){5}[0-9A-F]{2}')
        [ -z "$mac" ] && exit
        connected=$(bluetoothctl info "$mac" | grep -c "Connected: yes")
        name=$(bluetoothctl info "$mac" | grep "Name" | cut -d' ' -f2-)
        if [ "$connected" -gt 0 ]; then
            bluetoothctl disconnect "$mac"
            notify-send "Bluetooth" "Déconnecté : $name" -i bluetooth
        else
            bluetoothctl connect "$mac" && \
                notify-send "Bluetooth" "Connecté : $name" -i bluetooth || \
                notify-send "Bluetooth" "Échec connexion : $name" -i bluetooth
        fi
        ;;
esac


