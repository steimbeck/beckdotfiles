#!/bin/bash

status=$(expressvpn status)

if echo "$status" | grep -q "Connected to"; then
    # VPN ON → cadenas fermé
    echo '{"text":" VPN","class":"connected"}'
else
    # VPN OFF → cadenas ouvert
    echo '{"text":" VPN","class":"disconnected"}'
fi





#!/bin/bash

status=$(expressvpn status 2>/dev/null)

# Si ExpressVPN n'est pas prêt, on renvoie OFF proprement
if [ -z "$status" ]; then
    echo '{"text":" VPN","class":"disconnected"}'
    exit 0
fi

if echo "$status" | grep -q "Connected to"; then
    echo '{"text":" VPN","class":"connected"}'
else
    echo '{"text":" VPN","class":"disconnected"}'
fi

