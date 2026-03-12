#!/bin/bash
theme="$HOME/.config/rofi/catppuccin.rasi"

# Extrait uniquement la ligne de statut
vpn_status=$(expressvpn status 2>&1 | grep -E "Connected|Not connected|Connecting")

# Liste des serveurs
servers=$(expressvpn list 2>&1 | awk '/ALIAS/{found=1; next} found && /^[a-z]/{print}')

menu=""
if echo "$vpn_status" | grep -q "Connected"; then
    current=$(echo "$vpn_status" | sed 's/Connected to //')
    menu+="󰒄  Connecté : $current\n"
    menu+="󰅙  Déconnecter\n"
else
    menu+="󰖪  Déconnecté\n"
fi
menu+="━━━━━━━━━━━━━━━━━━\n"
menu+="$servers"

choice=$(echo -e "$menu" | rofi -dmenu -p "󰦝 ExpressVPN" -theme "$theme")

[ -z "$choice" ] && exit

case "$choice" in
    *"Déconnecter")
        expressvpn disconnect
        notify-send -t 3000 "VPN" "Déconnecté"
        ;;
    *"Connecté"*|*"Déconnecté"*|*"━"*)
        exit
        ;;
    *)
        vpn_alias=$(echo "$choice" | awk '{print $1}')
        location=$(echo "$choice" | sed 's/^[^ \t]*//' | sed 's/^\s*//' | awk -F'\t' '{print $NF}' | sed 's/^[[:space:]]*//')
        [ -z "$vpn_alias" ] && exit
        notify-send -t 3000 "VPN" "Connexion à ${location:-$vpn_alias}..."
        result=$(expressvpn connect "$vpn_alias" 2>&1 | grep -E "Connected|Error|failed")
        if echo "$result" | grep -q "Connected"; then
            notify-send -t 3000 "VPN" "󰒄 Connecté : ${location:-$vpn_alias}"
        else
            notify-send -t 5000 "VPN" "󰅙 Échec : ${result:-erreur inconnue}"
        fi
        ;;
esac
